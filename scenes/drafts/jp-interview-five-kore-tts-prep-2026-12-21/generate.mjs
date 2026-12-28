import fs from 'node:fs';
import path from 'node:path';
import crypto from 'node:crypto';
import { fileURLToPath } from 'node:url';

const HERE = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(HERE, '../../..');
const JOBS_SHA = 'b60e3baf95f85b5bddc53176f6e2f70bebb1ea1db6996c1920db249dc0d1d4d2';
const sha = bytes => crypto.createHash('sha256').update(bytes).digest('hex');

// fetcher and output are injected for offline testing. No credentials are read here.
export async function execute({ sourceRoot, output, fetcher, apiKey }) {
  const raw = fs.readFileSync(path.join(HERE, 'jobs.json'));
  if (sha(raw) !== JOBS_SHA) throw new Error('job_manifest_mismatch');
  const manifest = JSON.parse(raw);
  if (manifest.version !== 'jp-interview-five-kore-p2-v1' || manifest.jobs.length !== 5) throw new Error('invalid_jobs');
  if (!apiKey || typeof fetcher !== 'function') throw new Error('missing_configuration');
  for (const j of manifest.jobs) {
    const source = fs.readFileSync(path.join(sourceRoot, j.source_path));
    if (sha(source) !== j.source_sha256) throw new Error('source_version_mismatch');
    const scene = JSON.parse(source);
    const q = scene.questions.find(item => item.id === j.question_id);
    const p = q?.phrasings?.[j.phrasing_index];
    const currentAudio = path.join(path.dirname(path.join(sourceRoot, j.source_path)), 'audio', j.source_audio);
    if (scene.id !== j.scene_id || p?.id !== j.source_phrasing_id || p?.text !== j.source_text ||
        p?.voice !== j.source_voice || p?.audio !== j.source_audio || p?.role !== 'review' ||
        sha(fs.readFileSync(currentAudio)) !== j.source_audio_sha256 || j.voice_candidate !== 'ja-JP-Chirp3-HD-Kore' ||
        j.locale !== 'ja-JP' || j.requested_rate !== 1 || j.requires_mix !== false ||
        j.question_receipt?.status !== '可採用') throw new Error('source_content_mismatch');
  }
  // Exclusive directory creation makes a failed or interrupted batch non-retryable
  // without explicit human review and choosing a different output location.
  fs.mkdirSync(output);
  const journal = fs.openSync(path.join(output, 'journal.jsonl'), 'wx', 0o600);
  const log = event => { fs.writeSync(journal, JSON.stringify(event) + '\n'); fs.fsyncSync(journal); };
  try {
    log({ status: 'started', manifest_sha256: JOBS_SHA, candidate: 'unreviewed', cost: 'unknown', mix: 'none' });
    for (const j of manifest.jobs) {
      const name = `${j.draft_output_id}.mp3`;
      const record = { scene_id: j.scene_id, question_id: j.question_id, draft_id: j.draft_output_id,
        source_sha256: j.source_sha256, text_sha256: sha(Buffer.from(j.source_text, 'utf8')),
        locale: j.locale, voice: j.voice_candidate, requested_rate: j.requested_rate,
        requires_mix: j.requires_mix, output: name };
      log({ status: 'attempting', ...record });
      try {
        const response = await fetcher('https://texttospeech.googleapis.com/v1/text:synthesize', {
          method: 'POST', redirect: 'error', headers: { 'Content-Type': 'application/json', 'X-Goog-Api-Key': apiKey },
          body: JSON.stringify({ input: { text: j.source_text }, voice: { languageCode: j.locale, name: j.voice_candidate },
            audioConfig: { audioEncoding: 'MP3', speakingRate: j.requested_rate } }),
          signal: AbortSignal.timeout(60000),
        });
        if (!response.ok) throw new Error('request_failed');
        const payload = await response.json();
        const encoded = payload?.audioContent;
        if (typeof encoded !== 'string' || encoded.length === 0 || encoded.length > 20_000_000 ||
            !/^(?:[A-Za-z0-9+/]{4})*(?:[A-Za-z0-9+/]{2}==|[A-Za-z0-9+/]{3}=)?$/.test(encoded)) {
          throw new Error('invalid_content');
        }
        const bytes = Buffer.from(encoded, 'base64'); // transport only, no audio decoding
        if (!bytes.length) throw new Error('invalid_content');
        fs.writeFileSync(path.join(output, name), bytes, { flag: 'wx', mode: 0o600 });
        log({ status: 'success', ...record, bytes: bytes.length, sha256: sha(bytes) });
      } catch {
        // Never record exception details, request headers, response bodies or keys.
        log({ status: 'failed', ...record, reason: 'request_or_output_failed' });
        throw new Error('batch_stopped');
      }
    }
    log({ status: 'completed', manifest_sha256: JOBS_SHA, acceptance: 'unreviewed' });
  } finally { fs.closeSync(journal); }
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  if (process.argv.length !== 3 || process.argv[2] !== '--run') {
    console.error('Preparation only. To run later, use --run after review; output must not exist.');
    process.exitCode = 1;
  } else {
    // Explicitly invoked only. Never read credential files or print the variable.
    try {
      await execute({ sourceRoot: ROOT, output: path.join(HERE, 'results'), fetcher: globalThis.fetch,
        apiKey: process.env.GOOGLE_TTS_API_KEY });
      console.log('Five isolated dry candidates created; not accepted; cost unknown.');
    } catch { console.error('Batch stopped; inspect the local journal if created. Do not retry automatically.'); process.exitCode = 1; }
  }
}
