import assert from 'node:assert/strict';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import {spawnSync} from 'node:child_process';
const file=fs.readdirSync('Tuji/Resources/Scenes').find(x=>x.endsWith('.json')&&x!=='index.json');
const fixture=JSON.parse(fs.readFileSync(path.join('Tuji/Resources/Scenes',file),'utf8'));
const dir=fs.mkdtempSync(path.join(os.tmpdir(),'tuji-read-only-'));
try {
 const run=(edit,allow=true)=>{
  const scene=structuredClone(fixture);scene.schemaVersion=4;delete scene.stage;
  const q=scene.questions[0];q.kind='screen';const ids=q.choices.map(c=>c.id);
  for(const p of q.phrasings){p.speaker='screen';p.text=null;p.voice=null;p.audio=null;p.screen={heading:'Tap card',buttons:[],interaction:'read-only',choiceOrder:ids};}
  edit(scene,q,ids);
  fs.writeFileSync(path.join(dir,`${scene.id}.json`),JSON.stringify(scene));
  return spawnSync(process.execPath,['scripts/scenes/validate-scenes.mjs','--dir',dir,...(allow?['--allow-schema4']:[])],{encoding:'utf8'});
 };
 const ok=run(()=>{});assert.equal(ok.status,0,ok.stdout);
 const voiced=run((s,q)=>{const p=q.phrasings[0];p.text='Tap card';p.voice='voice';p.audio=`${p.id}.mp3`});assert.equal(voiced.status,0,voiced.stdout);
 assert.notEqual(run(()=>{},false).status,0);
 const legacy=run((s,q,ids)=>{s.schemaVersion=3;for(const p of q.phrasings)p.screen={heading:'Legacy',buttons:ids.map(id=>({choiceId:id,text:id})),interaction:null,choiceOrder:null}},false);assert.equal(legacy.status,0,legacy.stdout);
 const legacySpaces=run((s,q,ids)=>{s.schemaVersion=3;for(const p of q.phrasings)p.screen={heading:'   ',detail:'   ',buttons:ids.map(id=>({choiceId:id,text:id})),interaction:null,choiceOrder:null}},false);assert.equal(legacySpaces.status,0,legacySpaces.stdout);
 for(const version of [3,5])assert.match(run(s=>{s.schemaVersion=version}).stdout,/read-only screen requires schema 4/);
 assert.match(run((s,q)=>{q.phrasings[0].screen.heading=' \n'}).stdout,/heading must be nonblank/);
 assert.match(run((s,q)=>{q.phrasings[0].screen.detail=' \n'}).stdout,/detail must be nonblank/);
 assert.match(run((s,q,ids)=>{q.choices[0].id=' \n';for(const p of q.phrasings)p.screen.choiceOrder=ids.map(id=>id===ids[0]?' \n':id)}).stdout,/choice ID must be nonblank/);
 assert.match(run((s,q)=>{q.phrasings[0].screen.choiceOrder=null}).stdout,/choiceOrder/);
 assert.match(run((s,q,ids)=>{q.phrasings[0].screen.choiceOrder=ids.map(()=>ids[0])}).stdout,/choiceOrder/);
 assert.match(run((s,q,ids)=>{q.phrasings[0].screen.choiceOrder=ids.slice(1)}).stdout,/choiceOrder/);
 assert.match(run((s,q)=>{q.phrasings[0].screen.buttons=[{choiceId:'x',text:'x'}]}).stdout,/buttons must be empty/);
 assert.match(run((s,q)=>{q.phrasings[0].screen.interaction='unknown'}).stdout,/unknown screen interaction/);
 assert.match(run((s,q)=>{q.phrasings[0].screen.interaction=null}).stdout,/choiceOrder requires/);
 assert.match(run((s,q)=>{q.kind='listening'}).stdout,/requires a screen question/);
 assert.match(run((s,q)=>{q.choices.forEach(c=>c.correct=false)}).stdout,/exactly one correct/);
 assert.match(run((s,q)=>{q.choices[0].text['zh-Hant']='  '}).stdout,/choice.text.zh-Hant/);
 assert.match(run((s,q)=>{delete q.choices[0].text.en}).stdout,/choice.text.en/);
 assert.match(run((s,q)=>{s.stage={steps:{[q.id]:{machine:{kind:'payment'}}}}}).stdout,/cannot use a staged machine/);
 const silent=run((s,q)=>{for(const p of q.phrasings){p.speed='normal';p.ambience=false}});assert.match(silent.stdout,/needs a review phrasing with speed fast and ambience true/);
 console.log('ok: read-only schema, choice order, role, content and legacy speed rule');
} finally {fs.rmSync(dir,{recursive:true,force:true})}
