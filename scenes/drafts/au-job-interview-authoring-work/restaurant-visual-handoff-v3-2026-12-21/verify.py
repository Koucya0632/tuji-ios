# coding: utf-8
import argparse,collections,hashlib,json,pathlib
p=pathlib.Path(__file__).resolve().parent;b=p.parent.parent
def digest(raw):return hashlib.sha256(raw).hexdigest()
def fixed(f,h):
 data=f.read_bytes()
 if digest(data)!=h:raise SystemExit('SHA mismatch: '+str(f))
 return data
x=json.loads(fixed(p/'inventory.json','31e120e428773fbeef950ee55479753ba4d5f9e1249c058973a5ce65506ed534'))
m=json.loads(fixed(p/'matrix-minimal.json','3b3ae12a64537e4cb58a5bd8daad0a0a347bc677fc29dd8e78290de138f36988'))
if x['matrix_minimal_sha256']!=digest((p/'matrix-minimal.json').read_bytes()) or x['matrix_sha256']!=m['source_sha256']:raise SystemExit('matrix metadata mismatch')
if len(m['ids'])!=26 or len(set(m['ids']))!=26 or m['ids']!=sorted(m['ids']):raise SystemExit('matrix id count/order')
files=sorted(b.glob('au-*-authoring-work/scene-working.json')); paths={str(f.relative_to(b)) for f in files}
if len(files)!=18 or paths!=set(x['scene_hashes']):raise SystemExit('scene path count/set changed')
ids=collections.defaultdict(list)
for f in files:
 s=json.loads(fixed(f,x['scene_hashes'][str(f.relative_to(b))]))
 for q in s['questions']:
  for word in q.get('wordIds',[]):ids[word].append(q['id'])
actual={k:sorted(ids[k]) for k in sorted(set(ids)-set(m['ids']))}; recorded={k:sorted(v) for k,v in x['not_in_old_matrix'].items()}
if len(ids)!=22 or actual!=recorded:raise SystemExit('reference IDs/difference changed')
snapshot=json.loads(fixed(b/x['snapshot_relative_path'],x['snapshot_sha256']));rows=[w for w in snapshot['words'] if w['id']=='restaurant']
if len(rows)!=1 or rows[0]!=x['restaurant_row']:raise SystemExit('restaurant row mismatch')
arg=argparse.ArgumentParser();arg.add_argument('--matrix',type=pathlib.Path);args=arg.parse_args()
if args.matrix:
 raw=fixed(args.matrix,x['matrix_sha256']);full=json.loads(raw);fullids=sorted({row['id'] for row in full['items']})
 if fullids!=m['ids']:raise SystemExit('full matrix IDs differ')
 print('optional complete original matrix SHA and extracted IDs verified')
else:print('original matrix bytes NOT checked; using attributed local derived list')
print('18 scene files and SHA, all IDs, 22 unique IDs, 26-list subtraction and restaurant public row verified')
print('image bytes, independent visual/source, rights and actual UI are NOT checked')
