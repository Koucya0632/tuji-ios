import pathlib,json,hashlib,copy,subprocess,tempfile
D=pathlib.Path(__file__).resolve().parent;P=D.parent
H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def need(c,m):
 if not c:raise ValueError(m)
need(H(D/'fixed.json')=='e441aa87c477895c9b64762c2e365d40982a1e70b433f46914d2b1d935cee93a','fixed');e=json.loads((D/'fixed.json').read_text())
for f,h in e['files'].items():need(H(D/f)==h,f)
need(H(P/'scene-working.json')==e['files']['scene-before.json'] and H(P/'review-sidecar.json')==e['sidecar_sha256'] and H(P/'role-proposal-evidence-2026-12-18.json')==e['role_proposal_sha256'] and H(P/'move-in-three-staff-independent-2026-12-22/README.md')==e['move_in_independent_sha256'],'sources');b=json.loads((D/'scene-before.json').read_text());a=json.loads((D/'scene-after.json').read_text());side=json.loads((P/'review-sidecar.json').read_text());receipt=json.loads((D/'receipt.json').read_text());r=copy.deepcopy(a)
for qid in e['ids']:
 q=next(q for q in a['questions'] if q['id']==qid);ref=next(q for q in side['questions'] if q['id']==qid);need(ref['receipt'] in receipt['entries'] and ref['receipt']['status']=='可採用','receipt');need(q['goal']==ref['context'] and [x['text'] for x in q['phrasings']]==ref['review_text']['三種問法'],'question text');z=next(q for q in r['questions'] if q['id']==qid);need(len(z['phrasings'])==3,'question count');
 for ph in z['phrasings']:need(ph.pop('speaker')=='staff','speaker')
need(r==b,'reversible');need({f.name:H(f) for f in (P/'audio').iterdir() if f.is_file()}==e['audio'],'audio set')
for phase in ['before','after']:
 with tempfile.TemporaryDirectory() as td:
  t=pathlib.Path(td);(t/'real-estate-agent.json').write_bytes((D/('scene-'+phase+'.json')).read_bytes());(t/'audio').symlink_to(P/'audio',target_is_directory=True);z=subprocess.run(['node',str(D/'validator.mjs'),'--dir',td],capture_output=True,text=True);out='exit '+str(z.returncode)+'\n'+z.stdout+z.stderr;need(z.returncode==1 and out==(D/('validator-'+phase+'.log')).read_text(),'validator '+phase)
before=(D/'validator-before.log').read_text().splitlines();after=(D/'validator-after.log').read_text().splitlines();removed=[l for l in before if l not in after];added=[l for l in after if l not in before];need(len(removed)==9 and all('speaker must be one of' in x for x in removed) and len(added)==6 and all('review clerk voice must differ' in x for x in added),'validator diff');print('nine speaker fields reversible; three receipts/texts, audio hashes and validator diff verified')
