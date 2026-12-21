#!/usr/bin/env python3
"""Verify fixed source text, authoring delta and audio bytes; no playback."""
import copy
import hashlib
import json
import re
import shutil
import subprocess
import tempfile
from pathlib import Path

H = Path(__file__).resolve().parent
P = H.parent
R = H.parents[3]

def need(ok, why):
    if not ok:
        raise ValueError(why)

def sha(p):
    return hashlib.sha256(p.read_bytes()).hexdigest()

def read(p):
    return json.loads(p.read_text())

e = read(H / 'evidence.json')
for path, digest in [(H / 'scene-before.json', e['before_sha256']), (P / 'scene-working.json', e['after_sha256']),
                     (H / 'sidecar-before.json', e['sidecar_before_sha256']), (P / 'review-sidecar.json', e['sidecar_after_sha256']),
                     (P / 'supermarket-30-accepted-original.json', e['original_receipt_sha256']),
                     (R / 'scenes/drafts/supermarket-mobile-chat-decision-2026-12-18.json', e['mobile_decision_sha256'])]:
    need(sha(path) == digest, str(path))
for name, digest in e['sources'].items():
    need(sha(H / name) == digest, name)
contract = read(H / 'contract.json')
fixture = read(H / 'fixture.json')
receipt = read(P / 'supermarket-30-accepted-original.json')
decision = read(R / 'scenes/drafts/supermarket-mobile-chat-decision-2026-12-18.json')
need(len(receipt['records']) == 30 and all(x['status'] == 'accept' and x['version_sha256'] == contract['source_version'] for x in receipt['records']), '30 receipt')
expected_receipt = {(qid, variant, locale) for qid in e['question_ids'] for variant in (1, 2, 3) for locale in ('zh-Hant', 'zh-Hans')}
need({(x['question_id'], x['variant'], x['locale']) for x in receipt['records']} == expected_receipt, '30 unique versions')
need(len(decision['items']) == 44 and decision['decision'] == 'candidate_approved', '44 decision')
expected_mobile = {f'mobile-{platform}-{qid.rsplit(".", 1)[1]}-p{variant}-{locale}'
                   for qid in e['question_ids'] for variant in (2, 3)
                   for platform in ('ios', 'android') for locale in ('hant', 'hans')}
expected_mobile |= {f'payment-mobile-{platform}-{locale}' for platform in ('ios', 'android') for locale in ('hant', 'hans')}
need({x['id'] for x in decision['items']} == expected_mobile, '44 unique versions')
assets = read(H / 'mobile-assets.json')['screenshots']
payment = (H / 'payment-page.html').read_text()
for entry in decision['items']:
    meta = entry['candidate_metadata']
    if entry['id'].startswith('mobile-'):
        need(meta['source_sha256'] == sha(H / 'mobile-page.html') and meta['assets_sha256'] == sha(H / 'mobile-assets.json'), 'mobile page')
        key = entry['id'][len('mobile-'):]
        for phase in ('before', 'after'):
            need(assets[key + '-' + phase] == meta[phase + '_sha256'], 'screenshot metadata')
    elif entry['id'].startswith('payment-mobile-'):
        need(meta['source_sha256'] == sha(H / 'payment-page.html'), 'payment page')
        for phase in ('before', 'after'):
            need(meta[phase + '_sha256'] in payment, 'payment screenshot metadata')
    else:
        raise ValueError('unexpected decision id')
before = read(H / 'scene-before.json')
after = read(P / 'scene-working.json')
side = read(P / 'review-sidecar.json')
side_old = read(H / 'sidecar-before.json')
need(side.pop('reviewed_mobile_screen_integration_2026_12_22')['scene_after_sha256'] == e['after_sha256'] and side == side_old, 'sidecar reverse')
reverse = copy.deepcopy(after)
need(reverse.pop('schemaVersion') == 4, 'schema')
reverse['schemaVersion'] = 3
for q in after['questions'][:5]:
    fq = next(x for x in fixture['questions'] if x['id'] == q['id'])
    need(q['beforeQuestion'] == fq['reviewedContext']['before'] and q['response'] == {'action': fq['reviewedContext']['after']}, 'context')
    need(all(q[k] == fq[k] for k in ('id', 'kind', 'goal', 'choices', 'explanation')), 'question fields')
    for index, phrasing in enumerate(q['phrasings'], 1):
        rs = [x for x in contract['entries'] if x['question_id'] == q['id'] and x['variant'] == index]
        need(len(rs) == 2 and {x['locale'] for x in rs} == {'zh-Hant', 'zh-Hans'}, 'contract locales')
        order = [rs[0]['position_to_choice_id'][x] for x in 'ABC']
        need(all([x['position_to_choice_id'][z] for z in 'ABC'] == order and x['prompt'] == phrasing['screen']['heading'] and
                 x['choices'] == {c['id']: c['text'][x['locale']] for c in q['choices']} and
                 x['after_correct_case'] + '\n' + x['after_correct_example'] == q['response']['action'][x['locale']] for x in rs), 'contract rows')
        source = fq['phrasings'][index - 1]
        need(phrasing == {**{k:source[k] for k in ('id','role','speaker','speed','ambience')},
                          'screen':{'heading':source['screen']['heading'],'interaction':'read-only','buttons':[],'choiceOrder':order}}, 'phrasing')
    old = next(x for x in reverse['questions'] if x['id'] == q['id'])
    old['phrasings'] = []
    old.pop('beforeQuestion')
    old['response'] = {'text': ''}
need(reverse == before, 'scene reverse')
need({x.name for x in (P / 'audio').iterdir() if x.is_file()} == set(e['audio_sha256']), 'audio inventory')
for name, digest in e['audio_sha256'].items():
    need(sha(P / 'audio' / name) == digest, 'audio ' + name)
for label, scene in [('before', before), ('after', after)]:
    with tempfile.TemporaryDirectory() as td:
        t = Path(td)
        (t / 'au-supermarket-self-checkout.json').write_text(json.dumps(scene, ensure_ascii=False, indent=2) + '\n')
        shutil.copytree(P / 'audio', t / 'audio')
        result = subprocess.run(['node', str(H / 'validator.mjs'), '--dir', td, '--allow-schema4'], capture_output=True, text=True)
        need(result.returncode == e['validator_' + label + '_exit'] == 1, 'validator exit')
        need((result.stdout + result.stderr).replace(td, '<isolated>') == (H / ('validator-' + label + '.log')).read_text(), 'validator log')
print('OK: 30 receipt, 44 source metadata, 15 rows, reverse, audio bytes and validator failures; images not rechecked')
