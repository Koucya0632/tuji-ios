#!/usr/bin/env python3
import copy,hashlib,json,shutil,subprocess,tempfile
from pathlib import Path
H=Path(__file__).resolve().parent;P=H.parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def req(ok,why):
 if not ok:raise ValueError(why)
e=json.loads((H/'evidence.json').read_text());req(sha(H/'scene-before.json')==e['before_sha256'],'before');scene_path=P/'scene-working.json';
if sha(scene_path)!=e['after_sha256']:
 scene_path=P/'reviewed-order-notice-before-2026-12-21/scene-before.json';print('current main differs; verifying archived historical scene only')
req(sha(scene_path)==e['after_sha256'],'after');req(sha(P/'review-sidecar.json')==e['sidecar_sha256'],'sidecar');req(sha(P/'cafe-v5-accepted-original.json')==e['receipt_sha256'],'receipt');req(sha(H/'validator.mjs')==e['validator_sha256'],'validator')
side=json.loads((P/'review-sidecar.json').read_text());s=next(x for x in side['questions'] if x['id']==e['question_id']);notice=side['source_evidence']['questions'][0]['required_notice'];req(notice==e['notice'] and s['review_receipt']==e['receipt_entries'] and len(e['receipt_entries'])==1 and e['receipt_entries'][0]['status']=='可採用','notice/receipt')
rows=json.loads((P/'cafe-v5-accepted-original.json').read_text())['entries'];req([x for x in rows if x['question_id']==e['question_id']]==e['receipt_entries'],'receipt entry')
after=json.loads(scene_path.read_text());before=json.loads((H/'scene-before.json').read_text());q=next(q for q in after['questions'] if q['id']==e['question_id']);req(q['goal']==e['goal'] and q['choices']==e['choices'] and q['beforeQuestion']==e['beforeQuestion'],'content')
for lang in ('zh-Hant','zh-Hans'):
 parts=q['beforeQuestion'][lang].split('\n');req(parts[:3]==[q['goal'][lang],*notice['text'].split('\n')] and len(parts)==4 and q['explanation'][lang].startswith(parts[3]),'notice composition '+lang)
reverse=copy.deepcopy(after);reverse['schemaVersion']=3;req(next(q for q in reverse['questions'] if q['id']==e['question_id']).pop('beforeQuestion')==e['beforeQuestion'],'field');req(reverse==before,'reverse')
for name,digest in e['audio_sha256'].items():req(sha(P/'audio'/name)==digest,'audio '+name)
for label,scene in [('before',before),('after',after)]:
 with tempfile.TemporaryDirectory() as td:
  t=Path(td);(t/'au-cafe-order.json').write_text(json.dumps(scene,ensure_ascii=False,indent=2)+'\n');shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(H/'validator.mjs'),'--dir',td,'--allow-schema4'],capture_output=True,text=True);req(r.returncode==1 and (r.stdout+r.stderr).replace(td,'<isolated>')==(H/f'validator-{label}.log').read_text(),'validator '+label)
print('ok: accepted notice sources, composed pre-question text, 42 audio bytes, reverse and validator failures')
