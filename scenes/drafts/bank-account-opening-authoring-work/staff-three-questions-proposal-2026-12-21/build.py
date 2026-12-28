import copy,hashlib,json,pathlib
h=pathlib.Path(__file__).resolve().parent;r=h.parent
def sha(b):return hashlib.sha256(b).hexdigest()
def load(p,expected):
 b=p.read_bytes()
 if sha(b)!=expected:raise ValueError('source changed '+str(p))
 return json.loads(b)
x=load(r/'scene-working.json','53e449543aad91dbfd221d556a19f4dc17186887f86eacd8c302908233dc5398');old=copy.deepcopy(x)
s=load(r/'review-sidecar.json','72b7cafca7f257055cd4c0a52db2893e8feb3cf7d68fa9d15fb481fb308e2711')
records=(r/'speaker-source-gap-audit-2026-12-21/source-audio-hashes.txt').read_bytes()
if sha(records)!='53fc57bd7c688b2ce7c24731d256ff41821d776de13d15009d8514f01a6bd394':raise ValueError('audio record changed')
lines=records.decode().splitlines()
for suffix in ['seal-signature-guidance','address','card-delivery']:
 id='bank-account-opening.'+suffix;q=next(q for q in x['questions'] if q['id']==id);sq=next(q for q in s['questions'] if q['id']==id)
 if sq['receipt']['status']!='可採用' or len(q['phrasings'])!=3:raise ValueError('source mismatch')
 for p in q['phrasings']:
  if 'speaker' in p:raise ValueError('existing speaker')
  actual=sha((r/'audio'/p['audio']).read_bytes());expected='  '+p['id']+' '+p['voice']+' '+actual
  if expected not in lines:raise ValueError('audio mismatch '+p['id'])
  p['speaker']='staff'
check=copy.deepcopy(x)
for suffix in ['seal-signature-guidance','address','card-delivery']:
 q=next(q for q in check['questions'] if q['id']=='bank-account-opening.'+suffix)
 for p in q['phrasings']:del p['speaker']
if check!=old:raise ValueError('unexpected diff')
out=(json.dumps(x,ensure_ascii=False,indent=2)+'\n').encode();(h/'scene-candidate.json').write_bytes(out);print(sha(out))
