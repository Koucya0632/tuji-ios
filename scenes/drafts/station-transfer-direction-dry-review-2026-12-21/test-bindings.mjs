import fs from 'node:fs';
import path from 'node:path';
import crypto from 'node:crypto';
import assert from 'node:assert/strict';
import { fileURLToPath } from 'node:url';
const here=path.dirname(fileURLToPath(import.meta.url));
const root=path.resolve(here,'../../..');
const sha=b=>crypto.createHash('sha256').update(b).digest('hex');
const raw=fs.readFileSync(path.join(here,'manifest.json'));
const manifest=JSON.parse(raw),app=fs.readFileSync(path.join(here,'app.js'),'utf8');
const embedded=JSON.parse(app.match(/^const ITEMS=(.*);$/m)[1]);
assert.deepEqual(embedded,manifest.items);assert.ok(app.includes(`const MANIFEST='${sha(raw)}'`));
const prep=path.resolve(here,'../station-transfer-direction-tts-prep-2026-12-21');
const jobsRaw=fs.readFileSync(path.join(prep,'jobs.json')),journalRaw=fs.readFileSync(path.join(prep,'results/journal.jsonl'));
assert.equal(sha(jobsRaw),manifest.jobs_sha256);assert.equal(sha(journalRaw),manifest.journal_sha256);
const jobs=JSON.parse(jobsRaw).jobs,events=journalRaw.toString().trim().split('\n').map(JSON.parse);
assert.equal(jobs.length,2);assert.equal(embedded.length,2);assert.equal(new Set(embedded.map(x=>x.id)).size,2);
assert.equal(events[0].status,'started');assert.equal(events.at(-1).status,'completed');assert.equal(events.length,6);
for(const item of embedded){
 const job=jobs.find(x=>x.original_id===item.original_id),entries=events.filter(x=>x.original_id===item.original_id);
 assert.ok(job);assert.deepEqual(entries.map(x=>x.status),['attempting','success']);const result=entries[1];
 for(const k of ['text','question_id','scene_id','source_sha256','locale','requested_rate','requires_mix'])assert.deepEqual(item[k],job[k]);
 assert.equal(item.voice,job.voice_candidate);assert.equal(result.text_sha256,sha(Buffer.from(item.text)));assert.equal(result.source_sha256,item.source_sha256);
 assert.equal(result.voice,item.voice);assert.equal(result.output,path.basename(item.audio_path));assert.equal(result.requested_rate,item.requested_rate);
 const bytes=fs.readFileSync(path.resolve(here,item.audio_path));assert.equal(bytes.length,item.audio_bytes);assert.equal(result.bytes,item.audio_bytes);assert.equal(sha(bytes),item.audio_sha256);assert.equal(result.sha256,item.audio_sha256);
 const source=fs.readFileSync(path.join(root,job.source_path));assert.equal(sha(source),job.source_sha256);const scene=JSON.parse(source),q=scene.questions.find(q=>q.id===item.question_id);assert.equal(q.phrasings[job.phrasing_index].text,item.text);
}
const html=fs.readFileSync(path.join(here,'index.html'),'utf8');assert.ok(!/autoplay/i.test(html));assert.ok(!/\.play\s*\(/.test(app));assert.ok(app.includes("if(c.select.value==='pass'&&!verified.has(ITEMS[i].id))"));
console.log('ok: manifest, original scene, journal, two audio hashes, pass guard, no autoplay');
