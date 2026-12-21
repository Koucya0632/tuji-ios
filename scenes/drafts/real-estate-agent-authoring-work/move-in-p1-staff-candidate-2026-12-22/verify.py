import pathlib,json,hashlib,copy,subprocess,tempfile
D=pathlib.Path(__file__).resolve().parent;P=D.parent
H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def need(c,m):
 if not c:raise ValueError(m)
need(H(D/'fixed.json')=='b52888e52a46668a4647f60a557e99fb9a4363bcd0577ed95c4d5eb4e124c582','fixed');e=json.loads((D/'fixed.json').read_text())
for f,v in e['files'].items():need(H(D/f)==v,f)
need(H(P/'scene-working.json')==e['files']['scene-before.json'] and H(P/'review-sidecar.json')==e['sidecar_sha256'],'current source');b=json.loads((D/'scene-before.json').read_text());a=json.loads((D/'scene-after.json').read_text());side=json.loads((P/'review-sidecar.json').read_text());receipt=json.loads((D/'receipt.json').read_text());qid='real-estate-agent.move-in';q=next(q for q in a['questions'] if q['id']==qid);ref=next(q for q in side['questions'] if q['id']==qid);p1=next(x for x in q['phrasings'] if x['id']==qid+'.p1');need(ref['receipt'] in receipt['entries'] and ref['receipt']['status']=='可採用','receipt');need(q['goal']==ref['context'] and [x['text'] for x in q['phrasings']]==ref['review_text']['三種問法'] and p1['text']=='いつごろ入居したいですか。','source mapping');r=copy.deepcopy(a);z=next(x for x in next(q for q in r['questions'] if q['id']==qid)['phrasings'] if x['id']==qid+'.p1');need(z.pop('speaker')=='staff' and r==b,'reversible');need({f.name:H(f) for f in (P/'audio').iterdir() if f.is_file()}==e['audio'],'audio set')
for phase in ['before','after']:
 with tempfile.TemporaryDirectory() as td:
  t=pathlib.Path(td);(t/'real-estate-agent.json').write_bytes((D/('scene-'+phase+'.json')).read_bytes());(t/'audio').symlink_to(P/'audio',target_is_directory=True);z=subprocess.run(['node',str(D/'validator.mjs'),'--dir',td],capture_output=True,text=True);out='exit '+str(z.returncode)+'\n'+z.stdout+z.stderr;need(z.returncode==1 and out==(D/('validator-'+phase+'.log')).read_text(),'validator '+phase)
before=(D/'validator-before.log').read_text().splitlines();after=(D/'validator-after.log').read_text().splitlines();need(len(before)==len(after)+1 and [l for l in before if l not in after]==['real-estate-agent.move-in.p1: speaker must be one of clerk | staff | register | screen, got undefined'],'validator diff');print('single speaker field reversible; receipt text, audio hashes and one fewer validator error verified')
