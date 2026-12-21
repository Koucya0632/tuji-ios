import copy,hashlib,json,pathlib
here=pathlib.Path(__file__).resolve().parent; base=here.parent
src=base/'topup-05-readonly-candidate-2026-12-21/scene-candidate.json'; side=base/'review-sidecar.json'
def read(p,expected):
 b=p.read_bytes()
 if hashlib.sha256(b).hexdigest()!=expected:raise ValueError('source changed '+str(p))
 return json.loads(b)
x=read(src,'5285bd722a24e69fbe67b5d11f100b59b43c1c4123b829c1aa26e91a6cb0e4c8');old=copy.deepcopy(x)
y=read(side,'d1f983e8f3ff5818c8dc8b8f9d6be6ca997cf7be5ee54636e06e8b9720d9a511')
q=next(q for q in x['questions'] if q['id']=='ic-card-top-up.topup-05');sq=next(q for q in y['questions'] if q['id']==q['id'] and q['id']=='ic-card-top-up.topup-05')
if sq['receipt']['status']!='可採用' or q['response']!={'text':''}:raise ValueError('source status mismatch')
choice=next(c for c in q['choices'] if c['correct'])
if choice['id']!='a' or any(choice['text'][lang]!=next(c['text'] for c in sq['context'][lang]['choices'] if c['id']=='a') for lang in ['zh-Hant','zh-Hans','en']):raise ValueError('choice mismatch')
q['response']={'action':{'zh-Hant':'選擇 '+choice['text']['zh-Hant'],'zh-Hans':'选择 '+choice['text']['zh-Hans'],'en':'Select '+choice['text']['en']}}
check=copy.deepcopy(x);next(q for q in check['questions'] if q['id']=='ic-card-top-up.topup-05')['response']={'text':''}
if check!=old:raise ValueError('unexpected change')
b=(json.dumps(x,ensure_ascii=False,indent=2)+'\n').encode();(here/'scene-candidate.json').write_bytes(b);print(hashlib.sha256(b).hexdigest())
