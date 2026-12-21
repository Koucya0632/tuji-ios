import assert from 'node:assert/strict';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import {spawnSync} from 'node:child_process';
const file=fs.readdirSync('Tuji/Resources/Scenes').find(x=>x.endsWith('.json')&&x!=='index.json');
const fixture=JSON.parse(fs.readFileSync(path.join('Tuji/Resources/Scenes',file),'utf8'));
const dir=fs.mkdtempSync(path.join(os.tmpdir(),'tuji-context-only-'));
try {
 const run=(edit=()=>{})=>{
  const scene=structuredClone(fixture);scene.schemaVersion=4;delete scene.stage;
  const q=scene.questions.find(x=>x.kind==='listening');const p=q.phrasings[0];const ids=q.choices.map(c=>c.id);
  p.screen={heading:'Example app',buttons:ids.map((id,i)=>({choiceId:id,text:['Clock in','Roster','Help'][i]??'Other'})),interaction:'context-only'};
  edit(scene,q,p,ids);fs.writeFileSync(path.join(dir,`${scene.id}.json`),JSON.stringify(scene));return spawnSync(process.execPath,['scripts/scenes/validate-scenes.mjs','--format-only','--dir',dir,'--allow-schema4'],{encoding:'utf8'});
 };
 const ok=run();assert.equal(ok.status,0,ok.stdout);
 for(const version of [3,5])assert.match(run(s=>{s.schemaVersion=version}).stdout,/context-only screen requires schema 4 listening/);
 assert.match(run((s,q)=>{q.kind='screen'}).stdout,/context-only screen requires schema 4 listening/);
 assert.match(run((s,q,p)=>{p.screen.choiceOrder=[]}).stdout,/cannot use choiceOrder/);
 assert.match(run((s,q,p)=>{p.screen.buttons[1].choiceId=p.screen.buttons[0].choiceId}).stdout,/cover distinct choices/);
 assert.match(run((s,q,p)=>{p.screen.buttons.pop()}).stdout,/cover distinct choices/);
 assert.match(run((s,q,p)=>{p.screen.buttons[0].text='  '}).stdout,/text must be nonblank/);
 assert.match(run((s,q,p)=>{p.screen.heading='  '}).stdout,/heading must be nonblank/);
 assert.match(run((s,q,p)=>{p.screen.interaction='unknown'}).stdout,/unknown screen interaction/);
 assert.match(run((s,q)=>{s.stage={steps:{[q.id]:{}}}}).stdout,/cannot use a staged question/);
 assert.match(run((s,q)=>{q.choices.forEach(c=>c.correct=false)}).stdout,/requires one correct choice/);
 console.log('ok: context-only schema, IDs, text, stage and legacy bounds');
} finally {fs.rmSync(dir,{recursive:true,force:true})}
