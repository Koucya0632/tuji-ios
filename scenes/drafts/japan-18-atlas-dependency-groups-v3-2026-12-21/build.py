import collections,hashlib,json,pathlib
h=pathlib.Path(__file__).resolve().parent;d=h.parent
def read(p,sha):
 b=p.read_bytes()
 if hashlib.sha256(b).hexdigest()!=sha:raise ValueError('source changed: '+str(p))
 return json.loads(b)
inv=read(d/'japan-18-publish-gap-audit-2026-12-21/results.json','eb67fd387f525916b94908cc92fc67ae1d3da4cc8bcf95e97fdeedf469e778cd')
snap=read(d/'konbini-cashier-shift-authoring-work/wordids-live-refresh-2026-12-21/public-words.json','72d288baeed0575f0d4918cec41009c9b97a54b4cab5e04200c22b4919185319')
if snap['total']!=1469 or len(snap['words'])!=1469:raise ValueError('snapshot size changed')
scenes={}; expected=set()
for row in inv['scenes']:
 p=d/(row['id']+'-authoring-work')/'scene-working.json';scene=read(p,row['sha256']);scenes[row['id']]=(row,scene)
 expected.update(row['id']+'.'+q for q in row['missing_wordIds'])
if len(scenes)!=18 or len(expected)!=85:raise ValueError('unexpected audit scope')
groups={};seen=set()
risks={
 'konbini-cashier-shift.konbini-04':'題前已說店提供宅配且顧客持包裹，對比加熱／退票可能猜中；詞卡可加重。',
 'konbini-cashier-shift.konbini-06':'題前終端接受卡可能偏向刷卡選項；未盲測。',
 'konbini-cashier-shift.konbini-01':'若微波爐詞圖答前出現可能直接指向加熱；其他入口未驗。',
 'konbini-cashier-shift.konbini-03':'展示櫃若突出題目號碼或數量可能洩答；題前僅年齡確認。',
 'ward-office-move-in.move-03':'地址或填寫詞卡可能暴露應填內容；需驗全部入口。',
 'ic-card-top-up.topup-06':'題前站務員指向旁邊機器可能直接透露正選；未盲測。',
}
notes={
 '國民健康保險':'兩題同一制度概念，但轉介與確認是否加入是不同教學意圖；前者題意尚有原需求差異。',
 '人數':'機場巴士與餐廳皆涉及人數，但乘客與客人情境不同；不推定可直接共用同一張卡。',
 '班表開始時間':'口語與畫面各自表達班表開始時間；畫面原版尚未由本清單核對。',
 '加熱餐食':'microwave 是器具而非加熱動作，p3 提及レンジ；隔離候選和答前洩答另審。',
 '香菸商品':'tobacco-display 是展示櫃，非商品；紙菸或廣義菸品待決。',
 '寄送包裹':'parcel 是包裹物件、寄送是動作；原題前可能提示正選。',
 '用卡付款':'cash-card 是提款卡、card-reader 未證付款終端；均非付款動作。',
 '地址':'2026-12-01 校準盤點中住所精確詞頭缺口，需用更新詞庫和同義詞複核，不得替換成住民票。',
 '戶長身分':'舊盤點世帯主精確詞頭缺口；不可用住民票文件冒充身分。',
 '轉入申報':'舊盤點転入届精確詞頭缺口；不可用住民票謄本冒充申報。'
}

for line in (h/'assignments.tsv').read_text().splitlines():
 scene,suffix,concept,kind,priority,terms=line.split('|');id=scene+'.'+suffix
 if id not in expected or id in seen:raise ValueError('unknown or duplicate '+id)
 seen.add(id);row,x=scenes[scene];q=next(q for q in x['questions'] if q['id']==id)
 if 'wordIds' in q:raise ValueError('question no longer missing '+id)
 keywords=terms.split(',');hits=[]
 for w in snap['words']:
  matched=[t for t in keywords if any(t.casefold() in str(w.get(k,'')).casefold() for k in ['id','word','chinese','reading','pronunciation'])]
  if matched:hits.append({'id':w['id'],'word':w['word'],'chinese':w['chinese'],'matched':matched})
 key=(concept,kind)
 if key not in groups:groups[key]={'concept':concept,'kind':kind,'priority':int(priority),'manual_note':notes.get(concept,'概念與命中僅研究線索，尚未核定詞義、可用性或答前時序。'),'members':[]}
 if groups[key]['priority']!=int(priority):raise ValueError('priority mismatch')
 groups[key]['members'].append({'question_id':id,'source_scene_sha256':row['sha256'],'goal':q.get('goal'),'beforeQuestion':q.get('beforeQuestion'),'choices':q.get('choices'),'phrasings':[{'id':p.get('id'),'text':p.get('text'),'screen':p.get('screen')} for p in q.get('phrasings',[])],'screen_limitation': 'no structured phrasings in fixed scene; original screen and variants not inspected here' if not q.get('phrasings') else None,'search_terms':keywords,'literal_hit_count':len(hits),'literal_hits':hits[:15],'hits_truncated':len(hits)>15,'pre_answer_risk':risks.get(id,'未逐題實測：題前、選項、圖片及詞卡可能提示正選；需跨入口盲測，不能判定安全。'),'next':'compare precise meaning and aliases against complete atlas; review locale imagery, rights and pre-answer exposure before any binding'})
if seen!=expected:raise ValueError('coverage missing '+str(sorted(expected-seen)))
output={'scope':'85 missing wordIds; prioritization research, not bindings or published readiness','snapshot_sha256':'72d288baeed0575f0d4918cec41009c9b97a54b4cab5e04200c22b4919185319','inventory_sha256':'eb67fd387f525916b94908cc92fc67ae1d3da4cc8bcf95e97fdeedf469e778cd','group_count':len(groups),'question_count':len(seen),'groups':sorted(groups.values(),key=lambda x:(x['priority'],x['concept']))}
(h/'groups.json').write_text(json.dumps(output,ensure_ascii=False,indent=2)+'\n')
print('groups',len(groups),'questions',len(seen),'coverage exact; candidates are literal search leads only')
