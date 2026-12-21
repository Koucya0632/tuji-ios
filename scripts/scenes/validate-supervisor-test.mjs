import assert from 'node:assert/strict';
import fs from 'node:fs';
import os from 'node:os';
import path from 'node:path';
import { spawnSync } from 'node:child_process';
const fixtureName=fs.readdirSync('Tuji/Resources/Scenes').find(x=>x.endsWith('.json')&&x!=='index.json');
const fixture=JSON.parse(fs.readFileSync(path.join('Tuji/Resources/Scenes',fixtureName),'utf8'));
const dir=fs.mkdtempSync(path.join(os.tmpdir(),'tuji-supervisor-validator-'));
try {
  const run=(schema,speaker,allow)=>{
    const scene=structuredClone(fixture);scene.schemaVersion=schema;scene.questions[0].phrasings[0].speaker=speaker;
    fs.writeFileSync(path.join(dir,`${scene.id}.json`),JSON.stringify(scene));
    return spawnSync(process.execPath,['scripts/scenes/validate-scenes.mjs','--format-only','--dir',dir,...(allow?['--allow-schema4']:[])],{encoding:'utf8'});
  };
  const old=run(3,'supervisor',false);assert.equal(old.status,1);assert.match(old.stdout,/speaker.*supervisor/);
  assert.equal(run(4,'supervisor',false).status,1);
  assert.equal(run(4,'supervisor',true).status,0);
  const future=run(5,'supervisor',true);assert.equal(future.status,1);assert.match(future.stdout,/speaker.*supervisor/);
  const unknown=run(4,'unknown-future-role',true);assert.equal(unknown.status,1);assert.match(unknown.stdout,/speaker.*unknown-future-role/);
  assert.equal(run(4,'supervisor',true).status,0);
  assert.equal(run(3,'clerk',false).status,0);
  console.log('ok: schema3 rejects supervisor; schema4 gated/accepted; schema5 and unknown rejected; legacy accepted');
} finally { fs.rmSync(dir,{recursive:true,force:true}); }
