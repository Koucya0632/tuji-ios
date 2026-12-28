import fs from 'node:fs';
import path from 'node:path';
import crypto from 'node:crypto';
import { fileURLToPath } from 'node:url';

const HERE = path.dirname(fileURLToPath(import.meta.url));
const ROOT = path.resolve(HERE, '../../..');
const JOBS_SHA = '31814102747e58004a04b6cd1a9e0cd51d1f1d8134d3244ba4e274f962d8010a';
const sha = bytes => crypto.createHash('sha256').update(bytes).digest('hex');

// A caller must supply a fetcher and key; tests use only a fake service.
export async function execute({ sourceRoot, output, fetcher, apiKey }) {
  const raw = fs.readFileSync(path.join(HERE, 'jobs.json'));
  if (sha(raw) !== JOBS_SHA) throw new Error('job_manifest_mismatch');
  const manifest = JSON.parse(raw);
  if (manifest.version !== 'station-direction-dry-v1' || manifest.jobs.length !== 2) throw new Error('invalid_jobs');
  if (!apiKey || typeof fetcher !== 'function') throw new Error('missing_configuration');
  if (sha(fs.readFileSync(path.join(sourceRoot, manifest.evidence_path))) !== manifest.evidence_sha256) throw new Error('evidence_mismatch');
  for (const j of manifest.jobs) {
    const source = fs.readFileSync(path.join(sourceRoot, j.source_path));
    if (sha(source) !== j.source_sha256) throw new Error('source_version_mismatch');
    const scene = JSON.parse(source);
    const q = scene.questions.find(item => item.id === j.question_id);
    const p = q?.phrasings?.[j.phrasing_index];
    if (scene.id !== j.scene_id || p?.id !== j.original_id || p?.text !== j.text ||
        p?.audio !== j.old_audio || p?.voice !== j.old_voice || q.phrasings[0]?.voice !== j.old_voice ||
        sha(fs.readFileSync(path.join(sourceRoot, path.dirname(j.source_path), 'audio', j.old_audio))) !== j.old_audio_sha256) {
      throw new Error('source_content_mismatch');
    }
  }
  // No reuse of a partial batch or an existing results folder.
  fs.mkdirSync(output);
  const journal = fs.openSync(path.join(output, 'journal.jsonl'), 'wx', 0o600);
  const log = event => { fs.writeSync(journal, JSON.stringify(event) + '\n'); fs.fsyncSync(journal); };
  try {
    log({ status: 'started', manifest_sha256: JOBS_SHA, candidate: 'unreviewed', cost: 'unknown', mix: 'none' });
    for (const j of manifest.jobs) {
      const record = { scene_id: j.scene_id, question_id: j.question_id, original_id: j.original_id,
        phrasing_index: j.phrasing_index, source_sha256: j.source_sha256, text_sha256: sha(Buffer.from(j.text, 'utf8')),
        locale: j.locale, voice: j.voice_candidate, requested_rate: j.requested_rate,
        requires_mix: j.requires_mix, output: j.output_name };
      log({ status: 'attempting', ...record });
      try {
        const response = await fetcher('https://texttospeech.googleapis.com/v1/text:synthesize', {
          method: 'POST', redirect: 'error', headers: { 'Content-Type': 'application/json', 'X-Goog-Api-Key': apiKey },
          body: JSON.stringify({ input: { text: j.text }, voice: { languageCode: j.locale, name: j.voice_candidate },
            audioConfig: { audioEncoding: 'MP3', speakingRate: j.requested_rate } }),
          signal: AbortSignal.timeout(60000),
        });
        if (!response.ok) throw new Error('request_failed');
        const payload = await response.json();
        const encoded = payload?.audioContent;
        if (typeof encoded !== 'string' || encoded.length === 0 || encoded.length > 20_000_000 ||
            !/^(?:[A-Za-z0-9+/]{4})*(?:[A-Za-z0-9+/]{2}==|[A-Za-z0-9+/]{3}=)?$/.test(encoded)) throw new Error('invalid_content');
        const bytes = Buffer.from(encoded, 'base64'); // transport only, not audio decoding
        if (!bytes.length) throw new Error('invalid_content');
        fs.writeFileSync(path.join(output, j.output_name), bytes, { flag: 'wx', mode: 0o600 });
        log({ status: 'success', ...record, bytes: bytes.length, sha256: sha(bytes) });
      } catch {
        log({ status: 'failed', ...record, reason: 'request_or_output_failed' });
        throw new Error('batch_stopped');
      }
    }
    log({ status: 'completed', manifest_sha256: JOBS_SHA, acceptance: 'unreviewed' });
  } finally { fs.closeSync(journal); }
}

if (process.argv[1] && path.resolve(process.argv[1]) === fileURLToPath(import.meta.url)) {
  if (process.argv.length !== 3 || process.argv[2] !== '--run') {
    console.error('Preparation only. The reviewed batch requires --run and a new output folder.');
    process.exitCode = 1;
  } else {
    try {
      await execute({ sourceRoot: ROOT, output: path.join(HERE, 'results'), fetcher: globalThis.fetch,
        apiKey: process.env.GOOGLE_TTS_API_KEY });
      console.log('Two isolated dry candidates created; not accepted; cost unknown.');
    } catch { console.error('Batch stopped; inspect its journal. Do not retry automatically.'); process.exitCode = 1; }
  }
}
