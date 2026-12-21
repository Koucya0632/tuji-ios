import pathlib,json,hashlib
p=pathlib.Path(__file__).resolve().parent;root=p.parent
sources=[(p/'public-words.json','72d288baeed0575f0d4918cec41009c9b97a54b4cab5e04200c22b4919185319'),(p/'retrieval.json','72011acf0bf390feb3636e47ac30af5276e067a997ed7bc69631d2cef05658ee'),(root/'door-wordid-candidate-2026-12-21/scene-candidate.json','d6842d231eedeb59550b2132b2e5515cf1668416fd43f0e02516892497866af5'),(root/'door-wordid-independent-2026-12-21/README.md','dc5db4c80c274e004a5b26dbf782726ec224f7b79afb00008a5a8730a88998a3'),(pathlib.Path('/Users/rex/.codex/worktrees/jp-cashier-atlas-research-20261221/tuji-web/lib/image-urls.json'),'0badacaaab91349a1c62ee4b8a77c1cafd21e4fe91cca8f8ee10cce5389cbb77')]
for f,h in sources:
 if hashlib.sha256(f.read_bytes()).hexdigest()!=h:raise SystemExit('SHA mismatch: '+str(f))
x=json.loads((p/'public-words.json').read_bytes());items=[w for w in x['words'] if w['id']=='door']
if x['total']!=1469 or len(x['words'])!=1469 or len(items)!=1:raise SystemExit('unexpected count')
w=items[0]
if any(w.get(k)!=v for k,v in {'word':'ドア','chinese':'門','category':'bedroom','imageUrl':'https://img.nexflow.team/word-images/door.webp','targetLanguage':'ja'}.items()):raise SystemExit('unexpected word data')
c=json.loads((root/'door-wordid-candidate-2026-12-21/scene-candidate.json').read_bytes());q=[q for q in c['questions'] if q['id']=='city-bus.front-door']
if len(q)!=1 or q[0].get('wordIds')!=['door'] or q[0].get('wordReveal')!='afterResolution':raise SystemExit('candidate mismatch')
print('fixed public record, retrieval, candidate, independent review and URL mapping verified; image bytes, license and display behavior NOT verified')
