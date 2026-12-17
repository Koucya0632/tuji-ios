# airport-bus：逐題內容工作稿

**不可發布、非盲測。** 本稿以使用者題級可採用的固定實景版本為基底，以下是題前、選項、問法、回應與答後的審閱整理；採用不推逐語逐段聽審、更新候選、聲音權利或 App。題前與答後分開，畫面不得從內部前提揭答案。

來源 `jp-airport-bus-realistic-v3-2026-12-04/data.json` SHA `5c3ae39033b66ff546c41163c592d8bb8e71d5e073ad7efad1d47941bde0be13`；使用者匯出 SHA `b3238df6cc7958a72d5bd425f2f2ce6001da5725ebf409c7e15614ca2443b013`、題級收件 SHA `d759898e308be41baaa252de76a6791063d60acc6cb76dd400c6d004c0742083`、素材清冊 SHA `6904473992b26df3fea60809a10140d756d1cef8c8ff69eac131245e64e41020`。內容原件及完整素材欄位見同場原稿；版本號逐題記錄。

## airport-bus.destination

- 已收題版 `23f982196f676090733e36dcf9d342f74e125e23e7780cb1528af6f8293d8206`；來源版 `490a11451f0723af591982405f3ca45631f193bc890df99a3d27a280d5cdaa2d`；題級可採用，未記逐語審核。
- 題前（歷史版本）：{"en": "You are at the airport bus ticket counter. The clerk speaks.", "zh-Hans": "你在机场巴士售票柜台，售票员开始说话。", "zh-Hant": "你在機場巴士售票櫃台，售票員開始說話。"}
- 選項（繁簡英）：[{"id": "a", "text": {"en": "Asks where you are going", "zh-Hans": "问要去哪里", "zh-Hant": "問要去哪裡"}}, {"id": "b", "text": {"en": "Asks how many bags you have", "zh-Hans": "问有几件行李", "zh-Hant": "問有幾件行李"}}, {"id": "c", "text": {"en": "Asks where you will pay", "zh-Hans": "问在哪里付款", "zh-Hant": "問在哪裡付款"}}]
- 來源內部正選 ID：`a`。
- 回應：中央駅までです。
- 答後三語：{"en": {"after_example": "You want to go to Chuo Station; the clerk asks your destination.", "before": "You are at the airport bus ticket counter. The clerk speaks.", "correct_feedback": "行き先 means your destination.", "original_context": "You want to go to Chuo Station; the clerk asks your destination.", "response": "中央駅までです。", "response_translation": "To Chuo Station."}, "zh-Hans": {"after_example": "你要去中央站，售票员询问目的地。", "before": "你在机场巴士售票柜台，售票员开始说话。", "correct_feedback": "行き先是目的地。", "original_context": "你要去中央站，售票员询问目的地。", "response": "中央駅までです。", "response_translation": "到中央站。"}, "zh-Hant": {"after_example": "你要去中央站，售票員詢問目的地。", "before": "你在機場巴士售票櫃台，售票員開始說話。", "correct_feedback": "行き先是目的地。", "original_context": "你要去中央站，售票員詢問目的地。", "response": "中央駅までです。", "response_translation": "到中央站。"}}
- 答後狀態（內部）：正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 どちらまでですか。", "sha256": "07e25e4d2d0ef33256c6e0f05d1ec6fc2707b4a54926995695a82b145f2b349f", "text": "どちらまでですか。"}, {"label": "p2 行き先はどちらですか。", "sha256": "d631d2b235d595050f1077999b9bf88e4bd3a6a85eedbeb80b4f194f8dcbd186", "text": "行き先はどちらですか。"}, {"label": "p3 どちらへ行かれますか。", "sha256": "391514c082eb40dd01f5e1274b1b49f91ec6b3ec81d5bf4b805924538937225f", "text": "どちらへ行かれますか。"}, {"label": "response 中央駅までです。", "sha256": "9dca2c36b6f5a3e5de1ed68474da796b7f58c13d08f7211519e8f3e6637c69c0", "text": "中央駅までです。"}]
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## airport-bus.departure-time

- 已收題版 `6d5b67a18ec3b47be5ad60769a325a6f51c561e6790226ecc16d4c7ba39643ab`；來源版 `63ad72fb7f779fa728a91c4fe169e35abc33cf65a3c6d1478e9f26a6497c445b`；題級可採用，未記逐語審核。
- 題前（歷史版本）：{"en": "You are at the airport bus ticket counter. The clerk speaks.", "zh-Hans": "你在机场巴士售票柜台，售票员开始说话。", "zh-Hant": "你在機場巴士售票櫃台，售票員開始說話。"}
- 選項（繁簡英）：[{"id": "a", "text": {"en": "Asks which departure time you want", "zh-Hans": "询问想搭几点的车", "zh-Hant": "詢問想搭幾點的車"}}, {"id": "b", "text": {"en": "Asks which platform you want", "zh-Hans": "询问想去几号月台", "zh-Hant": "詢問想去幾號月台"}}, {"id": "c", "text": {"en": "Asks how long the trip takes", "zh-Hans": "询问车程要多久", "zh-Hant": "詢問車程要多久"}}]
- 來源內部正選 ID：`a`。
- 回應：10時の便をお願いします。
- 答後三語：{"en": {"after_example": "There are 10:00 and 11:00 buses; you want the 10:00 bus.", "before": "You are at the airport bus ticket counter. The clerk speaks.", "correct_feedback": "便 means a scheduled service here.", "original_context": "There are 10:00 and 11:00 buses; you want the 10:00 bus.", "response": "10時の便をお願いします。", "response_translation": "The 10:00 service, please."}, "zh-Hans": {"after_example": "有十点和十一点两班；你想搭十点。", "before": "你在机场巴士售票柜台，售票员开始说话。", "correct_feedback": "便在这里指班次。", "original_context": "有十点和十一点两班；你想搭十点。", "response": "10時の便をお願いします。", "response_translation": "请给我十点的班次。"}, "zh-Hant": {"after_example": "有十點和十一點兩班；你想搭十點。", "before": "你在機場巴士售票櫃台，售票員開始說話。", "correct_feedback": "便在這裡指巴士班次。", "original_context": "有十點和十一點兩班；你想搭十點。", "response": "10時の便をお願いします。", "response_translation": "請給我十點的班次。"}}
- 答後狀態（內部）：正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 何時のバスになさいますか。", "sha256": "86a08ebe89f45a0199ec6448160b98d64c3a277819d9770635d703c2440ecb35", "text": "何時のバスになさいますか。"}, {"label": "p2 ご希望の便は何時ですか。", "sha256": "7ffab774fbea3420ce82600f0bc7a3f8b09cc55e9b815fd726ac26b026466b8f", "text": "ご希望の便は何時ですか。"}, {"label": "p3 何時の便をご利用ですか。", "sha256": "ac84294439c0656506d957f6d28452f9aadb54fb8e4d124dda35f2eba8c032e7", "text": "何時の便をご利用ですか。"}, {"label": "response 10時の便をお願いします。", "sha256": "f063a80430a96cf24a92043aeb88eb07561f580ab1a0f410de9fce1765911814", "text": "10時の便をお願いします。"}]
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## airport-bus.party-size

- 已收題版 `1d7f5ea64ede0f462d268c54ff9e870be41362621bbaabfd851dc2e28b08fb30`；來源版 `2958891817ce6978d5ebdaad900a2b0646000d377eac5b2009ed309c9b642698`；題級可採用，未記逐語審核。
- 題前（歷史版本）：{"en": "You are at the airport bus ticket counter. The clerk speaks.", "zh-Hans": "你在机场巴士售票柜台，售票员开始说话。", "zh-Hant": "你在機場巴士售票櫃台，售票員開始說話。"}
- 選項（繁簡英）：[{"id": "a", "text": {"en": "Asks how many people are travelling", "zh-Hans": "询问乘车人数", "zh-Hant": "詢問乘車人數"}}, {"id": "b", "text": {"en": "Asks the departure time", "zh-Hans": "询问班次时间", "zh-Hant": "詢問班次時間"}}, {"id": "c", "text": {"en": "Asks the number of bags", "zh-Hans": "询问行李数量", "zh-Hant": "詢問行李數量"}}]
- 來源內部正選 ID：`a`。
- 回應：大人二人です。
- 答後三語：{"en": {"after_example": "You and a friend are travelling: two adults in total.", "before": "You are at the airport bus ticket counter. The clerk speaks.", "correct_feedback": "二人 is read ふたり.", "original_context": "You and a friend are travelling: two adults in total.", "response": "大人二人です。", "response_translation": "Two adults."}, "zh-Hans": {"after_example": "你和朋友一起乘车，共两位成人。", "before": "你在机场巴士售票柜台，售票员开始说话。", "correct_feedback": "二人读作ふたり。", "original_context": "你和朋友一起乘车，共两位成人。", "response": "大人二人です。", "response_translation": "两位成人。"}, "zh-Hant": {"after_example": "你和朋友一起搭車，總共兩位大人。", "before": "你在機場巴士售票櫃台，售票員開始說話。", "correct_feedback": "二人讀作ふたり。", "original_context": "你和朋友一起搭車，總共兩位大人。", "response": "大人二人です。", "response_translation": "兩位大人。"}}
- 答後狀態（內部）：正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 何名様ですか。", "sha256": "cfe69697d5c4e36837ec6b22370d054c5da14cbd08172cdc2e4f3bb11a4d3789", "text": "何名様ですか。"}, {"label": "p2 ご乗車は何名様ですか。", "sha256": "bc40d55929c39d6c89355da5f739c3e5bb61118d021797b9458cc9b17cca90ba", "text": "ご乗車は何名様ですか。"}, {"label": "p3 お客様は何名様でしょうか。", "sha256": "9c812fdb587b9f6dfcf705ebfefa239096803caf1e8446b64b33f0c09abd0054", "text": "お客様は何名様でしょうか。"}, {"label": "response 大人二人です。", "sha256": "83cb5a625d4f0da65f6809e848f12c6907c31efedf3dfa7484a375ad2f4881e2", "text": "大人二人です。"}]
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## airport-bus.one-way

- 已收題版 `61494c0186666bcd4bfdfc0110e4e43a784e949405d502f3949b6b308205852c`；來源版 `fd41396f6a9e615fcfe94e9761257d093474a67974872c2ed0a15531f254c654`；題級可採用，未記逐語審核。
- 題前（歷史版本）：{"en": "You are at the airport bus ticket counter. The clerk speaks.", "zh-Hans": "你在机场巴士售票柜台，售票员开始说话。", "zh-Hant": "你在機場巴士售票櫃台，售票員開始說話。"}
- 選項（繁簡英）：[{"id": "a", "text": {"en": "Asks one-way or return", "zh-Hans": "问单程还是往返", "zh-Hant": "問單程還是來回"}}, {"id": "b", "text": {"en": "Asks cash or card", "zh-Hans": "问现金还是刷卡", "zh-Hant": "問現金還是刷卡"}}, {"id": "c", "text": {"en": "Asks adult or child", "zh-Hans": "问成人还是儿童", "zh-Hant": "問成人還是兒童"}}]
- 來源內部正選 ID：`a`。
- 回應：片道でお願いします。
- 答後三語：{"en": {"after_example": "You need a one-way ticket only.", "before": "You are at the airport bus ticket counter. The clerk speaks.", "correct_feedback": "片道 is one-way; 往復 is return.", "original_context": "You need a one-way ticket only.", "response": "片道でお願いします。", "response_translation": "One way, please."}, "zh-Hans": {"after_example": "只买去程，不买回程。", "before": "你在机场巴士售票柜台，售票员开始说话。", "correct_feedback": "片道是单程，往復是往返。", "original_context": "只买去程，不买回程。", "response": "片道でお願いします。", "response_translation": "单程，谢谢。"}, "zh-Hant": {"after_example": "只買去程，不買回程。", "before": "你在機場巴士售票櫃台，售票員開始說話。", "correct_feedback": "片道是單程，往復是來回。", "original_context": "只買去程，不買回程。", "response": "片道でお願いします。", "response_translation": "單程，謝謝。"}}
- 答後狀態（內部）：正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 片道ですか、往復ですか。", "sha256": "851ea40bdd7e95f915b4718c708a7379dc7f5f374721422ee0aa10b9f72bbb41", "text": "片道ですか、往復ですか。"}, {"label": "p2 片道と往復、どちらになさいますか。", "sha256": "5eaa64118deefd25bad577817c8dabf870210b0f030308f78f32dd723f4c0a5e", "text": "片道と往復、どちらになさいますか。"}, {"label": "p3 片道か往復か、どちらですか。", "sha256": "161d1b71d1f9f27c63de01828e63c3731c59bfe6da6218efbc11eeb6e1b1be82", "text": "片道か往復か、どちらですか。"}, {"label": "response 片道でお願いします。", "sha256": "9be532aa40b85a7797c8cbf14b19d535522dca9cf31cc886d441e3d2e9fadf9c", "text": "片道でお願いします。"}]
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## airport-bus.boarding-point

- 已收題版 `eb541e12e1226c2078c1c85df5bfdfafeb3ec4f32e5cbb96dab1ffa625792a78`；來源版 `4157d5cff7f30082e95b5eae25c3d1fd2cc11e4cdeef3e412b08787e89301b20`；題級可採用，未記逐語審核。
- 題前（歷史版本）：{"en": "You have your ticket; the clerk points out where to board.", "zh-Hans": "已取票，售票员指着标识牌，告知乘车位置。", "zh-Hant": "已取票，售票員指向標示牌，告知乘車位置。"}
- 選項（繁簡英）：[{"id": "a", "text": {"en": "Board at stop 3", "zh-Hans": "从三号乘车处乘车", "zh-Hant": "從三號乘車處搭車"}}, {"id": "b", "text": {"en": "Board at stop 2", "zh-Hans": "从二号乘车处乘车", "zh-Hant": "從二號乘車處搭車"}}, {"id": "c", "text": {"en": "Depart at 3:00", "zh-Hans": "三点出发", "zh-Hant": "三點出發"}}]
- 來源內部正選 ID：`a`。
- 回應：３番ですね。
- 答後三語：{"en": {"after_example": "You have your ticket; the clerk points out where to board.", "before": "You have your ticket; the clerk points out where to board.", "correct_feedback": "乗り場 is a boarding point; this example is number 3.", "original_context": "You have your ticket; the clerk points out where to board.", "response": "３番ですね。", "response_translation": "Number three, right?"}, "zh-Hans": {"after_example": "已取票，售票员指着标识牌，告知乘车位置。", "before": "已取票，售票员指着标识牌，告知乘车位置。", "correct_feedback": "乗り場是乘车处；本例是三号。", "original_context": "已取票，售票员指着标识牌，告知乘车位置。", "response": "３番ですね。", "response_translation": "三号，对吧。"}, "zh-Hant": {"after_example": "已取票，售票員指向標示牌，告知乘車位置。", "before": "已取票，售票員指向標示牌，告知乘車位置。", "correct_feedback": "乗り場是乘車處；本例號碼是三。", "original_context": "已取票，售票員指向標示牌，告知乘車位置。", "response": "３番ですね。", "response_translation": "三號，對吧。"}}
- 答後狀態（內部）：正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 バスは３番乗り場から出ます。", "sha256": "5fa7dffef5ea0c4314a77e562c64293d212458aac2179c4b955588e6c3db26bb", "text": "バスは３番乗り場から出ます。"}, {"label": "p2 乗り場は３番です。", "sha256": "04247b3b6fb19441499e152694117fbc9f254979230de5725c2a50b758209abc", "text": "乗り場は３番です。"}, {"label": "p3 ３番乗り場からご乗車ください。", "sha256": "33b8d3861eb189e2ce1ac735cd0c00703f93db84653384a48204b9ade99a714c", "text": "３番乗り場からご乗車ください。"}, {"label": "response ３番ですね。", "sha256": "b6e9497823d43b4b0660de401cf17f253bfd16c54c2aab8cae6b18e1d80159b4", "text": "３番ですね。"}]
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## airport-bus.luggage

- 已收題版 `a1285e6f4b0eb95123c142e20ba0d18738e9ba98db523788950184e2f9352090`；來源版 `856a8836ac1ef5bea0512dcdeb1ed20c2cffa48a77220fb8114c857630f1c2d0`；題級可採用，未記逐語審核。
- 題前（歷史版本）：{"en": "With one large suitcase, you are speaking with staff beside the bus.", "zh-Hans": "你带着一件大行李，在巴士旁与工作人员对话。", "zh-Hant": "你帶著一件大行李，在巴士旁與工作人員對話。"}
- 受審外層選項（繁簡英；實驗性新賦 ID，非歷史 ID）：[{"correct": true, "id": "experiment-8b2f1506d7d84e76f80e4eefd8255f7217b54053d4073e99a0672bb18dcbee2d", "text": {"en": "Give the large bag to staff for the luggage compartment", "zh-Hans": "大行李交给工作人员放进行李舱", "zh-Hant": "大行李交給工作人員放進行李艙"}}, {"correct": false, "id": "experiment-40316c2be38f47b6c51cfdd5f942f89e022d222bea6334293665a2eee4f4bf9f", "text": {"en": "Retrieve the large bag from the luggage compartment", "zh-Hans": "从行李舱取出已寄放的大行李", "zh-Hant": "從行李艙取出已寄放的大行李"}}, {"correct": false, "id": "experiment-a946b2d66674ca1d327cfb4af62698707eba8de0a4fb55e77ffa29f2e36e4c0b", "text": {"en": "Give a small carry-on item to staff for the luggage compartment", "zh-Hans": "把小型随身物品交给工作人员放进行李舱", "zh-Hant": "把小型隨身物品交給工作人員放進行李艙"}}]
- 正選文字「大行李交給工作人員放進行李艙」；受審外層未證歷史 stable ID，上列實驗性 ID 出自候選，非使用者審定 ID。內層舊選項（帶上座位／留售票櫃台）僅為歷史，不用作此版。
- 回應：お願いします。
- 答後三語：{"en": {"after_example": "You have one large suitcase; staff point to the luggage compartment.", "before": "With one large suitcase, you are speaking with staff beside the bus.", "correct_feedback": "トランク is the luggage compartment under the bus.", "original_context": "You have one large suitcase; staff point to the luggage compartment.", "response": "お願いします。", "response_translation": "Yes, please."}, "zh-Hans": {"after_example": "你带着一件大行李，工作人员指着巴士下方行李舱。", "before": "你带着一件大行李，在巴士旁与工作人员对话。", "correct_feedback": "トランク指车身下方的行李舱。", "original_context": "你带着一件大行李，工作人员指着巴士下方行李舱。", "response": "お願いします。", "response_translation": "麻烦您了。"}, "zh-Hant": {"after_example": "你帶著一件大行李，工作人員指著巴士下方行李艙。", "before": "你帶著一件大行李，在巴士旁與工作人員對話。", "correct_feedback": "トランク在此指車身下方的行李艙。", "original_context": "你帶著一件大行李，工作人員指著巴士下方行李艙。", "response": "お願いします。", "response_translation": "麻煩您了。"}}
- 答後狀態（內部）：正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 大きなお荷物はトランクにお預けください。", "sha256": "c9f6921aaaa711bbcd10d106f9670f369bdf4280d4cbc61ba8457dc0a568940c", "text": "大きなお荷物はトランクにお預けください。"}, {"label": "p2 大きい荷物はトランクへお願いします。", "sha256": "06943ed69ea9db33f8ac7ee554d0403f524561449756a98909ca03e169de6db6", "text": "大きい荷物はトランクへお願いします。"}, {"label": "p3 大きなお荷物はこちらのトランクにお預けください。", "sha256": "855ca716d283f7e4b37963bc7c838f20d80d8d3660d65d01cf187437621bc766", "text": "大きなお荷物はこちらのトランクにお預けください。"}, {"label": "response お願いします。", "sha256": "859e95d7bc75c071e13b042e9248b66e8d5dadadcad4332867d81d1fb6dba7e7", "text": "お願いします。"}]
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。


## 尚待整合

- 素材 SHA 僅作來源證據，不代表圖片或聲音已複製、合法使用或正式可載入；不播放或重聽既有免重聽音。
- 本場使用者題級收件及較新明確採用只限各自版本，不推定未匯出決定；題前、答後、UI、母語、權利及防洩答仍待獨立核對。
- 現行 App schema 與本稿表示不等同，未更改正式 index 或 App。
