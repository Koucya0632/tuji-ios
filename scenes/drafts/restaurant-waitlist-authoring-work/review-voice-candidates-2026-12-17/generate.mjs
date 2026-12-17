import fs from 'node:fs';
import path from 'node:path';
import crypto from 'node:crypto';
import {fileURLToPath} from 'node:url';
const dir=path.dirname(fileURLToPath(import.meta.url));
const out=path.join(dir,'audio'), report=path.join(dir,'manifest.json');
if(fs.existsSync(out)||fs.existsSync(report))throw Error('Output exists; refusing overwrite');
const config='/Users/rex/Desktop/tuji/tuji-web/.env.local';
const line=fs.readFileSync(config,'utf8').split('\n').find(x=>/^\s*(export\s+)?GOOGLE_TTS_API_KEY\s*=/.test(x));
const key=process.env.GOOGLE_TTS_API_KEY?.trim()||line?.split('=').slice(1).join('=').trim().replace(/^["']|["']$/g,'');
if(!key)throw Error('TTS credential unavailable');
const scenePath=path.join(dir,'..','scene-working.json'),src=fs.readFileSync(scenePath),scene=JSON.parse(src),jobs=[];
for(const qid of ['restaurant-waitlist.party-size','restaurant-waitlist.reservation','restaurant-waitlist.write-name']){
 const q=scene.questions.find(q=>q.id===qid);if(!q||q.phrasings.length!==3||q.phrasings.some(x=>x.voice!=='ja-JP-Chirp3-HD-Aoede'))throw Error('Source does not match pinned voice conditions');
 for(const index of [1,2]){let p=q.phrasings[index];if(!p.text)throw Error('Missing text');jobs.push({question_id:qid,phrasing_index:index,source_label:`p${index+1}`,text:p.text,rate:index===1?1:1.25});}
}
fs.mkdirSync(out);const manifest={status:'unreviewed_isolated_not_releasable',sourceSceneSha256:crypto.createHash('sha256').update(src).digest('hex'),provider:'Google Cloud Text-to-Speech',locale:'ja-JP',voice:'ja-JP-Chirp3-HD-Kore',encoding:'MP3',background:'none',cost:'unknown',records:[]};
const save=()=>fs.writeFileSync(report,JSON.stringify(manifest,null,2)+'\n');save();
for(const job of jobs){
 const body={input:{text:job.text},voice:{languageCode:'ja-JP',name:manifest.voice},audioConfig:{audioEncoding:'MP3',speakingRate:job.rate}};
 let response;try{response=await fetch('https://texttospeech.googleapis.com/v1/text:synthesize',{method:'POST',headers:{'Content-Type':'application/json','X-Goog-Api-Key':key},body:JSON.stringify(body),signal:AbortSignal.timeout(60000)});}catch{manifest.failure={question_id:job.question_id,source_label:job.source_label,reason:'network_or_timeout'};save();throw Error('TTS request failed; completed files retained');}
 if(!response.ok){manifest.failure={question_id:job.question_id,source_label:job.source_label,httpStatus:response.status};save();throw Error('TTS HTTP '+response.status);}
 const result=await response.json(),bytes=Buffer.from(result.audioContent||'','base64');if(bytes.length<256){manifest.failure={question_id:job.question_id,source_label:job.source_label,reason:'empty_or_short'};save();throw Error('Short response');}
 const name=job.question_id+'.'+job.source_label+'.new-kore.mp3';fs.writeFileSync(path.join(out,name),bytes,{flag:'wx'});manifest.records.push({question_id:job.question_id,phrasing_index:job.phrasing_index,source_label:job.source_label,text:job.text,voice:manifest.voice,requested_rate:job.rate,first_voice:'ja-JP-Chirp3-HD-Aoede',file:'audio/'+name,bytes:bytes.length,sha256:crypto.createHash('sha256').update(bytes).digest('hex'),ambience:'none',acceptance:'unreviewed'});save();
}
console.log('Completed '+manifest.records.length+' isolated requests; cost unknown.');
