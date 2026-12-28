import json,pathlib,shutil,subprocess,tempfile
h=pathlib.Path(__file__).resolve().parent;d=h.parent
with tempfile.TemporaryDirectory() as tmp:
 d2=pathlib.Path(tmp); out=d2/'candidate';out.mkdir()
 for name in ['build.py','assignments.tsv']:shutil.copy(h/name,out/name)
 for name in ['japan-18-publish-gap-audit-2026-12-21/results.json','konbini-cashier-shift-authoring-work/wordids-live-refresh-2026-12-21/public-words.json']:
  target=d2/name;target.parent.mkdir(parents=True,exist_ok=True);shutil.copy(d/name,target)
 inv=json.loads((d2/'japan-18-publish-gap-audit-2026-12-21/results.json').read_text())
 for row in inv['scenes']:
  source=d/(row['id']+'-authoring-work')/'scene-working.json';dest=d2/(row['id']+'-authoring-work')/'scene-working.json';dest.parent.mkdir(exist_ok=True);dest.symlink_to(source)
 def run():return subprocess.run(['python3',str(out/'build.py')],capture_output=True,text=True)
 if run().returncode!=0 or (out/'groups.json').read_bytes()!=(h/'groups.json').read_bytes():raise ValueError('rebuild mismatch')
 p=out/'assignments.tsv';original=p.read_text();p.write_text(original+original.splitlines()[0]+'\n')
 if run().returncode==0:raise ValueError('duplicate accepted')
 p.write_text(original);snap=d2/'konbini-cashier-shift-authoring-work/wordids-live-refresh-2026-12-21/public-words.json';snap.write_bytes(snap.read_bytes()+b' ')
 if run().returncode==0:raise ValueError('modified snapshot accepted')
 print('exact rebuild; duplicate assignment rejected; modified snapshot rejected')
