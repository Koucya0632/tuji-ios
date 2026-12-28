import hashlib,json,pathlib
h=pathlib.Path(__file__).resolve().parent;r=h.parent
def load(p,digest):
 b=p.read_bytes()
 if hashlib.sha256(b).hexdigest()!=digest:raise ValueError('source changed '+str(p))
 return json.loads(b)
x=load(r/'scene-working.json','221d4efc9f546624968986e1e55891ffdbcc1b138924c9c5c6c6bcce0d839f67');s=load(r/'review-sidecar.json','87e3fab1d9c14f7d60c20b12560c191dbded94ac9fe71e0bb2ed9cc09cf870b8');q=next(q for q in x['questions'] if q['id']=='city-bus.change-when-stopped');z=next(q for q in s['questions'] if q['id']=='city-bus.change-when-stopped')
if z['receipt']['version_sha256']!='ff9d99903170e26a298205c4723c8323ee26c7ac4bea50c6464611df7ad65309' or z['receipt']['status']!='可採用' or q['goal']!=z['context'] or q['beforeQuestion']!=z['context'] or [p['text'] for p in q['phrasings']]!=z['review_text']['三種問法']:raise ValueError('source mismatch')
for i,lang in enumerate(['zh-Hant','zh-Hans','en']):
 if [c['text'][lang] for c in q['choices']]!=z['review_text']['選項'][i].split(' / '):raise ValueError('choice mismatch '+lang)
print(json.dumps({'id':q['id'],'goal':q['goal'],'phrasings':[p['text'] for p in q['phrasings']],'choices':[c['text'] for c in q['choices']],'receipt':z['receipt']},ensure_ascii=False,indent=2))
