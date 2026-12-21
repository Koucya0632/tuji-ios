# coding: utf-8
import hashlib,json,pathlib
p=pathlib.Path(__file__).resolve().parent;root=p.parent
def fixed(f,h):
 b=f.read_bytes()
 if hashlib.sha256(b).hexdigest()!=h:raise SystemExit('SHA mismatch: '+str(f))
 return b
orig=json.loads(fixed(root/'scene-working.json','6b32b233db02b793320ddd00d7e7b761edb06e4cc2a563e75c112c14cb16be1f'))
cand=json.loads(fixed(p/'scene-candidate.json','2f1abc38c6da9e2f42c0ddc49ff14019f4e238292ab86ef4e9df989ba54be761'))
fixed(root/'accepted-question-review-original.json','b3238df6cc7958a72d5bd425f2f2ce6001da5725ebf409c7e15614ca2443b013')
fixed(root/'review-sidecar.json','bd071ba24f9feb9e267f308fbc63fb53fd01272049d19513e5077adbac3ed9b3')
fixed(root/'wordids-public-snapshot-independent-review-2026-12-21/README.md','25e1e21a043ddf00bc5be7449a5a92ca83868d1279344a78136d4f42e6a78cdf')
m=json.loads(fixed(root/'wordids-public-snapshot-2026-12-21/audit-results.json','887d835e02c8d4701580cabf25ad198ee653912b3cb98d401747294c849c4115'))
for name,h in m['referenced_audio_sha256'].items():fixed(root/'audio'/name,h)
if len(m['referenced_audio_sha256'])!=24:raise SystemExit('audio reference count')
q=[v for v in cand['questions'] if v['id']=='airport-bus.luggage']
if len(q)!=1 or q[0]['goal']['en']!='With one large piece of luggage, you are speaking with staff beside the bus.':raise SystemExit('candidate goal mismatch')
q[0]['goal']['en']='With one large suitcase, you are speaking with staff beside the bus.'
if cand!=orig:raise SystemExit('candidate contains other changes')
print('single English goal change; fixed receipt, sidecar, independent review and 24 referenced audio hashes verified')
