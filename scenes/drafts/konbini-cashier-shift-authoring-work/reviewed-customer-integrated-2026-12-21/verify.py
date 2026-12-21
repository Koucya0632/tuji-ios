#!/usr/bin/env python3
"""Read-only validation; historical fallback never implies current scene approval."""
from pathlib import Path
import hashlib,json,copy,tempfile,subprocess,shutil
D=Path(__file__).resolve().parent; P=D.parent; ROOT=D.parents[3]
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def req(ok,why):
 if not ok:raise ValueError(why)
e=json.loads((D/'evidence.json').read_text())
for file,key in [('scene-before.json','before_scene_sha256'),('scene-after.json','after_scene_sha256'),('sidecar-before.json','before_sidecar_sha256'),('readme-before.md','before_readme_sha256')]:req(sha(D/file)==e[key],file)
req(sha(ROOT/e['source_candidate_path'])==e['source_candidate_sha256'],'candidate');req(sha(ROOT/e['source_role_evidence_path'])==e['source_role_evidence_sha256'],'role evidence');req(sha(P/'audio-evidence.json')==e['audio_evidence_sha256'],'audio evidence');req(sha(ROOT/e['receipt_path'])==e['receipt_sha256'],'receipt');req(sha(ROOT/e['version_map_path'])==e['version_map_sha256'],'version map')
current=P/'scene-working.json';selected=current if sha(current)==e['after_scene_sha256'] else D/'scene-after.json';print('checking current scene' if selected==current else 'current scene differs; verifying archived historical scene only')
after=json.loads(selected.read_text());before=json.loads((D/'scene-before.json').read_text());candidate=json.loads((ROOT/e['source_candidate_path']).read_text());candidate['schemaVersion']=4;req(after==candidate,'candidate mismatch');side=json.loads((D/'sidecar-before.json').read_text()); audio=json.loads((P/'audio-evidence.json').read_text());rev=copy.deepcopy(after);rev['schemaVersion']=before['schemaVersion'];req(len(e['changes'])==18,'role count')
for x in e['changes']:
 q=next(q for q in rev['questions'] if q['id']==x['question_id']);p=next(z for z in q['phrasings'] if z['id']==x['phrasing_id']);obj=side
 for part in x['candidate_pointer'].strip('/').split('/'):obj=obj[int(part)] if isinstance(obj,list) else obj[part]
 clip=audio['clips'][int(x['audio_evidence_pointer'].split('/')[-1])]
 req(p.pop('speaker')=='customer'==obj['speaker']==clip['source_speaker']==x['source_speaker'],'speaker');req(p['text']==x['text']==obj['text']==clip['text'] and p['voice']==x['voice']==obj['voice']==clip['voice'],'text/voice');req(sha(P/'audio'/p['audio'])==x['audio_sha256']==clip['source']['sha256'],'audio')
req(rev==before,'reverse scene'); req(after['revision']==before['revision'],'revision')
for name,h in e['all_prior_audio_sha256'].items():req(sha(P/'audio'/name)==h,'old audio '+name)
now=json.loads((P/'review-sidecar.json').read_text());binding=now.pop('reviewed_customer_integrated_2026_12_21');req(now==side,'old sidecar');req(binding['evidence_sha256']==sha(D/'evidence.json') and binding['current_scene_sha256']==e['after_scene_sha256'],'new binding')
v=D/'validator-e2272e6.mjs';req(sha(v)==e['validator_sha256'],'validator')
for label,source in [('before',D/'scene-before.json'),('after',selected)]:
 with tempfile.TemporaryDirectory() as tmp:
  t=Path(tmp);shutil.copyfile(source,t/'konbini-cashier-shift.json');shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(v),'--dir',tmp,'--allow-schema4'],capture_output=True,text=True);out=(f'exit {r.returncode}\n'+r.stdout+r.stderr).encode();req(out==(D/f'validator-{label}.log').read_bytes() and sha(D/f'validator-{label}.log')==e['validator'][label]['sha256'] and r.returncode==1,'validator '+label)
print('OK: 18 source roles, reverse scene/sidecar, 24 prior audio, historical receipt scope, validator remains failing')
