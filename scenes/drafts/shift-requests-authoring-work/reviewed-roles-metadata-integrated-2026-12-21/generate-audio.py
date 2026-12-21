#!/usr/bin/env python3
"""Isolated draft media; source-binds and never overwrites. Not a listening review."""
import base64,concurrent.futures,hashlib,json,os,re,subprocess,time,urllib.request
from pathlib import Path
P=Path(__file__).resolve().parent;ROOT=P.parents[2];src=(P/'draft-v1.json').read_bytes();d=json.loads(src); out=P/'audio-draft-v1'; manifest=P/'audio-draft-v1-manifest.json'
if out.exists() or manifest.exists(): raise SystemExit('Output exists; refusing to overwrite')
out.mkdir(); key=os.getenv('GOOGLE_TTS_API_KEY','').strip()
if not key:
 for line in (ROOT/'tuji-web/.env.local').read_text().splitlines():
  m=re.match(r'\s*(?:export\s+)?GOOGLE_TTS_API_KEY\s*=\s*(.*)',line)
  if m:key=m.group(1).strip().strip('"\'');break
if not key:raise RuntimeError('TTS credential unavailable')
beds=ROOT/'docs/content/scenes-three-audiences/final-mix-v1/beds';bed_map={'part-time-job-interview':'move','first-shift':'move','shift-requests':'move','izakaya-floor-shift':'cafe','resort-housekeeping-shift':'move'}
jobs=[]
for s in d['scenes']:
 for q in s['questions']:
  for v in q['prompts']:jobs.append({'id':v['id'],'kind':'prompt','question_id':q['question_id'],'scene_id':s['scene_id'],'text':v['text'],'fast':v['role']=='review-fast'})
  jobs.append({'id':q['question_id']+'.response','kind':'response','question_id':q['question_id'],'scene_id':s['scene_id'],'text':q['short_response'],'fast':False})
assert len(jobs)==128

def produce(j):
 payload={'input':{'text':j['text']},'voice':{'languageCode':'ja-JP','name':'ja-JP-Chirp3-HD-'+('Orus' if j['kind']=='response' else 'Aoede')},'audioConfig':{'audioEncoding':'MP3'}}
 req=urllib.request.Request('https://texttospeech.googleapis.com/v1/text:synthesize',data=json.dumps(payload).encode(),headers={'Content-Type':'application/json','X-Goog-Api-Key':key})
 for attempt in range(3):
  try:
   with urllib.request.urlopen(req,timeout=50) as res:raw=base64.b64decode(json.load(res)['audioContent']);break
  except Exception:
   if attempt==2:raise
   time.sleep(attempt+2)
 rawpath=out/(j['id']+'.source.mp3');rawpath.write_bytes(raw)
 if j['fast']:
  dst=out/(j['id']+'.mp3');bed=beds/(bed_map[j['scene_id']]+'.wav')
  subprocess.run(['ffmpeg','-v','error','-y','-i',str(rawpath),'-stream_loop','-1','-i',str(bed),'-filter_complex','[0:a]atempo=1.25,adelay=300|300[voice];[1:a]volume=0.02[bed];[voice][bed]amix=inputs=2:duration=first:normalize=0','-ac','1','-ar','48000','-b:a','192k',str(dst)],check=True,stdout=subprocess.DEVNULL,stderr=subprocess.PIPE)
  j.update(source_file=str(rawpath.relative_to(P)),source_sha256=hashlib.sha256(raw).hexdigest(),ambient_bed=str(bed.relative_to(ROOT)),ambient_sha256=hashlib.sha256(bed.read_bytes()).hexdigest(),postprocess='atempo=1.25, synthetic bed at volume 0.02; draft only')
 else:
  dst=out/(j['id']+'.mp3');rawpath.rename(dst);j.update(postprocess='none')
 subprocess.run(['ffmpeg','-v','error','-i',str(dst),'-f','null','-'],check=True,stdout=subprocess.DEVNULL,stderr=subprocess.PIPE)
 dur=float(subprocess.check_output(['ffprobe','-v','error','-show_entries','format=duration','-of','csv=p=0',str(dst)]));j.update(file=str(dst.relative_to(P)),sha256=hashlib.sha256(dst.read_bytes()).hexdigest(),duration_seconds=dur,voice=payload['voice']['name'],language='ja-JP')
 return j
with concurrent.futures.ThreadPoolExecutor(max_workers=6) as pool:outjobs=list(pool.map(produce,jobs))
manifest.write_text(json.dumps({'draft_sha256':hashlib.sha256(src).hexdigest(),'status':'草稿：不得當人耳審聽或正式資源；p3合成音床待語意、版權及聽審。','jobs':outjobs},ensure_ascii=False,indent=2)+'\n')
print('Generated',len(outjobs),'clips')
