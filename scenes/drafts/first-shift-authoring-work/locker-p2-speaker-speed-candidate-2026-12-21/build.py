# coding: utf-8
import pathlib,hashlib,json
p=pathlib.Path(__file__).resolve().parent;r=p.parent
def sha(b):return hashlib.sha256(b).hexdigest()
def fixed(f,h):
 b=f.read_bytes()
 if sha(b)!=h:raise ValueError('SHA mismatch '+str(f))
 return b
scene=json.loads(fixed(r/'scene-working.json','d7dfffc985f57c77202bc06f07dade7310cd7c0fc11c55371c38006315bf8d91'));side=json.loads(fixed(r/'review-sidecar.json','7c5c765304352150a8e781d7f9f73d672cbaded24bc66c5be06eff94c7a79e70'));mf=json.loads(fixed(p/'source-manifest.json','ad26aaa82f1eae0ac6eaf261666099fd0dba7ab6a9b7daf270993f5688571636'));report=fixed(p/'source-report.md','fe233ebc349a4827c7365c89748e08b5c4af73f1f548705af94a5ae1c0ff2752').decode();fixed(p/'source-build.py.txt','c7c0e216b42b8fb07d5ce5df3e0e612ee7da0127912aa2bfcc1b533a67f8ce23');fixed(p/'source-independent-review.md','2faf5bfb9bb36d1433690b0ec487053e4c302d6f3175fd90bf3967eff0cef77d')
if '其他八段為一般速率' not in report or mf.get('status')!='candidate_not_listened':raise ValueError('production status/rate')
q=next(q for q in scene['questions'] if q['id']=='first-shift.locker');z=next(z for z in q['phrasings'] if z['id']=='first-shift.locker.p2');sq=next(item for item in side['questions'] if item['id']==q['id']);source=sq['review_text']['原題資料'];prompt=next(a for a in source['prompts'] if a['id']==z['id']);jobs=[j for j in mf['jobs'] if j.get('question_id')==q['id'] and j.get('candidate_sha256')=='0e33a140e658936f191c7f1e3ae8772911af0df908e0397047b3c26fe16cefc5']
if len(jobs)!=1:raise ValueError('manifest match')
j=jobs[0];h=sha((r/'audio'/z['audio']).read_bytes())
if sq['receipt']['status']!='可採用' or source['speaker']!='店長' or z['text']!=prompt['text'] or z['text']!=j['display_text'] or z['role']!='review' or j['role']!='review' or z['voice']!=j['voice'] or h!=j['candidate_sha256']:raise ValueError('source identity mismatch')
if any(k in z for k in ['speaker','speed','ambience']):raise ValueError('field already exists')
refs={}
for q2 in scene['questions']:
 for a in [*q2['phrasings'],q2['response']]:
  if a.get('audio'):refs[a['audio']]=sha((r/'audio'/a['audio']).read_bytes())
if len(refs)!=28:raise ValueError('reference count')
z['speaker']='manager';z['speed']='normal'
out={'scene-candidate.json':scene,'evidence.json':{'status':'pending-independent-review-not-published','source_scene_sha256':'d7dfffc985f57c77202bc06f07dade7310cd7c0fc11c55371c38006315bf8d91','sidecar_sha256':'7c5c765304352150a8e781d7f9f73d672cbaded24bc66c5be06eff94c7a79e70','question_version':sq['version_sha256'],'receipt':sq['receipt'],'source_prompt':prompt,'source_question_speaker':source['speaker'],'production_job':j,'source_status':mf['status'],'source_report_sha256':'fe233ebc349a4827c7365c89748e08b5c4af73f1f548705af94a5ae1c0ff2752','all_referenced_audio_sha256':dict(sorted(refs.items())),'change':{'speaker':'manager','speed':'normal'},'ambience':'not set'}}
for name,obj in out.items():
 data=json.dumps(obj,ensure_ascii=False,indent=2)+'\n';f=p/name
 if f.exists():
  if f.read_text()!=data:raise ValueError('output mismatch '+name)
 else:f.write_text(data)
print('question receipt, exact current bytes, source row and 28 audio references fixed; speaker/speed only')
