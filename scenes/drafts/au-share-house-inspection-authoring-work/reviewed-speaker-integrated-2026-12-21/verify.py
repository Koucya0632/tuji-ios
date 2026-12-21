#!/usr/bin/env python3
"""Read-only verification of one fixed scene role integration."""
import copy,hashlib,json,shutil,subprocess,tempfile
from pathlib import Path
HERE=Path(__file__).resolve().parent
MAIN=HERE.parent
ROOT=HERE.parents[3]
VALIDATOR=ROOT/'scenes/drafts/ward-office-move-in-authoring-work/reviewed-staff-normal-integrated-2026-12-21/validator-e2272e6.mjs'
def H(path):return hashlib.sha256(path.read_bytes()).hexdigest()
def require(value,reason):
    if not value:raise ValueError(reason)
e=json.loads((HERE/'evidence.json').read_text())
for name,key in [('scene-before.json','before_scene_sha256'),('scene-after.json','after_scene_sha256'),('sidecar-before.json','before_sidecar_sha256'),('readme-before.md','before_readme_sha256')]:require(H(HERE/name)==e[key],name)
require(H(VALIDATOR)==e['validator_sha256'],'validator pin')
source=ROOT/e['source_candidate'];role=ROOT/e['source_role_evidence'];require(H(source)==e['source_candidate_sha256'] and H(role)==e['source_role_evidence_sha256'],'role sources')
main=MAIN/'scene-working.json'; selected=main if H(main)==e['after_scene_sha256'] else HERE/'scene-after.json';print('checking current working scene' if selected==main else 'current main differs; checking archived historical scene-after only')
before=json.loads((HERE/'scene-before.json').read_text());after=json.loads(selected.read_text());original_candidate=json.loads(source.read_text());candidate=copy.deepcopy(original_candidate);candidate['schemaVersion']=4
if e['safety']:
    info=e['safety'];data=HERE/'beach-safety-source-data.json';require(H(data)==info['source_data_sha256'],'safety data');q=next(q for q in json.loads(data.read_text())['questions'] if q['id']==info['question_id']);require(q['safety_after_question']==info['text'] and q['version_sha256']==info['source_question_version'] and q['source_version']==info['source_version'],'safety source version');receipt=MAIN/'beach-safety-accepted-original.json';require(H(receipt)==info['receipt_sha256'],'receipt hash');entries=[x for x in json.loads(receipt.read_text())['entries'] if x['question_id']==info['question_id']];require(entries==info['receipt_entries'] and {x['locale'] for x in entries}=={'zh-Hant','zh-Hans'} and all(x['status']=='可採用' for x in entries),'receipt entries');next(q for q in candidate['questions'] if q['id']==info['question_id'])['safetyAfterAttempt']=info['text']
    recon=e['safety_timing_reconciliation'];require(H(ROOT/recon['source'])==recon['source_sha256'],'skip decision');require('未實作' in recon['runtime'],'skip not implemented')
require(candidate==after,'source candidate changed')
reverse=copy.deepcopy(after);reverse['schemaVersion']=before['schemaVersion']
for row in e['changes']:
    q=next(q for q in reverse['questions'] if q['id']==row['question_id']);p=next(p for p in q['phrasings'] if p['id']==row['phrasing_id']);require(p.pop('speaker')==row['speaker'] and p['text']==row['text'] and p['voice']==row['voice'],'role/text/voice');require(H(MAIN/'audio'/p['audio'])==row['audio_sha256'],'role audio')
if e['safety']:require(next(q for q in reverse['questions'] if q['id']==e['safety']['question_id']).pop('safetyAfterAttempt')==e['safety']['text'],'safety')
else:
    q=next(q for q in after['questions'] if q['id'].endswith('.residents'));p=q['phrasings'][2];require(p['id']=='au-share-house-inspection.residents.draft-new-583293f995dc' and not any(k in p for k in ('speaker','voice','audio','ambience')),'p3 not attached')
require(reverse==before,'reverse')
for name,expected in e['all_prior_audio_sha256'].items():require(H(MAIN/'audio'/name)==expected,'prior audio '+name)
side=json.loads((MAIN/'review-sidecar.json').read_text());record=side.pop('reviewed_speaker_integrated_2026_12_21');prior=json.loads((HERE/'sidecar-before.json').read_text())
for key,value in prior.items():require(side.get(key)==value,'prior sidecar '+key)
require(record['evidence_sha256']==H(HERE/'evidence.json'),'evidence pin')
if e['safety']:require(record['safety_timing_reconciliation']==e['safety_timing_reconciliation'],'timing reconciliation')
for label,scene in [('before',before),('after',after)]:
    with tempfile.TemporaryDirectory() as tmp:
        directory=Path(tmp);(directory/(e['scene_id']+'.json')).write_text(json.dumps(scene,ensure_ascii=False,indent=2)+'\n');(directory/'audio').mkdir()
        for name in e['all_prior_audio_sha256']:shutil.copyfile(MAIN/'audio'/name,directory/'audio'/name)
        r=subprocess.run(['node',str(VALIDATOR),'--dir',str(directory),'--allow-schema4'],capture_output=True,text=True,check=False)
        require(r.returncode==1 and f'exit {r.returncode}\n{r.stdout}{r.stderr}'==(HERE/f'validator-{label}.log').read_text(),'validator '+label)
print('ok: fixed roles, prior audio and sidecar, scoped safety or missing mix, failed validator logs')
