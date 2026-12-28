# -*- coding: utf-8 -*-
from pathlib import Path
import hashlib,json,copy,tempfile,subprocess,shutil
D=Path(__file__).resolve().parent;P=D.parent;ROOT=D.parents[3]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def req(ok,why):
 if not ok:raise ValueError(why)
e=json.loads((D/'evidence.json').read_text())
for n,k in [('scene-before.json','before_scene_sha256'),('scene-after.json','after_scene_sha256'),('sidecar-before.json','before_sidecar_sha256'),('readme-before.md','before_readme_sha256')]:req(sha(D/n)==e[k],n)
for n,v in e['source_files_sha256'].items():req(sha(D/n)==v,'source '+n)
req(sha(ROOT/e['receipt_path'])==e['receipt_sha256'] and sha(ROOT/e['voice_receipt_path'])==e['voice_receipt_sha256'] and sha(P/'audio-evidence.json')==e['audio_evidence_sha256'],'source receipt')
current=P/'scene-working.json';selected=current if sha(current)==e['after_scene_sha256'] else D/'scene-after.json';print('checking current scene' if selected==current else 'current scene differs; checking archived historical scene only')
a=json.loads(selected.read_text());b=json.loads((D/'scene-before.json').read_text());side=json.loads((D/'sidecar-before.json').read_text());receipts=json.loads((ROOT/e['receipt_path']).read_text())['entries'];vr=json.loads((ROOT/e['voice_receipt_path']).read_text())['items'];m=json.loads((D/'manifest.json').read_text());km=json.loads((D/'kore-manifest.json').read_text());rev=copy.deepcopy(a);req(sum('speed' in x['added_fields'] for x in e['changes'])==14 and sum('speaker' in x['added_fields'] for x in e['changes'])==6,'counts')
for row in e['changes']:
 q=next(q for q in rev['questions'] if q['id']==row['question_id']);z=next(z for z in q['phrasings'] if z['id']==row['phrasing_id']);s=next(x for x in side['questions'] if x['id']==q['id']);req(s['receipt']==row['question_receipt'] and row['question_receipt'] in receipts and s['receipt']['status']=='可採用','receipt');req(z['text']==row['text'] and z['voice']==row['voice'] and sha(P/'audio'/z['audio'])==row['audio_sha256'],'line');job=row['source_job']
 if row['source']=='accepted_kore':
  req(job in km['records'] and job['text']==z['text'] and job['voice']==z['voice'] and job['sha256']==row['audio_sha256'] and job['requested_rate']==1 and job['ambience']=='none','Kore manifest');req(any(x['question_id']==q['id'] and x['phrasing']=='p2' and x['choice']=='accept' and x['audio_sha256']==row['audio_sha256'] and x['source_sha256']==e['source_files_sha256']['kore-manifest.json'] for x in vr),'Kore receipt')
 else:req(job in m['jobs'] and job['text']==z['text'] and job['voice']==z['voice'] and job['sha256']==row['audio_sha256'],'student manifest')
 if 'speed' in row['added_fields']:
  req(z.pop('speed')=='normal' and z.pop('ambience') is False,'metadata');req(row['source']=='accepted_kore' or (job['role'] in ('p1','p2') and 'speed' not in job and 'bed_file' not in job),'dry metadata')
 if 'speaker' in row['added_fields']:
  req(q['id'] in ('clinic-reception.first-visit','clinic-reception.next') and z.pop('speaker')=='staff' and row['speaker_context']==s['context'] and 'staff member speaks' in s['context']['en'] and '職員' in s['context']['zh-Hant'],'staff context')
req(rev==b and a['revision']==b['revision'] and a['schemaVersion']==b['schemaVersion']==3,'reversal');req(len(e['all_prior_audio_sha256'])==56,'audio count')
for n,v in e['all_prior_audio_sha256'].items():req(sha(P/'audio'/n)==v,'old audio '+n)
now=json.loads((P/'review-sidecar.json').read_text())
if 'reviewed_insurance_after_resolution_2026_12_21' in now:
 archived=P/'reviewed-insurance-after-resolution-2026-12-21/sidecar-before.json';req(sha(archived)=='19ef5c63bcb652d414b20a433739d5f38715eba5a7f59c5e0824070e294d7b44','historical sidecar pin');now=json.loads(archived.read_text());print('checking archived historical sidecar only; current sidecar not verified')
r=now.pop('reviewed_roles_metadata_2026_12_21');req(now==side and r['evidence_sha256']==sha(D/'evidence.json') and r['current_scene_sha256']==e['after_scene_sha256'],'sidecar')
for label,path in [('before',D/'scene-before.json'),('after',selected)]:
 with tempfile.TemporaryDirectory() as tmp:
  t=Path(tmp);shutil.copyfile(path,t/'clinic-reception.json');shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(D/'validator-e2272e6.mjs'),'--dir',tmp,'--allow-schema4'],capture_output=True,text=True);out=(f'exit {r.returncode}\n'+r.stdout+r.stderr).encode();req(r.returncode==1 and out==(D/f'validator-{label}.log').read_bytes() and sha(D/f'validator-{label}.log')==e['validator'][label]['sha256'],'validator '+label)
print('OK: six explicit staff, fourteen normal metadata, sources/receipts/56 audio/reversal; validator remains failing')
