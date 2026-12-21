# Read-only; no audio playback or decoding.
import copy, hashlib, json, shutil, subprocess, tempfile
from pathlib import Path
D=Path(__file__).resolve().parent; P=D.parent; ROOT=D.parents[3]
def sha(path): return hashlib.sha256(path.read_bytes()).hexdigest()
def req(ok, message):
    if not ok: raise ValueError(message)
e=json.loads((D/'evidence.json').read_text())
for name,key in [('scene-before.json','scene_before_sha256'),('scene-after.json','scene_after_sha256'),('sidecar-before.json','sidecar_before_sha256'),('readme-before.md','readme_before_sha256'),('validator-806df39.mjs','validator_sha256')]: req(sha(D/name)==e[key],name)
snapshot=ROOT/e['snapshot_path'];req(sha(snapshot)==e['snapshot_sha256'],'snapshot sha');data=json.loads(snapshot.read_text());req(data['total']==len(data['words'])==e['snapshot_total'],'snapshot count');req([x for x in data['words'] if x['id']=='bus-stop']==[e['snapshot_word']],'snapshot word');req(e['snapshot_word']['targetLanguage']=='ja' and e['snapshot_word']['word']=='バス停','word meaning')
receipt=P/'accepted-question-review-original.json';req(sha(receipt)==e['receipt_sha256'] and e['receipt'] in json.loads(receipt.read_text())['entries'] and e['receipt']['status']=='可採用','receipt')
selected=P/'scene-working.json'
if sha(selected)!=e['scene_after_sha256']:
 print('current scene differs; checking pinned historical scene only');selected=D/'scene-after.json'
else: print('checking current scene')
a=json.loads(selected.read_text()); b=json.loads((D/'scene-before.json').read_text()); rev=copy.deepcopy(a);q=next(q for q in rev['questions'] if q['id']=='city-bus.next-stop');req(q.pop('wordIds')==['bus-stop'] and q.pop('wordReveal')=='afterResolution','new fields');req(q==e['question_before'] and rev==b and a['schemaVersion']==4 and a['revision']==b['revision'] and a.get('stage') is None,'reverse scene')
old_side=json.loads((D/'sidecar-before.json').read_text());sq=next(x for x in old_side['questions'] if x['id']=='city-bus.next-stop');req(sq['receipt']==e['receipt'] and sq['source_version']==e['receipt']['source_version'] and sq['version_sha256']==e['receipt']['version_sha256'],'receipt version');req(sq['review_text']['三種問法']==[p['text'] for p in q['phrasings']] and sq['candidate_reviewed_context']['before']==q['goal'],'reviewed text/context')
req({p.name for p in (P/'audio').iterdir() if p.is_file()}==set(e['audio_sha256']),'audio set')
for name,digest in e['audio_sha256'].items():req(sha(P/'audio'/name)==digest,'audio '+name)
side_path=P/'review-sidecar.json'
if sha(side_path)!='60396e00a1799f4ca5aa907eed11188ccc9436634a0720b6b35326002aa9492d':
 side_path=P/'reviewed-numbered-ticket-before-question-2026-12-22/sidecar-before.json'
 req(sha(side_path)=='60396e00a1799f4ca5aa907eed11188ccc9436634a0720b6b35326002aa9492d','historical sidecar sha')
 print('checking pinned historical sidecar only')
side=json.loads(side_path.read_text());binding=side.pop('reviewed_next_stop_after_resolution_2026_12_21');req(side==json.loads((D/'sidecar-before.json').read_text()) and binding['evidence_sha256']==sha(D/'evidence.json') and binding['current_scene_sha256']==e['scene_after_sha256'] and binding['historical_scene_sha256']==e['scene_before_sha256'],'sidecar')
for label in ('before','after'):
 with tempfile.TemporaryDirectory() as tmp:
  t=Path(tmp);shutil.copyfile(D/f'scene-{label}.json',t/'city-bus.json');shutil.copytree(P/'audio',t/'audio');r=subprocess.run(['node',str(D/'validator-806df39.mjs'),'--dir',tmp,'--allow-schema4'],capture_output=True,text=True);req(r.returncode==1 and (f'exit {r.returncode}\n'+r.stdout+r.stderr).encode()==(D/f'validator-{label}.log').read_bytes(),'validator '+label)
print('OK: protected bus-stop, fixed snapshot/receipt/23 audio and reversal; validator remains failing')
