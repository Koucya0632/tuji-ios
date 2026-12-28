import copy,hashlib,json,pathlib,subprocess,tempfile
D=pathlib.Path(__file__).resolve().parent;P=D.parent
h=lambda b:hashlib.sha256(b).hexdigest()
def need(c,m):
 if not c:raise ValueError(m)
fixed=(D/'fixed.json').read_bytes()
need(h(fixed)=='c5481de77f1a7e151d4007a3723281a77da65979fe1fdce111035d18c8ebf5b8','fixed manifest')
e=json.loads(fixed)
for n in ('scene-before.json','scene-after.json','sidecar.json','receipt.json','validator.mjs'):need(h((D/n).read_bytes())==e[n],n)
need(h((P/'scene-working.json').read_bytes())==e['scene-before.json'],'live scene')
need(h((P/'review-sidecar.json').read_bytes())==e['sidecar.json'],'live sidecar')
b=json.loads((D/'scene-before.json').read_text());a=json.loads((D/'scene-after.json').read_text());s=json.loads((D/'sidecar.json').read_text());receipt=json.loads((D/'receipt.json').read_text());qid='station-transfer.transfer-station'
q=next(q for q in a['questions'] if q['id']==qid);ref=next(q for q in s['questions'] if q['id']==qid);r=copy.deepcopy(a);rq=next(q for q in r['questions'] if q['id']==qid)
need(rq.pop('wordReveal')=='afterResolution' and r==b and 'wordIds' not in q,'single reversible field and missing wordIds')
need(ref['receipt'] in receipt['entries'] and ref['receipt']['status']=='可採用','receipt')
t=ref['review_text'];need(q['goal']==t['learner_context'] and q['explanation']==t['feedback'] and [x['text'] for x in q['phrasings']]==[x['text'] for x in t['phrasings']] and [{'id':x['id'],'text':x['text']} for x in q['choices']]==t['choices'] and next(x['id'] for x in q['choices'] if x['correct'])==t['correct_choice_id_internal'],'question receipt')
need(all(next(x for x in b['questions'] if x['id']=='station-transfer.'+name).get('wordReveal')=='afterResolution' for name in ('gate','destination')),'prior reveal settings')
actual={f.name:h(f.read_bytes()) for f in (P/'audio').iterdir() if f.is_file()};need(actual==e['audio'],'audio hashes/set')
outputs=[]
for phase in ('before','after'):
 with tempfile.TemporaryDirectory() as td:
  dest=pathlib.Path(td);(dest/'station-transfer.json').write_bytes((D/('scene-'+phase+'.json')).read_bytes());(dest/'audio').symlink_to(P/'audio',target_is_directory=True)
  p=subprocess.run(['node',str(D/'validator.mjs'),'--dir',td,'--allow-schema4'],capture_output=True,text=True);out='exit '+str(p.returncode)+'\n'+p.stdout+p.stderr;need(p.returncode==1,'validator unexpectedly passes');outputs.append(out)
  need(out==(D/('validator-'+phase+'.log')).read_text(),phase+' validator output')
need(outputs[0]==outputs[1] and 'wordIds must be an array' in outputs[1],'validator differences')
print('single field reversible; receipt, 29 audio bytes and unchanged failing validator verified; no listening')
