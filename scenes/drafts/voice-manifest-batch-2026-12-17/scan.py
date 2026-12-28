import json,hashlib,collections
from pathlib import Path
root=Path('/Users/rex/Desktop/tuji/docs/content');draft=Path('scenes/drafts')
paths={'student':root/'scenes-jp-student-01/media-v1/manifest.json','wh4':root/'scenes-jp-wh-01/audio-draft-v4-manifest.json','wh5':root/'scenes-jp-wh-01/fast-mix-v5-manifest.json','travel':root/'scenes-jp-travel-01/media-production-v1/manifest-v2.json','cal':root/'scenes-three-audiences/audio-selection-v4/manifest.json','mix':root/'scenes-three-audiences/final-mix-v1/manifest.json'};docs={k:json.loads(p.read_text()) for k,p in paths.items()};results=[];miss=[]
for sp in sorted(draft.glob('*-authoring-work/scene-working.json')):
 scene=json.loads(sp.read_text());ep=sp.parent/'audio-evidence.json';side=sp.parent/'review-sidecar.json'
 if not ep.exists() or not side.exists():continue
 clips=json.loads(ep.read_text())['clips'];sq={x['id']:x for x in json.loads(side.read_text()).get('questions',[]) if 'id' in x}
 for q in scene['questions']:
  source=sq.get(q['id'],{});receipt=source.get('receipt'); receipt_ok=isinstance(receipt,dict) and receipt.get('status')=='可採用' and bool(source.get('version_sha256')) and receipt.get('version_sha256')==source.get('version_sha256') and receipt.get('source_version',receipt.get('source_sha256'))==source.get('source_version')
  for index,p in enumerate(q.get('phrasings',[])):
   if not p.get('text') or p.get('voice'):continue
   if not receipt_ok:miss.append((q['id'],index,'receipt'));continue
   entries=[x for x in clips if x.get('question_id')==q['id'] and x.get('index')==index and x.get('text')==p['text'] and x.get('sha256')];
   if len(entries)!=1:miss.append((q['id'],index,'clip'));continue
   a=entries[0]; f=sp.parent/'audio'/a['working_file'];
   if not f.is_file() or hashlib.sha256(f.read_bytes()).hexdigest()!=a['sha256']:miss.append((q['id'],index,'bytes'));continue
   media=f"{q['id']}.p{index+1}";hits=[]
   for key in ['student','wh4','travel']:
    for j,v in enumerate(docs[key]['jobs']):
     if v.get('id')==media and v.get('text',v.get('display_text'))==p['text'] and v.get('sha256')==a['sha256'] and isinstance(v.get('voice'),str):hits.append((key,f'/jobs/{j}',v['voice']))
   for j,v in enumerate(docs['wh5']['jobs']):
    if v.get('id')==media and v.get('text')==p['text'] and v.get('sha256')==a['sha256']:
     for k,d in enumerate(docs['wh4']['jobs']):
      if d.get('id')==media and d.get('text')==p['text'] and d.get('sha256')==v.get('source_audio_v4_sha256') and isinstance(d.get('voice'),str):hits.append(('wh5+wh4',f'/jobs/{j} + /jobs/{k}',d['voice']))
   for j,v in enumerate(docs['cal']['entries']):
    if v.get('media_id')==media+'.mp3' and v.get('text')==p['text'] and isinstance(v.get('voice'),str):
     direct=(v.get('candidate') or {}).get('sha256')==a['sha256'];mixed=any(m.get('media_id')==media+'.mp3' and m.get('voice_text')==p['text'] and m.get('output_sha256')==a['sha256'] and m.get('voice_sha256')==(v.get('user_accepted_fast_dry') or {}).get('sha256') for m in docs['mix']['mixes']);
     if direct or mixed:hits.append(('cal'+('+mix' if mixed else ''),f'/entries/{j}',v['voice']))
   voices=set(x[2] for x in hits)
   if len(voices)==1:results.append((str(sp.parent),q['id'],index,p['text'],a['sha256'],list(hits),source.get('version_sha256')))
   else:miss.append((q['id'],index,'no_match' if not voices else 'conflicting'))

if __name__=='__main__':
 print('matches',len(results),'unresolved',len(miss))
