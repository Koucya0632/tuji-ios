import fs from 'node:fs';
import path from 'node:path';
import crypto from 'node:crypto';
import assert from 'node:assert/strict';
import { fileURLToPath } from 'node:url';
const here=path.dirname(fileURLToPath(import.meta.url));
const sha=b=>crypto.createHash('sha256').update(b).digest('hex');
const manifestRaw=fs.readFileSync(path.join(here,'manifest.json'));
const manifest=JSON.parse(manifestRaw);const app=fs.readFileSync(path.join(here,'app.js'),'utf8');
const embedded=JSON.parse(app.match(/^const ITEMS=(.*);$/m)[1]);
assert.deepEqual(embedded,manifest.items);assert.ok(app.includes(`const MANIFEST='${sha(manifestRaw)}'`));
assert.equal(embedded.length,5);assert.equal(embedded.filter(x=>x.requires_mix).length,4);
for(const item of embedded){const p=path.resolve(here,item.audio_path);const bytes=fs.readFileSync(p);assert.equal(bytes.length,item.audio_bytes);assert.equal(sha(bytes),item.audio_sha256);}
const html=fs.readFileSync(path.join(here,'index.html'),'utf8');assert.ok(!/autoplay/i.test(html));
console.log('ok: manifest and page match, five file paths and byte hashes, four pending mixes; no automatic playback in page');
