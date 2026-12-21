'use strict';
const ITEMS=[{"label":"\u65e5\u672c\u9762\u8a66\uff1a\u53e3\u982d\u78ba\u8a8d\u3000p1","id":"part-time-job-interview.residence-oral-confirmation.draft-new-64a1fa03d28d","field":"phrasing","phrasing_index":0,"scene_id":"part-time-job-interview","question_id":"part-time-job-interview.residence-oral-confirmation","text":"\u5728\u7559\u8cc7\u683c\u3068\u3001\u5fc5\u8981\u306a\u5c31\u52b4\u306e\u8a31\u53ef\u306b\u3064\u3044\u3066\u53e3\u982d\u3067\u78ba\u8a8d\u3057\u3066\u3082\u3088\u308d\u3057\u3044\u3067\u3059\u304b\u3002","source_sha256":"c16b33a67ec10557fdab7abaa1205809b220155c9311adcf5953cfe2290e358a","audio_sha256":"687ec4405c03eba2231d097445eb9fb2c094698f2a13e64156c358608b854f8f","audio_bytes":24672,"audio_path":"../jp-interview-oral-tts-prep-2026-12-20/results/part-time-job-interview.residence-oral-confirmation.draft-new-64a1fa03d28d.mp3","locale":"ja-JP","voice":"ja-JP-Chirp3-HD-Aoede","requested_rate":1,"requires_mix":false},{"label":"\u65e5\u672c\u9762\u8a66\uff1a\u53e3\u982d\u78ba\u8a8d\u3000p2","id":"part-time-job-interview.residence-oral-confirmation.draft-new-88b4cb210188","field":"phrasing","phrasing_index":1,"scene_id":"part-time-job-interview","question_id":"part-time-job-interview.residence-oral-confirmation","text":"\u5728\u7559\u8cc7\u683c\u3084\u5c31\u52b4\u306b\u5fc5\u8981\u306a\u8a31\u53ef\u306b\u3064\u3044\u3066\u3001\u53e3\u982d\u3067\u304a\u4f3a\u3044\u3067\u304d\u307e\u3059\u304b\u3002","source_sha256":"c16b33a67ec10557fdab7abaa1205809b220155c9311adcf5953cfe2290e358a","audio_sha256":"14ab9b3d884d1be680abcaf23dc24b5c24781701001ba4ece02f8b8d47fe30a9","audio_bytes":19104,"audio_path":"../jp-interview-oral-tts-prep-2026-12-20/results/part-time-job-interview.residence-oral-confirmation.draft-new-88b4cb210188.mp3","locale":"ja-JP","voice":"ja-JP-Chirp3-HD-Kore","requested_rate":1,"requires_mix":false},{"label":"\u65e5\u672c\u9762\u8a66\uff1a\u53e3\u982d\u78ba\u8a8d\u3000p3","id":"part-time-job-interview.residence-oral-confirmation.draft-new-638b5417ba95","field":"phrasing","phrasing_index":2,"scene_id":"part-time-job-interview","question_id":"part-time-job-interview.residence-oral-confirmation","text":"\u304a\u4ed5\u4e8b\u306b\u5fc5\u8981\u306a\u5728\u7559\u8cc7\u683c\u3084\u8a31\u53ef\u306b\u3064\u3044\u3066\u3001\u53e3\u982d\u3067\u78ba\u8a8d\u3067\u304d\u307e\u3059\u304b\u3002","source_sha256":"c16b33a67ec10557fdab7abaa1205809b220155c9311adcf5953cfe2290e358a","audio_sha256":"5de7bfc6366bac8acbb1228a59924eb72ec8f29ccf1122e9ca371001041cc7aa","audio_bytes":17568,"audio_path":"../jp-interview-oral-tts-prep-2026-12-20/results/part-time-job-interview.residence-oral-confirmation.draft-new-638b5417ba95.mp3","locale":"ja-JP","voice":"ja-JP-Chirp3-HD-Kore","requested_rate":1.25,"requires_mix":true},{"label":"\u65e5\u672c\u9762\u8a66\uff1a\u53e3\u982d\u78ba\u8a8d\u3000\u56de\u61c9","id":"part-time-job-interview.residence-oral-confirmation.response","field":"response","phrasing_index":null,"scene_id":"part-time-job-interview","question_id":"part-time-job-interview.residence-oral-confirmation","text":"\u306f\u3044\u3001\u5fc5\u8981\u306a\u60c5\u5831\u3092\u304a\u4f1d\u3048\u3057\u307e\u3059\u3002","source_sha256":"c16b33a67ec10557fdab7abaa1205809b220155c9311adcf5953cfe2290e358a","audio_sha256":"88f1f269de01cd502f5eec5a7b1e1d1ef92f47e0ca2a9822aa92544333a0ec1b","audio_bytes":11232,"audio_path":"../jp-interview-oral-tts-prep-2026-12-20/results/part-time-job-interview.residence-oral-confirmation.response.mp3","locale":"ja-JP","voice":"ja-JP-Chirp3-HD-Orus","requested_rate":1,"requires_mix":false}];
const MANIFEST='56b9f7e4bf2d7cae06cfdde2f2a66ad51a48fe276670e54d65cb74c513544c72';
const PAGE='interview-oral-dry-review-v1', KEY='tuji.interview-oral-dry-review.2026-12-20.v1';
const container=document.querySelector('#items'), status=document.querySelector('#status');
const verified=new Set(), controls=[];
let editGeneration=0;
function element(tag,text){const e=document.createElement(tag);if(text!==undefined)e.textContent=text;return e;}
for(const [i,item] of ITEMS.entries()){
  const section=element('section');section.append(element('h2',item.label));
  const phrase=element('p',item.text);phrase.lang=item.locale;section.append(phrase);
  section.append(element('p',item.requires_mix?'此 p3 是乾聲，尚缺環境音；通過只適用此乾聲，不代表混音、法律審查或正式發布通過。':'此段是新乾聲；通過只適用此段，不代表法律審查或正式發布通過。'));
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
document.querySelector('#export').onclick=async()=>{if(!valid())return;const generation=editGeneration;let state=await store.stateForExport();if(!valid())return;if(generation!==editGeneration&&state==='saved')state='unsaved_draft';const decisions=read();const items=ITEMS.map((item,i)=>({...item,decision:decisions[i].decision,note:decisions[i].note}));download(JSON.stringify({schema:1,page:PAGE,manifest_sha256:MANIFEST,storage_state:state,items},null,2),'interview-oral-dry-review-2026-12-20.json');status.textContent='已建立 '+state+' 匯出檔；請自行交回。';};
document.querySelector('#backup').onclick=()=>{try{const raw=store.backup();if(raw===null){status.textContent='沒有本頁暫存。';return;}download(raw,'interview-oral-dry-review-raw-backup.json');}catch{status.textContent='無法讀取原始暫存。';}};
