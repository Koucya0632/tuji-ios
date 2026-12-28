'use strict';
const ITEMS=[{"label":"\u65e5\u672c\u9762\u8a66\uff1a\u5230\u8077\u65e5 p2","id":"part-time-job-interview.start.draft-kore-p2-917b0fea756d","scene_id":"part-time-job-interview","question_id":"part-time-job-interview.start","text":"\u304a\u4ed5\u4e8b\u306f\u3044\u3064\u304b\u3089\u59cb\u3081\u3089\u308c\u307e\u3059\u304b\u3002","source_sha256":"eda167fcfc187ec58cc7148b12f797179a99c219c96a540b913b1528a9013535","audio_sha256":"385aa3634aa24461ec18fbfb2612ddcaa3c10553029b7cb317a644bf2f191780","audio_bytes":8832,"audio_path":"../jp-interview-five-kore-tts-prep-2026-12-21/results/part-time-job-interview.start.draft-kore-p2-917b0fea756d.mp3","locale":"ja-JP","voice":"ja-JP-Chirp3-HD-Kore","requested_rate":1.0,"requires_mix":false},{"label":"\u65e5\u672c\u9762\u8a66\uff1a\u53ef\u5de5\u4f5c\u6642\u9593 p2","id":"part-time-job-interview.availability.draft-kore-p2-c188ebb4fbe7","scene_id":"part-time-job-interview","question_id":"part-time-job-interview.availability","text":"\u4e00\u9031\u9593\u3067\u4f55\u65e5\u3001\u4f55\u66dc\u65e5\u306b\u5165\u308c\u307e\u3059\u304b\u3002","source_sha256":"eda167fcfc187ec58cc7148b12f797179a99c219c96a540b913b1528a9013535","audio_sha256":"79d4ac90f2a1f8901d1af2a22fc55031032fc4671d00c24eb038a47557b4c068","audio_bytes":15552,"audio_path":"../jp-interview-five-kore-tts-prep-2026-12-21/results/part-time-job-interview.availability.draft-kore-p2-c188ebb4fbe7.mp3","locale":"ja-JP","voice":"ja-JP-Chirp3-HD-Kore","requested_rate":1.0,"requires_mix":false},{"label":"\u65e5\u672c\u9762\u8a66\uff1a\u65e5\u8a9e\u80fd\u529b p2","id":"part-time-job-interview.japanese.draft-kore-p2-03cbbe7a2ad2","scene_id":"part-time-job-interview","question_id":"part-time-job-interview.japanese","text":"\u65e5\u672c\u8a9e\u3067\u306e\u4f1a\u8a71\u306f\u3069\u306e\u7a0b\u5ea6\u3067\u304d\u307e\u3059\u304b\u3002","source_sha256":"eda167fcfc187ec58cc7148b12f797179a99c219c96a540b913b1528a9013535","audio_sha256":"a070a8e2bc2c7bcb5a992a8db688f181fc2807328b95ac8c44b4f62cfb69ba97","audio_bytes":10944,"audio_path":"../jp-interview-five-kore-tts-prep-2026-12-21/results/part-time-job-interview.japanese.draft-kore-p2-03cbbe7a2ad2.mp3","locale":"ja-JP","voice":"ja-JP-Chirp3-HD-Kore","requested_rate":1.0,"requires_mix":false},{"label":"\u65e5\u672c\u9762\u8a66\uff1a\u5de5\u4f5c\u7d93\u9a57 p2","id":"part-time-job-interview.experience.draft-kore-p2-95315beea8bf","scene_id":"part-time-job-interview","question_id":"part-time-job-interview.experience","text":"\u98f2\u98df\u5e97\u3067\u306e\u52e4\u52d9\u7d4c\u9a13\u306f\u3042\u308a\u307e\u3059\u304b\u3002","source_sha256":"eda167fcfc187ec58cc7148b12f797179a99c219c96a540b913b1528a9013535","audio_sha256":"ff59ed3ac6201716385b1cc987fdd1881d799e6753440c61ada0b381fcdb19de","audio_bytes":11424,"audio_path":"../jp-interview-five-kore-tts-prep-2026-12-21/results/part-time-job-interview.experience.draft-kore-p2-95315beea8bf.mp3","locale":"ja-JP","voice":"ja-JP-Chirp3-HD-Kore","requested_rate":1.0,"requires_mix":false},{"label":"\u65e5\u672c\u9762\u8a66\uff1a\u901a\u52e4\u65b9\u5f0f p2","id":"part-time-job-interview.commute.draft-kore-p2-9b698250fb23","scene_id":"part-time-job-interview","question_id":"part-time-job-interview.commute","text":"\u901a\u52e4\u306b\u306f\u4f55\u3092\u4f7f\u3044\u307e\u3059\u304b\u3002","source_sha256":"eda167fcfc187ec58cc7148b12f797179a99c219c96a540b913b1528a9013535","audio_sha256":"b91809ccd4c793349a96628e67bd6ce4010f31d5a936bbf08ac2d4b5671172e2","audio_bytes":8256,"audio_path":"../jp-interview-five-kore-tts-prep-2026-12-21/results/part-time-job-interview.commute.draft-kore-p2-9b698250fb23.mp3","locale":"ja-JP","voice":"ja-JP-Chirp3-HD-Kore","requested_rate":1.0,"requires_mix":false}];
const MANIFEST='f5f87c76e474ef8758cd7c8fbeb47974cce7aa3031a33f1d8465ad56fe2207dd';
const PAGE='jp-interview-five-kore-dry-review-v1', KEY='tuji.jp-interview-five-kore-dry-review.2026-12-21.v1';
const container=document.querySelector('#items'), status=document.querySelector('#status');
const verified=new Set(), controls=[];
let editGeneration=0;
function element(tag,text){const e=document.createElement(tag);if(text!==undefined)e.textContent=text;return e;}
for(const [i,item] of ITEMS.entries()){
  const section=element('section');section.append(element('h2',item.label));
  const phrase=element('p',item.text);phrase.lang=item.locale;section.append(phrase);
  section.append(element('p','此 p2 是候選乾聲；通過僅適用此檔案，不代表正式發布、權利或整場通過。'));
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
document.querySelector('#export').onclick=async()=>{if(!valid())return;const generation=editGeneration;let state=await store.stateForExport();if(!valid())return;if(generation!==editGeneration&&state==='saved')state='unsaved_draft';const decisions=read();const items=ITEMS.map((item,i)=>({...item,decision:decisions[i].decision,note:decisions[i].note}));download(JSON.stringify({schema:1,page:PAGE,manifest_sha256:MANIFEST,storage_state:state,items},null,2),'jp-interview-five-kore-dry-review-2026-12-21.json');status.textContent='已建立 '+state+' 匯出檔；請自行交回。';};
document.querySelector('#backup').onclick=()=>{try{const raw=store.backup();if(raw===null){status.textContent='沒有本頁暫存。';return;}download(raw,'jp-interview-five-kore-dry-review-raw-backup.json');}catch{status.textContent='無法讀取原始暫存。';}};
