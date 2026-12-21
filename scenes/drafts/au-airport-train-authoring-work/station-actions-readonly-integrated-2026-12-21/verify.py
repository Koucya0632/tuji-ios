#!/usr/bin/env python3
"""Read-only check of this historical airport working version."""
import copy
import hashlib
import json
import shutil
import subprocess
import tempfile
from pathlib import Path
HERE = Path(__file__).resolve().parent
MAIN = HERE.parent
ROOT = HERE.parents[3]
DRAFTS = ROOT / 'scenes/drafts'
VALIDATOR = Path('/Users/rex/.codex/worktrees/scene-readonly-screen-ios-20261221/tuji-ios/scripts/scenes/validate-scenes.mjs')

def digest(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def require(value, reason):
    if not value:
        raise ValueError(reason)

proof = json.loads((HERE / 'evidence.json').read_text())
for name, key in [('scene-before.json', 'before_scene_sha256'), ('scene-after.json', 'after_scene_sha256'),
                  ('sidecar-before.json', 'before_sidecar_sha256'), ('readme-before.md', 'before_readme_sha256')]:
    require(digest(HERE / name) == proof[key], name)
require(digest(VALIDATOR) == proof['validator_sha256'], 'validator')
for name, expected in proof['sources'].items():
    require(digest(DRAFTS / name) == expected, 'source ' + name)
current = MAIN / 'scene-working.json'
if digest(current) == proof['after_scene_sha256']:
    selected = current
    print('checking current working scene')
else:
    selected = HERE / 'scene-after.json'
    print('current main differs; checking archived historical scene-after only')
old = json.loads((HERE / 'scene-before.json').read_text())
new = json.loads(selected.read_text())
source = DRAFTS / 'au-airport-train-readonly-action-isolated-2026-12-21/candidate-schema4.json'
require(digest(source) == proof['source_candidate_sha256'] and json.loads(source.read_text()) == new, 'source candidate')
actions = json.loads((DRAFTS / 'au-airport-train-station-staff-actions-isolated-2026-12-20/evidence.json').read_text())['entries']
expected_actions = {entry['question_id']: entry['action'] for entry in actions}
expected_actions['au-airport-train.airport-06'] = {'zh-Hant': '用卡感應進站', 'zh-Hans': '用卡感应进站'}
reverse = copy.deepcopy(new)
reverse['schemaVersion'] = old['schemaVersion']
byid = {x['phrasing_id']: x for x in proof['station_staff']}
for question, original in zip(reverse['questions'], old['questions']):
    require(question['id'] == original['id'], 'question id')
    if question['id'].endswith('.airport-06'):
        require(question['response'] == {'action': expected_actions[question['id']]}, 'screen action')
        require([p['screen']['choiceOrder'] for p in question['phrasings']] == proof['screen_orders'], 'screen orders')
        for p in question['phrasings']:
            require(p['speaker'] == 'screen' and p['speed'] == 'normal' and p['ambience'] is False, 'silent screen')
            require(not any(p.get(k) is not None for k in ('text', 'voice', 'audio')), 'no speech')
            require(p['screen']['interaction'] == 'read-only' and not p['screen']['buttons'], 'read-only')
        question.pop('beforeQuestion')
        question['phrasings'] = copy.deepcopy(original['phrasings'])
        question['response'] = copy.deepcopy(original['response'])
        continue
    for phrasing in question['phrasings']:
        entry = byid[phrasing['id']]
        require(phrasing.pop('speaker') == 'stationStaff', 'station speaker')
        require(phrasing['text'] == entry['text'] and phrasing['voice'] == entry['voice'], 'station text/voice')
        require(digest(MAIN / 'audio' / phrasing['audio']) == entry['audio_sha256'], 'station clip')
    if question['id'].endswith(('.airport-01', '.airport-05')):
        require(question['response'] == {'action': expected_actions[question['id']]}, 'station action')
        question['response'] = copy.deepcopy(original['response'])
require(reverse == old, 'reverse content')
for name, value in proof['all_prior_audio_sha256'].items():
    require(digest(MAIN / 'audio' / name) == value, 'audio ' + name)
sidecar = json.loads((MAIN / 'review-sidecar.json').read_text())
record = sidecar.pop('station_actions_readonly_integrated_2026_12_21')
for key, value in json.loads((HERE / 'sidecar-before.json').read_text()).items():
    require(sidecar.get(key) == value, 'old sidecar ' + key)
require(record['evidence_sha256'] == digest(HERE / 'evidence.json'), 'evidence pin')
for label, scene in [('before', old), ('after', new)]:
    with tempfile.TemporaryDirectory() as tmp:
        directory = Path(tmp)
        (directory / 'au-airport-train.json').write_text(json.dumps(scene, ensure_ascii=False, indent=2) + '\n')
        (directory / 'audio').mkdir()
        for name in proof['all_prior_audio_sha256']:
            shutil.copyfile(MAIN / 'audio' / name, directory / 'audio' / name)
        run = subprocess.run(['node', str(VALIDATOR), '--dir', str(directory), '--allow-schema4'], capture_output=True, text=True, check=False)
        require(f'exit {run.returncode}\n{run.stdout}{run.stderr}' == (HERE / f'validator-{label}.log').read_text(), 'validator log')
        require(run.returncode == 1, 'unexpected validator status')
print('ok: fixed roles, actions and silent screen; preserved 33 original audio files; validator remains failing')
