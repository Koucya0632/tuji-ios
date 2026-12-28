# coding:utf-8
import copy,hashlib,json,shutil,subprocess,tempfile
from pathlib import Path
D=Path(__file__).resolve().parent;P=D.parent;ROOT=D.parents[3]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def need(v,m):
 if not v:raise ValueError(m)
e=json.loads((D/'evidence.json').read_text());before=json.loads((D/'scene-before.json').read_text());after=json.loads((D/'scene-after.json').read_text());side=json.loads((D/'sidecar-before.json').read_text())
for f,k in [('scene-before.json','before_scene_sha256'),('scene-after.json','after_scene_sha256'),('sidecar-before.json','sidecar_sha256'),('validator.mjs','validator_sha256')]:need(sha(D/f)==e[k],f)
need(sha(P/'scene-working.json')==e['after_scene_sha256'],'current scene changed; rebind required');need(sha(P/'review-sidecar.json')==e['sidecar_sha256'],'sidecar');receipt=ROOT/e['source_receipt'];need(sha(receipt)==e['receipt_sha256'],'receipt');r=next(x for x in side['questions'] if x['id']==e['question_id']);need(r['receipt']==e['receipt'] and r['receipt'] in json.loads(receipt.read_text())['entries'] and r['receipt']['status']=='可採用','receipt item');snap=ROOT/e['snapshot'];need(sha(snap)==e['snapshot_sha256'],'snapshot');w=json.loads(snap.read_text());need(len(w['words'])==w['total']==1469 and [x for x in w['words'] if x['id']=='app']==[e['word']],'word');need(sha(D/e['prior_visual_review'])==e['prior_visual_review_sha256'],'prior image note')
q=next(x for x in after['questions'] if x['id']==e['question_id']);need(all('app' in x['text'].lower() for x in q['phrasings']) and q['wordIds']==['app'] and q['wordReveal']=='afterResolution','question');ref=r['source_question']['review_text'];need(ref['choices']==[{'id':x['id'],'zh-Hant':x['text']['zh-Hant'],'zh-Hans':x['text']['zh-Hans']} for x in q['choices']] and ref['correct_choice_id_internal']==next(x['id'] for x in q['choices'] if x['correct']),'choices');reverse=copy.deepcopy(after);x=next(x for x in reverse['questions'] if x['id']==e['question_id']);x.pop('wordIds');x.pop('wordReveal');need(reverse==before and before['revision']==after['revision'] and before['schemaVersion']==after['schemaVersion']==4,'reverse');need(len(e['audio_files'])==48,'audio count')
for name,digest in e['audio_files'].items():need(sha(P/'audio'/name)==digest,'audio '+name)
for label in ['before','after']:
 with tempfile.TemporaryDirectory() as td:
  t=Path(td);shutil.copyfile(D/f'scene-{label}.json',t/'au-phone-sim.json');shutil.copytree(P/'audio',t/'audio');proc=subprocess.run(['node',str(D/'validator.mjs'),'--dir',str(t),'--allow-schema4'],capture_output=True,text=True);output=(f'exit {proc.returncode}\n'+proc.stdout+proc.stderr).encode();need(proc.returncode==e['validator'][label]['exit'] and hashlib.sha256(output).hexdigest()==e['validator'][label]['sha256'] and output==(D/f'validator-{label}.log').read_bytes(),'validator '+label)
print('OK app source, fixed receipt, three questions, 48 audio bytes, reverse; validator fails')
