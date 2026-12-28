# coding: utf-8
# Read-only verification; no playback or decoding.
import copy, hashlib, json, shutil, subprocess, tempfile
from pathlib import Path
D=Path(__file__).resolve().parent;P=D.parent;ROOT=D.parents[3]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def req(ok,msg):
 if not ok:raise ValueError(msg)
e=json.loads((D/'evidence.json').read_text())
for n,k in [('scene-before.json','scene_before_sha256'),('scene-after.json','scene_after_sha256'),('sidecar-before.json','sidecar_before_sha256'),('readme-before.md','readme_before_sha256'),('public-api-zh-ja-2026-12-21.json','snapshot_sha256'),('validator-806df39.mjs','validator_sha256')]:req(sha(D/n)==e[k],n)
req(sha(D/'sidecar-after.json')=='38f7931292c549ae34f655cbb61436c0ad056bf670892d17dbe72a905c79bd7d','sidecar after')
snap=json.loads((D/'public-api-zh-ja-2026-12-21.json').read_text());req(snap['total']==len(snap['words'])==e['snapshot_total']==1452,'snapshot count');req([x for x in snap['words'] if x['id']=='health-insurance-eligibility-certificate']==[e['word_row']] and e['word_row']['word']=='資格確認書' and e['word_row']['targetLanguage']=='ja','word row')
role=P/'reviewed-roles-metadata-integrated-2026-12-21/evidence.json';word=P/'wordids-eligibility-evidence-2026-12-18.json';req(sha(role)==e['prior_role_evidence_sha256'] and sha(word)==e['prior_word_evidence_sha256'],'prior evidence pins');req(json.loads(word.read_text())['word_id']=='health-insurance-eligibility-certificate','prior word')
receipt=ROOT/e['receipt_path'];req(sha(receipt)==e['receipt_sha256'] and e['receipt'] in json.loads(receipt.read_text())['entries'] and e['receipt']['status']=='可採用','receipt')
current=P/'scene-working.json';selected=current if sha(current)==e['scene_after_sha256'] else D/'scene-after.json';print('checking current scene' if selected==current else 'checking pinned historical scene only; current scene not verified')
a=json.loads(selected.read_text());b=json.loads((D/'scene-before.json').read_text());r=copy.deepcopy(a);q=next(x for x in r['questions'] if x['id']=='clinic-reception.insurance');req(q.pop('wordReveal')=='afterResolution' and q['wordIds']==['health-insurance-eligibility-certificate'],'protection');r['schemaVersion']=3;req(q==e['question_before'] and r==b and a['revision']==b['revision'] and a['schemaVersion']==4 and a.get('stage') is None,'reverse scene')
req(all('資格確認書' in p['text'] for p in q['phrasings']) and [c['id'] for c in q['choices'] if c['correct']]==['a'] and '資格確認書' in q['choices'][0]['text']['zh-Hant'] and all('資格確認書' not in c['text']['zh-Hant'] for c in q['choices'][1:]),'answer overlap')
oldside=json.loads((D/'sidecar-before.json').read_text());sq=next(x for x in oldside['questions'] if x['id']=='clinic-reception.insurance');req(sq['receipt']==e['receipt'] and sq['source_version']==e['receipt']['source_version'] and sq['version_sha256']==e['receipt']['version_sha256'],'receipt version');req(sq['review_text']['三種問法']=='／'.join(p['text'] for p in q['phrasings']),'reviewed phrasings')
sidepath=P/'review-sidecar.json';sidepath=sidepath if sha(sidepath)=='38f7931292c549ae34f655cbb61436c0ad056bf670892d17dbe72a905c79bd7d' else D/'sidecar-after.json';print('checking current sidecar' if sidepath.parent==P else 'checking pinned historical sidecar only; current sidecar not verified');side=json.loads(sidepath.read_text());binding=side.pop('reviewed_insurance_after_resolution_2026_12_21');req(side==oldside and binding['evidence_sha256']==sha(D/'evidence.json') and binding['current_scene_sha256']==e['scene_after_sha256'] and binding['historical_scene_sha256']==e['scene_before_sha256'],'sidecar reversal')
req({f.name for f in (P/'audio').iterdir() if f.is_file()}==set(e['audio_sha256']) and len(e['audio_sha256'])==56 and e['audio_sha256']==json.loads(role.read_text())['all_prior_audio_sha256'],'audio set')
for name,digest in e['audio_sha256'].items():req(sha(P/'audio'/name)==digest,'audio '+name)
for label,digest in [('before','3f1ee4dba64fd695d0705d731cb20b214d15b757613c5244567c115168d45810'),('after','3b0d9fa4cca564e53b4bdfe540bd5cd6e40c9761e97df0bcbf9133126fe97baf')]:
 with tempfile.TemporaryDirectory() as tmp:
  t=Path(tmp);shutil.copyfile(D/f'scene-{label}.json',t/'clinic-reception.json');shutil.copytree(P/'audio',t/'audio');run=subprocess.run(['node',str(D/'validator-806df39.mjs'),'--dir',tmp,'--allow-schema4'],capture_output=True,text=True);out=(f'exit {run.returncode}\n'+run.stdout+run.stderr).encode();req(run.returncode==1 and sha(D/f'validator-{label}.log')==digest and out==(D/f'validator-{label}.log').read_bytes(),'validator '+label)
print('OK: protected qualification certificate, fixed sources, 56 audio and reversible scene/sidecar; validator remains failing')
