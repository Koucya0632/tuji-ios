import hashlib,json,pathlib
h=pathlib.Path(__file__).resolve().parent;draft=h.parents[1]
def load(p,sha,count):
 b=p.read_bytes()
 if hashlib.sha256(b).hexdigest()!=sha:raise ValueError('hash mismatch '+str(p))
 x=json.loads(b);w=x['words']
 if x['total']!=count or len(w)!=count or len({a['id'] for a in w})!=count or any(a.get('targetLanguage')!='ja' for a in w):raise ValueError('snapshot scope mismatch')
 return {a['id']:a for a in w}
a=load(draft/'restaurant-waitlist-atlas-candidates-2026-12-18/public-api-zh-ja-2026-12-18.json','aac41c8976b798ee22bd9cce8e4d98910fff780844cc0c7f1f4662d912e636ed',1450)
b=load(h/'public-words.json','72d288baeed0575f0d4918cec41009c9b97a54b4cab5e04200c22b4919185319',1469)
old={'01':['レンジ','電子レンジ','温め','微波','加熱','microwave','お弁当','弁当'],'03':['タバコ','たばこ','煙草','香菸','香烟','cigarette','tobacco'],'04':['宅配','荷物','発送','送る','包裹','寄件','郵寄','parcel','delivery','shipping'],'06':['カード','クレジット','信用卡','刷卡','card','cashless']}
new={'01':['暖め','あたため','温める','弁当温','warm','heat'],'03':['タバコ売','たばこ売','シガレット','喫煙','煙草売','smoking'],'04':['配送','郵送','宅急便','小包','配送受付','送り状','送付','courier','ship'],'06':['支払','支払い','決済','電子決済','現金','クレカ','付款','支付','payment','pay','terminal','reader']}
fields=['id','word','chinese','reading','pronunciation']
def match(db,terms):
 return {k for k,w in db.items() if any(t.casefold() in str(w.get(f,'')).casefold() for f in fields for t in terms)}
print('added',len(b.keys()-a.keys()),'removed',len(a.keys()-b.keys()),'changed',len([k for k in a.keys()&b.keys() if a[k]!=b[k]]))
print('\n新增逐條')
for k in sorted(b.keys()-a.keys()):print(k,'|',b[k]['word'],'|',b[k]['chinese'])
for q in old:
 print('\n題',q,'舊查詢',','.join(old[q])); print('舊查詢新增匹配',sorted(match(b,old[q])-match(a,old[q])))
 print('延伸查詢',','.join(new[q]))
 for k in sorted(match(b,new[q])):print(k,'|',b[k]['word'],'|',b[k]['chinese'])
