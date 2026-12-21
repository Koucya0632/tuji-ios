# coding: utf-8
"""Verify the 2026-12-17 historical batch, not current scene versions."""
import hashlib
import json
from pathlib import Path

BATCH = Path(__file__).resolve().parent
DRAFT = BATCH.parent
SNAPSHOT = BATCH / 'historical-sources'
EVIDENCE_SHA = '87d80e9973bd8b7623fe54eb78a6404c240f37f7ae4fd5db5c9985641751b670'


def require(condition, message):
    if not condition:
        raise ValueError(message)


def checked_bytes(path, expected):
    data = path.read_bytes()
    require(hashlib.sha256(data).hexdigest() == expected, f'SHA mismatch: {path}')
    return data


def pointer(doc, ptr):
    require(ptr.startswith('/'), f'Invalid pointer: {ptr}')
    for x in ptr[1:].split('/'):
        doc = doc[int(x)] if isinstance(doc, list) else doc[x.replace('~1', '/').replace('~0', '~')]
    return doc


def main():
    e = json.loads(checked_bytes(BATCH / 'evidence.json', EVIDENCE_SHA))
    require(len(e['changes']) == 140 and len(e['states']) == 10 and len(e['unresolved']) == 34, 'Unexpected batch counts')
    manifests = {}
    for name, pin in e['source_pins'].items():
        data = checked_bytes(SNAPSHOT / 'manifests' / (name + '.json'), pin['sha256'])
        require(pin['path'] not in manifests, 'Duplicate manifest path')
        manifests[pin['path']] = (pin['sha256'], json.loads(data))
    states = {}
    for state in e['states']:
        scene_id = state['scene']
        require(scene_id not in states, 'Duplicate scene')
        p = SNAPSHOT / 'scenes' / scene_id
        checked = {}
        for name, key in [('scene-working.json', 'scene_sha_after'), ('review-sidecar.json', 'receipt_sidecar_sha256'), ('audio-evidence.json', 'audio_evidence_sha256'), ('validator.log', 'validator_sha_after')]:
            checked[name] = checked_bytes(p / name, state[key])
        states[scene_id] = tuple(json.loads(checked[n]) for n in ('scene-working.json', 'review-sidecar.json', 'audio-evidence.json'))
    seen = set()
    for row in e['changes']:
        key = (row['scene'], row['question_id'], row['phrasing_index'])
        require(key not in seen, f'Duplicate row: {key}')
        seen.add(key)
        scene, side, audio = states[row['scene']]
        questions = [q for q in scene['questions'] if q['id'] == row['question_id']]
        require(len(questions) == 1, f'Question mismatch: {key}')
        phrase = questions[0]['phrasings'][row['phrasing_index']]
        require(phrase['text'] == row['text'] and phrase['voice'] == row['voice_as_recorded'], f'Phrase mismatch: {key}')
        matches = [x for x in audio['clips'] if x.get('question_id') == row['question_id'] and x.get('index') == row['phrasing_index'] and x.get('sha256') == row['selected_sha256'] and x.get('text') == row['text']]
        require(len(matches) == 1, f'Audio evidence mismatch: {key}')
        audio_dir = (DRAFT / (row['scene'] + '-authoring-work') / 'audio').resolve()
        audio_path = (audio_dir / matches[0]['working_file']).resolve()
        require(audio_path.is_relative_to(audio_dir), f'Invalid audio path: {key}')
        checked_bytes(audio_path, row['selected_sha256'])
        receipts = [x for x in side['questions'] if x.get('id') == row['question_id']]
        require(len(receipts) == 1, f'Receipt mismatch: {key}')
        s = receipts[0]
        require(s['version_sha256'] == row['review_version'] and s['source_version'] == row['source_version'] and s['receipt'] == row['receipt'] and row['receipt']['status'] == '可採用', f'Receipt content mismatch: {key}')
        for chain in row['evidence']:
            for hit in chain:
                digest, doc = manifests[hit['manifest']]
                require(digest == hit['manifest_sha256'] and pointer(doc, hit['pointer']) == hit['record'], f'Manifest record mismatch: {key}')
            packed = json.dumps(chain, ensure_ascii=False)
            require(row['selected_sha256'] in packed and row['voice_as_recorded'] in packed, f'Incomplete chain: {key}')
    print('Verified historical batch: 140 rows, 10 scenes, 34 retained unknowns; no playback or decoding. Current scenes are not verified.')


if __name__ == '__main__':
    main()
