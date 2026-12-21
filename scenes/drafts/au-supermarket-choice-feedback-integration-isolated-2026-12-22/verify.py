import json,hashlib,pathlib,sys
P=pathlib.Path(__file__).resolve().parent;R=P.parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
def need(ok,why):
 if not ok:raise ValueError(why)
try:
 s=P/'feedback-source.json';t=P/'feedback-cases.json';src=R/'au-supermarket-choice-feedback-handoff-2026-12-22/feedback-proposal.json';scene=R/'au-supermarket-self-checkout-authoring-work/scene-working.json'
 need(sha(s)=='c85256e0edb2df3ee6e51d4546a935cda83d291411f8a7dd9a85d06d39da70d7','source pin');need(sha(t)=='76b80e47d12f1cdcd95a62a7af24ad2cfc22a72f12c62753203e50dbf60c5dd2','cases pin');x=json.loads(s.read_text());cases=json.loads(t.read_text());old=json.loads(src.read_text());qmap={q['id']:q for q in json.loads(scene.read_text())['questions']};need(sha(src)==x['upstream_proposal_sha256'] and sha(scene)==x['scene_sha256'] and cases['source_sha256']==sha(s),'historical bindings')
 original={(r['question_id'],r['phrasing_id'],r['locale']):r for r in old['entries']}; tests={(r['question_id'],r['phrasing_id'],r['locale']):r for r in cases['entries']};need(len(original)==len(tests)==30 and len(x['questions'])==5 and len({q['question_id'] for q in x['questions']})==5,'coverage');seen=set()
 for q in x['questions']:
  actual=qmap[q['question_id']];need(q['correct_choice_id']==next(c['id'] for c in actual['choices'] if c['correct']),'correct');wrong={c['id'] for c in actual['choices'] if not c['correct']};need(set(q['wrong_choice_feedback'])==wrong and len(wrong)==2,'wrong keys');need(len(q['variants'])==3,'variants')
  for v in q['variants']:
   phrase=next(p for p in actual['phrasings'] if p['id']==v['phrasing_id']);need(v['choice_order']==phrase['screen']['choiceOrder'],'order')
   for lang in ('zh-Hant','zh-Hans'):
    key=(q['question_id'],v['phrasing_id'],lang);need(key not in seen,'duplicate');seen.add(key);o=original[key];z=tests[key];expected={k:q['wrong_choice_feedback'][k][lang] for k in wrong};need(all(isinstance(t,str) and t.strip() for t in expected.values()),'nonempty');need(o['wrong_feedback']==expected and o['choice_order']==v['choice_order'] and o['correct_choice_id']==q['correct_choice_id'],'source comparison');need(z['choice_order']==v['choice_order'] and z['correct_choice_id']==q['correct_choice_id'],'fixture binding');cs=z['cases'];need(len(cs)==7,'scenarios');need([c['event'] for c in cs]==['before','wrong','wrong','correct','skip','new_attempt','stale_previous_attempt'],'events');need({c['choice_id'] for c in cs if c['event']=='wrong'}==wrong,'wrong cases')
    for c in cs:
     expected_precondition={'before':'fresh_current_attempt','wrong':'current_attempt_valid_choice','correct':'current_attempt_after_wrong','skip':'fresh_current_attempt','new_attempt':'previous_attempt_ended','stale_previous_attempt':'new_attempt_visible'}[c['event']];need(c.get('precondition')==expected_precondition,'precondition');need((c.get('choice_id')==q['correct_choice_id']) if c['event']=='correct' else (c.get('choice_id')==sorted(wrong)[0]) if c['event']=='stale_previous_attempt' else (c.get('choice_id') in wrong) if c['event']=='wrong' else ('choice_id' not in c),'event choice');
     want=expected[c['choice_id']] if c['event']=='wrong' else None;need(c['expected_feedback']==want,'expected feedback');need(c['expected_effect']==('reject_no_mutation' if c['event']=='stale_previous_attempt' else 'render_matching_wrong_feedback' if c['event']=='wrong' else 'transition_or_render_without_wrong_feedback'),'effect')
 need(seen==set(original)==set(tests),'full coverage');print('OK: five questions, 30 version/language cases, 60 wrong results; data fixtures only, no App UI verified')
except (OSError,ValueError,KeyError,TypeError,StopIteration) as ex:print('FAIL:',ex,file=sys.stderr);sys.exit(1)
