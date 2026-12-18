# clinic-reception：逐題內容工作稿

**不可發布、非盲測。** 本稿以使用者題級可採用的固定實景版本為基底，以下是題前、選項、問法、回應與答後的審閱整理；採用不推逐語逐段聽審、更新候選、聲音權利或 App。題前與答後分開，畫面不得從內部前提揭答案。

來源 `jp-clinic-realistic-v2-2026-12-04/data.json` SHA `fb2f2f3ec67f4125789b10257e1242e0578aab31104fe5cbc6db24dab4e64dc3`；使用者匯出 SHA `9d1b038196d2299e64106929ddb0674613c0102a7017d6c3df11c11a2a039f88`、題級收件 SHA `d759898e308be41baaa252de76a6791063d60acc6cb76dd400c6d004c0742083`、素材清冊 SHA `b8ed712d2840a78bf269fc73ec9f17b72ad39cd57851aaea28a1af8c8cbfd332`。內容原件及完整素材欄位見同場原稿；版本號逐題記錄。

## clinic-reception.first-visit

- 已收題版 `e862fa21b4f280365e7bb4a61a7ba63bae88e0a4379e189e7608df38f5e7b322`；來源版 `f31936265e47fb12da7773bd766f4e88036c863b95e016bacd73518f2533a6be`；題級可採用，未記逐語審核。
- 制度來源僅限既有官方核對範圍；具體資格、費用或結果不可由虛構例子推定。
- 題前（歷史版本）：{"en": "You are at the clinic reception. A staff member speaks.", "zh-Hans": "你在诊所前台，工作人员开始说话。", "zh-Hant": "你在診所櫃台，職員開始說話。"}
- 三語選項（來源未標穩定 ID）：["問是否第一次來 / 問是否已付費 / 問是否要看房", "问是否第一次来 / 问是否已付款 / 问是否要看房", "Ask whether this is your first visit / Ask whether you paid / Ask whether to view a room"]
- 答後三語個案／回應：{"en": {"action": "", "after_example": "This is your first visit to this clinic.", "before": "You are at the clinic reception. A staff member speaks.", "correct_feedback": "Say this is your first visit.", "original_context": "This is your first visit to this clinic.", "response": "初めてです。"}, "zh-Hans": {"action": "", "after_example": "你是第一次到这间诊所。", "before": "你在诊所前台，工作人员开始说话。", "correct_feedback": "告知第一次来。", "original_context": "你是第一次到这间诊所。", "response": "初めてです。"}, "zh-Hant": {"action": "", "after_example": "你是第一次到這間診所。", "before": "你在診所櫃台，職員開始說話。", "correct_feedback": "告知第一次來。", "original_context": "你是第一次到這間診所。", "response": "初めてです。"}}
- 答後解說：{"en": "Say this is your first visit.", "zh-Hans": "告知第一次来。", "zh-Hant": "告知第一次來。"}
- 來源內部正選穩定 ID：此受審欄本身未明示；跨來源核對結果見下。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 当院は初めてですか。", "sha256": "b8bf6b96b254dd8391a47a3f10dc1f2633b55463aa752d8ca8952ffcba1e8369", "text": "当院は初めてですか。"}, {"label": "p2 こちらのクリニックは初めてですか。", "sha256": "5849008b6218675dbedb3ea294969b06705e47f0e730b5673ecc3b00321e3b71", "text": "こちらのクリニックは初めてですか。"}, {"label": "p3 当院の受診は初めてでしょうか。", "sha256": "4db854b2bad6b8c4702ee1c3a864d7ac36994fac3b797ec52a530d729e9a0bdd", "text": "当院の受診は初めてでしょうか。"}, {"label": "response 初めてです。", "sha256": "f2046c04167a163b2ed28d233abab464df65c0e5a58f01a1930e75295272d2ca", "text": "初めてです。"}]
- **可證正選 ID（僅內部）：`a`。** 受審三語選項與固定選項原文逐字一致，並核同版真實收件；依據與版本詳見 `jp-student-correct-id-evidence-2026-12-17.json`。不得題前顯示。
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## clinic-reception.insurance

- 已收題版 `1987fdd75741c63bf7a51dea5c40101f6aeb78242029db7b85e395d57b34ae17`；來源版 `c07cfd858c188615861cc251a2aaad7c4519077dbdd2d9fe8e74ec312ae3b1cf`；題級可採用，未記逐語審核。
- 制度來源僅限既有官方核對範圍；具體資格、費用或結果不可由虛構例子推定。
- 題前（歷史版本）：{"en": {"before": "You are at a clinic reception for your first visit.", "correct_feedback": "Show the qualification certificate; others may use an applicable My Number health insurance card.", "correct_feedback_after_incorrect": "Show the qualification certificate; others may use an applicable My Number health insurance card.", "incorrect_prefix": "Not quite.", "prompt": "Listen and select the meaning."}, "zh-Hans": {"before": "你在诊所柜台办理初诊。", "correct_feedback": "出示资格确认书；其他人可使用适用的マイナ保険証。", "correct_feedback_after_incorrect": "出示资格确认书；其他人可使用适用的マイナ保険証。", "incorrect_prefix": "这次未答对。", "prompt": "听对方的话，选出意思。"}, "zh-Hant": {"before": "你在診所櫃台辦理初診。", "correct_feedback": "出示資格確認書；其他人可使用適用的マイナ保険証。", "correct_feedback_after_incorrect": "出示資格確認書；其他人可使用適用的マイナ保険証。", "incorrect_prefix": "這次未答對。", "prompt": "聽對方的話，選出意思。"}}
- 三種問法："資格確認書を見せてください。／資格確認書をお願いします。／資格確認書をご提示ください。"
- 三語選項：["請出示資格確認書 / 請出示學生證 / 請填地址", "请出示资格确认书 / 请出示学生证 / 请填地址", "Request the qualification certificate / Request a student ID / Request an address"]
- 回應："こちらです。並出示資格確認書"
- 答後與解說（含回應前揭示依來源時序）：{"解說": "出示資格確認書；其他人可使用適用的マイナ保険証。／出示资格确认书；其他人可使用适用的マイナ保険証。／Show the qualification certificate; others may use an applicable My Number health insurance card.", "選擇後、口語回應前揭示（三語）": {"en": "In this example, you have a qualification certificate.", "zh-Hans": "本例你带着资格确认书。", "zh-Hant": "本例你帶著資格確認書。"}}
- 正選穩定 ID：此收件本身未明示；跨來源核對結果見下。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 資格確認書を見せてください。", "sha256": "86a8aa6d6c193bdbfa67e7629a5931e144f2b4be54b89e17a4a298961e0271eb", "text": "資格確認書を見せてください。"}, {"label": "p2 資格確認書をお願いします。", "sha256": "3f1846ac73a985db25b6d58c53522ec3fa033f4ec11a1a88501803c32ad5a79a", "text": "資格確認書をお願いします。"}, {"label": "p3 資格確認書をご提示ください。", "sha256": "d4f9a49e49e6299293b0ca977f0381a7800a8786be88461a72d1ab46bcaf27aa", "text": "資格確認書をご提示ください。"}, {"label": "response こちらです。", "sha256": "7c99bac01793009e938bed5d63093144da36ec511003523fab2c190a39959549", "text": "こちらです。"}]
- **可證正選 ID（僅內部）：`a`。** 受審三語選項與固定選項原文逐字一致，並核同版真實收件；依據與版本詳見 `jp-student-correct-id-evidence-2026-12-17.json`。不得題前顯示。
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## clinic-reception.form

- 已收題版 `5956a5800ade39e884bd33f6a4695a2faca588f1abcaad5a0cd91812ef98952e`；來源版 `df076057ce88afafcae2a0e33b5cc6c46af60513fffe370c0573a40655a87dee`；題級可採用，未記逐語審核。
- 制度來源僅限既有官方核對範圍；具體資格、費用或結果不可由虛構例子推定。
- 題前（歷史版本）：{"en": "Reception hands you a fictional form.", "zh-Hans": "前台递给你一张虚构表格。", "zh-Hant": "櫃台遞給你一張虛構表單。"}
- 三語選項（來源未標穩定 ID）：["請填問診表 / 請保管空白問診表 / 請交回已填妥的問診表", "请填问诊表 / 请保管空白问诊表 / 请交回已填妥的问诊表", "Ask you to fill out the questionnaire / Ask you to keep the blank questionnaire / Ask you to return the completed questionnaire"]
- 答後三語個案／回應：{"en": {"action": "Or demonstrate filling the form with fictional information; do not enter medical information.", "after_example": "Reception hands you a fictional form.", "before": "Reception hands you a fictional form.", "correct_feedback": "Fill in the questionnaire; the exercise does not ask for medical information.", "original_context": "Reception hands you a fictional form.", "response": "わかりました。"}, "zh-Hans": {"action": "或以虚构资料示意填写；不输入医疗资料。", "after_example": "前台递给你一张虚构表格。", "before": "前台递给你一张虚构表格。", "correct_feedback": "填写问诊表；不回答医疗问题。", "original_context": "前台递给你一张虚构表格。", "response": "わかりました。"}, "zh-Hant": {"action": "或以虛構資料示意填寫；不輸入醫療資料。", "after_example": "櫃台遞給你一張虛構表單。", "before": "櫃台遞給你一張虛構表單。", "correct_feedback": "填寫問診表；不回答醫療問題。", "original_context": "櫃台遞給你一張虛構表單。", "response": "わかりました。"}}
- 答後解說：{"en": "Fill in the questionnaire; the exercise does not ask for medical information.", "zh-Hans": "填写问诊表；不回答医疗问题。", "zh-Hant": "填寫問診表；不回答醫療問題。"}
- 歷史來源未明示穩定正選 ID；本次新賦值見下。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 こちらの問診票をご記入ください。", "sha256": "80f60d185b131d95848cdefea28beaacf237494053fb7cab513b025eebf855ce", "text": "こちらの問診票をご記入ください。"}, {"label": "p2 問診票に記入をお願いします。", "sha256": "63794dd875bb217cfeb412bd24af6f09e744f977688c566d2b26515193ccd9cd", "text": "問診票に記入をお願いします。"}, {"label": "p3 この問診票をお書きください。", "sha256": "cf2e3ec190ebba6f5556aaf0739c0fc3724c3da6b73c617e7ca2c043012fc2b2", "text": "この問診票をお書きください。"}, {"label": "response わかりました。", "sha256": "80d367cb79e53619c0fb7bb8743e87237d79bae4a12c60fc45c84382a43fa4a6", "text": "わかりました。"}]
- **內容部新賦 ID（非歷史 ID，僅工作稿）：** [{"new_id": "fill-form", "text": {"zh-Hant": "請填問診表", "zh-Hans": "请填问诊表", "en": "Ask you to fill out the questionnaire"}, "proposed_correct": true}, {"new_id": "keep-blank-form", "text": {"zh-Hant": "請保管空白問診表", "zh-Hans": "请保管空白问诊表", "en": "Ask you to keep the blank questionnaire"}, "proposed_correct": false}, {"new_id": "return-completed-form", "text": {"zh-Hant": "請交回已填妥的問診表", "zh-Hans": "请交回已填妥的问诊表", "en": "Ask you to return the completed questionnaire"}, "proposed_correct": false}]；正選為 `fill-form`，依同版三語選項及解說編製，不得題前顯示。
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## clinic-reception.temperature

- 已收題版 `24c7e657277945f35b8aab1fc458cc575150dcdada981bad045641090b11db4a`；來源版 `ef0bdcc6bdbaabc6fa28a7899827dfc9f3e4728189be035e7d483bd5f7331e3d`；題級可採用，未記逐語審核。
- 制度來源僅限既有官方核對範圍；具體資格、費用或結果不可由虛構例子推定。
- 題前（歷史版本）：{"en": "You are at a clinic reception, where a thermometer is available.", "zh-Hans": "你在诊所前台旁，现场有体温计。", "zh-Hant": "你在診所櫃台旁，現場有體溫計。"}
- 三語選項（來源未標穩定 ID）：["請量體溫 / 請把體溫計交給櫃台 / 請詢問體溫計是否有電", "请测量体温 / 请把体温计交给前台 / 请询问体温计是否有电", "Ask you to take your temperature / Ask you to hand the thermometer to reception / Ask whether the thermometer has power"]
- 答後三語個案／回應：{"en": {"action": "Simulate taking your temperature.", "after_example": "A thermometer is available at reception.", "before": "You are at a clinic reception, where a thermometer is available.", "correct_feedback": "Take your temperature as directed.", "original_context": "A thermometer is available at reception.", "response": "", "response_translation": ""}, "zh-Hans": {"action": "模拟测量体温。", "after_example": "前台旁有体温计。", "before": "你在诊所前台旁，现场有体温计。", "correct_feedback": "按前台指示测体温。", "original_context": "前台旁有体温计。", "response": "", "response_translation": ""}, "zh-Hant": {"action": "模擬量體溫。", "after_example": "櫃台旁有體溫計。", "before": "你在診所櫃台旁，現場有體溫計。", "correct_feedback": "照櫃台指示量溫。", "original_context": "櫃台旁有體溫計。", "response": "", "response_translation": ""}}
- 答後解說：{"en": "Take your temperature as directed.", "zh-Hans": "按前台指示测体温。", "zh-Hant": "照櫃台指示量溫。"}
- 歷史來源未明示穩定正選 ID；本次新賦值見下。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 体温を測ってください。", "sha256": "9cb901661c80fa12344dce744ae626e902eee4230b6ba9aaa10e3e354c719d76", "text": "体温を測ってください。"}, {"label": "p2 こちらで熱を測ってください。", "sha256": "d5679fc7d3685d586a55e0ddcaf008b65b5df55ae7b9f6d90223306340bddc21", "text": "こちらで熱を測ってください。"}, {"label": "p3 体温測定をお願いします。", "sha256": "4923d9316b18a0d0b3d182ce71aba5f8bab138bcc0f2f848044fbf063b824384", "text": "体温測定をお願いします。"}]
- **內容部新賦 ID（非歷史 ID，僅工作稿）：** [{"new_id": "take-temperature", "text": {"zh-Hant": "請量體溫", "zh-Hans": "请测量体温", "en": "Ask you to take your temperature"}, "proposed_correct": true}, {"new_id": "hand-thermometer-to-reception", "text": {"zh-Hant": "請把體溫計交給櫃台", "zh-Hans": "请把体温计交给前台", "en": "Ask you to hand the thermometer to reception"}, "proposed_correct": false}, {"new_id": "ask-thermometer-power", "text": {"zh-Hant": "請詢問體溫計是否有電", "zh-Hans": "请询问体温计是否有电", "en": "Ask whether the thermometer has power"}, "proposed_correct": false}]；正選為 `take-temperature`，依同版三語選項及解說編製，不得題前顯示。
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## clinic-reception.wait

- 已收題版 `a75817f36b24a485f53e728f29f45d42705981cad1d806200a247134633d8767`；來源版 `7c7ffff640653095cf880b500f344ebbd3b252145fa624024fee36cdd5600213`；題級可採用，未記逐語審核。
- 制度來源僅限既有官方核對範圍；具體資格、費用或結果不可由虛構例子推定。
- 題前（歷史版本）：{"en": "You are waiting in the reception area.", "zh-Hans": "你在候诊区等候。", "zh-Hant": "你在候診區等候。"}
- 三語選項（來源未標穩定 ID）：["等工作人員叫名字 / 等工作人員叫號碼 / 等螢幕顯示號碼", "等工作人员叫名字 / 等工作人员叫号码 / 等屏幕显示号码", "Wait for staff to call your name / Wait for staff to call a number / Wait for a number to appear on a screen"]
- 答後三語個案／回應：{"en": {"action": "", "after_example": "You are waiting in the reception area.", "before": "You are waiting in the reception area.", "correct_feedback": "Wait until your name is called; clinics differ.", "original_context": "You are waiting in the reception area.", "response": "わかりました。"}, "zh-Hans": {"action": "", "after_example": "你在候诊区等候。", "before": "你在候诊区等候。", "correct_feedback": "等叫名字；各诊所方式不同。", "original_context": "你在候诊区等候。", "response": "わかりました。"}, "zh-Hant": {"action": "", "after_example": "你在候診區等候。", "before": "你在候診區等候。", "correct_feedback": "等叫名字；每間診所方式不同。", "original_context": "你在候診區等候。", "response": "わかりました。"}}
- 答後解說：{"en": "Wait until your name is called; clinics differ.", "zh-Hans": "等叫名字；各诊所方式不同。", "zh-Hant": "等叫名字；每間診所方式不同。"}
- 歷史來源未明示穩定正選 ID；本次新賦值見下。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 お名前をお呼びするまでお待ちください。", "sha256": "dd34ed2e330891d01e64bde84f4aa79237d90a1923daab0922bc9af2f818bebd", "text": "お名前をお呼びするまでお待ちください。"}, {"label": "p2 名前を呼ばれるまでお待ちください。", "sha256": "aaed2a666761cf2dfee7368949aedcbc079b282bc06d3f7a9cf5775d621095ac", "text": "名前を呼ばれるまでお待ちください。"}, {"label": "p3 お名前をお呼びしますので、お待ちください。", "sha256": "e93bd819bc6fd1463eb189e8bf324e9bba99870a55119fe86ed4eab373a1206e", "text": "お名前をお呼びしますので、お待ちください。"}, {"label": "response わかりました。", "sha256": "66871c8d109ec934133c40715fc80e89de10cfda4795b3aa11992b3110b93a9b", "text": "わかりました。"}]
- **內容部新賦 ID（非歷史 ID，僅工作稿）：** [{"new_id": "wait-for-name", "text": {"zh-Hant": "等工作人員叫名字", "zh-Hans": "等工作人员叫名字", "en": "Wait for staff to call your name"}, "proposed_correct": true}, {"new_id": "wait-for-number-called", "text": {"zh-Hant": "等工作人員叫號碼", "zh-Hans": "等工作人员叫号码", "en": "Wait for staff to call a number"}, "proposed_correct": false}, {"new_id": "wait-for-screen-number", "text": {"zh-Hant": "等螢幕顯示號碼", "zh-Hans": "等屏幕显示号码", "en": "Wait for a number to appear on a screen"}, "proposed_correct": false}]；正選為 `wait-for-name`，依同版三語選項及解說編製，不得題前顯示。
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## clinic-reception.payment

- 已收題版 `27625e4a8a3e60ccd4a533cbdc0c5751c93c5d2c0d1c3ebcf2998183fd1d7e51`；來源版 `965f9cd86b60981f353b749193de70a0af0ec937095abaed39ef6008178033e7`；題級可採用，未記逐語審核。
- 制度來源僅限既有官方核對範圍；具體資格、費用或結果不可由虛構例子推定。
- 題前（歷史版本）：{"en": {"before": "Time jumps to the administrative counter after the consultation; medical care is not shown.", "correct_feedback": "The fictional charge is ¥1,000; it is not an estimate of medical cost.", "correct_feedback_after_incorrect": "The fictional charge is ¥1,000; it is not an estimate of medical cost.", "incorrect_prefix": "Not quite.", "prompt": "Listen and select the meaning."}, "zh-Hans": {"before": "时间跳转至诊后行政前台；诊疗不在练习内。", "correct_feedback": "本例结账一千日元；不推算诊疗费。", "correct_feedback_after_incorrect": "本例结账一千日元；不推算诊疗费。", "incorrect_prefix": "这次未答对。", "prompt": "听对方的话，选出意思。"}, "zh-Hant": {"before": "時間跳轉至診後行政櫃台；診療不在練習內。", "correct_feedback": "本例結帳一千日圓；不推算診療費。", "correct_feedback_after_incorrect": "本例結帳一千日圓；不推算診療費。", "incorrect_prefix": "這次未答對。", "prompt": "聽對方的話，選出意思。"}}
- 三種問法："お会計は千円です。／お支払いは千円になります。／お会計、千円をお願いします。"
- 三語選項：["本例結帳一千日圓 / 一百日圓 / 一萬日圓", "本例结账一千日元 / 一百日元 / 一万日元", "The fictional charge is ¥1,000 / ¥100 / ¥10,000"]
- 回應："千円ですね。"
- 答後與解說（含回應前揭示依來源時序）：{"解說": "本例結帳一千日圓；不推算診療費。／本例结账一千日元；不推算诊疗费。／The fictional charge is ¥1,000; it is not an estimate of medical cost."}
- 正選穩定 ID：此收件本身未明示；跨來源核對結果見下。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 お会計は千円です。", "sha256": "e66aac066f1b1ea938483588b3980be1f96c9f5e67520679a8b7f0f00c6adccc", "text": "お会計は千円です。"}, {"label": "p2 お支払いは千円になります。", "sha256": "d10dc14d32fbc4ab2960dddb0836ceb9ae7ef0304b370068573d89e5ec9b8f87", "text": "お支払いは千円になります。"}, {"label": "p3 お会計、千円をお願いします。", "sha256": "4227c19dc57e8c5f902cfe9471b7a389c9c21b1015c417d1b6e0994fd5c3c574", "text": "お会計、千円をお願いします。"}, {"label": "response 千円ですね。", "sha256": "3fbe36420d572be3f737ecd248c358e060f834333ecb042032aeff77076bd2e2", "text": "千円ですね。"}]
- **可證正選 ID（僅內部）：`a`。** 受審三語選項與固定選項原文逐字一致，並核同版真實收件；依據與版本詳見 `jp-student-correct-id-evidence-2026-12-17.json`。不得題前顯示。
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## clinic-reception.next

- 已收題版 `7ccc6bcd2f2c76183c7c2d7b30b2b9406cb22c3bfa938db895e5a7e2c9f8afda`；來源版 `c711a3937e4438d5f8bcd9187ef469b1e414a7d26955e6ef33e1dea3b872237f`；題級可採用，未記逐語審核。
- 制度來源僅限既有官方核對範圍；具體資格、費用或結果不可由虛構例子推定。
- 題前（歷史版本）：{"en": "At the administrative desk after the consultation, a staff member speaks.", "zh-Hans": "看诊后的行政前台片段；工作人员开始说话。", "zh-Hant": "診後的行政櫃台片段；職員開始說話。"}
- 三語選項（來源未標穩定 ID）：["問是否預約下次 / 問是否第一次來 / 問是否要收據", "问是否预约下次 / 问是否第一次来 / 问是否要收据", "Ask whether to make the next appointment / Ask whether this is your first visit / Ask whether you want a receipt"]
- 答後三語個案／回應：{"en": {"action": "", "after_example": "In this post-consultation administrative scene, you want another appointment.", "before": "At the administrative desk after the consultation, a staff member speaks.", "correct_feedback": "Ask to make the next appointment; medical decisions are out of scope.", "original_context": "In this post-consultation administrative scene, you want another appointment.", "response": "お願いします。"}, "zh-Hans": {"action": "", "after_example": "诊后行政片段；你希望预约下次。", "before": "看诊后的行政前台片段；工作人员开始说话。", "correct_feedback": "回应要预约，诊疗决定不在练习范围。", "original_context": "诊后行政片段；你希望预约下次。", "response": "お願いします。"}, "zh-Hant": {"action": "", "after_example": "診後行政片段；你希望預約下次。", "before": "診後的行政櫃台片段；職員開始說話。", "correct_feedback": "回應要預約，診療決定不在練習範圍。", "original_context": "診後行政片段；你希望預約下次。", "response": "お願いします。"}}
- 答後解說：{"en": "Ask to make the next appointment; medical decisions are out of scope.", "zh-Hans": "回应要预约，诊疗决定不在练习范围。", "zh-Hant": "回應要預約，診療決定不在練習範圍。"}
- 來源內部正選穩定 ID：此受審欄本身未明示；跨來源核對結果見下。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 次回の予約は取りますか。", "sha256": "3f5472aea1021ab1c5e965b89eedc52365378928aa6e71afd9e40ba11144e17b", "text": "次回の予約は取りますか。"}, {"label": "p2 次のご予約をお取りしますか。", "sha256": "7c6e4b041a15b158a4b26a1efce9d35d087a6c33791bb4fab9107d1d1704f04a", "text": "次のご予約をお取りしますか。"}, {"label": "p3 次回のご予約をなさいますか。", "sha256": "1c28c994c66a492698269327888836f580cc18fed9598ea2c1269932d004d3b8", "text": "次回のご予約をなさいますか。"}, {"label": "response お願いします。", "sha256": "ca1a76070762ec537a5db90a9cb5a4d421dc4667fc019e0860f738e5cb21469d", "text": "お願いします。"}]
- **可證正選 ID（僅內部）：`a`。** 受審三語選項與固定選項原文逐字一致，並核同版真實收件；依據與版本詳見 `jp-student-correct-id-evidence-2026-12-17.json`。不得題前顯示。
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## 尚待整合

- 素材 SHA 僅作來源證據，不代表圖片或聲音已複製、合法使用或正式可載入；不播放或重聽既有免重聽音。
- 本場使用者題級收件及較新明確採用只限各自版本，不推定未匯出決定；題前、答後、UI、母語、權利及防洩答仍待獨立核對。
- 現行 App schema 與本稿表示不等同，未更改正式 index 或 App。
