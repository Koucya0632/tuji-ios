// Temporary synthetic files only: tests existence, not MP3 format or audio playback.
import assert from 'node:assert/strict';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { spawnSync } from 'node:child_process';

const file = fs.readdirSync('Tuji/Resources/Scenes').find(x => x.endsWith('.json') && x !== 'index.json');
const fixture = JSON.parse(fs.readFileSync(path.join('Tuji/Resources/Scenes', file), 'utf8'));
const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'tuji-media-presence-'));
try {
  const scenePath = path.join(dir, `${fixture.id}.json`);
  const run = (scene, flags = []) => {
    fs.writeFileSync(scenePath, JSON.stringify(scene));
    return spawnSync(process.execPath, ['scripts/scenes/validate-scenes.mjs', '--dir', dir, ...flags], { encoding: 'utf8' });
  };
  const voiced = structuredClone(fixture);
  let result = run(voiced);
  assert.notEqual(result.status, 0);
  assert.match(result.stdout, /missing clip/);
  fs.mkdirSync(path.join(dir, 'audio'));
  result = run(voiced);
  assert.notEqual(result.status, 0);
  assert.match(result.stdout, /missing clip/);
  assert.equal(run(voiced, ['--format-only']).status, 0);
  const names = voiced.questions.flatMap(q => [...q.phrasings.map(p => p.audio), q.response?.audio]).filter(x => typeof x === 'string');
  assert.ok(names.length > 1);
  for (const name of names) fs.writeFileSync(path.join(dir, 'audio', name), 'test placeholder, not audio');
  assert.equal(run(voiced).status, 0);
  fs.unlinkSync(path.join(dir, 'audio', names[0]));
  result = run(voiced);
  assert.notEqual(result.status, 0);
  assert.match(result.stdout, /missing clip/);

  const silent = structuredClone(fixture);
  silent.schemaVersion = 4;
  delete silent.stage;
  for (const q of silent.questions) {
    q.kind = 'screen';
    q.response = { action: { 'zh-Hant': '繼續', 'zh-Hans': '继续', en: 'Continue' } };
    q.phrasings.forEach((p, i) => {
      delete p.text; delete p.audio; delete p.voice;
      p.speaker = 'screen'; p.speed = 'normal'; p.ambience = false;
      p.screen = { heading: `Screen ${i + 1}`, interaction: 'read-only', buttons: [], choiceOrder: q.choices.map(c => c.id) };
    });
  }
  fs.rmSync(path.join(dir, 'audio'), { recursive: true });
  result = run(silent, ['--allow-schema4']);
  assert.equal(result.status, 0, result.stdout);
  fs.mkdirSync(path.join(dir, 'audio'));
  assert.equal(run(silent, ['--allow-schema4']).status, 0);
  console.log('ok: strict missing/empty/partial directory; explicit format-only; complete names and silent read-only');
} finally {
  fs.rmSync(dir, { recursive: true, force: true });
}
