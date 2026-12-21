import array, base64, hashlib, json, math, os, pathlib, re, subprocess, urllib.request, wave
P=pathlib.Path(__file__).resolve().parent
ROOT=P.parents[3]
SRC=pathlib.Path('/Users/rex/Downloads/tuji-remaining-scenes-review.json')
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
key=os.environ.get('GOOGLE_TTS_API_KEY','').strip()
if not key:
 for line in (ROOT/'tuji-web/.env.local').read_text().splitlines():
  m=re.match(r'\s*(?:export\s+)?GOOGLE_TTS_API_KEY\s*=\s*(.*)',line)
  if m:key=m.group(1).strip().strip('"\'');break
if not key: raise SystemExit('TTS credential unavailable')
user=json.loads(SRC.read_text()); targets={'在留カード':'ざいりゅうカード','私物':'しぶつ','中央駅':'ちゅうおうえき'}
entries=[e for e in user['entries'] if e.get('status')=='需修改']
assert len(entries)==5
raw=P/'raw'; final=P/'audio'; raw.mkdir(exist_ok=True); final.mkdir(exist_ok=True)
def run(c): return subprocess.run(c,check=True,stdout=subprocess.PIPE,stderr=subprocess.PIPE)
def decode(p,fast=False):
 cmd=['ffmpeg','-v','error','-i',str(p)]+(['-af','atempo=1.25,asetpts=N/SR/TB'] if fast else [])+['-ac','1','-ar','48000','-f','f32le','-']
 a=array.array('f');a.frombytes(run(cmd).stdout);return a
def peak(p):
 x=run(['ffmpeg','-hide_banner','-nostats','-i',str(p),'-filter_complex','ebur128=peak=true','-f','null','-']).stderr.decode()
 return float(re.findall(r'Peak:\s*(-?\d+(?:\.\d+)?)\s*dBFS',x)[-1])
def rms(a): return math.sqrt(sum(float(x)*x for x in a)/len(a))
jobs=[]
for e in entries:
 for a in e['assets']['audio']:
  text=a['transcript_verified']; terms=[t for t in targets if t in text]
  if not terms:continue
  assert len(terms)==1
  term=terms[0]; synthesis=text.replace(term,targets[term]); role=a['label'].split(' ')[0]
  orig=ROOT/'docs/content'/a['path']; assert sha(orig)==a['sha256']
  isfast=role in ('p3','review-fast'); isresponse=role=='response' or a['label']=='回應'
  voice='ja-JP-Chirp3-HD-'+('Orus' if isresponse else 'Aoede')
  name=e['question_id']+'.'+('p3' if isfast else 'p1' if role in ('p1','first') else 'p2' if role in ('p2','review') else 'response')
  src=raw/(name+'.mp3'); out=final/(name+'.mp3')
  if src.exists() or out.exists():raise SystemExit('refuse overwrite: '+name)
  payload={'input':{'text':synthesis},'voice':{'languageCode':'ja-JP','name':voice},'audioConfig':{'audioEncoding':'MP3'}}
  req=urllib.request.Request('https://texttospeech.googleapis.com/v1/text:synthesize',data=json.dumps(payload,ensure_ascii=False).encode(),headers={'Content-Type':'application/json','X-Goog-Api-Key':key})
  try:
   with urllib.request.urlopen(req,timeout=60) as response: content=base64.b64decode(json.load(response)['audioContent'])
  except Exception as ex:raise SystemExit('TTS failed for '+name+': '+type(ex).__name__)
  assert len(content)>500;src.write_bytes(content)
  meta={}
  if isfast:
   bed=ROOT/'docs/content/scenes-three-audiences/final-mix-v1/beds/move.wav'
   v=decode(src,True); b=decode(bed); pad=14400; n=len(v)+pad*2
   assert len(b)>=n
   vr=rms(v)*math.sqrt(len(v)/n); br=rms(b[:n]); scale=vr/(10**(22/20)*br)
   mix=array.array('f',(float(b[i])*scale+(float(v[i-pad]) if pad<=i<pad+len(v) else 0) for i in range(n)))
   gain=min(1,0.60/max(map(abs,mix))); pcm=array.array('h',(int(max(-1,min(1,x*gain))*32767) for x in mix)); wav=raw/(name+'.tmp.wav')
   with wave.open(str(wav),'wb') as f:f.setnchannels(1);f.setsampwidth(2);f.setframerate(48000);f.writeframes(pcm.tobytes())
   run(['ffmpeg','-v','error','-y','-i',str(wav),'-codec:a','libmp3lame','-b:a','192k',str(out)]); wav.unlink()
   meta={'bed_file':str(bed.relative_to(ROOT)),'bed_sha256':sha(bed),'atempo':1.25,'padding_seconds':0.3,'bed_rms_relative_db':-22,'voice_samples':len(v)}
  else:run(['ffmpeg','-v','error','-y','-i',str(src),'-af','volume=0.65','-ac','1','-ar','48000','-codec:a','libmp3lame','-b:a','192k',str(out)])
  x=decode(out);pk=peak(out);assert x and pk<=-1
  jobs.append({'question_id':e['question_id'],'batch':e['batch'],'review_version_sha256':e['version_sha256'],'role':role,'display_text':text,'tts_input':synthesis,'requested_reading':targets[term],'voice':voice,'original_path':a['path'],'original_sha256':sha(orig),'raw_path':str(src.relative_to(P)),'raw_sha256':sha(src),'candidate_path':str(out.relative_to(P)),'candidate_sha256':sha(out),'samples':len(x),'true_peak_dbtp':pk,**meta})
  print(name,'OK',flush=True)
assert len(jobs)==11
(P/'manifest.json').write_text(json.dumps({'user_review_sha256':sha(SRC),'status':'candidate_not_listened','jobs':jobs},ensure_ascii=False,indent=2)+'\n')
print('completed',len(jobs),'max true peak',max(j['true_peak_dbtp'] for j in jobs))
