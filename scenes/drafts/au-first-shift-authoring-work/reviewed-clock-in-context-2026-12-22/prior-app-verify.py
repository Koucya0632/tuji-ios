#!/usr/bin/env python3
import copy,hashlib,json,shutil,subprocess,tempfile
from pathlib import Path
H=Path(__file__).resolve().parent;P=H.parent;R=H.parents[3]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def req(ok,why):
 if not ok:raise ValueError(why)
e=json.loads((H/'evidence.json').read_text());req(sha(H/'scene-before.json')==e['before_sha256'],'before');req(sha(H/'scene-candidate.json')==e['after_sha256'],'candidate');req(sha(P/'review-sidecar.json')==e['sidecar_sha256'],'sidecar');req(sha(R/e['snapshot'])==e['snapshot_sha256'],'snapshot');req(sha(R/e['receipt'])==e['receipt_sha256'],'receipt');req(sha(H/'validator.mjs')==e['validator_sha256'],'validator')
word=next(x for x in json.loads((R/e['snapshot']).read_text())['words'] if x['id']=='app');req(word==e['word'],'word');rows=[x for x in json.loads((R/e['receipt']).read_text())['entries'] if x['question_id']==e['question_id']];req(rows==e['receipt_entries'] and len(rows)==1 and rows[0]['status']=='可採用','receipt entry')
side=json.loads((P/'review-sidecar.json').read_text());record=next(x for x in side['questions'] if x['id']==e['question_id']);ctx={k:v for k,v in record['candidate_question']['reviewedContext']['before'].items() if k in ('zh-Hant','zh-Hans')};req(ctx==e['accepted_goal'] and record['receipt']==rows[0],'context')
after=json.loads((H/'scene-candidate.json').read_text());before=json.loads((H/'scene-before.json').read_text());q=next(x for x in after['questions'] if x['id']==e['question_id']);req(q['choices']==e['choices'] and [x['text'] for x in q['phrasings']]==e['phrasings'] and all('app' in x['text'].lower() for x in q['phrasings']),'question');reverse=copy.deepcopy(after);q=next(x for x in reverse['questions'] if x['id']==e['question_id']);req(q.pop('wordIds')==['app'] and q['goal']==e['accepted_goal'] and 'beforeQuestion' not in q and q.pop('wordReveal')=='afterResolution','fields');req(reverse==before,'reverse')
for name,digest in e['audio_sha256'].items():req(sha(P/'audio'/name)==digest,'audio '+name)
for label,scene in [('before',before),('after',after)]:
 with tempfile.TemporaryDirectory() as td:
  t=Path(td);(t/'au-first-shift.json').write_text(json.dumps(scene,ensure_ascii=False,indent=2)+'\n');shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(H/'validator.mjs'),'--dir',td,'--allow-schema4'],capture_output=True,text=True);req(r.returncode==1 and (r.stdout+r.stderr).replace(td,'<isolated>')==(H/f'validator-{label}.log').read_text(),'validator '+label)
print('ok: isolated historical candidate only; current working scene not checked; original screen blocker remains')
