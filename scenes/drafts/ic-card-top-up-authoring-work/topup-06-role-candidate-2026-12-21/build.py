import copy,hashlib,json,pathlib
here=pathlib.Path(__file__).resolve().parent;root=here.parent
def load(name,expected):
 b=(root/name).read_bytes()
 if hashlib.sha256(b).hexdigest()!=expected:raise ValueError('source changed: '+name)
 return json.loads(b)
x=load('scene-working.json','9220c7f54bf357d2a5fa6f90fe1a66942ef87620db6fe2ddc86451d9c9ad6ea5');old=copy.deepcopy(x)
s=load('review-sidecar.json','d1f983e8f3ff5818c8dc8b8f9d6be6ca997cf7be5ee54636e06e8b9720d9a511');q=next(q for q in x['questions'] if q['id']=='ic-card-top-up.topup-06');sq=next(q for q in s['questions'] if q['id']=='ic-card-top-up.topup-06')
if sq['receipt']['status']!='可採用' or sq['receipt']['version_sha256']!='2dfa0b4cd645c4bfeb85ec8ce812acf8f9887ab39e28639162b670123daf5976':raise ValueError('receipt mismatch')
source=sq['source_complete_question']['audio'];ps=q['phrasings']
if len(ps)!=3 or len(source)!=4:raise ValueError('source count')
for i,p in enumerate(ps):
 if p['text']!=source[i]['text'] or 'role' in p or 'speaker' in p:raise ValueError('phrasing mismatch')
 raw=(root/'audio'/p['audio']).read_bytes()
 if hashlib.sha256(raw).hexdigest()!=source[i]['sha256']:raise ValueError('audio mismatch')
 p['role']='first' if i==0 else 'review';p['speaker']='stationStaff'
r=q['response'];raw=(root/'audio'/r['audio']).read_bytes()
if r['text']!=source[3]['text'] or hashlib.sha256(raw).hexdigest()!=source[3]['sha256']:raise ValueError('response mismatch')
check=copy.deepcopy(x);cq=next(q for q in check['questions'] if q['id']=='ic-card-top-up.topup-06')
for p in cq['phrasings']:del p['role'];del p['speaker']
if check!=old:raise ValueError('unexpected change')
out=(json.dumps(x,ensure_ascii=False,indent=2)+'\n').encode();(here/'scene-candidate.json').write_bytes(out);print(hashlib.sha256(out).hexdigest())
