import copy,hashlib,json,shutil,subprocess,tempfile
from pathlib import Path
D=Path(__file__).resolve().parent;P=D.parent;ROOT=D.parents[3]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def need(v,m):
 if not v:raise ValueError(m)
e=json.loads((D/'evidence.json').read_text())
for f,k in [('scene-before.json','before_sha256'),('scene-after.json','after_sha256'),('sidecar-before.json','sidecar_before_sha256'),('validator.mjs','validator_sha256')]:need(sha(D/f)==e[k],f)
need(sha(P/'scene-working.json')==e['after_sha256'],'scene changed');need(sha(P/'review-sidecar.json')==sha(D/'sidecar-after.json'),'sidecar changed')
b=json.loads((D/'scene-before.json').read_text());a=json.loads((D/'scene-after.json').read_text());old=json.loads((D/'sidecar-before.json').read_text());new=json.loads((D/'sidecar-after.json').read_text());binding=new.pop('reviewed_action_answers_2026_12_22');need(new==old and binding['historical_scene_sha256']==e['before_sha256'] and binding['current_scene_sha256']==e['after_sha256'] and binding['evidence_sha256']==sha(D/'evidence.json'),'sidecar reverse')
receipt=ROOT/e['receipt_path'];need(sha(receipt)==e['receipt_sha256'],'receipt SHA');entries=json.loads(receipt.read_text())['entries'];reverse=copy.deepcopy(a);reverse['schemaVersion']=3
need(len(e['bindings'])==4 and a['schemaVersion']==4 and b['schemaVersion']==3 and a['revision']==b['revision'],'schema')
for row in e['bindings']:
 q=next(x for x in a['questions'] if x['id']==row['id']);sq=next(x for x in old['questions'] if x['id']==row['id']);correct=next(x for x in q['choices'] if x['correct']);need(q['kind']=='screen' and q['response']=={'action':row['action']} and correct['id']==row['choice_id'] and correct['text']==row['action'],'action')
 need(row['receipt']==sq['receipt'] and row['receipt'] in entries and row['receipt']['status']=='可採用','receipt entry');need(row['source_screens']==sq['source_complete_question']['screens'] and len(row['source_screens'])==3,'three screen versions')
 for lang in ['en','zh-Hant','zh-Hans']:
  choices=sq['source_complete_question']['languages'][lang]['choices'];need(next(x['text'] for x in choices if x['id']==row['choice_id'])==row['action'][lang],'source '+lang)
 target=next(x for x in reverse['questions'] if x['id']==row['id']);target['response']={'text':''}
need(reverse==b,'reverse scene');need({x.name for x in (P/'audio').iterdir() if x.is_file()}==set(e['audio_sha256']),'audio set')
for n,h in e['audio_sha256'].items():need(sha(P/'audio'/n)==h,'audio '+n)
for phase in ['before','after']:
 with tempfile.TemporaryDirectory() as tmp:
  t=Path(tmp);shutil.copyfile(D/f'scene-{phase}.json',t/'ic-card-top-up.json');shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(D/'validator.mjs'),'--dir',tmp,'--allow-schema4'],capture_output=True,text=True);out=(f'exit {r.returncode}\n'+r.stdout+r.stderr).encode();need(r.returncode==e['validator'][phase]['exit'] and hashlib.sha256(out).hexdigest()==e['validator'][phase]['sha256'] and out==(D/f'validator-{phase}.log').read_bytes(),'validator '+phase)
print('OK: four sourced action labels, historical receipts, reverse and audio; screens missing and validator fails')
