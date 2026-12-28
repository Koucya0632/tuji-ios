import copy, hashlib, json, shutil, subprocess, tempfile
from pathlib import Path
D=Path(__file__).resolve().parent; P=D.parent
sha=lambda p: hashlib.sha256(p.read_bytes()).hexdigest()
def req(v,m):
 if not v: raise ValueError(m)
e=json.loads((D/'evidence.json').read_text())
for p,k in [(D/'scene-before.json','scene_before_sha256'),(P/'scene-working.json','scene_after_sha256'),(D/'sidecar-before.json','sidecar_before_sha256'),(P/'review-sidecar.json','sidecar_after_sha256'),(D/'readme-before.md','readme_before_sha256'),(D/'validator.mjs','validator_sha256'),(P/'accepted-question-review-original.json','receipt_sha256')]: req(sha(p)==e[k],str(p))
old=json.loads((D/'scene-before.json').read_text()); new=json.loads((P/'scene-working.json').read_text()); q=next(x for x in new['questions'] if x['id']==e['question_id']); req(q['beforeQuestion']==q['goal']==e['context'],'context'); req(q['choices']==e['choices'] and [x['text'] for x in q['phrasings']]==e['phrasings'],'choices and phrases'); rev=copy.deepcopy(new);next(x for x in rev['questions'] if x['id']==e['question_id']).pop('beforeQuestion');req(rev==old,'scene reverse')
side=json.loads((P/'review-sidecar.json').read_text());side.pop('reviewed_numbered_ticket_before_question_2026_12_22');oldside=json.loads((D/'sidecar-before.json').read_text());req(side==oldside,'sidecar reverse');sq=next(x for x in oldside['questions'] if x['id']==e['question_id']);req(sq['receipt']==e['receipt'] and e['receipt'] in json.loads((P/'accepted-question-review-original.json').read_text())['entries'] and e['receipt']['status']=='可採用','receipt');req(sq['context']==sq['candidate_reviewed_context']['before']==e['context'],'source context');req(sq['review_text']['三種問法']==e['phrasings'],'source phrases')
for lang,text in e['context'].items():req(sq['review_text']['答後個案與回應'][lang]['before']==text and not any(w in text.lower() for w in ['整理券','route map','timetable','numbered ticket','路線圖','路线图','時刻表','时刻表']),'source or answer leak')
req(set(e['audio_sha256'])=={p.name for p in (P/'audio').iterdir() if p.is_file()},'audio inventory')
for n,h in e['audio_sha256'].items():req(sha(P/'audio'/n)==h,'audio '+n)
for label in ('before','after'):
 with tempfile.TemporaryDirectory() as tmp:
  t=Path(tmp);shutil.copyfile(D/'scene-before.json' if label=='before' else P/'scene-working.json',t/'city-bus.json');shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(D/'validator.mjs'),'--dir',tmp,'--allow-schema4'],capture_output=True,text=True);req(r.returncode==e['validator_'+label+'_exit'] and (f'exit {r.returncode}\n'+r.stdout+r.stderr).encode()==(D/('validator-'+label+'.log')).read_bytes(),'validator '+label)
print('PASS: receipt, premise, phrases, reverse diff, audio bytes and fixed validator; device UI untested')
