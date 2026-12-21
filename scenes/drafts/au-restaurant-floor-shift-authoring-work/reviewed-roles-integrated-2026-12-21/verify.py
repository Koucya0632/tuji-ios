#!/usr/bin/env python3
"""Verify one archived role merge without treating a newer main as reviewed."""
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
VALIDATOR = Path('/Users/rex/.codex/worktrees/scene-readonly-screen-ios-20261221/tuji-ios/scripts/scenes/validate-scenes.mjs')

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def require(condition, message):
    if not condition:
        raise ValueError(message)

proof = json.loads((HERE / 'evidence.json').read_text())
require(sha(HERE / 'scene-before.json') == proof['before_scene_sha256'], 'old scene')
require(sha(HERE / 'scene-after.json') == proof['after_scene_sha256'], 'archived new scene')
require(sha(HERE / 'sidecar-before.json') == proof['before_sidecar_sha256'], 'old sidecar')
require(sha(HERE / 'readme-before.md') == proof['before_readme_sha256'], 'old readme')
require(sha(VALIDATOR) == proof['validator_sha256'], 'validator')
main_scene = MAIN / 'scene-working.json'
if sha(main_scene) == proof['after_scene_sha256']:
    current = main_scene
    print('checking current working scene')
else:
    current = HERE / 'scene-after.json'
    print('current main differs; checking archived historical scene-after only')
before = json.loads((HERE / 'scene-before.json').read_text())
after = json.loads(current.read_text())
candidate_path = ROOT / proof['source_candidate']
require(sha(candidate_path) == proof['source_candidate_sha256'], 'source candidate')
candidate = json.loads(candidate_path.read_text())
candidate['schemaVersion'] = 4
require(candidate == after, 'candidate differs beyond schema')
reversed_scene = copy.deepcopy(after)
reversed_scene['schemaVersion'] = before['schemaVersion']
for entry in proof['changes']:
    question = next(q for q in reversed_scene['questions'] if q['id'] == entry['question_id'])
    phrasing = next(p for p in question['phrasings'] if p['id'] == entry['phrasing_id'])
    require(phrasing.pop('speaker') == entry['speaker'], 'speaker')
    require(phrasing['text'] == entry['text'] and phrasing['voice'] == entry['voice'], 'text or voice')
    require(sha(MAIN / 'audio' / phrasing['audio']) == entry['audio_sha256'], 'audio hash')
    source = ROOT / entry['source_evidence']
    require(sha(source) == entry['source_evidence_sha256'], 'source evidence hash')
    source_json = json.loads(source.read_text())
    entries = source_json.get('entries', []) + source_json.get('guest_entries', []) + source_json.get('coworker_entries', [])
    prior = next(e for e in entries if e['phrasing_id'] == entry['phrasing_id'] and e['question_id'] == entry['question_id'])
    require(prior['text'] == entry['text'] and prior['voice'] == entry['voice'] and prior['audio_sha256'] == entry['audio_sha256'], 'prior record')
require(reversed_scene == before, 'reversal')
for name, expected in proof['all_prior_audio_sha256'].items():
    require(sha(MAIN / 'audio' / name) == expected, 'prior audio')
sidecar = json.loads((MAIN / 'review-sidecar.json').read_text())
record = sidecar.pop('reviewed_roles_integrated_2026_12_21')
for key, value in json.loads((HERE / 'sidecar-before.json').read_text()).items():
    require(sidecar.get(key) == value, 'prior sidecar')
require(record['evidence_sha256'] == sha(HERE / 'evidence.json'), 'sidecar evidence pin')
for label, scene in [('before', before), ('after', after)]:
    with tempfile.TemporaryDirectory() as tmp:
        directory = Path(tmp)
        (directory / (proof['scene_id'] + '.json')).write_text(json.dumps(scene, ensure_ascii=False, indent=2) + '\n')
        (directory / 'audio').mkdir()
        for name in proof['all_prior_audio_sha256']:
            shutil.copyfile(MAIN / 'audio' / name, directory / 'audio' / name)
        run = subprocess.run(['node', str(VALIDATOR), '--dir', str(directory), '--allow-schema4'], capture_output=True, text=True, check=False)
        require(f'exit {run.returncode}\n{run.stdout}{run.stderr}' == (HERE / f'validator-{label}.log').read_text(), 'validator log')
        require(run.returncode == 1, 'unexpected validator status')
print('ok: reversible roles, original audio bytes, scoped evidence and failed validator logs')
