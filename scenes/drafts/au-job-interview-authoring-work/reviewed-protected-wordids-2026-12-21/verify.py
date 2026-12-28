# Verify this candidate only, without playing audio or fetching images.
import copy,hashlib,json,shutil,subprocess,tempfile
from pathlib import Path
D=Path(__file__).resolve().parent;P=D.parent;ROOT=D.parents[3]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def req(ok,why):
 if not ok:raise ValueError(why)
e=json.loads((D/'evidence.json').read_text())
for name,key in [('scene-before.json','before_scene_sha256'),('scene-after.json','after_scene_sha256'),('sidecar-before.json','before_sidecar_sha256')]:req(sha(D/name)==e[key],name)
snapshot=ROOT/e['snapshot_path'];receipt=ROOT/e['receipt_path'];req(sha(snapshot)==e['snapshot_sha256'] and sha(receipt)==e['receipt_sha256'],'source pins');words=json.loads(snapshot.read_text())['words'];receipts=json.loads(receipt.read_text())['entries'];side=json.loads((D/'sidecar-before.json').read_text());selected=P/'scene-working.json'
if sha(selected)!=e['after_scene_sha256']:print('historical scene only; current not verified');selected=D/'scene-after.json'
else:print('checking current scene')
a=json.loads(selected.read_text());b=json.loads((D/'scene-before.json').read_text());reverse=copy.deepcopy(a);req(len(e['rows'])==3,'count')
for row in e['rows']:
 q=next(x for x in reverse['questions'] if x['id']==row['question_id']);s=next(x for x in side['questions'] if x['id']==q['id']);req(row['receipt'] in receipts and row['receipt']==s['receipt'] and row['receipt']['status']=='可採用','receipt');req(row['word_snapshot'] in words and row['word_snapshot']['id']==row['word_id'] and row['word_snapshot']['targetLanguage']=='en','word row');req(q['wordIds']==[row['word_id']] and q.pop('wordReveal')=='afterResolution','protected word');req([x['text'] for x in q['phrasings']]==row['phrasings'] and q['goal']==row['goal'] and q['choices']==row['choices'],'question fields');
 if row['prior_wordIds'] is None:q.pop('wordIds')
 else:q['wordIds']=row['prior_wordIds']
req(reverse==b and a['schemaVersion']==b['schemaVersion']==4 and a['revision']==b['revision'],'reverse')
for n,h in e['audio_sha256'].items():req(sha(P/'audio'/n)==h,'audio '+n)
s=json.loads((P/'review-sidecar.json').read_text());r=s.pop('reviewed_protected_wordids_2026_12_21');req(s==side and r['evidence_sha256']==sha(D/'evidence.json'),'sidecar');req(sha(D/'validator-806df39.mjs')==e['validator_sha256'],'validator')
for label,path in [('before',D/'scene-before.json'),('after',selected)]:
 with tempfile.TemporaryDirectory() as tmp:
  t=Path(tmp);shutil.copyfile(path,t/'au-job-interview.json');shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(D/'validator-806df39.mjs'),'--dir',tmp,'--allow-schema4'],capture_output=True,text=True);out=(f'exit {r.returncode}\n'+r.stdout+r.stderr).encode();req(out==(D/f'validator-{label}.log').read_bytes() and sha(D/f'validator-{label}.log')==e['validator_results'][label]['sha256'],'validator '+label)
print('OK: source rows and receipts, 3 protected questions, reversible scene/sidecar, old audio; validator still failing')
