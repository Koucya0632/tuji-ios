import pathlib,hashlib,json
D=pathlib.Path(__file__).resolve().parent;P=D.parent;root=pathlib.Path('/Users/rex/Desktop/tuji/docs/content')
def h(f):return hashlib.sha256(f.read_bytes()).hexdigest()
def need(c,m):
 if not c:raise ValueError(m)
sources={root/'scenes-three-audiences/final-mix-v1/beds/move.wav':'dc758f99156e9fab1a1700f718da66957a8e38ed7512c4cdc3b0ea2787935d89',root/'scenes-three-audiences/final-mix-v1/build.py':'3fffee7199cec80df480c164b631bfb38c221949a0224e6bd3e412f66a853076',root/'scenes-three-audiences/final-mix-v1/README.md':'76d035e4a3897c042116daf6cd7df175c571afb911e6121a31fd78091afe22cc',root/'scenes-jp-student-01/media-v1/manifest.json':'140835cd1cf22148a5d86a2889824b412b0a5f815ab37d884d97f73dc3a2deac',root/'scenes-jp-student-01/media-v1/README.md':'0e1d4a827a5f6549cc1b040698e966a62b3f22091aab0a071baaa195e0d4d079',P/'three-question-kore-dry-proposal-2026-12-22/manifest.json':'788193e6ee6a9f489fef9dd1954bf7fe36b5585c35b5d005af52c8404dac78ef',P/'three-question-kore-dry-proposal-2026-12-22/fixed.json':'f1d1b01e97ba7f82e7e7173f424419fbc185b683d3d9b3ae88baf1ee11a7827d'}
for f,v in sources.items():need(h(f)==v,str(f))
m=json.loads((P/'three-question-kore-dry-proposal-2026-12-22/manifest.json').read_text());jobs=[r for r in m['records'] if r['source_id'].endswith('.p3')];need(len(jobs)==3,'p3');
for r in jobs:need(h(P/'three-question-kore-dry-proposal-2026-12-22'/r['file'])==r['sha256'] and r['requested_speaking_rate']==1.25,'new dry')
old=json.loads((root/'scenes-jp-student-01/media-v1/manifest.json').read_text());
for j in jobs:
 z=next(x for x in old['jobs'] if x['id']==j['source_id']);need(z['text']==j['text'] and z['bed_sha256']=='dc758f99156e9fab1a1700f718da66957a8e38ed7512c4cdc3b0ea2787935d89','historical bed')
e=json.loads((P/'three-question-kore-dry-proposal-2026-12-22/fixed.json').read_text());need({f.name:h(f) for f in (P/'audio').iterdir() if f.is_file()}==e['original_audio'],'original audio')
print('synthetic bed/source, prior mappings, three dry hashes and 56 original files verified; no playback or mix')
