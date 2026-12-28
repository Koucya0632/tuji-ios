import hashlib,json,pathlib
h=pathlib.Path(__file__).resolve().parent;p=h.parents[1]/'restaurant-waitlist-atlas-candidates-2026-12-18/public-api-zh-ja-2026-12-18.json';b=p.read_bytes()
if hashlib.sha256(b).hexdigest()!='aac41c8976b798ee22bd9cce8e4d98910fff780844cc0c7f1f4662d912e636ed':raise ValueError('snapshot hash mismatch')
x=json.loads(b)
if x['total']!=1450 or len(x['words'])!=1450:raise ValueError('snapshot size mismatch')
terms={'01':['レンジ','電子レンジ','温め','微波','加熱','microwave','お弁当','弁当'],'03':['タバコ','たばこ','煙草','香菸','香烟','cigarette','tobacco'],'04':['宅配','荷物','発送','送る','包裹','寄件','郵寄','parcel','delivery','shipping'],'06':['カード','クレジット','信用卡','刷卡','card','cashless']}
for key,items in terms.items():
 print('\n'+key+' terms='+','.join(items))
 for w in x['words']:
  hits=[t for t in items if any(t.casefold() in str(w.get(k,'')).casefold() for k in ['id','word','chinese','reading','pronunciation'])]
  if hits:print(w['id'],'|',w['word'],'|',w['chinese'],'|',','.join(hits))
