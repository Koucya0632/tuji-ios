import fs from 'node:fs';
import path from 'node:path';
import crypto from 'node:crypto';
import {fileURLToPath} from 'node:url';
const dir=path.dirname(fileURLToPath(import.meta.url));
const out=path.join(dir,'audio');const report=path.join(dir,'manifest.json');
if(fs.existsSync(out)||fs.existsSync(report))throw Error('Candidate output already exists; refusing overwrite');
const config='/Users/rex/Desktop/tuji/tuji-web/.env.local';
const line=fs.readFileSync(config,'utf8').split('\n').find(x=>/^\s*(export\s+)?GOOGLE_TTS_API_KEY\s*=/.test(x));
const key=process.env.GOOGLE_TTS_API_KEY?.trim()||line?.split('=').slice(1).join('=').trim().replace(/^["']|["']$/g,'');
if(!key)throw Error('TTS credential unavailable');
const inputPath=path.join(dir,'..','scene-working.json');const inputBytes=fs.readFileSync(inputPath);const scene=JSON.parse(inputBytes);const jobs=[];
for(const q of scene.questions){for(const p of q.phrasings){if(p.role==='review'){if(!p.id||!p.text||!['normal','fast'].includes(p.speed))throw Error('Source metadata incomplete');jobs.push({id:p.id,text:p.text,rate:p.speed==='fast'?1.25:1,priorVoice:p.voice,priorAudio:p.audio});}}}
if(jobs.length!==12||new Set(jobs.map(x=>x.id)).size!==12||jobs.some(x=>x.priorVoice!=='ja-JP-Chirp3-HD-Aoede'))throw Error('Source does not match expected 12 review variants');
fs.mkdirSync(out);const records=[];const manifest={status:'unreviewed_isolated_not_releasable',sourceSceneSha256:crypto.createHash('sha256').update(inputBytes).digest('hex'),provider:'Google Cloud Text-to-Speech',locale:'ja-JP',voice:'ja-JP-Chirp3-HD-Kore',encoding:'MP3',background:'none',cost:'unknown',records};
function save(){fs.writeFileSync(report,JSON.stringify(manifest,null,2)+'\n',{flag:'w'});}
save();
for(const job of jobs){
 const body={input:{text:job.text},voice:{languageCode:'ja-JP',name:manifest.voice},audioConfig:{audioEncoding:'MP3',speakingRate:job.rate}};
 let response;try{response=await fetch('https://texttospeech.googleapis.com/v1/text:synthesize',{method:'POST',headers:{'Content-Type':'application/json','X-Goog-Api-Key':key},body:JSON.stringify(body),signal:AbortSignal.timeout(60000)});}catch{manifest.failure={id:job.id,reason:'network_or_timeout'};save();throw Error('TTS request failed; retained completed files');}
 if(!response.ok){manifest.failure={id:job.id,httpStatus:response.status};save();throw Error('TTS HTTP '+response.status+'; retained completed files');}
 const content=await response.json();const bytes=Buffer.from(content.audioContent||'','base64');if(bytes.length<256){manifest.failure={id:job.id,reason:'empty_or_short'};save();throw Error('TTS returned too few bytes');}
 const name=job.id+'.new-kore.mp3';fs.writeFileSync(path.join(out,name),bytes,{flag:'wx'});records.push({id:job.id,text:job.text,voice:manifest.voice,speakingRate:job.rate,firstVoice:job.priorVoice,priorAudio:job.priorAudio,file:'audio/'+name,bytes:bytes.length,sha256:crypto.createHash('sha256').update(bytes).digest('hex'),ambience:'none; p3 mix required',acceptance:'unreviewed'});save();
}
console.log('Completed '+records.length+' isolated TTS requests; cost unknown.');
