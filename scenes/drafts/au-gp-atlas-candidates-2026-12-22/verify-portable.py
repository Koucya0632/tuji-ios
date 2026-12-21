import hashlib,json,subprocess,sys
from pathlib import Path
D=Path(__file__).resolve().parent
def require(v,m):
 if not v:raise ValueError(m)
def read(n):return json.loads((D/n).read_text())
def sha(n):return hashlib.sha256((D/n).read_bytes()).hexdigest()
pins={'dedup-scan.json':'8214ec26afe8e81273cfdf21daff96a3a7afaced6332ea6c3c381fb954cae2d3','candidates.json':'e15b737951d8498906af1dc1c5b92782efd8cd9fef8bb980d66440fae92848b5','scene-source.json':'10964dea73dbcb27c143dd8160e1c9ff76620ee97e3621549694a7d627e3852b','sidecar-source.json':'44deba77583799876ea4ffc8e381abd7e56de361e3ae07bf720b6126118c2dc1','receipt.json':'1fa5ffb06c05def2ea2bba6dd800b40373e42277e9cb0e9ae207278ec242d7ed','prior-jp-first-visit.json':'ac00d623aed3f21d57073af3770ee660352c9e78e7514e278970ce3844c3f198','README.md':'7290ebc1fd51d3a7f5e5d024de23d4027f5e31dbe43aea743580d3f02c7684eb','verify.py':'3981dc73da26c442efeceedd3fc50cfce441e04eb7b61be59d62bc9a2cdb4931'}
for n,d in pins.items():require(sha(n)==d,n)
subprocess.run([sys.executable,str(D/'verify.py')],check=True)
scan=read('dedup-scan.json')
for name in ('snapshot-zh-en.json','snapshot-zh-ja.json'):
 data=read(name);record=scan[name];hits=[]
 for w in data['words']:
  text=' '.join(str(w.get(k,'')) for k in ('id','word','chinese')).casefold();matches=[x for x in record['terms'] if x.casefold() in text]
  if matches:hits.append({'id':w['id'],'word':w['word'],'chinese':w.get('chinese'),'matched':matches})
 require(len(data['words'])==record['total'] and hits==record['hits'],'finite dedup scan')
scene=read('scene-source.json');side=read('sidecar-source.json');receipt=read('receipt.json');c=read('candidates.json');prior=read('prior-jp-first-visit.json')
phrases={'au-gp-reception.first-visit':['Is this your first visit to the clinic?','Is it your first time at this clinic?','Is this your first visit here?'],'au-gp-reception.new-patient-form':['Please fill in this new patient form.','Could you complete this new patient form?','Please complete the form for new patients.'],'au-gp-reception.wait':['Please take a seat and wait.','Please have a seat and wait here.','Take a seat and wait here, please.']}
versions={'au-gp-reception.first-visit':('bd8ee067b429918c1da62e53a7f98b8dec19521f8470f61bd0cf125d5b293e2e','4693ae2883edd8057f3bd0b8a7d810684bd400fba6031df095c02c4105d3c1fe'),'au-gp-reception.new-patient-form':('2097856549eae9b0eb26c357e818f65faec29b4710894e5af7ce8758b760a096','8e714c023c2d8b602f2620ba77ebd0e59ef6104fb5e7eb9a853bad150f96b655'),'au-gp-reception.wait':('c5448abca25018fff344a400ddb661b24068c63581ba9b0c51058a09b0ecfbeb','cd85b57ea1a18e189a04771d1893fda3912b468dd50c5b38ee5ca5f7439ad828')}
for x in c['items']:
 qid=x['scene_question'];q=next(y for y in scene['questions'] if y['id']==qid);sq=next(y for y in side['questions'] if y['id']==qid);rr=sq['receipt'];require([z['text'] for z in q['phrasings']]==phrases[qid],'phrases '+qid);require(rr in receipt['entries'] and rr['status']=='可採用' and (rr['version_sha256'],rr['source_version'])==versions[qid],'receipt '+qid)
old=next(x for x in prior['records'] if x['key']=='first-medical-visit');new=next(x for x in c['items'] if x['key']=='first-medical-visit');require(old['ja']=='初診' and '醫療機構' in old['definition']['zh-Hant'] and '診所' in new['definitions']['zh-Hant'],'prior first visit overlap')
print('PASS: 3 fixed receipts and phrasings, old first-visit overlap; no audio, image, live catalog or UI review')
