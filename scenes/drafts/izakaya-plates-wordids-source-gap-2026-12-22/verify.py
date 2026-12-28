import pathlib,hashlib,json
D=pathlib.Path(__file__).resolve().parent;root=D.parent;p=root/'izakaya-floor-shift-authoring-work';snap=root/'konbini-cashier-shift-authoring-work/wordids-live-refresh-2026-12-21/public-words.json'
def h(p):return hashlib.sha256(p.read_bytes()).hexdigest()
def need(c,m):
 if not c:raise ValueError(m)
need(h(D/'evidence.json')=='b5230f98f744975d37aed52d5622e6d6a6103db3eae618f19fdac8ae2017da3e','evidence');e=json.loads((D/'evidence.json').read_text())
need(h(p/'scene-working.json')==e['scene_sha256'] and h(p/'review-sidecar.json')==e['sidecar_sha256'] and h(snap)==e['snapshot_sha256'],'sources')
s=json.loads((p/'scene-working.json').read_text());q=next(q for q in s['questions'] if q['id']=='izakaya-floor-shift.plates');need(q==e['question'] and 'wordIds' not in q,'question')
x=json.loads(snap.read_text());need(x['total']==len(x['words'])==1469,'snapshot count');hits={t:[v['id'] for v in x['words'] if any(t.casefold() in str(v.get(f,'')).casefold() for f in e['fields'])] for t in e['hits']};need(hits==e['hits'],'query');need([w for w in x['words'] if w['id'] in ['plate','dipping-dish']]==e['rows'],'rows');need({f.name:h(f) for f in (p/'audio').iterdir() if f.is_file()}==e['audio_sha256'],'audio')
print('source, fixed question, 1469 public rows, literal search and 55 audio hashes verified; no binding')
