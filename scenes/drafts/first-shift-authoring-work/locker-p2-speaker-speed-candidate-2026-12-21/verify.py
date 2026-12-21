# coding: utf-8
import pathlib,hashlib,json,subprocess,sys
p=pathlib.Path(__file__).resolve().parent;r=p.parent
def fixed(f,h):
 b=f.read_bytes()
 if hashlib.sha256(b).hexdigest()!=h:raise ValueError('SHA mismatch '+str(f))
 return b
orig=json.loads(fixed(r/'scene-working.json','d7dfffc985f57c77202bc06f07dade7310cd7c0fc11c55371c38006315bf8d91'));cand=json.loads(fixed(p/'scene-candidate.json','e2fd8b842c4716ad5de8680c32d35385bbe1f50bfe3576b4ec2ac0dd43a7d0c3'));e=json.loads(fixed(p/'evidence.json','94056120cd62bfb6a9406d66603297c32f2fa91d9e1b7bbe24dfdc459778cce0'));fixed(p/'build.py','7c6cc3b041b58aad44e7f0e8e03a590841aab5f68af25221e161c820da2ce724');fixed(p/'validator-f1a9eab.mjs','f1a9eab227959eea323fdc691dbbb457b3836357b2d281e63b12c88e5c5face2')
q=[q for q in cand['questions'] if q['id']=='first-shift.locker'];z=[z for z in q[0]['phrasings'] if z['id']=='first-shift.locker.p2'] if len(q)==1 else []
if len(z)!=1 or z[0].pop('speaker',None)!='manager' or z[0].pop('speed',None)!='normal' or 'ambience' in z[0] or cand!=orig:raise ValueError('non-reversible candidate')
refs={v['audio'] for q in orig['questions'] for v in [*q['phrasings'],q['response']] if v.get('audio')}
if len(refs)!=28 or refs!=set(e['all_referenced_audio_sha256']):raise ValueError('audio refs')
for name,h in e['all_referenced_audio_sha256'].items():fixed(r/'audio'/name,h)
for opts in ([],['-O']):subprocess.run([sys.executable,*opts,str(p/'build.py')],check=True)
print('two fields only; 28 audio hashes and exact sources match; ambience, listening and UI not verified')
