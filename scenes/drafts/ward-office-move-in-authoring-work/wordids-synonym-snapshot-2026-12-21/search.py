import hashlib,json,pathlib
here=pathlib.Path(__file__).resolve().parent
p=here.parents[1]/'restaurant-waitlist-atlas-candidates-2026-12-18/public-api-zh-ja-2026-12-18.json'
b=p.read_bytes()
if hashlib.sha256(b).hexdigest()!='aac41c8976b798ee22bd9cce8e4d98910fff780844cc0c7f1f4662d912e636ed': raise ValueError('snapshot hash mismatch')
x=json.loads(b)
if x['total']!=1450 or len(x['words'])!=1450 or not all(w['targetLanguage']=='ja' for w in x['words']): raise ValueError('snapshot scope mismatch')
terms={'move-01':['転入','転居','引越','搬入','申報','登記','住民票','residence','move-in'],'move-03':['住所','住址','地址','address','住民票','申込書','書類'],'move-04':['世帯主','戶長','户长','家長','家庭','household','世帯'],'move-05':['国民健康保険','国保','健康保険','保険証','保険','保險','保险','insurance']}
fields=['id','word','chinese','reading','pronunciation']
for question,keys in terms.items():
 print('\n'+question+' terms='+','.join(keys))
 for w in x['words']:
  matched=[t for t in keys if any(t.casefold() in str(w.get(k,'')).casefold() for k in fields)]
  if matched:print(w['id'], '|',w['word'],'|',w['chinese'],'|',','.join(matched))
