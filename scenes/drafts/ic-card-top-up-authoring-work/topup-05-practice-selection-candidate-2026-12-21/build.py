import copy,hashlib,json,pathlib
here=pathlib.Path(__file__).resolve().parent
p=here.parent/'topup-05-balance-action-candidate-2026-12-21/scene-candidate.json'; b=p.read_bytes()
if hashlib.sha256(b).hexdigest()!='0ea96023f1817dabbada762bad13ff5f271455ff54059aa1be3687828365eeb7':raise ValueError('source changed')
x=json.loads(b);old=copy.deepcopy(x);q=next(q for q in x['questions'] if q['id']=='ic-card-top-up.topup-05')
prior={'zh-Hant':'選擇 1,500 円','zh-Hans':'选择 1,500 日元','en':'Select ¥1,500'}
if q['response']!={'action':prior}:raise ValueError('response changed')
q['response']={'action':{'zh-Hant':'本題選擇：1,500 円','zh-Hans':'本题选择：1,500 日元','en':'Practice selection: ¥1,500'}}
check=copy.deepcopy(x);next(q for q in check['questions'] if q['id']=='ic-card-top-up.topup-05')['response']={'action':prior}
if check!=old:raise ValueError('unexpected change')
out=(json.dumps(x,ensure_ascii=False,indent=2)+'\n').encode();(here/'scene-candidate.json').write_bytes(out);print(hashlib.sha256(out).hexdigest())
