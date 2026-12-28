import fs from 'node:fs';
import path from 'node:path';
import crypto from 'node:crypto';
import assert from 'node:assert/strict';
import { fileURLToPath } from 'node:url';
const here=path.dirname(fileURLToPath(import.meta.url));
const sha=b=>crypto.createHash('sha256').update(b).digest('hex');
const raw=fs.readFileSync(path.join(here,'manifest.json'));
const manifest=JSON.parse(raw),app=fs.readFileSync(path.join(here,'app.js'),'utf8');
const embedded=JSON.parse(app.match(/^const ITEMS=(.*);$/m)[1]);
assert.deepEqual(embedded,manifest.items);assert.ok(app.includes(`const MANIFEST='${sha(raw)}'`));
const prep=path.resolve(here,'../jp-interview-five-kore-tts-prep-2026-12-21');
const jobsRaw=fs.readFileSync(path.join(prep,'jobs.json')), journalRaw=fs.readFileSync(path.join(prep,'results/journal.jsonl'));
assert.equal(sha(jobsRaw),manifest.jobs_sha256);assert.equal(sha(journalRaw),manifest.journal_sha256);
const jobs=JSON.parse(jobsRaw).jobs,events=journalRaw.toString().trim().split('\n').map(JSON.parse);
assert.equal(jobs.length,5);assert.equal(embedded.length,5);assert.equal(new Set(embedded.map(x=>x.id)).size,5);
assert.equal(events[0].status,'started');assert.equal(events.at(-1).status,'completed');assert.equal(events.length,12);
for(const item of embedded){
 const job=jobs.find(x=>x.draft_output_id===item.id), entries=events.filter(x=>x.draft_id===item.id);
 assert.ok(job);assert.deepEqual(entries.map(x=>x.status),['attempting','success']);const result=entries[1];
 assert.equal(item.text,job.source_text);assert.equal(item.question_id,job.question_id);assert.equal(item.scene_id,job.scene_id);
 assert.equal(item.source_sha256,job.source_sha256);assert.equal(item.voice,job.voice_candidate);assert.equal(item.locale,job.locale);
 assert.equal(item.requested_rate,job.requested_rate);assert.equal(item.requires_mix,false);
 assert.equal(result.text_sha256,sha(Buffer.from(item.text)));assert.equal(result.source_sha256,item.source_sha256);
 assert.equal(result.voice,item.voice);assert.equal(result.output,path.basename(item.audio_path));
 const bytes=fs.readFileSync(path.resolve(here,item.audio_path));assert.equal(bytes.length,item.audio_bytes);assert.equal(result.bytes,item.audio_bytes);assert.equal(sha(bytes),item.audio_sha256);assert.equal(result.sha256,item.audio_sha256);
}
const html=fs.readFileSync(path.join(here,'index.html'),'utf8');assert.ok(!/autoplay/i.test(html));assert.ok(!/\.play\s*\(/.test(app));assert.ok(app.includes("if(c.select.value==='pass'&&!verified.has(ITEMS[i].id))"));
console.log('ok: manifest, journal, jobs, five audio byte hashes, pass guard, no automatic playback');
