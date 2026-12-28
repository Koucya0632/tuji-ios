import hashlib,json
from pathlib import Path
D=Path(__file__).resolve().parent
def req(v,m):
 if not v:raise ValueError(m)
def read(n):return json.loads((D/n).read_text())
def sha(n):return hashlib.sha256((D/n).read_bytes()).hexdigest()
pins={'dedup-scan.json':'8b11b147f8715a29b93cf294a61223ad8e0a8c15a1a45dc884bc837fafbca486','candidates.json':'9bd3a61539249b421cfaf8c1b5099c3f441527cae4d1bd48c2e26f235628d9db','scene-source.json':'c96b3f3ccfd5b807a333a1b079cf430465a91117aa5ef479361cdc102ba17ed4','sidecar-source.json':'195523f9273956721f456ac80d6049d140d20ffce8966e7ed2bb40ea4cdb25e1','receipt.json':'eec6cfb2fb800da47455be3eee0ebfcd3baaf44b5c4d0f405204ddaa96b0d650','snapshot-zh-en.json':'e5926dc052dc052c934082f0acb5d6e76e485f8d53c7aab5fee5c544539e134f','snapshot-zh-ja.json':'72d288baeed0575f0d4918cec41009c9b97a54b4cab5e04200c22b4919185319'}
for n,h in pins.items():req(sha(n)==h,n)
en=read('snapshot-zh-en.json');ja=read('snapshot-zh-ja.json');req(en['total']==len(en['words'])==1488 and ja['total']==len(ja['words'])==1469,'snapshot counts')
scan=read('dedup-scan.json')
for name in ('snapshot-zh-en.json','snapshot-zh-ja.json'):
 d=read(name); record=scan[name];hits=[]
 for w in d['words']:
  text=' '.join(str(w.get(k,'')) for k in ['id','word','chinese']).casefold();matches=[t for t in record['terms'] if t.casefold() in text]
  if matches:hits.append({'id':w['id'],'word':w['word'],'chinese':w.get('chinese'),'matched':matches})
 req(record['total']==len(d['words']) and record['hits']==hits,'dedup scan')
items=read('candidates.json')['candidates'];req(items[0]['examples'][1]['spans']['en'][0]=={'text':'Please '} and items[0]['examples'][1]['spans']['en'][1]['text']=='update' and 'gloss' in items[0]['examples'][1]['spans']['en'][1],'please update split');scene=read('scene-source.json');side=read('sidecar-source.json');receipt=read('receipt.json');req(len(items)==2,'count')
for c in items:
 req(not any(w.get('word','').casefold()==c['headword_en'].casefold() for w in en['words']),'english exact duplicate');req(not any(w.get('word','')==c['headword_ja'] for w in ja['words']),'japanese exact duplicate')
 link=c['scene_link'];q=next(x for x in scene['questions'] if x['id']==link['question_id']);sq=next(x for x in side['questions'] if x['id']==q['id']);req(sq['receipt'] in receipt['entries'] and sq['receipt']['status']=='可採用','receipt');req(link['scene_sha256']==pins['scene-source.json'] and link['phrasings']==[x['text'] for x in q['phrasings']] and link['choices']==q['choices'] and link['question_goal']==q['goal'],'scene')
 req(''.join(x['text'] for x in c['reading_segments'])==c['headword_ja'] and ''.join(x['kana'] for x in c['reading_segments'])==c['reading_ja'],'reading');req(len(c['examples'])==2,'examples')
 for example in c['examples']:
  for lang in ['en','ja']:
   spans=example['spans'][lang];req(''.join(x['text'] for x in spans)==example[lang],'reconstruction');taps=[x for x in spans if 'gloss' in x];req(2<=len(taps)<=8,'tap count')
   for t in taps:req(set(t['gloss'])=={'en','ja','zh-Hant'} and all(t['gloss'].values()) and (lang!='ja' or t.get('kana')),'gloss')
print('PASS: exact headword scan, fixed sources and receipts, 4 bilingual span reconstructions; semantic dedup, IPA, media and UI not verified')
