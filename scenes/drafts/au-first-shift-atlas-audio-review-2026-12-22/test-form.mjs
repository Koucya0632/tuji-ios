import fs from 'node:fs';
import path from 'node:path';
import vm from 'node:vm';
import crypto from 'node:crypto';
import assert from 'node:assert/strict';
import { fileURLToPath } from 'node:url';
const here=path.dirname(fileURLToPath(import.meta.url));
let urls=new Map(), downloads=[], counter=0, raw=null;
class E {
 constructor(tag){this.tag=tag;this.children=[];this.listeners={};this.dataset={};this.value='';this.textContent='';}
 append(...nodes){for(const n of nodes){this.children.push(n);if(this.tag==='select'&&this.children.length===1)this.value=n.value;}}
 setAttribute(k,v){this[k]=v;} removeAttribute(k){delete this[k];} addEventListener(k,f){this.listeners[k]=f;} focus(){} click(){if(this.tag==='a')downloads.push(urls.get(this.href));}
}
const roots=Object.fromEntries(['items','status','save','export','backup'].map(k=>[k,new E('div')]));
const doc={querySelector(s){return roots[s.slice(1)]},createElement(tag){return new E(tag)}};
const storage={getItem(){return raw},setItem(_k,v){raw=v}};
const context={document:doc,window:{localStorage:storage,addEventListener(){}},navigator:{locks:{request:async(_k,f)=>f()}},crypto:crypto.webcrypto,Blob,Uint8Array,Array,JSON,Set,Error,console,
 URL:{createObjectURL(blob){const k='blob:'+(++counter);urls.set(k,blob);return k;},revokeObjectURL(){}},setTimeout(){},fetch:async(p,opts)=>{assert.equal(opts.redirect,'error');const b=fs.readFileSync(path.join(here,p));return {ok:true,arrayBuffer:async()=>b.buffer.slice(b.byteOffset,b.byteOffset+b.byteLength)}}};
vm.runInNewContext(fs.readFileSync(path.join(here,'storage.js'),'utf8'),context);
vm.runInNewContext(fs.readFileSync(path.join(here,'app.js'),'utf8'),context);
function descendants(e,tag){return [...(e.tag===tag?[e]:[]),...e.children.flatMap(n=>descendants(n,tag))]}
assert.equal(descendants(roots.items,'section').length,3);assert.equal(descendants(roots.items,'details').length,12);
const selections=descendants(roots.items,'select'),notes=descendants(roots.items,'textarea'),buttons=descendants(roots.items,'button');
assert.equal(selections.length,36);assert.equal(notes.length,36);assert.equal(buttons.length,36);
notes[0].value='未決備註';notes[0].listeners.input();await roots.export.onclick();assert.equal(downloads.length,1);
let data=JSON.parse(await downloads.at(-1).text());assert.equal(data.items.length,36);assert.equal(data.items[0].decision,'pending');assert.equal(data.items[0].note,'未決備註');assert.equal(data.items.filter(x=>x.decision==='pass').length,0);
selections[0].value='pass';selections[0].listeners.input();await roots.export.onclick();assert.equal(downloads.length,1);
await buttons[0].listeners.click();await roots.export.onclick();assert.equal(downloads.length,2);data=JSON.parse(await downloads.at(-1).text());assert.equal(data.items[0].decision,'pass');assert.equal(data.items.filter(x=>x.decision==='pending').length,35);
selections[1].value='modify';selections[1].listeners.input();await roots.export.onclick();assert.equal(downloads.length,2);notes[1].value='修改建議';notes[1].listeners.input();await roots.save.onclick();assert.ok(raw);await roots.export.onclick();assert.equal(downloads.length,3);data=JSON.parse(await downloads.at(-1).text());assert.equal(data.items.filter(x=>x.decision==='modify').length,1);assert.equal(data.items.filter(x=>x.decision==='pending').length,34);
console.log('ok: 3×4 groups, 36 controls, pending notes, per-file SHA pass guard, single-item decisions, save/export; fake DOM only');
