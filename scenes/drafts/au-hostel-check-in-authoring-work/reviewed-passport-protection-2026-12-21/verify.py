#!/usr/bin/env python3
import copy,hashlib,json,shutil,subprocess,tempfile
from pathlib import Path
H=Path(__file__).resolve().parent;P=H.parent;R=H.parents[3]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def req(ok,why):
 if not ok:raise ValueError(why)
e=json.loads((H/'evidence.json').read_text());req(sha(H/'scene-before.json')==e['before_sha256'],'before');req(sha(P/'scene-working.json')==e['after_sha256'],'after');req(sha(P/'review-sidecar.json')==e['sidecar_sha256'],'sidecar');req(sha(R/e['snapshot'])==e['snapshot_sha256'],'snapshot');req(sha(R/e['receipt'])==e['receipt_sha256'],'receipt');req(sha(H/'validator.mjs')==e['validator_sha256'],'validator')
word=next(x for x in json.loads((R/e['snapshot']).read_text())['words'] if x['id']=='passport');req(word==e['word'],'word');rows=[x for x in json.loads((R/e['receipt']).read_text())['entries'] if x['question_id']==e['question_id']];req(rows==e['receipt_entries'] and {x['locale'] for x in rows}=={'zh-Hant','zh-Hans'} and all(x['status']=='可採用' for x in rows),'receipt entries')
side=json.loads((P/'review-sidecar.json').read_text());record=next(x for x in side['questions'] if x['id']==e['question_id']);req(record['source_question']['before']==e['beforeQuestion'] and record['receipt']==rows,'context')
after=json.loads((P/'scene-working.json').read_text());before=json.loads((H/'scene-before.json').read_text());q=next(x for x in after['questions'] if x['id']==e['question_id']);req(q['choices']==e['choices'] and [x['text'] for x in q['phrasings']]==e['phrasings'] and q['wordIds']==['passport'],'question');reverse=copy.deepcopy(after);reverse['schemaVersion']=3;q=next(x for x in reverse['questions'] if x['id']==e['question_id']);req(q.pop('beforeQuestion')==e['beforeQuestion'] and q.pop('wordReveal')=='afterResolution','protected fields');req(reverse==before,'reverse')
for name,digest in e['audio_sha256'].items():req(sha(P/'audio'/name)==digest,'audio '+name)
for label,scene in [('before',before),('after',after)]:
 with tempfile.TemporaryDirectory() as td:
  t=Path(td);(t/'au-hostel-check-in.json').write_text(json.dumps(scene,ensure_ascii=False,indent=2)+'\n');shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(H/'validator.mjs'),'--dir',td,'--allow-schema4'],capture_output=True,text=True);req(r.returncode==1 and (r.stdout+r.stderr).replace(td,'<isolated>')==(H/f'validator-{label}.log').read_text(),'validator '+label)
print('ok: fixed passport source, protected word, original 48 audio bytes, reverse and validator failures')
