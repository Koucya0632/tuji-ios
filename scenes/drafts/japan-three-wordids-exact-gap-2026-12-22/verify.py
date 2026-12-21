import pathlib,json,hashlib
D=pathlib.Path(__file__).resolve().parent;root=D.parent
H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def need(c,m):
 if not c:raise ValueError(m)
need(H(D/'evidence.json')=='69376285b76b5cc4ce3cd9a5d166b6980c7837e3daa4495d1c8f4adef6c5621c','evidence');e=json.loads((D/'evidence.json').read_text());p=root/'konbini-cashier-shift-authoring-work/wordids-live-refresh-2026-12-21/public-words.json';need(H(p)==e['snapshot_sha256'],'snapshot');x=json.loads(p.read_text());need(x['total']==len(x['words'])==1469,'count');hits={t:[w['id'] for w in x['words'] if any(t.casefold() in str(w.get(f,'')).casefold() for f in e['fields'])] for t in e['hits']};need(hits==e['hits'],'queries')
for item in e['items']:
 s=root/(item['scene']+'-authoring-work');need(H(s/'scene-working.json')==item['scene_sha256'],'scene');q=next(q for q in json.loads((s/'scene-working.json').read_text())['questions'] if q['id']==item['question']['id']);need(q==item['question'] and 'wordIds' not in q,'question');need({p.name:H(p) for p in (s/'audio').iterdir() if p.is_file()}==item['audio_sha256'],'audio')
print('three current questions, snapshot literal searches and 127 audio files fixed; no binding or playback')
