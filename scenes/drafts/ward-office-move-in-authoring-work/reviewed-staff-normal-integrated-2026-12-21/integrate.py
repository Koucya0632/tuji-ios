# -*- coding: utf-8 -*-
from pathlib import Path
import hashlib,json,copy,tempfile,subprocess,shutil
D=Path(__file__).resolve().parent;P=D.parent;ROOT=D.parents[3]
def h(x):return hashlib.sha256(x).hexdigest()
def sha(p):return h(p.read_bytes())
def req(ok,why):
 if not ok:raise ValueError(why)
pins={'delivery.json':'c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0','selection.json':'43a0cdb2e5d1d83d006d377bafaa0bdb44dd5a699feddc7ddb339d633e9e4c21','audio-v3.json':'41686fff823cb208826684fc212a5eaad750df19b66248155ffa0ae6a430ea2f','kana.json':'63c7ce0c73e757cc06df59e9b85279658e2ecf87ee1812b1e2a2106a1eeccc8c','mix.json':'d6e235bc6f26af82043bd5495a5d8a9baacaf4e06b21f036bc2ab86cf5f9d8c0','validator-e2272e6.mjs':'02ad8966564292f6b92490cfb8db82a376da37139051d37702125e1b9fcefab6'}
for n,v in pins.items():req(sha(D/n)==v,'source '+n)
old=(P/'scene-working.json').read_bytes();side=(P/'review-sidecar.json').read_bytes();readme=(P/'README.md').read_bytes();req(h(old)=='2846cc6b6f48ca3482297675b6b3c9a59ab73393e52905eae7ecdc096ca190fd' and h(side)=='3a87b6a5d5602e2bc1d885ce1a85c9a2390080edfffc0766ba040bb0b97ce1e7','current changed');before=json.loads(old);after=copy.deepcopy(before);sidej=json.loads(side);delivery=json.loads((D/'delivery.json').read_text());sc=next(x for x in delivery['scenes'] if x['scene_id']=='ward-office-move-in');selection=json.loads((D/'selection.json').read_text());audio=json.loads((D/'audio-v3.json').read_text());kana=json.loads((D/'kana.json').read_text());mix=json.loads((D/'mix.json').read_text());req(mix['source_manifest_sha256']==pins['selection.json'],'mix parent');receipt=ROOT/'scenes/drafts/portable-review-receipts-2026-12-17/1295bbd3bafc52f40efa287b2f19369e398ec6fda2d72b2e422ff3c6d17331f6.json';req(sha(receipt)=='1295bbd3bafc52f40efa287b2f19369e398ec6fda2d72b2e422ff3c6d17331f6','receipt');receipts=json.loads(receipt.read_text())['entries'];entries=[]
for q in after['questions']:
 source=next(x for x in sc['questions'] if x['question_id_candidate']==q['id']);sq=next(x for x in sidej['questions'] if x['id']==q['id']);req(source['speaker']=='區役所窗口' and sq['receipt'] in receipts and sq['receipt']['status']=='可採用' and sq['receipt']['source_sha256']==pins['delivery.json'],'source speaker/receipt')
 for i,z in enumerate(q['phrasings']):
  variant=next(x for x in source['variants'] if x['text']==z['text'] and x['voice']==z['voice']);req(variant['mode']=='audio','variant');actual=sha(P/'audio'/z['audio']);media=q['id']+'.p'+str(i+1)+'.mp3';sel=next(x for x in selection['entries'] if x['media_id']==media);req(sel['text']==z['text'] and sel['voice']==z['voice'],'selection text/voice');req('speaker' not in z,'existing speaker');z['speaker']='staff';changed=['speaker']
  if i<2:
   req(sel['candidate']['sha256']==actual and sel['rate']==1.0,'selected p1/p2');matching=[x for x in audio['jobs'] if x['text']==z['text'] and x['voice']==z['voice'] and x['sha256']==actual and x['rate']==1.0 and x['ambience'] is False];kind='audio-v3'
   if not matching:matching=[x for x in kana['jobs'] if x['display_text']==z['text'] and x['voice']==z['voice'] and x['sha256']==actual and x['requested_speaking_rate']==1.0 and x['ambience'] is False];kind='kana-dry'
   req(len(matching)==1 and 'speed' not in z and 'ambience' not in z,'dry manifest');z['speed']='normal';z['ambience']=False;changed+=['speed','ambience'];proof=matching[0]
  else:
   matching=[x for x in mix['mixes'] if x['media_id']==media and x['voice_text']==z['text'] and x['output_sha256']==actual];req(len(matching)==1,'mixed p3');kind='existing_mix';proof=matching[0]
  entries.append({'question_id':q['id'],'phrasing_id':z['id'],'text':z['text'],'voice':z['voice'],'audio_sha256':actual,'delivery_variant_id':variant['id'],'source_speaker':source['speaker'],'selection_media_id':media,'source_kind':kind,'source_record':proof,'added_fields':changed,'receipt':sq['receipt']})
req(len(entries)==18 and sum('speed' in x['added_fields'] for x in entries)==12,'counts');req(after['schemaVersion']==before['schemaVersion']==3 and after['revision']==before['revision'],'schema');out=(json.dumps(after,ensure_ascii=False,indent=2)+'\n').encode();audiofiles={f.name:sha(f) for f in (P/'audio').iterdir() if f.is_file()};req(len(audiofiles)==46,'audio count')
for n,b in [('scene-before.json',old),('scene-after.json',out),('sidecar-before.json',side),('readme-before.md',readme)]:
 with (D/n).open('xb') as f:f.write(b)
logs={}
for label,data in [('before',old),('after',out)]:
 with tempfile.TemporaryDirectory() as tmp:
  t=Path(tmp);(t/'ward-office-move-in.json').write_bytes(data);shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(D/'validator-e2272e6.mjs'),'--dir',tmp,'--allow-schema4'],capture_output=True,text=True);b=(f'exit {r.returncode}\n'+r.stdout+r.stderr).encode();req(r.returncode==1,'validator')
  with (D/('validator-'+label+'.log')).open('xb') as f:f.write(b)
  logs[label]={'exit':r.returncode,'sha256':h(b),'errors':len(b.splitlines())-1}
e={'status':'authoring_only_pending_independent_review_not_publishable','before_scene_sha256':h(old),'after_scene_sha256':h(out),'before_sidecar_sha256':h(side),'before_readme_sha256':h(readme),'source_files_sha256':pins,'receipt_path':str(receipt.relative_to(ROOT)),'receipt_sha256':sha(receipt),'audio_evidence_sha256':sha(P/'audio-evidence.json'),'all_prior_audio_sha256':audiofiles,'changes':entries,'validator':logs,'limits':['original question decisions remain scoped to original versions, no automatic role/UI/audio acceptance','normal and ambience reflect source recording requests, not acoustic measurement','roles for move-02 and move-05 remain unassigned, no guessed pedagogical roles','user accepted later institutional wording and all choice IDs are preserved','rights, display timing, actual app and old progress remain pending']}
ep=D/'evidence.json'
with ep.open('x') as f:json.dump(e,f,ensure_ascii=False,indent=2);f.write('\n')
req((P/'scene-working.json').read_bytes()==old and (P/'review-sidecar.json').read_bytes()==side and (P/'README.md').read_bytes()==readme,'concurrent change');(P/'scene-working.json').write_bytes(out);req('reviewed_staff_normal_2026_12_21' not in sidej,'duplicate');sidej['reviewed_staff_normal_2026_12_21']={'evidence_path':'reviewed-staff-normal-integrated-2026-12-21/evidence.json','evidence_sha256':sha(ep),'prior_scene_sha256':h(old),'current_scene_sha256':h(out),'scope':'historical receipts remain scoped to original question versions; role and source metadata are authoring proposals'};(P/'review-sidecar.json').write_text(json.dumps(sidej,ensure_ascii=False,indent=2)+'\n')
with (P/'README.md').open('a') as f:f.write('\n## 2026-12-21 區役所窗口角色及正常音訊資料\n\n現行工作稿 SHA `'+h(out)+'`（歷史 `'+h(old)+'`），schema 3/revision 不變；同版來源六題皆為區役所窗口，18句標既有 staff。12段 p1/p2 依固定清冊記載補 normal／無音床，move-02 兩句為已採讀音修訂乾聲；p3 原樣，move-02/05 的首練／複習角色未猜。來源文字、最新制度說明與選項 ID 不改；音訊請求與製作紀錄非新聽審或聲學測量。\n\n[逐句證據](reviewed-staff-normal-integrated-2026-12-21/evidence.json) SHA `'+sha(ep)+'`；側車現行 SHA `'+sha(P/'review-sidecar.json')+'`。舊稿、側車、README、46 音檔 bytes 均保留；原題級收件不擴為角色、聲音、UI 或權利採用。固定 e227 validator 全部音檔、無詞表前 '+str(logs['before']['errors'])+'／後 '+str(logs['after']['errors'])+' 項，均 exit 1；仍不可發布，時序、ID/進度、權利及 App 均待審，未播或解碼音訊。\n')
print('scene',h(out),'evidence',sha(ep),'sidecar',sha(P/'review-sidecar.json'),'validation',logs)
