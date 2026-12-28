import copy,hashlib,json,shutil,subprocess,tempfile
from pathlib import Path
D=Path(__file__).resolve().parent;P=D.parent;ROOT=P.parents[2]
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def req(v,m):
 if not v:raise ValueError(m)
def read(p):return json.loads(p.read_text())
e=read(D/'evidence.json');receipt=ROOT/'scenes/drafts/portable-review-receipts-2026-12-17/40e57e89305d204bedc8c8fb1f86f730e2fc67fb3697f3b945dd2e9cba7a9f21.json'
for p,k in [(D/'scene-before.json','before_sha256'),(P/'scene-working.json','after_sha256'),(D/'sidecar-before.json','sidecar_before_sha256'),(P/'review-sidecar.json','sidecar_after_sha256'),(D/'readme-before.md','readme_before_sha256'),(D/'validator.mjs','validator_sha256'),(receipt,'receipt_sha256')]:req(sha(p)==e[k],str(p))
a=read(P/'scene-working.json');b=read(D/'scene-before.json');q=next(x for x in a['questions'] if x['id']==e['question_id']);req(q['goal']==q['beforeQuestion']==e['context'],'context');req(q['choices']==e['choices'] and [x['text'] for x in q['phrasings']]==e['phrasings'],'choices and phrases');rev=copy.deepcopy(a);next(x for x in rev['questions'] if x['id']==e['question_id']).pop('beforeQuestion');req(rev==b,'scene reverse')
oldside=read(D/'sidecar-before.json');side=read(P/'review-sidecar.json');side.pop('roll_call_before_question_2026_12_22');req(side==oldside,'sidecar reverse');sq=next(x for x in oldside['questions'] if x['id']==e['question_id']);req(sq['receipt']==e['receipt_entry'] and e['receipt_entry'] in read(receipt)['entries'] and e['receipt_entry']['status']=='可採用','receipt')
for lang,text in e['context'].items():req(sq['original_review_question']['languages'][lang]['before']==text==sq['accepted_integrated_question']['learner_facing'][lang]['before'] and not any(w in text.lower() for w in ['here','absent','later','到場','到场']),'premise')
req(len(e['audio_sha256'])==38 and set(e['audio_sha256'])=={x.name for x in (P/'audio').iterdir() if x.is_file()},'audio inventory')
for n,h in e['audio_sha256'].items():req(sha(P/'audio'/n)==h,'audio '+n)
for label in ('before','after'):
 with tempfile.TemporaryDirectory() as tmp:
  t=Path(tmp);shutil.copyfile(D/'scene-before.json' if label=='before' else P/'scene-working.json',t/'au-tutorial.json');shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(D/'validator.mjs'),'--dir',tmp,'--allow-schema4'],capture_output=True,text=True);req(r.returncode==e['validator_'+label+'_exit'] and (f'exit {r.returncode}\n'+r.stdout+r.stderr).encode()==(D/('validator-'+label+'.log')).read_bytes(),'validator '+label)
print('PASS: exact receipt and premise, 3 phrasings, reversible changes and 38 audio bytes; real UI untested')
