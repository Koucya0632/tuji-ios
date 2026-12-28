# coding: utf-8
import hashlib,json,pathlib,subprocess,sys
p=pathlib.Path(__file__).resolve().parent;r=p.parent
def fixed(f,h):
 b=f.read_bytes()
 if hashlib.sha256(b).hexdigest()!=h:raise ValueError('SHA mismatch '+str(f))
 return b
orig=json.loads(fixed(r/'scene-working.json','d7dfffc985f57c77202bc06f07dade7310cd7c0fc11c55371c38006315bf8d91'))
c=json.loads(fixed(p/'scene-candidate.json','f42abafdba2f916daa8f3b1e093666e933c211ea948c058f3e9b6c2c50e15d07'))
e=json.loads(fixed(p/'evidence.json','9d0df7569ad8f0a0833ad432ca8b4435df807df484f3fa121d7ae93ce26e412b'))
fixed(p/'build.py','085f45b468c60ed78465de724f0aa09983094a72774907a905ecbd3758fb432e')
fixed(p/'validator-f1a9eab.mjs','f1a9eab227959eea323fdc691dbbb457b3836357b2d281e63b12c88e5c5face2')
targets={'first-shift.observe.p1','first-shift.observe.p2','first-shift.ask.p1','first-shift.ask.p2'};found=set();refs=set()
for q in c['questions']:
 for z in [*q['phrasings'],q['response']]:
  if z.get('audio'):refs.add(z['audio'])
 for z in q['phrasings']:
  if z.get('id') in targets:
   if z.pop('speed',None)!='normal' or z.pop('ambience',None) is not False:raise ValueError('change mismatch')
   found.add(z['id'])
if found!=targets or c!=orig:raise ValueError('non-reversible change')
if refs!=set(e['all_referenced_audio_sha256']) or len(refs)!=28:raise ValueError('audio reference set mismatch')
for name,h in e['all_referenced_audio_sha256'].items():fixed(r/'audio'/name,h)
for opts in ([],['-O']):subprocess.run([sys.executable,*opts,str(p/'build.py')],check=True)
print('only 8 intended fields, source/sidecar regeneration and 28 audio hashes verified; decoder and listening NOT verified')
