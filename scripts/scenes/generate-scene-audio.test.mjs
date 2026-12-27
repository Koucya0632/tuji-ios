// node --test "scripts/scenes/*.test.mjs"
//
// Runs the real script on a scene written for the test. Only the outside is
// stood in for: Google's voices, and ffmpeg, which CI does not have.

import assert from "node:assert/strict";
import { spawnSync } from "node:child_process";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { afterEach, beforeEach, test } from "node:test";
import { fileURLToPath } from "node:url";

const script = path.join(path.dirname(fileURLToPath(import.meta.url)), "generate-scene-audio.mjs");

let dir;
const inDir = (...parts) => path.join(dir, ...parts);

beforeEach(() => {
  dir = fs.mkdtempSync(path.join(os.tmpdir(), "scene-audio-test-"));
  fs.mkdirSync(inDir("scenes"));
  fs.mkdirSync(inDir("bin"));
  fs.writeFileSync(inDir("bin/ffprobe"), "#!/bin/sh\necho 1.5\n", { mode: 0o755 });
  fs.writeFileSync(inDir("bin/gcloud"), "#!/bin/sh\necho token\n", { mode: 0o755 });
  // Hands the sound on as it is, and finds every clip equally loud.
  fs.writeFileSync(
    inDir("bin/ffmpeg"),
    `#!/bin/sh
    for out; do :; done
    while [ "$1" != "-i" ]; do shift; done
    [ "$out" = "-" ] || cp "$2" "$out"
    echo "Summary: I: -20.0 LUFS mean_volume: -20.0 dB" >&2
    `,
    { mode: 0o755 },
  );
  // Answers with a clip that says which words it was made from, and keeps what it was asked.
  fs.writeFileSync(
    inDir("voices.mjs"),
    `import fs from "node:fs";
    globalThis.fetch = async (url, { body }) => {
      const { contents, generationConfig } = JSON.parse(body);
      const { text, speechMetadata: { style } } = contents[0].parts[0];
      const { voice } = generationConfig.speechConfig.voiceConfig;
      fs.appendFileSync(${JSON.stringify(inDir("asked.txt"))}, JSON.stringify({ text, style, voice }) + "\\n");
      const inlineData = { data: Buffer.from(text).toString("base64") };
      return Response.json({ candidates: [{ content: { parts: [{ inlineData }] } }] });
    };`,
  );
});
afterEach(() => fs.rmSync(dir, { recursive: true, force: true }));

const line = (id, text, more = {}) => ({ id, text, voice: "csagent-12", speed: "normal", ambience: false, audio: `${id}.mp3`, ...more });
const adults = (more) => line("office.how-many.p1", "大人の方、何名様ですか？", more);
const when = line("office.how-many.p2", "何名様ですか？");

function write(phrasings, { id = "office", clerk = "train station ticket office clerk", response = null, replies = [] } = {}) {
  const scene = {
    id,
    destination: "japan",
    clerk,
    questions: [{ id: `${id}.how-many`, phrasings, response }],
    stage: { steps: { [`${id}.how-many`]: { replies } } },
  };
  fs.writeFileSync(inDir("scenes", `${id}.json`), JSON.stringify(scene));
}

function run(...flags) {
  fs.rmSync(inDir("asked.txt"), { force: true });
  const result = spawnSync(process.execPath, ["--import", inDir("voices.mjs"), script, "--scenes", inDir("scenes"), ...flags], {
    encoding: "utf8",
    env: { ...process.env, PATH: `${inDir("bin")}:${process.env.PATH}`, GOOGLE_CLOUD_PROJECT: "test" },
  });
  const requests = fs.existsSync(inDir("asked.txt")) ? fs.readFileSync(inDir("asked.txt"), "utf8").trim().split("\n").map((l) => JSON.parse(l)) : [];
  return { ...result, requests, asked: requests.map((r) => r.text) };
}
const recorded = () => JSON.parse(fs.readFileSync(inDir("scenes/audio/manifest.json"), "utf8")).files;

test("a line keeps the digest the scenes were recorded under", () => {
  write([{ ...when, role: "first" }]);
  assert.equal(run().status, 0);
  // station-ticket-office.how-many.p1 in scenes/audio/manifest.json: the same words, said the same way in the same voice.
  assert.equal(recorded()["office.how-many.p2.mp3"].digest, "791905bb96392d996cf635bc7a4757ed313d417d997707de1d2cde56ca319c19");
});

test("the voice is told who is speaking, and how quickly", () => {
  write(
    [
      line("office.how-many.p1", "何名様ですか？", { role: "first" }),
      line("office.how-many.p2", "何名様でしょうか？", { role: "review", voice: "csagent-9" }),
      line("office.how-many.p3", "何名様で？", { role: "review", speed: "fast", ambience: true }),
      line("office.how-many.p4", "画面をタッチしてください", { role: "review", speaker: "register", voice: "advisor-5" }),
    ],
    { clerk: "taxi driver", response: { text: "二人です", voice: "advisor-10", audio: "office.how-many.response.mp3" } },
  );
  const { status, requests } = run();
  assert.equal(status, 0);
  assert.deepEqual(requests.map(({ voice, style }) => [voice, style]), [
    ["ja-jp-csagent-12", "Japanese taxi driver, polite, clear articulation, steady pace"],
    ["ja-jp-csagent-9", "Japanese taxi driver, polite, routine, slightly brisk"],
    ["ja-jp-csagent-12", "Japanese taxi driver, polite, routine, a little fast, every word clear"],
    ["ja-jp-advisor-5", "automated announcement, clear, even, steady pace"],
    ["ja-jp-advisor-10", "customer, calm, natural, steady pace"],
  ]);
});

test("a scene that does not say who its clerk is is refused before anything is recorded", () => {
  write([when], { clerk: null });
  const { status, stderr, asked } = run();
  assert.equal(status, 1);
  assert.match(stderr, /office\.json: clerk is missing/);
  assert.deepEqual(asked, []);
});

test("the ／ between two answers is a pause to the voice and stays on the screen", () => {
  write([when], { response: { text: "店内で／持ち帰りで", voice: "advisor-10", audio: "office.how-many.response.mp3" } });
  assert.deepEqual(run().asked, ["何名様ですか？", "店内で。持ち帰りで"]);
  assert.equal(recorded()["office.how-many.response.mp3"].text, "店内で／持ち帰りで");
});

test("the voice is given the words in readAs as written there, and text stays what the screen shows", () => {
  write([adults({ readAs: { 方: "かた" } }), when]);
  const { status, asked } = run();
  assert.equal(status, 0);
  assert.deepEqual(asked, ["大人のかた、何名様ですか？", "何名様ですか？"]);
  const files = recorded();
  assert.equal(files["office.how-many.p1.mp3"].text, "大人の方、何名様ですか？");
  assert.equal(files["office.how-many.p1.mp3"].spoken, "大人のかた、何名様ですか？");
  assert.equal("spoken" in files["office.how-many.p2.mp3"], false);
});

test("a word in readAs is replaced everywhere it stands", () => {
  write([line("office.how-many.p1", "入っていませんか、入っていますか？", { readAs: { 入って: "はいって" } })]);
  assert.deepEqual(run().asked, ["はいっていませんか、はいっていますか？"]);
});

test("a new, changed or dropped readAs makes that clip out of date, and no other", () => {
  write([adults(), when]);
  assert.equal(run().status, 0);
  for (const [readAs, spoken] of [
    [{ 方: "かた" }, "大人のかた、何名様ですか？"],
    [{ 大人: "おとな", 方: "かた" }, "おとなのかた、何名様ですか？"],
    [undefined, "大人の方、何名様ですか？"],
  ]) {
    write([adults({ readAs }), when]);
    const check = run("--check");
    assert.equal(check.status, 1);
    assert.match(check.stderr, /changed {2}office\.how-many\.p1\.mp3/);
    assert.match(check.stderr, /1 of 2 clips need generating/);
    assert.deepEqual(run().asked, [spoken]);
    assert.equal(run("--check").status, 0);
  }
});

test("a 回應 and a staged reply take readAs too", () => {
  write([when], {
    response: { text: "大人一人です", readAs: { 一人: "ひとり" }, voice: "advisor-10", audio: "office.how-many.response.mp3" },
    replies: [{ id: "sea", text: "船便で", readAs: { 船便: "ふなびん" } }],
  });
  const { status, asked } = run();
  assert.equal(status, 0);
  assert.deepEqual(asked, ["何名様ですか？", "大人ひとりです", "ふなびんで"]);
});

test("a reply two scenes share cannot be read two ways", () => {
  write([when], { replies: [{ id: "sea", text: "船便で", readAs: { 船便: "ふなびん" } }] });
  write([line("post.how-many.p1", "何個ですか？")], { id: "post", replies: [{ id: "sea", text: "船便で" }] });
  const { status, stderr, asked } = run();
  assert.equal(status, 1);
  assert.match(stderr, /referenced with different inputs/);
  assert.deepEqual(asked, []);
});

test("a readAs that does not fit its line is refused before anything is recorded", () => {
  const misfits = [
    { 二名様: "にめいさま" }, // the line was rewritten and its readAs left behind
    { 方: "かた", の方: "のかた" }, // once 方 is written in kana there is no の方 left to replace
    { 方: " " },
    { 方: null },
    { "": "かた" },
    "大人のかた、何名様ですか？",
    ["方"],
  ];
  for (const readAs of misfits) {
    write([adults({ readAs })]);
    const { status, stderr, asked } = run();
    assert.equal(status, 1, JSON.stringify(readAs));
    assert.match(stderr, /office\.json:office\.how-many\.p1: readAs/);
    assert.deepEqual(asked, []);
  }
});
