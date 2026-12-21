# coding: utf-8
import pathlib,json,hashlib
out=pathlib.Path(__file__).resolve().parent; root=out.parent; drafts=root.parent
snapshot=drafts/'konbini-cashier-shift-authoring-work/wordids-live-refresh-2026-12-21/public-words.json'
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
if digest(snapshot)!='72d288baeed0575f0d4918cec41009c9b97a54b4cab5e04200c22b4919185319':raise SystemExit('snapshot mismatch')
s=json.loads((root/'scene-working.json').read_bytes()); x=json.loads(snapshot.read_bytes());words=x['words']
if x['total']!=1469 or len(words)!=1469 or len({w['id'] for w in words})!=1469:raise SystemExit('count mismatch')
groups={'destination':['行き先','目的地','destination','bus','バス'],'departure-time':['出発','時刻','時間','時計','departure','time','bus','バス'],'party-size':['人数','何名','乗客','乘客','passenger','party','二人'],'one-way':['片道','往復','單程','来回','one-way','round-trip','ticket','乗車券'],'boarding-point':['乗り場','乘車處','boarding','platform','バス停','bus-stop'],'luggage':['荷物','行李','luggage','suitcase','スーツケース','trunk','baggage']}; fields=['id','word','chinese','reading','pronunciation'];results={}
for group,terms in groups.items():
 results[group]={}
 for t in terms:
  results[group][t]=[{'id':w['id'],'word':w['word'],'chinese':w['chinese']} for w in words if any(t.casefold() in str(w.get(k,'')).casefold() for k in fields)]
refs={};qs=[]
for q in s['questions']:
 if 'wordIds' in q:raise SystemExit('unexpected wordIds present')
 qs.append({'id':q['id'],'goal':q['goal'],'phrasings':[p['text'] for p in q['phrasings']],'choices':q['choices'],'response':q['response']['text']})
 for item in [*q['phrasings'],q['response']]:
  name=item.get('audio')
  if name:
   p=root/'audio'/name
   if not p.is_file():raise SystemExit('audio missing '+name)
   refs[name]=digest(p)
manifest={'scene':{'file':'scene-working.json','sha256':digest(root/'scene-working.json'),'schemaVersion':s['schemaVersion'],'revision':s['revision']},'sidecar':digest(root/'review-sidecar.json'),'receipt':digest(root/'accepted-question-review-original.json'),'audio_evidence':digest(root/'audio-evidence.json'),'snapshot_sha256':digest(snapshot),'questions':qs,'referenced_audio_sha256':refs,'search_results':results}
expected=(out/'audit-results.json').read_text(); actual=json.dumps(manifest,ensure_ascii=False,indent=2)+'\n'
if actual!=expected:raise SystemExit('fixed manifest differs; source, audio or query changed')
print('fixed manifest matches; 6 missing wordIds,',len(refs),'referenced audio SHA values; snapshot',digest(snapshot))
