# coding: utf-8
import hashlib,json,pathlib,subprocess,sys
p=pathlib.Path(__file__).resolve().parent;b=p.parent
def fixed(f,h):
 data=f.read_bytes()
 if hashlib.sha256(data).hexdigest()!=h:raise ValueError('SHA mismatch '+str(f))
 return data
e=json.loads(fixed(p/'evidence.json','c289d54e15f628f5b3c6f7c2026bf5e3219ec1d0612ce8a8316bee25711413be'));fixed(p/'build.py','3f2be924516e21be679736256a79a279f197ba0d202b9ceb4efa103401bcfec8');fixed(p/'ios-audience-fixture.swift','a0df7297fde6dd82f5c25d00bb5d8e9f59b938be1e9d54134009b11f14fdb44b');fixed(p/'android-audience-fixture.kt','68b0119ca3e86bdc1f95c821e64d2f18834a4a2b6860980a8f19c645c4c57d0c')
for item in e['scenes']:
 id=item['scene'];root=b/(id+'-authoring-work');src=json.loads(fixed(root/'scene-working.json',item['source_sha256']));after=json.loads(fixed(p/(id+'.json'),item['candidate_sha256']));
 if after['audience']['also']!=[] or src['audience']['also'] is not None:raise ValueError('audience mismatch '+id)
 after['audience']['also']=None
 if after!=src:raise ValueError('unexpected difference '+id)
 refs={z['audio'] for q in src['questions'] for z in [*q['phrasings'],q['response']] if z.get('audio')}
 if refs!=set(item['audio_hashes']):raise ValueError('audio refs '+id)
 for name,h in item['audio_hashes'].items():fixed(root/'audio'/name,h)
for opts in ([],['-O']):subprocess.run([sys.executable,*opts,str(p/'build.py')],check=True)
print('3 reversible single-field changes; 68 audio references match; native full-scene decode not tested')
