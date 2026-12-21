import assert from 'node:assert/strict';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { execute } from './generate.mjs';

const here = path.dirname(fileURLToPath(import.meta.url));
const root = path.resolve(here, '../../..');
const jobs = JSON.parse(fs.readFileSync(path.join(here, 'jobs.json'))).jobs;
const tmp = fs.mkdtempSync(path.join(os.tmpdir(), 'tuji-fake-tts-'));
const sentinel = 'fake-test-secret';
const fixture = Buffer.from('FAKE TEST BYTES - NOT AUDIO');
let calls = [];
const fake = async (_url, options) => {
  assert.equal(options.redirect, 'error', 'redirect must be disabled');
  calls.push(JSON.parse(options.body));
  return { ok: true, json: async () => ({ audioContent: fixture.toString('base64') }) };
};
try {
  const out = path.join(tmp, 'success');
  await execute({ sourceRoot: root, output: out, fetcher: fake, apiKey: sentinel });
  assert.equal(calls.length, 5);
  for (let i = 0; i < 5; i++) {
    assert.equal(calls[i].input.text, jobs[i].text);
    assert.equal(calls[i].voice.name, jobs[i].voice_candidate);
    assert.equal(calls[i].voice.languageCode, jobs[i].locale);
    assert.equal(calls[i].audioConfig.speakingRate, jobs[i].requested_rate);
    assert.deepEqual(fs.readFileSync(path.join(out, `${jobs[i].draft_id}.mp3`)), fixture);
  }
  const journal = fs.readFileSync(path.join(out, 'journal.jsonl'), 'utf8');
  assert.equal(journal.includes(sentinel), false);
  assert.equal(journal.trim().split('\n').map(JSON.parse).filter(e => e.status === 'success').length, 5);
  calls = [];
  await assert.rejects(execute({ sourceRoot: root, output: out, fetcher: fake, apiKey: sentinel }));
  assert.equal(calls.length, 0, 'existing output must block all requests');
  const failure = path.join(tmp, 'failure');
  let count = 0;
  await assert.rejects(execute({ sourceRoot: root, output: failure, apiKey: sentinel, fetcher: async (...args) => {
    count++;
    if (count === 3) throw new Error(`sensitive response ${sentinel}`);
    return fake(...args);
  } }));
  assert.equal(count, 3, 'must stop at first failure');
  const failedJournal = fs.readFileSync(path.join(failure, 'journal.jsonl'), 'utf8');
  assert.equal(failedJournal.includes(sentinel), false);
  assert.equal(failedJournal.includes('sensitive response'), false);
  assert.equal(failedJournal.trim().split('\n').map(JSON.parse).at(-1).status, 'failed');
  calls = [];
  await assert.rejects(execute({ sourceRoot: root, output: failure, fetcher: fake, apiKey: sentinel }));
  assert.equal(calls.length, 0, 'failed output must prevent retry');
  const redirected = path.join(tmp, 'redirected');
  count = 0;
  await assert.rejects(execute({ sourceRoot: root, output: redirected, apiKey: sentinel, fetcher: async (_url, options) => {
    count++;
    assert.equal(options.redirect, 'error');
    return { ok: false, status: 302 };
  } }));
  assert.equal(count, 1, '3xx must stop without following or retrying');
  assert.equal(fs.readFileSync(path.join(redirected, 'journal.jsonl'), 'utf8').trim().split('\n').map(JSON.parse).at(-1).status, 'failed');
  const invalid = path.join(tmp, 'invalid');
  count = 0;
  await assert.rejects(execute({ sourceRoot: root, output: invalid, apiKey: sentinel, fetcher: async () => {
    count++;
    return { ok: true, json: async () => ({ audioContent: 'INVALID!' }) };
  } }));
  assert.equal(count, 1);
  const fakeRoot = path.join(tmp, 'modified-source');
  for (const job of jobs) {
    const dst = path.join(fakeRoot, job.source_path);
    fs.mkdirSync(path.dirname(dst), { recursive: true });
    fs.copyFileSync(path.join(root, job.source_path), dst);
  }
  fs.appendFileSync(path.join(fakeRoot, jobs[0].source_path), ' ');
  calls = [];
  const mismatch = path.join(tmp, 'mismatch');
  await assert.rejects(execute({ sourceRoot: fakeRoot, output: mismatch, fetcher: fake, apiKey: sentinel }));
  assert.equal(calls.length, 0);
  assert.equal(fs.existsSync(mismatch), false);
  console.log('ok: five fake requests; exact inputs; no overwrite, failure stop, no retry, redirect disabled, 3xx stop, sanitized journal, source mismatch');
} finally { fs.rmSync(tmp, { recursive: true, force: true }); }
