# -*- coding: utf-8 -*-
from pathlib import Path
import hashlib,json,copy,tempfile,subprocess,shutil
D=Path(__file__).resolve().parent;P=D.parent;ROOT=D.parents[3]
def h(x):return hashlib.sha256(x).hexdigest()
def sha(p):return h(p.read_bytes())
def req(ok,why):
 if not ok:raise ValueError(why)
pins={'manifest.json':'140835cd1cf22148a5d86a2889824b412b0a5f815ab37d884d97f73dc3a2deac','build.py':'62bca25d35060da9d01ee7b0d750b299b8b38f497ac4ce1329ef88a502082396','validator-e2272e6.mjs':'02ad8966564292f6b92490cfb8db82a376da37139051d37702125e1b9fcefab6'}
for name,digest in pins.items():req(sha(D/name)==digest,'source '+name)
old=(P/'scene-working.json').read_bytes();side=(P/'review-sidecar.json').read_bytes();readme=(P/'README.md').read_bytes();req(h(old)=='5f73eee47917d57ee32ad47cd4d5626f5b877da7947c4058b53518efba1c6227' and h(side)=='eb19015d5f81fb4eb80317b67bbf7a555bcb33c557908000bff5548697eaabe7','current version changed');before=json.loads(old);after=copy.deepcopy(before);sidej=json.loads(side);m=json.loads((D/'manifest.json').read_text());receipt=ROOT/'scenes/drafts/portable-review-receipts-2026-12-17/eaded8975e966162e02ef19b55d88066d054f039a7e53eceda37a8a808f61fb4.json';req(sha(receipt)=='eaded8975e966162e02ef19b55d88066d054f039a7e53eceda37a8a808f61fb4','receipt');entries=[];receipts=json.loads(receipt.read_text())['entries'];req(before['schemaVersion']==4,'schema')
for q in after['questions']:
 sq=next(x for x in sidej['questions'] if x['id']==q['id']);req(sq['receipt'] in receipts and sq['receipt']['status']=='可採用','receipt entry')
 for i,z in enumerate(q['phrasings'][:2]):
  actual=sha(P/'audio'/z['audio']);jobs=[x for x in m['jobs'] if x['id'].startswith(q['id']+'.') and x['text']==z['text'] and x['voice']==z['voice'] and x['sha256']==actual and x['role']==('p1' if i==0 else 'p2')];req(len(jobs)==1 and 'speed' not in z and 'ambience' not in z,'source or existing fields');j=jobs[0];req('bed_file' not in j and 'speed' not in j,'not normal dry');z['speed']='normal';z['ambience']=False;entries.append({'question_id':q['id'],'phrasing_id':z['id'],'text':z['text'],'voice':z['voice'],'audio_sha256':actual,'manifest_job_id':j['id'],'manifest_sha256':j['sha256'],'receipt':sq['receipt']})
req(len(entries)==12,'count');out=(json.dumps(after,ensure_ascii=False,indent=2)+'\n').encode();prior_audio={f.name:sha(f) for f in (P/'audio').iterdir() if f.is_file()};req(len(prior_audio)==42,'audio count')
for n,b in [('scene-before.json',old),('scene-after.json',out),('sidecar-before.json',side),('readme-before.md',readme)]:
 with (D/n).open('xb') as f:f.write(b)
logs={}
for label,data in [('before',old),('after',out)]:
 with tempfile.TemporaryDirectory() as tmp:
  t=Path(tmp);(t/'university-class.json').write_bytes(data);shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(D/'validator-e2272e6.mjs'),'--dir',tmp,'--allow-schema4'],capture_output=True,text=True);b=(f'exit {r.returncode}\n'+r.stdout+r.stderr).encode();req(r.returncode==1,'validator')
  with (D/('validator-'+label+'.log')).open('xb') as f:f.write(b)
  logs[label]={'exit':r.returncode,'sha256':h(b),'errors':len(b.splitlines())-1}
e={'status':'authoring_only_pending_independent_review_not_publishable','before_scene_sha256':h(old),'after_scene_sha256':h(out),'before_sidecar_sha256':h(side),'before_readme_sha256':h(readme),'source_files_sha256':pins,'receipt_path':str(receipt.relative_to(ROOT)),'receipt_sha256':sha(receipt),'audio_evidence_sha256':sha(P/'audio-evidence.json'),'all_prior_audio_sha256':prior_audio,'changes':entries,'validator':logs,'limits':['user acceptance remains limited to historical question versions, not newly added metadata, UI or sound','normal / no ambience reflects production record, not acoustic measurement or hearing review','teacher speaker and uncertain first/review arrangements not guessed','wordIds, other action responses, display timing, rights and progress remain unresolved']}
ep=D/'evidence.json'
with ep.open('x') as f:json.dump(e,f,ensure_ascii=False,indent=2);f.write('\n')
req((P/'scene-working.json').read_bytes()==old and (P/'review-sidecar.json').read_bytes()==side and (P/'README.md').read_bytes()==readme,'concurrent change');(P/'scene-working.json').write_bytes(out);req('reviewed_normal_audio_2026_12_21' not in sidej,'existing binding');sidej['reviewed_normal_audio_2026_12_21']={'evidence_path':'reviewed-normal-audio-integrated-2026-12-21/evidence.json','evidence_sha256':sha(ep),'prior_scene_sha256':h(old),'current_scene_sha256':h(out),'scope':'source production metadata is a proposal; historical receipts remain scoped to prior question versions'};(P/'review-sidecar.json').write_text(json.dumps(sidej,ensure_ascii=False,indent=2)+'\n')
with (P/'README.md').open('a') as f:f.write('\n## 2026-12-21 一般語速來源資料整合\n\n現行場面 SHA `'+h(out)+'`（前版 `'+h(old)+'`），schema 4、revision 未變；依固定 student-media 清冊與產製腳本，6 題 12 段 p1/p2 補 normal／無音床，並非實測速度或聽審。教師角色與 roll-call/page 未決角色不猜；既有 handouts action、原文及 p3 未改。55 以外不推定新素材；42 個既有音檔 SHA 與歷史稿、側車及 README 保存於[證據包](reviewed-normal-audio-integrated-2026-12-21/evidence.json)，SHA `'+sha(ep)+'`；現行側車 SHA `'+sha(P/'review-sidecar.json')+'`。題級收件只限原版本，未擴大為新 metadata、聲音或 UI 採用。\n\n固定 e2272e6 驗證器使用原音及未提供詞表，前 '+str(logs['before']['errors'])+'／後 '+str(logs['after']['errors'])+' 項、皆 exit 1；本稿不可發布，動作時序/詞條/語音權利/ID與進度待驗；未播或解碼音訊。\n')
print('scene',h(out),'evidence',sha(ep),'sidecar',sha(P/'review-sidecar.json'),'validation',logs)
