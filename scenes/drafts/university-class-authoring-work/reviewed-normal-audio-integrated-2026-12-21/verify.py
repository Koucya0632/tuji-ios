# -*- coding: utf-8 -*-
"""Read-only check of this fixed scene; a later main is not automatically reviewed."""
from pathlib import Path
import hashlib,json,copy,tempfile,subprocess,shutil
D=Path(__file__).resolve().parent;P=D.parent;ROOT=D.parents[3]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def req(ok,why):
 if not ok:raise ValueError(why)
e=json.loads((D/'evidence.json').read_text())
for n,k in [('scene-before.json','before_scene_sha256'),('scene-after.json','after_scene_sha256'),('sidecar-before.json','before_sidecar_sha256'),('readme-before.md','before_readme_sha256')]:req(sha(D/n)==e[k],n)
for name,digest in e['source_files_sha256'].items():req(sha(D/name)==digest,'source '+name)
req(sha(ROOT/e['receipt_path'])==e['receipt_sha256'] and sha(P/'audio-evidence.json')==e['audio_evidence_sha256'],'receipt/audio evidence')
current=P/'scene-working.json';chosen=current if sha(current)==e['after_scene_sha256'] else D/'scene-after.json';print('checking current scene' if chosen==current else 'current scene differs; checking archived historical scene only')
a=json.loads(chosen.read_text());b=json.loads((D/'scene-before.json').read_text());side=json.loads((D/'sidecar-before.json').read_text());receipts=json.loads((ROOT/e['receipt_path']).read_text())['entries'];m=json.loads((D/'manifest.json').read_text());rev=copy.deepcopy(a);req(len(e['changes'])==12,'count')
for row in e['changes']:
 q=next(q for q in rev['questions'] if q['id']==row['question_id']);z=next(z for z in q['phrasings'] if z['id']==row['phrasing_id']);s=next(x for x in side['questions'] if x['id']==q['id']);j=next(x for x in m['jobs'] if x['id']==row['manifest_job_id']);req(s['receipt']==row['receipt'] and row['receipt'] in receipts and row['receipt']['status']=='可採用','receipt');req(z.pop('speed')=='normal' and z.pop('ambience') is False,'metadata');req(z['text']==row['text']==j['text'] and z['voice']==row['voice']==j['voice'] and sha(P/'audio'/z['audio'])==row['audio_sha256']==j['sha256'],'line');req(j['role'] in ('p1','p2') and 'speed' not in j and 'bed_file' not in j,'manifest normal')
req(rev==b and a['revision']==b['revision'] and a['schemaVersion']==b['schemaVersion']==4,'reversal');req(len(e['all_prior_audio_sha256'])==42,'audio count')
for name,digest in e['all_prior_audio_sha256'].items():req(sha(P/'audio'/name)==digest,'audio '+name)
now=json.loads((P/'review-sidecar.json').read_text())
if 'reviewed_teacher_integrated_2026_12_21' in now:
 newer=now.pop('reviewed_teacher_integrated_2026_12_21');new_dir=P/'reviewed-teacher-integrated-2026-12-21'
 req(sha(new_dir/'sidecar-before.json')=='95e709af05232b12363f82f3b99866f075654f88414ba89dbddc98a665fca4eb' and json.loads((new_dir/'sidecar-before.json').read_text())==now,'historical sidecar pin')
 req(newer['evidence_sha256']==sha(new_dir/'evidence.json'),'new integration evidence pin')
record=now.pop('reviewed_normal_audio_2026_12_21');req(now==side and record['evidence_sha256']==sha(D/'evidence.json') and record['current_scene_sha256']==e['after_scene_sha256'],'sidecar')
for label,path in [('before',D/'scene-before.json'),('after',chosen)]:
 with tempfile.TemporaryDirectory() as tmp:
  t=Path(tmp);shutil.copyfile(path,t/'university-class.json');shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(D/'validator-e2272e6.mjs'),'--dir',tmp,'--allow-schema4'],capture_output=True,text=True);out=(f'exit {r.returncode}\n'+r.stdout+r.stderr).encode();req(r.returncode==1 and out==(D/f'validator-{label}.log').read_bytes() and sha(D/f'validator-{label}.log')==e['validator'][label]['sha256'],'validator '+label)
print('OK: 12 normal metadata, source/receipt/42 audio/reversal; validator remains failing')
