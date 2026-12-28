import hashlib,json,pathlib
D=pathlib.Path(__file__).resolve().parent;P=D.parent;IOS=P.parents[2];ROOT=pathlib.Path('/Users/rex/Desktop/tuji');H=lambda b:hashlib.sha256(b).hexdigest()
raw=(D/'inventory.json').read_bytes()
if H(raw)!='31161f8f355924625578d960a05f7b14ff75da02611b30773ec73cb486c9a5e4':raise ValueError('inventory sha')
x=json.loads(raw);sources=x['sources_sha256']
for n,h in sources.items():
 p={'request':ROOT/'docs/content/scenes-three-audiences-request.md','plan':ROOT/'docs/SCENE_PRACTICE_PLAN.md','ios-test':IOS/'TujiTests/SceneContentTests.swift'}.get(n,P/n)
 if H(p.read_bytes())!=h:raise ValueError('source '+n)
s=json.loads((P/'scene-working.json').read_text());bind=json.loads((P/'user-voice-acceptance-binding-2026-12-18.json').read_text());accept={v['id']:v for v in bind['items']};rows=[];fail=[]
for q in s['questions']:
 first=next(z for z in q['phrasings'] if z['role']=='first')
 for z in q['phrasings']:
  a=accept.get(z['id'].replace('.accepted-kore',''));h=H((P/'audio'/z['audio']).read_bytes())
  rows.append({'question':q['id'],'id':z['id'],'role':z['role'],'speaker':z['speaker'],'voice':z['voice'],'speed':z['speed'],'ambience':z['ambience'],'audio':z['audio'],'sha256':h,'accepted_dry_source_sha256':a['audio_sha256'] if a else None,'candidate_dry_matches_current':a['audio_sha256']==h if a else None})
  if z['role']=='review' and z['speaker'] in ('staff','clerk') and z['voice']==first['voice']:fail.append(z['id'])
if rows!=x['rows'] or len(fail)!=7:raise ValueError('inventory or failure count')
print('\n'.join(fail));print('18 phrasing metadata and bytes fixed; seven voice-policy errors; no audio playback')
