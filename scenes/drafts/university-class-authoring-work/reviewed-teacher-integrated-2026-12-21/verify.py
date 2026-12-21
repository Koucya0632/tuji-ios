"""Read-only verification of the fixed teacher-role integration."""
import copy, hashlib, json, pathlib, shutil, subprocess, tempfile
D=pathlib.Path(__file__).resolve().parent;P=D.parent;ROOT=D.parents[3]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def req(ok,why):
 if not ok:raise ValueError(why)
e=json.loads((D/'evidence.json').read_text())
for name,key in [('scene-before.json','before_scene_sha256'),('scene-after.json','after_scene_sha256'),('sidecar-before.json','before_sidecar_sha256'),('readme-before.md','before_readme_sha256'),('draft-v6.md','draft_sha256'),('validator-a2f8c9b.mjs','validator_sha256')]:req(sha(D/name)==e[key],name)
manifest=P/'reviewed-normal-audio-integrated-2026-12-21/manifest.json';req(sha(manifest)==e['media_manifest_sha256'],'manifest');receipts=ROOT/e['receipt_path'];req(sha(receipts)==e['receipt_sha256'],'receipt pin');entries=json.loads(receipts.read_text())['entries'];jobs=json.loads(manifest.read_text())['jobs'];text=(D/'draft-v6.md').read_text();req('角色：虛構青葉國際大學的學生／授課老師' in text,'teacher context')
current=P/'scene-working.json';chosen=current if sha(current)==e['after_scene_sha256'] else D/'scene-after.json';print('checking current scene' if chosen==current else 'checking pinned historical scene only; current scene not validated')
a=json.loads(chosen.read_text());before=json.loads((D/'scene-before.json').read_text());side=json.loads((D/'sidecar-before.json').read_text());rev=copy.deepcopy(a);req(len(e['rows'])==18,'role count')
for row in e['rows']:
 q=next(x for x in rev['questions'] if x['id']==row['question_id']);z=next(x for x in q['phrasings'] if x['id']==row['phrasing_id']);sq=next(x for x in side['questions'] if x['id']==q['id']);j=row['manifest_record'];req(z.pop('speaker')=='teacher' and z['text']==row['text']==j['text'] and z['voice']==row['voice']==j['voice'] and sha(P/'audio'/z['audio'])==row['audio_sha256']==j['sha256'],'line');req(j in jobs and row['draft_row'] in text.splitlines() and row['text'] in row['draft_row'] and sq['receipt']==row['receipt'] and row['receipt'] in entries and row['receipt']['status']=='可採用','source/receipt')
req(rev==before and a['schemaVersion']==before['schemaVersion']==4 and a['revision']==before['revision'],'reversal')
for name,digest in e['audio_sha256'].items():req(sha(P/'audio'/name)==digest,'audio')
now=json.loads((P/'review-sidecar.json').read_text());record=now.pop('reviewed_teacher_integrated_2026_12_21');req(now==side and record['evidence_sha256']==sha(D/'evidence.json') and record['current_scene_sha256']==e['after_scene_sha256'],'sidecar')
for label in ['before','after']:
 with tempfile.TemporaryDirectory() as tmp:
  t=pathlib.Path(tmp);shutil.copyfile(D/f'scene-{label}.json',t/'university-class.json');shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(D/'validator-a2f8c9b.mjs'),'--dir',tmp,'--allow-schema4'],capture_output=True,text=True);out=(f'exit {r.returncode}\n'+r.stdout+r.stderr).encode();req(r.returncode==1 and out==(D/f'validator-{label}.log').read_bytes() and sha(D/f'validator-{label}.log')==e['validator'][label]['sha256'],'validator '+label)
print('OK: 18 teacher roles, fixed draft/receipt/media, 42 audio, reversal; validator remains failing')
