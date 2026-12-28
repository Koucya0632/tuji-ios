# -*- coding: utf-8 -*-
from pathlib import Path
import hashlib,json,copy,tempfile,subprocess,shutil
D=Path(__file__).resolve().parent;P=D.parent;ROOT=D.parents[3]
def h(b):return hashlib.sha256(b).hexdigest()
def sha(p):return h(p.read_bytes())
def req(ok,why):
 if not ok:raise ValueError(why)
pins={'manifest.json':'140835cd1cf22148a5d86a2889824b412b0a5f815ab37d884d97f73dc3a2deac','build.py':'62bca25d35060da9d01ee7b0d750b299b8b38f497ac4ce1329ef88a502082396','kore-manifest.json':'39dd552f0467fdb0a1ceca40c7a1ba10037ee82c413105be051803db713a4e47','validator-e2272e6.mjs':'02ad8966564292f6b92490cfb8db82a376da37139051d37702125e1b9fcefab6'}
for n,v in pins.items():req(sha(D/n)==v,'source '+n)
old=(P/'scene-working.json').read_bytes();side=(P/'review-sidecar.json').read_bytes();readme=(P/'README.md').read_bytes();req(h(old)=='eaa4eb6fdc44982a309766a00d6e1c7cd1952dbb7d2e4c2b2ab4f1e6c921ff42' and h(side)=='53abfb17144530d1a453b311bdd3cbf5e762d7b16d3fcaad2d280d907a5639cf','current changed');before=json.loads(old);after=copy.deepcopy(before);sidej=json.loads(side);m=json.loads((D/'manifest.json').read_text());km=json.loads((D/'kore-manifest.json').read_text());req(km['background']=='none' and km['voice']=='ja-JP-Chirp3-HD-Kore','Kore source')
receipt=ROOT/'scenes/drafts/portable-review-receipts-2026-12-17/9d1b038196d2299e64106929ddb0674613c0102a7017d6c3df11c11a2a039f88.json';voice=ROOT/'scenes/drafts/voice-review-receipt-2026-12-18.json';req(sha(receipt)=='9d1b038196d2299e64106929ddb0674613c0102a7017d6c3df11c11a2a039f88' and sha(voice)=='3cce56e38bf73615a64e80c3a09cd3a3eb8d7d6cbcd102b8f8f271154ac11078','receipts');receipts=json.loads(receipt.read_text())['entries'];voice_receipt=json.loads(voice.read_text())['items'];entries=[];req(before['schemaVersion']==3,'schema')
for q in after['questions']:
 sq=next(x for x in sidej['questions'] if x['id']==q['id']);req(sq['receipt'] in receipts and sq['receipt']['status']=='可採用','question receipt');explicit=q['id'] in ('clinic-reception.first-visit','clinic-reception.next');context=sq['context'];req(not explicit or ('staff member speaks' in context['en'] and '職員' in context['zh-Hant']),'explicit reception staff')
 for i,z in enumerate(q['phrasings']):
  if i==2 and not explicit:continue
  req(z.get('audio') is not None,'no audio');actual=sha(P/'audio'/z['audio']);kore=z['voice']=='ja-JP-Chirp3-HD-Kore'
  if kore:
   jobs=[j for j in km['records'] if j['question_id']==q['id'] and j['text']==z['text'] and j['voice']==z['voice'] and j['sha256']==actual and j['requested_rate']==1 and j['ambience']=='none'];req(len(jobs)==1 and i==1,'Kore manifest');vr=[r for r in voice_receipt if r['question_id']==q['id'] and r['phrasing']=='p2' and r['choice']=='accept' and r['audio_sha256']==actual and r['source_sha256']==pins['kore-manifest.json']];req(len(vr)==1,'Kore receipt');kind='accepted_kore';job=jobs[0]
  else:
   jobs=[j for j in m['jobs'] if j['id'].startswith(q['id']+'.') and j['text']==z['text'] and j['voice']==z['voice'] and j['sha256']==actual and j['role']==('p'+str(i+1))];req(len(jobs)==1,'student manifest');job=jobs[0];kind='student_media'
  changes=[]
  if i<2:
   req('speed' not in z and 'ambience' not in z,'normal fields present');req(kore or ('speed' not in job and 'bed_file' not in job),'normal dry');z['speed']='normal';z['ambience']=False;changes+=['speed','ambience']
  if explicit:
   req('speaker' not in z,'speaker exists');z['speaker']='staff';changes.append('speaker')
  entries.append({'question_id':q['id'],'phrasing_id':z['id'],'text':z['text'],'voice':z['voice'],'audio_sha256':actual,'source':kind,'source_job':job,'added_fields':changes,'question_receipt':sq['receipt'],'speaker_context':context if explicit else None})
req(sum('speed' in x['added_fields'] for x in entries)==14 and sum('speaker' in x['added_fields'] for x in entries)==6,'count');req(after['schemaVersion']==before['schemaVersion'] and after['revision']==before['revision'],'schema or revision');out=(json.dumps(after,ensure_ascii=False,indent=2)+'\n').encode();prior_audio={f.name:sha(f) for f in (P/'audio').iterdir() if f.is_file()};req(len(prior_audio)==56,'audio count')
for n,b in [('scene-before.json',old),('scene-after.json',out),('sidecar-before.json',side),('readme-before.md',readme)]:
 with (D/n).open('xb') as f:f.write(b)
logs={}
for label,data in [('before',old),('after',out)]:
 with tempfile.TemporaryDirectory() as tmp:
  t=Path(tmp);(t/'clinic-reception.json').write_bytes(data);shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(D/'validator-e2272e6.mjs'),'--dir',tmp,'--allow-schema4'],capture_output=True,text=True);b=(f'exit {r.returncode}\n'+r.stdout+r.stderr).encode();req(r.returncode==1,'validator')
  with (D/('validator-'+label+'.log')).open('xb') as f:f.write(b)
  logs[label]={'exit':r.returncode,'sha256':h(b),'errors':len(b.splitlines())-1}
e={'status':'authoring_only_pending_independent_review_not_publishable','before_scene_sha256':h(old),'after_scene_sha256':h(out),'before_sidecar_sha256':h(side),'before_readme_sha256':h(readme),'source_files_sha256':pins,'receipt_path':str(receipt.relative_to(ROOT)),'receipt_sha256':sha(receipt),'voice_receipt_path':str(voice.relative_to(ROOT)),'voice_receipt_sha256':sha(voice),'audio_evidence_sha256':sha(P/'audio-evidence.json'),'all_prior_audio_sha256':prior_audio,'changes':entries,'validator':logs,'limits':['historical user decisions remain scoped to their actual reviewed versions','Kore normal is requested rate and dry production, not measured speed','staff only for explicit first-visit and next reception contexts; role display and answer leakage untested','wait new p3 has no final mixed audio and remains untouched','insurance latest text and new choice IDs preserved, no legal or release claim']}
ep=D/'evidence.json'
with ep.open('x') as f:json.dump(e,f,ensure_ascii=False,indent=2);f.write('\n')
req((P/'scene-working.json').read_bytes()==old and (P/'review-sidecar.json').read_bytes()==side and (P/'README.md').read_bytes()==readme,'concurrent change');(P/'scene-working.json').write_bytes(out);req('reviewed_roles_metadata_2026_12_21' not in sidej,'existing binding');sidej['reviewed_roles_metadata_2026_12_21']={'evidence_path':'reviewed-roles-metadata-integrated-2026-12-21/evidence.json','evidence_sha256':sha(ep),'prior_scene_sha256':h(old),'current_scene_sha256':h(out),'scope':'source production metadata is a proposal; historical receipts remain scoped to prior question versions'};(P/'review-sidecar.json').write_text(json.dumps(sidej,ensure_ascii=False,indent=2)+'\n')
with (P/'README.md').open('a') as f:f.write('\n## 2026-12-21 固定來源角色與語速資料\n\n現行主稿 SHA `'+h(out)+'`（前版 `'+h(old)+'`）；schema 3/revision 不變。首診與下次預約兩題來源明示櫃台職員，六句加 staff；其餘不推定職員。七題 p1/p2 共14句依固定清冊加 normal／無音床，其中兩段是使用者已接受的 Kore p2，1.0 為合成請求值、非聲學實測；所有 p3 原樣保留。wait 新 p3 仍無音、未把乾聲冒充混音；最新保險文案及提案選項 ID 不變。\n\n[逐筆證據](reviewed-roles-metadata-integrated-2026-12-21/evidence.json) SHA `'+sha(ep)+'`；現行側車 SHA `'+sha(P/'review-sidecar.json')+'`。歷史稿、側車、README 與 56 個原音 bytes 均保留；歷史收件不擴為新角色、UI 或音權審核。固定 e2272e6 validator 使用原音、無詞表，前 '+str(logs['before']['errors'])+'／後 '+str(logs['after']['errors'])+' 項均 exit 1；本稿不可發布，題前角色顯示／盲測、音權、ID與進度、App 均待驗；未播放或解碼。\n')
print('scene',h(out),'evidence',sha(ep),'sidecar',sha(P/'review-sidecar.json'),'validation',logs)
