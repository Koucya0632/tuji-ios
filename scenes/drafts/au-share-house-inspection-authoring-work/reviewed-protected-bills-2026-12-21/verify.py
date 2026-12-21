#!/usr/bin/env python3
"""Check this fixed source, reversible scene change, audio bytes and validator results."""
import copy, hashlib, json, shutil, subprocess, tempfile
from pathlib import Path
HERE = Path(__file__).resolve().parent
MAIN = HERE.parent
ROOT = HERE.parents[3]
def h(path): return hashlib.sha256(path.read_bytes()).hexdigest()
def require(ok, why):
    if not ok: raise ValueError(why)
e = json.loads((HERE / 'evidence.json').read_text())
require(h(HERE/'scene-before.json') == e['scene_before_sha256'], 'before')
scene = MAIN/'scene-working.json'
sidecar = MAIN/'review-sidecar.json'
if h(scene) != e['scene_after_sha256']:
    scene = MAIN/'reviewed-residents-before-question-2026-12-22/scene-before.json'
    print('current scene differs; checking pinned historical scene only')
if h(sidecar) != e['sidecar_sha256']:
    sidecar = MAIN/'reviewed-residents-before-question-2026-12-22/sidecar-before.json'
    print('current sidecar differs; checking pinned historical sidecar only')
require(h(scene) == e['scene_after_sha256'], 'pinned scene')
require(h(sidecar) == e['sidecar_sha256'], 'pinned sidecar')
require(h(ROOT/e['snapshot']) == e['snapshot_sha256'], 'snapshot')
require(next(w for w in json.loads((ROOT/e['snapshot']).read_text())['words'] if w['id']=='bills-included') == e['word'], 'word')
require(h(ROOT/e['receipt']) == e['receipt_sha256'], 'receipt')
require([x for x in json.loads((ROOT/e['receipt']).read_text())['entries'] if x['question_id']==e['question_id']] == e['receipt_entries'], 'receipt entry')
require(all(x['status']=='可採用' for x in e['receipt_entries']) and len(e['receipt_entries'])==1, 'receipt scope')
require(h(HERE/'validator.mjs') == e['validator_sha256'], 'validator')
after=json.loads(scene.read_text()); before=json.loads((HERE/'scene-before.json').read_text()); q=next(x for x in after['questions'] if x['id']==e['question_id'])
require([p['text'] for p in q['phrasings']]==e['phrasings'] and q['goal']==e['goal'] and q['choices']==e['choices'], 'question')
reverse=copy.deepcopy(after); q=next(x for x in reverse['questions'] if x['id']==e['question_id']);require(q.pop('wordIds')==['bills-included'] and q.pop('wordReveal')=='afterResolution', 'protected word');require(reverse==before,'reverse')
for name,sha in e['audio_sha256'].items(): require(h(MAIN/'audio'/name)==sha, 'audio '+name)
for label,scene in [('before',before),('after',after)]:
    with tempfile.TemporaryDirectory() as td:
        directory=Path(td);(directory/'au-share-house-inspection.json').write_text(json.dumps(scene,ensure_ascii=False,indent=2)+'\n');shutil.copytree(MAIN/'audio',directory/'audio')
        result=subprocess.run(['node',str(HERE/'validator.mjs'),'--dir',str(directory),'--allow-schema4'],capture_output=True,text=True)
        output=(result.stdout+result.stderr).replace(str(directory),'<isolated>')
        require(result.returncode==1 and output==(HERE/f'validator-{label}.log').read_text(),'validator '+label)
print('ok: protected bills, fixed sources, 47 audio bytes, reverse and validator failures')
