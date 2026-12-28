#!/usr/bin/env python3
import copy,hashlib,json,shutil,subprocess,tempfile
from pathlib import Path
H=Path(__file__).resolve().parent;P=H.parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def req(ok,why):
 if not ok:raise ValueError(why)
e=json.loads((H/'evidence.json').read_text());req(sha(H/'scene-before.json')==e['before_sha256'],'before');req(sha(P/'scene-working.json')==e['after_sha256'],'after');req(sha(P/'review-sidecar.json')==e['sidecar_sha256'],'sidecar');req(sha(P/'cafe-v5-accepted-original.json')==e['receipt_sha256'],'receipt');req(sha(H/'validator.mjs')==e['validator_sha256'],'validator')
side=json.loads((P/'review-sidecar.json').read_text());qside=next(x for x in side['questions'] if x['id']==e['question_id']);src=next(x for x in side['source_evidence']['questions'] if x['question_id']==e['question_id']);req(qside['review_receipt']==e['receipt_entries'] and len(e['receipt_entries'])==1 and e['receipt_entries'][0]['status']=='可採用','receipt');req(src['source_version']==e['source_version']==e['receipt_entries'][0]['source_version'],'version');req(qside['cafe_manifest_binding']['version_sha256']==e['audio_source_version']!=e['source_version'],'audio version not conflated');req(side['source_evidence']['questions'][0]['required_notice']==e['notice'],'notice');rows=json.loads((P/'cafe-v5-accepted-original.json').read_text())['entries'];req([x for x in rows if x['question_id']==e['question_id']]==e['receipt_entries'],'receipt source')
after=json.loads((P/'scene-working.json').read_text());before=json.loads((H/'scene-before.json').read_text());q=next(q for q in after['questions'] if q['id']==e['question_id']);fee=next(q for q in after['questions'] if q['id']=='au-cafe-order.surcharge-pending');req(q['goal']==e['goal'] and q['choices']==e['choices'] and q['beforeQuestion']==e['beforeQuestion'],'question')
for lang in ('zh-Hant','zh-Hans'):
 original=fee['beforeQuestion'][lang].split('\n');parts=q['beforeQuestion'][lang].split('\n');req(parts[0]==q['goal'][lang] and parts[1:]==original[1:] and parts[1:3]==e['notice']['text'].split('\n'),'notice composition '+lang)
reverse=copy.deepcopy(after);req(next(q for q in reverse['questions'] if q['id']==e['question_id']).pop('beforeQuestion')==e['beforeQuestion'],'field');req(reverse==before,'reverse')
for name,digest in e['audio_sha256'].items():req(sha(P/'audio'/name)==digest,'audio '+name)
for label,scene in [('before',before),('after',after)]:
 with tempfile.TemporaryDirectory() as td:
  t=Path(td);(t/'au-cafe-order.json').write_text(json.dumps(scene,ensure_ascii=False,indent=2)+'\n');shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(H/'validator.mjs'),'--dir',td,'--allow-schema4'],capture_output=True,text=True);req(r.returncode==1 and (r.stdout+r.stderr).replace(td,'<isolated>')==(H/f'validator-{label}.log').read_text(),'validator '+label)
print('ok: prior notice, order context and separate audio source, 42 audio bytes, reverse and validator failures')
