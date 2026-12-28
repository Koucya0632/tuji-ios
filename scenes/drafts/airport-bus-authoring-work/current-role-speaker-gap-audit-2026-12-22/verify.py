import pathlib,json,hashlib,subprocess,tempfile
D=pathlib.Path(__file__).resolve().parent;P=D.parent;candidate=pathlib.Path('/Users/rex/Desktop/tuji/docs/content/scenes-three-audiences/native-airport-bus-v5-candidate-v2-2026-12-10/DO-NOT-SHIP-candidate/DO-NOT-SHIP-airport-bus.json')
H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def need(c,m):
 if not c:raise ValueError(m)
need(H(D/'evidence.json')=='7c9209842af8b2fd9bbf13837387b792481b7b6a6b23f3c2eb2913c543f55f3c','evidence');need(H(D/'validator.mjs')=='4839d6f8a01676ebf9cc16e64a0219202224ac91803ab029c70df999c02673e9','validator');need(H(candidate)=='55be47a29d117d2c526b221d5918d8a2bf530a11c419dbad6e37cc3bf9253f76','source candidate');e=json.loads((D/'evidence.json').read_text());
for f,k in [('scene-working.json','scene_sha256'),('review-sidecar.json','sidecar_sha256'),('accepted-question-review-original.json','receipt_sha256')]:need(H(P/f)==e[k],f)
s=json.loads((P/'scene-working.json').read_text());side=json.loads((P/'review-sidecar.json').read_text());receipt=json.loads((P/'accepted-question-review-original.json').read_text());cand=json.loads(candidate.read_text());need(len(s['questions'])==len(e['questions'])==6,'count')
for q,row in zip(s['questions'],e['questions']):
 ref=next(x for x in side['questions'] if x['id']==q['id']);old=next(x for x in cand['questions'] if x['id']==q['id']);need([x['text'] for x in q['phrasings']]==ref['review_text']['三種問法'],'receipt texts');need(ref['receipt']==row['receipt'] and ref['receipt'] in receipt['entries'] and ref['receipt']['status']=='可採用','receipt');need(q['id']==row['id'] and q['goal']==row['goal'] and 'wordIds' not in q and not row['wordIds_present'],'question');need([{'id':x['id'],'text':x['text'],'role':x.get('role'),'speaker':x.get('speaker'),'audio':x.get('audio')} for x in q['phrasings']]==row['phrasings'],'fields');need([(x['text'],x['role'],x['speaker']) for x in q['phrasings']]==[(x['text'],x['role'],x['speaker']) for x in old['phrasings']],'source schedule')
need({f.name:H(f) for f in (P/'audio').iterdir() if f.is_file()}==e['audio_sha256'],'audio')
with tempfile.TemporaryDirectory() as td:
 t=pathlib.Path(td);(t/'airport-bus.json').write_bytes((P/'scene-working.json').read_bytes());(t/'audio').symlink_to(P/'audio',target_is_directory=True);r=subprocess.run(['node',str(D/'validator.mjs'),'--dir',td],capture_output=True,text=True);out='exit '+str(r.returncode)+'\n'+r.stdout+r.stderr;need(r.returncode==1 and out==(D/'validator.log').read_text(),'validator output')
print('6 receipts, 18 existing role/speaker vs prior candidate, audio hashes and validator verified; no playback')
