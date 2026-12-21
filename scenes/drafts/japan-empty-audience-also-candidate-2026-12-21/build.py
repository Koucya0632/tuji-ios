# coding: utf-8
import pathlib,hashlib,json
p=pathlib.Path(__file__).resolve().parent;b=p.parent
def sha(data):return hashlib.sha256(data).hexdigest()
def fixed(f,h):
 v=f.read_bytes()
 if sha(v)!=h:raise ValueError('source SHA mismatch '+str(f))
 return v
req=fixed(p/'source-request.md','82b4b10d16043c3868ac5d08cf66ca931ec3e8decd3368e92b8f184756e8bbdd').decode();items=[('university-class','80f180642ab17bfe0344813b5375c70c3e5ad8fb4b0ab75eadb3ee7d712cab5c','student','free'),('university-international-office','45498c4fb545fd9e11d7abfac40571f753aea63e40e6c33f4b313907c68509d8','student','free'),('resort-housekeeping-shift','1ea69a629ddfaac7b94c57077e56654e8638f4590ac8e2c75394e77299835cab','working-holiday','lifetime')]; evidence=[]
for id,h,primary,access in items:
 rows=[line for line in req.splitlines() if line.startswith('| `'+id+'` |')]
 if len(rows)!=1 or len(rows[0].split('|'))<6 or rows[0].split('|')[3].strip()!='—':raise ValueError('request add tag '+id)
 root=b/(id+'-authoring-work');scene=json.loads(fixed(root/'scene-working.json',h))
 if scene['audience']!={'also':None,'primary':primary} or scene['access']!=access:raise ValueError('audience/access '+id)
 refs={}
 for q in scene['questions']:
  for z in [*q['phrasings'],q['response']]:
   if z.get('audio'):refs[z['audio']]=sha((root/'audio'/z['audio']).read_bytes())
 scene['audience']['also']=[];output=json.dumps(scene,ensure_ascii=False,indent=2)+'\n';f=p/(id+'.json')
 if f.exists():
  if f.read_text()!=output:raise ValueError('candidate changed '+id)
 else:f.write_text(output)
 evidence.append({'scene':id,'source_sha256':h,'candidate_sha256':sha(output.encode()),'request_row':rows[0],'audience_before':{'also':None,'primary':primary},'audience_after':{'also':[],'primary':primary},'access':access,'schemaVersion':scene['schemaVersion'],'audio_hashes':dict(sorted(refs.items()))})
result={'status':'pending-independent-review-not-published','request_sha256':'82b4b10d16043c3868ac5d08cf66ca931ec3e8decd3368e92b8f184756e8bbdd','scenes':evidence};v=json.dumps(result,ensure_ascii=False,indent=2)+'\n';f=p/'evidence.json'
if f.exists():
 if f.read_text()!=v:raise ValueError('evidence changed')
else:f.write_text(v)
print('3 rows and audience/access verified; candidates and',sum(len(z['audio_hashes']) for z in evidence),'audio hashes fixed')
