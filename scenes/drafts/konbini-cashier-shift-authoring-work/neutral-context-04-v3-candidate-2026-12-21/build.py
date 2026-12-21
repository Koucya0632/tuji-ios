import copy,hashlib,json,pathlib
here=pathlib.Path(__file__).resolve().parent;b=(here.parent/'scene-working.json').read_bytes()
if hashlib.sha256(b).hexdigest()!='113c3649e70903dda28b7059b0dc0b3840df20b1ee557d35dc1987cc41b1bc73':raise ValueError('source changed')
x=json.loads(b);old=copy.deepcopy(x);q=next(q for q in x['questions'] if q['id']=='konbini-cashier-shift.konbini-04');oldgoal=copy.deepcopy(q['goal'])
q['goal']={'zh-Hant': '你在便利商店櫃台工作，客人提出一項請求。本練習假設客人的這項請求符合本店辦理條件。', 'zh-Hans': '你在便利店柜台工作，顾客提出一项请求。本练习假设顾客的这项请求符合本店办理条件。', 'en': 'You are working at a convenience-store counter. A customer makes a request. In this exercise, assume this particular request meets the store’s acceptance conditions.'}
check=copy.deepcopy(x);next(q for q in check['questions'] if q['id']=='konbini-cashier-shift.konbini-04')['goal']=oldgoal
if check!=old:raise ValueError('unexpected change')
out=(json.dumps(x,ensure_ascii=False,indent=2)+'\n').encode();(here/'scene-candidate.json').write_bytes(out);print(hashlib.sha256(out).hexdigest())
