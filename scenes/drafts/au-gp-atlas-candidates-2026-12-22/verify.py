#!/usr/bin/env python3
"""Structural checks only; semantic, IPA and media review remain pending."""
import hashlib
import json
from pathlib import Path

HERE = Path(__file__).resolve().parent

def require(condition, message):
    if not condition:
        raise ValueError(message)

def load(path):
    return json.loads(path.read_text(encoding='utf-8'))

d = load(HERE / 'candidates.json')
expected = {'en': 'e5926dc052dc052c934082f0acb5d6e76e485f8d53c7aab5fee5c544539e134f',
            'ja': '72d288baeed0575f0d4918cec41009c9b97a54b4cab5e04200c22b4919185319'}
for language, digest in expected.items():
    path = HERE / ('snapshot-zh-' + language + '.json')
    require(hashlib.sha256(path.read_bytes()).hexdigest() == digest, 'snapshot ' + language)
    data = load(path)
    require(data['total'] == len(data['words']), 'snapshot count ' + language)

items = d['items']
require(len(items) == 3 and len({x['key'] for x in items}) == 3, 'candidate count')
for item in items:
    require(''.join(x['text'] for x in item['reading_segments']) == item['ja'], item['key'] + ' reading text')
    require(''.join(x['reading'] for x in item['reading_segments']) == item['ja_reading'], item['key'] + ' reading')
    require(len(item['examples']) == 2 and [x['cefr_proposal'] for x in item['examples']] == ['A2', 'B1'], item['key'] + ' examples')
    for example in item['examples']:
        for language in ('en', 'ja'):
            spans = example[language + '_spans']
            require(''.join(x['text'] for x in spans) == example[language], item['key'] + ' span reconstruction')
            clickable = [x for x in spans if x['tappable']]
            require(2 <= len(clickable) <= 8, item['key'] + ' clickable count')
            for span in clickable:
                require(all(span.get('gloss', {}).get(x) for x in ('en', 'ja', 'zh-Hant')), item['key'] + ' gloss')
                require(language != 'ja' or bool(span.get('kana')), item['key'] + ' kana')
print('OK: snapshots, candidate count, readings and span structure; not a semantic or media review')
