import hashlib,json,xml.etree.ElementTree as ET
from pathlib import Path
D=Path(__file__).resolve().parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def need(v,msg):
 if not v:raise ValueError(msg)
e=json.loads((D/'evidence.json').read_text())
need(len(e['hashes'])==9,'expected nine source artifacts')
for name,h in e['hashes'].items():need(sha(D/name)==h,'bytes '+name)
data=json.loads((D/'source-data.json').read_text());manifest=json.loads((D/'source-manifest.json').read_text());side=json.loads((D/'sidecar-snapshot.json').read_text());receipt=json.loads((D/'review-receipt.json').read_text());scene=json.loads((D/'scene-snapshot.json').read_text());key='shift-requests.read-roster';original=next(x for x in data['questions'] if x['id']==key);row=next(x for x in side['questions'] if x['id']==key);q=next(x for x in scene['questions'] if x['id']==key)
need(original==row['source_complete_question'] and row['receipt']==e['receipt'] and e['receipt'] in receipt['entries'] and e['receipt']['status']=='可採用','source receipt')
need(side['source_data_sha256']==e['hashes']['source-data.json']==manifest['files']['data.json'] and side['manifest_sha256']==e['hashes']['source-manifest.json'] and manifest['versions'][key]==e['receipt']['version_sha256'],'source pins');need(manifest['files']['roster.png']==e['hashes']['roster.png'],'roster image')
need(q['kind']=='screen' and q['phrasings']==[] and q['response']=={'text':''},'current snapshot scope');need(q['goal']=={k:v['before'] for k,v in original['context'].items()},'prompt')
for lang in ['zh-Hant','zh-Hans','en']:need([{ 'id':c['id'],'text':c['text'][lang]} for c in q['choices']]==original['context'][lang]['choices'],'choice '+lang)
need(next(x['id'] for x in q['choices'] if x['correct'])=='a','correct')
need(e['source_screens']==original['review_text']['screens'] and len(e['source_screens'])==3,'source screens')
for i,s in enumerate(e['source_screens'],1):
 name=f'read-roster-screen{i}.svg';need(s['sha256']==manifest['files'][name]==e['hashes'][name],'svg pin');root=ET.parse(D/name).getroot();need(root.get('viewBox')=='0 0 900 700','viewBox');texts=[''.join(t.itertext()) for t in root.iter() if t.tag.endswith('text')];need(s['target_prompt'] in texts and '17:00–21:00' in texts,'prompt/Friday');
 for pos in ['A','B','C']:
  cid=s['position_to_choice_id'][pos];choice=next(c for c in q['choices'] if c['id']==cid);need(f'{pos}. {choice["text"]["en"]}' in texts,'position '+pos)
need(all(not x.get('audio_path') for x in original['review_text']['prompts']),'silent source')
print('OK: nine fixed files, accepted same-version receipt, full source/sidecar, 3 SVG and position maps; no UI, rights or device proof')
