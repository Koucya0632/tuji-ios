import assert from 'node:assert/strict';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { fileURLToPath } from 'node:url';
import { execute } from './generate.mjs';
const here = path.dirname(fileURLToPath(import.meta.url));
const root = path.resolve(here, '../../..');
const temp = fs.mkdtempSync(path.join(os.tmpdir(), 'tuji-kore-offline-'));
const key = 'offline-test-secret';
const jobs = JSON.parse(fs.readFileSync(path.join(here, 'jobs.json'))).jobs;
const response = { ok: true, json: async () => ({ audioContent: Buffer.from('not-audio').toString('base64') }) };
try {
  let calls = 0;
  const fetcher = async (url, opts) => {
    assert.equal(url, 'https://texttospeech.googleapis.com/v1/text:synthesize');
    assert.equal(opts.redirect, 'error');
    const payload = JSON.parse(opts.body), j = jobs[calls++];
    assert.equal(payload.input.text, j.source_text);
    assert.equal(payload.voice.name, 'ja-JP-Chirp3-HD-Kore');
    assert.equal(payload.voice.languageCode, 'ja-JP');
    assert.equal(payload.audioConfig.speakingRate, 1);
    return response;
  };
  const done = path.join(temp, 'done');
  await execute({ sourceRoot: root, output: done, fetcher, apiKey: key });
  assert.equal(calls, 5);
  const log = fs.readFileSync(path.join(done, 'journal.jsonl'), 'utf8');
  assert.equal(log.includes(key), false);
  assert.equal(log.split('\n').filter(x => x.includes('"status":"success"')).length, 5);
  await assert.rejects(() => execute({ sourceRoot: root, output: done, fetcher, apiKey: key }));
  assert.equal(calls, 5);
  let failedCalls = 0;
  const fail = async (_, opts) => {
    assert.equal(opts.redirect, 'error');
    failedCalls++;
    return failedCalls === 3 ? { ok: false, status: 302 } : response;
  };
  const partial = path.join(temp, 'partial');
  await assert.rejects(() => execute({ sourceRoot: root, output: partial, fetcher: fail, apiKey: key }));
  assert.equal(failedCalls, 3);
  const partialLog = fs.readFileSync(path.join(partial, 'journal.jsonl'), 'utf8');
  assert.equal(partialLog.includes(key), false);
  assert.equal(partialLog.split('\n').filter(x => x.includes('"status":"success"')).length, 2);
  assert.equal(partialLog.includes('"status":"failed"'), true);
  await assert.rejects(() => execute({ sourceRoot: path.join(temp, 'missing'), output: path.join(temp, 'missing-out'), fetcher, apiKey: key }));
  assert.equal(fs.existsSync(path.join(temp, 'missing-out')), false);
  console.log('ok fake-only: five exact jobs, redirect error, 3xx stop, no overwrite, bad source, redacted journal');
} finally { fs.rmSync(temp, { recursive: true, force: true }); }
