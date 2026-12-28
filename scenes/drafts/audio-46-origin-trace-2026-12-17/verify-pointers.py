# coding: utf-8
import json
from pathlib import Path
p=Path(__file__).resolve().parent/'evidence.json';d=json.loads(p.read_text());base=Path('/Users/rex/Desktop/tuji');pins=d['source_pins']
def read(k):return json.loads((base/pins[k]['path']).read_text())
docs={k:read(k) for k in ['integrated','snapshot','selection','final_mix','travel_manifest','fee_manifest']}
def pointer(doc,ptr):
 for key in ptr.strip('/').split('/'):
  key=key.replace('~1','/').replace('~0','~');doc=doc[int(key)] if isinstance(doc,list) else doc[key]
 return doc
counts={'source':0,'selection':0,'mix':0,'production':0,'p3_text':0}
for x in d['records']:
 airport=x['scene_id']=='au-airport-train';obj=pointer(docs['integrated' if airport else 'snapshot'],x['source_pointer']);asset=obj['audio'] if airport else obj
 assert asset['sha256']==x['selected_sha256'] and (obj.get('text') if airport else obj.get('transcript_verified'))==x['text'];counts['source']+=1
 for hit in x.get('selection_matches',[]):
  assert pointer(docs['selection'],hit['pointer'])==hit['entry'];counts['selection']+=1
 for hit in x.get('mix_matches',[]):
  assert pointer(docs['final_mix'],hit['pointer'])==hit['entry'];counts['mix']+=1
 for hit in x.get('production_manifest_matches',[]):
  doc=docs[hit['manifest']];assert pointer(doc,hit['pointer'])==hit['entry'];counts['production']+=1
  if hit.get('p3_text_pointer'):
   assert pointer(doc,hit['p3_text_pointer'])==hit['p3_text_entry'];counts['p3_text']+=1
assert counts=={'source':46,'selection':18,'mix':5,'production':28,'p3_text':7},counts
print('pointer targets verified',counts)
