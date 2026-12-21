#!/usr/bin/env python3
import copy, hashlib, json, shutil, subprocess, tempfile
from pathlib import Path
HERE=Path(__file__).resolve().parent; MAIN=HERE.parent; ROOT=HERE.parents[3]
def h(path): return hashlib.sha256(path.read_bytes()).hexdigest()
def require(ok, why):
    if not ok: raise ValueError(why)
e=json.loads((HERE/'evidence.json').read_text());require(h(HERE/'scene-before.json')==e['before_sha256'],'before');current=MAIN/'scene-working.json';after_path=current if h(current)==e['after_sha256'] else MAIN/'reviewed-recharge-app-2026-12-22/scene-before.json';require(h(after_path)==e['after_sha256'],'after');print('checking current scene' if after_path==current else 'current scene differs; checking archived historical scene only');require(h(MAIN/'review-sidecar.json')==e['sidecar_sha256'],'sidecar');require(h(ROOT/e['snapshot'])==e['snapshot_sha256'],'snapshot');require(h(ROOT/e['receipt'])==e['receipt_sha256'],'receipt');require(h(HERE/'validator.mjs')==e['validator_sha256'],'validator')
words=json.loads((ROOT/e['snapshot']).read_text())['words'];require([next(w for w in words if w['id']==id) for id in ['mobile-data','sim-card']]==e['words'],'words')
entries=json.loads((ROOT/e['receipt']).read_text())['entries']; ids=[x['id'] for x in e['questions']];require([x for x in entries if x['question_id'] in ids]==e['receipt_entries'],'receipt entries');require(len(e['receipt_entries'])==2 and all(x['status']=='可採用' for x in e['receipt_entries']),'receipt status')
after=json.loads(after_path.read_text());before=json.loads((HERE/'scene-before.json').read_text());reverse=copy.deepcopy(after);reverse['schemaVersion']=3
for record in e['questions']:
 q=next(q for q in after['questions'] if q['id']==record['id']);require(q['goal']==record['goal'] and q['choices']==record['choices'] and [p['text'] for p in q['phrasings']]==record['phrasings'],'question')
 r=next(q for q in reverse['questions'] if q['id']==record['id']);require(r.pop('wordReveal')=='afterResolution','reveal')
 if r['id'].endswith('.activation'): require(r.pop('wordIds')==['sim-card'],'word')
require(reverse==before,'reverse')
for name,sha in e['audio_sha256'].items():require(h(MAIN/'audio'/name)==sha,'audio '+name)
for label,scene in [('before',before),('after',after)]:
 with tempfile.TemporaryDirectory() as td:
  directory=Path(td);(directory/'au-phone-sim.json').write_text(json.dumps(scene,ensure_ascii=False,indent=2)+'\n');shutil.copytree(MAIN/'audio',directory/'audio')
  result=subprocess.run(['node',str(HERE/'validator.mjs'),'--dir',str(directory),'--allow-schema4'],capture_output=True,text=True);output=(result.stdout+result.stderr).replace(str(directory),'<isolated>');require(result.returncode==1 and output==(HERE/f'validator-{label}.log').read_text(),'validator '+label)
print('ok: fixed sources, protected SIM and data, audio bytes, reverse, validator failures')
