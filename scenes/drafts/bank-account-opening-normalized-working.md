# bank-account-opening：逐題內容工作稿

**不可發布、非盲測。** 本稿以使用者題級可採用的固定實景版本為基底，以下是題前、選項、問法、回應與答後的審閱整理；採用不推逐語逐段聽審、更新候選、聲音權利或 App。題前與答後分開，畫面不得從內部前提揭答案。

來源 `jp-bank-realistic-v3-2026-12-04/data.json` SHA `68d5f57e8c83114915d3dc05ef7adc7b419ad09e320145d6a1d802a5778ef0b0`；使用者匯出 SHA `7a630ebc6ccd0a54bd7624fbfd1422c7fd338280c1cf7c5f249825d73781305a`、題級收件 SHA `d759898e308be41baaa252de76a6791063d60acc6cb76dd400c6d004c0742083`、素材清冊 SHA `0ea259353b611c31d3efed70310ff48597f8693122863a82d4c01d22f87bf26f`。內容原件及完整素材欄位見同場原稿；版本號逐題記錄。

## bank-account-opening.service

- 已收題版 `031f85a41f6b99f3329c766378cd2f0f9252db7c540dd1df42058f7b7ee798fc`；來源版 `76c45b274a5c3dc63eb839ded8ca48f20e3bd1cb591819d6afdc2acc1dec4bcd`；題級可採用，未記逐語審核。
- 日本銀行日文介面工作譯稿尚未採用；不以候選取代此版或推開戶成功。
- 制度來源僅限既有官方核對範圍；具體資格、費用或結果不可由虛構例子推定。
- 題前（歷史版本）：{"en": {"before": "You are at a bank counter. The teller begins speaking.", "correct_feedback": "Ask to open an account.", "correct_feedback_after_incorrect": "Ask to open an account.", "incorrect_prefix": "Not quite.", "prompt": "Listen and select the meaning."}, "zh-Hans": {"before": "你在银行柜台，工作人员开始说话。", "correct_feedback": "办理开户。", "correct_feedback_after_incorrect": "办理开户。", "incorrect_prefix": "这次未答对。", "prompt": "听对方的话，选出意思。"}, "zh-Hant": {"before": "你在銀行窗口，行員開始說話。", "correct_feedback": "辦理開戶。", "correct_feedback_after_incorrect": "辦理開戶。", "incorrect_prefix": "這次未答對。", "prompt": "聽對方的話，選出意思。"}}
- 三種問法："本日はどのようなお手続きですか。／今日はどんなお手続きでしょうか。／本日のお手続きをお伺いできますか。"
- 三語選項：["詢問要辦什麼 / 詢問住哪裡 / 詢問幾點離開", "询问要办什么 / 询问住在哪里 / 询问几点离开", "Ask what you want to do / Ask where you live / Ask when you leave"]
- 回應："口座を開きたいです。"
- 答後與解說（含回應前揭示依來源時序）：{"答後示範情境（三語）": {"en": "In this example, you want to open an account for living expenses.", "zh-Hans": "在这个例子中，你想开一个生活费账户。", "zh-Hant": "在這個例子中，你想開一個生活費帳戶。"}, "解說": "辦理開戶。／办理开户。／Ask to open an account."}
- 正選穩定 ID：此收件本身未明示；跨來源核對結果見下。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 本日はどのようなお手続きですか。", "sha256": "dd117adf7557a0ee1c19dc96325d145398a160d058a57796c348e44844f43a18", "text": "本日はどのようなお手続きですか。"}, {"label": "p2 今日はどんなお手続きでしょうか。", "sha256": "ae352772c879d6cca0d4b1d328c5211d6b8ff8bc61a3322e0c8b97752bbf4561", "text": "今日はどんなお手続きでしょうか。"}, {"label": "p3 本日のお手続きをお伺いできますか。", "sha256": "87378fc8fc434b689b522e1de85e6bb6971f170655a0462fa5b490da70a2393d", "text": "本日のお手続きをお伺いできますか。"}, {"label": "response 口座を開きたいです。", "sha256": "61ec5b84ee47e3d9d3b4511eb8ea1086f8b5c30d72a43df7c99d1ffb178dd68f", "text": "口座を開きたいです。"}]
- **可證正選 ID（僅內部）：`a`。** 受審三語選項與固定選項原文逐字一致，並核同版真實收件；依據與版本詳見 `jp-student-correct-id-evidence-2026-12-17.json`。不得題前顯示。
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## bank-account-opening.documents

- 已收題版 `b50413d8155eca5ba28c073befd27b8a68f7a49bf93429c7ed367895d3168c19`；來源版 `2c6bd17d8bbf886cc2db03c4075eec8eee29009c78246edc6a458b55b1f0038b`；題級可採用，未記逐語審核。
- 日本銀行日文介面工作譯稿尚未採用；不以候選取代此版或推開戶成功。
- 制度來源僅限既有官方核對範圍；具體資格、費用或結果不可由虛構例子推定。
- 題前（歷史版本）：{"en": "You are at a bank counter. The teller begins speaking.", "zh-Hans": "你在银行柜台，工作人员开始说话。", "zh-Hant": "你在銀行窗口，行員開始說話。"}
- 三語選項（來源未標穩定 ID）：["要在留卡和學生證 / 只要護照 / 要房租收據", "要在留卡和学生证 / 只要护照 / 要房租收据", "Request residence card and student ID / Request only a passport / Request a rent receipt"]
- 答後三語個案／回應：{"en": {"action": "Present both documents.", "after_example": "You have your residence card and student ID with you.", "before": "You are at a bank counter. The teller begins speaking.", "correct_feedback": "Show both your residence card and student ID.", "original_context": "You have your residence card and student ID with you.", "response": "こちらです。"}, "zh-Hans": {"action": "出示两张证件。", "after_example": "你带着自己的在留卡和学生证。", "before": "你在银行柜台，工作人员开始说话。", "correct_feedback": "出示在留卡与学生证。", "original_context": "你带着自己的在留卡和学生证。", "response": "こちらです。"}, "zh-Hant": {"action": "出示兩張證件。", "after_example": "你帶著自己的在留卡和學生證。", "before": "你在銀行窗口，行員開始說話。", "correct_feedback": "出示在留卡與學生證。", "original_context": "你帶著自己的在留卡和學生證。", "response": "こちらです。"}}
- 答後解說：{"en": "Show both your residence card and student ID.", "zh-Hans": "出示在留卡与学生证。", "zh-Hant": "出示在留卡與學生證。"}
- 來源內部正選穩定 ID：此受審欄本身未明示；跨來源核對結果見下。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 在留カードと学生証を見せてください。", "sha256": "3f5f2fb04fd8f9905b7eff59cb87b9d5a83368bad17c7efd6797a4b56abdc84f", "text": "在留カードと学生証を見せてください。"}, {"label": "p2 在留カードと学生証をお願いします。", "sha256": "392e750d6ac978c74326f87625d01b2aa8ff883a161003eb4f376ee9ebdf98f7", "text": "在留カードと学生証をお願いします。"}, {"label": "p3 在留カードと学生証をご提示ください。", "sha256": "57456774df2c3cb36971b4da07a38534cae17af2dc66d37a9a077fc865b98af7", "text": "在留カードと学生証をご提示ください。"}, {"label": "response こちらです。", "sha256": "7c99bac01793009e938bed5d63093144da36ec511003523fab2c190a39959549", "text": "こちらです。"}]
- **可證正選 ID（僅內部）：`a`。** 受審三語選項與固定選項原文逐字一致，並核同版真實收件；依據與版本詳見 `jp-student-correct-id-evidence-2026-12-17.json`。不得題前顯示。
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## bank-account-opening.seal-signature-guidance

- 已收題版 `f4557e19f473039441092516a61fd2be7f67f27a86f0bf791eeda343bc395501`；來源版 `b4bcc16255e23ad49da60578f30ffadd7ba03bbe3f366005e5c7d5e3a0fe87bc`；題級可採用，未記逐語審核。
- 日本銀行日文介面工作譯稿尚未採用；不以候選取代此版或推開戶成功。
- 制度來源僅限既有官方核對範圍；具體資格、費用或結果不可由虛構例子推定。
- 題前（歷史版本）：{"en": {"before": "You have a seal and have asked the teller whether a signature can be used.", "correct_feedback": "Bring a seal; whether a signature can be used will be checked. This does not mean it has been accepted or refused.", "correct_feedback_after_incorrect": "Bring a seal; whether a signature can be used will be checked. This does not mean it has been accepted or refused.", "incorrect_prefix": "Not quite.", "prompt": "Listen and select the meaning."}, "zh-Hans": {"before": "你带着印章，先向柜台询问过签名是否可用。", "correct_feedback": "请准备印章，签名是否可用另行确认；不代表已接受或拒绝签名。", "correct_feedback_after_incorrect": "请准备印章，签名是否可用另行确认；不代表已接受或拒绝签名。", "incorrect_prefix": "这次未答对。", "prompt": "听对方的话，选出意思。"}, "zh-Hant": {"before": "你帶著印章，先向窗口詢問過簽名是否可用。", "correct_feedback": "請備印章，簽名可否另行確認；不代表已接受或拒絕簽名。", "correct_feedback_after_incorrect": "請備印章，簽名可否另行確認；不代表已接受或拒絕簽名。", "incorrect_prefix": "這次未答對。", "prompt": "聽對方的話，選出意思。"}}
- 三種問法："印鑑をお持ちください。サインについては確認いたします。／印鑑をご用意ください。サインが使えるかは確認します。／印鑑をお願いします。署名を使えるかどうかは確認いたします。"
- 三語選項：["請備印章，簽名可否待確認 / 請備印章，簽名已被拒絕 / 只要簽名，不需印章", "请准备印章，签名是否可用待确认 / 请准备印章，签名已被拒绝 / 只需签名，不需印章", "Bring a seal; signature use will be checked / Bring a seal; signature use has been refused / Only a signature is needed; no seal is required"]
- 回應："はい、印鑑を持っています。"
- 答後與解說（含回應前揭示依來源時序）：{"解說": "請備印章，簽名可否另行確認；不代表已接受或拒絕簽名。／请准备印章，签名是否可用另行确认；不代表已接受或拒绝签名。／Bring a seal; whether a signature can be used will be checked. This does not mean it has been accepted or refused."}
- 正選穩定 ID：此收件本身未明示；跨來源核對結果見下。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 印鑑をお持ちください。サインについては確認いたします。", "sha256": "07e88b2038c7ca56e992882a38487db87a5d5aa5a40640dd89ca4316ccfdae02", "text": "印鑑をお持ちください。サインについては確認いたします。"}, {"label": "p2 印鑑をご用意ください。サインが使えるかは確認します。", "sha256": "eea73eeaa65ac3c8dcf686375af7c09cf92553e815954f3990e1a434042acabf", "text": "印鑑をご用意ください。サインが使えるかは確認します。"}, {"label": "p3 印鑑をお願いします。署名を使えるかどうかは確認いたします。", "sha256": "1582a9a60fb31f138e674be762482302ffb0810bf866f1d5ed1db5fd71c2650f", "text": "印鑑をお願いします。署名を使えるかどうかは確認いたします。"}, {"label": "response はい、印鑑を持っています。", "sha256": "7bf8d9492bf19b1748019228855d63da86d7fb19917c046e0447587f1edea8dd", "text": "はい、印鑑を持っています。"}]
- **可證正選 ID（僅內部）：`a`。** 受審三語選項與固定選項原文逐字一致，並核同版真實收件；依據與版本詳見 `jp-student-correct-id-evidence-2026-12-17.json`。不得題前顯示。
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## bank-account-opening.address

- 已收題版 `33d71dc056beb9c2569853d6c73203e480e34d4bbb7168574225e5925796de46`；來源版 `9e4a7586ed1b7be71065d9fca3706aac04116e81cdec103e7e6712c6d1ee7287`；題級可採用，未記逐語審核。
- 日本銀行日文介面工作譯稿尚未採用；不以候選取代此版或推開戶成功。
- 制度來源僅限既有官方核對範圍；具體資格、費用或結果不可由虛構例子推定。
- 題前（歷史版本）：{"en": "A fictional form and pen are in front of you.", "zh-Hans": "面前有虚构表单与笔。", "zh-Hant": "面前有虛構表單與筆。"}
- 三語選項（來源未標穩定 ID）：["填住址及電話 / 填學校名稱 / 填護照號碼", "填地址及电话 / 填学校名称 / 填护照号码", "Write address and phone number / Write school name / Write passport number"]
- 答後三語個案／回應：{"en": {"action": "Demonstrate writing an address and phone number with fictional information; do not enter real personal data.", "after_example": "A fictional form and pen are in front of you.", "before": "A fictional form and pen are in front of you.", "correct_feedback": "Write the address and phone number.", "original_context": "A fictional form and pen are in front of you.", "response": "", "response_translation": ""}, "zh-Hans": {"action": "以虚构资料示意填写地址和电话，不输入真实个人信息。", "after_example": "面前有虚构表单与笔。", "before": "面前有虚构表单与笔。", "correct_feedback": "填写地址和电话。", "original_context": "面前有虚构表格和笔。", "response": "", "response_translation": ""}, "zh-Hant": {"action": "以虛構資料示意填寫住址及電話，不輸入真實個資。", "after_example": "面前有虛構表單與筆。", "before": "面前有虛構表單與筆。", "correct_feedback": "填住址與電話。", "original_context": "面前有虛構表單與筆。", "response": "", "response_translation": ""}}
- 答後解說：{"en": "Write the address and phone number.", "zh-Hans": "填写地址和电话。", "zh-Hant": "填住址與電話。"}
- 來源內部正選穩定 ID：此受審欄本身未明示；跨來源核對結果見下。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 こちらに住所と電話番号をご記入ください。", "sha256": "131780b048c74e41e4924eab4198531332c2834d0b0ffb9a3b7a9261c62d010d", "text": "こちらに住所と電話番号をご記入ください。"}, {"label": "p2 ご住所と電話番号をここに書いてください。", "sha256": "31abaeddfab7b357119abb707b34bb862ff2682ae636b991016f08a40fbcdc88", "text": "ご住所と電話番号をここに書いてください。"}, {"label": "p3 住所と電話番号をこちらにご記入ください。", "sha256": "1be47b11df7b4e40a2eee8ea3064df3e6805b1a5d8877212d120de9b114c19e0", "text": "住所と電話番号をこちらにご記入ください。"}]
- **可證正選 ID（僅內部）：`a`。** 受審三語選項與固定選項原文逐字一致，並核同版真實收件；依據與版本詳見 `jp-student-correct-id-evidence-2026-12-17.json`。不得題前顯示。
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## bank-account-opening.purpose

- 已收題版 `4de1d1d8ec8c460ca85fce290f4d568973d81066fa27f5c138b175ad026a9674`；來源版 `0094eb5ac08e4a8ad74b4574a5024456048b89a2fad4ca92dc90b06c83174902`；題級可採用，未記逐語審核。
- 日本銀行日文介面工作譯稿尚未採用；不以候選取代此版或推開戶成功。
- 制度來源僅限既有官方核對範圍；具體資格、費用或結果不可由虛構例子推定。
- 題前（歷史版本）：{"en": "You are at a bank counter. The teller begins speaking.", "zh-Hans": "你在银行柜台，工作人员开始说话。", "zh-Hant": "你在銀行窗口，行員開始說話。"}
- 三語選項（來源未標穩定 ID）：["問開戶用途 / 問房間格局 / 問下課時間", "问开户用途 / 问房间户型 / 问下课时间", "Ask the purpose of the account / Ask the room layout / Ask when class ends"]
- 答後三語個案／回應：{"en": {"action": "", "after_example": "The account is intended for living expenses.", "before": "You are at a bank counter. The teller begins speaking.", "correct_feedback": "Say the account is for living expenses.", "original_context": "The account is intended for living expenses.", "response": "生活費のためです。"}, "zh-Hans": {"action": "", "after_example": "这个账户预备用于生活费。", "before": "你在银行柜台，工作人员开始说话。", "correct_feedback": "说明生活费用途。", "original_context": "这个账户预备用于生活费。", "response": "生活費のためです。"}, "zh-Hant": {"action": "", "after_example": "這個帳戶預定用於生活費。", "before": "你在銀行窗口，行員開始說話。", "correct_feedback": "說明生活費用途。", "original_context": "這個帳戶預定用於生活費。", "response": "生活費のためです。"}}
- 答後解說：{"en": "Say the account is for living expenses.", "zh-Hans": "说明生活费用途。", "zh-Hant": "說明生活費用途。"}
- 來源內部正選穩定 ID：此受審欄本身未明示；跨來源核對結果見下。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 口座は何にお使いになりますか。", "sha256": "6adcb371466532142a7f01a2495986a45896a91e2b4a6c84f2dab93d0e4cc1db", "text": "口座は何にお使いになりますか。"}, {"label": "p2 口座を開く目的を教えてください。", "sha256": "088f244542a8db96ff0e4b17d594864d446b92d8defbbf7abe8adbee81723ce7", "text": "口座を開く目的を教えてください。"}, {"label": "p3 この口座のご利用目的は何ですか。", "sha256": "c71b33782f6dc8c6da559e5874b8d8a5e8123da138655d68675d8a8decc13a52", "text": "この口座のご利用目的は何ですか。"}, {"label": "response 生活費のためです。", "sha256": "a4eda47078783fbc09fbea8515a80bfd1ba4d1215b94da605b0f7ff492a697dc", "text": "生活費のためです。"}]
- **可證正選 ID（僅內部）：`a`。** 受審三語選項與固定選項原文逐字一致，並核同版真實收件；依據與版本詳見 `jp-student-correct-id-evidence-2026-12-17.json`。不得題前顯示。
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## bank-account-opening.card-delivery

- 已收題版 `90fc9ac0ab6dfff54d457afafd2c53fb873818ef3637dddc6949157e5413e4ca`；來源版 `44bb077bc2ca2c54087c3ebea3355b648ac4e44b17fa05ed8ad66ecff41e4251`；題級可採用，未記逐語審核。
- 日本銀行日文介面工作譯稿尚未採用；不以候選取代此版或推開戶成功。
- 制度來源僅限既有官方核對範圍；具體資格、費用或結果不可由虛構例子推定。
- 題前（歷史版本）：{"en": {"before": "Your current home address matches your registered address.", "correct_feedback": "In this example, the card will be mailed to the registered address; check with your bank for actual arrangements.", "correct_feedback_after_incorrect": "In this example, the card will be mailed to the registered address; check with your bank for actual arrangements.", "incorrect_prefix": "Not quite.", "prompt": "Listen and select the meaning."}, "zh-Hans": {"before": "你的现居地址与银行登记地址相同。", "correct_feedback": "本例卡片会寄到登记地址；实际以银行通知为准。", "correct_feedback_after_incorrect": "本例卡片会寄到登记地址；实际以银行通知为准。", "incorrect_prefix": "这次未答对。", "prompt": "听对方的话，选出意思。"}, "zh-Hant": {"before": "你的現居住址與銀行登記住址相同。", "correct_feedback": "本例卡片會寄到登記住址；實際以銀行通知為準。", "correct_feedback_after_incorrect": "本例卡片會寄到登記住址；實際以銀行通知為準。", "incorrect_prefix": "這次未答對。", "prompt": "聽對方的話，選出意思。"}}
- 三種問法："キャッシュカードはご住所に郵送します。／カードはご登録の住所へお送りします。／キャッシュカードはご自宅にお届けします。"
- 三語選項：["卡寄至登記住址 / 當場領卡 / 卡寄至學校", "卡寄至登记地址 / 当场领卡 / 卡寄至学校", "Card will be mailed to the registered address / Collect it immediately / Card will be mailed to school"]
- 回應："わかりました。"
- 答後與解說（含回應前揭示依來源時序）：{"解說": "本例卡片會寄到登記住址；實際以銀行通知為準。／本例卡片会寄到登记地址；实际以银行通知为准。／In this example, the card will be mailed to the registered address; check with your bank for actual arrangements."}
- 正選穩定 ID：此受審欄本身未明示；v6 跨來源核對結果見下。
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": "p1 キャッシュカードはご住所に郵送します。", "sha256": "55c830301c82fd60afe99d842175b9aeeb06256e77f6b913cddbddf7bfccb8e6", "text": "キャッシュカードはご住所に郵送します。"}, {"label": "p2 カードはご登録の住所へお送りします。", "sha256": "e562b9258d0dbff06c5b1a8336bcdfe5a1e03c9754febeb2e1da5250f4be0864", "text": "カードはご登録の住所へお送りします。"}, {"label": "p3-fast-mix キャッシュカードはご自宅にお届けします。", "sha256": "bd5933bce8893447dfe090c1ef98dd88a03e22d13941b72c6ab892446a050a2a", "text": "キャッシュカードはご自宅にお届けします。"}, {"label": "response わかりました。", "sha256": "d5e1f7f81ff08b2c665c640ff5f7bd1601b0b96a823ce44410afbfe3e6240196", "text": "わかりました。"}]
- **可證正選 ID（僅內部）：`a`。** v6 正選、三語選項與快照來源／題版及同版收件一致；見 `jp-student-correct-id-evidence-2026-12-17.json`，不得題前顯示。
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## 尚待整合

- 素材 SHA 僅作來源證據，不代表圖片或聲音已複製、合法使用或正式可載入；不播放或重聽既有免重聽音。
- 本場使用者題級收件及較新明確採用只限各自版本，不推定未匯出決定；題前、答後、UI、母語、權利及防洩答仍待獨立核對。
- 現行 App schema 與本稿表示不等同，未更改正式 index 或 App。
