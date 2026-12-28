# coding: utf-8
import copy,hashlib,json,shutil,subprocess,tempfile
from pathlib import Path
D=Path(__file__).resolve().parent;P=D.parent;ROOT=D.parents[3]
def sha(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def need(ok,msg):
 if not ok:raise ValueError(msg)
e=json.loads((D/'evidence.json').read_text());before=json.loads((D/'scene-before.json').read_text());after=json.loads((D/'scene-after.json').read_text());side=json.loads((D/'sidecar-before.json').read_text());r=next(x for x in side['questions'] if x['id']==e['question_id']);q=next(x for x in after['questions'] if x['id']==e['question_id']);choices=[x for x in q['choices'] if x['correct']]
for file,key in [('scene-before.json','before_scene_sha256'),('scene-after.json','after_scene_sha256'),('sidecar-before.json','sidecar_sha256'),('validator-e2272e6.mjs','validator_sha256')]:need(sha(D/file)==e[key],file)
need(sha(P/'scene-working.json')==e['after_scene_sha256'],'current scene changed; historic snapshot only, rebind required');need(sha(P/'review-sidecar.json')==e['sidecar_sha256'],'sidecar changed')
receipt=ROOT/e['source_receipt'];need(sha(receipt)==e['receipt_sha256'] and r['receipt']==e['review_receipt'] and r['receipt'] in json.loads(receipt.read_text())['entries'] and r['receipt']['status']=='可採用','receipt')
need(len(choices)==1 and choices[0]['id']==e['correct_choice_id'] and q['response']=={'action':e['action']} and choices[0]['text']==e['action'],'correct choice/action')
for lang in ['en','zh-Hant','zh-Hans']:need([x['text'][lang] for x in q['choices']]==[x['text'] for x in r['context'][lang]['choices']],'three-language choices')
reverse=copy.deepcopy(after);reverse['schemaVersion']=3;next(x for x in reverse['questions'] if x['id']==e['question_id'])['response']={'text':''};need(before==reverse and before['revision']==after['revision']==1,'reverse comparison')
need(len(e['audio_files'])==46,'audio count')
for name,digest in e['audio_files'].items():need(sha(P/'audio'/name)==digest,'audio '+name)
for label in ['before','after']:
 with tempfile.TemporaryDirectory() as td:
  t=Path(td);shutil.copyfile(D/f'scene-{label}.json',t/'ward-office-move-in.json');shutil.copytree(P/'audio',t/'audio');proc=subprocess.run(['node',str(D/'validator-e2272e6.mjs'),'--dir',str(t),'--allow-schema4'],capture_output=True,text=True);output=(f'exit {proc.returncode}\n'+proc.stdout+proc.stderr).encode();need(proc.returncode==e['validator'][label]['exit'] and hashlib.sha256(output).hexdigest()==e['validator'][label]['sha256'] and output==(D/f'validator-{label}.log').read_bytes(),'validator '+label)
print('OK historical receipt, action, 46 audio bytes, reverse; both validators fail; not publishable')
