#!/usr/bin/env python3
"""Read-only verification of the fixed interview working-version integration."""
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

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def require(condition, where):
    if not condition:
        raise ValueError(f'verification failed: {where}')

e = json.loads((HERE / 'evidence.json').read_text())
require(sha(HERE / 'scene-before.json') == e['before_scene_sha256'], 'check 24')
require(sha(HERE / 'scene-after.json') == e['after_scene_sha256'], 'check 25')
require(sha(HERE / 'sidecar-before.json') == e['before_sidecar_sha256'], 'check 26')
require(sha(HERE / 'readme-before.md') == e['before_readme_sha256'], 'check 27')
require(sha(VALIDATOR) == e['validator_sha256'], 'check 28')
current = MAIN / 'scene-working.json'
if sha(current) == e['after_scene_sha256']:
    selected = current
    print('validating current main working scene')
else:
    selected = HERE / 'scene-after.json'
    print('current main differs; validating archived historical scene-after only')
before = json.loads((HERE / 'scene-before.json').read_text())
after = json.loads(selected.read_text())
require(len(before['questions']) == len(after['questions']) == 6, 'check 38')
reversed_scene = copy.deepcopy(after)
reversed_scene['schemaVersion'] = before['schemaVersion']
oldq = next(q for q in before['questions'] if q['id'].endswith('.residence'))
for i, q in enumerate(reversed_scene['questions']):
    if q['id'].endswith('.residence-oral-confirmation'):
        reversed_scene['questions'][i] = copy.deepcopy(oldq)
        continue
    require(q.pop('beforeQuestion') == q['goal'], 'check 46')
    for n, phrasing in enumerate(q['phrasings']):
        require(phrasing.pop('speaker') == 'manager', 'check 48')
        if n < 2:
            require(phrasing.pop('speed') == 'normal' and phrasing.pop('ambience') is False, 'check 50')
require(reversed_scene == before, 'check 51')
for name, expected in e['old_audio_sha256'].items():
    require(sha(MAIN / 'audio' / name) == expected, 'check 53')
for entry in e['new_audio']:
    require(sha(MAIN / 'audio' / entry['file']) == entry['sha256'], 'check 55')
sidecar = json.loads((MAIN / 'review-sidecar.json').read_text())
record = sidecar.pop('oral_integrated_2026_12_21')
prior_sidecar = json.loads((HERE / 'sidecar-before.json').read_text())
for key, value in prior_sidecar.items():
    require(sidecar.get(key) == value, f'historical sidecar field {key}')
require(record['evidence_sha256'] == sha(HERE / 'evidence.json'), 'check 59')
require(record['response_translations_sha256'] == sha(HERE / 'response-translations.json'), 'check 60')
translations = json.loads((HERE / 'response-translations.json').read_text())
old_translations = json.loads((MAIN / 'accepted-response-translations-2026-12-18/response-translation-sidecar-v5.json').read_text())
for entry in translations['entries']:
    question = next(q for q in after['questions'] if q['id'] == entry['question_id'])
    require(question['response']['text'] == entry['spoken_text'], 'check 65')
    if not entry['question_id'].endswith('.residence-oral-confirmation'):
        require(entry in old_translations['entries'], 'check 67')
require(len(translations['entries']) == 6 and translations['current_scene_sha256'] == e['after_scene_sha256'], 'check 68')
require(not any('residence-oral-confirmation' in n for n in e['old_audio_sha256']), 'check 69')
for label, data in [('before', before), ('after', after)]:
    with tempfile.TemporaryDirectory() as tmp:
        directory = Path(tmp)
        (directory / 'part-time-job-interview.json').write_text(json.dumps(data, ensure_ascii=False, indent=2) + '\n')
        (directory / 'audio').mkdir()
        for name in e['old_audio_sha256']:
            shutil.copyfile(MAIN / 'audio' / name, directory / 'audio' / name)
        if label == 'after':
            for entry in e['new_audio']:
                shutil.copyfile(MAIN / 'audio' / entry['file'], directory / 'audio' / entry['file'])
        run = subprocess.run(['node', str(VALIDATOR), '--dir', str(directory), '--allow-schema4'], capture_output=True, text=True, check=False)
        require(f'exit {run.returncode}\n{run.stdout}{run.stderr}' == (HERE / f'validator-{label}.log').read_text(), 'check 81')
        require(run.returncode == 1, 'check 82')
print('ok: reversible source, old/new audio bytes, scoped translations and failed validator logs')
