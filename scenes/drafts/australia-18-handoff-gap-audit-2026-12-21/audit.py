import argparse,hashlib,json,pathlib,subprocess,tempfile,shutil
D=pathlib.Path(__file__).resolve().parent;ROOT=D.parents[2];draft=ROOT/'scenes/drafts'
parser=argparse.ArgumentParser()
parser.add_argument('--validator', type=pathlib.Path, default=pathlib.Path('/Users/rex/.codex/worktrees/scene-readonly-screen-ios-20261221/tuji-ios/scripts/scenes/validate-scenes.mjs'))
validator=parser.parse_args().validator
expected='f1a9eab227959eea323fdc691dbbb457b3836357b2d281e63b12c88e5c5face2'
def sha(b):return hashlib.sha256(b).hexdigest()
if sha(validator.read_bytes())!=expected:raise ValueError('validator changed')
groups={'student':['au-university-enrolment','au-tutorial','au-bank-account','au-phone-sim','au-share-house-inspection','au-gp-reception'],'working-holiday':['au-job-interview','au-onboarding-paperwork','au-first-shift','au-cafe-barista-shift','au-restaurant-floor-shift','au-hotel-housekeeping-shift'],'travel':['au-airport-train','au-cafe-order','au-pub-order','au-supermarket-self-checkout','au-hostel-check-in','au-beach-lifeguard']}
output=[]
for audience,ids in groups.items():
 for id in ids:
  root=draft/(id+'-authoring-work');f=root/'scene-working.json';raw=f.read_bytes();scene=json.loads(raw)
  if scene['id']!=id:raise ValueError(id+' id mismatch')
  with tempfile.TemporaryDirectory() as tmp:
   d=pathlib.Path(tmp);(d/(id+'.json')).write_bytes(raw);shutil.copytree(root/'audio',d/'audio');run=subprocess.run(['node',str(validator),'--dir',str(d),'--allow-schema4'],capture_output=True,text=True)
  q=scene['questions'];missing=[x['id'].split('.')[-1] for x in q if not isinstance(x.get('wordIds'),list)];empty=[x['id'].split('.')[-1] for x in q if isinstance(x.get('wordIds'),list) and not x['wordIds']]; fields=[]
  for question in q:
   for i,p in enumerate(question.get('phrasings',[]),1):
    miss=[k for k in ('id','role','speaker','speed','ambience') if k not in p]
    if miss:fields.append(f"{question['id'].split('.')[-1]}/p{i}:"+','.join(miss))
  output.append({'id':id,'sha256':sha(raw),'schema':scene.get('schemaVersion'),'destination':scene.get('destination'),'audience':scene.get('audience',{}).get('primary'),'expected_audience':audience,'access':scene.get('access'),'expected_access':'free' if audience=='student' else 'lifetime','questions':len(q),'missing_wordIds':missing,'empty_wordIds':empty,'missing_phrasing_fields':fields,'validator_exit':run.returncode,'validator_errors':(run.stdout+run.stderr).splitlines()})
print(json.dumps({'validator_sha256':expected,'scope':'Australian working drafts; no word list; no audio playback; publication held','scenes':output},ensure_ascii=False,indent=2))
