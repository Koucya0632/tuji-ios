# coding: utf-8
import json,pathlib,hashlib
p=pathlib.Path(__file__).resolve().parent;r=p.parent;b=r.parent
def digest(f):return hashlib.sha256(f.read_bytes()).hexdigest()
e=p/'evidence.json'
if digest(e)!='b136d670bd208915e0aa5046312e8dc5edd7d733c0314eff9d5edb9de1903a22':raise SystemExit('evidence SHA mismatch')
x=json.loads(e.read_bytes());scene=r/'scene-working.json';snapshot=b/'konbini-cashier-shift-authoring-work/wordids-live-refresh-2026-12-21/public-words.json';candidate=r/'contact-by-phone-atlas-text-candidate-2026-12-18.json'
for f,key in [(scene,'scene_sha256'),(snapshot,'snapshot_sha256'),(candidate,'unpublished_action_candidate_sha256')]:
 if digest(f)!=x[key]:raise SystemExit(key+' mismatch')
s=json.loads(scene.read_bytes());q=[q for q in s['questions'] if q['id']=='shift-requests.phone'];rows=[w for w in json.loads(snapshot.read_bytes())['words'] if w['id']=='telephone']
if len(q)!=1 or q[0]!=x['question'] or 'wordIds' in q[0] or len(rows)!=1 or rows[0]!=x['telephone_public_row']:raise SystemExit('question / row mismatch')
review=p/'historical-visual-review.md'
if digest(review)!=x['historical_visual_review_sha256'] or digest(review)!='e442d95b452d129d033a2a9240b0c6faadbfd7a485b749b20be69ede6beb422b':raise SystemExit('historical review mismatch')
refs=[item.get('audio') for item in [*q[0]['phrasings'],q[0]['response']]]
if len(refs)!=4 or len(set(refs))!=4 or set(refs)!=set(x['question_audio_sha256']):raise SystemExit('audio reference set mismatch')
for name,h in x['question_audio_sha256'].items():
 if digest(r/'audio'/name)!=h:raise SystemExit('audio mismatch '+name)
print('question, public row, existing unpublished candidate and 4 audio hashes match; historical review bytes fixed; image rights and UI not verified')
