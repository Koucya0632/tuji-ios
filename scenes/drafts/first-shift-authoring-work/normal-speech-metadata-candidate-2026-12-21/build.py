# coding: utf-8
import hashlib,json,pathlib
p=pathlib.Path(__file__).resolve().parent;r=p.parent
def sha(b):return hashlib.sha256(b).hexdigest()
def source(f,h):
 b=f.read_bytes()
 if sha(b)!=h:raise ValueError('source mismatch '+str(f))
 return b
s=json.loads(source(r/'scene-working.json','d7dfffc985f57c77202bc06f07dade7310cd7c0fc11c55371c38006315bf8d91'));side=json.loads(source(r/'review-sidecar.json','7c5c765304352150a8e781d7f9f73d672cbaded24bc66c5be06eff94c7a79e70'));targets={'first-shift.observe.p1','first-shift.observe.p2','first-shift.ask.p1','first-shift.ask.p2'};records=[];audios={}
for q in s['questions']:
 sq=next((a for a in side['questions'] if a['id']==q['id']),None)
 for z in [*q['phrasings'],q['response']]:
  if z.get('audio'):
   f=r/'audio'/z['audio'];audios[z['audio']]=sha(f.read_bytes())
 for z in q['phrasings']:
  if z.get('id') not in targets:continue
  if not sq or sq.get('receipt',{}).get('status')!='可採用':raise ValueError('receipt')
  original=sq['review_text']['原題資料'];matches=[v for v in original['prompts'] if v['id']==z['id']]
  if len(matches)!=1:raise ValueError('prompt count')
  a=matches[0]
  if z['text']!=a['text'] or z['role']!=a['role'] or z['voice'].split('-Chirp')[0]!=a['voice_locale'] or a['speech_rate']!='normal' or a['ambience_required'] is not False or audios[z['audio']]!=a['audio_sha256'] or 'speed' in z or 'ambience' in z:raise ValueError('source mismatch '+z['id'])
  records.append({'question_id':q['id'],'question_version':sq['version_sha256'],'receipt':sq['receipt'],'prompt_id':z['id'],'text':z['text'],'role':z['role'],'voice':z['voice'],'audio':z['audio'],'audio_sha256':audios[z['audio']],'source_prompt':a,'change':{'speed':'normal','ambience':False}});z['speed']='normal';z['ambience']=False
if {x['prompt_id'] for x in records}!=targets or len(audios)!=28:raise ValueError('coverage')
outputs={'scene-candidate.json':s,'evidence.json':{'status':'pending-independent-review-not-published','source_scene_sha256':'d7dfffc985f57c77202bc06f07dade7310cd7c0fc11c55371c38006315bf8d91','source_sidecar_sha256':'7c5c765304352150a8e781d7f9f73d672cbaded24bc66c5be06eff94c7a79e70','records':records,'all_referenced_audio_sha256':dict(sorted(audios.items()))}}
for name,x in outputs.items():
 v=json.dumps(x,ensure_ascii=False,indent=2)+'\n';f=p/name
 if f.exists():
  if f.read_text()!=v:raise ValueError('output changed '+name)
 else:f.write_text(v)
print('four prompt sources and 28 audio references verified; outputs fixed')
