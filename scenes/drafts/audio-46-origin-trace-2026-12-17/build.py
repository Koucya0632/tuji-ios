# coding: utf-8
import json,hashlib
from pathlib import Path
D=Path(__file__).resolve().parent;draft=D.parent;repo=Path('/Users/rex/Desktop/tuji');content=repo/'docs/content';three=content/'scenes-three-audiences'
def digest(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def load(p):return json.loads(p.read_text())
pins={
 'integrated':three/'accepted-review-integration-2026-12-15/DO-NOT-SHIP-calibration-integrated-v2.json',
 'selection':three/'audio-selection-v4/manifest.json', 'final_mix':three/'final-mix-v1/manifest.json',
 'snapshot':three/'review-intake-2026-12-04-0025/snapshot.json',
 'travel_manifest':content/'scenes-au-travel-01/audio-v2/manifest.json',
 'fee_manifest':content/'scenes-au-travel-01/audio-fee-v1/manifest.json',
 'fee_trace':three/'remaining-audio-au-travel-surcharge-origin-2026-12-16/evidence.json',
 'fee_review':three/'remaining-audio-au-travel-surcharge-origin-2026-12-16/independent-review.md',
 'cafe_receipt':three/'au-realistic-silent-review-intake-2026-12-07/originals/tuji-au-cafe-realistic-v5-review.json',
 'help_receipt':three/'au-realistic-silent-review-intake-2026-12-07/originals/tuji-au-supermarket-help-realistic-v2-review.json'}
d={k:load(v) for k,v in pins.items() if v.suffix=='.json'};integr=d['integrated'];select=d['selection'];mix=d['final_mix'];snap=d['snapshot'];travel=d['travel_manifest'];fee=d['fee_manifest'];pins_out={k:{'path':str(p.relative_to(repo)),'sha256':digest(p)} for k,p in pins.items()};records=[]
qs={}
for bi,batch in enumerate(snap):
 for si,scene in enumerate(batch['scenes']):
  for qi,q in enumerate(scene['questions']):qs[q['id']]=(q,f'/{bi}/scenes/{si}/questions/{qi}')
airport_index=next(i for i,x in enumerate(integr['scenes']) if x['scene_id']=='au-airport-train');airport=integr['scenes'][airport_index];airqs={q['question_id_candidate']:q for q in airport['questions']}
for sc in ['au-airport-train','au-cafe-order','au-supermarket-self-checkout']:
 wd=draft/(sc+'-authoring-work');ep=wd/'audio-evidence.json';clips=load(ep)['clips'];pins_out[sc+'_audio_evidence']={'path':str(ep.relative_to(draft)),'sha256':digest(ep)}
 for ci,c in enumerate(clips):
  qid=c['question_id'];text=c['text'];wanted=c['sha256'];wf=wd/'audio'/c['working_file'];assert digest(wf)==wanted
  row={'scene_id':sc,'question_id':qid,'text':text,'voice_as_recorded':c.get('voice'),'selected_sha256':wanted,'working_evidence_pointer':f'{sc}-authoring-work/audio-evidence.json#/clips/{ci}','working_file':f'{sc}-authoring-work/audio/{c["working_file"]}','working_bytes_sha256_match':True,'source_path':None,'source_file_sha256_match':None,'generation_proved':False,'rights_or_listening_proved':False,'limits':[]}
  if sc=='au-airport-train':
   q=airqs[qid];i=next(i for i,x in enumerate(airport['questions']) if x['question_id_candidate']==qid);choices=[(f'/scenes/{airport_index}/questions/{i}/variants/{j}',x.get('text'),x.get('audio'),x.get('id')) for j,x in enumerate(q['variants']) if x.get('mode')=='audio'];sr=q.get('spoken_response');
   if sr:choices.append((f'/scenes/{airport_index}/questions/{i}/spoken_response',sr['text'],sr['audio'],qid+'.response'))
   found=[x for x in choices if x[1]==text and x[2] and x[2]['sha256']==wanted];assert len(found)==1,(qid,text,len(found));ptr,_,asset,media=found[0];row.update({'source_pointer':ptr,'source_path':'docs/content/scenes-three-audiences/'+asset['path'],'source_text':text,'accepted_integrated_sha256':pins_out['integrated']['sha256'],'candidate_media_id':media})
   orig=three/asset['path'];row['source_file_sha256_match']=digest(orig)==wanted if orig.is_file() else None
   media_id=(media+'.mp3');sel=[(j,x) for j,x in enumerate(select['entries']) if x['media_id']==media_id and x.get('text')==text];row['selection_matches']=[{'pointer':f'/entries/{j}','entry':x} for j,x in sel]
   mixes=[(j,x) for j,x in enumerate(mix['mixes']) if x['media_id']==media_id and x.get('voice_text')==text and x.get('output_sha256')==wanted];row['mix_matches']=[{'pointer':f'/mixes/{j}','entry':x} for j,x in mixes]
   row['limits'].append('清冊記錄選音或混音，非帳戶/API實際呼叫及商業授權證明。')
   if media.endswith('.p3') and not mixes:row['limits'].append('未在固定最終混音清冊找到同 ID／文字／成品 SHA，待查。')
  else:
   q,qptr=qs[qid];found=[(j,x) for j,x in enumerate(q['audio']) if x.get('transcript_verified')==text and x.get('sha256')==wanted];assert len(found)==1,(qid,text,len(found));j,a=found[0];row.update({'source_pointer':qptr+f'/audio/{j}','source_path':'docs/content/'+a['path'],'snapshot_version_sha256':q.get('version_sha256'),'snapshot_source_sha256':q.get('source_sha256'),'source_text':a['transcript_verified'],'snapshot_sha256':pins_out['snapshot']['sha256']});orig=content/a['path'];row['source_file_sha256_match']=digest(orig)==wanted if orig.is_file() else None
   manifests=[('travel_manifest',travel),('fee_manifest',fee)];hits=[]
   for key,doc in manifests:
    for ei,ent in enumerate(doc.get('entries',[])):
     if ent.get('question_id')!=qid:continue
     for pi,item in enumerate(ent.get('phrasing',[])):
      if item.get('sha256')==wanted and item.get('text')==text:hits.append({'manifest':key,'pointer':f'/entries/{ei}/phrasing/{pi}','entry':item,'voice':ent.get('voice')})
     item=ent.get('response') or {}
     if item.get('sha256')==wanted and item.get('text')==text:hits.append({'manifest':key,'pointer':f'/entries/{ei}/response','entry':item,'voice':ent.get('voice')})
     item=ent.get('p3_mix') or {}; p3=next((z for z in ent.get('phrasing',[]) if z.get('kind')=='p3' and z.get('text')==text),None)
     if item.get('sha256')==wanted and p3:hits.append({'manifest':key,'pointer':f'/entries/{ei}/p3_mix','entry':item,'p3_text_pointer':f'/entries/{ei}/phrasing/{ent["phrasing"].index(p3)}','p3_text_entry':p3,'voice':ent.get('voice')})
   row['production_manifest_matches']=hits;row['limits'].append('清冊／題版及成品對應不證原始 TTS 回傳、實際帳戶、合約或聽審。')
   if qid=='au-cafe-order.surcharge-pending' and any(h['pointer'].endswith('/p3_mix') for h in hits):row['limits'].append('既有獨審追查：p3 處理前 TTS 原始回傳與 SHA 未找到；僅處理後乾聲及相關清冊可追。')
   if qid=='au-cafe-order.order':row['limits'].append('v5 圖像清冊 source_version 與使用者匯出不同；本對照不認定跨版採用。')
  records.append(row)
assert len(records)==46
report={'scope':'46 missing-source associations, source pointers are selected asset provenance, not proof of original generation','source_pins':pins_out,'records':records}
output=D/'evidence.json'
text=json.dumps(report,ensure_ascii=False,indent=2)+'\n'
if output.exists():
 assert output.read_text()==text,'existing evidence differs; refuse overwrite'
else:output.write_text(text)
print('46 records; paths located:',sum(x['source_path'] is not None for x in records),'bytes matching:',sum(x['source_file_sha256_match'] is True for x in records),'source missing:',sum(x['source_file_sha256_match'] is None for x in records),'source mismatch:',sum(x['source_file_sha256_match'] is False for x in records),'manifest matched:',sum(bool(x.get('selection_matches') or x.get('production_manifest_matches')) for x in records))
