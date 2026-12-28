# timed-entry-tickets：逐題內容工作稿

**非正式格式、不可發布；含答案、非盲測。** 固定實景題級收件，不能推每一語言、音軌、素材權利或實機已驗。題前與答後必須分開，歷史版本不可覆蓋較新決定。

來源 `jp-timed-entry-realistic-v2-2026-12-04/data.json` SHA `ad78bf2b1623cd2d252db97c560b3d57b4092de9e4fd136bb8b4b462af5efddb`；使用者原始匯出 SHA `3d41a00c2bc872420dde9a387efee72ed40569e6353bb0607dd25758ce103574`；收件 SHA `d759898e308be41baaa252de76a6791063d60acc6cb76dd400c6d004c0742083`；圖片與頁面 manifest SHA `41ddd320f307c5c406fe8e08b7e2ddfd15c674daccfe76d26f31fcd5f65df44b`。圖片未複製，權利與 UI 尚未完成。

## timed-entry-tickets.time-slot

- 收件題版 `68d98f30a939ca37fb4610d73f3531d773cc6b49d3d6528898fc780f086bca0a`；來源版本 `0689f976c14bbc43b01ad1530d4ebfcefcd2def2f3aab32e93ba2bfd75807469`，題級可採用，不推逐語審查。
- 題前：{"en": "You are at a fictional venue ticket counter. The clerk speaks.", "zh-Hans": "你在虚构展馆的售票窗口，售票员开始说话。", "zh-Hant": "你在虛構展館的售票窗口，售票員開始說話。"}
- 三語選項（優先受審 review_text.選項）：["詢問想要哪個入場時段 / 詢問要停留幾小時 / 詢問幾號出口", "询问想要哪个入场时段 / 询问要停留几小时 / 询问几号出口", "Asks which entry time you want / Asks how many hours you will stay / Asks which exit"]
- 來源可證正選 ID：`a`。
- 回應："10時の回をお願いします。"
- 答後三語個案／解說：{"after": {"en": {"after_example": "The fictional venue offers 10:00 and 11:00 entry; you choose 10:00.", "before": "You are at a fictional venue ticket counter. The clerk speaks.", "correct_feedback": "回 means an entry session here.", "original_context": "The fictional venue offers 10:00 and 11:00 entry; you choose 10:00.", "response": "10時の回をお願いします。", "response_translation": "The 10:00 session, please."}, "zh-Hans": {"after_example": "虚构展馆提供十点与十一点入场；你选十点。", "before": "你在虚构展馆的售票窗口，售票员开始说话。", "correct_feedback": "回在这里指一个入场场次。", "original_context": "虚构展馆提供十点与十一点入场；你选十点。", "response": "10時の回をお願いします。", "response_translation": "请给我十点场。"}, "zh-Hant": {"after_example": "虛構展館提供十點與十一點入場；你選十點。", "before": "你在虛構展館的售票窗口，售票員開始說話。", "correct_feedback": "回在此指一個入場場次。", "original_context": "虛構展館提供十點與十一點入場；你選十點。", "response": "10時の回をお願いします。", "response_translation": "請給我十點場。"}}, "explanation": {"en": "回 means an entry session here.", "zh-Hans": "回在这里指一个入场场次。", "zh-Hant": "回在此指一個入場場次。"}}
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "p1 何時の入場をご希望ですか。", "sha256": "8a2da9b811b0638c3b007758228220a6a0977a96ec3553f9d193270ecbc5ed31", "text": "何時の入場をご希望ですか。"}, {"label": "p2 ご希望の入場時間は何時ですか。", "sha256": "21dc23af12d08293352615e8057b4ab134bcd195fcf4dd40a77979392ae4ffab", "text": "ご希望の入場時間は何時ですか。"}, {"label": "p3 何時の回になさいますか。", "sha256": "c78285cbde79de96424ff28af84aa498b84cf58e6a216e6d2944b84bbb2481a8", "text": "何時の回になさいますか。"}, {"label": "response 10時の回をお願いします。", "sha256": "0e2b7ebac98435aa7ba5fb9417bf4d6b25a073d7214d2b333852c04272399072", "text": "10時の回をお願いします。"}]
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## timed-entry-tickets.ticket-count

- 收件題版 `ff3f75e7e2f9a6cc39d87f4a692ae1f70f525a1f928f04078e2a2ea1b496852d`；來源版本 `454ee1b948a20faa5a8af19cc492b99ab2dcf8fa2034374266f2f58ca5916163`，題級可採用，不推逐語審查。
- 題前：{"en": "You are at a fictional venue ticket counter. The clerk speaks.", "zh-Hans": "你在虚构展馆的售票窗口，售票员开始说话。", "zh-Hant": "你在虛構展館的售票窗口，售票員開始說話。"}
- 三語選項（優先受審 review_text.選項）：["詢問票券張數 / 詢問入場時段 / 詢問付款金額", "询问票券张数 / 询问入场时段 / 询问付款金额", "Asks how many tickets / Asks the entry time / Asks the amount to pay"]
- 來源可證正選 ID：`a`。
- 回應："二枚お願いします。"
- 答後三語個案／解說：{"after": {"en": {"after_example": "You want two tickets.", "before": "You are at a fictional venue ticket counter. The clerk speaks.", "correct_feedback": "Use 枚 to count tickets.", "original_context": "You want two tickets.", "response": "二枚お願いします。", "response_translation": "Two tickets, please."}, "zh-Hans": {"after_example": "你要买两张票。", "before": "你在虚构展馆的售票窗口，售票员开始说话。", "correct_feedback": "票券张数使用枚。", "original_context": "你要买两张票。", "response": "二枚お願いします。", "response_translation": "请给我两张。"}, "zh-Hant": {"after_example": "你要買兩張票。", "before": "你在虛構展館的售票窗口，售票員開始說話。", "correct_feedback": "票券張數使用枚。", "original_context": "你要買兩張票。", "response": "二枚お願いします。", "response_translation": "請給我兩張。"}}, "explanation": {"en": "Use 枚 to count tickets.", "zh-Hans": "票券张数使用枚。", "zh-Hant": "票券張數使用枚。"}}
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "p1 チケットは何枚ですか。", "sha256": "2a5a529635e3cf75adb03a056ec6a4c8fd11bbc2aa66822e2f5b700fe4a8fcd9", "text": "チケットは何枚ですか。"}, {"label": "p2 何枚お求めですか。", "sha256": "a011a707edb3c49cb172f24ad22710b4a1916409a5ed74ccc0640f90ad36da00", "text": "何枚お求めですか。"}, {"label": "p3 チケットは何枚ご入用ですか。", "sha256": "59d4363bbd08bf2004a6d244421b13498c834d3bc4461e8a5193ee5c336956c3", "text": "チケットは何枚ご入用ですか。"}, {"label": "response 二枚お願いします。", "sha256": "94819bad29941eb0a9b9538f338310c31ff51021a3dcc43cd979fa61c73a62a7", "text": "二枚お願いします。"}]
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## timed-entry-tickets.ticket-type

- 收件題版 `037c7e5043ca0bd0785008067137d64c21c3f8bfcc1dcef3011aaeea8f076a24`；來源版本 `2612a7e1a22568ca4e1ae072f61e4263b26b4c6dcafc1f33629ff737b26d61bc`，題級可採用，不推逐語審查。
- 題前：{"en": "You are at a fictional venue ticket counter. The clerk speaks.", "zh-Hans": "你在虚构展馆的售票窗口，售票员开始说话。", "zh-Hant": "你在虛構展館的售票窗口，售票員開始說話。"}
- 三語選項（優先受審 review_text.選項）：["詢問成人票與學生票各幾張 / 詢問幾點關館 / 詢問有幾件行李", "询问成人票与学生票各几张 / 询问几点闭馆 / 询问有几件行李", "Asks how many adult and student tickets / Asks the closing time / Asks how many bags"]
- 來源可證正選 ID：`a`。
- 回應："大人一枚、学生一枚です。"
- 答後三語個案／解說：{"after": {"en": {"after_example": "In this example one adult and one student qualify under the fictional venue rules.", "before": "You are at a fictional venue ticket counter. The clerk speaks.", "correct_feedback": "Ticket types and eligibility are fictional; check the venue rules.", "original_context": "In this example one adult and one student qualify under the fictional venue rules.", "response": "大人一枚、学生一枚です。", "response_translation": "One adult and one student ticket."}, "zh-Hans": {"after_example": "本例一位成人及一位符合虚构展馆学生票条件的学生。", "before": "你在虚构展馆的售票窗口，售票员开始说话。", "correct_feedback": "票种及学生资格依本例规则，实际以展馆公告为准。", "original_context": "本例一位成人及一位符合虚构展馆学生票条件的学生。", "response": "大人一枚、学生一枚です。", "response_translation": "成人一张，学生一张。"}, "zh-Hant": {"after_example": "本例一位成人及一位符合虛構展館學生票條件的學生。", "before": "你在虛構展館的售票窗口，售票員開始說話。", "correct_feedback": "票種及學生資格依本例規則，實際以展館公告為準。", "original_context": "本例一位成人及一位符合虛構展館學生票條件的學生。", "response": "大人一枚、学生一枚です。", "response_translation": "成人一張，學生一張。"}}, "explanation": {"en": "Ticket types and eligibility are fictional; check the venue rules.", "zh-Hans": "票种及学生资格依本例规则，实际以展馆公告为准。", "zh-Hant": "票種及學生資格依本例規則，實際以展館公告為準。"}}
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "p1 大人と学生、それぞれ何枚ですか。", "sha256": "f78bd5b46427d5f85be94bc369b9363897cacf1e220477d19967f32711aed192", "text": "大人と学生、それぞれ何枚ですか。"}, {"label": "p2 大人券と学生券は何枚ずつですか。", "sha256": "86779d36e6c70d889103042e81018d37701ae1921e29133d44339cb124b7f270", "text": "大人券と学生券は何枚ずつですか。"}, {"label": "p3 大人と学生の内訳を教えてください。", "sha256": "58b367cbaab687e6bdb27762c399bc7c874f3c3c86d8576fd2c5287d5a906b90", "text": "大人と学生の内訳を教えてください。"}, {"label": "response 大人一枚、学生一枚です。", "sha256": "f295ea98657ec78eabb42d674ad91011fae1d9fc27222b50eb6ce05145093fb9", "text": "大人一枚、学生一枚です。"}]
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## timed-entry-tickets.show-qr

- 收件題版 `6eb54fc17ced735b04056667f3a832d6c636c5cc95b4496677c62cecefef9a71`；來源版本 `3b3ef985b26ce0559b73d5b07b687282c8e26118f4677311d9cea3a5e5e552b3`，題級可採用，不推逐語審查。
- 題前：{"en": "You have a ticket and are at a fictional venue entrance, with the QR ticket on your phone.", "zh-Hans": "你已购票，正在虚构展馆入口，手机显示 QR 票券。", "zh-Hant": "你已購票，正在虛構展館入口，手機顯示 QR 票券。"}
- 三語選項（優先受審 review_text.選項）：["出示手機上的 QR 票券 / 用手機掃描入口張貼的 QR 碼 / 把 QR 票券傳送給朋友", "出示手机上的 QR 票券 / 用手机扫描入口张贴的 QR 码 / 把 QR 票券发送给朋友", "Show the QR ticket on your phone / Scan a QR code posted at the entrance / Send the QR ticket to a friend"]
- 來源可證正選 ID：`a`。
- 回應："こちらです。"
- 答後三語個案／解說：{"after": {"en": {"action": "", "after_example": "You have purchased a ticket and have a fictional QR ticket open on your phone.", "before": "You have a ticket and are at a fictional venue entrance, with the QR ticket on your phone.", "correct_feedback": "ご提示ください means please show it.", "original_context": "You have purchased a ticket and have a fictional QR ticket open on your phone.", "response": "こちらです。", "response_translation": "Here it is."}, "zh-Hans": {"action": "", "after_example": "已购票，手机上显示虚构 QR 票券，在入口等待验票。", "before": "你已购票，正在虚构展馆入口，手机显示 QR 票券。", "correct_feedback": "ご提示ください是请出示。", "original_context": "已购票，手机上显示虚构 QR 票券，在入口等待验票。", "response": "こちらです。", "response_translation": "在这里。"}, "zh-Hant": {"action": "", "after_example": "已購票，手機上顯示虛構 QR 票券，在入口等待驗票。", "before": "你已購票，正在虛構展館入口，手機顯示 QR 票券。", "correct_feedback": "ご提示ください是請出示。", "original_context": "已購票，手機上顯示虛構 QR 票券，在入口等待驗票。", "response": "こちらです。", "response_translation": "在這裡。"}}, "explanation": {"en": "ご提示ください means please show it.", "zh-Hans": "ご提示ください是请出示。", "zh-Hant": "ご提示ください是請出示。"}}
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "p1 QRコードをご提示ください。", "sha256": "6f04cf6dc885a29fb51e01641822338df2c4233e28d0a31f7444bcceefab9dad", "text": "QRコードをご提示ください。"}, {"label": "p2 QRコードを見せてください。", "sha256": "e480646008245caee3bb119ff3bdbb6623277671bc8a44b7e6720f3641753e36", "text": "QRコードを見せてください。"}, {"label": "p3 チケットのQRコードをお願いします。", "sha256": "53feec9c3e119e9855275deafd296e508483a732141b8867577c282b81b9eb42", "text": "チケットのQRコードをお願いします。"}, {"label": "response こちらです。", "sha256": "1f987c5f03dae8c57dfe496f781b1f2c52a124e8fa4a5e28b28d5c024cbfcf4c", "text": "こちらです。"}]
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## timed-entry-tickets.no-reentry

- 收件題版 `f72dd17ced54727f8e51d00ffc337d9ec916d2afe6f9050f1fffb2e736b5e791`；來源版本 `318b2021043e35958e8b3eea5007566caa7d9a063ba93664abdfaeaca8282423`，題級可採用，不推逐語審查。
- 題前：{"en": "You are entering the fictional venue; staff explain the rule after leaving.", "zh-Hans": "你正进入虚构展馆，入口工作人员说明离场后的规定。", "zh-Hant": "你正進入虛構展館，入口人員說明離場後的規定。"}
- 三語選項（優先受審 review_text.選項）：[{"id": "a", "text": {"en": "You cannot re-enter after leaving", "zh-Hans": "离场后不能再入场", "zh-Hant": "離場後不能再入場"}}, {"id": "b", "text": {"en": "You can re-enter as often as you like", "zh-Hans": "离场后可无限次再入场", "zh-Hant": "離場後可無限次再入場"}}, {"id": "c", "text": {"en": "You cannot enter now", "zh-Hans": "现在不能入场", "zh-Hant": "現在不能入場"}}]
- 來源可證正選 ID：`a`。
- 回應："再入場できないんですね。"
- 答後三語個案／解說：{"after": null, "explanation": {"en": "再入場 means re-entry; this is only the fictional venue rule.", "zh-Hans": "再入場是再次入场；仅适用本虚构展馆。", "zh-Hant": "再入場是再次入場；僅適用本虛構展館。"}}
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "p1 一度出ると再入場できません。", "sha256": "14d6b6eefe3bd256b56161d351c7af825ed20e36f99b004200d5e2c966e6eea9", "text": "一度出ると再入場できません。"}, {"label": "p2 退場後の再入場はできません。", "sha256": "25732cbf52f605f4a5814a50bc25ce88930f718d853a5f4a3dee7ebbb9a37bd2", "text": "退場後の再入場はできません。"}, {"label": "p3 出られた後は再入場できませんのでご注意ください。", "sha256": "6f9ca206e16e3bf0b9041c7e01bcf13d2a456f203664a0f3866575b042968aa9", "text": "出られた後は再入場できませんのでご注意ください。"}, {"label": "response 再入場できないんですね。", "sha256": "2210028b22088eefe0a8a95e6b171de53194ca97fd4056142fda78da2eb81488", "text": "再入場できないんですね。"}]
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## timed-entry-tickets.large-luggage

- 收件題版 `00ba28b442aa5c07cd17b23430b902319258ff50b4c95ee5eac775e53b6e4944`；來源版本 `f06c0fdd16a39f13f9a6d17b28a521b0347f377d4cbcf71a77ce1eb98af9a697`，題級可採用，不推逐語審查。
- 題前：{"en": "You have a large bag and ask about the luggage rules at the fictional venue entrance.", "zh-Hans": "你携带大型行李，在虚构展馆入口询问行李规定。", "zh-Hant": "你攜帶大型行李，在虛構展館入口詢問行李規定。"}
- 三語選項（優先受審 review_text.選項）：[{"id": "a", "text": {"en": "Put the large bag in a locker", "zh-Hans": "把大件行李放储物柜", "zh-Hant": "把大件行李放置物櫃"}}, {"id": "b", "text": {"en": "Bring the large bag into the exhibition", "zh-Hans": "把行李带进展厅", "zh-Hant": "把行李帶進展場"}}, {"id": "c", "text": {"en": "Give the bag to another visitor", "zh-Hans": "把行李交给其他访客", "zh-Hant": "把行李交給其他訪客"}}]
- 來源可證正選 ID：`a`。
- 回應："ロッカーですね。"
- 答後三語個案／解說：{"after": null, "explanation": {"en": "ロッカー is a locker; this rule is fictional.", "zh-Hans": "ロッカー是储物柜；此处为虚构规定。", "zh-Hant": "ロッカー是置物櫃；此處是虛構規定。"}}
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "p1 大きなお荷物はロッカーにお預けください。", "sha256": "f0b309ac99dd2f089c1acc02dff8dd0f224553dabab84eb580166f54cbeb235c", "text": "大きなお荷物はロッカーにお預けください。"}, {"label": "p2 大きい荷物はロッカーに入れてください。", "sha256": "29c74488e0300e31ae4da4955d354da7e592ac3c22d1114d89c3c774df3e92c9", "text": "大きい荷物はロッカーに入れてください。"}, {"label": "p3 大型のお荷物はロッカーをご利用ください。", "sha256": "5d0e0bb0287e971125e206724d9a6ef17be1b9cfeffcf7329f80d6d6ffe91d03", "text": "大型のお荷物はロッカーをご利用ください。"}, {"label": "response ロッカーですね。", "sha256": "6592396a4b4a0a1c1c169aa518cc8fd41bc2bbdc740414bae57e7fe739d69163", "text": "ロッカーですね。"}]
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## 圖片與來源檔案固定證據

以下清冊僅提供版本及 SHA，未將媒體納入本工作樹：

```json
{
  "background.png": "db7009bda0aea8ebe8a8877026f572084ff008749b43d449c1126bd9f257a7f6",
  "entrance.png": "99db4773859620a82458043d0d697b36219a97249e4f5ce1236e9486efcbea97",
  "luggage.png": "9947816994527acc431e1006da79738ddef362a3eeeeeb6faf079532240f5a5f",
  "index.html": "f51ca04d1c54c572cda26a4bdaf02d14f0dc17db165e57e256e4cb3564dda624",
  "app.js": "223178db91060f414ed67649323ec683c8e401d9fd6f8cc351c496f21f9f551b",
  "data.json": "ad78bf2b1623cd2d252db97c560b3d57b4092de9e4fd136bb8b4b462af5efddb"
}
```

未決的母語、時序、防洩答、無障礙、真 UI 與媒體權利須完成；同版題級採用不代替這些工作。
