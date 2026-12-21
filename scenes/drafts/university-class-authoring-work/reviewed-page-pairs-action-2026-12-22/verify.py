import json,copy,hashlib,pathlib,sys
P=pathlib.Path(__file__).resolve().parent;W=P.parent;ROOT=W.parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def need(ok,msg):
 if not ok:raise ValueError(msg)
try:
 need(sha(P/'evidence.json')=='9ebf8655a5b092523d9af32833b5c41cc38a7337ac208474bcbf284c266b6802','evidence pin');e=json.loads((P/'evidence.json').read_text());paths={'scene_before':P/'scene-before.json','scene_after':W/'scene-working.json','sidecar':W/'review-sidecar.json','readme_before':P/'readme-before.md','original_receipt':ROOT/'portable-review-receipts-2026-12-17/eaded8975e966162e02ef19b55d88066d054f039a7e53eceda37a8a808f61fb4.json'}
 for k,p in paths.items():need(sha(p)==e[k+'_sha256'],k)
 a=json.loads(paths['scene_after'].read_text());before=json.loads(paths['scene_before'].read_text());side=json.loads(paths['sidecar'].read_text());receipt=json.loads(paths['original_receipt'].read_text());need(a['schemaVersion']==before['schemaVersion']==4 and a['revision']==before['revision'],'version');rev=copy.deepcopy(a);need({r['question_id'] for r in e['rows']}=={'university-class.page','university-class.pairs'},'scope')
 for row in e['rows']:
  q=next(q for q in rev['questions'] if q['id']==row['question_id']);s=next(z for z in side['questions'] if z['id']==q['id']);base=next(q for q in before['questions'] if q['id']==row['question_id']);choice=next(c for c in q['choices'] if c['correct']);need(base['response']=={'text':''} and q['response']=={'action':choice['text']} and q['response']['action']==row['action'],'action');need(choice['id']==row['choice_id'] and q['choices']==s['staging_partial']['choices'],'choice');need(s['receipt'] in receipt['entries'] and s['receipt']['status']=='可採用' and s['version_sha256']==row['receipt_version'],'receipt');need([p['text'] for p in q['phrasings']]==[p['text'] for p in s['staging_partial']['phrasings']] and s['review_text']['回應']==row['source_response'],'source');q['response']=base['response']
 need(rev==before,'reverse');print('OK: two action labels match reviewed choices and receipts; reverse exact; no audio or UI verified')
except (OSError,ValueError,KeyError,TypeError,StopIteration) as ex:print('FAIL:',ex,file=sys.stderr);sys.exit(1)
