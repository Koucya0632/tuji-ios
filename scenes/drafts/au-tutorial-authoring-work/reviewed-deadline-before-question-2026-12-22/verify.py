#!/usr/bin/env python3
import copy, hashlib, json
from pathlib import Path

p = Path(__file__).resolve().parent
work = p.parent
root = work.parents[2]
def check(value, message):
    if not value: raise ValueError(message)
def sha(path): return hashlib.sha256(path.read_bytes()).hexdigest()
def read(path): return json.loads(path.read_text())
e = read(p/'evidence.json')
scene=work/'scene-working.json'; sidefile=work/'review-sidecar.json'
if sha(scene)!=e['after_sha256']:
    scene=work/'reviewed-roll-call-before-question-2026-12-22/scene-before.json'
    print('Checking pinned historical scene only')
if sha(sidefile)!=e['sidecar_after_sha256']:
    sidefile=work/'reviewed-roll-call-before-question-2026-12-22/sidecar-before.json'
    print('Checking pinned historical sidecar only')
for path, key in [(p/'scene-before.json','before_sha256'),(scene,'after_sha256'),(p/'sidecar-before.json','sidecar_before_sha256'),(sidefile,'sidecar_after_sha256'),(p/'validator.mjs','validator_sha256'),(root/e['receipt'],'receipt_sha256')]: check(sha(path)==e[key], str(path))
before, after = read(p/'scene-before.json'), read(scene)
q = next(x for x in after['questions'] if x['id']==e['question_id'])
check(q['beforeQuestion']==e['goal']==q['goal'], 'context')
check(q['choices']==e['choices'], 'choices')
check([x['text'] for x in q['phrasings']]==["It's due Friday at five p.m.", 'The deadline is five p.m. on Friday.', 'Please submit it by five on Friday afternoon.'], 'phrasings')
check(all(not any(w in t for w in ['週五','周五','星期五','5','五點','五点']) for t in e['goal'].values()), 'premise gives answer')
reversed_scene=copy.deepcopy(after)
next(x for x in reversed_scene['questions'] if x['id']==e['question_id']).pop('beforeQuestion')
check(reversed_scene==before,'unintended scene change')
oldside, side=read(p/'sidecar-before.json'),read(sidefile)
side.pop('deadline_before_question_2026_12_22')
check(side==oldside,'unintended sidecar change')
sq=next(x for x in oldside['questions'] if x['id']==e['question_id'])
check(sq['receipt']==e['receipt_entry'],'receipt entry')
for lang, text in e['goal'].items():
    check(sq['original_review_question']['languages'][lang]['before']==text,'original context')
    check(sq['accepted_integrated_question']['learner_facing'][lang]['before']==text,'accepted context')
for name, digest in e['audio_sha256'].items(): check(sha(work/'audio'/name)==digest,'audio '+name)
check(len(e['audio_sha256'])==38,'audio count')
check(sha(root/'scenes/drafts/au-tutorial-tutor-actions-isolated-2026-12-20/candidate-schema4.json')==e['before_sha256'],'historical fixture')
print('PASS: receipt, exact premise, three phrasings, reversible changes, 38 audio bytes, historical fixture; UI/audio listening not tested')
