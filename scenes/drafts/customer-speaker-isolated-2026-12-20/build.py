#!/usr/bin/env python3
"""Build isolated customer metadata drafts; read/hash bytes only, never play audio."""
from pathlib import Path
import copy
import hashlib
import json
import os
import subprocess
import tempfile

root = Path(__file__).resolve().parents[3]
drafts = root / 'scenes/drafts'
out = Path(os.environ.get('CUSTOMER_SPEAKER_OUT', str(Path(__file__).resolve().parent)))
scenes = {
    'au-cafe-barista-shift': 'c77cf9a095239455ae8ce3b2a3a9bfcc9c5b0750a842154baeb3be2d492a6776',
    'au-restaurant-floor-shift': '6ba4b773b8e38c3e21fd68df5bcb81feda489a8bc3ea52fba8f8f580a5eeb3c6',
    'konbini-cashier-shift': '99d48aa62d76f748f23e0526fab1f235af8ca4fcdc86d74c2fe31ab3bfae80d7',
}
sha = lambda data: hashlib.sha256(data).hexdigest()

def validate(scene_bytes, sid, audio):
    with tempfile.TemporaryDirectory(prefix='tuji-customer-') as tmp:
        folder = Path(tmp)
        (folder / (sid + '.json')).write_bytes(scene_bytes)
        os.symlink(audio.resolve(), folder / 'audio')
        run = subprocess.run(['node', 'scripts/scenes/validate-scenes.mjs', '--dir', tmp],
                             cwd=root, capture_output=True, text=True, check=False)
        return run.returncode, run.stdout + run.stderr

results = []
for sid, pin in scenes.items():
    base = drafts / (sid + '-authoring-work')
    main_bytes = (base / 'scene-working.json').read_bytes()
    assert sha(main_bytes) == pin, f'{sid}: changed main scene'
    scene = json.loads(main_bytes)
    assert scene['schemaVersion'] == 3 and scene['id'] == sid
    side_bytes = (base / 'review-sidecar.json').read_bytes()
    side = json.loads(side_bytes)
    audio_bytes = (base / 'audio-evidence.json').read_bytes()
    clips = json.loads(audio_bytes)['clips']
    result = copy.deepcopy(scene)
    entries, excluded = [], []
    for qi, q in enumerate(result['questions']):
        rows = [(i, x) for i, x in enumerate(side['questions'])
                if x.get('id') == q['id'] or x.get('handoff', {}).get('question_id') == q['id']]
        assert len(rows) == 1, q['id']
        side_index, row = rows[0]
        candidate_key = 'candidate_question' if 'candidate_question' in row else 'candidate'
        candidate = row[candidate_key]
        assert candidate['id'] == q['id'], q['id']
        for pi, phrasing in enumerate(q['phrasings']):
            assert 'speaker' not in phrasing
            audio_path = base / 'audio' / phrasing['audio']
            actual = sha(audio_path.read_bytes())
            matches = [(i, x) for i, x in enumerate(candidate['phrasings'])
                       if x.get('text') == phrasing['text'] and x.get('voice') == phrasing['voice']
                       and x.get('speaker') == 'customer' and x.get('audio') == actual + '.mp3']
            evidence = [(i, x) for i, x in enumerate(clips)
                        if x.get('text') == phrasing['text'] and x.get('voice') == phrasing['voice']
                        and x.get('source_speaker') == 'customer'
                        and (x.get('question_id') == q['id'] or x.get('id') == phrasing['id'])
                        and (x.get('sha256') or (x.get('source') or {}).get('sha256')) == actual]
            if not matches and not evidence and sid == 'au-restaurant-floor-shift' and q['id'].endswith('.table-ready'):
                source = candidate['phrasings'][pi]
                assert source['speaker'] == 'restaurant-manager' and source['text'] == phrasing['text']
                excluded.append({'id': phrasing['id'], 'source_speaker': source['speaker']})
                continue
            assert len(matches) == len(evidence) == 1, (sid, phrasing['id'], len(matches), len(evidence))
            source_index, source = matches[0]
            ev_index, ev = evidence[0]
            working = base / 'audio' / ev['working_file']
            assert sha(working.read_bytes()) == actual
            phrasing['speaker'] = 'customer'
            entries.append({'question_id': q['id'], 'phrasing_id': phrasing['id'], 'text': phrasing['text'],
                            'voice': phrasing['voice'], 'source_speaker': 'customer', 'audio_sha256': actual,
                            'main_audio': phrasing['audio'], 'evidence_audio': ev['working_file'],
                            'source_record': ev.get('source'),
                            'candidate_pointer': f'/questions/{side_index}/{candidate_key}/phrasings/{source_index}',
                            'audio_evidence_pointer': f'/clips/{ev_index}'})
    assert len(entries) == 18 and len(excluded) == (3 if sid == 'au-restaurant-floor-shift' else 0)
    reverted = copy.deepcopy(result)
    for q in reverted['questions']:
        for phrase in q['phrasings']:
            if 'speaker' in phrase:
                assert phrase.pop('speaker') == 'customer'
    assert reverted == scene
    encoded = (json.dumps(result, ensure_ascii=False, indent=2) + '\n').encode()
    before_code, before_log = validate(main_bytes, sid, base / 'audio')
    after_code, after_log = validate(encoded, sid, base / 'audio')
    assert before_code == after_code == 1
    target = out / sid
    target.mkdir()
    (target / 'scene-candidate.json').write_bytes(encoded)
    (target / 'validator-before.log').write_text(f'exit {before_code}\n' + before_log)
    (target / 'validator-after.log').write_text(f'exit {after_code}\n' + after_log)
    proof = {'status': 'isolated candidate; schema3 rejects customer; no publication',
             'scene_id': sid, 'main_sha256': pin, 'candidate_sha256': sha(encoded),
             'sidecar_path': f'../../{sid}-authoring-work/review-sidecar.json', 'sidecar_sha256': sha(side_bytes),
             'audio_evidence_path': f'../../{sid}-authoring-work/audio-evidence.json', 'audio_evidence_sha256': sha(audio_bytes),
             'scope': 'source candidate speaker only; no expanded user approval, audio listening, media rights or UI validation',
             'reverse': 'remove only added speaker fields to recover main JSON values', 'entries': entries, 'excluded': excluded,
             'validator_before_exit': before_code, 'validator_after_exit': after_code,
             'validator_before_sha256': sha((target / 'validator-before.log').read_bytes()),
             'validator_after_sha256': sha((target / 'validator-after.log').read_bytes())}
    (target / 'evidence.json').write_text(json.dumps(proof, ensure_ascii=False, indent=2) + '\n')
    results.append({'scene_id': sid, 'matched': len(entries), 'excluded': len(excluded),
                    'before_sha256': pin, 'candidate_sha256': sha(encoded),
                    'evidence_sha256': sha((target / 'evidence.json').read_bytes()),
                    'before_problems': len(before_log.splitlines()), 'after_problems': len(after_log.splitlines())})
(out / 'summary.json').write_text(json.dumps(results, indent=2) + '\n')
print(json.dumps(results, indent=2))
