# coding: utf-8
import base64, concurrent.futures, hashlib, json, os, pathlib, re, subprocess, urllib.request, time, wave
import numpy as np
P=pathlib.Path(__file__).resolve().parent; B=P.parent; ROOT=B.parents[2]
if (P/'manifest.json').exists(): raise SystemExit('manifest exists: refusing to overwrite locked output')
draft=B/'draft-v5.md'; s=draft.read_text(); pat=r'^\| ((?:bank-account-opening|university-international-office|university-class|real-estate-agent|clinic-reception)\.[a-z-]+) \| (.+) \| (.+) \| (.+) \| (.+) \|$'; rows=re.findall(pat,s,re.M)
assert len(rows)==31
key=os.getenv('GOOGLE_TTS_API_KEY','').strip()
if not key:
 for line in (ROOT/'tuji-web/.env.local').read_text().splitlines():
  m=re.match(r'\s*(?:export\s+)?GOOGLE_TTS_API_KEY\s*=\s*(.*)',line)
  if m:key=m.group(1).strip().strip('"\'');break
if not key:raise SystemExit('TTS credential unavailable')
rawdir=P/'raw';rawdir.mkdir(exist_ok=True);outdir=P/'audio';outdir.mkdir(exist_ok=True)
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def synth(job):
 ident,txt,role=job; dest=rawdir/(ident+'.mp3')
 if dest.exists() and dest.stat().st_size>500:return
 body={'input':{'text':txt},'voice':{'languageCode':'ja-JP','name':'ja-JP-Chirp3-HD-Kore' if role=='response' else 'ja-JP-Chirp3-HD-Aoede'},'audioConfig':{'audioEncoding':'MP3'}}
 req=urllib.request.Request('https://texttospeech.googleapis.com/v1/text:synthesize',data=json.dumps(body,ensure_ascii=False).encode(),headers={'Content-Type':'application/json','X-Goog-Api-Key':key})
 for attempt in range(3):
  try:
   with urllib.request.urlopen(req,timeout=60) as r: audio=base64.b64decode(json.load(r)['audioContent'])
   if len(audio)<500:raise ValueError('empty audio')
   dest.write_bytes(audio);return
  except Exception as e:
   if attempt==2:raise RuntimeError('synthesis failed for '+ident+'; '+type(e).__name__)
   time.sleep(2+attempt)
def run(args):return subprocess.run(args,check=True,stdout=subprocess.PIPE,stderr=subprocess.PIPE)
def decode(path,fast=False):
 a=['ffmpeg','-v','error','-i',str(path)]+(['-af','atempo=1.25,asetpts=N/SR/TB'] if fast else [])+['-ac','1','-ar','48000','-f','f32le','-']
 return np.frombuffer(run(a).stdout,dtype='<f4').astype(np.float64)
def peak(path):
 z=run(['ffmpeg','-nostats','-hide_banner','-i',str(path),'-filter_complex','ebur128=peak=true','-f','null','-']).stderr.decode()
 hits=re.findall(r'Peak:\s*(-?\d+(?:\.\d+)?)\s*dBFS',z); assert hits;return float(hits[-1])
def rms(x):return float(np.sqrt(np.mean(x*x)))
jobs=[];skip={'bank-account-opening.card-delivery'}
for q,ctx,forms,answer,ex in rows:
 if q in skip:continue
 for k,text in enumerate(forms.split('／'),1):jobs.append((q+'.p'+str(k),text,'p'+str(k)))
 text=answer.split('。')[0]+'。' if '。' in answer else ''
 if 'わかりました。' in answer:text='わかりました。'
 if text and re.search('[ぁ-んァ-ン]',text):jobs.append((q+'.response',text,'response'))
assert len(jobs)>=110 and sum(j[2]=='p3' for j in jobs)==30
with concurrent.futures.ThreadPoolExecutor(max_workers=5) as pool:
 list(pool.map(synth,jobs))
print('Synthesized',len(jobs),'unique IDs; building and checking',flush=True)
bedmap={'bank-account-opening':'move','university-international-office':'move','university-class':'tutorial','real-estate-agent':'move','clinic-reception':'move'}
manifest=[]
for ident,text,role in jobs:
 src=rawdir/(ident+'.mp3'); original=decode(src);assert len(original)>0
 dest=outdir/(ident+'.mp3'); scene=ident.split('.')[0];j={'id':ident,'text':text,'role':role,'voice':'ja-JP-Chirp3-HD-Kore' if role=='response' else 'ja-JP-Chirp3-HD-Aoede','raw_file':str(src.relative_to(P)),'raw_sha256':sha(src)}
 if role=='p3':
  bed=ROOT/'docs/content/scenes-three-audiences/final-mix-v1/beds'/(bedmap[scene]+'.wav');v=decode(src,True);b=decode(bed);pad=14400;v=np.pad(v,(pad,pad));assert len(b)>=len(v) and rms(b)>0 and rms(v)>0;b=b[:len(v)];b*=rms(v)/(10**(22/20)*rms(b));mix=v+b;mix*=min(1,0.60/max(abs(mix)));wav=outdir/(ident+'.tmp.wav')
  with wave.open(str(wav),'wb') as f:f.setnchannels(1);f.setsampwidth(2);f.setframerate(48000);f.writeframes((np.clip(mix,-1,1)*32767).astype('<i2').tobytes())
  run(['ffmpeg','-v','error','-y','-i',str(wav),'-codec:a','libmp3lame','-b:a','192k',str(dest)]);wav.unlink();j.update(bed_file=str(bed.relative_to(ROOT)),bed_sha256=sha(bed),speed='atempo=1.25',bed_rms_below_voice_db=22,source_samples=len(original),accelerated_samples=len(v)-2*pad,padding_each_samples=pad)
 else:
  run(['ffmpeg','-v','error','-y','-i',str(src),'-af','volume=0.65','-ac','1','-ar','48000','-codec:a','libmp3lame','-b:a','192k',str(dest)])
 result=decode(dest);assert len(result)>0;tp=peak(dest);assert tp<=-1.0,(ident,tp)
 j.update(file=str(dest.relative_to(P)),sha256=sha(dest),samples=len(result),true_peak_dbtp=tp,fully_decoded=True);manifest.append(j)
manifest.sort(key=lambda x:x['id']);(P/'manifest.json').write_text(json.dumps({'status':'候選；未經逐段聽審、母語或 App 驗收','source_draft_sha256':sha(draft),'excluded_questions':list(skip),'synthesis':'Google Cloud Text-to-Speech; speaker and learner voices are synthetic, subject to provider terms','ambience':'固定種子合成，非現場收音；來源 final-mix-v1 README；未聽審','jobs':manifest},ensure_ascii=False,indent=2)+'\n')
print('PASS',len(manifest),'files, fully decoded, max true peak',max(x['true_peak_dbtp'] for x in manifest),flush=True)
