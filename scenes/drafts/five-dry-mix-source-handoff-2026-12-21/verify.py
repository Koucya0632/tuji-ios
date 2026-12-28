#!/usr/bin/env python3
"""Verify text sources and audio byte hashes; no playback, decoding, or mixing."""
import hashlib, json
from pathlib import Path
HERE=Path(__file__).resolve().parent; ROOT=HERE.parents[2]
def h(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def need(ok,msg):
    if not ok: raise ValueError(msg)
e=json.loads((HERE/'manifest.json').read_text())
for name,sha in e['references'].items():need(h(ROOT/name)==sha,'reference '+name)
for name,entry in e['copied_sources'].items():need(h(HERE/name)==entry['sha256'],'source '+name)
need(len(e['items'])==6 and sum(bool(x['requires_mix']) for x in e['items'])==5,'scope')
for x in e['items']:
    path=ROOT/x['path_from_worktree'];need(h(path)==x['audio_sha256'] and path.stat().st_size==x['audio_bytes'],'dry '+x['id']);need(x['requested_rate']==(1.25 if x['requires_mix'] else 1.0),'rate '+x['id'])
    if x['receipt_set']=='five-rewrite-dry-review-v1':
        rd=ROOT/'scenes/drafts/five-rewrite-dry-review-2026-12-20/manifest.json'; rp=ROOT/'scenes/drafts/user-dry-audio-receipts-2026-12-21/five-dry-review-2026-12-20.json'; jp=ROOT/'scenes/drafts/five-rewrite-tts-dry-prep-2026-12-20/jobs.json'; jl=jp.parent/'results/journal.jsonl'
    else:
        need(x['receipt_set']=='interview-oral-dry-review-v1','receipt set'); rd=ROOT/'scenes/drafts/jp-interview-oral-dry-review-2026-12-20/manifest.json';rp=ROOT/'scenes/drafts/user-dry-audio-receipts-2026-12-21/interview-oral-dry-review-2026-12-20.json';jp=ROOT/'scenes/drafts/jp-interview-oral-tts-prep-2026-12-20/jobs.json';jl=jp.parent/'results/journal.jsonl'
    receipt=json.loads(rp.read_text());review=json.loads(rd.read_text());need(receipt['manifest_sha256']==h(rd),'review manifest'); old=next(z for z in review['items'] if z['id']==x['id']); decision=next(z for z in receipt['items'] if z['id']==x['id']); job=next(z for z in json.loads(jp.read_text())['jobs'] if z['draft_id']==x['id']);success=next(z for z in map(json.loads,jl.read_text().splitlines()) if z.get('draft_id')==x['id'] and z['status']=='success');need(decision['decision']=='pass' and all(x[k]==old[k]==decision[k] for k in ('text','source_sha256','audio_sha256','requested_rate')) and job['text']==x['text'] and job['source_sha256']==x['source_sha256'] and job['requested_rate']==x['requested_rate'] and success['sha256']==x['audio_sha256'] and success['requested_rate']==x['requested_rate'],'binding '+x['id'])
need(h(ROOT/e['historical_beds']['move-wav-historical']['portable_evidence'])==e['historical_beds']['move-wav-historical']['portable_evidence_sha256'],'historic clinic evidence')
manifest=json.loads((HERE/'onboarding-nine-manifest.json').read_text());need(not any(x['id']=='au-onboarding-paperwork.super.p3' for x in manifest['entries']),'super exclusion')
print('ok: five pending p3 plus integrated p2, dry bytes, separate receipts and historical text sources; no audio played or decoded')
