import fs from 'node:fs';
import path from 'node:path';
import crypto from 'node:crypto';
import assert from 'node:assert/strict';
import { fileURLToPath } from 'node:url';
const here=path.dirname(fileURLToPath(import.meta.url)),sha=b=>crypto.createHash('sha256').update(b).digest('hex');
const raw=fs.readFileSync(path.join(here,'manifest.json')),m=JSON.parse(raw),app=fs.readFileSync(path.join(here,'app.js'),'utf8');
assert.deepEqual(JSON.parse(app.match(/^const ITEMS=(.*);$/m)[1]),m.items);assert.ok(app.includes(`const MANIFEST='${sha(raw)}'`));
const candidate=fs.readFileSync(path.join(here,'provenance/candidates.json')),jobsRaw=fs.readFileSync(path.join(here,'provenance/jobs.json'));
assert.equal(sha(candidate),m.candidate_sha256);assert.equal(sha(jobsRaw),m.jobs_sha256);
const candidates=JSON.parse(candidate).items,jobs=JSON.parse(jobsRaw).jobs;assert.equal(jobs.length,36);assert.equal(m.items.length,36);assert.equal(new Set(m.items.map(x=>x.id)).size,36);
for(const batch of ['base','au']){
 const jr=fs.readFileSync(path.join(here,`provenance/journal-${batch}.jsonl`));assert.equal(sha(jr),m.journals[batch].sha256);assert.equal(jr.length,m.journals[batch].bytes);
 const ev=jr.toString().trim().split('\n').map(JSON.parse),items=m.items.filter(x=>x.batch===batch),count=batch==='base'?27:9;
 assert.equal(items.length,count);assert.equal(ev.length,2*count+2);assert.equal(ev[0].status,'started');assert.equal(ev.at(-1).status,'completed');assert.equal(ev.at(-1).manifest_sha256,m.jobs_sha256);
 for(const item of items){
  const job=jobs.find(x=>x.output_name===path.basename(item.audio_path));assert.ok(job);const row=candidates.find(x=>x.candidate_id===item.candidate_key);assert.ok(row);
  const expected=item.owner_type==='headword'?(item.locale==='ja-JP'?row.ja_headword:row.en_headword):row.examples[item.example_slot][item.locale==='ja-JP'?'ja':'en'];
  assert.equal(item.text,expected);assert.equal(item.text,job.text);assert.equal(sha(Buffer.from(item.text)),item.text_sha256);
  for(const [a,b] of [['candidate_key','candidate_key'],['owner_type','owner_type'],['example_slot','example_slot'],['locale','locale'],['text_sha256','text_sha256'],['voice','voice_candidate'],['requested_rate','requested_rate']])assert.equal(item[a],job[b]);
  const events=ev.filter(x=>x.output===path.basename(item.audio_path));assert.deepEqual(events.map(x=>x.status),['attempting','success']);const result=events[1];
  assert.equal(result.sha256,item.audio_sha256);assert.equal(result.bytes,item.audio_bytes);for(const [a,b] of [['candidate_key','candidate_key'],['owner_type','owner_type'],['example_slot','example_slot'],['locale','locale'],['text_sha256','text_sha256'],['voice','voice_candidate'],['requested_rate','requested_rate']])assert.equal(item[a],result[b]);
  const bytes=fs.readFileSync(path.join(here,item.audio_path));assert.equal(bytes.length,item.audio_bytes);assert.equal(sha(bytes),item.audio_sha256);
 }
}
const html=fs.readFileSync(path.join(here,'index.html'),'utf8');assert.ok(!/autoplay/i.test(html));assert.ok(!/\.play\s*\(/.test(app));assert.ok(app.includes("if(c.select.value==='pass'&&!verified.has(ITEMS[i].id))"));
console.log('ok: 36 exact source/job/journal/bytes bindings, unique per-item decisions, pass guard, no autoplay');
