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
misplaced='銀行、診所及課堂的歷史正選採 `jp-student-correct-id-evidence-2026-12-17.json` 的有限來源對照，診所三題例外依新賦提案。'
marker='**歷史狀態：當時 schema 4 工作稿已加入 14 句有來源的店長角色及 9 組語速／音床資料；現況見文末，仍不可發布。**\n\n**以下為角色合流前的歷史說明。**\n\n'
current_readme=(P/'README.md').read_text()
req(historical.count(misplaced)==1 and current_readme.count(marker)==1 and misplaced not in current_readme,'README historical correction')
previous='前版 fe6c2e8e03f19df2c7178fd80a3cce046b1ea875671ad0907a04922162e96c36，現版 5a39bf04d836d4393edc9b0dd7da8a06e0b4b6be71672fb546f0a6543a517971'
corrected=previous.replace('，現版 ', '，當時版 ')
req(current_readme.replace(marker,'',1).startswith(historical.replace(misplaced,'',1).replace(previous,corrected,1)),'README preserved historical text')
req(sha(ROOT/e['receipt_path'])==e['receipt_sha256'] and sha(P/'audio-evidence.json')==e['audio_evidence_sha256'],'receipt or audio metadata')
current=P/'scene-working.json';chosen=current if sha(current)==e['after_scene_sha256'] else D/'scene-after.json';print('checking current scene' if chosen==current else 'current scene differs; verifying archived historical scene only')
a=json.loads(chosen.read_text());b=json.loads((D/'scene-before.json').read_text());side=json.loads((D/'sidecar-before.json').read_text());r=json.loads((ROOT/e['receipt_path']).read_text())['entries'];draft=json.loads((D/'draft-v4.json').read_text());ds=next(x for x in draft['scenes'] if x['scene_id']=='first-shift');v4=json.loads((D/'audio-draft-v4-manifest.json').read_text());mix=json.loads((D/'fast-mix-v5-manifest.json').read_text());v3=json.loads((D/'audio-draft-v3-manifest.json').read_text());v1=json.loads((D/'audio-draft-v1-manifest.json').read_text());rev=copy.deepcopy(a);rev['schemaVersion']=b['schemaVersion'];req(len(e['changes'])==14 and sum(x['normal_fields_added'] for x in e['changes'])==9,'counts')
for row in e['changes']:
 q=next(q for q in rev['questions'] if q['id']==row['question_id']);z=next(z for z in q['phrasings'] if z['id']==row['phrasing_id']);sq=next(x for x in side['questions'] if x['id']==q['id']);source=sq['review_text'];source=source.get('原題資料',source);raw=next(x for x in ds['questions'] if x['question_id']==q['id']);req(sq['receipt']==row['receipt'] and row['receipt'] in r and row['receipt']['status']=='可採用','receipt');req(raw['speaker']==source['speaker']==row['source_speaker'] and raw['speaker']=='店長' and row['speaker']=='manager','speaker source');req(z.pop('speaker')==row['speaker'] and z['text']==row['text'] and z['voice']==row['voice'] and sha(P/'audio'/z['audio'])==row['audio_sha256'],'line');j=next(j for j in v4['jobs'] if j['id']==row['v4_job_id']);req(j['question_id']==q['id'] and j['text']==z['text'] and j['voice']==z['voice'] and j['sha256']==row['v4_sha256'],'v4 line');sp=next(x for x in source['prompts'] if x['text']==z['text']);req(sp['audio_sha256']==row['audio_sha256'],'source prompt')
 if row['normal_fields_added']:
  req(z.pop('speed')=='normal' and z.pop('ambience') is False and j['sha256']==row['audio_sha256'] and j['fast'] is False and sp['ambience_required'] is False,'normal metadata');
  if j['source_v3_sha256'] is None: req(j['speech_changed'] is True and j['file'].startswith('audio-draft-v4/'),'new v4 dry')
  else:
   v3j=next(x for x in v3['jobs'] if x['id']==j['id']);v1j=next(x for x in v1['jobs'] if x['id']==j['id']);req(v3j['sha256']==j['source_v3_sha256']==v1j['sha256'] and v1j['postprocess']=='none' and not v1j['fast'],'dry chain')
 else:req(any(x['question_id']==q['id'] and x['text']==z['text'] and x['sha256']==row['audio_sha256'] and x['source_audio_v4_sha256']==j['sha256'] for x in mix['jobs']),'p3 unchanged mix')
req(rev==b and a['revision']==b['revision'],'reverse');req(len(e['all_prior_audio_sha256'])==55,'audio count')
for name,digest in e['all_prior_audio_sha256'].items():req(sha(P/'audio'/name)==digest,'prior audio')
now=json.loads((P/'review-sidecar.json').read_text())
if 'reviewed_senior_colleague_integrated_2026_12_21' in now:
 newer=now.pop('reviewed_senior_colleague_integrated_2026_12_21');new_dir=P/'reviewed-senior-colleague-integrated-2026-12-21'
 req(sha(new_dir/'sidecar-before.json')=='98491e86671f20a91c590e9b826c225a2df1f39d839bc63780e5abadd1f8d208' and json.loads((new_dir/'sidecar-before.json').read_text())==now,'historical sidecar pin')
 req(newer['evidence_sha256']==sha(new_dir/'evidence.json'),'new integration evidence pin')
rec=now.pop('reviewed_roles_metadata_2026_12_21');req(now==side and rec['evidence_sha256']==sha(D/'evidence.json') and rec['current_scene_sha256']==e['after_scene_sha256'],'sidecar')

translations=P/'accepted-response-translations-2026-12-18';v5=translations/'response-translation-sidecar-v5.json';v6=translations/'response-translation-sidecar-v6.json'
t5=json.loads(v5.read_text());t6=json.loads(v6.read_text());req(t5['scene_working_sha256']==e['before_scene_sha256'] and t6['scene_working_sha256']==e['after_scene_sha256'] and t6['prior_translation_sidecar_sha256']==sha(v5),'translation pins');req(t5['entries']==t6['entries'],'translations changed')
for t in t6['entries']:
 oldq=next(q for q in b['questions'] if q['id']==t['question_id']);newq=next(q for q in a['questions'] if q['id']==t['question_id']);req(oldq['response']==newq['response'] and newq['response']['text']==t['spoken_text'],'translation text')
for label,path in [('before',D/'scene-before.json'),('after',chosen)]:
 with tempfile.TemporaryDirectory() as tmp:
  t=Path(tmp);shutil.copyfile(path,t/'first-shift.json');shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(D/'validator-e2272e6.mjs'),'--dir',tmp,'--allow-schema4'],capture_output=True,text=True);out=(f'exit {r.returncode}\n'+r.stdout+r.stderr).encode();req(r.returncode==1 and out==(D/f'validator-{label}.log').read_bytes() and sha(D/f'validator-{label}.log')==e['validator'][label]['sha256'],'validator '+label)
print('OK: 14 roles, 9 normal metadata, source/receipt/55 audio/reversal; validator remains failing')
