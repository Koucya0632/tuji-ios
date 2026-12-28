'use strict';
const ITEMS=[{"label":"\u65e5\u672c\u9280\u884c\uff1a\u5e33\u6236\u7528\u9014 p2","id":"bank-account-opening.purpose.draft-new-0d07b7517296","scene_id":"bank-account-opening","question_id":"bank-account-opening.purpose","text":"\u3053\u306e\u53e3\u5ea7\u3092\u3069\u306e\u3088\u3046\u306b\u4f7f\u3046\u4e88\u5b9a\u3067\u3059\u304b\u3002","source_sha256":"6cd04553e489718651292c9cf739e1987eafdd9658adc02bffadf50fbb7d2b55","audio_sha256":"c910f0f9658097ca91f531f98019e7cfee719f936fbef41426489dc881056d67","audio_bytes":10944,"audio_path":"../five-rewrite-tts-dry-prep-2026-12-20/results/bank-account-opening.purpose.draft-new-0d07b7517296.mp3","locale":"ja-JP","voice":"ja-JP-Chirp3-HD-Kore","requested_rate":1.0,"requires_mix":false},{"label":"\u65e5\u672c\u8a3a\u6240\uff1a\u7b49\u5019\u53eb\u540d p3","id":"clinic-reception.wait.draft-new-1d1fd0bca17a","scene_id":"clinic-reception","question_id":"clinic-reception.wait","text":"\u304a\u540d\u524d\u3092\u304a\u547c\u3073\u3059\u308b\u307e\u3067\u3001\u3053\u3061\u3089\u3067\u304a\u5f85\u3061\u304f\u3060\u3055\u3044\u3002","source_sha256":"eaa4eb6fdc44982a309766a00d6e1c7cd1952dbb7d2e4c2b2ab4f1e6c921ff42","audio_sha256":"e6c7e109c6907f8b5e75f27c13d7d2c9147f149a14d1cd9b61952766688e7962","audio_bytes":11616,"audio_path":"../five-rewrite-tts-dry-prep-2026-12-20/results/clinic-reception.wait.draft-new-1d1fd0bca17a.mp3","locale":"ja-JP","voice":"ja-JP-Chirp3-HD-Kore","requested_rate":1.25,"requires_mix":true},{"label":"\u6fb3\u6d32\u5165\u8077\uff1a\u9000\u4f11\u91d1 p3","id":"au-onboarding-paperwork.super.draft-new-228e92cf37b1","scene_id":"au-onboarding-paperwork","question_id":"au-onboarding-paperwork.super","text":"Have you already got a super fund?","source_sha256":"3340f10d6974f53a69993eea4d8ff70a47b6707c77184c2a00d217a4a9a66ca6","audio_sha256":"a42e58811b618244e5d51ef3ceb2e2d664e4a957578bceac93902ece500a4072","audio_bytes":5472,"audio_path":"../five-rewrite-tts-dry-prep-2026-12-20/results/au-onboarding-paperwork.super.draft-new-228e92cf37b1.mp3","locale":"en-AU","voice":"en-AU-Chirp3-HD-Orus","requested_rate":1.25,"requires_mix":true},{"label":"\u6fb3\u6d32\u8a3a\u6240\uff1a\u770b\u8a3a\u8cbb\u7528 p3","id":"au-gp-reception.fees.draft-new-91f25bbc468f","scene_id":"au-gp-reception","question_id":"au-gp-reception.fees","text":"The fee is eighty dollars. Pay here first, then claim with your OSHC insurer.","source_sha256":"10dfcc559e6ecb6ad1379da4d436440b797392ff11c36e8ac1eb0c7fc63d7edc","audio_sha256":"4517e0004b9c9e6fd32954906c2bfcc2cad2a0aecc32f8a95141a3f9848cce2d","audio_bytes":15744,"audio_path":"../five-rewrite-tts-dry-prep-2026-12-20/results/au-gp-reception.fees.draft-new-91f25bbc468f.mp3","locale":"en-AU","voice":"en-AU-Chirp3-HD-Orus","requested_rate":1.25,"requires_mix":true},{"label":"\u6fb3\u6d32\u5408\u79df\uff1a\u4f4f\u6236\u4eba\u6578 p3","id":"au-share-house-inspection.residents.draft-new-583293f995dc","scene_id":"au-share-house-inspection","question_id":"au-share-house-inspection.residents","text":"Two other people live in this house.","source_sha256":"5c9bfdc2675ebccd72e7756c734b34540294aa2a84e7771982b1c50384ccdf4a","audio_sha256":"4bad7369417e988f4861f528cfe32c24fc1a97617c838db0263460ce81ee8752","audio_bytes":7776,"audio_path":"../five-rewrite-tts-dry-prep-2026-12-20/results/au-share-house-inspection.residents.draft-new-583293f995dc.mp3","locale":"en-AU","voice":"en-AU-Chirp3-HD-Orus","requested_rate":1.25,"requires_mix":true}];
const MANIFEST='fa4c9abe4057fb15bb51bd7baaf63a84b3c3b20aaedd437441149843018ebf92';
const PAGE='five-dry-review-v1', KEY='tuji.five-dry-review.2026-12-20.v1';
const container=document.querySelector('#items'), status=document.querySelector('#status');
const verified=new Set(), controls=[];
let editGeneration=0;
function element(tag,text){const e=document.createElement(tag);if(text!==undefined)e.textContent=text;return e;}
for(const [i,item] of ITEMS.entries()){
  const section=element('section');section.append(element('h2',item.label));
  const phrase=element('p',item.text);phrase.lang=item.locale;section.append(phrase);
  section.append(element('p',item.requires_mix?'此 p3 是乾聲，尚缺環境音；通過只適用此乾聲，不代表混音或發布通過。':'此 p2 是乾聲；通過後仍須整合，不代表正式發布通過。'));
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
document.querySelector('#export').onclick=async()=>{if(!valid())return;const generation=editGeneration;let state=await store.stateForExport();if(!valid())return;if(generation!==editGeneration&&state==='saved')state='unsaved_draft';const decisions=read();const items=ITEMS.map((item,i)=>({...item,decision:decisions[i].decision,note:decisions[i].note}));download(JSON.stringify({schema:1,page:PAGE,manifest_sha256:MANIFEST,storage_state:state,items},null,2),'five-dry-review-2026-12-20.json');status.textContent='已建立 '+state+' 匯出檔；請自行交回。';};
document.querySelector('#backup').onclick=()=>{try{const raw=store.backup();if(raw===null){status.textContent='沒有本頁暫存。';return;}download(raw,'five-dry-review-raw-backup.json');}catch{status.textContent='無法讀取原始暫存。';}};
