import assert from 'node:assert/strict';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { execute } from './generate.mjs';
const here = path.dirname(fileURLToPath(import.meta.url));
const root = path.resolve(here, '../../..');
const manifest = JSON.parse(fs.readFileSync(path.join(here, 'jobs.json')));
const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'station-direction-fake-'));
const secret = 'not-a-real-key';
const bytes = Buffer.from('FAKE BYTES NOT AUDIO');
let calls = [];
const fake = async (_url, options) => {
  assert.equal(options.redirect, 'error');
  calls.push(JSON.parse(options.body));
  return { ok: true, json: async () => ({ audioContent: bytes.toString('base64') }) };
};
try {
  const success = path.join(tmp, 'success');
  await execute({ sourceRoot: root, output: success, fetcher: fake, apiKey: secret });
  assert.equal(calls.length, 2);
  for (let i = 0; i < 2; i++) {
    const j = manifest.jobs[i];
    assert.equal(calls[i].input.text, j.text);
    assert.equal(calls[i].voice.name, j.voice_candidate);
    assert.equal(calls[i].voice.languageCode, j.locale);
    assert.equal(calls[i].audioConfig.speakingRate, j.requested_rate);
    assert.deepEqual(fs.readFileSync(path.join(success, j.output_name)), bytes);
  }
  let journal = fs.readFileSync(path.join(success, 'journal.jsonl'), 'utf8');
  assert.equal(journal.includes(secret), false);
  assert.equal(journal.trim().split('\n').map(JSON.parse).filter(x => x.status === 'success').length, 2);
  calls = [];
  await assert.rejects(execute({ sourceRoot: root, output: success, fetcher: fake, apiKey: secret }));
  assert.equal(calls.length, 0);
  const failed = path.join(tmp, 'failed');
  let count = 0;
  await assert.rejects(execute({ sourceRoot: root, output: failed, apiKey: secret, fetcher: async (...args) => {
    if (++count === 2) throw new Error(`sensitive ${secret}`);
    return fake(...args);
  } }));
  assert.equal(count, 2);
  journal = fs.readFileSync(path.join(failed, 'journal.jsonl'), 'utf8');
  assert.equal(journal.includes(secret), false);
  assert.equal(journal.includes('sensitive'), false);
  assert.equal(journal.trim().split('\n').map(JSON.parse).at(-1).status, 'failed');
  calls = [];
  await assert.rejects(execute({ sourceRoot: root, output: failed, fetcher: fake, apiKey: secret }));
  assert.equal(calls.length, 0);
  count = 0;
  await assert.rejects(execute({ sourceRoot: root, output: path.join(tmp, 'redirect'), apiKey: secret, fetcher: async (_url, options) => {
    count++; assert.equal(options.redirect, 'error'); return { ok: false, status: 302 };
  } }));
  assert.equal(count, 1);
  count = 0;
  await assert.rejects(execute({ sourceRoot: root, output: path.join(tmp, 'invalid'), apiKey: secret, fetcher: async () => {
    count++; return { ok: true, json: async () => ({ audioContent: 'INVALID!' }) };
  } }));
  assert.equal(count, 1);
  const fakeRoot = path.join(tmp, 'changed');
  for (const file of [manifest.evidence_path, manifest.jobs[0].source_path,
    ...manifest.jobs.map(j => path.join(path.dirname(j.source_path), 'audio', j.old_audio))]) {
    const dst = path.join(fakeRoot, file);
    fs.mkdirSync(path.dirname(dst), { recursive: true });
    fs.copyFileSync(path.join(root, file), dst);
  }
  fs.appendFileSync(path.join(fakeRoot, manifest.jobs[0].source_path), ' ');
  calls = [];
  const mismatch = path.join(tmp, 'mismatch');
  await assert.rejects(execute({ sourceRoot: fakeRoot, output: mismatch, fetcher: fake, apiKey: secret }));
  assert.equal(calls.length, 0);
  assert.equal(fs.existsSync(mismatch), false);
  fs.copyFileSync(path.join(root, manifest.jobs[0].source_path), path.join(fakeRoot, manifest.jobs[0].source_path));
  fs.appendFileSync(path.join(fakeRoot, path.dirname(manifest.jobs[0].source_path), 'audio', manifest.jobs[0].old_audio), 'changed');
  calls = [];
  const changedAudio = path.join(tmp, 'changed-audio');
  await assert.rejects(execute({ sourceRoot: fakeRoot, output: changedAudio, fetcher: fake, apiKey: secret }));
  assert.equal(calls.length, 0);
  assert.equal(fs.existsSync(changedAudio), false);
  console.log('ok: two fake requests; source and old bytes fixed; no overwrite, retries, redirects, or secret output');
} finally { fs.rmSync(tmp, { recursive: true, force: true }); }
