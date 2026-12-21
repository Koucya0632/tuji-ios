#!/usr/bin/env python3
"""Verify this isolated content change, source bytes and validator results without audio playback."""
import copy
import hashlib
import json
import shutil
import subprocess
import tempfile
from pathlib import Path

HERE = Path(__file__).resolve().parent
PACKAGE = HERE.parent
ROOT = HERE.parents[3]

def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()

def need(condition, message):
    if not condition:
        raise ValueError(message)

def read(path):
    return json.loads(path.read_text())

e = read(HERE / 'evidence.json')
for path, expected in [(HERE / 'scene-before.json', e['before_sha256']),
                       (PACKAGE / 'scene-working.json', e['after_sha256']),
                       (HERE / 'sidecar-before.json', e['sidecar_before_sha256']),
                       (PACKAGE / 'review-sidecar.json', e['sidecar_after_sha256']),
                       (ROOT / e['snapshot'], e['snapshot_sha256']),
                       (ROOT / e['receipt'], e['receipt_sha256']),
                       (HERE / 'validator.mjs', e['validator_sha256'])]:
    need(sha(path) == expected, f'source changed: {path}')
word = next(x for x in read(ROOT / e['snapshot'])['words'] if x['id'] == 'doctor')
need(word == e['word'] and word['word'] == 'doctor' and word['targetLanguage'] == 'en', 'word')
receipt = [x for x in read(ROOT / e['receipt'])['entries'] if x['question_id'] == e['question_id']]
need(receipt == [e['receipt_entry']] and receipt[0]['status'] == '可採用', 'receipt')
before = read(HERE / 'scene-before.json')
after = read(PACKAGE / 'scene-working.json')
old_side = read(HERE / 'sidecar-before.json')
side = read(PACKAGE / 'review-sidecar.json')
record = next(x for x in old_side['questions'] if x['id'] == e['question_id'])
need(record['receipt'] == receipt[0] and record['source_question'] == e['source_question'], 'question version')
q = next(x for x in after['questions'] if x['id'] == e['question_id'])
source = record['source_question']
need([x['text'] for x in q['phrasings']] == [x['transcript_verified'] for x in source['audio'] if x['label'] in ('p1', 'p2', 'fast_mix')], 'phrasing')
need(source['review_text']['atlas']['presentation_policy']['after_answer_only'] is True, 'timing')
need(q['choices'][0]['correct'] and all('醫師' in x['text']['zh-Hant'] for x in q['choices'][:2]), 'shared role')
reverse = copy.deepcopy(after)
need(reverse.pop('schemaVersion') == 4, 'schema')
reverse['schemaVersion'] = 3
rq = next(x for x in reverse['questions'] if x['id'] == e['question_id'])
need(rq.pop('wordIds') == ['doctor'] and rq.pop('wordReveal') == 'afterResolution', 'new fields')
need(reverse == before, 'scene reverse')
need(side.pop('doctor_word_integration_2026_12_22')['scene_after_sha256'] == e['after_sha256'] and side == old_side, 'sidecar reverse')
need({x.name for x in (PACKAGE / 'audio').iterdir() if x.is_file()} == set(e['audio_sha256']), 'audio inventory')
for name, digest in e['audio_sha256'].items():
    need(sha(PACKAGE / 'audio' / name) == digest, 'audio ' + name)
for label, scene in [('before', before), ('after', after)]:
    with tempfile.TemporaryDirectory() as td:
        tmp = Path(td)
        (tmp / 'au-gp-reception.json').write_text(json.dumps(scene, ensure_ascii=False, indent=2) + '\n')
        shutil.copytree(PACKAGE / 'audio', tmp / 'audio')
        result = subprocess.run(['node', str(HERE / 'validator.mjs'), '--dir', td, '--allow-schema4'], capture_output=True, text=True)
        need(result.returncode == e['validator_' + label + '_exit'] == 1, 'validator exit ' + label)
        need((result.stdout + result.stderr).replace(td, '<isolated>') == (HERE / ('validator-' + label + '.log')).read_text(), 'validator ' + label)
print('OK: historical source, receipt, doctor, reverse, 48 audio hashes and validator failures; no audio played')
