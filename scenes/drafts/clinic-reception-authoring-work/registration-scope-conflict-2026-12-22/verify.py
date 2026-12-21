import pathlib,json,hashlib
P=pathlib.Path(__file__).resolve().parent.parent;root=pathlib.Path('/Users/rex/Desktop/tuji/docs/content');h=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def need(v,m):
 if not v:raise ValueError(m)
files={root/'scenes-three-audiences-request.md':'82b4b10d16043c3868ac5d08cf66ca931ec3e8decd3368e92b8f184756e8bbdd',root/'scenes-jp-student-01/draft-v5.md':'78a7c44dd4b78c6d2378ae4fcf1173063c8479165c811f0c434bde5c345351d7',root/'scenes-jp-student-01/independent-review-v1.md':'7f080ea4105161b153d64d83e9db4aa7c526d4bcb43ee64ae3ecad68bb2ea799',root/'scenes-three-audiences/jp-realistic-17-reviews-received-2026-12-07/originals/tuji-jp-clinic-realistic-v2-review.json':'9d1b038196d2299e64106929ddb0674613c0102a7017d6c3df11c11a2a039f88',P/'scene-working.json':'975f09c13cb58ea5026886fe2a10a267d9b1a0e406407c961bff9632b4718a5f',P/'review-sidecar.json':'38f7931292c549ae34f655cbb61436c0ad056bf670892d17dbe72a905c79bd7d'}
for f,v in files.items():need(h(f)==v,str(f))
req=(root/'scenes-three-audiences-request.md').read_text();need('診所只做到掛號櫃台，不含看診' in req and '結帳與下次預約' in req,'requirement')
s=json.loads((P/'scene-working.json').read_text());side=json.loads((P/'review-sidecar.json').read_text());receipt=json.loads((root/'scenes-three-audiences/jp-realistic-17-reviews-received-2026-12-07/originals/tuji-jp-clinic-realistic-v2-review.json').read_text())
for short in ('payment','next'):
 q=next(q for q in s['questions'] if q['id']=='clinic-reception.'+short);ref=next(r for r in side['questions'] if r['id']==q['id']);need('診後' in q['goal']['zh-Hant'] and 'after the consultation' in q['goal']['en'],'timing');need(ref['receipt'] in receipt['entries'] and ref['receipt']['status']=='可採用','receipt')
print('requirement, two post-consultation goals, receipts and fixed sources verified; no edits')
