import assert from 'node:assert/strict';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { spawnSync } from 'node:child_process';
const file=fs.readdirSync('Tuji/Resources/Scenes').find(x=>x.endsWith('.json')&&x!=='index.json');
const fixture=JSON.parse(fs.readFileSync(path.join('Tuji/Resources/Scenes',file),'utf8'));
const dir=fs.mkdtempSync(path.join(os.tmpdir(),'tuji-before-question-'));
try{
 const run=(version,context,allow=false,destination='japan')=>{
  const scene=structuredClone(fixture);scene.schemaVersion=version;scene.destination=destination;
  scene.questions[0].beforeQuestion=context;
  fs.writeFileSync(path.join(dir,`${scene.id}.json`),JSON.stringify(scene));
  return spawnSync(process.execPath,['scripts/scenes/validate-scenes.mjs','--format-only','--dir',dir,...(allow?['--allow-schema4']:[])],{encoding:'utf8'});
 };
 const both={'zh-Hant':'context','zh-Hans':'context',en:'context'};
 assert.equal(run(3,null).status,0);
 assert.match(run(3,both).stdout,/beforeQuestion requires schema 4/);
 assert.match(run(5,both,true).stdout,/beforeQuestion requires schema 4/);
 assert.equal(run(4,both,true).status,0);
 assert.equal(run(4,both,false).status,1);
 assert.match(run(4,{'zh-Hant':'x','zh-Hans':'x'},true).stdout,/beforeQuestion.en missing/);
 assert.match(run(4,{...both,'zh-Hans':' \n'},true).stdout,/beforeQuestion/);
 assert.equal(run(4,{'zh-Hant':'x','zh-Hans':'x'},true,'australia').status,0);
 console.log('ok: beforeQuestion schema gate, null, required languages and whitespace');
}finally{fs.rmSync(dir,{recursive:true,force:true});}
