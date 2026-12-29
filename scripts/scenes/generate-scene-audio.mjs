#!/usr/bin/env node
import { execFileSync, spawnSync } from "node:child_process";
import crypto from "node:crypto";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { parseArgs } from "node:util";

const scriptDir = path.dirname(fileURLToPath(import.meta.url));
const repoRoot = path.resolve(scriptDir, "../..");

const MODEL = "gemini-3.8-flash-tts";
// How a line is said, after who says it. A line is said as `first` in 首練 and otherwise at its `speed`: about 8, 9.5
// and 11 morae a second in the voices the scenes use. Age, gender and accent come with the voice, so none are named here.
const MANNER = {
  clerk: {
    first: "polite, clear articulation, steady pace",
    normal: "polite, routine, slightly brisk",
    fast: "polite, routine, a little fast, every word clear",
  },
  register: {
    first: "automated announcement, clear, even, steady pace",
    normal: "automated announcement, clear, even, steady pace",
    fast: "automated announcement, clear, even, fast",
  },
  traveller: "customer, calm, natural, steady pace",
};
const EDGE_SEC = 0.2;
const VOICE_LUFS = -20;
const LEAD_SEC = 0.4;
const AMBIENCE_DB_BELOW_VOICE = 18;
// Bump when what is done to a take below changes, so every file is made again.
const FINISH_VERSION = "finish-v1";
const WORKERS = 8;
const MIN_SEC = 0.3;
const MAX_SEC = 8;

const { values: args } = parseArgs({
  options: {
    scenes: { type: "string", default: path.join(repoRoot, "scenes") },
    out: { type: "string" },
    ambience: { type: "string", default: path.join(scriptDir, "ambience-placeholder.mp3") },
    "dry-run": { type: "boolean", default: false },
    check: { type: "boolean", default: false },
    limit: { type: "string" },
  },
});
const scenesDir = path.resolve(args.scenes);
const outDir = path.resolve(args.out ?? path.join(scenesDir, "audio"));
const ambienceFile = path.resolve(args.ambience);
const manifestFile = path.join(outDir, "manifest.json");
const limit = args.limit === undefined ? Infinity : Number(args.limit);
if (!(limit > 0 && Number.isInteger(limit) || limit === Infinity)) {
  fail(["--limit must be a positive integer"]);
}

function fail(lines) {
  for (const line of lines) console.error(line);
  process.exit(1);
}

const sha256 = (data) => crypto.createHash("sha256").update(data).digest("hex");
// Per 地區 (a scene's `destination`): the language its lines are read in, what
// its clerks are called, and the voice every staged reply uses so the traveller
// sounds the same throughout. Australia has no traveller voice yet; pick one
// from the library's en-au voices before its first staged scene.
const DESTINATIONS = {
  japan: { locale: "ja-JP", people: "Japanese", traveller: "advisor-10" },
  australia: { locale: "en-AU", people: "Australian", traveller: null },
};
const replyClip = (text) => `reply-${sha256(text).slice(0, 12)}.mp3`;

/**
 * The line as the voice is given it: `text`, with the words in `readAs` written the way they are read. The ／ between
 * two answers is on the screen only; read out, it came as a noise, so the voice gets a pause.
 */
function spokenLine(text, readAs) {
  text = text.replaceAll("／", "。");
  if (readAs == null) return text;
  if (typeof readAs !== "object" || Array.isArray(readAs)) throw new Error("readAs must be { word: reading }");
  return Object.entries(readAs).reduce((line, [word, reading]) => {
    if (!word || !line.includes(word)) throw new Error(`readAs has ${JSON.stringify(word)}, which is not in "${line}"`);
    if (typeof reading !== "string" || !reading.trim()) throw new Error(`readAs has no reading for ${word}`);
    return line.replaceAll(word, reading);
  }, text);
}

function loadJobs() {
  const files = fs.existsSync(scenesDir)
    ? fs.readdirSync(scenesDir).filter((f) => f.endsWith(".json") && f !== "index.json").sort()
    : [];
  if (!files.length) fail([`no scene JSON files in ${scenesDir}`]);

  const ambienceHash = fs.existsSync(ambienceFile)
    ? sha256(fs.readFileSync(ambienceFile))
    : null;
  const jobs = new Map();
  const errors = [];

  const add = (source, locale, style, { audio, text, readAs, voice, ambience }) => {
    if (typeof audio !== "string" || !audio.endsWith(".mp3") || audio.includes("/")) {
      return errors.push(`${source}: audio must be a bare .mp3 filename, got ${JSON.stringify(audio)}`);
    }
    if (typeof text !== "string" || !text.trim()) return errors.push(`${source}: text is empty`);
    if (typeof voice !== "string" || !voice) return errors.push(`${source}: voice is missing`);
    if (!style) return errors.push(`${source}: unknown speed`);
    if (ambience && !ambienceHash) return errors.push(`${source}: ambience requested but ${ambienceFile} is missing`);
    let spoken;
    try {
      spoken = spokenLine(text, readAs);
    } catch (error) {
      return errors.push(`${source}: ${error.message}`);
    }
    const job = {
      audio,
      text,
      spoken,
      locale,
      voice: `${locale.toLowerCase()}-${voice}`,
      style,
      ambience: Boolean(ambience),
    };
    job.digest = sha256(
      JSON.stringify([MODEL, job.voice, job.style, job.spoken, FINISH_VERSION, job.ambience ? ambienceHash : null]),
    );
    const existing = jobs.get(audio);
    if (!existing) return jobs.set(audio, { ...job, sources: [source] });
    existing.sources.push(source);
    if (existing.digest !== job.digest) {
      errors.push(`${audio} is referenced with different inputs by ${existing.sources.join(", ")}`);
    }
  };

  for (const file of files) {
    let scene;
    try {
      scene = JSON.parse(fs.readFileSync(path.join(scenesDir, file), "utf8"));
    } catch (error) {
      errors.push(`${file}: ${error.message}`);
      continue;
    }
    const destination = DESTINATIONS[scene.destination];
    if (!destination) {
      errors.push(`${file}: unknown destination ${JSON.stringify(scene.destination)}`);
      continue;
    }
    if (typeof scene.clerk !== "string" || !scene.clerk.trim()) {
      errors.push(`${file}: clerk is missing: who says the clerk's lines, in English ("taxi driver")`);
      continue;
    }
    const { locale } = destination;
    for (const question of scene.questions ?? []) {
      for (const p of question.phrasings ?? []) {
        if (p.text == null && p.audio == null) continue;
        const pace = p.role === "first" ? "first" : p.speed;
        const style = p.speaker === "register"
          ? MANNER.register[pace]
          : MANNER.clerk[pace] && `${destination.people} ${scene.clerk}, ${MANNER.clerk[pace]}`;
        add(`${file}:${p.id}`, locale, style, p);
      }
      const r = question.response;
      if (r?.audio != null) {
        add(`${file}:${question.id}.response`, locale, MANNER.traveller, { ...r, ambience: false });
      }
    }
    // Staged replies the traveller says. Named by their text so a reply used
    // in several scenes shares one clip; the app derives the same name.
    for (const [qid, step] of Object.entries(scene.stage?.steps ?? {})) {
      for (const reply of step.replies ?? []) {
        if (reply.says === false) continue;
        if (!destination.traveller) {
          errors.push(`${file}:${qid}.${reply.id}: no traveller voice for ${scene.destination}`);
          continue;
        }
        add(`${file}:${qid}.${reply.id}`, locale, MANNER.traveller, {
          audio: replyClip(reply.text),
          text: reply.text,
          readAs: reply.readAs,
          voice: destination.traveller,
          ambience: false,
        });
      }
    }
  }
  if (errors.length) fail(["scene input errors:", ...errors.map((e) => `  ${e}`)]);
  return [...jobs.values()];
}

function readManifest() {
  if (!fs.existsSync(manifestFile)) return { schemaVersion: 1, files: {} };
  return JSON.parse(fs.readFileSync(manifestFile, "utf8"));
}

function writeManifest(manifest) {
  const sorted = Object.fromEntries(Object.entries(manifest.files).sort(([a], [b]) => a.localeCompare(b)));
  const temp = `${manifestFile}.${process.pid}.tmp`;
  fs.writeFileSync(temp, `${JSON.stringify({ ...manifest, files: sorted }, null, 2)}\n`);
  fs.renameSync(temp, manifestFile);
}

function isCurrent(job, entry) {
  if (entry?.digest !== job.digest) return false;
  const file = path.join(outDir, job.audio);
  return fs.existsSync(file) && sha256(fs.readFileSync(file)) === entry.sha256;
}

function googleAccess() {
  const project = process.env.GOOGLE_CLOUD_PROJECT?.trim();
  if (!project) fail(["GOOGLE_CLOUD_PROJECT is not set: it names the Google Cloud project with the Agent Platform API on"]);
  try {
    const token = execFileSync("gcloud", ["auth", "print-access-token"], { encoding: "utf8", stdio: ["ignore", "pipe", "ignore"] });
    return { project, token: token.trim() };
  } catch {
    fail(["no Google sign-in on this computer: run gcloud auth login"]);
  }
}

const wait = (ms) => new Promise((resolve) => setTimeout(resolve, ms));

async function synthesize(job, { project, token }) {
  const url = `https://aiplatform.googleapis.com/v1/projects/${project}/locations/global/publishers/google/models/${MODEL}:generateContent`;
  const body = {
    contents: [{ role: "user", parts: [{ text: job.spoken, speechMetadata: { style: job.style } }] }],
    generationConfig: {
      responseModalities: ["AUDIO"],
      speechConfig: { languageCode: job.locale, voiceConfig: { voice: job.voice } },
    },
  };
  for (let attempt = 1; ; attempt++) {
    const response = await fetch(url, {
      method: "POST",
      headers: { "Content-Type": "application/json", Authorization: `Bearer ${token}` },
      body: JSON.stringify(body),
    });
    let problem;
    if (response.ok) {
      const [candidate] = (await response.json()).candidates ?? [];
      const audio = candidate?.content?.parts?.find((part) => part.inlineData)?.inlineData.data;
      if (audio) return Buffer.from(audio, "base64");
      problem = `no sound in the answer (${candidate?.finishReason ?? "no candidate"})`;
    } else {
      problem = `HTTP ${response.status}: ${(await response.text().catch(() => "")).slice(0, 200)}`;
    }
    const retry = response.ok || [429, 500, 502, 503, 504].includes(response.status);
    if (!retry || attempt === 8) throw new Error(`TTS ${problem}`);
    // Several hundred lines in a row run into Google's limit (429), which can take a minute to pass.
    await wait(Math.min(60, 2 ** attempt) * 1000);
  }
}

function probeDuration(file) {
  const out = execFileSync(
    "ffprobe",
    ["-v", "error", "-show_entries", "format=duration", "-of", "csv=p=0", file],
    { encoding: "utf8" },
  );
  return Number(out.trim());
}

/**
 * A take ready to use: the same silence before and after, and the same loudness as every other line. The voice leaves
 * 0 to 0.8 s of silence as it likes, and a phone on Bluetooth can swallow the start of a clip that has none.
 */
function finishVoice(take, outFile) {
  const trimmed = `${take}.trimmed.wav`;
  const edge = "silenceremove=start_periods=1:start_threshold=-50dB:start_silence=0.1";
  const pad = EDGE_SEC - 0.1;
  execFileSync("ffmpeg", [
    "-v", "error", "-y", "-i", take,
    "-af", `${edge},areverse,${edge},areverse,adelay=${pad * 1000}:all=1,apad=pad_dur=${pad}`,
    trimmed,
  ]);
  const gainDb = VOICE_LUFS - loudness(trimmed);
  execFileSync("ffmpeg", [
    "-v", "error", "-y", "-i", trimmed,
    "-af", `volume=${gainDb.toFixed(2)}dB,alimiter=limit=0.89:level=false`,
    "-ac", "1", "-ar", "24000", ...(outFile.endsWith(".mp3") ? ["-c:a", "libmp3lame", "-b:a", "64k"] : []),
    outFile,
  ]);
}

function loudness(file) {
  const { stderr } = spawnSync(
    "ffmpeg",
    ["-hide_banner", "-nostats", "-i", file, "-af", "ebur128", "-f", "null", "-"],
    { encoding: "utf8" },
  );
  const match = stderr?.slice(stderr.lastIndexOf("Summary:")).match(/I:\s*(-?[\d.]+) LUFS/);
  if (!match) throw new Error(`could not measure loudness of ${file}`);
  return Number(match[1]);
}

function volumedetect(file) {
  const { stderr } = spawnSync(
    "ffmpeg",
    ["-hide_banner", "-nostats", "-i", file, "-af", "volumedetect", "-f", "null", "-"],
    { encoding: "utf8" },
  );
  const match = stderr?.match(/mean_volume:\s*(-?[\d.]+) dB/);
  if (!match) throw new Error(`could not measure loudness of ${file}`);
  return Number(match[1]);
}

let ambienceMeanDb;
function mixAmbience(voiceFile, outFile) {
  ambienceMeanDb ??= volumedetect(ambienceFile);
  const voiceDb = volumedetect(voiceFile);
  const gainDb = voiceDb - AMBIENCE_DB_BELOW_VOICE - ambienceMeanDb;
  const total = (probeDuration(voiceFile) + 2 * LEAD_SEC).toFixed(3);
  const leadMs = Math.round(LEAD_SEC * 1000);
  const filter = [
    `[0:a]aformat=channel_layouts=mono,adelay=${leadMs}:all=1,apad=whole_dur=${total}[v]`,
    `[1:a]aformat=channel_layouts=mono,atrim=0:${total},volume=${gainDb.toFixed(2)}dB,` +
      `afade=t=in:d=0.25,afade=t=out:st=${(total - 0.3).toFixed(3)}:d=0.3[a]`,
    `[v][a]amix=inputs=2:duration=first:normalize=0,alimiter=limit=0.95[m]`,
  ].join(";");
  execFileSync("ffmpeg", [
    "-v", "error", "-y",
    "-i", voiceFile,
    "-stream_loop", "-1", "-i", ambienceFile,
    "-filter_complex", filter,
    "-map", "[m]", "-ac", "1", "-ar", "24000", "-c:a", "libmp3lame", "-b:a", "80k",
    outFile,
  ]);
}

function validate(jobs) {
  const problems = [];
  for (const job of jobs) {
    const file = path.join(outDir, job.audio);
    if (!fs.existsSync(file)) {
      problems.push(`${job.audio}: missing`);
      continue;
    }
    try {
      execFileSync("ffmpeg", ["-v", "error", "-i", file, "-f", "null", "-"], { stdio: ["ignore", "ignore", "pipe"] });
      const sec = probeDuration(file);
      if (!(sec >= MIN_SEC && sec <= MAX_SEC)) problems.push(`${job.audio}: duration ${sec}s outside ${MIN_SEC}-${MAX_SEC}s`);
    } catch (error) {
      problems.push(`${job.audio}: does not decode (${String(error.stderr ?? error.message).trim().slice(0, 160)})`);
    }
  }
  return problems;
}

const jobs = loadJobs();
const manifest = readManifest();
const selected = jobs.slice(0, limit);
const pending = selected.filter((job) => !isCurrent(job, manifest.files[job.audio]));

// What publishing asks: is every clip the one its text would make today?
if (args.check) {
  for (const job of pending) console.error(`${manifest.files[job.audio] ? "changed" : "new"}  ${job.audio}  ${job.text}`);
  if (pending.length) fail([`${pending.length} of ${selected.length} clips need generating`]);
  console.log(`ok ${selected.length} clips`);
  process.exit(0);
}

if (args["dry-run"]) {
  for (const job of selected) {
    const state = pending.includes(job) ? (manifest.files[job.audio] ? "changed" : "new") : "unchanged";
    console.log(`${state.padEnd(9)} ${job.audio}  ${job.voice}  ${job.style}${job.ambience ? ", with ambience" : ""}  ${job.spoken}`);
  }
  console.log(`\n${jobs.length} jobs, ${selected.length} selected, ${pending.length} to generate (dry run, nothing written)`);
  process.exit(0);
}

const google = pending.length ? googleAccess() : null;
fs.mkdirSync(outDir, { recursive: true });
const workDir = fs.mkdtempSync(path.join(os.tmpdir(), "scene-audio-"));
const failures = [];

async function record(job) {
  const take = path.join(workDir, `${job.audio}.take.wav`);
  fs.writeFileSync(take, await synthesize(job, google));
  const staged = path.join(workDir, job.audio);
  if (job.ambience) {
    const voice = path.join(workDir, `${job.audio}.voice.wav`);
    finishVoice(take, voice);
    mixAmbience(voice, staged);
  } else {
    finishVoice(take, staged);
  }
  const target = path.join(outDir, job.audio);
  fs.copyFileSync(staged, `${target}.tmp`);
  fs.renameSync(`${target}.tmp`, target);
  const bytes = fs.readFileSync(target);
  manifest.files[job.audio] = {
    digest: job.digest,
    sha256: sha256(bytes),
    text: job.text,
    ...(job.spoken !== job.text && { spoken: job.spoken }),
    voice: job.voice,
    style: job.style,
    ambience: job.ambience ? path.basename(ambienceFile) : null,
    bytes: bytes.length,
    durationSec: Number(probeDuration(target).toFixed(3)),
  };
  writeManifest(manifest);
}

try {
  const queue = [...pending.entries()];
  await Promise.all(
    Array.from({ length: WORKERS }, async () => {
      for (let next; (next = queue.shift()); ) {
        const [index, job] = next;
        const tag = `[${index + 1}/${pending.length}]`;
        try {
          await record(job);
          console.log(`${tag} generated ${job.audio} (${manifest.files[job.audio].durationSec}s)`);
        } catch (error) {
          failures.push(`${job.audio}: ${error.message}`);
          console.error(`${tag} failed ${job.audio}: ${error.message}`);
        }
      }
    }),
  );
} finally {
  fs.rmSync(workDir, { recursive: true, force: true });
}

const referenced = new Set(jobs.map((j) => j.audio));
for (const name of Object.keys(manifest.files)) if (!referenced.has(name)) delete manifest.files[name];
writeManifest(manifest);

const problems = [...failures, ...validate(selected)];
const generatedCount = pending.length - failures.length;
console.log(`\n${selected.length} jobs: ${generatedCount} generated, ${selected.length - pending.length} skipped, ${problems.length} problems`);
if (problems.length) fail(["validation failed:", ...[...new Set(problems)].map((p) => `  ${p}`)]);
