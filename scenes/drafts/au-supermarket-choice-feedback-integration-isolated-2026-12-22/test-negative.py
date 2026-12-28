import copy,hashlib,json,pathlib,subprocess,sys,tempfile
P=pathlib.Path(__file__).resolve().parent;R=P.parent
original=json.loads((P/'feedback-cases.json').read_text());verify=(P/'verify.py').read_text();old='76b80e47d12f1cdcd95a62a7af24ad2cfc22a72f12c62753203e50dbf60c5dd2'
if old not in verify:raise RuntimeError('cases pin absent')
def check(change, expected):
 data=copy.deepcopy(original);change(data['entries'][0]); encoded=(json.dumps(data,ensure_ascii=False,indent=2)+'\n').encode();digest=hashlib.sha256(encoded).hexdigest()
 with tempfile.TemporaryDirectory() as tmp:
  root=pathlib.Path(tmp);test=root/'candidate';test.mkdir();(test/'feedback-source.json').write_bytes((P/'feedback-source.json').read_bytes());(test/'feedback-cases.json').write_bytes(encoded);(test/'verify.py').write_text(verify.replace(old,digest));
  for name in ('au-supermarket-choice-feedback-handoff-2026-12-22','au-supermarket-self-checkout-authoring-work'):(root/name).symlink_to(R/name,target_is_directory=True)
  for mode in ([],['-O']):
   result=subprocess.run([sys.executable,*mode,str(test/'verify.py')],capture_output=True,text=True)
   if result.returncode==0 or expected not in result.stderr:raise RuntimeError(f'negative accepted or wrong cause: {expected}: {result.stdout} {result.stderr}')
for i in range(7):check(lambda row,i=i:row['cases'][i].__setitem__('precondition','incorrect_state'),'precondition')
check(lambda row:row['cases'][3].__setitem__('choice_id','b'),'event choice')
check(lambda row:row['cases'][6].__setitem__('choice_id','c'),'event choice')
check(lambda row:row['cases'][0].__setitem__('choice_id','b'),'event choice')
print('OK: repinned seven precondition mutations and correct/stale/before choice mutations rejected in normal and -O')
