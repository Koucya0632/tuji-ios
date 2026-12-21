# coding: utf-8
import hashlib,json,pathlib
p=pathlib.Path(__file__).resolve().parent;r=p.parent
def digest(data):return hashlib.sha256(data).hexdigest()
def get(f,h):
 b=f.read_bytes()
 if digest(b)!=h:raise ValueError('SHA mismatch '+f.name)
 return b
expected={'draft-v1.json':'5b19cf566f3ad6a9fbea3986c25ea4a45d7cbd3fcb35de27801e3888bd658faf','draft-v3.json':'70181f34c628d33f261caf72e14c28bb8a52d4eeff0436bdba997440d37faeb7','draft-v4.json':'034cbf2016fe610ebcb9e784f1e0f9b2db28e258d306dbc4235c4a52de3d1c99'}
expected.update({'audio-draft-v1-manifest.json':'35d636826ac681565710b7928158849af5977130ffd1b9cd488aec31c4a5af30','audio-draft-v3-manifest.json':'d326cfdb27e306e73e724b2b8a75e2961f6d5db5c0dbf8cee4465132a857bbc3','audio-draft-v4-manifest.json':'78b8511647b71b00341f9c3580a9fc9a0e2f475fd021b173d18fd6b0c48806e0','generate-audio.py.txt':'ec8e519a9a50843e20affb9a4ce2ada056537fb7bb7665e3612c8935c0436f45','generate-audio-v3.py.txt':'ada5c3c6dd970e663efe3436db10a79411590554ff667d70e7dce8bf07addc28','generate-audio-v4.py.txt':'f0bd8427b86a998c522059a164969d00fdb9ab01deb828ee85bad036dc3a97f0'})
raw={k:get(p/k,v) for k,v in expected.items()};ms=[json.loads(raw['audio-draft-v'+v+'-manifest.json']) for v in ['1','3','4']]; drafts=[json.loads(raw['draft-v'+v+'.json']) for v in ['1','3','4']]
for i,v in enumerate(['1','3','4']):
 if ms[i]['draft_sha256']!=expected['draft-v'+v+'.json']:raise ValueError('draft linkage '+v)
if ms[1]['parent_manifest_sha256']!=expected['audio-draft-v1-manifest.json'] or ms[2]['parent_manifest_sha256']!=expected['audio-draft-v3-manifest.json']:raise ValueError('manifest linkage')
scene=json.loads(get(r/'scene-working.json','d7dfffc985f57c77202bc06f07dade7310cd7c0fc11c55371c38006315bf8d91'));ids=['first-shift.observe.p1','first-shift.observe.p2','first-shift.ask.p1','first-shift.ask.p2'];current={z['id']:z for q in scene['questions'] for z in q['phrasings'] if z['id'] in ids}
for id in ids:
 q=current[id];aud=digest((r/'audio'/q['audio']).read_bytes());js=[]
 for m in ms:
  j=[j for j in m['jobs'] if j['id']==id]
  if len(j)!=1:raise ValueError('manifest id '+id)
  js.append(j[0])
 if any(j['sha256']!=aud or j['text']!=q['text'] or j['fast'] is not False for j in js[1:]):raise ValueError('v3/v4 mismatch '+id)
 if id!='first-shift.ask.p2' and (js[0]['sha256']!=aud or js[0]['text']!=q['text'] or js[0]['postprocess']!='none'):raise ValueError('v1 mismatch '+id)
 if js[1]['postprocess']!='none' or js[2]['gain_db']!=0 or js[2]['speech_changed'] is not False or js[2]['source_v3_sha256']!=aud:raise ValueError('manifest flags '+id)
 for d in drafts[1:]:
  t=[z for s in d['scenes'] for q2 in s['questions'] for z in q2['prompts'] if z['id']==id]
  if len(t)!=1 or t[0]['role'] not in ('first','review') or t[0]['text']!=q['text']:raise ValueError('draft role/text '+id)
 print(id,aud,'v1 matches:',js[0]['sha256']==aud,'v3 none; v4 unchanged')
print('manifest/draft/4 audio hashes and copied script bytes fixed; no script execution or acoustic verification')
