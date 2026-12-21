import assert from 'node:assert/strict';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import {spawnSync} from 'node:child_process';
const file=fs.readdirSync('Tuji/Resources/Scenes').find(x=>x.endsWith('.json')&&x!=='index.json');
const fixture=JSON.parse(fs.readFileSync(path.join('Tuji/Resources/Scenes',file),'utf8'));
const dir=fs.mkdtempSync(path.join(os.tmpdir(),'tuji-answer-'));
try {
 const run=(edit=()=>{},allow=true)=>{
  const scene=structuredClone(fixture); scene.schemaVersion=4; delete scene.stage;
  const q=scene.questions[0]; q.kind='screen'; q.wordReveal='afterResolution'; q.beforeQuestion=structuredClone(q.goal);
  const ids=q.choices.map(c=>c.id);
  q.phrasings.forEach((p,i)=>{p.speaker='screen';p.text=null;p.voice=null;p.audio=null;p.speed='normal';p.ambience=false;p.screen={heading:`Screen ${i+1}`,buttons:[],interaction:'read-only',choiceOrder:ids}});
  q.response={answer:structuredClone(q.choices.find(c=>c.correct).text)};
  edit(scene,q); fs.writeFileSync(path.join(dir,`${scene.id}.json`),JSON.stringify(scene));
  return spawnSync(process.execPath,['scripts/scenes/validate-scenes.mjs','--format-only','--dir',dir,...(allow?['--allow-schema4']:[])],{encoding:'utf8'});
 };
 const ok=run(); assert.equal(ok.status,0,ok.stdout);
 assert.notEqual(run(()=>{},false).status,0);
 for (const edit of [
  (s,q)=>{delete q.wordReveal}, (s,q)=>{delete q.beforeQuestion},
  (s,q)=>{q.response.answer.en='wrong'}, (s,q)=>{q.response.text='extra'},
  (s,q)=>{q.response.action=q.response.answer}, (s,q)=>{q.response.audio='a.mp3';q.response.voice='voice'},
  (s,q)=>{q.phrasings[0].screen.interaction=null}, (s,q)=>{q.kind='listening'}
 ]) assert.notEqual(run(edit).status,0);
 console.log('ok: protected localized answer, mismatch and incompatible fields rejected');
} finally {fs.rmSync(dir,{recursive:true,force:true})}
