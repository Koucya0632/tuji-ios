import copy,hashlib,json,pathlib
here=pathlib.Path(__file__).resolve().parent;src=here.parent/'topup-05-readonly-candidate-2026-12-21/scene-candidate.json';b=src.read_bytes()
if hashlib.sha256(b).hexdigest()!='5285bd722a24e69fbe67b5d11f100b59b43c1c4123b829c1aa26e91a6cb0e4c8':raise ValueError('source changed')
x=json.loads(b);old=copy.deepcopy(x);q=next(q for q in x['questions'] if q['id']=='ic-card-top-up.topup-05')
answers=[c for c in q['choices'] if c.get('correct')]
if q['response']!={'text':''} or len(answers)!=1 or answers[0]['id']!='a' or answers[0]['text']!={'en':'¥1,500','zh-Hans':'1,500 日元','zh-Hant':'1,500 円'} or 'beforeQuestion' not in q or 'wordReveal' in q:raise ValueError('unexpected source')
q['response']={'answer':copy.deepcopy(answers[0]['text'])};q['wordReveal']='afterResolution'
check=copy.deepcopy(x);cq=next(q for q in check['questions'] if q['id']=='ic-card-top-up.topup-05');cq['response']={'text':''};del cq['wordReveal']
if check!=old:raise ValueError('unexpected fields changed')
out=(json.dumps(x,ensure_ascii=False,indent=2)+'\n').encode();(here/'scene-proposal.json').write_bytes(out);print(hashlib.sha256(out).hexdigest())
