# station-transfer：逐題內容工作稿

**非正式格式、不可發布；含答案、非盲測。** 固定實景題級收件，不能推每一語言、音軌、素材權利或實機已驗。題前與答後必須分開，歷史版本不可覆蓋較新決定。

來源 `jp-station-transfer-realistic-2026-12-04/data.json` SHA `356e63ae759d36aac7dd1b85713d1697dd6e5379dae6fc5edffb52bde53cb52b`；使用者原始匯出 SHA `75971737370d5340b9d946d41e1aa344e3555246d7b1be4d13e604b0a2b6d12f`；收件 SHA `d759898e308be41baaa252de76a6791063d60acc6cb76dd400c6d004c0742083`；圖片與頁面 manifest SHA `03a45d32bcbb8daae5eb2d67af7cbefd387aae1d053fbbce21cca37d28a60126`。圖片未複製，權利與 UI 尚未完成。

## station-transfer.destination

- 收件題版 `b88c362861078b538acf6eb75073b738d077f34e8255be6bfdd8e18ba4a86026`；來源版本 `36d7fcd5f27dd23675c912a03a798b3f2398ba38bfaf9cae89caab4cbed2c81e`，題級可採用，不推逐語審查。
- 題前：{"en": "You are speaking with a station staff member.", "zh-Hans": "你在车站与站务员交谈。", "zh-Hant": "你在車站與站務員交談。"}
- 三語選項（優先受審 review_text.選項）：["詢問目的站 / 詢問出發時間 / 詢問票價", "询问目的站 / 询问出发时间 / 询问票价", "Asks for the destination station / Asks the departure time / Asks the fare"]
- 來源可證正選 ID：`a`。
- 回應："みどり台駅です。"
- 答後三語個案／解說：{"after": {"en": {"after_example": "You are travelling to fictional Midoridai Station and have asked for directions.", "before": "You are speaking with a station staff member.", "correct_feedback": "駅 means station.", "original_context": "You are travelling to fictional Midoridai Station and have asked for directions.", "response": "みどり台駅です。", "response_translation": "Midoridai Station."}, "zh-Hans": {"after_example": "你要去虚构的みどり台站，向站务员问路后开始。", "before": "你在车站与站务员交谈。", "correct_feedback": "駅是车站。", "original_context": "你要去虚构的みどり台站，向站务员问路后开始。", "response": "みどり台駅です。", "response_translation": "绿台站。"}, "zh-Hant": {"after_example": "你要去虛構的みどり台站，向站務員問路後開始。", "before": "你在車站與站務員交談。", "correct_feedback": "駅是車站。", "original_context": "你要去虛構的みどり台站，向站務員問路後開始。", "response": "みどり台駅です。", "response_translation": "綠台站。"}}, "explanation": {"en": "駅 means station.", "zh-Hans": "駅是车站。", "zh-Hant": "駅是車站。"}}
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "p1 どちらの駅へ行かれますか。", "sha256": "f423113066d7b611389d99fa47e5a10e619ae2c9a627bafbbfcba4122885ba7a", "text": "どちらの駅へ行かれますか。"}, {"label": "p2 行き先の駅はどちらですか。", "sha256": "a6cbaa05a9008e2e9f6a341ff0fa6bf2b5f32c9360ba6df70b890f86f8442403", "text": "行き先の駅はどちらですか。"}, {"label": "p3 どちらの駅までですか。", "sha256": "95bcaf38ea91e44b9fb191ac24bb6f37f1bf24b8c88d999caa4e884e5a606c7d", "text": "どちらの駅までですか。"}, {"label": "response みどり台駅です。", "sha256": "597ad249cd5d47b4deccbcc6e1dea2a7b17abe2371c2a5be99fd5c5872fd897c", "text": "みどり台駅です。"}]
- 車站／巴士地點、方向與同步指示依來源場景限定，勿把指示解讀成已完成實際操作。
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## station-transfer.platform

- 收件題版 `f4d1602147284251489b75dfb49fe8f5916ddd6c577c17592e22e9b9d01a53ae`；來源版本 `32ebd6826610c1fe263f302c3510405ba3ef7ddca94da58df3ad54a1e8920540`，題級可採用，不推逐語審查。
- 題前：{"en": "In this example, staff direct you to the blue-line platform.", "zh-Hans": "本例站务员为你指示搭青线的月台。", "zh-Hant": "本例站務員為你指示搭青線的月台。"}
- 三語選項（優先受審 review_text.選項）：[{"id": "a", "text": {"en": "The blue line is at platform 2", "zh-Hans": "青线在二号月台", "zh-Hant": "青線在二號月台"}}, {"id": "b", "text": {"en": "The blue line is at platform 3", "zh-Hans": "青线在三号月台", "zh-Hant": "青線在三號月台"}}, {"id": "c", "text": {"en": "The blue line leaves at two", "zh-Hans": "青线两点出发", "zh-Hant": "青線兩點出發"}}]
- 來源可證正選 ID：`a`。
- 回應："２番ですね。"
- 答後三語個案／解說：{"after": null, "explanation": {"en": "番線 identifies the platform here.", "zh-Hans": "番線在这里指出发月台。", "zh-Hant": "番線在此指出發月台。"}}
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "p1 青線は２番ホームです。", "sha256": "1d24134d63c4b1d97c54fa2d76203a0cfdb8475f184f3840c83d08df48b1c4bc", "text": "青線は２番ホームです。"}, {"label": "p2 青線なら２番線からです。", "sha256": "b9ed7139d3fabf209b7b2908059237a25a4a859c019f66c32f7256a46a8c1ace", "text": "青線なら２番線からです。"}, {"label": "p3 青線は２番線から出ます。", "sha256": "39f90290f22ceb8bd4fa464f93cfcf7ea2331ba236eef2d7ea5093268bd66c02", "text": "青線は２番線から出ます。"}, {"label": "response ２番ですね。", "sha256": "f6a969fa6f0fb33cfcea7b8057eba51f139d85b7dadca6a31e071a7c5abcf34c", "text": "２番ですね。"}]
- 車站／巴士地點、方向與同步指示依來源場景限定，勿把指示解讀成已完成實際操作。
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## station-transfer.stops-here

- 收件題版 `e668587c8624f58e768ba48fe33faf96a24f17c7722ae31c970e09d13a372778`；來源版本 `69ff9b65f173bb2343e838117965e8627aeb5ea8dda418e0d8eb4f098e975c1e`，題級可採用，不推逐語審查。
- 題前：{"en": "You point to an approaching train and ask whether it stops at Sakuramachi.", "zh-Hans": "你指着即将到站的列车，询问是否停靠桜町。", "zh-Hant": "你指著即將到站的列車，詢問是否停靠桜町。"}
- 三語選項（優先受審 review_text.選項）：[{"id": "a", "text": {"en": "This train stops at Sakuramachi", "zh-Hans": "这班车停桜町", "zh-Hant": "這班車停桜町"}}, {"id": "b", "text": {"en": "This train does not stop at Sakuramachi", "zh-Hans": "这班车不停桜町", "zh-Hant": "這班車不停桜町"}}, {"id": "c", "text": {"en": "The service to Sakuramachi is suspended", "zh-Hans": "桜町的车已经停驶", "zh-Hant": "桜町的車已經停駛"}}]
- 來源可證正選 ID：`a`。
- 回應："ありがとうございます。"
- 答後三語個案／解說：{"after": null, "explanation": {"en": "停まります means it stops.", "zh-Hans": "停まります表示会停靠。", "zh-Hant": "停まります表示會停靠。"}}
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "p1 この電車は桜町に停まります。", "sha256": "fd53960b3910a85a6b01a13cce3f0ac1f07b6b5393ac7ab97457d891b725cf0b", "text": "この電車は桜町に停まります。"}, {"label": "p2 桜町にはこの電車が停車します。", "sha256": "ce2e690e2edc8eede2a161155ebfe5343eb647361e9e8b9f14f30d08fbe62230", "text": "桜町にはこの電車が停車します。"}, {"label": "p3 はい、この電車は桜町に停車します。", "sha256": "b230c85f22705906617e524f67b44ba587798181925eb430ab7efb3b098e2913", "text": "はい、この電車は桜町に停車します。"}, {"label": "response ありがとうございます。", "sha256": "7c07d56a6f0584b648b4fc62fd2868613048ce78c41511bb7b559cd9cca10c56", "text": "ありがとうございます。"}]
- 車站／巴士地點、方向與同步指示依來源場景限定，勿把指示解讀成已完成實際操作。
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## station-transfer.transfer-station

- 收件題版 `575dc829fb3d2e7555472def5c4d639e27c2d8f2e35674bf984b3b1b142e99b9`；來源版本 `637e0eaeea1d557fbf711d4aa25f47ac1167ec62f38188ff542e1081d1ccf462`，題級可採用，不推逐語審查。
- 題前：{"en": "Your destination is Midoridai; staff explain where to change.", "zh-Hans": "目标是みどり台，站务员说明在哪里换乘。", "zh-Hant": "目標是みどり台，站務員說明在哪裡換乘。"}
- 三語選項（優先受審 review_text.選項）：[{"id": "a", "text": {"en": "Change to the green line at Sakuramachi", "zh-Hans": "在桜町换绿线", "zh-Hant": "在桜町換綠線"}}, {"id": "b", "text": {"en": "Change to the blue line at Midoridai", "zh-Hans": "在みどり台换青线", "zh-Hant": "在みどり台換青線"}}, {"id": "c", "text": {"en": "Exit the station at Sakuramachi", "zh-Hans": "在桜町出站", "zh-Hant": "在桜町出站"}}]
- 來源可證正選 ID：`a`。
- 回應："桜町で乗り換えですね。"
- 答後三語個案／解說：{"after": null, "explanation": {"en": "乗り換える means to change lines.", "zh-Hans": "乗り換える是换乘。", "zh-Hant": "乗り換える是換乘。"}}
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "p1 桜町で緑線に乗り換えてください。", "sha256": "d272ce5ad6f29c17da562eb35b4d9b87419418947860aea23c4cec2ce9187930", "text": "桜町で緑線に乗り換えてください。"}, {"label": "p2 緑線には桜町でお乗り換えください。", "sha256": "47de542f7941405f767c28afb68241fba1ce4e8cbd24a40202cf9a0c2e5bdee9", "text": "緑線には桜町でお乗り換えください。"}, {"label": "p3 桜町で緑線へ乗り換えです。", "sha256": "9fe012b32f5e254a8386f3a72415291d0cf4d1cf0925e5b973ebb01e72867784", "text": "桜町で緑線へ乗り換えです。"}, {"label": "response 桜町で乗り換えですね。", "sha256": "140cc33d6089c14577c5486ad3bf3c583b6e48042b9ec9c2bbbf5685e80f07f7", "text": "桜町で乗り換えですね。"}]
- 車站／巴士地點、方向與同步指示依來源場景限定，勿把指示解讀成已完成實際操作。
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## station-transfer.gate

- 收件題版 `a488216ca76532a43c7cfb8fda1aed53ddaa6bf2616599c3651199849ffbf4ec`；來源版本 `2e8dd77443f72c188ac1345452ad619094ed797d85ae70dfb24b757abbbb0937`，題級可採用，不推逐語審查。
- 題前：{"en": "You ask the staff member whether you need to exit the gates to change trains.", "zh-Hans": "你向站务员询问换乘时是否需要出闸。", "zh-Hant": "你向站務員詢問換乘時是否需要出閘。"}
- 三語選項（優先受審 review_text.選項）：[{"id": "a", "text": {"en": "Change inside the gates", "zh-Hans": "留在闸门内换乘", "zh-Hant": "留在閘門內換乘"}}, {"id": "b", "text": {"en": "Exit the gates and buy another ticket", "zh-Hans": "出闸门再买票", "zh-Hant": "出閘門再買票"}}, {"id": "c", "text": {"en": "You must leave the station", "zh-Hans": "必须离开车站", "zh-Hant": "必須離開車站"}}]
- 來源可證正選 ID：`a`。
- 回應："改札の中ですね。"
- 答後三語個案／解說：{"after": null, "explanation": {"en": "This applies only to this example; follow the station signs.", "zh-Hans": "仅指本例；实际换乘按车站指示。", "zh-Hant": "僅指本例；實際站務動線依車站指示。"}}
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "p1 改札を出ずに乗り換えられます。", "sha256": "c6c24f2037661832fb233b7706fd151949662cc7a0d071e18061d4c1de1be92b", "text": "改札を出ずに乗り換えられます。"}, {"label": "p2 改札の外に出なくても乗り換えできます。", "sha256": "f735653ede8d8b794e87226a32111f24bed6ccc12ffef9c676cfc4573fc83155", "text": "改札の外に出なくても乗り換えできます。"}, {"label": "p3 改札内で乗り換えできます。", "sha256": "2dfe0a3b55b543a0fbea7d9969b7159424d08f844248d65ba8612454b13accf9", "text": "改札内で乗り換えできます。"}, {"label": "response 改札の中ですね。", "sha256": "a29c2c9efb0d28013802fb25dccfe84e7c868fc68bf4e150dbf6fbd940e91b85", "text": "改札の中ですね。"}]
- 車站／巴士地點、方向與同步指示依來源場景限定，勿把指示解讀成已完成實際操作。
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## station-transfer.direction

- 收件題版 `f4cf3687358227dd2cb53a8a90e19a643f5a9087523a68e0cf68cce3e4249d3c`；來源版本 `9ad20b4ec549b90a8cac1e5ad1178badc5dbb1381b37aaf3d6f9685d835b3ed1`，題級可採用，不推逐語審查。
- 題前：{"en": "You already know you need platform 2 and ask a station attendant for directions.", "zh-Hans": "你已知道要去二号站台，请站务员指路。", "zh-Hant": "你已知道要去二號月台，請站務員指路。"}
- 三語選項（優先受審 review_text.選項）：["上右邊的樓梯 / 下左邊的樓梯 / 搭前方的電梯", "上右边的楼梯 / 下左边的楼梯 / 搭前方的电梯", "Go up the stairs on the right / Go down the stairs on the left / Take the lift ahead"]
- 來源可證正選 ID：`a`。
- 回應："右の階段ですね。"
- 答後三語個案／解說：{"after": {"en": {"after_example": "In this example, go up the stairs on the right for platform 2.", "before": "You already know you need platform 2 and ask a station attendant for directions.", "correct_feedback": "右の階段を上がる means to go up the stairs on the right.", "original_context": "You already know you need platform 2 and ask for directions.", "response": "右の階段ですね。", "response_translation": "The stairs on the right, right?"}, "zh-Hans": {"after_example": "本例：上右侧楼梯前往二号站台。", "before": "你已知道要去二号站台，请站务员指路。", "correct_feedback": "右の階段を上がる是走右边楼梯上去。", "original_context": "已知道要去二号月台，请站务员指路。", "response": "右の階段ですね。", "response_translation": "右边的楼梯，对吧。"}, "zh-Hant": {"after_example": "本例：上右側樓梯前往二號月台。", "before": "你已知道要去二號月台，請站務員指路。", "correct_feedback": "右の階段を上がる是走右邊樓梯上去。", "original_context": "已知道要去二號月台，請站務員指路。", "response": "右の階段ですね。", "response_translation": "右邊的樓梯，對吧。"}}, "explanation": {"en": "右の階段を上がる means to go up the stairs on the right.", "zh-Hans": "右の階段を上がる是走右边楼梯上去。", "zh-Hant": "右の階段を上がる是走右邊樓梯上去。"}}
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "p1 ２番ホームへは右の階段を上がってください。", "sha256": "1bf866e9d7fd4ab9dfae83a4ab3200ce07ec77ec20a935a3e7ba99f423d793de", "text": "２番ホームへは右の階段を上がってください。"}, {"label": "p2 右の階段を上がると２番ホームです。", "sha256": "40842d26fa2e7319cb29858cf42bfc1039699a78e7624e18667c42616e6cc9a1", "text": "右の階段を上がると２番ホームです。"}, {"label": "p3 ２番ホームへは右の階段をお上がりください。", "sha256": "f1e787fa29b9eb82e26bacfdd8d2fe39c818448df6944448b20834ddac33386d", "text": "２番ホームへは右の階段をお上がりください。"}, {"label": "response 右の階段ですね。", "sha256": "4619c8bd732a9ca4ef9edd6b3990e676a3e93201423227e242fd715112c12a41", "text": "右の階段ですね。"}]
- 車站／巴士地點、方向與同步指示依來源場景限定，勿把指示解讀成已完成實際操作。
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## 圖片與來源檔案固定證據

以下清冊僅提供版本及 SHA，未將媒體納入本工作樹：

```json
{
  "background.png": "74e0af29a51b4b72e1ff45eb42d58599aa7872391bd6ed1c4fe1e2e474923f10",
  "train.png": "81d5ec905ede5df4c3791fb5069e711646f767f4e67fa5833c75165c9f637d8c",
  "stairs.png": "b87d6e86da55f91db75b085ac0ef41c8fc6c62ace90a9b49500a77bff7707521",
  "index.html": "99471487aa9e5f60d266ac4c3d4bf008f181e7fafe51f7ccc9ad94b52a3d73de",
  "app.js": "686af25f1463af4b44771d4d3bd5247f055b5a8764bea8a19ff5c93dc6ff8035",
  "data.json": "356e63ae759d36aac7dd1b85713d1697dd6e5379dae6fc5edffb52bde53cb52b"
}
```

未決的母語、時序、防洩答、無障礙、真 UI 與媒體權利須完成；同版題級採用不代替這些工作。
