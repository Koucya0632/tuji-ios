import copy,hashlib,json,pathlib
h=pathlib.Path(__file__).resolve().parent;root=h.parent;drafts=root.parent
def read(path,sha):
 b=path.read_bytes()
 if hashlib.sha256(b).hexdigest()!=sha:raise ValueError('source hash mismatch: '+str(path))
 return json.loads(b)
x=read(root/'scene-working.json','113c3649e70903dda28b7059b0dc0b3840df20b1ee557d35dc1987cc41b1bc73');old=copy.deepcopy(x)
snap=read(drafts/'restaurant-waitlist-atlas-candidates-2026-12-18/public-api-zh-ja-2026-12-18.json','aac41c8976b798ee22bd9cce8e4d98910fff780844cc0c7f1f4662d912e636ed')
if snap['total']!=1450 or len(snap['words'])!=1450:raise ValueError('snapshot size')
w=next(w for w in snap['words'] if w['id']=='microwave')
if w['word']!='電子レンジ' or w['chinese']!='微波爐' or w['targetLanguage']!='ja':raise ValueError('word mismatch')
q=next(q for q in x['questions'] if q['id']=='konbini-cashier-shift.konbini-01')
if 'wordIds' in q or 'wordReveal' in q or 'beforeQuestion' in q or q['phrasings'][2]['text']!='これ、レンジお願いします。':raise ValueError('question changed')
q['wordIds']=['microwave'];q['wordReveal']='afterResolution';q['beforeQuestion']=copy.deepcopy(q['goal'])
check=copy.deepcopy(x);cq=next(q for q in check['questions'] if q['id']=='konbini-cashier-shift.konbini-01')
for k in ['wordIds','wordReveal','beforeQuestion']:del cq[k]
if check!=old:raise ValueError('unexpected change')
out=(json.dumps(x,ensure_ascii=False,indent=2)+'\n').encode();(h/'scene-candidate.json').write_bytes(out);print(hashlib.sha256(out).hexdigest())
