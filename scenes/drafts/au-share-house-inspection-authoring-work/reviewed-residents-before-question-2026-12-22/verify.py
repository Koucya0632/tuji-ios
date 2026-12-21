#!/usr/bin/env python3
"""Check the fixed A-context handoff, reversible change and audio bytes without playback."""
import copy
import hashlib
import json
import shutil
import subprocess
import tempfile
from pathlib import Path

H = Path(__file__).resolve().parent
P = H.parent

def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def need(ok, why):
    if not ok: raise ValueError(why)
def read(p): return json.loads(p.read_text())

e = read(H/'evidence.json')
for path, key in [(H/'scene-before.json','before_sha256'), (P/'scene-working.json','after_sha256'),
                  (H/'sidecar-before.json','sidecar_before_sha256'), (P/'review-sidecar.json','sidecar_after_sha256'),
                  (P/'scene-working-before-p3-student-mix-2026-12-18.json','source_scene_sha256'),
                  (P/'residents-a-evidence-v2-2026-12-18.json','source_evidence_sha256'), (H/'validator.mjs','validator_sha256')]:
    need(sha(path) == e[key], str(path))
source = read(P/'residents-a-evidence-v2-2026-12-18.json')
need(source['after_scene_sha256'] == e['source_scene_sha256'] and source['source_page_sha256'] == e['source_page_sha256'], 'source version')
history = read(P/'scene-working-before-p3-student-mix-2026-12-18.json')
oldq = next(q for q in history['questions'] if q['id'] == e['question_id'])
before = read(H/'scene-before.json')
after = read(P/'scene-working.json')
q = next(q for q in after['questions'] if q['id'] == e['question_id'])
need(q['goal'] == oldq['goal'] == q['beforeQuestion'] == e['goal'], 'exact neutral context')
need(q['choices'] == oldq['choices'] == e['choices'] and q['explanation'] == oldq['explanation'], 'original A choices')
need(all('主租客' in c['text']['zh-Hant'] and '主租客' in c['text']['zh-Hans'] for c in q['choices']), 'shared reference')
need(all(not any(n in q['goal'][language] for n in ('一人','两人','兩人','三人','1','2','3')) for language in ('zh-Hant','zh-Hans')), 'context contains count')
reverse = copy.deepcopy(after)
need(next(x for x in reverse['questions'] if x['id'] == e['question_id']).pop('beforeQuestion') == e['goal'] and reverse == before, 'scene reverse')
side = read(P/'review-sidecar.json')
need(side.pop('residents_before_question_2026_12_22')['scene_after_sha256'] == e['after_sha256'] and side == read(H/'sidecar-before.json'), 'sidecar reverse')
need({x.name for x in (P/'audio').iterdir() if x.is_file()} == set(e['audio_sha256']), 'audio inventory')
for name, digest in e['audio_sha256'].items(): need(sha(P/'audio'/name) == digest, 'audio '+name)
for label, scene in [('before',before),('after',after)]:
    with tempfile.TemporaryDirectory() as td:
        p=Path(td); (p/'au-share-house-inspection.json').write_text(json.dumps(scene,ensure_ascii=False,indent=2)+'\n');shutil.copytree(P/'audio',p/'audio')
        result=subprocess.run(['node',str(H/'validator.mjs'),'--dir',td,'--allow-schema4'],capture_output=True,text=True)
        need(result.returncode == e['validator_'+label+'_exit'] == 1 and (result.stdout+result.stderr).replace(td,'<isolated>') == (H/('validator-'+label+'.log')).read_text(), 'validator '+label)
print('OK: A-context source, neutral shared reference, scene/sidecar reverse and 47 audio bytes; validators still fail')
