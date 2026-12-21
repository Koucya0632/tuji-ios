"""Verify only this pinned authoring integration; no audio decoding or network."""
import copy, hashlib, json, pathlib, shutil, subprocess, tempfile
D = pathlib.Path(__file__).resolve().parent
P = D.parent
ROOT = D.parents[3]

def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def require(ok, message):
    if not ok: raise ValueError(message)

e = json.loads((D / 'evidence.json').read_text())
for name, key in [('scene-before.json','scene_before_sha256'), ('scene-after.json','scene_after_sha256'), ('sidecar-before.json','sidecar_before_sha256'), ('readme-before.md','readme_before_sha256')]:
    require(sha(D / name) == e[key], name)
for item in e['source_pins'].values(): require(sha(ROOT / item['path']) == item['sha256'], item['path'])
scene = P / 'scene-working.json'
if sha(scene) != e['scene_after_sha256']:
    print('checking pinned historical scene only; current working scene is not validated')
    scene = D / 'scene-after.json'
else: print('checking current scene')
after = json.loads(scene.read_text()); before = json.loads((D / 'scene-before.json').read_text()); reverse = copy.deepcopy(after)
side = json.loads((D / 'sidecar-before.json').read_text()); receipts = json.loads((ROOT / e['source_pins']['receipt']['path']).read_text())['entries']; media = json.loads((ROOT / e['source_pins']['student_media_manifest']['path']).read_text()); pronunciation = json.loads((ROOT / e['source_pins']['pronunciation_manifest']['path']).read_text())
require(len(e['normal']) == 12 and len(e['staff']) == 12, 'counts')
for row in e['normal']:
    q = next(x for x in reverse['questions'] if x['id'] == row['question_id']); z = next(x for x in q['phrasings'] if x['id'] == row['phrasing_id']); sq = next(x for x in side['questions'] if x['id'] == q['id'])
    require(sq['receipt'] == row['receipt'] and row['receipt'] in receipts and row['receipt']['status'] == '可採用', 'receipt')
    require(z['text'] == row['text'] and z['voice'] == row['voice'] and z['audio'] == row['audio'] and sha(P / 'audio' / z['audio']) == row['audio_sha256'], 'normal line')
    require(z.pop('speed') == 'normal' and z.pop('ambience') is False, 'normal fields')
    record = row['source_record']
    if row['source'] == 'student-media':
        require(record in media['jobs'] and record['text'] == row['text'] and record['voice'] == row['voice'] and record['sha256'] == row['audio_sha256'] and record['role'] in ('p1','p2') and 'speed' not in record and 'bed_file' not in record, 'media record')
    else:
        require(row['source'] == 'pronunciation' and record in pronunciation['jobs'] and record['display_text'] == row['text'] and record['voice'] == row['voice'] and record['candidate_sha256'] == row['audio_sha256'] and record['role'] in ('p1','p2') and 'atempo' not in record and 'bed_file' not in record, 'pronunciation record')
for row in e['staff']:
    q = next(x for x in reverse['questions'] if x['id'] == row['question_id']); z = next(x for x in q['phrasings'] if x['id'] == row['phrasing_id']); sq = next(x for x in side['questions'] if x['id'] == q['id'])
    require(z.pop('speaker') == 'staff' and z['text'] == row['text'] and sha(P/'audio'/z['audio']) == row['audio_sha256'], 'staff line')
    require(sq['context'] == row['context'] and 'A staff member speaks.' in row['context']['en'] and sq['receipt'] == row['receipt'], 'staff context')
    record = row['source_record']
    require(z['voice'] == row['voice'] == record['voice'], 'staff voice')
    if row['source'] == 'student-media':
        require(record in media['jobs'] and record['text'] == row['text'] and record['sha256'] == row['audio_sha256'], 'staff media')
    else:
        require(row['source'] == 'pronunciation' and record in pronunciation['jobs'] and record['display_text'] == row['text'] and record['candidate_sha256'] == row['audio_sha256'], 'staff pronunciation')
require(reverse == before and after['schemaVersion'] == before['schemaVersion'] == 3 and after['revision'] == before['revision'], 'reversal/version')
for name, digest in e['audio_sha256'].items(): require(sha(P/'audio'/name) == digest, 'prior audio')
now = json.loads((P/'review-sidecar.json').read_text()); binding = now.pop('reviewed_staff_normal_integrated_2026_12_21')
require(now == side and binding['evidence_sha256'] == sha(D/'evidence.json') and binding['current_scene_sha256'] == e['scene_after_sha256'], 'sidecar')
validator = (D / 'validator-07424b1.mjs').read_bytes()
require(hashlib.sha256(validator).hexdigest() == e['validator_sha256'], 'validator pin')
for name in ('before','after'):
    with tempfile.TemporaryDirectory() as tmp:
        t = pathlib.Path(tmp); (t/'v.mjs').write_bytes(validator); shutil.copyfile(D/('scene-'+name+'.json'),t/'university-international-office.json'); shutil.copytree(P/'audio',t/'audio')
        r = subprocess.run(['node',str(t/'v.mjs'),'--dir',tmp,'--allow-schema4'],capture_output=True,text=True); out = (f'exit {r.returncode}\n'+r.stdout+r.stderr).encode()
        require(out == (D/('validator-'+name+'.log')).read_bytes() and sha(D/('validator-'+name+'.log')) == e['validation'][name]['sha256'] and r.returncode == 1, 'validator '+name)
print('OK: source/receipt, 12 staff, 12 normal, reversible scene/sidecar, old audio and failing validator')
