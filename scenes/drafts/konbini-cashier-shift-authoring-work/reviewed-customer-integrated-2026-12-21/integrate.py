# -*- coding: utf-8 -*-
from pathlib import Path
import hashlib,json,subprocess,tempfile,shutil
D=Path(__file__).resolve().parent;P=D.parent;ROOT=D.parents[3]; S=ROOT/'scenes/drafts/customer-speaker-isolated-2026-12-20/konbini-cashier-shift';V=D/'validator-e2272e6.mjs'
def h(data):return hashlib.sha256(data).hexdigest()
def sha(p):return h(p.read_bytes())
def req(x,m):
 if not x:raise ValueError(m)
old=(P/'scene-working.json').read_bytes();side=(P/'review-sidecar.json').read_bytes();readme=(P/'README.md').read_bytes();ev=json.loads((S/'evidence.json').read_text());req(h(old)==ev['main_sha256'] and h(side)==ev['sidecar_sha256'] and sha(P/'audio-evidence.json')==ev['audio_evidence_sha256'],'source pins');req(sha(S/'scene-candidate.json')==ev['candidate_sha256'],'candidate');req(sha(V)=='02ad8966564292f6b92490cfb8db82a376da37139051d37702125e1b9fcefab6','validator');before=json.loads(old);after=json.loads((S/'scene-candidate.json').read_text());req(before['schemaVersion']==after['schemaVersion']==3,'schema');audio_e=json.loads((P/'audio-evidence.json').read_text());side_j=json.loads(side)
for row in ev['entries']:
 q=next(q for q in after['questions'] if q['id']==row['question_id']);z=next(z for z in q['phrasings'] if z['id']==row['phrasing_id']);obj=side_j
 for k in row['candidate_pointer'].strip('/').split('/'):obj=obj[int(k)] if isinstance(obj,list) else obj[k]
 clip=audio_e['clips'][int(row['audio_evidence_pointer'].split('/')[-1])]
 req(z.pop('speaker')==obj['speaker']==clip['source_speaker']==row['source_speaker']=='customer','speaker');req(z['text']==obj['text']==clip['text']==row['text'] and z['voice']==obj['voice']==clip['voice']==row['voice'],'text voice');req(sha(P/'audio'/z['audio'])==clip['source']['sha256']==row['audio_sha256'],'audio')
req(len(ev['entries'])==18 and after==before,'reversal')
after=json.loads((S/'scene-candidate.json').read_text());after['schemaVersion']=4;out=(json.dumps(after,ensure_ascii=False,indent=2)+'\n').encode();audio={f.name:sha(f) for f in (P/'audio').iterdir() if f.is_file()};req(len(audio)==24,'audio count')
receipt=ROOT/'scenes/drafts/calibration-original-receipts-2026-12-17/konbini-shared-original.json';mapping=ROOT/'scenes/drafts/calibration-original-receipts-2026-12-17/version-map.json';rec=json.loads(receipt.read_text())['entries'];records=[x for x in json.loads(mapping.read_text())['records'] if x['question_id'].startswith('konbini-cashier-shift.')];req(len(records)==6 and all(any(all(r.get(k)==v for k,v in x['later_receipt'].items()) for r in rec) for x in records),'historical receipt scope')
for name,data in [('scene-before.json',old),('scene-after.json',out),('sidecar-before.json',side),('readme-before.md',readme)]:
 with (D/name).open('xb') as f:f.write(data)
logs={}
for label,data in [('before',old),('after',out)]:
 with tempfile.TemporaryDirectory() as tmp:
  t=Path(tmp);(t/'konbini-cashier-shift.json').write_bytes(data);shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(V),'--dir',tmp,'--allow-schema4'],capture_output=True,text=True);log=(f'exit {r.returncode}\n'+r.stdout+r.stderr).encode();req(r.returncode==1,'validator exit')
  with (D/('validator-'+label+'.log')).open('xb') as f:f.write(log)
  logs[label]={'exit':r.returncode,'sha256':h(log),'errors':len(log.splitlines())-1}
e={'status':'authoring_work_only_pending_independent_review_not_publishable','scene_id':'konbini-cashier-shift','before_scene_sha256':h(old),'after_scene_sha256':h(out),'before_sidecar_sha256':h(side),'before_readme_sha256':h(readme),'source_candidate_path':str(S.relative_to(ROOT)/'scene-candidate.json'),'source_candidate_sha256':ev['candidate_sha256'],'source_role_evidence_path':str(S.relative_to(ROOT)/'evidence.json'),'source_role_evidence_sha256':sha(S/'evidence.json'),'audio_evidence_sha256':ev['audio_evidence_sha256'],'receipt_path':str(receipt.relative_to(ROOT)),'receipt_sha256':sha(receipt),'version_map_path':str(mapping.relative_to(ROOT)),'version_map_sha256':sha(mapping),'receipt_scope':'later receipts limited to each fixed version; calibration integration, role field, sounds and App not automatically approved','validator_source_commit':'e2272e6','validator_sha256':sha(V),'validator':logs,'all_prior_audio_sha256':audio,'changes':ev['entries'],'reversal':'remove 18 added speakers and restore schemaVersion 3; original JSON equal; revision unchanged','limits':['authoring only; no release, formal index or App','role mapping not user approval of enum, UI or timing','no audio played, decoded or new hearing or rights approval','wordIds, visual timing, audio rights and user progress unverified']}
ep=D/'evidence.json'
with ep.open('x') as f:json.dump(e,f,ensure_ascii=False,indent=2);f.write('\n')
req((P/'scene-working.json').read_bytes()==old and (P/'review-sidecar.json').read_bytes()==side and (P/'README.md').read_bytes()==readme,'concurrent change')
(P/'scene-working.json').write_bytes(out);req('reviewed_customer_integrated_2026_12_21' not in side_j,'duplicate');side_j['reviewed_customer_integrated_2026_12_21']={'evidence_path':'reviewed-customer-integrated-2026-12-21/evidence.json','evidence_sha256':sha(ep),'prior_scene_sha256':h(old),'current_scene_sha256':h(out),'scope':'historical receipts remain limited to their reviewed versions; role mapping is authoring proposal, not audio or UI approval'};(P/'review-sidecar.json').write_text(json.dumps(side_j,ensure_ascii=False,indent=2)+'\n');sidehash=sha(P/'review-sidecar.json')
with (P/'README.md').open('a') as f:f.write('\n## 2026-12-21 顧客角色整合至工作稿\n\n主稿從歷史 `'+h(old)+'` 更新為 `'+h(out)+'`，schema 3→4、revision 不變；18 句依來源加入 customer，去除角色並還原 schema 後等於舊稿。舊稿、側車及 README 保存於 [證據目錄](reviewed-customer-integrated-2026-12-21/)，24 個舊音 bytes 保留；原題級收件只適用各自版本，不推定新角色或聲音獲採用。\n\n[逐句證據](reviewed-customer-integrated-2026-12-21/evidence.json) SHA `'+sha(ep)+'`；現行 sidecar SHA `'+sidehash+'`，先前 pin 為歷史。固定 e2272e6 驗證器以全部 24 段音及未提供詞表在臨時目錄執行，前 '+str(logs['before']['errors'])+'／後 '+str(logs['after']['errors'])+' 項，均 exit 1。角色為內容提案，仍待獨立審查、素材權利、App 時序與進度相容驗證；未播或解碼音訊，不得發布。\n')
print('scene',h(out),'evidence',sha(ep),'sidecar',sidehash,'validator',logs)
