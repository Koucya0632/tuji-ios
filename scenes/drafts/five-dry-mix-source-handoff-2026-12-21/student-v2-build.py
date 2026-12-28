import concurrent.futures,hashlib,json,pathlib,subprocess
p=pathlib.Path(__file__).resolve().parent; old=p.parent/'audio-candidate-v1'; m=json.loads((old/'manifest.json').read_text()); jobs=m['jobs']
def run(args):return subprocess.run(args,check=True,capture_output=True)
def process(j):
 src=old/j['file'];out=p/j['file']
 if out.exists():raise ValueError('destination exists')
 run(['ffmpeg','-v','error','-i',str(src),'-af','volume=-4dB','-ac','1','-b:a','160k',str(out)])
 j['source_v1_sha256']=j['sha256'];j['sha256']=hashlib.sha256(out.read_bytes()).hexdigest();j['gain_db']=-4;j['seconds']=duration(out)
 if 'fast_mix' in j:
  f=p/j['fast_mix']['file'];sec=j['seconds']/1.25+1.2
  run(['ffmpeg','-v','error','-i',str(out),'-f','lavfi','-i',f'anoisesrc=color=pink:amplitude=0.008:sample_rate=44100:seed=712:duration={sec:.3f}','-filter_complex','[0:a]asetpts=N/SR/TB,atempo=1.25,adelay=400|400,apad=pad_dur=0.4,asetpts=N/SR/TB[v];[1:a]lowpass=f=1800,asetpts=N/SR/TB[bed];[v][bed]amix=inputs=2:duration=first:dropout_transition=0,asetpts=N/SR/TB,asetnsamples=n=1152:p=1','-ac','1','-b:a','160k',str(f)])
  j['fast_mix']={'file':f.name,'sha256':hashlib.sha256(f.read_bytes()).hexdigest(),'seconds':duration(f),'description':'1.25x atempo; 0.4s front and 0.4s tail padding; synthetic filtered pink noise; TTS input gain -4dB'}
 return j
def duration(f):return round(float(run(['ffprobe','-v','error','-show_entries','format=duration','-of','csv=p=0',str(f)]).stdout),6)
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool: result=list(pool.map(process,jobs))
m['jobs']=result;m['status']='v2 candidates only; no listening, native review, App or final mix approval';m['source_audio_manifest_sha256']=hashlib.sha256((old/'manifest.json').read_bytes()).hexdigest();(p/'manifest.json').write_text(json.dumps(m,ensure_ascii=False,indent=2)+'\n')
print('created',len(result),'mixed',sum('fast_mix' in j for j in result))
