# coding: utf-8
import copy, hashlib, json, shutil, subprocess, tempfile
from pathlib import Path
D = Path(__file__).resolve().parent
P = D.parent
ROOT = D.parents[3]
def sha(path): return hashlib.sha256(path.read_bytes()).hexdigest()
def need(condition, message):
    if not condition: raise ValueError(message)
e = json.loads((D / 'evidence.json').read_text())
for file, key in [('scene-before.json','before_scene_sha256'), ('scene-after.json','after_scene_sha256'), ('sidecar-before.json','sidecar_before_sha256'), ('readme-before.md','readme_before_sha256'), ('scene-intermediate.json','intermediate_scene_sha256'), ('evidence-before-protection.json','pre_protection_evidence_sha256')]:
    need(sha(D / file) == e[key], file)
need(sha(P / 'scene-working.json') == e['after_scene_sha256'], 'current scene changed')
need(sha(P / 'review-sidecar.json') == e['sidecar_before_sha256'], 'sidecar changed')
need(sha(ROOT / e['receipt']) == e['receipt_sha256'], 'receipt hash')
side = json.loads((D / 'sidecar-before.json').read_text())
source = next(x for x in side['questions'] if x['id'] == e['question_id'])
need(source['receipt'] == e['receipt_item'] and source['receipt'] in json.loads((ROOT / e['receipt']).read_text())['entries'] and source['receipt']['status'] == '可採用', 'receipt version')
before = json.loads((D / 'scene-before.json').read_text()); after = json.loads((D / 'scene-after.json').read_text())
old = next(x for x in before['questions'] if x['id'] == e['question_id']); new = next(x for x in after['questions'] if x['id'] == e['question_id'])
context = source['candidate_question']['reviewedContext']['before']
need(new['beforeQuestion'] == old['goal'] == {k: context[k] for k in ('zh-Hant','zh-Hans')}, 'same-version context')
need([p['text'] for p in old['phrasings']] == [p['text'] for p in source['candidate_question']['phrasings']], 'same-version questions')
need(old['response']['text'] == source['candidate_question']['response']['text'], 'same-version response')
need(new.get('wordIds') == old.get('wordIds') == ['roster'] and new.get('wordReveal') == 'afterResolution', 'roster protection')
need([x['text'] for x in old['phrasings']] == ['The roster is in the app.', 'You can find the roster in the app.', 'Check the app for the roster.'], 'question word usage')
correct = [choice for choice in old['choices'] if choice['correct']]
need(len(correct) == 1 and correct[0]['text'] == {'zh-Hant':'在 app 查看班表','zh-Hans':'在 app 查看排班表'}, 'unique correct choice')
need(sha(ROOT / e['atlas_snapshot']) == e['atlas_snapshot_sha256'], 'atlas snapshot')
atlas = json.loads((ROOT / e['atlas_snapshot']).read_text())
need(len(atlas['words']) == atlas['total'] == 1469 and [word for word in atlas['words'] if word['id'] == 'roster'] == [e['atlas_row']] and e['atlas_row']['word'] == 'roster' and e['atlas_row']['chinese'] == '班表', 'atlas row')
reverse = copy.deepcopy(after)
item = next(x for x in reverse['questions'] if x['id'] == e['question_id'])
need(item.pop('wordReveal') == 'afterResolution', 'protection reversal')
need(reverse == json.loads((D / 'scene-intermediate.json').read_text()), 'intermediate restoration')
need(item.pop('beforeQuestion') == old['goal'], 'context reversal')
need(reverse == before, 'unexpected scene changes')
need(len(e['audio_files']) == 41, 'audio count')
for file, digest in e['audio_files'].items(): need(sha(P / 'audio' / file) == digest, 'audio ' + file)
validator = P / e['validator']
need(sha(validator) == e['validator_sha256'] == '7e6ca4fabc3755f9fea4e2da6260b2204a419981107de09a2b1079681050e805', 'validator pin')
for label in ('before','after'):
    with tempfile.TemporaryDirectory() as td:
        t = Path(td); shutil.copyfile(D / f'scene-{label}.json', t / 'au-first-shift.json'); shutil.copytree(P / 'audio', t / 'audio')
        proc = subprocess.run(['node',str(validator),'--dir',str(t),'--allow-schema4'],capture_output=True,text=True)
        output = (f'exit {proc.returncode}\n' + (proc.stdout + proc.stderr).replace(str(t),'<isolated>')).encode()
        need(proc.returncode == e['validator_results'][label]['exit'] == 1 and hashlib.sha256(output).hexdigest() == e['validator_results'][label]['sha256'] and output == (D / f'validator-{label}.log').read_bytes(), 'validator ' + label)
print('OK: current roster context, same-version receipt, exact reversal and 41 unchanged audio bytes; validator still fails')
