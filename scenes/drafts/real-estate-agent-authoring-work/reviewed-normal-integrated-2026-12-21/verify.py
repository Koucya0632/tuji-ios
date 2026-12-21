# Verify fixed authoring integration only; never decode or play audio.
import copy,hashlib,json,shutil,subprocess,tempfile
from pathlib import Path
D=Path(__file__).resolve().parent;P=D.parent;ROOT=D.parents[3]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def req(ok,why):
 if not ok:raise ValueError(why)
e=json.loads((D/'evidence.json').read_text())
for n,k in [('scene-before.json','before_scene_sha256'),('scene-after.json','after_scene_sha256'),('sidecar-before.json','before_sidecar_sha256')]:req(sha(D/n)==e[k],n)
for n,h in e['source_files_sha256'].items():req(sha(D/n)==h,n)
req(sha(P/'audio-evidence.json')==e['audio_evidence_sha256'],'audio evidence');req(sha(ROOT/e['receipt_path'])==e['receipt_sha256'],'receipt pin');receipts=json.loads((ROOT/e['receipt_path']).read_text())['entries'];m=json.loads((D/'media-manifest.json').read_text());fees=json.loads((D/'fees-manifest.json').read_text())
selected=P/'scene-working.json'
if sha(selected)!=e['after_scene_sha256']:print('historical scene only; current not verified');selected=D/'scene-after.json'
else:print('checking current scene')
a=json.loads(selected.read_text());b=json.loads((D/'scene-before.json').read_text());rev=copy.deepcopy(a);side=json.loads((D/'sidecar-before.json').read_text());req(len(e['rows'])==14,'count')
for row in e['rows']:
 q=next(q for q in rev['questions'] if q['id']==row['question_id']);z=next(z for z in q['phrasings'] if z['id']==row['phrasing_id']);sq=next(x for x in side['questions'] if x['id']==q['id']);req(sq['receipt']==row['question_receipt'] and row['question_receipt'] in receipts and row['question_receipt']['status']=='可採用','receipt');req(z['text']==row['text'] and z['voice']==row['voice'] and sha(P/'audio'/z['audio'])==row['audio_sha256'],'line');req(z.pop('speed')=='normal' and z.pop('ambience') is False,'metadata');j=row['source_record']
 if row['source']=='student-media':req(j in m['jobs'] and j['text']==row['text'] and j['voice']==row['voice'] and j['sha256']==row['audio_sha256'] and j['role'] in ('p1','p2') and 'speed' not in j and 'bed_file' not in j,'media')
 else:req(row['source']=='fees-candidate' and j in fees['audio'] and j['text']==row['text'] and j['voice']==row['voice'] and j['sha256']==row['audio_sha256'] and j['role'] in ('p1','p2') and 'bed' not in j and 'atempo' not in j,'fees')
req(rev==b and a['schemaVersion']==b['schemaVersion']==3 and a['revision']==b['revision'],'reverse')
for n,h in e['audio_sha256'].items():req(sha(P/'audio'/n)==h,'audio '+n)
s=json.loads((P/'review-sidecar.json').read_text());binding=s.pop('reviewed_normal_integrated_2026_12_21');req(s==side and binding['evidence_sha256']==sha(D/'evidence.json'),'sidecar');req(sha(D/'validator-a2f8c9b.mjs')==e['validator_sha256'],'validator')
for label,path in [('before',D/'scene-before.json'),('after',selected)]:
 with tempfile.TemporaryDirectory() as tmp:
  t=Path(tmp);shutil.copyfile(path,t/'real-estate-agent.json');shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(D/'validator-a2f8c9b.mjs'),'--dir',tmp,'--allow-schema4'],capture_output=True,text=True);out=(f'exit {r.returncode}\n'+r.stdout+r.stderr).encode();req(out==(D/f'validator-{label}.log').read_bytes() and sha(D/f'validator-{label}.log')==e['validator_results'][label]['sha256'],'validator '+label)
print('OK: 14 normal fields, sources/receipts, reversible scene, old sidecar and audio; validator remains failing')
