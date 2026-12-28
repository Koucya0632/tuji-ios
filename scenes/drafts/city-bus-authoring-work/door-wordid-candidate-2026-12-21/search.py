import hashlib,json,pathlib
h=pathlib.Path(__file__).resolve().parent;p=h.parent.parent/'konbini-cashier-shift-authoring-work/wordids-live-refresh-2026-12-21/public-words.json';b=p.read_bytes()
if hashlib.sha256(b).hexdigest()!='72d288baeed0575f0d4918cec41009c9b97a54b4cab5e04200c22b4919185319':raise ValueError('snapshot changed')
x=json.loads(b)
if x['total']!=1469 or len(x['words'])!=1469:raise ValueError('count')
queries={'front-door':['バス','前','乗車','ドア','入口'],'numbered-ticket':['整理券','乗車券','番号札','numbered','ticket'],'change-when-stopped':['両替','停車','換錢','零錢','change-machine','バス']}
for q,ts in queries.items():
 print('\n'+q+' terms='+','.join(ts))
 for w in x['words']:
  hits=[t for t in ts if any(t.casefold() in str(w.get(k,'')).casefold() for k in ['word','chinese','id','reading','pronunciation'])]
  if hits:print(w['id'],'|',w['word'],'|',w['chinese'],'|',','.join(hits))
