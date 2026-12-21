#!/usr/bin/env python3
"""Verify this historical integration, never treating archived bytes as current."""
import copy, hashlib, json, shutil, subprocess, tempfile
from pathlib import Path
HERE = Path(__file__).resolve().parent
MAIN = HERE.parent
VALIDATOR = Path('/Users/rex/.codex/worktrees/scene-readonly-screen-ios-20261221/tuji-ios/scripts/scenes/validate-scenes.mjs')
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def require(ok, message):
    if not ok: raise ValueError(message)
e = json.loads((HERE/'evidence.json').read_text())
require(sha(HERE/'scene-before.json') == e['before_scene_sha256'], 'before scene')
require(sha(HERE/'scene-after.json') == e['after_scene_sha256'], 'after scene')
require(sha(HERE/'sidecar-before.json') == e['before_sidecar_sha256'], 'before sidecar')
for source in e['sources'].values(): require(sha(Path(source['path'])) == source['sha256'], 'source '+source['path'])
selected = MAIN/'scene-working.json'
if sha(selected) != e['after_scene_sha256']:
    print('historical archived scene only; current scene not verified')
    selected = HERE/'scene-after.json'
else: print('checking current scene')
before = json.loads((HERE/'scene-before.json').read_text());after = json.loads(selected.read_text());reverse = copy.deepcopy(after)
for row in e['normal_rows']:
    q = next(x for x in reverse['questions'] if x['id'] == row['question_id']);z = q['phrasings'][row['index']]
    require(z['id']==row['phrasing_id'] and z['text']==row['text'] and z['voice']==row['voice'] and z['audio']==row['audio'], 'normal row')
    require(z.pop('speed')=='normal' and z.pop('ambience') is False, 'normal fields')
for row in e['purpose_speaker_rows']:
    q = next(x for x in reverse['questions'] if x['id']=='bank-account-opening.purpose');z = next(x for x in q['phrasings'] if x['id']==row['id'])
    require(z.pop('speaker')=='staff' and z['text']==row['text'], 'speaker row')
require(reverse == before, 'unrelated scene fields changed')
for name, digest in e['audio_sha256'].items(): require(sha(MAIN/'audio'/name)==digest, 'audio '+name)
side=json.loads((MAIN/'review-sidecar.json').read_text()); record=side.pop('reviewed_normal_purpose_speaker_2026_12_21'); old=json.loads((HERE/'sidecar-before.json').read_text())
for key,value in old.items(): require(side.get(key)==value,'prior sidecar '+key)
require(record['evidence_sha256']==sha(HERE/'evidence.json'),'evidence pin')
validator_bytes=subprocess.check_output(['git','show','07424b1a3b4e592920087257fb0af954386a0e08:scripts/scenes/validate-scenes.mjs'],cwd=VALIDATOR.parents[2])
require(hashlib.sha256(validator_bytes).hexdigest()==e['validator_sha256'],'validator pin')
for label,scene in [('before',before),('after',after)]:
    with tempfile.TemporaryDirectory() as tmp:
        t=Path(tmp);(t/'bank-account-opening.json').write_text(json.dumps(scene,ensure_ascii=False,indent=2)+'\n');shutil.copytree(MAIN/'audio',t/'audio')
        validator=t/'validator.mjs';validator.write_bytes(validator_bytes)
        r=subprocess.run(['node',str(validator),'--dir',str(t),'--allow-schema4'],capture_output=True,text=True,check=False)
        require(f'exit {r.returncode}\n{r.stdout}{r.stderr}'==(HERE/f'validator-{label}.log').read_text(),'validator '+label)
print('ok: source pins, reversible fields, prior sidecar, audio bytes and validator logs')
