#!/usr/bin/env python3
"""Merge two pinned role-only drafts; reads file bytes, never plays audio."""
from pathlib import Path
import copy
import hashlib
import json
import os
import subprocess
import tempfile

root = Path(__file__).resolve().parents[3]
drafts = root / 'scenes/drafts'
out = Path(os.environ.get('RESTAURANT_ROLE_OUT', str(Path(__file__).resolve().parent)))
for name in ('scene-candidate.json', 'evidence.json', 'validator-before.log', 'validator-after.log'):
    if (out / name).exists():
        raise FileExistsError('output exists; refusing to overwrite')
sid = 'au-restaurant-floor-shift'
base = drafts / (sid + '-authoring-work')
main_path = base / 'scene-working.json'
sha = lambda data: hashlib.sha256(data).hexdigest()
main_bytes = main_path.read_bytes()
assert sha(main_bytes) == '6ba4b773b8e38c3e21fd68df5bcb81feda489a8bc3ea52fba8f8f580a5eeb3c6'
main = json.loads(main_bytes)
merged = copy.deepcopy(main)
assert main['schemaVersion'] == 3 and main['id'] == sid
byid = {p['id']: (i, j) for i, q in enumerate(main['questions']) for j, p in enumerate(q['phrasings'])}
assert len(byid) == sum(len(q['phrasings']) for q in main['questions'])
sources = [
    ('customer', 'customer-speaker-isolated-2026-12-20', 18,
     '899fc1c5f3e595faf32a9e75f848ace786608fe9695a6253fc8d9bace70582d3',
     'dcd9fa2cf0d9ea8e66c1da8010969758b4f049a0117df74660e9af643fd64f59'),
    ('manager', 'manager-speaker-isolated-2026-12-20', 3,
     'ce0e706dfd8548823c0f45953153c1ba57bafe1a7175bcdaae81069161a56199',
     'fe81605ac8413a0955dbf2e38da6f642f6ecb1d83bba33e03a85678d1855e4e1'),
]
proof_sources, changes, claimed = [], [], set()
for role, folder, expected, candidate_hash, evidence_hash in sources:
    source = drafts / folder / sid
    cb = (source / 'scene-candidate.json').read_bytes()
    eb = (source / 'evidence.json').read_bytes()
    assert sha(cb) == candidate_hash and sha(eb) == evidence_hash
    candidate, evidence = json.loads(cb), json.loads(eb)
    assert evidence['main_sha256'] == sha(main_bytes) and evidence['candidate_sha256'] == candidate_hash
    assert len(evidence['entries']) == expected
    candidate_reversed = copy.deepcopy(candidate)
    for index, entry in enumerate(evidence['entries']):
        pid = entry['phrasing_id']
        assert pid in byid and pid not in claimed
        qi, pi = byid[pid]
        source_phrase = candidate['questions'][qi]['phrasings'][pi]
        original = main['questions'][qi]['phrasings'][pi]
        assert main['questions'][qi]['id'] == entry['question_id']
        assert source_phrase['speaker'] == role and 'speaker' not in original
        assert source_phrase['text'] == entry['text'] and source_phrase['voice'] == entry['voice']
        assert sha((base / 'audio' / original['audio']).read_bytes()) == entry['audio_sha256']
        assert candidate_reversed['questions'][qi]['phrasings'][pi].pop('speaker') == role
        merged['questions'][qi]['phrasings'][pi]['speaker'] = role
        claimed.add(pid)
        changes.append({'question_id': entry['question_id'], 'phrasing_id': pid, 'speaker': role,
                        'source_speaker': entry['source_speaker'], 'audio_sha256': entry['audio_sha256'],
                        'evidence_path': f'../{folder}/{sid}/evidence.json', 'evidence_pointer': f'/entries/{index}'})
    assert candidate_reversed == main
    proof_sources.append({'role': role, 'candidate_path': f'../{folder}/{sid}/scene-candidate.json',
                          'candidate_sha256': candidate_hash, 'evidence_path': f'../{folder}/{sid}/evidence.json',
                          'evidence_sha256': evidence_hash})
assert len(claimed) == 21 and len(changes) == 21
reverse = copy.deepcopy(merged)
for change in changes:
    qi, pi = byid[change['phrasing_id']]
    assert reverse['questions'][qi]['phrasings'][pi].pop('speaker') == change['speaker']
assert reverse == main
encoded = (json.dumps(merged, ensure_ascii=False, indent=2) + '\n').encode()

def validate(data):
    with tempfile.TemporaryDirectory(prefix='tuji-restaurant-merge-') as tmp:
        path = Path(tmp)
        (path / (sid + '.json')).write_bytes(data)
        os.symlink((base / 'audio').resolve(), path / 'audio')
        result = subprocess.run(['node', 'scripts/scenes/validate-scenes.mjs', '--dir', tmp],
                                cwd=root, capture_output=True, text=True, check=False)
        return result.returncode, result.stdout + result.stderr

before, beforelog = validate(main_bytes)
after, afterlog = validate(encoded)
assert before == after == 1
assert afterlog.count('got "customer"') == 18 and afterlog.count('got "manager"') == 3
(out / 'scene-candidate.json').write_bytes(encoded)
(out / 'validator-before.log').write_text(f'exit {before}\n' + beforelog)
(out / 'validator-after.log').write_text(f'exit {after}\n' + afterlog)
proof = {'status': 'isolated candidate only, not publishable; schema3 rejects both roles',
         'main_path': '../au-restaurant-floor-shift-authoring-work/scene-working.json',
         'main_sha256': sha(main_bytes), 'candidate_sha256': sha(encoded),
         'sources': proof_sources, 'changes': changes,
         'reverse': 'remove only the listed speaker fields to recover main JSON values',
         'validator_before_exit': before, 'validator_after_exit': after,
         'validator_before_sha256': sha((out / 'validator-before.log').read_bytes()),
         'validator_after_sha256': sha((out / 'validator-after.log').read_bytes()),
         'scope': 'does not expand user approval or establish schema4 support, UI, listening or media rights'}
(out / 'evidence.json').write_text(json.dumps(proof, ensure_ascii=False, indent=2) + '\n')
print(json.dumps({'candidate_sha256': sha(encoded), 'evidence_sha256': sha((out / 'evidence.json').read_bytes()),
                  'customer': 18, 'manager': 3, 'validator_before': before, 'validator_after': after}, indent=2))
