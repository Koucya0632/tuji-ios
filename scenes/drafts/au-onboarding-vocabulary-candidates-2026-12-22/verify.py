import hashlib,json
from pathlib import Path
D=Path(__file__).resolve().parent
def r(n):return json.loads((D/n).read_text())
def req(v,m):
 if not v:raise ValueError(m)
def sha(n):return hashlib.sha256((D/n).read_bytes()).hexdigest()
pins={'candidates.json':'9db930f4a5ec19fca4aca10bce5720a168a3de863b1e914ba01211384489ce30','scene-source.json':'6189278b34eca1dfeeb44af4187634c43ba573a12e04f39e2f9fdfb8c4cd32d0','sidecar-source.json':'ba5287e416f907847ac2f8a5968d76d610301b557abe4fbe2aef9259f1415458','receipt.json':'631a7d30fbe8f45b9099ead3ef221af036965bdb9611952502feef8e84e6c77d','snapshot-zh-en.json':'e5926dc052dc052c934082f0acb5d6e76e485f8d53c7aab5fee5c544539e134f','snapshot-zh-ja.json':'72d288baeed0575f0d4918cec41009c9b97a54b4cab5e04200c22b4919185319','dedup-scan.json':'ab787e1c978aec76f33c1834e968512f55c61985d76a195a92ba983eec69dbd7'}
for n,h in pins.items():req(sha(n)==h,n)
scan=r('dedup-scan.json')
for n in ('snapshot-zh-en.json','snapshot-zh-ja.json'):
 words=r(n)['words'];rec=scan[n];hits=[]
 for w in words:
  s=' '.join(str(w.get(k,'')) for k in ('id','word','chinese')).casefold();m=[x for x in rec['terms'] if x.casefold() in s]
  if m:hits.append({'id':w['id'],'word':w['word'],'chinese':w.get('chinese'),'matched':m})
 req(len(words)==rec['total'] and hits==rec['hits'],'dedup scan')
scene=r('scene-source.json');side=r('sidecar-source.json');receipt=r('receipt.json');items=r('candidates.json')['items'];req(len(items)==2,'candidate count')
for item in items:
 req(''.join(x['text'] for x in item['reading_segments'])==item['headword_ja'] and ''.join(x['kana'] for x in item['reading_segments'])==item['reading_ja'],'reading')
 link=item['scene_link'];q=next(x for x in scene['questions'] if x['id']==link['question_id']);s=next(x for x in side['questions'] if x['id']==q['id']);req(s['receipt'] in receipt['entries'] and s['receipt']['status']=='可採用','receipt');req(link['scene_sha256']==pins['scene-source.json'] and link['goal']==q['goal'] and link['choices']==q['choices'] and link['phrasings']==[x['text'] for x in q['phrasings']],'scene')
 req(len(item['examples'])==2,'examples')
 for e in item['examples']:
  for lang in ('en','ja'):
   spans=e['spans'][lang];req(''.join(x['text'] for x in spans)==e[lang],'reconstruct');taps=[x for x in spans if 'gloss'in x];req(2<=len(taps)<=8,'tap count')
   for x in taps:req(set(x['gloss'])=={'en','ja','zh-Hant'} and all(x['gloss'].values()) and (lang!='ja' or x.get('kana')),'gloss/kana')
second=next(x for x in items if x['candidate_key']=='emergency-contact-person')['examples'][1]
req(second['ja']=='姉を緊急連絡先として記入する前に、本人に確認します。' and second['spans']['ja'][3]=={'text':'として'},'emergency corrected phrase')
req([x['kana'] for x in second['spans']['ja'] if 'gloss' in x]==['あね','きんきゅうれんらくさき','きにゅうする','まえ','ほんにん','かくにんします'],'emergency kana')
print('PASS pinned sources, two receipts, finite dedup scan, reading/4-example segmentation; semantic/IPA/media/UI not certified')
