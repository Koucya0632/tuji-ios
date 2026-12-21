import copy,hashlib,json,pathlib
h=pathlib.Path(__file__).resolve().parent;r=h.parent;d=r.parent
def sha(b):return hashlib.sha256(b).hexdigest()
def read(p,expected):
 b=p.read_bytes()
 if sha(b)!=expected:raise ValueError('source changed '+str(p))
 return json.loads(b)
x=read(r/'scene-working.json','221d4efc9f546624968986e1e55891ffdbcc1b138924c9c5c6c6bcce0d839f67');original=copy.deepcopy(x)
s=read(r/'review-sidecar.json','87e3fab1d9c14f7d60c20b12560c191dbded94ac9fe71e0bb2ed9cc09cf870b8')
w=read(d/'konbini-cashier-shift-authoring-work/wordids-live-refresh-2026-12-21/public-words.json','72d288baeed0575f0d4918cec41009c9b97a54b4cab5e04200c22b4919185319')
audio=read(h/'audio-hashes.json','34f6c931649594d12b34e94c5dd0666a50fc2bd533795ff66ac236628648cb0c')
current={p.name:sha(p.read_bytes()) for p in (r/'audio').iterdir() if p.is_file()}
if current!=audio:raise ValueError('audio changed')
for suffix in ['numbered-ticket','change-when-stopped']:
 question=next(item for item in x['questions'] if item['id']=='city-bus.'+suffix)
 side=next(item for item in s['questions'] if item['id']=='city-bus.'+suffix)
 if side['receipt']['status']!='可採用' or question['goal']!=side['context'] or question['beforeQuestion']!=side['context'] or [p['text'] for p in question['phrasings']]!=side['review_text']['三種問法']:raise ValueError('receipt text mismatch '+suffix)
 for i,lang in enumerate(['zh-Hant','zh-Hans','en']):
  if [choice['text'][lang] for choice in question['choices']]!=side['review_text']['選項'][i].split(' / '):raise ValueError('choice mismatch '+suffix+' '+lang)
word=next(a for a in w['words'] if a['id']=='door')
if w['total']!=1469 or len(w['words'])!=1469 or word['word']!='ドア' or word['chinese']!='門' or word['targetLanguage']!='ja':raise ValueError('word mismatch')
q=next(q for q in x['questions'] if q['id']=='city-bus.front-door');sq=next(q for q in s['questions'] if q['id']=='city-bus.front-door')
if sq['receipt']['status']!='可採用' or sq['receipt']['version_sha256']!='6fb447fd539c72a212f8082333776be435a332193665f44d01fbe7a7c6100db0' or q['beforeQuestion']!=sq['context'] or 'wordIds' in q or 'wordReveal' in q:raise ValueError('question mismatch')
if q['goal']!=sq['context'] or len(q['choices'])!=3 or [a['text'] for a in q['choices']]!=[a['text'] for a in sq['review_text']['choices']] or [a['correct'] for a in q['choices']]!=[True,False,False]:raise ValueError('three-language context or choices changed')
for i in range(3):
 if q['phrasings'][i]['text']!=sq['review_text']['phrasings'][i]['text']:raise ValueError('phrasing changed')
q['wordIds']=['door'];q['wordReveal']='afterResolution'
check=copy.deepcopy(x);cq=next(q for q in check['questions'] if q['id']=='city-bus.front-door');del cq['wordIds'];del cq['wordReveal']
if check!=original:raise ValueError('unexpected changes')
out=(json.dumps(x,ensure_ascii=False,indent=2)+'\n').encode();(h/'scene-candidate.json').write_bytes(out);print(sha(out))
