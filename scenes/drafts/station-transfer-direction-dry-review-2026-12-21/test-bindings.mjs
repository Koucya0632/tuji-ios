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
// The source pin belongs to a whole historical scene; only the complete
// direction question is compared with the newer scene, not its other content.
const sourcePath='scenes/drafts/station-transfer-authoring-work/scene-working.json';
const historicalPath=path.join(root,'scenes/drafts/station-transfer-authoring-work/reviewed-gate-after-resolution-2026-12-22/scene-before.json');
const expectedScene='d5f3552df9bd5166d5824f378a21dee1a21f2d2737418bdbec40206cbe0cfce7';
function checkedDirection(historical, current) {
 assert.ok(Buffer.isBuffer(historical),'historical scene missing');
 assert.equal(sha(historical),expectedScene,'historical scene SHA mismatch');
 const old=JSON.parse(historical),now=JSON.parse(current);
 assert.equal(old.id,'station-transfer');assert.equal(now.id,'station-transfer');
 const select=s=>s.questions.filter(q=>q.id==='station-transfer.direction');
 const before=select(old),after=select(now);
 assert.equal(before.length,1);assert.equal(after.length,1);
 assert.deepEqual(after[0],before[0],'current direction question differs from historical');
 return before[0];
}
const historical=fs.readFileSync(historicalPath);
const current=fs.readFileSync(path.join(root,sourcePath));
const historicalDirection=checkedDirection(historical,current);
// Negative controls: missing or contaminated historical bytes and current
// question changes must fail; a difference outside this question is allowed.
assert.throws(()=>checkedDirection(null,current));
assert.throws(()=>checkedDirection(Buffer.concat([historical,Buffer.from(' ')]),current));
const changed=JSON.parse(current);changed.questions.find(q=>q.id==='station-transfer.direction').goal['zh-Hant']+='變動';
assert.throws(()=>checkedDirection(historical,Buffer.from(JSON.stringify(changed))));
const other=JSON.parse(current);other.questions.find(q=>q.id!=='station-transfer.direction').goal['zh-Hant']+='變動';
assert.doesNotThrow(()=>checkedDirection(historical,Buffer.from(JSON.stringify(other))));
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
 assert.equal(job.source_path,sourcePath);assert.equal(job.source_sha256,expectedScene);assert.equal(item.question_id,'station-transfer.direction');assert.equal(historicalDirection.phrasings[job.phrasing_index].text,item.text);
}
const html=fs.readFileSync(path.join(here,'index.html'),'utf8');assert.ok(!/autoplay/i.test(html));assert.ok(!/\.play\s*\(/.test(app));assert.ok(app.includes("if(c.select.value==='pass'&&!verified.has(ITEMS[i].id))"));
console.log('ok: pinned historical scene and current direction only, negative controls, manifest, journal, two audio hashes, pass guard, no autoplay');
