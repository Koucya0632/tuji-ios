import copy,hashlib,json,pathlib
here=pathlib.Path(__file__).resolve().parent;p=here.parent/'topup-05-readonly-candidate-2026-12-21/scene-candidate.json';b=p.read_bytes()
if hashlib.sha256(b).hexdigest()!='5285bd722a24e69fbe67b5d11f100b59b43c1c4123b829c1aa26e91a6cb0e4c8':raise ValueError('source changed')
x=json.loads(b);old=copy.deepcopy(x);q=next(q for q in x['questions'] if q['id']=='ic-card-top-up.topup-05')
if q['response']!={'text':''} or '残額 1,500円' not in q['phrasings'][0]['screen']['detail']:raise ValueError('unexpected source')
correct=[c for c in q['choices'] if c['correct']]
if len(correct)!=1 or correct[0]['text']['zh-Hant']!='1,500 円' or correct[0]['text']['en']!='¥1,500':raise ValueError('unexpected answer')
q['response']={'text':'1,500円'}
check=copy.deepcopy(x);next(q for q in check['questions'] if q['id']=='ic-card-top-up.topup-05')['response']={'text':''}
if check!=old:raise ValueError('unexpected change')
out=(json.dumps(x,ensure_ascii=False,indent=2)+'\n').encode();(here/'scene-candidate.json').write_bytes(out);print(hashlib.sha256(out).hexdigest())
