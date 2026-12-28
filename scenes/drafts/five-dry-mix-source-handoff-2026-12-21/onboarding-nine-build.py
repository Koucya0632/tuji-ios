import hashlib,json,math,subprocess,wave
from pathlib import Path
import numpy as np
p=Path(__file__).resolve().parent;root=p.parent;bind=root/'audio-nine-v1/manifest.json';draft=root/'draft-v5.json'
sha=lambda x:hashlib.sha256(x.read_bytes()).hexdigest()
assert sha(bind)=='9fab4755613c7a50c985fc62f0d64433fc4b723700c4dd11df3345ee48faa80c'
b=json.loads(bind.read_text());assert sha(draft)==b['source_sha256']
if (p/'manifest.json').exists() or list(p.glob('*.mp3')) or list(p.glob('*.wav')):raise RuntimeError('output exists')
rate=24000; sr=rate; pad=int(.4*sr)
settings={'au-job-interview':'highpass=f=200,lowpass=f=2000','au-onboarding-paperwork':'highpass=f=180,lowpass=f=1700'}
def run(args):return subprocess.run(args,check=True,stdout=subprocess.PIPE,stderr=subprocess.PIPE)
def decode(path):return np.frombuffer(run(['ffmpeg','-v','error','-i',str(path),'-ac','1','-ar',str(sr),'-f','f32le','-']).stdout,dtype='<f4').astype(np.float64)
def rms(x):return float(np.sqrt(np.mean(x*x)))
def db(x):return 20*math.log10(max(x,1e-12))
def wavewrite(path,x):
 with wave.open(str(path),'wb') as w:w.setnchannels(1);w.setsampwidth(2);w.setframerate(sr);w.writeframes((np.clip(x,-1,1)*32767).astype('<i2').tobytes())
beds={}
for i,(name,filt) in enumerate(settings.items()):
 file=p/(name+'-synthetic.wav')
 run(['ffmpeg','-v','error','-f','lavfi','-i',f'anoisesrc=color=pink:amplitude=0.2:sample_rate={sr}:duration=30:seed={120+i}','-af',filt,'-ac','1','-c:a','pcm_s16le',str(file)])
 beds[name]=(file,decode(file),filt,120+i)
entries=[]
for e in b['entries']:
 if 'fast_file' not in e:continue
 voice=bind.parent/e['fast_file'];assert sha(voice)==e['fast_sha256'];v=decode(voice); scene=next(s for s in settings if e['id'].startswith(s+'.'));bedfile,bed,filt,seed=beds[scene]; n=len(v); assert n+2*pad<len(bed)
 # Relative RMS is measured over the identical complete voice input window, including its intrinsic pauses.
 v=v*(.4/max(np.max(np.abs(v)),1e-12)); bg=bed[:n+2*pad].copy();bg*=rms(v)/(10*rms(bg[pad:pad+n])); mixed=bg.copy();mixed[pad:pad+n]+=v
 assert max(abs(mixed))<.95
 tmp=p/(e['id']+'.tmp.wav');out=p/(e['id']+'.mix.mp3');wavewrite(tmp,mixed)
 run(['ffmpeg','-v','error','-i',str(tmp),'-codec:a','libmp3lame','-b:a','128k',str(out)]);tmp.unlink()
 run(['ffmpeg','-v','error','-i',str(out),'-f','null','-']); decoded=decode(out)
 probe=json.loads(run(['ffprobe','-v','error','-show_packets','-select_streams','a:0','-show_entries','packet=dts_time','-of','json',str(out)]).stdout)
 ds=[float(a['dts_time']) for a in probe['packets']];assert ds and all(x<y for x,y in zip(ds,ds[1:]))
 proc=run(['ffmpeg','-hide_banner','-nostats','-i',str(out),'-filter_complex','ebur128=peak=true','-f','null','-']);text=proc.stderr.decode(errors='replace');import re
 peaks=re.findall(r'Peak:\s*(-?[\d.]+) dBFS',text); assert peaks
 peak=float(peaks[-1]); assert peak<=-1
 entries.append({'id':e['id'],'text':e['text'],'voice_fast_file':'../audio-nine-v1/'+e['fast_file'],'voice_fast_sha256':e['fast_sha256'],'voice_source':e['voice'],'fast_filter':'atempo=1.25','bed_file':bedfile.name,'bed_sha256':sha(bedfile),'bed_description':'自行合成 pink noise 濾波，非現場錄音，不代表真實場景聲','filter':filt,'seed':seed,'leading_bed_only_seconds':pad/sr,'trailing_bed_only_seconds':pad/sr,'voice_input_seconds':n/sr,'mix_decoded_seconds':len(decoded)/sr,'voice_rms_dbfs_window':round(db(rms(v)),3),'bed_rms_dbfs_same_window':round(db(rms(bg[pad:pad+n])),3),'voice_minus_bed_rms_db':round(db(rms(v))-db(rms(bg[pad:pad+n])),3),'rms_method':'same voice input window; includes pauses, pre-encode components, not intelligibility','true_peak_dbtp':peak,'packet_dts_strictly_increasing':True,'packet_count':len(ds),'decode':'ffmpeg full decode succeeded','file':out.name,'sha256':sha(out),'status':'候選，未聽審／未驗裝置'})
assert len(entries)==9
out={'status':'候選；未主觀聽審、未母語聽審、未驗裝置','draft':'../draft-v5.json','draft_sha256':sha(draft),'input_binding':'../audio-nine-v1/manifest.json','input_binding_sha256':sha(bind),'synthetic_source':'FFmpeg deterministic pink noise, no field recording; filter/seed per entry','scope':'面試六題與入職 bank-details、emergency、pay-cycle 共九題 p3；TFN、declaration、super 因 ATO 正文無法核讀暫不生成。另 19 題見原獨立混音目錄。','constraints':'0.4 秒前後留白係語音外僅有音床，輸出編碼後時長另記；比例與峰值不能替代聽審。','entries':entries}
(p/'manifest.json').write_text(json.dumps(out,ensure_ascii=False,indent=2)+'\n');print('Built',len(entries),'mixes; decode, dts and true-peak passed')
