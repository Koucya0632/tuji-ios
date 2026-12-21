# coding: utf-8
import hashlib,json,pathlib
p=pathlib.Path(__file__).resolve().parent;r=p.parent
def fixed(f,h):
 b=f.read_bytes()
 if hashlib.sha256(b).hexdigest()!=h:raise SystemExit('SHA mismatch: '+str(f))
 return b
orig=json.loads(fixed(r/'scene-working.json','6b32b233db02b793320ddd00d7e7b761edb06e4cc2a563e75c112c14cb16be1f'))
cand=json.loads(fixed(p/'scene-candidate.json','742e455bfb634f1a7963ebcdf73ec8d9b44dd0c61ead6f8874678bf1993b5552'))
side=json.loads(fixed(r/'review-sidecar.json','bd071ba24f9feb9e267f308fbc63fb53fd01272049d19513e5077adbac3ed9b3'))
receipt=json.loads(fixed(r/'accepted-question-review-original.json','b3238df6cc7958a72d5bd425f2f2ce6001da5725ebf409c7e15614ca2443b013'))
m=json.loads(fixed(r/'wordids-public-snapshot-2026-12-21/audit-results.json','887d835e02c8d4701580cabf25ad198ee653912b3cb98d401747294c849c4115'))
for name,h in m['referenced_audio_sha256'].items():fixed(r/'audio'/name,h)
if len(m['referenced_audio_sha256'])!=24:raise SystemExit('audio count mismatch')
q=[q for q in cand['questions'] if q['id']=='airport-bus.boarding-point'];sq=[q for q in side['questions'] if q['id']=='airport-bus.boarding-point'];rq=[q for q in receipt['entries'] if q['question_id']=='airport-bus.boarding-point']
if len(q)!=1 or len(sq)!=1 or len(rq)!=1:raise SystemExit('question count')
if q[0]['goal']['en']!=sq[0]['candidate_reviewed_context']['before']['en'] or q[0]['goal']['en']!='You have your ticket; the clerk points to a sign and tells you where to board.':raise SystemExit('sidecar candidate mismatch')
if rq[0]['version_sha256']!='eb541e12e1226c2078c1c85df5bfdfafeb3ec4f32e5cbb96dab1ffa625792a78' or rq[0]['status']!='可採用':raise SystemExit('receipt mismatch')
q[0]['goal']['en']='You have your ticket; the clerk points out where to board.'
if cand!=orig:raise SystemExit('other changes')
print('fixed original, sidecar, receipt, candidate and 24 audio hashes; only English goal differs')
