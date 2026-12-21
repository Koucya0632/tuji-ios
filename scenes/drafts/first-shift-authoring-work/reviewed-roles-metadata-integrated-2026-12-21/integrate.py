# -*- coding: utf-8 -*-
from pathlib import Path
import hashlib,json,copy,tempfile,subprocess,shutil
D=Path(__file__).resolve().parent;P=D.parent;ROOT=D.parents[3]
def h(x):return hashlib.sha256(x).hexdigest()
def sha(p):return h(p.read_bytes())
def req(ok,why):
 if not ok:raise ValueError(why)
pins={'draft-v4.json':'034cbf2016fe610ebcb9e784f1e0f9b2db28e258d306dbc4235c4a52de3d1c99','audio-draft-v1-manifest.json':'35d636826ac681565710b7928158849af5977130ffd1b9cd488aec31c4a5af30','audio-draft-v3-manifest.json':'d326cfdb27e306e73e724b2b8a75e2961f6d5db5c0dbf8cee4465132a857bbc3','audio-draft-v4-manifest.json':'78b8511647b71b00341f9c3580a9fc9a0e2f475fd021b173d18fd6b0c48806e0','fast-mix-v5-manifest.json':'fdf723aa5335f2c3b85fff76b4753c8f61ddb9da834ec881bcefc3908cd2f851','generate-audio.py':'ec8e519a9a50843e20affb9a4ce2ada056537fb7bb7665e3612c8935c0436f45','generate-audio-v4.py':'f0bd8427b86a998c522059a164969d00fdb9ab01deb828ee85bad036dc3a97f0','validator-e2272e6.mjs':'02ad8966564292f6b92490cfb8db82a376da37139051d37702125e1b9fcefab6'}
for f,h0 in pins.items():req(sha(D/f)==h0,'pin '+f)
old=(P/'scene-working.json').read_bytes();side=(P/'review-sidecar.json').read_bytes();readme=(P/'README.md').read_bytes();req(h(old)=='5a39bf04d836d4393edc9b0dd7da8a06e0b4b6be71672fb546f0a6543a517971' and h(side)=='68115da3d5e916610804025f5289aa6067edfae884be2a37b76e3713fff33911','current version changed')
before=json.loads(old);after=copy.deepcopy(before);sidej=json.loads(side);draft=json.loads((D/'draft-v4.json').read_text());ds=next(s for s in draft['scenes'] if s['scene_id']=='first-shift');v4=json.loads((D/'audio-draft-v4-manifest.json').read_text());mix=json.loads((D/'fast-mix-v5-manifest.json').read_text());v3=json.loads((D/'audio-draft-v3-manifest.json').read_text());v1=json.loads((D/'audio-draft-v1-manifest.json').read_text());req(mix['audio_v4_manifest_sha256']==pins['audio-draft-v4-manifest.json'],'mix manifest parent');req(v4['parent_manifest_sha256']==pins['audio-draft-v3-manifest.json'],'v4 parent')
receipt=ROOT/'scenes/drafts/portable-review-receipts-2026-12-17/38ed6c396bbafb30c5233e60a6eb7681583157f34d002e1041d441489d719f60.json';req(sha(receipt)=='38ed6c396bbafb30c5233e60a6eb7681583157f34d002e1041d441489d719f60','receipt');receipts=json.loads(receipt.read_text())['entries'];entries=[];audio_e=json.loads((P/'audio-evidence.json').read_text());req(before['schemaVersion']==3,'schema');after['schemaVersion']=4
for q in after['questions']:
 raw=next(x for x in ds['questions'] if x['question_id']==q['id']);sq=next(x for x in sidej['questions'] if x['id']==q['id']);r=sq['receipt'];req(r in receipts and r['status']=='可採用','receipt entry');source=sq['review_text'];source=source.get('原題資料',source);req(source['speaker']==raw['speaker'] and raw['speaker'] in ('前輩','店長'),'speaker source');role='manager' if raw['speaker']=='店長' else None
 for i,z in enumerate(q['phrasings']):
  if role is None or (q['id']=='first-shift.locker' and i==1):continue
  req('speaker' not in z,'existing role');prompt=next(x for x in raw['prompts'] if x['text']==z['text']);sp=next(x for x in source['prompts'] if x['text']==z['text']);req(prompt['role']==sp['role'] and (('first' if i==0 else 'review')==z['role']),'role');req(z['text']==sp['text'],'text');actual=sha(P/'audio'/z['audio']);clip=next(x for x in audio_e['clips'] if x.get('question_id')==q['id'] and x.get('text')==z['text']);req(clip['sha256']==sp['audio_sha256']==actual,'audio source');jobs=[j for j in v4['jobs'] if j.get('question_id')==q['id'] and j.get('text')==z['text'] and j.get('kind')=='prompt' and j.get('voice')==z['voice']]
  if i<2:
   jobs=[j for j in jobs if j['sha256']==actual and j['fast'] is False];req(len(jobs)==1 and 'speed' not in z and 'ambience' not in z and sp['ambience_required'] is False,'normal evidence');j=jobs[0]
   if j['source_v3_sha256'] is None:
    req(j['speech_changed'] is True and j['file'].startswith('audio-draft-v4/'),'new direct v4 dry')
   else:
    parent=next(x for x in v3['jobs'] if x['id']==j['id']);req(parent['sha256']==j['source_v3_sha256'],'v3 parent');base=next(x for x in v1['jobs'] if x['id']==j['id']);req(base['sha256']==parent['sha256'] and base['fast'] is False and base['postprocess']=='none','v1 dry')
   z['speed']='normal';z['ambience']=False
  else:
   jobs=[j for j in jobs if j['fast'] is True and any(k.get('question_id')==q['id'] and k.get('text')==z['text'] and k.get('sha256')==actual and k.get('source_audio_v4_sha256')==j['sha256'] for k in mix['jobs'])];req(len(jobs)==1,'p3 provenance');j=jobs[0]
  z['speaker']=role;entries.append({'question_id':q['id'],'phrasing_id':z['id'],'text':z['text'],'voice':z['voice'],'speaker':role,'source_speaker':raw['speaker'],'audio_sha256':actual,'v4_job_id':j['id'],'v4_sha256':j['sha256'],'speech_changed':j.get('speech_changed'),'normal_fields_added':i<2,'receipt':r})
req(len(entries)==14 and sum(x['normal_fields_added'] for x in entries)==9,'counts');out=(json.dumps(after,ensure_ascii=False,indent=2)+'\n').encode();prior_audio={f.name:sha(f) for f in (P/'audio').iterdir() if f.is_file()};req(len(prior_audio)==55,'audio count')
for n,b in [('scene-before.json',old),('scene-after.json',out),('sidecar-before.json',side),('readme-before.md',readme)]:
 with (D/n).open('xb') as f:f.write(b)
logs={}
for label,data in [('before',old),('after',out)]:
 with tempfile.TemporaryDirectory() as tmp:
  t=Path(tmp);(t/'first-shift.json').write_bytes(data);shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(D/'validator-e2272e6.mjs'),'--dir',tmp,'--allow-schema4'],capture_output=True,text=True);b=(f'exit {r.returncode}\n'+r.stdout+r.stderr).encode();req(r.returncode==1,'validator')
  with (D/('validator-'+label+'.log')).open('xb') as f:f.write(b)
  logs[label]={'exit':r.returncode,'sha256':h(b),'errors':len(b.splitlines())-1}
e={'status':'authoring_only_pending_independent_review_not_publishable','before_scene_sha256':h(old),'after_scene_sha256':h(out),'before_sidecar_sha256':h(side),'before_readme_sha256':h(readme),'source_files_sha256':pins,'receipt_path':str(receipt.relative_to(ROOT)),'receipt_sha256':sha(receipt),'audio_evidence_sha256':sha(P/'audio-evidence.json'),'all_prior_audio_sha256':prior_audio,'changes':entries,'validator':logs,'limits':['original receipt applies only to historical question version; no automatic role/UI/audio acceptance','speed and ambience reflect source production records, not listening or acoustic measurement','role display timing and answer leakage require review; no statement of real action','draft IDs, old progress, wordIds, rights and final media remain unverified']}
ep=D/'evidence.json'
with ep.open('x') as f:json.dump(e,f,ensure_ascii=False,indent=2);f.write('\n')
req((P/'scene-working.json').read_bytes()==old and (P/'review-sidecar.json').read_bytes()==side and (P/'README.md').read_bytes()==readme,'concurrent change');(P/'scene-working.json').write_bytes(out);req('reviewed_roles_metadata_2026_12_21' not in sidej,'existing binding');sidej['reviewed_roles_metadata_2026_12_21']={'evidence_path':'reviewed-roles-metadata-integrated-2026-12-21/evidence.json','evidence_sha256':sha(ep),'prior_scene_sha256':h(old),'current_scene_sha256':h(out),'scope':'role and source production metadata are proposals; historical receipts apply only to their original versions'};(P/'review-sidecar.json').write_text(json.dumps(sidej,ensure_ascii=False,indent=2)+'\n')
with (P/'README.md').open('a') as f:f.write('\n## 2026-12-21 角色與來源語速資料整合\n\n現行工作稿 SHA `'+h(out)+'`（歷史 `'+h(old)+'`），schema 4、revision 不變；來源五題店長中 14 句有直接音檔鏈，標為 manager；locker p2 未找到匹配 v4 成品、兩題前輩角色不能猜，均保留原狀。9 段 p1/p2 補 normal／無音床，依固定製音清冊與產製程式，並非聽感或實測速度；既有 p3 不改。舊稿、側車、README 與 55 個既有音檔 SHA 固定於[證據包](reviewed-roles-metadata-integrated-2026-12-21/evidence.json)（SHA `'+sha(ep)+'`），側車現行 SHA `'+sha(P/'review-sidecar.json')+'`。歷史題級收件不自動擴及新版角色、聲音或 UI。\n\n固定 e2272e6 驗證器於全部舊音及未提供詞表下，前 '+str(logs['before']['errors'])+'／後 '+str(logs['after']['errors'])+' 項，均 exit 1；此為不可發布工作稿，角色顯示時序、題前洩答、詞條、權利與進度待驗，不表示真實動作完成。原音未播放或解碼。\n')
print('scene',h(out),'evidence',sha(ep),'sidecar',sha(P/'review-sidecar.json'),'validation',logs)
