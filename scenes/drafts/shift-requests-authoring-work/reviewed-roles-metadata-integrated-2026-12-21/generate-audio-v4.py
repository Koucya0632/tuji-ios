#!/usr/bin/env python3
"""Rebuild changed draft speech, sanitize peaks and reset timestamps; no overwrite."""
import base64,hashlib,json,os,re,subprocess,time,urllib.request,pathlib,tempfile
P=pathlib.Path(__file__).resolve().parent;R=P.parents[2];d=json.loads((P/'draft-v4.json').read_text());old=json.loads((P/'audio-draft-v3-manifest.json').read_text());od=P/'audio-draft-v4';mf=P/'audio-draft-v4-manifest.json'
if od.exists() or mf.exists():raise SystemExit('exists: refuse overwrite')
od.mkdir();key=os.getenv('GOOGLE_TTS_API_KEY','').strip()
if not key:
 for line in (R/'tuji-web/.env.local').read_text().splitlines():
  m=re.match(r'\s*(?:export\s+)?GOOGLE_TTS_API_KEY\s*=\s*(.*)',line)
  if m:key=m.group(1).strip().strip('"\'');break
if not key:raise RuntimeError('TTS credential unavailable')
by={j['id']:j for j in old['jobs']}; bedmap={'part-time-job-interview':'move','first-shift':'move','shift-requests':'move','izakaya-floor-shift':'cafe','resort-housekeeping-shift':'move'};bedroot=R/'docs/content/scenes-three-audiences/final-mix-v1/beds'
# Force re-encode affected fast versions, preserving prior text and provenance.
forced={'shift-requests.roster.p3','izakaya-floor-shift.drink.p3','resort-housekeeping-shift.bath.p3'}
jobs=[];generated=[];reset=[];peakfixed=[]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def cmd(a):
 r=subprocess.run(a,stdout=subprocess.PIPE,stderr=subprocess.PIPE,text=True)
 if r.returncode:raise RuntimeError('ffmpeg failed: '+r.stderr[-1200:])
 return r

def tts(text,kind,path):
 body={'input':{'text':text},'voice':{'languageCode':'ja-JP','name':'ja-JP-Chirp3-HD-'+('Orus' if kind=='response' else 'Aoede')},'audioConfig':{'audioEncoding':'MP3'}};req=urllib.request.Request('https://texttospeech.googleapis.com/v1/text:synthesize',data=json.dumps(body).encode(),headers={'Content-Type':'application/json','X-Goog-Api-Key':key})
 for n in range(3):
  try:
   with urllib.request.urlopen(req,timeout=50) as r:path.write_bytes(base64.b64decode(json.load(r)['audioContent']));break
  except Exception:
   if n==2:raise
   time.sleep(n+2)

def fastmix(source,bed,dest):
 # Reset each input/filter's timestamps, truncate infinite bed to the speech duration plus 0.4s.
 time_s=float(subprocess.check_output(['ffprobe','-v','error','-show_entries','format=duration','-of','csv=p=0',str(source)]));duration=time_s/1.25+0.5
 result=cmd(['ffmpeg','-v','warning','-y','-i',str(source),'-stream_loop','-1','-i',str(bed),'-filter_complex',f'[0:a]atempo=1.25,adelay=300|300,asetpts=N/SR/TB[voice];[1:a]atrim=duration={duration:.6f},asetpts=N/SR/TB,volume=0.02[bed];[voice][bed]amix=inputs=2:duration=first:normalize=0,asetpts=N/SR/TB[m]','-map','[m]','-ac','1','-ar','48000','-b:a','192k',str(dest)])
 if 'non monoton' in result.stderr.lower() or 'backward' in result.stderr.lower():raise RuntimeError('DTS warning: '+dest.name)

def peak(path):
 r=cmd(['ffmpeg','-nostats','-hide_banner','-i',str(path),'-filter_complex','ebur128=peak=true','-f','null','-']); found=re.findall(r'Peak:\s*(-?\d+(?:\.\d+)?)\s*dBFS',r.stderr)
 if not found:raise RuntimeError('missing peak')
 return float(found[-1])
for scene in d['scenes']:
 for q in scene['questions']:
  if q.get('kind')=='screen':continue
  items=[(v['id'],v['text'],'prompt',v['role']=='review-fast') for v in q['prompts']]+[(q['question_id']+'.response',q['short_response'],'response',False)]
  for jid,text,kind,fast in items:
   prev=by.get(jid); changed=prev is None or prev['text']!=text
   base=od/(jid+'.base.mp3'); final=od/(jid+'.mp3')
   if changed:
    dry=od/(jid+'.source.mp3');tts(text,kind,dry);generated.append(jid)
    if fast:fastmix(dry,bedroot/(bedmap[scene['scene_id']]+'.wav'),base)
    else:dry.replace(base)
   elif jid in forced:
    dry=P/prev['source_file'];fastmix(dry,bedroot/(bedmap[scene['scene_id']]+'.wav'),base);reset.append(jid)
   else:base=P/prev['file']
   before=peak(base);gain=0
   # encoder/true-peak margin: lower anomalous or new material to -3dBTP nominal.
   if before > -1.5:
    gain=round(-3.0-before,1);cmd(['ffmpeg','-v','error','-y','-i',str(base),'-af',f'volume={gain}dB,asetpts=N/SR/TB','-ac','1','-ar','48000','-b:a','192k',str(final)]);peakfixed.append(jid)
    if base.parent==od:base.unlink()
   elif base.parent==od:base.rename(final)
   else:final=base
   after=peak(final)
   if after> -1.0:raise RuntimeError('true peak still unsafe '+jid+' '+str(after))
   cmd(['ffmpeg','-v','error','-i',str(final),'-f','null','-']);j={'id':jid,'question_id':q['question_id'],'scene_id':scene['scene_id'],'kind':kind,'text':text,'voice':'ja-JP-Chirp3-HD-'+('Orus' if kind=='response' else 'Aoede'),'language':'ja-JP','fast':fast,'file':str(final.relative_to(P)),'sha256':sha(final),'duration_seconds':float(subprocess.check_output(['ffprobe','-v','error','-show_entries','format=duration','-of','csv=p=0',str(final)])),'true_peak_dbtp':after,'gain_db':gain,'source_v3_sha256':prev['sha256'] if prev else None,'speech_changed':changed,'timestamp_reset':jid in forced or (changed and fast)}
   if fast:
    source=(od/(jid+'.source.mp3')) if changed else P/prev['source_file'];j['dry_source_file']=str(source.relative_to(P));j['dry_source_sha256']=sha(source);bed=bedroot/(bedmap[scene['scene_id']]+'.wav');j['bed']=str(bed.relative_to(R));j['bed_sha256']=sha(bed);j['postprocess']='atempo=1.25; 合成音床; asetpts 新版' if (changed or jid in forced) else 'atempo=1.25; 合成音床; 原候選'
   jobs.append(j)
assert len(jobs)==132 and len(generated)==13 and len(reset)==3
mf.write_text(json.dumps({'draft_sha256':sha(P/'draft-v4.json'),'parent_manifest_sha256':sha(P/'audio-draft-v3-manifest.json'),'status':'本機候選，未進行主觀聽審，混音／實機/獨審待驗；不得稱正式音檔。','generated':generated,'timestamp_reset':reset,'peak_fixed':peakfixed,'jobs':jobs},ensure_ascii=False,indent=2)+'\n')
print('132 clips;',len(generated),'new TTS;',len(reset),'timestamp fixes;',len(peakfixed),'peak fixes')
