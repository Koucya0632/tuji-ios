# coding:utf-8
import json,hashlib,unicodedata,re
from pathlib import Path
D=Path(__file__).resolve().parent
def need(ok,message):
 if not ok:raise ValueError(message)
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
fixed={'source-scene.json':'3c1289cb09fa7aef31a6d5b70be9b053001173da953110649795a1b2f6886293','snapshots/zh-en.json':'e5926dc052dc052c934082f0acb5d6e76e485f8d53c7aab5fee5c544539e134f','snapshots/zh-ja.json':'72d288baeed0575f0d4918cec41009c9b97a54b4cab5e04200c22b4919185319'}
for p,h in fixed.items():need(sha(D/p)==h,'source '+p)
normal=lambda s:unicodedata.normalize('NFKC',str(s or '')).casefold().strip()
queries={'break':['break','rest','休憩','休息'],'wipe down':['wipe','clean','拭く','擦拭'],'help':['help','assist','hand','手伝い','協助','幫忙']}
result={}
for lang,count in [('en',1488),('ja',1469)]:
 snap=json.loads((D/f'snapshots/zh-{lang}.json').read_text());need(snap['total']==len(snap['words'])==count,'snapshot count');result[lang]={}
 for concept,terms in queries.items():
  result[lang][concept]={}
  for term in terms:
   result[lang][concept][term]=[{k:w.get(k) for k in ['id','word','chinese','reading']} for w in snap['words'] if any(normal(term) in normal(w.get(k)) for k in ['id','word','chinese','reading','pronunciation'])]
expected=json.loads((D/'dedup-results.json').read_text());need(result==expected,'search result changed')
need(sha(D/'candidates.json')=='79d81bc05ccabdb97b7c9f2c67f6b6b06a23352e9bf8fd9b614c3daa05a22656','candidate pin');data=json.loads((D/'candidates.json').read_text());need(len(data['items'])==3,'candidate count');scene=json.loads((D/'source-scene.json').read_text()); expected_phrases={'au-first-shift.break':['You have a thirty-minute break today.','Your break today is thirty minutes.','You get thirty minutes for your break today.'],'au-first-shift.closing':['Please wipe down the tables before closing.','Before we close, wipe the tables down.','Can you wipe the tables before we close?'],'au-first-shift.help':['If you need help, give me a shout.','Call out to me if you need a hand.','If you need a hand, just let me know.']}
for item in data['items']:
 q=next(x for x in scene['questions'] if x['id']==item['question']);need([p['text'] for p in q['phrasings']]==expected_phrases[item['question']],'question wording');need(item['ipa'] is None and len(item['examples'])==2,'IPA/example count');need(''.join(x['text'] for x in item['reading_segments'])==item['ja_headword'],'headword');need(''.join(x['ruby'] or x['text'] for x in item['reading_segments'])==item['ja_reading'],'reading')
 for x in item['examples']:
  if item['en_headword']=='break':need(sum(t['text']=='take a break' and t['clickable'] for t in x['spans']['en'])==1,'break phrase')
  for lang in ['en','ja']:
   spans=x['spans'][lang];need(''.join(s['text'] for s in spans)==x[lang],'span reconstruction');need(lang!='en' or all(not re.search(r'\bI\b',s['text']) for s in spans if not s['clickable']),'non-clickable pronoun');taps=[s for s in spans if s['clickable']];need(2<=len(taps)<=8,'tap count')
   for t in taps:need(all(t['gloss'].get(k) for k in ['zh-Hant','ja','en']) and (lang!='ja' or t.get('reading')),'tap metadata')
print('OK fixed snapshots, per-query results, scene phrases, three candidates, two examples and span reconstruction; semantics/CEFR/IPA/media remain pending')
