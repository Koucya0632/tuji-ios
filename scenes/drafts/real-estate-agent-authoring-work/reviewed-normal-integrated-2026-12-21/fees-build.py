import array,base64,hashlib,html,json,math,os,pathlib,re,subprocess,urllib.request,wave
P=pathlib.Path(__file__).resolve().parent; ROOT=P.parents[3]; D=json.loads((P/'candidate.json').read_text());
def h(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def run(a):return subprocess.run(a,check=True,stdout=subprocess.PIPE,stderr=subprocess.PIPE)
def dec(p,fast=False):
 a=['ffmpeg','-v','error','-i',str(p)]+(['-af','atempo=1.25,asetpts=N/SR/TB'] if fast else [])+['-ac','1','-ar','48000','-f','f32le','-'];x=array.array('f');x.frombytes(run(a).stdout);return x
def rms(x):return math.sqrt(sum(v*v for v in x)/len(x))
def peak(p):
 x=run(['ffmpeg','-hide_banner','-nostats','-i',str(p),'-filter_complex','ebur128=peak=true','-f','null','-']).stderr.decode(); return float(re.findall(r'Peak:\s*(-?\d+(?:\.\d+)?)\s*dBFS',x)[-1])
key=os.getenv('GOOGLE_TTS_API_KEY','').strip()
if not key:
 for line in (ROOT/'tuji-web/.env.local').read_text().splitlines():
  m=re.match(r'\s*(?:export\s+)?GOOGLE_TTS_API_KEY\s*=\s*(.*)',line)
  if m:key=m.group(1).strip().strip('"\'');break
if not key:raise SystemExit('TTS credentials unavailable')
for d in ['raw','audio','visuals']:(P/d).mkdir(exist_ok=True)
media=[]
for role,text in list(D['question'].items())+[('response',D['response']['ja'])]:
 voice='ja-JP-Chirp3-HD-'+('Kore' if role=='response' else 'Aoede'); raw=P/'raw'/f'{role}.mp3';out=P/'audio'/f'{role}.mp3'
 if raw.exists() or out.exists():raise SystemExit('existing media: refusing to overwrite')
 request={'input':{'text':text},'voice':{'languageCode':'ja-JP','name':voice},'audioConfig':{'audioEncoding':'MP3'}}
 req=urllib.request.Request('https://texttospeech.googleapis.com/v1/text:synthesize',data=json.dumps(request,ensure_ascii=False).encode(),headers={'Content-Type':'application/json','X-Goog-Api-Key':key})
 try:
  with urllib.request.urlopen(req,timeout=60) as resp:raw.write_bytes(base64.b64decode(json.load(resp)['audioContent']))
 except Exception as ex:raise SystemExit('TTS '+role+' failed: '+type(ex).__name__)
 extra={}
 if role=='p3':
  bed=ROOT/'docs/content/scenes-three-audiences/final-mix-v1/beds/move.wav';v=dec(raw,True);b=dec(bed);pad=14400;n=len(v)+2*pad;assert len(b)>=n
  scale=(rms(v)*math.sqrt(len(v)/n))/(10**(22/20)*rms(b[:n]));mixed=array.array('f',(b[i]*scale+(v[i-pad] if pad<=i<pad+len(v) else 0) for i in range(n)));gain=min(1,.6/max(map(abs,mixed)));z=array.array('h',(int(max(-1,min(1,x*gain))*32767) for x in mixed));tmp=P/'raw'/'mix.tmp.wav'
  with wave.open(str(tmp),'wb') as w:w.setnchannels(1);w.setsampwidth(2);w.setframerate(48000);w.writeframes(z.tobytes())
  run(['ffmpeg','-v','error','-y','-i',str(tmp),'-codec:a','libmp3lame','-b:a','192k',str(out)]);tmp.unlink();extra={'atempo':1.25,'bed':str(bed.relative_to(ROOT)),'bed_sha256':h(bed),'bed_below_voice_db':22,'padding_seconds_each':0.3,'bed_kind':'synthetic'}
 else:run(['ffmpeg','-v','error','-y','-i',str(raw),'-af','volume=0.65','-ac','1','-ar','48000','-codec:a','libmp3lame','-b:a','192k',str(out)])
 samples=len(dec(out));pk=peak(out);assert samples and pk<=-1
 media.append({'role':role,'text':text,'voice':voice,'raw':str(raw.relative_to(P)),'raw_sha256':h(raw),'file':str(out.relative_to(P)),'sha256':h(out),'samples':samples,'true_peak_dbtp':pk,**extra});print(role,'done',flush=True)
images=[]
title={'zh-Hant':('不動產公司','準備說明費用','費用名稱','敷金：押金','礼金：禮金','仲介手数料：仲介手續費'),'zh-Hans':('房地产公司','准备说明费用','费用名称','敷金：押金','礼金：礼金','仲介手数料：中介手续费'),'en':('Real-estate agency','Preparing an explanation','Cost names','敷金: security deposit','礼金: key money','仲介手数料: agency fee')}
for lang, labels in title.items():
 for phase in ['before','after']:
  q=lambda x:html.escape(x,quote=True); body=f'<text x="60" y="65" font-size="25">{q(labels[0])}</text><circle cx="170" cy="175" r="35" fill="#e0b896"/><rect x="110" y="215" width="120" height="115" rx="20" fill="#57948e"/><circle cx="400" cy="175" r="35" fill="#e0b896"/><rect x="340" y="215" width="120" height="115" rx="20" fill="#7186ad"/><rect x="80" y="335" width="420" height="30" fill="#a77859"/><rect x="125" y="405" width="360" height="250" rx="15" fill="#f5f8f6" stroke="#6a8d88"/>'
  if phase=='before':body+=f'<text x="150" y="485" font-size="22">{q(labels[1])}</text><text x="150" y="535" font-size="22">…</text>'
  else:
   body+=f'<text x="150" y="455" font-size="22">{q(labels[2])}</text>'
   for i,t in enumerate(labels[3:]):body+=f'<text x="150" y="{500+i*46}" font-size="19">{q(t)}</text>'
  svg=f'<svg xmlns="http://www.w3.org/2000/svg" width="600" height="720" viewBox="0 0 600 720" role="img"><title>{q(labels[0])}</title><desc>{q(labels[1] if phase=="before" else "；".join(labels[3:]))}</desc><rect width="600" height="720" fill="#fff"/><g font-family="sans-serif" fill="#253b3a">{body}</g></svg>'
  f=P/'visuals'/f'{phase}.{lang}.svg';f.write_text(svg);images.append({'phase':phase,'language':lang,'file':str(f.relative_to(P)),'sha256':h(f),'alt':labels[1] if phase=='before' else '；'.join(labels[3:])})
(P/'manifest.json').write_text(json.dumps({'question_id':D['id'],'candidate_sha256':h(P/'candidate.json'),'status':'candidate_not_listened','audio':media,'images':images},ensure_ascii=False,indent=2)+'\n')
print('complete')
