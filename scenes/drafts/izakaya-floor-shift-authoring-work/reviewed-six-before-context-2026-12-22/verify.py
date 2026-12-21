# coding:utf-8
import copy,hashlib,json,shutil,subprocess,tempfile
from pathlib import Path
D=Path(__file__).resolve().parent;P=D.parent;ROOT=D.parents[3]
def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def need(ok,msg):
 if not ok:raise ValueError(msg)
e=json.loads((D/'evidence.json').read_text());before=json.loads((D/'scene-before.json').read_text());after=json.loads((D/'scene-after.json').read_text());side=json.loads((D/'sidecar-before.json').read_text())
for f,k in [('scene-before.json','before_scene_sha256'),('scene-after.json','after_scene_sha256'),('sidecar-before.json','sidecar_sha256'),('validator.mjs','validator_sha256')]:need(sha(D/f)==e[k],f)
need(sha(P/'scene-working.json')==e['after_scene_sha256'],'current scene changed; rebind required');need(sha(P/'review-sidecar.json')==e['sidecar_sha256'],'sidecar changed');receipt=ROOT/e['source_receipt'];need(sha(receipt)==e['receipt_sha256'],'receipt source');entries=json.loads(receipt.read_text())['entries'];reverse=copy.deepcopy(after);need(len(e['rows'])==6,'count')
for row in e['rows']:
 q=next(x for x in reverse['questions'] if x['id']==row['question_id']);r=next(x for x in side['questions'] if x['id']==q['id']);v={l:(r['context'][l]['before'] if isinstance(r['context'][l],dict) else r['context'][l]) for l in ['en','zh-Hans','zh-Hant']};need(row['receipt']==r['receipt'] and r['receipt'] in entries and r['receipt']['status']=='可採用','receipt row');need(q.pop('beforeQuestion')==row['beforeQuestion']==v==q['goal'],'context')
need(reverse==before and after['schemaVersion']==before['schemaVersion']==4 and after['revision']==before['revision'],'reversal');need(len(e['audio_files'])==55,'audio count')
for name,digest in e['audio_files'].items():need(sha(P/'audio'/name)==digest,'audio '+name)
for label in ['before','after']:
 with tempfile.TemporaryDirectory() as td:
  t=Path(td);shutil.copyfile(D/f'scene-{label}.json',t/'izakaya-floor-shift.json');shutil.copytree(P/'audio',t/'audio');proc=subprocess.run(['node',str(D/'validator.mjs'),'--dir',str(t),'--allow-schema4'],capture_output=True,text=True);output=(f'exit {proc.returncode}\n'+proc.stdout+proc.stderr).encode();need(proc.returncode==e['validator'][label]['exit'] and hashlib.sha256(output).hexdigest()==e['validator'][label]['sha256'] and output==(D/f'validator-{label}.log').read_bytes(),'validator '+label)
print('OK six fixed contexts, receipts, reverse, 55 audio bytes; validators fail; not publishable')
