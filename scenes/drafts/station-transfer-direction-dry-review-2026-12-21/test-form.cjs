// Offline synthetic DOM; no browser profile, external network, playback or audio decoding.
const fs=require('node:fs'),path=require('node:path'),assert=require('node:assert/strict'),{webcrypto}=require('node:crypto'),{JSDOM}=require('jsdom');
(async()=>{
 const here=__dirname,manifest=JSON.parse(fs.readFileSync(path.join(here,'manifest.json')));
 const dom=new JSDOM(fs.readFileSync(path.join(here,'index.html'),'utf8'),{url:'http://127.0.0.1:9901/review/index.html',runScripts:'outside-only'});
 const w=dom.window;Object.defineProperty(w,'crypto',{value:webcrypto});Object.defineProperty(w.navigator,'locks',{value:{request:async(_key,fn)=>fn()}});
 w.fetch=async url=>{const item=manifest.items.find(x=>x.audio_path===url);if(!item)throw Error('unexpected network');const bytes=fs.readFileSync(path.resolve(here,url));return {ok:true,arrayBuffer:async()=>bytes.buffer.slice(bytes.byteOffset,bytes.byteOffset+bytes.byteLength)}};
 const blobs=new Map();let created=0,downloaded='';w.Blob=Blob;w.URL.createObjectURL=blob=>{const url='blob:fake-'+(++created);blobs.set(url,blob);return url;};w.URL.revokeObjectURL=()=>{};
 w.HTMLAnchorElement.prototype.click=function(){downloaded=this.href;};
 w.eval(fs.readFileSync(path.join(here,'storage.js'),'utf8'));w.eval(fs.readFileSync(path.join(here,'app.js'),'utf8'));
 const select=[...w.document.querySelectorAll('#items select')],notes=[...w.document.querySelectorAll('#items textarea')],buttons=[...w.document.querySelectorAll('#items button')];assert.equal(select.length,2);assert.equal(w.document.querySelectorAll('audio').length,2);
 const input=(e,value)=>{e.value=value;e.dispatchEvent(new w.Event('input',{bubbles:true}));};
 input(select[0],'pass');w.document.querySelector('#export').click();await new Promise(r=>setTimeout(r,0));assert.equal(downloaded,'');assert.match(w.document.querySelector('#status').textContent,/核對/);
 buttons[0].click();await new Promise(r=>setTimeout(r,20));assert.match(buttons[0].nextSibling.textContent,/已核對/);
 input(select[1],'modify');w.document.querySelector('#export').click();await new Promise(r=>setTimeout(r,0));assert.equal(downloaded,'');assert.match(w.document.querySelector('#status').textContent,/具體意見/);
 input(notes[1],'請調整');w.document.querySelector('#export').click();await new Promise(r=>setTimeout(r,20));assert.ok(downloaded);const receipt=JSON.parse(await blobs.get(downloaded).text());assert.equal(receipt.items[0].decision,'pass');assert.equal(receipt.items[1].decision,'modify');assert.equal(receipt.items[1].note,'請調整');assert.equal(receipt.storage_state,'unsaved_draft');assert.deepEqual(receipt.items.map(x=>x.audio_sha256),manifest.items.map(x=>x.audio_sha256));
 assert.equal(w.document.querySelectorAll('audio[autoplay]').length,0);dom.window.close();console.log('ok: synthetic form validation, individual decisions, export and no autoplay');
})().catch(e=>{console.error(e);process.exitCode=1;});
