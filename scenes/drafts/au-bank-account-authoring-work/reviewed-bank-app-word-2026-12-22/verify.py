import copy, hashlib, json, shutil, subprocess, tempfile
from pathlib import Path
D=Path(__file__).resolve().parent
P=D.parent
ROOT=D.parents[3]
def sha(p): return hashlib.sha256(p.read_bytes()).hexdigest()
def need(value, label):
    if not value: raise ValueError(label)
e=json.loads((D/'evidence.json').read_text())
for filename,key in [('scene-before.json','before_sha256'),('scene-after.json','after_sha256'),('sidecar-before.json','sidecar_sha256'),('public-zh-en.json','snapshot_sha256'),('validator.mjs','validator_sha256')]:
    need(sha(D/filename)==e[key],filename)
need(sha(P/'scene-working.json')==e['after_sha256'],'current scene changed')
need(sha(P/'review-sidecar.json')==e['sidecar_sha256'],'current sidecar changed')
before=json.loads((D/'scene-before.json').read_text()); after=json.loads((D/'scene-after.json').read_text()); side=json.loads((D/'sidecar-before.json').read_text())
q=next(q for q in after['questions'] if q['id']=='au-bank-account.app'); row=next(q for q in side['questions'] if q['id']=='au-bank-account.app')
need(q['wordIds']==['app'] and q['wordReveal']=='afterResolution','word and timing')
need(all('app' in p['text'].lower() for p in q['phrasings']),'three phrasings')
ref=row['source_question']['review_text'];need(ref['phrasings']==[p['text'] for p in q['phrasings']],'source texts')
need(ref['choices']==[{'id':c['id'],'zh-Hant':c['text']['zh-Hant'],'zh-Hans':c['text']['zh-Hans']} for c in q['choices']],'choices')
need(ref['correct_choice_id_internal']==next(c['id'] for c in q['choices'] if c['correct']),'answer')
need(all('app' in c['text'][language].lower() for c in q['choices'] for language in ['zh-Hant','zh-Hans']),'choice app')
receipt=ROOT/e['receipt_path'];need(sha(receipt)==e['receipt_sha256'] and row['receipt']==e['receipt'] and e['receipt'] in json.loads(receipt.read_text())['entries'] and e['receipt']['status']=='可採用','receipt')
snapshot=json.loads((D/'public-zh-en.json').read_text());need(snapshot['total']==len(snapshot['words'])==1488,'snapshot count');need([x for x in snapshot['words'] if x['id']=='app']==[e['word']],'app row')
reverse=copy.deepcopy(after); reverse['schemaVersion']=3; x=next(q for q in reverse['questions'] if q['id']=='au-bank-account.app');x.pop('wordIds');x.pop('wordReveal');need(reverse==before and before['revision']==after['revision'],'reverse')
need({x.name for x in (P/'audio').glob('*.mp3')}==set(e['audio_files']),'audio set')
for name,digest in e['audio_files'].items():need(sha(P/'audio'/name)==digest,'audio '+name)
for phase in ['before','after']:
    with tempfile.TemporaryDirectory() as td:
        t=Path(td);shutil.copyfile(D/f'scene-{phase}.json',t/'au-bank-account.json');shutil.copytree(P/'audio',t/'audio')
        proc=subprocess.run(['node',str(D/'validator.mjs'),'--dir',str(t),'--allow-schema4'],capture_output=True,text=True);out=(f'exit {proc.returncode}\n'+proc.stdout+proc.stderr).encode();need(proc.returncode==e['validator'][phase]['exit'] and hashlib.sha256(out).hexdigest()==e['validator'][phase]['sha256'] and out==(D/f'validator-{phase}.log').read_bytes(),'validator '+phase)
print('OK fixed snapshot, receipt, text/choices, reverse, audio; validator remains failing')
