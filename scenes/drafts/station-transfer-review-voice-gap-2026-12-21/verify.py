#!/usr/bin/env python3
"""Check fixed bytes, text, and scoped decisions without audio playback or decoding."""
import hashlib,json
from pathlib import Path
HERE=Path(__file__).resolve().parent; ROOT=HERE.parents[2]; e=json.loads((HERE/'jobs-evidence.json').read_text());p=ROOT/'scenes/drafts/station-transfer-authoring-work'
def sha(f):return hashlib.sha256(f.read_bytes()).hexdigest()
def need(ok,why):
 if not ok: raise ValueError(why)
for name,expected in e['source_sha256'].items(): need(sha(ROOT/name)==expected,'source '+name)
scene=json.loads((p/'scene-working.json').read_text());need(len(e['current_all_audio_sha256'])==29,'audio count')
for name,expected in e['current_all_audio_sha256'].items():need(sha(p/'audio'/name)==expected,'audio '+name)
need(len(e['accepted_dry_p3'])==5 and len(e['new_jobs'])==2,'scope')
receipt=json.loads((ROOT/'scenes/drafts/voice-review-receipt-2026-12-18.json').read_text())
for row in e['accepted_dry_p3']:
 q=next(x for x in scene['questions'] if x['id']==row['question_id']);phr=q['phrasings'][2];need(phr['text']==row['text'] and phr['voice']==row['current_voice'],'phrase');need(sha(ROOT/row['candidate_audio'])==row['candidate_sha256'] and (ROOT/row['candidate_audio']).stat().st_size==row['candidate_bytes'],'dry');need(sha(ROOT/row['candidate_manifest'])==row['candidate_manifest_sha256'] and row['requested_rate']==1.25,'manifest');need(any(x==row['receipt_entry'] and x['choice']=='accept' for x in receipt['items']),'receipt')
for row in e['new_jobs']:
 q=next(x for x in scene['questions'] if x['id']==row['question_id']);phr=q['phrasings'][row['phrasing_index']];need(phr['text']==row['text'] and phr['id']==row['current_id'] and sha(p/'audio'/row['old_audio'])==row['old_audio_sha256'],'job source');need(row['requested_rate']==(1 if row['phrasing_index']==1 else 1.25),'rate')
print('ok: 29 original audio bytes, five accepted dry candidates, two ungenerated jobs')
