import copy,hashlib,json,subprocess,sys
from pathlib import Path
D=Path(__file__).resolve().parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def req(x,msg):
 if not x:raise ValueError(msg)
def read(name):return json.loads((D/name).read_text())
pins={'candidates.json':'6a311e78731c7d8c6297000c1083b7b6e207e894edd9aa6d697fb95528377f5b','city-bus-scene.json':'4e701b506c8e6dbc0fd8d19a39b6f3170bf9a7a20e0f60fcf3390ebc3ada738e','city-bus-current-2026-12-22.json':'221d4efc9f546624968986e1e55891ffdbcc1b138924c9c5c6c6bcce0d839f67','station-transfer-scene.json':'3707a14e1716dc175d0f8df3207c77fc71473549a7e7d2cbe1b131f0e8cfdfe6','city-bus-receipt.json':'15e08a459d30d518100f6cd2f5f6c3bcae4377fe8cca14b13e1915462f651457','station-transfer-receipt.json':'75971737370d5340b9d946d41e1aa344e3555246d7b1be4d13e604b0a2b6d12f','city-bus-sidecar-current.json':'87e3fab1d9c14f7d60c20b12560c191dbded94ac9fe71e0bb2ed9cc09cf870b8','station-transfer-sidecar-current.json':'57fec6ce50d44ecc06a6a0d5fdc1a42ff2f5eebff7774223513562308da7f4b9'}
for n,h in pins.items():req(sha(D/n)==h,n)
subprocess.run([sys.executable,str(D/'verify.py')],check=True)
a=read('city-bus-scene.json');b=read('city-bus-current-2026-12-22.json');rev=copy.deepcopy(b);q=next(q for q in rev['questions'] if q['id']=='city-bus.numbered-ticket');req(q.pop('beforeQuestion')==q['goal'],'bus context');req(rev==a,'unexpected city-bus changes')
for item in read('candidates.json'):
 for qid in item['scene']:
  stem='city-bus' if qid.startswith('city-bus.') else 'station-transfer';side=read(stem+'-sidecar-current.json');receipt=read(stem+'-receipt.json');sq=next(x for x in side['questions'] if x['id']==qid);req(sq['receipt'] in receipt['entries'] and sq['receipt']['status']=='可採用','receipt '+qid)
print('PASS: exact candidate/history, five scoped receipts and reversible current city-bus context; images/audio/semantic dedup/UI unverified')
