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
req(sha(ROOT/e['receipt_path'])==e['receipt_sha256'] and sha(P/'audio-evidence.json')==e['audio_evidence_sha256'],'receipt/audio metadata')
cur=P/'scene-working.json';chosen=cur if sha(cur)==e['after_scene_sha256'] else D/'scene-after.json';print('checking current scene' if chosen==cur else 'current scene differs; checking archived historical scene only')
a=json.loads(chosen.read_text());b=json.loads((D/'scene-before.json').read_text());side=json.loads((D/'sidecar-before.json').read_text());receipts=json.loads((ROOT/e['receipt_path']).read_text())['entries'];delivery=json.loads((D/'delivery.json').read_text());sc=next(x for x in delivery['scenes'] if x['scene_id']=='ward-office-move-in');selection=json.loads((D/'selection.json').read_text());audio=json.loads((D/'audio-v3.json').read_text());kana=json.loads((D/'kana.json').read_text());mix=json.loads((D/'mix.json').read_text());rev=copy.deepcopy(a);req(len(e['changes'])==18 and sum('speed' in x['added_fields'] for x in e['changes'])==12,'counts')
for row in e['changes']:
 q=next(q for q in rev['questions'] if q['id']==row['question_id']);z=next(z for z in q['phrasings'] if z['id']==row['phrasing_id']);sq=next(x for x in side['questions'] if x['id']==q['id']);source=next(x for x in sc['questions'] if x['question_id_candidate']==q['id']);req(sq['receipt']==row['receipt'] and row['receipt'] in receipts and row['receipt']['status']=='可採用' and row['receipt']['source_sha256']==e['source_files_sha256']['delivery.json'],'receipt');req(source['speaker']==row['source_speaker']=='區役所窗口' and z.pop('speaker')=='staff','speaker');variant=next(x for x in source['variants'] if x['id']==row['delivery_variant_id']);req(variant['text']==z['text']==row['text'] and variant['voice']==z['voice']==row['voice'] and sha(P/'audio'/z['audio'])==row['audio_sha256'],'line');sel=next(x for x in selection['entries'] if x['media_id']==row['selection_media_id']);req(sel['text']==z['text'] and sel['voice']==z['voice'],'selection')
 if 'speed' in row['added_fields']:
  req(z.pop('speed')=='normal' and z.pop('ambience') is False and sel['candidate']['sha256']==row['audio_sha256'] and sel['rate']==1.0,'normal');job=row['source_record']
  if row['source_kind']=='audio-v3':req(job in audio['jobs'] and job['text']==z['text'] and job['voice']==z['voice'] and job['sha256']==row['audio_sha256'] and job['rate']==1 and job['ambience'] is False,'audio v3')
  else:req(row['source_kind']=='kana-dry' and job in kana['jobs'] and job['display_text']==z['text'] and job['voice']==z['voice'] and job['sha256']==row['audio_sha256'] and job['requested_speaking_rate']==1 and job['ambience'] is False,'kana')
 else:req(row['source_kind']=='existing_mix' and row['source_record'] in mix['mixes'] and row['source_record']['output_sha256']==row['audio_sha256'] and row['source_record']['voice_text']==z['text'],'mix')
req(rev==b and a['schemaVersion']==b['schemaVersion']==3 and a['revision']==b['revision'],'reversal');req(len(e['all_prior_audio_sha256'])==46,'audio count')
for n,v in e['all_prior_audio_sha256'].items():req(sha(P/'audio'/n)==v,'audio '+n)
now=json.loads((P/'review-sidecar.json').read_text());r=now.pop('reviewed_staff_normal_2026_12_21');req(now==side and r['evidence_sha256']==sha(D/'evidence.json') and r['current_scene_sha256']==e['after_scene_sha256'],'sidecar')
for label,path in [('before',D/'scene-before.json'),('after',chosen)]:
 with tempfile.TemporaryDirectory() as tmp:
  t=Path(tmp);shutil.copyfile(path,t/'ward-office-move-in.json');shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(D/'validator-e2272e6.mjs'),'--dir',tmp,'--allow-schema4'],capture_output=True,text=True);out=(f'exit {r.returncode}\n'+r.stdout+r.stderr).encode();req(r.returncode==1 and out==(D/f'validator-{label}.log').read_bytes() and sha(D/f'validator-{label}.log')==e['validator'][label]['sha256'],'validator '+label)
print('OK: 18 staff, 12 normal metadata, source/receipt/46 audio/reversal; validator remains failing')
