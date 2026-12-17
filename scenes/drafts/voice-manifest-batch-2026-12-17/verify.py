# coding: utf-8
import hashlib,json
from pathlib import Path
batch=Path(__file__).resolve().parent;draft=batch.parent;repo=Path('/Users/rex/Desktop/tuji');e=json.loads((batch/'evidence.json').read_text());sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def pointer(doc,ptr):
 for x in ptr.strip('/').split('/'):doc=doc[int(x)] if isinstance(doc,list) else doc[x.replace('~1','/').replace('~0','~')]
 return doc
for pin in e['source_pins'].values():assert sha(repo/pin['path'])==pin['sha256']
for state in e['states']:
 p=draft/(state['scene']+'-authoring-work');assert sha(p/'scene-working.json')==state['scene_sha_after'];assert sha(p/'review-sidecar.json')==state['receipt_sidecar_sha256'];assert sha(p/'audio-evidence.json')==state['audio_evidence_sha256'];assert sha(p/'validator.log')==state['validator_sha_after']
for row in e['changes']:
 p=draft/(row['scene']+'-authoring-work');scene=json.loads((p/'scene-working.json').read_text());q=next(x for x in scene['questions'] if x['id']==row['question_id']);phrase=q['phrasings'][row['phrasing_index']];assert phrase['text']==row['text'] and phrase['voice']==row['voice_as_recorded'];clips=json.loads((p/'audio-evidence.json').read_text())['clips'];a=[x for x in clips if x.get('question_id')==row['question_id'] and x.get('index')==row['phrasing_index'] and x.get('sha256')==row['selected_sha256'] and x.get('text')==row['text']];assert len(a)==1 and sha(p/'audio'/a[0]['working_file'])==row['selected_sha256']
 side=json.loads((p/'review-sidecar.json').read_text());s=next(x for x in side['questions'] if x.get('id')==row['question_id']);assert s['version_sha256']==row['review_version'] and s['source_version']==row['source_version'] and s['receipt']==row['receipt'] and row['receipt']['status']=='可採用'
 for chain in row['evidence']:
  for hit in chain:
   f=repo/hit['manifest'];assert sha(f)==hit['manifest_sha256'];assert pointer(json.loads(f.read_text()),hit['pointer'])==hit['record']
  packed=json.dumps(chain,ensure_ascii=False);assert row['selected_sha256'] in packed and row['voice_as_recorded'] in packed
assert len(e['changes'])==140 and len(e['states'])==10 and len(e['unresolved'])==34
print('verified 140 rows, 10 scenes, 34 retained unknowns; no audio playback/decoding')
