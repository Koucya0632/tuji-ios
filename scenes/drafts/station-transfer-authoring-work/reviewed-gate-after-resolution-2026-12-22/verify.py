import copy, hashlib, json, shutil, subprocess, tempfile
from pathlib import Path
D=Path(__file__).resolve().parent;P=D.parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def need(v,m):
 if not v:raise ValueError(m)
e=json.loads((D/'evidence.json').read_text())
for f,k in [('scene-before.json','before_sha256'),('scene-after.json','after_sha256'),('sidecar-before.json','sidecar_before_sha256'),('public-zh-ja.json','snapshot_sha256'),('validator.mjs','validator_sha256')]:need(sha(D/f)==e[k],f)
need(sha(P/'scene-working.json')==e['after_sha256'],'current scene');need(sha(P/'review-sidecar.json')==sha(D/'sidecar-after.json'),'current sidecar')
b=json.loads((D/'scene-before.json').read_text());a=json.loads((D/'scene-after.json').read_text());oldside=json.loads((D/'sidecar-before.json').read_text());side=json.loads((D/'sidecar-after.json').read_text());bind=side.pop('reviewed_gate_after_resolution_2026_12_22');need(side==oldside and bind['current_scene_sha256']==e['after_sha256'] and bind['historical_scene_sha256']==e['before_sha256'] and bind['evidence_sha256']==sha(D/'evidence.json'),'sidecar reverse')
q=next(x for x in a['questions'] if x['id']=='station-transfer.gate');s=next(x for x in oldside['questions'] if x['id']==q['id']);ref=s['review_text'];need([x['text'] for x in ref['phrasings']]==[x['text'] for x in q['phrasings']] and ref['choices']==[{'id':x['id'],'text':x['text']} for x in q['choices']] and ref['correct_choice_id_internal']==next(x['id'] for x in q['choices'] if x['correct']),'source')
receipt=P/'accepted-question-review-original.json';need(sha(receipt)==e['receipt_sha256'] and e['receipt']==s['receipt'] and e['receipt'] in json.loads(receipt.read_text())['entries'] and e['receipt']['status']=='可採用','receipt')
snap=json.loads((D/'public-zh-ja.json').read_text());need(snap['total']==len(snap['words'])==1469 and [x for x in snap['words'] if x['id']=='ticket-gate']==[e['word']],'snapshot');need(all('改札' in x['text'] for x in q['phrasings']),'phrasings')
r=copy.deepcopy(a);z=next(x for x in r['questions'] if x['id']==q['id']);need(z.pop('wordIds')==['ticket-gate'] and z.pop('wordReveal')=='afterResolution' and r==b and a['revision']==b['revision'],'reverse')
need({x.name for x in (P/'audio').iterdir() if x.is_file()}==set(e['audio_files']),'audio set')
for n,h in e['audio_files'].items():need(sha(P/'audio'/n)==h,'audio '+n)
for phase in ['before','after']:
 with tempfile.TemporaryDirectory() as td:
  t=Path(td);shutil.copyfile(D/f'scene-{phase}.json',t/'station-transfer.json');shutil.copytree(P/'audio',t/'audio');proc=subprocess.run(['node',str(D/'validator.mjs'),'--dir',td,'--allow-schema4'],capture_output=True,text=True);out=(f'exit {proc.returncode}\n'+proc.stdout+proc.stderr).encode();need(proc.returncode==e['validator'][phase]['exit'] and hashlib.sha256(out).hexdigest()==e['validator'][phase]['sha256'] and out==(D/f'validator-{phase}.log').read_bytes(),'validator '+phase)
print('OK fixed source, related object, reversible scene/sidecar and audio; validator remains failing')
