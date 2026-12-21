import copy,hashlib,json,pathlib,xml.etree.ElementTree as ET
here=pathlib.Path(__file__).resolve().parent
root=here.parent
scene_bytes=(root/'scene-working.json').read_bytes(); side_bytes=(root/'review-sidecar.json').read_bytes()
def sha(b): return hashlib.sha256(b).hexdigest()
if sha(scene_bytes)!='9220c7f54bf357d2a5fa6f90fe1a66942ef87620db6fe2ddc86451d9c9ad6ea5' or sha(side_bytes)!='d1f983e8f3ff5818c8dc8b8f9d6be6ca997cf7be5ee54636e06e8b9720d9a511': raise ValueError('source changed')
x=json.loads(scene_bytes); orig=copy.deepcopy(x)
q=next(q for q in x['questions'] if q['id']=='ic-card-top-up.topup-05'); side=next(q for q in json.loads(side_bytes)['questions'] if q['id']==q['id'] and q['id']=='ic-card-top-up.topup-05')
if q['phrasings'] or side['receipt']['status']!='可採用':raise ValueError('source state')
q['beforeQuestion']=copy.deepcopy(q['goal']); q['phrasings']=[]
assets=pathlib.Path('/Users/rex/Desktop/tuji/docs/content/scenes-three-audiences/jp-ic-topup-realistic-2026-12-04')
for i,s in enumerate(side['source_complete_question']['screens']):
 data=(assets/s['path']).read_bytes()
 if sha(data)!=s['sha256']:raise ValueError('screen changed: '+s['path'])
 lines=[]
 for el in ET.fromstring(data).iter():
  if el.tag.endswith('text') and 250<=float(el.attrib.get('y',0))<=800:lines.append((float(el.attrib['y']),''.join(el.itertext())))
 lines.sort(key=lambda v:v[0]); text=[v[1] for v in lines]
 if len(text)!=4 or text[0]!='チャージ完了' or s['prompt'] not in text:raise ValueError('unexpected SVG')
 order=[s['map'][c] for c in ['A','B','C']]
 q['phrasings'].append({'id':q['id']+'.draft-screen-p'+str(i+1),'role':'first' if i==0 else 'review','speaker':'screen','speed':'normal','ambience':False,'screen':{'heading':text[0],'detail':'\n'.join(text[1:]),'buttons':[],'interaction':'read-only','choiceOrder':order}})
check=copy.deepcopy(x);cq=next(q for q in check['questions'] if q['id']=='ic-card-top-up.topup-05');cq['phrasings']=[];del cq['beforeQuestion']
if check!=orig:raise ValueError('unexpected scene change')
out=(json.dumps(x,ensure_ascii=False,indent=2)+'\n').encode();(here/'scene-candidate.json').write_bytes(out);print('candidate sha256',sha(out))
