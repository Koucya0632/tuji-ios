import copy,hashlib,json,pathlib
h=pathlib.Path(__file__).resolve().parent; b=(h.parent/'topup-06-role-candidate-2026-12-21/scene-candidate.json').read_bytes()
if hashlib.sha256(b).hexdigest()!='746bb0ed67fda861dbd427b129411bacacb37d4bd38c0aefed59d48bfcb13ff3':raise ValueError('source changed')
x=json.loads(b);orig=copy.deepcopy(x);q=next(q for q in x['questions'] if q['id']=='ic-card-top-up.topup-06')
oldgoal=copy.deepcopy(q['goal']);a=next(c for c in q['choices'] if c['id']=='a')
if a['text']['en']!='Use the machine next to you' or not a['correct']:raise ValueError('unexpected answer')
q['goal']={'zh-Hant':'你在車站想為交通卡加值，站務員準備說明下一步。','zh-Hans':'你在车站想为交通卡充值，站务员准备说明下一步。','en':'At the station, you want to top up your travel card. A station staff member is about to explain what to do.'};a['text']['en']='Use the machine next to you to top up'
check=copy.deepcopy(x);cq=next(q for q in check['questions'] if q['id']=='ic-card-top-up.topup-06');cq['goal']=oldgoal;next(c for c in cq['choices'] if c['id']=='a')['text']['en']='Use the machine next to you'
if check!=orig:raise ValueError('unexpected change')
out=(json.dumps(x,ensure_ascii=False,indent=2)+'\n').encode();(h/'scene-candidate.json').write_bytes(out);print(hashlib.sha256(out).hexdigest())
