# -*- coding: utf-8 -*-
"""Read-only check of fixed role integration, preserving historical boundaries."""
from pathlib import Path
import hashlib,json,copy,shutil,tempfile,subprocess
D=Path(__file__).resolve().parent;P=D.parent;ROOT=D.parents[3]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def req(ok,why):
 if not ok:raise ValueError(why)
e=json.loads((D/'evidence.json').read_text())
for name,key in [('scene-before.json','before_scene_sha256'),('scene-after.json','after_scene_sha256'),('sidecar-before.json','before_sidecar_sha256'),('readme-before.md','before_readme_sha256')]:req(sha(D/name)==e[key],name)
for name,digest in e['source_files_sha256'].items():req(sha(D/name)==digest,'source '+name)
historical=(D/'readme-before.md').read_text()
misplaced='便利商店以獨立校準整合 v2 和其題級受審交接對照，不混為其他 30 場收件。'
marker='**現行狀態：schema 4 工作稿已加入 21 句來源角色及 14 組語速／音床資料；不可發布，詳見文末整合紀錄。**\n\n**以下兩段為角色合流前的歷史說明。**\n\n'
current_readme=(P/'README.md').read_text()
req(historical.count(misplaced)==1 and current_readme.count(marker)==1 and misplaced not in current_readme, 'README historical correction')
req(current_readme.replace(marker,'',1).startswith(historical.replace(misplaced,'',1)), 'README historical text')
req(sha(ROOT/e['receipt_path'])==e['receipt_sha256'] and sha(P/'audio-evidence.json')==e['audio_evidence_sha256'],'receipt or audio metadata')
current=P/'scene-working.json';chosen=current if sha(current)==e['after_scene_sha256'] else D/'scene-after.json';print('checking current scene' if chosen==current else 'current scene differs; verifying archived historical scene only')
a=json.loads(chosen.read_text());b=json.loads((D/'scene-before.json').read_text());side=json.loads((D/'sidecar-before.json').read_text());r=json.loads((ROOT/e['receipt_path']).read_text())['entries'];draft=json.loads((D/'draft-v4.json').read_text());ds=next(x for x in draft['scenes'] if x['scene_id']=='izakaya-floor-shift');v4=json.loads((D/'audio-draft-v4-manifest.json').read_text());mix=json.loads((D/'fast-mix-v5-manifest.json').read_text());v3=json.loads((D/'audio-draft-v3-manifest.json').read_text());v1=json.loads((D/'audio-draft-v1-manifest.json').read_text());rev=copy.deepcopy(a);rev['schemaVersion']=b['schemaVersion'];req(len(e['changes'])==21 and sum(x['normal_fields_added'] for x in e['changes'])==14,'counts')
for row in e['changes']:
 q=next(q for q in rev['questions'] if q['id']==row['question_id']);z=next(z for z in q['phrasings'] if z['id']==row['phrasing_id']);sq=next(x for x in side['questions'] if x['id']==q['id']);source=sq['review_text'];source=source.get('原題資料',source);raw=next(x for x in ds['questions'] if x['question_id']==q['id']);req(sq['receipt']==row['receipt'] and row['receipt'] in r and row['receipt']['status']=='可採用','receipt');req(raw['speaker']==source['speaker']==row['source_speaker'] and row['speaker']=={'客人':'customer','店長':'manager'}[raw['speaker']],'speaker source');req(z.pop('speaker')==row['speaker'] and z['text']==row['text'] and z['voice']==row['voice'] and sha(P/'audio'/z['audio'])==row['audio_sha256'],'line');j=next(j for j in v4['jobs'] if j['id']==row['v4_job_id']);req(j['question_id']==q['id'] and j['text']==z['text'] and j['voice']==z['voice'] and j['sha256']==row['v4_sha256'],'v4 line');sp=next(x for x in source['prompts'] if x['text']==z['text']);req(sp['audio_sha256']==row['audio_sha256'],'source prompt')
 if row['normal_fields_added']:
  req(z.pop('speed')=='normal' and z.pop('ambience') is False and j['sha256']==row['audio_sha256'] and j['fast'] is False and sp['ambience_required'] is False,'normal metadata');v3j=next(x for x in v3['jobs'] if x['id']==j['id']);v1j=next(x for x in v1['jobs'] if x['id']==j['id']);req(v3j['sha256']==j['source_v3_sha256']==v1j['sha256'] and v1j['postprocess']=='none' and not v1j['fast'],'dry chain')
 else:req(any(x['question_id']==q['id'] and x['text']==z['text'] and x['sha256']==row['audio_sha256'] and x['source_audio_v4_sha256']==j['sha256'] for x in mix['jobs']),'p3 unchanged mix')
req(rev==b and a['revision']==b['revision'],'reverse');req(len(e['all_prior_audio_sha256'])==55,'audio count')
for name,digest in e['all_prior_audio_sha256'].items():req(sha(P/'audio'/name)==digest,'prior audio')
now=json.loads((P/'review-sidecar.json').read_text());rec=now.pop('reviewed_roles_metadata_2026_12_21');req(now==side and rec['evidence_sha256']==sha(D/'evidence.json') and rec['current_scene_sha256']==e['after_scene_sha256'],'sidecar')
for label,path in [('before',D/'scene-before.json'),('after',chosen)]:
 with tempfile.TemporaryDirectory() as tmp:
  t=Path(tmp);shutil.copyfile(path,t/'izakaya-floor-shift.json');shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(D/'validator-e2272e6.mjs'),'--dir',tmp,'--allow-schema4'],capture_output=True,text=True);out=(f'exit {r.returncode}\n'+r.stdout+r.stderr).encode();req(r.returncode==1 and out==(D/f'validator-{label}.log').read_bytes() and sha(D/f'validator-{label}.log')==e['validator'][label]['sha256'],'validator '+label)
print('OK: 21 roles, 14 normal metadata, source/receipt/55 audio/reversal; validator remains failing')
