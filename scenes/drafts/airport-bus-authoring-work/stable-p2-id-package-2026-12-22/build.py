import pathlib,json,hashlib,copy,shutil
D=pathlib.Path(__file__).resolve().parent;P=D.parent
H=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def need(c,m):
 if not c:raise ValueError(m)
need(H(P/'scene-working.json')=='6b32b233db02b793320ddd00d7e7b761edb06e4cc2a563e75c112c14cb16be1f','scene');need(H(P/'kore-p2-id-revision-evidence-2026-12-18.json')=='74d6b99000f95fdabc9992d761fdbd335cf416fb47e10a69b9758305d90c8065','ID evidence');need(H(P/'user-voice-acceptance-binding-2026-12-18.json')=='29cf675eaad45c53b7f8c37828e4c69e5dde8e972a3dd75d389b911b1a762044','voice binding')
s=json.loads((P/'scene-working.json').read_text());ev=json.loads((P/'kore-p2-id-revision-evidence-2026-12-18.json').read_text());bind=json.loads((P/'user-voice-acceptance-binding-2026-12-18.json').read_text());changes=[];replace={}
for row in ev['entries']:
 q=next(q for q in s['questions'] if any(x['id']==row['proposed_id'] for x in q['phrasings']));ph=next(x for x in q['phrasings'] if x['id']==row['proposed_id']);r=next(x for x in bind['items'] if x['id']==row['old_id']);src=P/'audio'/ph['audio'];need(ph['voice']=='ja-JP-Chirp3-HD-Kore' and H(src)==row['accepted_sha256']==r['audio_sha256'],'source');name=row['old_id']+'.mp3';replace[name]=src;changes.append({'question':q['id'],'old_id':row['proposed_id'],'new_id':row['old_id'],'source_file':ph['audio'],'output_file':name,'sha256':H(src)});ph['id']=row['old_id'];ph['audio']=name
need(len(changes)==6,'count');out=D/'audio';need(not out.exists() and not (D/'scene-after.json').exists() and not (D/'evidence.json').exists(),'output exists');out.mkdir();original={f.name:H(f) for f in (P/'audio').iterdir() if f.is_file()}
for name in sorted(original):
 src=replace.get(name,P/'audio'/name)
 with src.open('rb') as a,(out/name).open('xb') as z:shutil.copyfileobj(a,z)
need({f.name:H(f) for f in (P/'audio').iterdir() if f.is_file()}==original,'original changed');result={'status':'isolated_not_adopted_not_releasable','source_scene_sha256':H(P/'scene-working.json'),'source_audio':original,'output_audio':{f.name:H(f) for f in sorted(out.iterdir()) if f.is_file()},'changes':changes};(D/'scene-after.json').write_text(json.dumps(s,ensure_ascii=False,indent=2)+'\n');(D/'evidence.json').write_text(json.dumps(result,ensure_ascii=False,indent=2)+'\n');print('six copied Kore bytes under original IDs; sources unchanged')
