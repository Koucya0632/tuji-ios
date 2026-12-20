// Validator compatibility and action boundaries. Runs entirely on temporary JSON.
import assert from 'node:assert/strict';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { spawnSync } from 'node:child_process';
const bundled = fs.readdirSync('Tuji/Resources/Scenes').find(name => name.endsWith('.json') && name !== 'index.json');
const fixture = JSON.parse(fs.readFileSync(path.join('Tuji/Resources/Scenes', bundled), 'utf8'));
const dir = fs.mkdtempSync(path.join(os.tmpdir(), 'tuji-action-validator-'));
try {
  const run = (schema, response, allow = false) => {
    const scene = structuredClone(fixture);
    scene.schemaVersion = schema;
    scene.questions[0].response = response;
    fs.writeFileSync(path.join(dir, `${scene.id}.json`), JSON.stringify(scene));
    return spawnSync(process.execPath, ['scripts/scenes/validate-scenes.mjs', '--dir', dir, ...(allow ? ['--allow-schema4'] : [])], { encoding: 'utf8' });
  };
  const action = { 'zh-Hant': '傳講義', 'zh-Hans': '传讲义', en: 'Pass the handout' };
  const cases = [
    [3, { text: '   ' }, false, 0],
    [3, { text: '' }, false, 1],
    [4, { text: '   ' }, true, 1],
    [4, { action, text: null, audio: null, voice: null }, true, 0],
    [3, { action }, false, 1],
    [4, { action }, false, 1],
    [4, { action, text: 'reply' }, true, 1],
    [4, { action, audio: 'x.mp3', voice: 'voice' }, true, 1],
    [4, { action: { ...action, 'zh-Hant': ' ' } }, true, 1],
    [4, { action: { 'zh-Hant': '傳', 'zh-Hans': '传' } }, true, 1],
  ];
  for (const [schema, response, allow, expected] of cases) {
    const result = run(schema, response, allow);
    assert.equal(result.status, expected, JSON.stringify({ schema, response, allow, output: result.stdout, error: result.stderr }));
  }
  console.log(`ok ${cases.length} action validator cases`);
} finally { fs.rmSync(dir, { recursive: true, force: true }); }
