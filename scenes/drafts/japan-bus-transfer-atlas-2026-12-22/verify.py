import hashlib,json,unicodedata
from pathlib import Path
D=Path(__file__).resolve().parent
need=lambda c,m: None if c else (_ for _ in ()).throw(ValueError(m))
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
e=json.loads((D/'dedup.json').read_text());snapshot=json.loads((D/'public-zh-ja.json').read_text());need(sha(D/'public-zh-ja.json')==e['sha256'] and snapshot['total']==len(snapshot['words'])==e['total']==e['words']==1469,'snapshot')
for name,digest in e['scene_sha256'].items():need(sha(D/name)==digest,'scene '+name)
def norm(s):return unicodedata.normalize('NFKC',str(s or '')).casefold()
for group in e['groups'].values():
 matches=[]
 for row in snapshot['words']:
  if any(norm(term) in norm(row.get(k,'')) for term in group['queries'] for k in ['id','word','chinese','reading','pronunciation']):matches.append({k:row.get(k) for k in ['id','word','chinese','reading'] if k in row})
 need(matches==group['matches'],'dedup')
prior=json.loads((D/'prior-comparison.json').read_text())
for name,digest in prior['old_sources'].items():need(sha(D/name)==digest,'prior '+name)
old_transfer=json.loads((D/'prior/jp-three-atlas-text-candidates-2026-12-18.json').read_text())
old_ticket=json.loads((D/'prior/jp-fourth-three-atlas-text-candidates-2026-12-18.json').read_text())
need(any(x.get('candidate_key')=='change-trains' and x['headword']['ja']=='乗り換える' for x in old_transfer['records']),'prior transfer')
need(any(x.get('key')=='bus-numbered-ticket' and x['ja']=='整理券' for x in old_ticket['records']),'prior ticket')
rows=json.loads((D/'candidates.json').read_text());need(len(rows)==4 and {x['candidate_id'] for x in rows}=={'draft-front-door-bus','bus-numbered-ticket','draft-exchange-money','change-trains'},'candidates')
need(next(x for x in rows if x['candidate_id']=='change-trains')['headword_ja']=='乗り換える','transfer form')
for row in rows:
 need(row['status']=='candidate_not_published' and len(row['examples'])==2,'status/examples')
 need(''.join(s['text'] for s in row['reading_segments'])==row['headword_ja'] and ''.join(s.get('ruby',s['text']) for s in row['reading_segments'])==row['reading'],'reading')
 for ex in row['examples']:
  for lang in ['en','ja']:
   spans=ex[lang+'_spans'];need(''.join(s['text'] for s in spans)==ex[lang],'rebuild '+row['candidate_id']);taps=[s for s in spans if s['clickable']];need(2<=len(taps)<=8,'taps')
   for span in taps:
    need(all(span.get('gloss',{}).get(k) for k in ['zh-Hant','ja','en']),'gloss')
    if lang=='ja':need(bool(span.get('kana')),'kana')
print('OK: snapshot/dedup, fixed scenes, four candidates, 16 span sequences; semantic review remains pending')
