# coding: utf-8
import json,pathlib,hashlib,collections
p=pathlib.Path(__file__).resolve().parent;b=p.parent
sources={'groups':('japan-18-atlas-dependency-groups-v3-2026-12-21/groups.json','bdb6555018fe9599ae96504e4955aa7d098bb328f28c977b2690bb5daa97bab2'),'independent':('japan-18-atlas-dependency-groups-v3-independent-2026-12-21/README.md','3ac9a5290b534612e0c38e3741c376b324e8abbc9f3fc3b121ece3e41d954333'),'words':('konbini-cashier-shift-authoring-work/wordids-live-refresh-2026-12-21/public-words.json','72d288baeed0575f0d4918cec41009c9b97a54b4cab5e04200c22b4919185319'),'bus':('city-bus-authoring-work/scene-working.json','221d4efc9f546624968986e1e55891ffdbcc1b138924c9c5c6c6bcce0d839f67'),'airport':('airport-bus-authoring-work/scene-working.json','6b32b233db02b793320ddd00d7e7b761edb06e4cc2a563e75c112c14cb16be1f')}
def load(k):
 path,h=sources[k];data=(b/path).read_bytes()
 if hashlib.sha256(data).hexdigest()!=h:raise ValueError('source changed '+k)
 return data
g=json.loads(load('groups'));w=json.loads(load('words'));load('independent')
for k in ['bus','airport']:load(k)
if len(g['groups'])!=82 or sum(len(x['members']) for x in g['groups'])!=85 or len(w['words'])!=1469:raise ValueError('counts')
hits=collections.defaultdict(list)
for group in g['groups']:
 for q in group['members']:
  text=' | '.join(v.get('text') or '' for v in q['phrasings'])
  for word in w['words']:
   term=word.get('word','')
   if len(term)>=2 and term in text:hits[word['id']].append({'question_id':q['question_id'],'word':term})
repeated={k:v for k,v in sorted(hits.items()) if len(v)>1}
if {k:len(v) for k,v in repeated.items()}!={'bus':3,'door':2,'soba':2,'telephone':2}:raise ValueError('unexpected repeated literal matches')
ids=['city-bus.change-when-stopped','airport-bus.boarding-point','airport-bus.departure-time'];questions={}
for k in ['bus','airport']:
 for q in json.loads(load(k))['questions']:
  if q['id'] in ids:
   if 'wordIds' in q:raise ValueError('wordIds unexpectedly present')
   questions[q['id']]={'goal':q.get('goal'),'beforeQuestion':q.get('beforeQuestion'),'phrasings':[{'id':a['id'],'text':a['text'],'screen':a.get('screen')} for a in q['phrasings']],'choices':q['choices']}
if set(questions)!=set(ids):raise ValueError('missing question')
row=[x for x in w['words'] if x['id']=='bus']
if len(row)!=1 or row[0].get('word')!='バス':raise ValueError('bus row')
result={'status':'research-only-no-binding','source_sha256':{k:v[1] for k,v in sources.items()},'method':'85 questions, >=2-character Japanese word exact substring in at least one available phrasing; does not evaluate synonyms, semantics, or screens','repeated_literal_matches':repeated,'bus_public_row':row[0],'questions':questions}
raw=json.dumps(result,ensure_ascii=False,indent=2)+'\n'; target=p/'results.json'
if target.exists():
 if target.read_text()!=raw:raise ValueError('fixed results changed')
else:target.write_text(raw)
print('fixed inputs; 85 questions; repeat matches and three full question records match')
