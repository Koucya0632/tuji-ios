import copy,hashlib,json,pathlib,sys
P=pathlib.Path(__file__).resolve().parent;W=P.parent;R=W.parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def need(v,msg):
 if not v:raise ValueError(msg)
try:
 need(sha(P/'evidence.json')=='55a861b6e0123165a9ec5db13747b4312906303cc306c22e8a84b7098dc8de9c','evidence pin');e=json.loads((P/'evidence.json').read_text()); sources={'scene_before':P/'scene-before.json','scene_after':W/'scene-working.json','sidecar_before':P/'sidecar-before.json','sidecar_after':W/'review-sidecar.json','historical_source':R/'tfn-before-question-schema4-isolated-2026-12-20/source-before.json','isolated_candidate':R/'tfn-before-question-schema4-isolated-2026-12-20/candidate-schema4.json','acceptance_evidence':R/'accepted-four-content-integration-2026-12-18/evidence.json','readme_before':P/'readme-before.md'}
 for k,p in sources.items():need(sha(p)==e[k+'_sha256'],k)
 before=json.loads(sources['scene_before'].read_text());after=json.loads(sources['scene_after'].read_text());historical=json.loads(sources['historical_source'].read_text());candidate=json.loads(sources['isolated_candidate'].read_text());qid=e['question_id'];get=lambda x:next(q for q in x['questions'] if q['id']==qid);b=get(before);a=get(after);h=get(historical);c=get(candidate);need(before['schemaVersion']==after['schemaVersion']==4,'schema');need(a['beforeQuestion']==b['goal']==h['goal']==c['beforeQuestion'],'context');rev=copy.deepcopy(after);del get(rev)['beforeQuestion'];need(rev==before,'scene reverse');norm=copy.deepcopy(b)
 for p in norm['phrasings']:need(p.pop('speaker',None)=='manager','speaker delta')
 need(norm==h,'historical question binding');side=json.loads(sources['sidecar_after'].read_text());note=side.pop('tfn_before_question_integration_2026_12_22');need(note['scene_sha256']==e['scene_after_sha256'] and note['historical_scene_sha256']==e['scene_before_sha256'] and note['prior_sidecar_sha256']==e['sidecar_before_sha256'],'sidecar pins');need(side==json.loads(sources['sidecar_before'].read_text()),'sidecar reverse');print('OK: scene and sidecar reverse; historical accepted context; no audio read or UI verified')
except (OSError,ValueError,KeyError,StopIteration,TypeError) as ex:print('FAIL:',ex,file=sys.stderr);sys.exit(1)
