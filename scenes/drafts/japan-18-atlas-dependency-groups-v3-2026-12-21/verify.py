import copy,hashlib,json,pathlib
h=pathlib.Path(__file__).resolve().parent;v=h.parent/'japan-18-atlas-dependency-groups-v2-2026-12-21'
fixed={'groups.json':'bdb6555018fe9599ae96504e4955aa7d098bb328f28c977b2690bb5daa97bab2','relations.json':'8f7c6386812ce3cba9af70cbde0c7ffc3715079cc50ea1a34960a58d363c472d','assignments.tsv':'b6486b90f544304f59613c35c26a4587ed42825d39d522d03bc44afb669cc13b','build.py':'64a41749d213c7b73284bb2333f8766fda82e9ef90b869ed0780509d8298b71f','test.py':'aa0a66f1d5e1b1dc7afe3ab5069920ea8c9c67c0705ef41194c2d772316ec299'}
for name,digest in fixed.items():
 data=(v/name).read_bytes()
 if hashlib.sha256(data).hexdigest()!=digest:raise ValueError('v2 changed '+name)
 if name!='relations.json' and (h/name).read_bytes()!=data:raise ValueError('v3 changed '+name)
a=json.loads((v/'relations.json').read_bytes());b=json.loads((h/'relations.json').read_bytes());restore=copy.deepcopy(b)
for topic in ['時間相關詞','休息與請假']:
 original=next(r for r in a if r['topic']==topic);current=next(r for r in restore if r['topic']==topic)
 if original['reason']==current['reason']:raise ValueError('no reason change '+topic)
 current['reason']=original['reason']
if restore!=a:raise ValueError('unexpected relation change')
valid={m['question_id'] for g in json.loads((h/'groups.json').read_bytes())['groups'] for m in g['members']}
for r in b:
 if len(set(r['members']))!=len(r['members']) or not set(r['members'])<=valid:raise ValueError('bad members')
print('v2 hashes verified; only two relation reasons changed; all membership valid')
