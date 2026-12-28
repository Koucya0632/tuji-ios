import hashlib,json
from pathlib import Path
D=Path(__file__).resolve().parent
def r(n):return json.loads((D/n).read_text())
def req(v,m):
 if not v:raise ValueError(m)
def sha(n):return hashlib.sha256((D/n).read_bytes()).hexdigest()
pins={'candidates.json':'537c95a5f697133b5f7ee88f9d9598879c8d3a051040172caa25f8d92a14ab02','scene-source.json':'d279f50b352aeda7594e88b7f444f11018684673644907a068aa215cbae1830c','sidecar-source.json':'af215be562b79af02213f1543dfc03eb0cd7484d24fe43e978e28fd0f1b06b13','receipt.json':'79b6194caeb8402ac9e32a17cd4ef121afd7919b200fbb073a1aee81f96982e5','snapshot-zh-en.json':'e5926dc052dc052c934082f0acb5d6e76e485f8d53c7aab5fee5c544539e134f','snapshot-zh-ja.json':'72d288baeed0575f0d4918cec41009c9b97a54b4cab5e04200c22b4919185319','dedup-scan.json':'369b96f24e541a7e793e3fb89e5752e0b699b33a7cbb7b1d408fa58a2b7b8809'}
for name,h in pins.items():req(sha(name)==h,name)
scan=r('dedup-scan.json')
for name in ('snapshot-zh-en.json','snapshot-zh-ja.json'):
 words=r(name)['words'];rec=scan[name];found=[]
 for w in words:
  text=' '.join(str(w.get(k,'')) for k in ('id','word','chinese')).casefold();m=[x for x in rec['terms'] if x.casefold() in text]
  if m:found.append({'id':w['id'],'word':w['word'],'chinese':w.get('chinese'),'matched':m})
 req(found==rec['hits'] and len(words)==rec['total'],'dedup scan')
scene=r('scene-source.json');side=r('sidecar-source.json');receipt=r('receipt.json');items=r('candidates.json')['candidates'];req(len(items)==2,'candidate count')
for c in items:
 req(''.join(x['text'] for x in c['reading_segments'])==c['headword_ja'] and ''.join(x['kana'] for x in c['reading_segments'])==c['reading_ja'],'reading');req(len(c['examples'])==2,'examples')
 for link in c['scene_links']:
  q=next(x for x in scene['questions'] if x['id']==link['question_id']);sq=next(x for x in side['questions'] if x['id']==q['id']);req(sq['receipt'] in receipt['entries'] and sq['receipt']['status']=='可採用','receipt');req(link['scene_sha256']==pins['scene-source.json'] and link['goal']==q['goal'] and link['choices']==q['choices'] and link['phrasings']==[p['text'] for p in q['phrasings']],'linked question')
 for ex in c['examples']:
  for lang in ('en','ja'):
   spans=ex['spans'][lang];req(''.join(x['text'] for x in spans)==ex[lang],'span reconstruction');tap=[x for x in spans if 'gloss' in x];req(2<=len(tap)<=8,'tap count')
   for x in tap:req(set(x['gloss'])=={'en','ja','zh-Hant'} and all(x['gloss'].values()) and (lang!='ja' or x.get('kana')),'gloss/kana')
print('PASS: pinned sources, 3 receipts, finite dedup scan and 4 reconstructed examples; semantic/IPA/media/UI not certified')
