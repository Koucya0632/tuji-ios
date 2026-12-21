import pathlib,json,hashlib,copy,subprocess,tempfile
D=pathlib.Path(__file__).resolve().parent;P=D.parent;H=lambda f:hashlib.sha256(f.read_bytes()).hexdigest()
def need(c,m):
 if not c:raise ValueError(m)
need(H(D/'evidence.json')=='3d30f31034b5001d4c659b918c8a3062f60e5462a906ed6b585f876d975db152','evidence');need(H(D/'scene-after.json')=='13b29d0a2f8e46a6b8f3f9c8674666f257b8cf393b10f089aadd8bae731039b1','scene');need(H(D/'build.py')=='52117208ba0a19744971bdb80b139a216584d4dd68039fecff1e818b8c8b8185','builder');need(H(D/'validator.mjs')=='4839d6f8a01676ebf9cc16e64a0219202224ac91803ab029c70df999c02673e9','validator')
e=json.loads((D/'evidence.json').read_text());need(H(P/'scene-working.json')==e['source_scene_sha256'],'current');src={f.name:H(f) for f in (P/'audio').iterdir() if f.is_file()};out={f.name:H(f) for f in (D/'audio').iterdir() if f.is_file()};need(src==e['source_audio'] and out==e['output_audio'] and set(src)==set(out),'audio inventory');before=json.loads((P/'scene-working.json').read_text());after=json.loads((D/'scene-after.json').read_text());r=copy.deepcopy(after);earlier=json.loads((P/'scene-working-before-kore-p2-id-2026-12-18.json').read_text());need(len(e['changes'])==6,'six')
for z in e['changes']:
 q=next(q for q in r['questions'] if q['id']==z['question']);ph=next(x for x in q['phrasings'] if x['id']==z['new_id']);need(ph['audio']==z['output_file']==z['new_id']+'.mp3' and ph['voice']=='ja-JP-Chirp3-HD-Kore' and out[z['output_file']]==src[z['source_file']]==z['sha256'],'copy');ph['id']=z['old_id'];ph['audio']=z['source_file']
need(r==before,'reverse 12 fields');
for z in e['changes']:
 q=next(q for q in after['questions'] if q['id']==z['question']);old=next(q for q in earlier['questions'] if q['id']==z['question']);need([x['id'] for x in q['phrasings']]==[x['id'] for x in old['phrasings']],'original schedule IDs')
changed={k for k in src if src[k]!=out[k]};need(changed=={z['output_file'] for z in e['changes']},'only six candidate filenames differ')
for phase,scene,audio in [('before',P/'scene-working.json',P/'audio'),('after',D/'scene-after.json',D/'audio')]:
 with tempfile.TemporaryDirectory() as td:
  t=pathlib.Path(td);(t/'airport-bus.json').write_bytes(scene.read_bytes());(t/'audio').symlink_to(audio,target_is_directory=True);p=subprocess.run(['node',str(D/'validator.mjs'),'--dir',td],capture_output=True,text=True);v='exit '+str(p.returncode)+'\n'+p.stdout+p.stderr;need(p.returncode==1 and v==(D/('validator-'+phase+'.log')).read_text(),'validator '+phase)
need((D/'validator-before.log').read_bytes()==(D/'validator-after.log').read_bytes(),'validator diff')
print('six original IDs and 12 field changes reversible; 30 source/output hashes and 12 unchanged errors verified')
