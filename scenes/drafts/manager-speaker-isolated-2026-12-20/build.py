#!/usr/bin/env python3
"""Build isolated manager drafts from pinned evidence; hash bytes, never play audio."""
from pathlib import Path
import copy
import hashlib
import json
import os
import subprocess
import tempfile

root = Path(__file__).resolve().parents[3]
drafts = root / 'scenes/drafts'
out = Path(os.environ.get('MANAGER_SPEAKER_OUT', str(Path(__file__).resolve().parent)))
scenes = {
    'au-restaurant-floor-shift': ('6ba4b773b8e38c3e21fd68df5bcb81feda489a8bc3ea52fba8f8f580a5eeb3c6', 3),
    'au-first-shift': ('0da606288d7fa01cea5c50dadef099a5f5ae79ed7777a65f9b0eeacf2a734739', 9),
    'au-job-interview': ('a7b24fc8d65d2338709b4918c71417cea7e7caf4afca7002176d63f19f432fd9', 18),
    'au-onboarding-paperwork': ('3340f10d6974f53a69993eea4d8ff70a47b6707c77184c2a00d217a4a9a66ca6', 17),
}
sha = lambda data: hashlib.sha256(data).hexdigest()

def selected(sid, qid, index):
    if sid == 'au-restaurant-floor-shift': return qid.endswith('.table-ready')
    if sid == 'au-first-shift': return qid.rsplit('.', 1)[-1] in {'clock-in', 'break', 'closing'}
    if sid == 'au-onboarding-paperwork' and qid.endswith('.super') and index == 2: return False
    return True

def validate(scene_bytes, sid, audio):
    with tempfile.TemporaryDirectory(prefix='tuji-manager-') as tmp:
        folder = Path(tmp)
        (folder / (sid + '.json')).write_bytes(scene_bytes)
        os.symlink(audio.resolve(), folder / 'audio')
        run = subprocess.run(['node', 'scripts/scenes/validate-scenes.mjs', '--dir', tmp],
                             cwd=root, capture_output=True, text=True, check=False)
        return run.returncode, run.stdout + run.stderr

results = []
for sid, (pin, expected) in scenes.items():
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
            if not selected(sid, q['id'], pi):
                if sid == 'au-onboarding-paperwork' and q['id'].endswith('.super') and pi == 2:
                    assert phrasing['text'] == 'Have you already got a super fund?'
                    assert 'speaker' not in phrasing and 'voice' not in phrasing and 'audio' not in phrasing
                    excluded.append({'id': phrasing['id'], 'reason': 'new text has no same-version audio in main scene'})
                continue
            assert 'speaker' not in phrasing
            actual = sha((base / 'audio' / phrasing['audio']).read_bytes())
            source_speaker = 'restaurant-manager' if sid == 'au-restaurant-floor-shift' else 'manager'
            matches = [(i, x) for i, x in enumerate(candidate['phrasings'])
                       if x.get('text') == phrasing['text'] and x.get('voice') == phrasing['voice']
                       and x.get('speaker') == source_speaker and x.get('audio') == actual + '.mp3']
            evidence = [(i, x) for i, x in enumerate(clips)
                        if x.get('text') == phrasing['text'] and x.get('voice') == phrasing['voice']
                        and x.get('source_speaker') == source_speaker
                        and (x.get('question_id') == q['id'] or x.get('id') == phrasing['id'])
                        and (x.get('sha256') or (x.get('source') or {}).get('sha256')) == actual]
            assert len(matches) == len(evidence) == 1, (sid, phrasing['id'], len(matches), len(evidence))
            source_index, source = matches[0]
            ev_index, ev = evidence[0]
            working = base / 'audio' / ev['working_file']
            assert sha(working.read_bytes()) == actual
            phrasing['speaker'] = 'manager'
            entries.append({'question_id': q['id'], 'phrasing_id': phrasing['id'], 'text': phrasing['text'],
                            'voice': phrasing['voice'], 'source_speaker': source_speaker, 'mapped_speaker': 'manager',
                            'audio_sha256': actual, 'main_audio': phrasing['audio'], 'evidence_audio': ev['working_file'],
                            'source_record': ev.get('source'), 'question_index': qi, 'phrasing_index': pi,
                            'candidate_pointer': f'/questions/{side_index}/{candidate_key}/phrasings/{source_index}',
                            'audio_evidence_pointer': f'/clips/{ev_index}'})
    assert len(entries) == expected and len(excluded) == (1 if sid == 'au-onboarding-paperwork' else 0)
    reverted = copy.deepcopy(result)
    for entry in entries:
        assert reverted['questions'][entry['question_index']]['phrasings'][entry['phrasing_index']].pop('speaker') == 'manager'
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
    proof = {'status': 'isolated candidate; schema3 rejects manager; no publication',
             'scene_id': sid, 'main_sha256': pin, 'candidate_sha256': sha(encoded),
             'sidecar_path': f'../../{sid}-authoring-work/review-sidecar.json', 'sidecar_sha256': sha(side_bytes),
             'audio_evidence_path': f'../../{sid}-authoring-work/audio-evidence.json', 'audio_evidence_sha256': sha(audio_bytes),
             'scope': 'source candidate speaker only; no expanded user approval, audio listening, media rights or UI validation',
             'reverse': 'remove only added speaker fields at listed indexes to recover main JSON values', 'entries': entries, 'excluded': excluded,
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
