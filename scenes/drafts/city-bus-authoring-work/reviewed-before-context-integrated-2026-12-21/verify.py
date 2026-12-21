# Check fixed content integration without playing or decoding audio.
import copy,hashlib,json,shutil,subprocess,tempfile
from pathlib import Path
D=Path(__file__).resolve().parent;P=D.parent
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def req(ok,why):
 if not ok:raise ValueError(why)
e=json.loads((D/'evidence.json').read_text());req(sha(D/'scene-before.json')==e['before_scene_sha256'] and sha(D/'scene-after.json')==e['after_scene_sha256'] and sha(D/'sidecar-before.json')==e['before_sidecar_sha256'],'history pins');req(sha(P/'accepted-question-review-original.json')==e['receipt_sha256'],'receipt');req(sha(P/'reviewed-driver-announcement-integrated-2026-12-21/evidence.json')==e['source_role_evidence_sha256'],'prior roles');receipts=json.loads((P/'accepted-question-review-original.json').read_text())['entries'];side=json.loads((D/'sidecar-before.json').read_text());selected=P/'scene-working.json'
if sha(selected)!=e['after_scene_sha256']:print('historical scene only; current not verified');selected=D/'scene-after.json'
else:print('checking current scene')
a=json.loads(selected.read_text());b=json.loads((D/'scene-before.json').read_text());rev=copy.deepcopy(a);req(len(e['rows'])==3,'count')
for row in e['rows']:
 q=next(x for x in rev['questions'] if x['id']==row['question_id']);s=next(x for x in side['questions'] if x['id']==q['id']);req(row['receipt'] in receipts and row['receipt']==s['receipt'] and row['receipt']['status']=='可採用' and row['receipt']['source_version']==row['source_version'] and row['receipt']['version_sha256']==row['question_version'],'receipt');req(q.pop('beforeQuestion')==row['context']==q['goal']==s['context']==s['candidate_reviewed_context']['before'] and q['choices']==row['choices'],'context')
req(rev==b and a['schemaVersion']==4 and a['revision']==b['revision'],'reverse')
for n,h in e['audio_sha256'].items():req(sha(P/'audio'/n)==h,'audio '+n)
current_side=P/'review-sidecar.json'; current_data=json.loads(current_side.read_text())
if 'reviewed_next_stop_after_resolution_2026_12_21' in current_data:
 archived=P/'reviewed-next-stop-after-resolution-2026-12-21/sidecar-before.json';req(sha(archived)=='2ff8583f1152e4ab66fb21b76f96e219901ea2282a97759789806c2df5985af2','later historical sidecar pin');s=json.loads(archived.read_text());print('checking archived historical sidecar only')
else:s=current_data
binding=s.pop('reviewed_before_context_integrated_2026_12_21');req(s==side and binding['evidence_sha256']==sha(D/'evidence.json'),'sidecar');req(sha(D/'validator-a2f8c9b.mjs')==e['validator_sha256'],'validator')
for label,path in [('before',D/'scene-before.json'),('after',selected)]:
 with tempfile.TemporaryDirectory() as tmp:
  t=Path(tmp);shutil.copyfile(path,t/'city-bus.json');shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(D/'validator-a2f8c9b.mjs'),'--dir',tmp,'--allow-schema4'],capture_output=True,text=True);out=(f'exit {r.returncode}\n'+r.stdout+r.stderr).encode();req(out==(D/f'validator-{label}.log').read_bytes() and sha(D/f'validator-{label}.log')==e['validator_results'][label]['sha256'],'validator '+label)
print('OK: three accepted context records, reversible scene/sidecar, 23 original audio bytes; validator still failing')
