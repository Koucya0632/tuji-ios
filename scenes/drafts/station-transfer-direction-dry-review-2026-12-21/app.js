'use strict';
const ITEMS=[{"label":"\u8eca\u7ad9\u8f49\u4e58\uff1a\u65b9\u5411 p2","id":"station-transfer.direction.p2.new-kore","original_id":"station-transfer.direction.p2","scene_id":"station-transfer","question_id":"station-transfer.direction","text":"\u53f3\u306e\u968e\u6bb5\u3092\u4e0a\u304c\u308b\u3068\uff12\u756a\u30db\u30fc\u30e0\u3067\u3059\u3002","source_sha256":"d5f3552df9bd5166d5824f378a21dee1a21f2d2737418bdbec40206cbe0cfce7","audio_sha256":"8be84f9c291c70086db038899d2b73d0251b66d8dc64a067b017dee7bb27676f","audio_bytes":12192,"audio_path":"../station-transfer-direction-tts-prep-2026-12-21/results/station-transfer.direction.p2.new-kore.mp3","locale":"ja-JP","voice":"ja-JP-Chirp3-HD-Kore","requested_rate":1,"requires_mix":false},{"label":"\u8eca\u7ad9\u8f49\u4e58\uff1a\u65b9\u5411 p3","id":"station-transfer.direction.p3.new-kore","original_id":"station-transfer.direction.p3","scene_id":"station-transfer","question_id":"station-transfer.direction","text":"\uff12\u756a\u30db\u30fc\u30e0\u3078\u306f\u53f3\u306e\u968e\u6bb5\u3092\u304a\u4e0a\u304c\u308a\u304f\u3060\u3055\u3044\u3002","source_sha256":"d5f3552df9bd5166d5824f378a21dee1a21f2d2737418bdbec40206cbe0cfce7","audio_sha256":"5d8ca53f8dcce7ed0d2867af8c0e89ac154d33ed0dde4b0107d7db2536cb7419","audio_bytes":9792,"audio_path":"../station-transfer-direction-tts-prep-2026-12-21/results/station-transfer.direction.p3.new-kore.mp3","locale":"ja-JP","voice":"ja-JP-Chirp3-HD-Kore","requested_rate":1.25,"requires_mix":true}];
const MANIFEST='a8a044f6a4d55343a961f23ead6a6672427bc1f21e7376d4d9a961b527d1b9cd';
const PAGE='station-direction-dry-review-v1', KEY='tuji.station-direction-dry-review.2026-12-21.v1';
const container=document.querySelector('#items'), status=document.querySelector('#status');
const verified=new Set(), controls=[];
let editGeneration=0;
function element(tag,text){const e=document.createElement(tag);if(text!==undefined)e.textContent=text;return e;}
for(const [i,item] of ITEMS.entries()){
  const section=element('section');section.append(element('h2',item.label));
  const phrase=element('p',item.text);phrase.lang=item.locale;section.append(phrase);
  section.append(element('p',item.requires_mix?'此 p3 是候選乾聲，尚未混音床；通過僅適用此檔案。':'此 p2 是候選乾聲；通過僅適用此檔案。'));
  section.append(element('p','速度為請求值，音權及正式發布仍待核。'));
  const verify=element('button','核對檔案並載入播放器');verify.type='button';
  const hint=element('span',' 尚未核對');hint.setAttribute('role','status');
  const audio=element('audio');audio.controls=true;audio.preload='none';audio.setAttribute('aria-label',item.label);
  const label=element('label','審查決定 '), select=element('select');
  for(const [value,text] of [['pending','未決'],['pass','通過此乾聲'],['modify','需修改（請寫意見）'],['later','稍後']]){const option=element('option',text);option.value=value;select.append(option);} label.append(select);
  const noteLabel=element('label','意見'), note=element('textarea');note.rows=3;noteLabel.append(note);
  section.append(verify,hint,audio,label,noteLabel);container.append(section);controls.push({select,note});
  verify.addEventListener('click',async()=>{
    verify.disabled=true;hint.textContent=' 正在核對檔案…';verified.delete(item.id);
    try{
      const response=await fetch(item.audio_path,{redirect:'error'});if(!response.ok)throw Error('file');
      const bytes=await response.arrayBuffer();const digest=await crypto.subtle.digest('SHA-256',bytes);
      const actual=Array.from(new Uint8Array(digest),n=>n.toString(16).padStart(2,'0')).join('');
      if(actual!==item.audio_sha256||bytes.byteLength!==item.audio_bytes)throw Error('hash');
      if(audio.dataset.url)URL.revokeObjectURL(audio.dataset.url);
      const url=URL.createObjectURL(new Blob([bytes],{type:'audio/mpeg'}));audio.dataset.url=url;audio.src=url;
      verified.add(item.id);hint.textContent=' 已核對；請手動播放。';
    }catch{audio.removeAttribute('src');hint.textContent=' 無法核對；請用本機 HTTP 開啟並確認檔案未更動。';}
    finally{verify.disabled=false;}
  });
}
const read=()=>ITEMS.map((item,i)=>({id:item.id,decision:controls[i].select.value,note:controls[i].note.value}));
const restore=items=>items.forEach((v,i)=>{controls[i].select.value=v.decision;controls[i].note.value=v.note;});
let storage;try{storage=window.localStorage;}catch{storage={getItem(){throw Error('storage');},setItem(){throw Error('storage');}};}
const store=makeReviewStore({key:KEY,page:PAGE,manifest:MANIFEST,ids:ITEMS.map(x=>x.id),storage,locks:navigator.locks,read,restore,notify:t=>status.textContent=t,ready:valid});
function valid(){for(let i=0;i<ITEMS.length;i++){const c=controls[i];if(c.select.value==='modify'&&!c.note.value.trim()){status.textContent='請填寫需要修改的具體意見。';c.note.focus();return false;}if(c.select.value==='pass'&&!verified.has(ITEMS[i].id)){status.textContent='請先核對每個標為通過的檔案。';return false;}}return true;}
for(const c of controls)for(const e of [c.select,c.note])e.addEventListener('input',()=>{editGeneration++;store.changed();status.textContent='目前有未暫存修改。';});
window.addEventListener('beforeunload',e=>{if(store.isDirty()){e.preventDefault();e.returnValue='';}});
function download(text,name){const url=URL.createObjectURL(new Blob([text],{type:'application/json'}));const a=element('a');a.href=url;a.download=name;a.click();setTimeout(()=>URL.revokeObjectURL(url),1000);}
document.querySelector('#save').onclick=async()=>{if(!valid())return;const result=await store.save();status.textContent=result==='saved'?'已暫存本頁；尚未傳送。':'無法安全暫存（'+result+'）；可匯出草稿。';};
document.querySelector('#export').onclick=async()=>{if(!valid())return;const generation=editGeneration;let state=await store.stateForExport();if(!valid())return;if(generation!==editGeneration&&state==='saved')state='unsaved_draft';const decisions=read();const items=ITEMS.map((item,i)=>({...item,decision:decisions[i].decision,note:decisions[i].note}));download(JSON.stringify({schema:1,page:PAGE,manifest_sha256:MANIFEST,storage_state:state,items},null,2),'station-direction-dry-review-2026-12-21.json');status.textContent='已建立 '+state+' 匯出檔；請自行交回。';};
document.querySelector('#backup').onclick=()=>{try{const raw=store.backup();if(raw===null){status.textContent='沒有本頁暫存。';return;}download(raw,'station-direction-dry-review-raw-backup.json');}catch{status.textContent='無法讀取原始暫存。';}};
