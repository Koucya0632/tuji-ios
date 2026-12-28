# coding: utf-8
# Read-only verification; no audio playback or decoding.
import copy, hashlib, json, shutil, subprocess, tempfile
from pathlib import Path
D=Path(__file__).resolve().parent;P=D.parent;ROOT=D.parents[3]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def req(ok,msg):
 if not ok:raise ValueError(msg)
e=json.loads((D/'evidence.json').read_text())
for n,k in [('scene-before.json','scene_before_sha256'),('scene-after.json','scene_after_sha256'),('sidecar-before.json','sidecar_before_sha256'),('readme-before.md','readme_before_sha256'),('public-api-zh-ja-2026-12-21.json','snapshot_sha256'),('validator-806df39.mjs','validator_sha256')]:req(sha(D/n)==e[k],n)
req(sha(D/'sidecar-after.json')=='b3aa53c15e1a308ed0a1933c617cdab83fd59cb45752272307572bc6f4ea3a72','sidecar after')
snap=json.loads((D/'public-api-zh-ja-2026-12-21.json').read_text());req(snap['total']==len(snap['words'])==e['snapshot_total']==1452,'snapshot count');req([x for x in snap['words'] if x['id']=='station']==[e['word_row']] and e['word_row']['word']=='駅' and e['word_row']['targetLanguage']=='ja','snapshot row')
prior=ROOT/e['prior_candidate_path'];req(sha(prior)==e['prior_candidate_sha256'],'prior evidence');prior_data=json.loads(prior.read_text());candidate=prior.parent/'station-transfer.json';req(sha(candidate)==prior_data['candidate_sha256']=='10828020a187bfd35d31624bb596f11d646ecb6b78028a935d901f73000351ad','prior candidate');req(prior_data['word_row']==e['word_row'] and prior_data['question_before']==e['question_before'],'prior evidence content')
receipt=P/'accepted-question-review-original.json';req(sha(receipt)==e['receipt_sha256'] and e['receipt'] in json.loads(receipt.read_text())['entries'] and e['receipt']['status']=='可採用','receipt')
current=P/'scene-working.json';selected=current if sha(current)==e['scene_after_sha256'] else D/'scene-after.json';print('checking current scene' if selected==current else 'checking pinned historical scene only; current scene not verified')
a=json.loads(selected.read_text());b=json.loads((D/'scene-before.json').read_text());r=copy.deepcopy(a);q=next(x for x in r['questions'] if x['id']=='station-transfer.destination');req(q.pop('wordIds')==['station'] and q.pop('wordReveal')=='afterResolution','word binding');r['schemaVersion']=3;req(q==e['question_before'] and r==b and a['revision']==b['revision'] and a['schemaVersion']==4 and a.get('stage') is None,'reverse scene')
old_candidate=json.loads(candidate.read_text());next(x for x in old_candidate['questions'] if x['id']=='station-transfer.destination').pop('wordIds');req(old_candidate==b,'prior candidate reversal')
oldside=json.loads((D/'sidecar-before.json').read_text());sq=next(x for x in oldside['questions'] if x['id']=='station-transfer.destination');req(sq['receipt']==e['receipt'] and sq['source_version']==e['receipt']['source_version'] and sq['version_sha256']==e['receipt']['version_sha256'],'receipt version');req(sq['review_text']['三種問法']==[p['text'] for p in q['phrasings']] and sq['candidate_reviewed_context']['before']==q['goal'],'source text')
sidepath=P/'review-sidecar.json';sidepath=sidepath if sha(sidepath)=='b3aa53c15e1a308ed0a1933c617cdab83fd59cb45752272307572bc6f4ea3a72' else D/'sidecar-after.json';print('checking current sidecar' if sidepath.parent==P else 'checking pinned historical sidecar only; current sidecar not verified');side=json.loads(sidepath.read_text());binding=side.pop('reviewed_destination_after_resolution_2026_12_21');req(side==oldside and binding['evidence_sha256']==sha(D/'evidence.json') and binding['current_scene_sha256']==e['scene_after_sha256'] and binding['historical_scene_sha256']==e['scene_before_sha256'],'sidecar reversal')
req({f.name for f in (P/'audio').iterdir() if f.is_file()}==set(e['audio_sha256']) and len(e['audio_sha256'])==29,'audio set')
for name,digest in e['audio_sha256'].items():req(sha(P/'audio'/name)==digest,'audio '+name)
merge=P/'kore-p2-id-revision-evidence-2026-12-18.json';req(sha(merge)=='bebf5f1fc447e72d7054c261a9c828d4a95884136f3248b377d51fa15fe71efa','Kore merge evidence');merge_data=json.loads(merge.read_text());req(merge_data['after_sha256']==e['scene_before_sha256'] and len(merge_data['entries'])==5,'Kore prior scene')
accept=P/'user-voice-acceptance-binding-2026-12-18.json';req(sha(accept)=='769180b1e75a2b83aae5ba6827bc9dc8fe74d5a55a83c58cce6b66d32c37d56e','voice acceptance pin');accept_data=json.loads(accept.read_text());req(accept_data['status']=='user_accepted_specified_dry_candidates_only','voice acceptance scope')
for item in merge_data['entries']:
 p=next(p for z in a['questions'] for p in z['phrasings'] if p['id']==item['proposed_id']);matches=[z for z in accept_data['items'] if z['id']==item['old_id'] and z['phrasing']=='p2'];req(len(matches)==1 and matches[0]['audio_sha256']==item['accepted_sha256'] and sha(P/'audio'/p['audio'])==item['accepted_sha256'] and p['voice']=='ja-JP-Chirp3-HD-Kore','accepted Kore bytes')
for label,digest in [('before','e7d5669e79190026deb90d0728c17160219155b776abb61e714b4b934648dc9f'),('after','81c676ece131c8d1fc6d51c0e713ccf3751905736a8cba2933f1d3cfe209624f')]:
 with tempfile.TemporaryDirectory() as tmp:
  t=Path(tmp);shutil.copyfile(D/f'scene-{label}.json',t/'station-transfer.json');shutil.copytree(P/'audio',t/'audio');run=subprocess.run(['node',str(D/'validator-806df39.mjs'),'--dir',tmp,'--allow-schema4'],capture_output=True,text=True);out=(f'exit {run.returncode}\n'+run.stdout+run.stderr).encode();req(run.returncode==1 and sha(D/f'validator-{label}.log')==digest and out==(D/f'validator-{label}.log').read_bytes(),'validator '+label)
print('OK: protected station, fixed sources, 29 audio, five accepted Kore, reversible scene/sidecar; validator remains failing')
