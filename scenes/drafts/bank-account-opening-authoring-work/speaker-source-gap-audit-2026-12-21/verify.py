import hashlib,json,pathlib
h=pathlib.Path(__file__).resolve().parent;r=h.parent
def load(p,sha):
 b=p.read_bytes()
 if hashlib.sha256(b).hexdigest()!=sha:raise ValueError('changed '+str(p))
 return json.loads(b)
x=load(r/'scene-working.json','53e449543aad91dbfd221d556a19f4dc17186887f86eacd8c302908233dc5398');s=load(r/'review-sidecar.json','72b7cafca7f257055cd4c0a52db2893e8feb3cf7d68fa9d15fb481fb308e2711')
for suffix in ['seal-signature-guidance','address','card-delivery']:
 id='bank-account-opening.'+suffix;q=next(q for q in x['questions'] if q['id']==id);sq=next(q for q in s['questions'] if q['id']==id)
 if len(q['phrasings'])!=3 or any('speaker' in p for p in q['phrasings']):raise ValueError('source changed '+id)
 print(id,'receipt',sq['receipt']['status'],sq['receipt']['version_sha256'])
 for p in q['phrasings']:
  ap=r/'audio'/p['audio'];print(' ',p['id'],p['voice'],hashlib.sha256(ap.read_bytes()).hexdigest())
