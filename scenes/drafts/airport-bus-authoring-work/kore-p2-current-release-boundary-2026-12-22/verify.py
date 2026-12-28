import pathlib,json,hashlib,copy
D=pathlib.Path(__file__).resolve().parent;P=D.parent;idx=pathlib.Path('/Users/rex/Desktop/tuji/docs/content/scenes-three-audiences/existing-audience-live-index-2026-12-21/index.json');h=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def need(c,m):
 if not c:raise ValueError(m)
files={P/'kore-p2-id-revision-evidence-2026-12-18.json':'74d6b99000f95fdabc9992d761fdbd335cf416fb47e10a69b9758305d90c8065',P/'user-voice-acceptance-binding-2026-12-18.json':'29cf675eaad45c53b7f8c37828e4c69e5dde8e972a3dd75d389b911b1a762044',P/'scene-working-before-kore-p2-id-2026-12-18.json':'ff1aca7d1be8aba66043db75175d5b241cc07815eb5483e1843e510ac38f332d',P/'scene-working.json':'6b32b233db02b793320ddd00d7e7b761edb06e4cc2a563e75c112c14cb16be1f',idx:'c847b326e2fafe7d3487586aa73ec05c589a185f4ccf4f53ef007dae7b97e529'}
for f,v in files.items():need(h(f)==v,str(f))
e=json.loads((P/'kore-p2-id-revision-evidence-2026-12-18.json').read_text());bind=json.loads((P/'user-voice-acceptance-binding-2026-12-18.json').read_text());old=json.loads((P/'scene-working-before-kore-p2-id-2026-12-18.json').read_text());s=json.loads((P/'scene-working.json').read_text());r=copy.deepcopy(s)
for x in e['entries']:
 q=next(q for q in r['questions'] if any(p['id']==x['proposed_id'] for p in q['phrasings']));p=next(p for p in q['phrasings'] if p['id']==x['proposed_id']);b=next(v for v in bind['items'] if v['id']==x['old_id']);need(p['voice']=='ja-JP-Chirp3-HD-Kore' and h(P/'audio'/p['audio'])==x['accepted_sha256']==b['audio_sha256'],'audio binding');p['id']=x['old_id']
need(r==old and len(e['entries'])==6,'reverse IDs');i=json.loads(idx.read_text());need(all(x.get('id')!='airport-bus' for x in i['scenes']),'index')
print('six ID-only reversals, accepted-dry binding and 2026-12-21 index absence verified; no audio playback')
