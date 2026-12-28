import hashlib,json,pathlib,sys
p=pathlib.Path(__file__).resolve().parent; w=p.parent
h=lambda x:hashlib.sha256(x.read_bytes()).hexdigest()
def need(v,msg):
 if not v: raise ValueError(msg)
try:
 e=json.loads((p/'evidence.json').read_text());need(h(p/'scene-before.json')==e['scene_before_sha256'],'before');need(h(p/'scene-candidate.json')==e['scene_candidate_sha256'],'candidate');need(h(w/'review-sidecar.json')==e['sidecar_sha256'],'sidecar')
 a=json.loads((p/'scene-before.json').read_text());b=json.loads((p/'scene-candidate.json').read_text());side=json.loads((w/'review-sidecar.json').read_text());rs={q['id']:q for q in side['questions']};need(b['schemaVersion']==4 and a['schemaVersion']==3,'schema');b['schemaVersion']=3
 found=[]
 for q in b['questions']:
  if 'beforeQuestion' in q:
   r=rs[q['id']];need(r['receipt']['status']=='可採用' and r['version_sha256']==e['receipt_versions'][q['id']],'receipt');need(q['beforeQuestion']==q['goal']==r['context']==r['candidate_reviewed_context']['before'],'context');texts=r['review_text'].get('三種問法') or [x['text'] for x in r['review_text']['phrasings']];need([x['text'] for x in q['phrasings']]==texts,'phrasing');del q['beforeQuestion'];found.append(q['id'])
 need(found==e['candidate_questions'] and b==a,'reverse difference');need({x.name for x in (w/'audio').glob('*.mp3')}==set(e['audio_sha256']),'audio set')
 for n,v in e['audio_sha256'].items():need(h(w/'audio'/n)==v,'audio hash')
 print('OK: historical source, five contexts, reverse and 24 audio bytes; no UI, privacy, listening or rights approval')
except (OSError,ValueError,KeyError,TypeError) as ex:
 print('FAIL:',ex,file=sys.stderr);sys.exit(1)
