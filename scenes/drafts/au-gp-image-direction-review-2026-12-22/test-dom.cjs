'use strict';
const assert=require('node:assert/strict'),fs=require('node:fs'),path=require('node:path'),{webcrypto}=require('node:crypto'),{JSDOM}=require('jsdom');
const root=__dirname, html=fs.readFileSync(path.join(root,'index.html'),'utf8');
const tick=()=>new Promise(r=>setTimeout(r,25));
async function run(corrupt=false){
 const dom=new JSDOM(html,{url:'http://localhost:8768/scenes/drafts/gp/',runScripts:'outside-only'}),w=dom.window,downloads=[];
 Object.defineProperty(w,'crypto',{value:webcrypto});Object.defineProperty(w.navigator,'locks',{value:{request:async(_k,fn)=>fn()}});w.TextDecoder=TextDecoder;
 w.fetch=async name=>{const b=fs.readFileSync(path.join(root,name));const bytes=corrupt&&name==='first-visit-v1.png'?Buffer.from('bad'):b;return {ok:true,arrayBuffer:async()=>bytes.buffer.slice(bytes.byteOffset,bytes.byteOffset+bytes.byteLength)}};
 w.Blob=class{constructor(parts){this.parts=parts}};w.URL.createObjectURL=b=>{downloads.push(b.parts.join(''));return 'blob:fake';};w.URL.revokeObjectURL=()=>{};w.HTMLAnchorElement.prototype.click=function(){};
 w.eval(fs.readFileSync(path.join(root,'storage.js'),'utf8'));w.eval(fs.readFileSync(path.join(root,'app.js'),'utf8'));await tick();
 if(corrupt){assert.match(w.document.querySelector('#integrity').textContent,/無法核對/);w.document.querySelector('#export').click();await tick();assert.equal(downloads.length,0);dom.window.close();return;}
 assert.match(w.document.querySelector('#integrity').textContent,/已核對/);assert.equal(w.document.querySelectorAll('main section').length,3);
 const select=(id,val)=>{const e=w.document.querySelector(`input[name="${id}"][value="${val}"]`);e.checked=true;e.dispatchEvent(new w.Event('input',{bubbles:true}));};
 select('first-medical-visit','direction');w.document.querySelector('#export').click();await tick();assert.equal(downloads.length,0);assert.match(w.document.querySelector('#status').textContent,/具體說明/);
 w.document.querySelector('[data-export="new-patient-form"]').click();await tick();assert.equal(downloads.length,1);let result=JSON.parse(downloads[0]);assert.equal(result.items.length,1);assert.equal(result.items[0].decision,'pending');assert.equal(result.storage_state,'unsaved_draft');assert.equal(result.items[0].images.length,2);
 const note=w.document.querySelector('#note-first-medical-visit');note.value='保留我的新方向';note.dispatchEvent(new w.Event('input',{bubbles:true}));select('sit-and-wait','blind-test-v2');w.document.querySelector('#save').click();await tick();assert.match(w.document.querySelector('#status').textContent,/已暫存/);w.document.querySelector('#export').click();await tick();result=JSON.parse(downloads[1]);assert.equal(result.items.length,3);assert.equal(result.items[0].note,'保留我的新方向');assert.equal(result.items[2].decision,'blind-test-v2');assert.equal(result.storage_state,'saved');dom.window.close();
}
(async()=>{await run();await run(true);console.log('OK: isolated DOM, source hashes, partial export, custom validation, saved state and tamper refusal');})().catch(e=>{console.error(e);process.exitCode=1;});
