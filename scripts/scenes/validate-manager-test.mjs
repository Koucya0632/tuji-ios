import assert from 'node:assert/strict';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { spawnSync } from 'node:child_process';
const fixtureName=fs.readdirSync('Tuji/Resources/Scenes').find(x=>x.endsWith('.json')&&x!=='index.json');
const fixture=JSON.parse(fs.readFileSync(path.join('Tuji/Resources/Scenes',fixtureName),'utf8'));
const dir=fs.mkdtempSync(path.join(os.tmpdir(),'tuji-manager-validator-'));
try {
  const run=(schema,speaker,allow)=>{
    const scene=structuredClone(fixture);scene.schemaVersion=schema;scene.questions[0].phrasings[0].speaker=speaker;
    fs.writeFileSync(path.join(dir,`${scene.id}.json`),JSON.stringify(scene));
    return spawnSync(process.execPath,['scripts/scenes/validate-scenes.mjs','--dir',dir,...(allow?['--allow-schema4']:[])],{encoding:'utf8'});
  };
  const old=run(3,'manager',false);assert.equal(old.status,1);assert.match(old.stdout,/speaker.*manager/);
  assert.equal(run(4,'manager',false).status,1);
  assert.equal(run(4,'manager',true).status,0);
  const future=run(5,'manager',true);assert.equal(future.status,1);assert.match(future.stdout,/speaker.*manager/);
  const unknown=run(4,'unknown-future-role',true);assert.equal(unknown.status,1);assert.match(unknown.stdout,/speaker.*unknown-future-role/);
  const supervisor=run(4,'supervisor',true);assert.equal(supervisor.status,1);assert.match(supervisor.stdout,/speaker.*supervisor/);
  assert.equal(run(3,'clerk',false).status,0);
  console.log('ok: schema3 rejects manager; schema4 gated/accepted; schema5 and unknown rejected; legacy accepted');
} finally { fs.rmSync(dir,{recursive:true,force:true}); }
