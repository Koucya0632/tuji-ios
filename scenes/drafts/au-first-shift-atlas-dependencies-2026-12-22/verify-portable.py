import hashlib,json,subprocess,sys
from pathlib import Path
D=Path(__file__).resolve().parent
def sha(n):return hashlib.sha256((D/n).read_bytes()).hexdigest()
def read(n):return json.loads((D/n).read_text())
def req(v,m):
 if not v:raise ValueError(m)
pins={'candidates.json':'79d81bc05ccabdb97b7c9f2c67f6b6b06a23352e9bf8fd9b614c3daa05a22656','source-scene.json':'3c1289cb09fa7aef31a6d5b70be9b053001173da953110649795a1b2f6886293','current-scene.json':'491f20ea22363fa93e5c0125efc6280d5c77faad339c0192dab503bd87729e03','current-sidecar.json':'e12b7b098ac52a6aade9374b8c76dac8561c88dd40fb7a276e88f1e6396c923d','receipt.json':'7d23e105a3981d30d023da0b739c6fda6902a75b1381ba49764a612ccc3da1f3','prior-jp-work-break.json':'e6788f000a207e0a1e794ffdfc364c589ed34a378034809f7a68966840bb74cc'}
for n,h in pins.items():req(sha(n)==h,n)
subprocess.run([sys.executable,str(D/'verify.py')],check=True)
old=read('source-scene.json');cur=read('current-scene.json');side=read('current-sidecar.json');receipt=read('receipt.json');items=read('candidates.json')['items']
for item in items:
 qid=item['question'];a=next(x for x in old['questions'] if x['id']==qid);b=next(x for x in cur['questions'] if x['id']==qid);s=next(x for x in side['questions'] if x['id']==qid);req(a==b,'question drift '+qid);req(s['receipt'] in receipt['entries'] and s['receipt']['status']=='可採用','receipt '+qid)
prior=next(x for x in read('prior-jp-work-break.json')['records'] if x.get('candidate_key')=='work-break');new=next(x for x in items if x['en_headword']=='break');req(prior['headword']['ja']==new['ja_headword']=='休憩' and prior['headword']['en']==new['en_headword']=='break','break overlap')
print('PASS: 3 receipts and questions match pinned current scene; earlier work-break is an overlapping unpublished concept; media/UI not verified')
