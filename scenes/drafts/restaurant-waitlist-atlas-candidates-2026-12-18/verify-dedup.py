# coding: utf-8
import hashlib, json
from pathlib import Path
p = Path(__file__).resolve().parent
terms = {
 'party-size':['人数','人數','にんずう','number of people','party size'],
 'reservation':['予約','よやく','預約','預訂','訂位','reservation','booking'],
 'write-name':['名前','なまえ','名字','姓名','name'],
 'estimated-wait':['待ち時間','まちじかん','等待時間','候位時間','waiting time','wait time'],
 'stay-nearby':['近く','ちかく','附近','nearby'],
}
fields = ['id','word','chinese','reading','pronunciation']
evidence = json.loads((p/'public-api-dedup-2026-12-18.json').read_text())
for direction in ['zh-ja','zh-en']:
 reference=evidence['directions'][direction]
 raw=(p/('public-api-'+direction+'-2026-12-18.json')).read_bytes()
 if hashlib.sha256(raw).hexdigest()!=reference['response_sha256']: raise SystemExit('snapshot hash mismatch '+direction)
 d=json.loads(raw)
 if len(d['words'])!=d['total'] or d['total']!=reference['total']: raise SystemExit('count mismatch '+direction)
 for key,ts in terms.items():
  found=[{'id':w['id'],'word':w.get('word'),'chinese':w.get('chinese'),'reading':w.get('reading')} for w in d['words'] if any(t.casefold() in str(w.get(k,'')).casefold() for t in ts for k in fields)]
  if found!=reference['matches'][key]: raise SystemExit('result mismatch '+direction+' '+key)
 print(direction, d['total'], 'records; 5 results match')
