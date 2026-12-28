# restaurant-waitlist：逐題內容工作稿

**不可發布、非盲測。** 本稿以使用者題級可採用的固定實景版本為基底，以下是題前、選項、問法、回應與答後的審閱整理；採用不推逐語逐段聽審、更新候選、聲音權利或 App。題前與答後分開，畫面不得從內部前提揭答案。

來源 `jp-restaurant-waitlist-realistic-v2-2026-12-04/data.json` SHA `b93946fd1cca60ad0f1016675fd55c760e75032293d40f75aea511baeadeca04`；使用者匯出 SHA `f5c466fb1405ca8fe8a2974ee966d118b7341baa16816057b3bd23640c99f579`、題級收件 SHA `d759898e308be41baaa252de76a6791063d60acc6cb76dd400c6d004c0742083`、素材清冊 SHA `b9eb0d94bf49e2b973f98944769c877d9dd85c00ebf49cadc52082a77e2feb0a`。內容原件及完整素材欄位見同場原稿；版本號逐題記錄。

## restaurant-waitlist.party-size

- 已收題版 `546be03cf4490b3057a8da8e90a9eeb84d0fb96da0fe50f8fbbd2ba0e4a41ff9`；來源版 `4e94427593ca45e2e5238f878bdd0d42ea3ca7b9fb8637623a3f9a29cf34281e`；題級可採用，未記逐語審核。
- 題前（歷史版本）：{"en": "You are at a restaurant reception. A staff member speaks.", "zh-Hans": "你在餐厅接待处，店员开始说话。", "zh-Hant": "你在餐廳接待處，店員開始說話。"}
- 選項（繁簡英）：[{"id": "a", "text": {"en": "Asks how many people", "zh-Hans": "询问人数", "zh-Hant": "詢問人數"}}, {"id": "b", "text": {"en": "Asks your name", "zh-Hans": "询问姓名", "zh-Hant": "詢問姓名"}}, {"id": "c", "text": {"en": "Asks how you will pay", "zh-Hans": "询问付款方式", "zh-Hant": "詢問付款方式"}}]
- 來源內部正選 ID：`a`。
- 回應：二人です。
- 答後三語：{"en": {"after_example": "You and a friend arrive: two people in total.", "before": "You are at a restaurant reception. A staff member speaks.", "correct_feedback": "二人 is read ふたり.", "original_context": "You and a friend arrive: two people in total.", "response": "二人です。", "response_translation": "Two people."}, "zh-Hans": {"after_example": "你和朋友到店，共两位。", "before": "你在餐厅接待处，店员开始说话。", "correct_feedback": "二人读作ふたり。", "original_context": "你和朋友到店，共两位。", "response": "二人です。", "response_translation": "两位。"}, "zh-Hant": {"after_example": "你和朋友到店，總共兩位。", "before": "你在餐廳接待處，店員開始說話。", "correct_feedback": "二人讀作ふたり。", "original_context": "你和朋友到店，總共兩位。", "response": "二人です。", "response_translation": "兩位。"}}
- 答後狀態（內部）：正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 何名様ですか。", "sha256": "cfe69697d5c4e36837ec6b22370d054c5da14cbd08172cdc2e4f3bb11a4d3789", "text": "何名様ですか。"}, {"label": "p2 お客様は何名様ですか。", "sha256": "8b6510ac573e4b86b8343ebd33a63e893e2c5703f6cd6161e3086910c11001a7", "text": "お客様は何名様ですか。"}, {"label": "p3 ご来店は何名様でしょうか。", "sha256": "c8e3840c4bbe7a43e8cf9e5238956b1c62fe7a5edeb7a3e1d6326d350d688f19", "text": "ご来店は何名様でしょうか。"}, {"label": "response 二人です。", "sha256": "fd64a986313212e04e1cfc393534352c2a52ee263e414afae9501d7f6b5e4d57", "text": "二人です。"}]
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## restaurant-waitlist.reservation

- 已收題版 `534cdeadb40edbf594cb3294c79d3786e3d3a6c6f1799dcf26685becb1a77164`；來源版 `71f003dcd6c0b734a4b79d4213870d10878ff78d7409b8f85271a8359e4cef93`；題級可採用，未記逐語審核。
- 題前（歷史版本）：{"en": "You are at a restaurant reception. A staff member speaks.", "zh-Hans": "你在餐厅接待处，店员开始说话。", "zh-Hant": "你在餐廳接待處，店員開始說話。"}
- 選項（繁簡英）：[{"id": "a", "text": {"en": "Asks whether you have a reservation", "zh-Hans": "询问是否有预约", "zh-Hant": "詢問是否有預約"}}, {"id": "b", "text": {"en": "Asks whether you want to order", "zh-Hans": "询问要不要点餐", "zh-Hant": "詢問要不要點餐"}}, {"id": "c", "text": {"en": "Asks whether you want takeaway", "zh-Hans": "询问要不要外带", "zh-Hant": "詢問要不要外帶"}}]
- 來源內部正選 ID：`a`。
- 回應：予約していません。
- 答後三語：{"en": {"after_example": "In this example you have not booked.", "before": "You are at a restaurant reception. A staff member speaks.", "correct_feedback": "予約 means a reservation.", "original_context": "In this example you have not booked.", "response": "予約していません。", "response_translation": "I have not booked."}, "zh-Hans": {"after_example": "本例没有事先预约。", "before": "你在餐厅接待处，店员开始说话。", "correct_feedback": "予約是预约。", "original_context": "本例没有事先预约。", "response": "予約していません。", "response_translation": "没有预约。"}, "zh-Hant": {"after_example": "本例沒有事先預約。", "before": "你在餐廳接待處，店員開始說話。", "correct_feedback": "予約是預約。", "original_context": "本例沒有事先預約。", "response": "予約していません。", "response_translation": "沒有預約。"}}
- 答後狀態（內部）：正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 ご予約はありますか。", "sha256": "48859fa2f482172de115be86536d5ba43395592b846396f704dedef794453534", "text": "ご予約はありますか。"}, {"label": "p2 ご予約されていますか。", "sha256": "7e3d19370433a92b04c8ee5d6c86fe1a0293017bc39e9a6fb86d378bfb9c4a11", "text": "ご予約されていますか。"}, {"label": "p3 ご予約のお客様でしょうか。", "sha256": "f59531ee749f60bf5303bd9361c980bde7667635b08052a08b7f7ace48f49bed", "text": "ご予約のお客様でしょうか。"}, {"label": "response 予約していません。", "sha256": "d1a8b8b16d7e78c061e56cf1d4d54f34e92882ac815d4b44fdb45ddd2ab34699", "text": "予約していません。"}]
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## restaurant-waitlist.write-name

- 已收題版 `07f2ac6dd201ebcd3f8fe1fed2d987b81c6eb8353d7c7bb6d25b67163fb07d03`；來源版 `b9700525edad55f1cea9a4e0c3fddad9f3ed2ac42cda8a438f6826f1fcdf3889`；題級可採用，未記逐語審核。
- 題前（歷史版本）：{"en": "You are at a restaurant reception. The staff member points to a sheet.", "zh-Hans": "你在餐厅接待处，店员指向一张纸。", "zh-Hant": "你在餐廳接待處，店員指向一張紙。"}
- 選項（繁簡英）：[{"id": "a", "text": {"en": "Write your name on the sheet", "zh-Hans": "在纸上写姓名", "zh-Hant": "在紙上寫姓名"}}, {"id": "b", "text": {"en": "Write the station name on the sheet", "zh-Hans": "在纸上写车站名称", "zh-Hant": "在紙上寫車站名稱"}}, {"id": "c", "text": {"en": "Leave the restaurant immediately", "zh-Hans": "立即离开餐厅", "zh-Hant": "立刻離開餐廳"}}]
- 來源內部正選 ID：`a`。
- 回應：はい、書きます。
- 答後三語：{"en": {"action": "", "after_example": "The clerk points to the waiting list; your fictional name is Hayashi.", "before": "You are at a restaurant reception. The staff member points to a sheet.", "correct_feedback": "お名前 is your name; 記入 means to write it in.", "original_context": "The clerk points to the waiting list; your fictional name is Hayashi.", "response": "はい、書きます。", "response_translation": "Yes, I will write it."}, "zh-Hans": {"action": "", "after_example": "店员指向候位名册；虚构姓名为林。", "before": "你在餐厅接待处，店员指向一张纸。", "correct_feedback": "お名前是姓名；記入是填写。", "original_context": "店员指向候位名册；虚构姓名为林。", "response": "はい、書きます。", "response_translation": "好，我会写。"}, "zh-Hant": {"action": "", "after_example": "店員指向候位名冊；虛構姓名為林。", "before": "你在餐廳接待處，店員指向一張紙。", "correct_feedback": "お名前是姓名；記入是填寫。", "original_context": "店員指向候位名冊；虛構姓名為林。", "response": "はい、書きます。", "response_translation": "好，我會寫。"}}
- 答後狀態（內部）：正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 こちらにお名前をご記入ください。", "sha256": "603fdfec2f826649574f95a8f105976d0228a36b471ea701e912b56f8cae576d", "text": "こちらにお名前をご記入ください。"}, {"label": "p2 お名前をこちらに書いてください。", "sha256": "ed7696bde9dffeb600644994dd1a32ed3ac19c6d5b7b3d75d32354948ac331b9", "text": "お名前をこちらに書いてください。"}, {"label": "p3 こちらの用紙にお名前をお願いします。", "sha256": "a5988e6ae6bead04823029fff494b88f66e2bb2e414003f7575cf6c1751b0fd0", "text": "こちらの用紙にお名前をお願いします。"}, {"label": "response はい、書きます。", "sha256": "80d6b2f64132d2c4d53c97206b40d139e54d5278add76688856a37552df1de0f", "text": "はい、書きます。"}]
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## restaurant-waitlist.estimated-wait

- 已收題版 `8ff03bff9ee055989e9f5ae9566d5a5d282ae49a5dd133c859a2f40de17e32a5`；來源版 `c157c431b5fa51c0c481215fa94970a8e8d3b8a7b472a74d077e435da6caba1e`；題級可採用，未記逐語審核。
- **較新已採用三語中性題前（限此欄）**：{"en": "You are waiting for a table; the staff member explains the waiting arrangements.", "zh-Hans": "你在餐厅候位，店员说明等候安排。", "zh-Hant": "你在餐廳候位，店員說明等候安排。"}；收件 SHA `ab7e298c47a14a7b38be66249f11a30722006cffb2891eaab471be319a3a3684`。下方歷史題前僅供比較，不得作新版題前；既有 A 音段決定維持。
- 題前（歷史版本）：{"en": "You are on the list and ask how long the approximate wait is.", "zh-Hans": "已登记候位，询问约等多久；时间只是估计。", "zh-Hant": "已登記候位，詢問約等多久；時間只是估計。"}
- 選項（繁簡英）：[{"id": "a", "text": {"en": "Wait about twenty minutes", "zh-Hans": "大约等二十分钟", "zh-Hant": "大約等二十分鐘"}}, {"id": "b", "text": {"en": "Wait exactly two hours", "zh-Hans": "一定要等两小时", "zh-Hant": "一定要等兩小時"}}, {"id": "c", "text": {"en": "Your table is ready now", "zh-Hans": "已经可以入座", "zh-Hant": "已經可以入座"}}]
- 來源內部正選 ID：`a`。
- 回應：２０分くらいですね。
- 答後三語：{}
- 答後狀態（內部）：正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 ２０分ほどお待ちいただきます。", "sha256": "003679be08a62f97a5b1e20de4f8b74d19838bd963c824d2e110b2fc38f83431", "text": "２０分ほどお待ちいただきます。"}, {"label": "p2 お待ち時間は２０分くらいです。", "sha256": "f8f698885461642cddfbc5a9a66850a5988aec17cbe1bd15af95c47a69782d60", "text": "お待ち時間は２０分くらいです。"}, {"label": "p3 ２０分程度お待ちください。", "sha256": "52391dd7e2e48bbb3508204d01fec5ebc5d1f8c951d5289b7e9f914ba6298ef3", "text": "２０分程度お待ちください。"}, {"label": "response ２０分くらいですね。", "sha256": "1bcf2bf0dcaf380054738d8e138e2a24f2ff9d69230af834fdccae5061dbd530", "text": "２０分くらいですね。"}]
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## restaurant-waitlist.stay-nearby

- 已收題版 `7867d63580feb61d2e8e840e6ea451bd0c7cf3816b052799a9c3ae79675a9a29`；來源版 `8f79a1a5b7c77229fd57e625643859d88b9c3dffd7b392d6ab4b9b73e7c8c4cf`；題級可採用，未記逐語審核。
- 題前（歷史版本）：{"en": "You have a fictional queue ticket; staff explain what to do while waiting.", "zh-Hans": "已取到虚构号码牌，店员说明如何等候。", "zh-Hant": "已取到虛構號碼牌，店員說明如何等候。"}
- 選項（繁簡英）：[{"id": "a", "text": {"en": "Wait nearby to be called", "zh-Hans": "在附近等候叫号", "zh-Hant": "在附近等候叫號"}}, {"id": "b", "text": {"en": "Go shopping far away for an hour", "zh-Hans": "先去远处购物一小时", "zh-Hant": "先去遠處購物一小時"}}, {"id": "c", "text": {"en": "Throw away the queue ticket", "zh-Hans": "丢掉号码牌", "zh-Hant": "丟掉號碼牌"}}]
- 來源內部正選 ID：`a`。
- 回應：ここで待ちます。
- 答後三語：{"en": {"after_example": "You have a fictional queue ticket; staff explain what to do while waiting.", "before": "You have a fictional queue ticket; staff explain what to do while waiting.", "correct_feedback": "店の入口付近 means near the shop entrance; wait there to be called.", "original_context": "You have a fictional queue ticket; staff explain what to do while waiting.", "response": "ここで待ちます。", "response_translation": "I will wait here."}, "zh-Hans": {"after_example": "已取到虚构号码牌，店员说明如何等候。", "before": "已取到虚构号码牌，店员说明如何等候。", "correct_feedback": "店の入口付近是店门口附近；在此等候叫号。", "original_context": "已取到虚构号码牌，店员说明如何等候。", "response": "ここで待ちます。", "response_translation": "我在这里等。"}, "zh-Hant": {"after_example": "已取到虛構號碼牌，店員說明如何等候。", "before": "已取到虛構號碼牌，店員說明如何等候。", "correct_feedback": "店の入口付近是店門口附近；在此等候叫號。", "original_context": "已取到虛構號碼牌，店員說明如何等候。", "response": "ここで待ちます。", "response_translation": "我在這裡等。"}}
- 答後狀態（內部）：正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 お呼びするまで、店の入口付近でお待ちください。", "sha256": "bc31d2f8a1d1f28063a4b1bd2b3092fbf67d36aa31b4a7b68c479fc29c9f3eec", "text": "お呼びするまで、店の入口付近でお待ちください。"}, {"label": "p2 番号をお呼びするまで、お店の入口の近くでお待ちください。", "sha256": "5391289484bcd85407e69e8af8885522f55db6f7e946300e9f495cd3b6ea283b", "text": "番号をお呼びするまで、お店の入口の近くでお待ちください。"}, {"label": "p3 店の入口のそばで、お呼びするまでお待ちください。", "sha256": "9ece9814f3022e5976874fd7b66438703c636976adb7bf682484eca129bf1e8d", "text": "店の入口のそばで、お呼びするまでお待ちください。"}, {"label": "response ここで待ちます。", "sha256": "790031e1d45fbec5f9909d0706cd07888ff9112ae4befc328a97fbfd55d6606a", "text": "ここで待ちます。"}]
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## restaurant-waitlist.counter-seat

- 已收題版 `152ef94c870c8081a1cd83c4f137b2862aa8bd2dd7a1abb85658cc18fd579426`；來源版 `468a7c79edbaee062bbb2eebe8b93334826fe53c17c2b93984ecbd1466979943`；題級可採用，未記逐語審核。
- 題前（歷史版本）：{"en": "You are at a restaurant reception. A staff member speaks.", "zh-Hans": "你在餐厅接待处，店员开始说话。", "zh-Hant": "你在餐廳接待處，店員開始說話。"}
- 選項（繁簡英）：[{"id": "a", "text": {"en": "Checks whether counter seats are acceptable", "zh-Hans": "确认吧台座位可不可以", "zh-Hant": "確認吧台座位可不可以"}}, {"id": "b", "text": {"en": "Checks whether you want to pay", "zh-Hans": "确认要不要付款", "zh-Hant": "確認要不要付款"}}, {"id": "c", "text": {"en": "Checks what you want to drink", "zh-Hans": "确认想喝什么", "zh-Hant": "確認想喝什麼"}}]
- 來源內部正選 ID：`a`。
- 回應：カウンターで大丈夫です。
- 答後三語：{"en": {"after_example": "Both of you are willing to sit at the counter; staff check.", "before": "You are at a restaurant reception. A staff member speaks.", "correct_feedback": "カウンター席 means counter seating.", "original_context": "Both of you are willing to sit at the counter; staff check.", "response": "カウンターで大丈夫です。", "response_translation": "The counter is fine."}, "zh-Hans": {"after_example": "两人可以坐吧台；店员确认座位。", "before": "你在餐厅接待处，店员开始说话。", "correct_feedback": "カウンター席是吧台座位。", "original_context": "两人可以坐吧台；店员确认座位。", "response": "カウンターで大丈夫です。", "response_translation": "坐吧台可以。"}, "zh-Hant": {"after_example": "兩人可接受坐吧台；店員確認座位。", "before": "你在餐廳接待處，店員開始說話。", "correct_feedback": "カウンター席是吧台座位。", "original_context": "兩人可接受坐吧台；店員確認座位。", "response": "カウンターで大丈夫です。", "response_translation": "坐吧台可以。"}}
- 答後狀態（內部）：正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 カウンター席でもよろしいですか。", "sha256": "1c74518be30f79aa3ab25ae174b7368271c863c33bd61982dd85305c57a2af72", "text": "カウンター席でもよろしいですか。"}, {"label": "p2 カウンターのお席でも大丈夫ですか。", "sha256": "6cd462ba360b281ffaaff25eb6d29fc030dfd3c6e4cb846a815e2d7a2bf4ddd5", "text": "カウンターのお席でも大丈夫ですか。"}, {"label": "p3 カウンター席でよろしいでしょうか。", "sha256": "8a91122589de73b172ff4382a09e496c4c72d7c140e33612d3c3804e2b31d929", "text": "カウンター席でよろしいでしょうか。"}, {"label": "response カウンターで大丈夫です。", "sha256": "8f007b864ac315f02d768b8f3308196a40ab7a7607fc6ee6b076dcadf469b1aa", "text": "カウンターで大丈夫です。"}]
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## 尚待整合

- 素材 SHA 僅作來源證據，不代表圖片或聲音已複製、合法使用或正式可載入；不播放或重聽既有免重聽音。
- 本場使用者題級收件及較新明確採用只限各自版本，不推定未匯出決定；題前、答後、UI、母語、權利及防洩答仍待獨立核對。
- 現行 App schema 與本稿表示不等同，未更改正式 index 或 App。
