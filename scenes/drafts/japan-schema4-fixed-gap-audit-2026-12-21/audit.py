# coding: utf-8
import pathlib,json,hashlib,collections
p=pathlib.Path(__file__).resolve().parent;b=p.parent;groups=b/'japan-18-atlas-dependency-groups-v3-2026-12-21/groups.json';graw=groups.read_bytes()
if hashlib.sha256(graw).hexdigest()!='bdb6555018fe9599ae96504e4955aa7d098bb328f28c977b2690bb5daa97bab2':raise ValueError('group SHA')
g=json.loads(graw);names=sorted({q['question_id'].split('.')[0] for v in g['groups'] for q in v['members']})
if len(names)!=18:raise ValueError('scene count')
records=[];counts=collections.Counter()
for n in names:
 f=b/(n+'-authoring-work')/'scene-working.json';raw=f.read_bytes();s=json.loads(raw);qs=[]
 for q in s['questions']:
  missing=[k for k in ('id','kind','goal','phrasings','choices','response','explanation','wordIds') if k not in q];phr=[]
  for z in q.get('phrasings',[]):
   m=[k for k in ('id','role','speaker','speed','ambience') if k not in z]; spoken=[k for k in ('text','voice','audio') if z.get(k) is not None]
   if spoken and len(spoken)!=3:m.append('spoken-incomplete:'+','.join(spoken))
   if m:phr.append({'id':z.get('id'),'missing':m})
  if missing or phr:qs.append({'id':q.get('id'),'missing_question_fields':missing,'phrasing_missing':phr})
  if 'wordIds' in missing:counts['questions_missing_wordIds']+=1
  if any('role' in z['missing'] for z in phr):counts['questions_missing_role']+=1
  counts['questions']+=1
 records.append({'scene':n,'source_sha256':hashlib.sha256(raw).hexdigest(),'schemaVersion':s.get('schemaVersion'),'questions':len(s['questions']),'field_gaps':qs})
result={'scope':'presence-only audit; not native decode, validation, semantics, release readiness','source_groups_sha256':hashlib.sha256(graw).hexdigest(),'scenes':records,'counts':dict(counts)};text=json.dumps(result,ensure_ascii=False,indent=2)+'\n';o=p/'inventory.json'
if o.exists():
 if o.read_text()!=text:raise ValueError('fixed source/output changed')
else:o.write_text(text)
print('scenes',len(records),'counts',dict(counts))
