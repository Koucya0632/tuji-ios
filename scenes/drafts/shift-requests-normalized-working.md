# shift-requests：逐題內容工作稿

**非正式格式、不可發布；含答案、非盲測。** 固定實景題級收件，不能推每一語言、音軌、素材權利或實機已驗。題前與答後必須分開，歷史版本不可覆蓋較新決定。

來源 `jp-shift-requests-realistic-2026-12-04/data.json` SHA `d868a49d09462e05fbbb817fbffddd818ba9113a2f91513997c5de5a8666c9a0`；使用者原始匯出 SHA `96eedce7cea5adb8946e9338c43387149f8cab52f08f3c79a24bfa87c7c1e324`；收件 SHA `d759898e308be41baaa252de76a6791063d60acc6cb76dd400c6d004c0742083`；圖片與頁面 manifest SHA `3d307d7ac3b9113e08fa69410fb4ab22819fe194034a717b5f87a437efea0bed`。圖片未複製，權利與 UI 尚未完成。

## shift-requests.submit

- 收件題版 `ee0b5d688a5c294ce035609ff0ea40080f32302b81e86374c0e6c59cc5e18080`；來源版本 `3d2349cb97fbd5b1c15b8d13bb11406dc8a730313481fa84a20f833a0fa3d671`，題級可採用，不推逐語審查。
- 題前：{"en": "You are working at a fictional shop. The manager speaks.", "zh-Hans": "你在虚构店铺上班，主管开始说话。", "zh-Hant": "你在虛構店舖上班，主管開始說話。"}
- 三語選項（受審外層優先）：["交出下週希望班表 / 交出本週希望班表 / 交出下下週希望班表", "提交下周希望班表 / 提交本周希望班表 / 提交下下周希望班表", "Submit your preferred shifts for next week / Submit your preferred shifts for this week / Submit your preferred shifts for the week after next"]
- 答後三語解說：{"en": "Submit next week’s shift preferences", "zh-Hans": "交出下周希望班表", "zh-Hant": "交出下週希望班表"}
- 歷史 stable ID 與受審外層選項的映射未證；以下為本次新賦 ID，不宣稱沿用。
- 內容部新 ID 提案（非正式、不可題前揭露正選）：[{"new_id": "submit-next-week", "text": {"zh-Hant": "交出下週希望班表", "zh-Hans": "提交下周希望班表", "en": "Submit your preferred shifts for next week"}, "proposed_correct": true}, {"new_id": "submit-this-week", "text": {"zh-Hant": "交出本週希望班表", "zh-Hans": "提交本周希望班表", "en": "Submit your preferred shifts for this week"}, "proposed_correct": false}, {"new_id": "submit-week-after-next", "text": {"zh-Hant": "交出下下週希望班表", "zh-Hans": "提交下下周希望班表", "en": "Submit your preferred shifts for the week after next"}, "proposed_correct": false}]；依同版問句及答後語意判斷，待獨審。
- 回應："分かりました。"
- 答後內部狀態（非真實完成）："理解指示並按本店操作；僅示意，不執行現實操作。"
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "first 来週のシフト希望を出してください。", "sha256": "da2c2bbb84115972a9e5b145b3ac8b7d8f9f92a2e18e634482349a2c53a2380c", "text": "来週のシフト希望を出してください。"}, {"label": "review 来週の希望シフトを提出してください。", "sha256": "1d4743aa2717767e4b58d88044b7955e4f06b3fbbed0ec86b1563ede5a4727ab", "text": "来週の希望シフトを提出してください。"}, {"label": "review-fast 来週のシフト希望、出してね。", "sha256": "471de06552dcfd05768ec9491fc80b2efe2b3cbcd77215aed2fc73b89a4ee54e", "text": "来週のシフト希望、出してね。"}, {"label": "回應", "sha256": "b2725148526709f7fcdf87f8344e42727f1204376819976068557156737c51fb", "text": "分かりました。"}]
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## shift-requests.day

- 收件題版 `760a14dce4f015d1ad215afa320135598daee3ff3e8fbc14245228740dc69f90`；來源版本 `1f0515a165d3a21a68f2e7da5e79b70a467b1ab57c6421a0f1e77ed9cb1d0dbd`，題級可採用，不推逐語審查。
- 題前：{"en": "The manager asks about a shift; you are available both days this weekend.", "zh-Hans": "主管询问班次，你周末两天都有空。", "zh-Hant": "主管詢問班次，你週末兩天都有空。"}
- 三語選項（受審外層優先）：{"en": [{"id": "a", "text": "Ask whether you can work Saturday"}, {"id": "b", "text": "Ask whether you can work Sunday"}, {"id": "c", "text": "Say the store is closed Saturday"}], "zh-Hans": [{"id": "a", "text": "询问周六能否上班"}, {"id": "b", "text": "询问周日能否上班"}, {"id": "c", "text": "通知周六休店"}], "zh-Hant": [{"id": "a", "text": "詢問週六能否上班"}, {"id": "b", "text": "詢問週日能否上班"}, {"id": "c", "text": "通知週六休店"}]}
- 答後三語解說：{"en": "Ask whether you can work Saturday", "zh-Hans": "询问周六能否上班", "zh-Hant": "詢問週六能否上班"}
- 來源內部正選 ID：`a`。
- 回應："土曜日は入れます。"
- 答後內部狀態（非真實完成）："理解指示並按本店操作；僅示意，不執行現實操作。"
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "first 土曜日は入れますか。", "sha256": "11b98bc54c233a23f1ceb8d764ae9b0716fbd3ae0247c1a9f8c2331e48b04249", "text": "土曜日は入れますか。"}, {"label": "review 土曜、シフトに入れますか。", "sha256": "59f3a75bb68a33c8d280920c0a7d3cbc1dcd6c77627ce45f629e66052cf506da", "text": "土曜、シフトに入れますか。"}, {"label": "review-fast 土曜日は勤務できますか。", "sha256": "965fc75969331a8ad853b3e52524a3d7df29ecb80d1360aaf17c951509fb80f2", "text": "土曜日は勤務できますか。"}, {"label": "回應", "sha256": "b4927840ff5192b9a5617fb52fe5478beee765852d48f2859a0e2076161159c0", "text": "土曜日は入れます。"}]
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## shift-requests.cover

- 收件題版 `2c7abf1869f97bc2fd2137d9febc71b09475637fc45a1b4ef8f01f5bb66d730b`；來源版本 `7f085a2497f21b340710f06de9061d4509c5d630f808d99b00b82b5d0c9634a0`，題級可採用，不推逐語審查。
- 題前：{"en": "You are working at a fictional shop. The manager speaks.", "zh-Hans": "你在虚构店铺上班，主管开始说话。", "zh-Hant": "你在虛構店舖上班，主管開始說話。"}
- 三語選項（受審外層優先）：["詢問週三能否代班 / 詢問週二能否代班 / 詢問週四能否代班", "询问周三能否代班 / 询问周二能否代班 / 询问周四能否代班", "Ask whether you can cover Wednesday / Ask whether you can cover Tuesday / Ask whether you can cover Thursday"]
- 答後三語解說：{"en": "Ask whether you can cover Wednesday", "zh-Hans": "询问周三能否代班", "zh-Hant": "詢問週三能否代班"}
- 歷史 stable ID 與受審外層選項的映射未證；以下為本次新賦 ID，不宣稱沿用。
- 內容部新 ID 提案（非正式、不可題前揭露正選）：[{"new_id": "cover-wednesday", "text": {"zh-Hant": "詢問週三能否代班", "zh-Hans": "询问周三能否代班", "en": "Ask whether you can cover Wednesday"}, "proposed_correct": true}, {"new_id": "cover-tuesday", "text": {"zh-Hant": "詢問週二能否代班", "zh-Hans": "询问周二能否代班", "en": "Ask whether you can cover Tuesday"}, "proposed_correct": false}, {"new_id": "cover-thursday", "text": {"zh-Hant": "詢問週四能否代班", "zh-Hans": "询问周四能否代班", "en": "Ask whether you can cover Thursday"}, "proposed_correct": false}]；依同版問句及答後語意判斷，待獨審。
- 回應："水曜日、代われます。"
- 答後內部狀態（非真實完成）："理解指示並按本店操作；僅示意，不執行現實操作。"
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "first 水曜日、代わりに入れますか。", "sha256": "48e9553c766a5a911f971cb76ee98a072e50376aa0206906f602284377c4750e", "text": "水曜日、代わりに入れますか。"}, {"label": "review 水曜のシフト、代わってもらえますか。", "sha256": "8f3535eedf618c6305fb7dd8a61f8d444dcfea2b8b59cc8f6300eeb54507752d", "text": "水曜のシフト、代わってもらえますか。"}, {"label": "review-fast 水曜日に代わりに勤務できますか。", "sha256": "73568a82ea58ae8c0ba0018c812ab1e20520a856a88099198836440bda9572ea", "text": "水曜日に代わりに勤務できますか。"}, {"label": "回應", "sha256": "20795a2a0824afd7058d4ebd7217bdcd331e6d7f4a20bb7cdde1ef2f015d35f1", "text": "水曜日、代われます。"}]
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## shift-requests.advance

- 收件題版 `cffdbefe864095c0a12b5a658c3453b45567243f9f41902e0cc9a4a6018888d3`；來源版本 `b192b5bb29dc88f7e99559e856b24764ed37ab13d38f217cf1e2a15595e07f8c`，題級可採用，不推逐語審查。
- 題前：{"en": "The manager explains the fictional shop’s leave procedure.", "zh-Hans": "主管说明虚构店家的请假方式。", "zh-Hant": "主管說明虛構店家的請假方式。"}
- 三語選項（受審外層優先）：{"en": [{"id": "a", "text": "Tell you to give advance notice when taking leave"}, {"id": "b", "text": "Say same-day notice is sufficient"}, {"id": "c", "text": "Ask a customer to notify the manager"}], "zh-Hans": [{"id": "a", "text": "请假要提早通知"}, {"id": "b", "text": "请假当天才通知即可"}, {"id": "c", "text": "请客人通知"}], "zh-Hant": [{"id": "a", "text": "請假要提早通知"}, {"id": "b", "text": "請假當天才通知即可"}, {"id": "c", "text": "請客人通知"}]}
- 答後三語解說：{"en": "Tell you to give advance notice when taking leave", "zh-Hans": "请假要提早通知", "zh-Hant": "請假要提早通知"}
- 來源內部正選 ID：`a`。
- 回應："分かりました。"
- 答後內部狀態（非真實完成）："理解指示並按本店操作；僅示意，不執行現實操作。"
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "first 休むときは早めに知らせてください。", "sha256": "d355060d339e1c6b4875da44a497f40cdade0c6566af663b41ca25df9b4aa184", "text": "休むときは早めに知らせてください。"}, {"label": "review お休みする場合は早めに連絡してください。", "sha256": "0116c7bf07196207b759db677f4b81f66440c9208647931f57489e899b24a11b", "text": "お休みする場合は早めに連絡してください。"}, {"label": "review-fast 休みたいときは前もって言ってね。", "sha256": "2c53cc3b87fa7f7abc5fcde2e0ae41e62433ebaa97a78210c2af701285d0760b", "text": "休みたいときは前もって言ってね。"}, {"label": "回應", "sha256": "8d5d26de541728b9ec045fbf79b2b743a7350464d4f9fbff2f5b10907f494418", "text": "分かりました。"}]
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## shift-requests.phone

- 收件題版 `d8dde73c24fca3df5fd3bcbc9b0889ff927f98820f0aab312887841def8f0a51`；來源版本 `addf99066c2ff39d57c90c50b43494c2b9033cc72cf087fea51dcbdd9970adfa`，題級可採用，不推逐語審查。
- 題前：{"en": "The manager explains how to report lateness or absence at this fictional shop.", "zh-Hans": "主管说明虚构店家的迟到与缺勤联络方式。", "zh-Hant": "主管說明虛構店家的遲到與缺勤聯絡方式。"}
- 三語選項（受審外層優先）：["遲到或缺勤時打電話聯絡 / 遲到或缺勤時以 app 傳訊主管 / 遲到或缺勤時以電子郵件通知主管", "迟到或缺勤时打电话联系 / 迟到或缺勤时以 app 传讯给主管 / 迟到或缺勤时以电子邮件通知主管", "Call when late or absent / Message the supervisor in the app when late or absent / Email the supervisor when late or absent"]
- 答後三語解說：{"en": "Call if late or absent", "zh-Hans": "迟到或缺勤时打电话联络", "zh-Hant": "遲到或缺勤時打電話聯絡"}
- 歷史 stable ID 與受審外層選項的映射未證；以下為本次新賦 ID，不宣稱沿用。
- 內容部新 ID 提案（非正式、不可題前揭露正選）：[{"new_id": "call-when-late-or-absent", "text": {"zh-Hant": "遲到或缺勤時打電話聯絡", "zh-Hans": "迟到或缺勤时打电话联系", "en": "Call when late or absent"}, "proposed_correct": true}, {"new_id": "app-message-when-late-or-absent", "text": {"zh-Hant": "遲到或缺勤時以 app 傳訊主管", "zh-Hans": "迟到或缺勤时以 app 传讯给主管", "en": "Message the supervisor in the app when late or absent"}, "proposed_correct": false}, {"new_id": "email-when-late-or-absent", "text": {"zh-Hant": "遲到或缺勤時以電子郵件通知主管", "zh-Hans": "迟到或缺勤时以电子邮件通知主管", "en": "Email the supervisor when late or absent"}, "proposed_correct": false}]；依同版問句及答後語意判斷，待獨審。
- 回應："電話で連絡します。"
- 答後內部狀態（非真實完成）："理解指示並按本店操作；僅示意，不執行現實操作。"
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "first 遅刻や欠勤のときは電話してください。", "sha256": "c77c8016b70e26d59bcb9f44ffb6b324b91bbd485b06fa058dd6cfc34efc8ae1", "text": "遅刻や欠勤のときは電話してください。"}, {"label": "review 遅れるか休むときは電話で連絡してください。", "sha256": "1f4a891d0ccc7b34e2bb6262ddb450062d57bcbb7236fddb887e976bc19f2855", "text": "遅れるか休むときは電話で連絡してください。"}, {"label": "review-fast 遅刻や欠勤は電話で知らせてね。", "sha256": "ecca41b528738eb22929c7b8b4b2af137ee01a2f302a1fb556b1c55beb27aaf5", "text": "遅刻や欠勤は電話で知らせてね。"}, {"label": "回應", "sha256": "15f72476636cc113e9f4d727dce0a06d161cea229a4ba9602f3aa836249f1ad6", "text": "電話で連絡します。"}]
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## shift-requests.roster

- 收件題版 `a86076695796c1f6ca4dbb503bd831832cbb804197d18344a9295fb047098f5a`；來源版本 `cf14c5f78eef0565040b3a4d048f73388b14d953c5a2740bdfcbec4bfc496d4c`，題級可採用，不推逐語審查。
- 題前：{"en": "You are looking at the roster; the manager tells you a shift time.", "zh-Hans": "你在看班表，主管告诉你班次时间。", "zh-Hant": "你在看班表，主管告訴你班次時間。"}
- 三語選項（受審外層優先）：{"en": [{"id": "a", "text": "Say the Friday shift starts at 17:00"}, {"id": "b", "text": "Say Friday starts at 15:00"}, {"id": "c", "text": "Say Saturday starts at 17:00"}], "zh-Hans": [{"id": "a", "text": "告知周五十七点开始"}, {"id": "b", "text": "周五十五点开始"}, {"id": "c", "text": "周六十七点开始"}], "zh-Hant": [{"id": "a", "text": "告知週五十七點開始"}, {"id": "b", "text": "週五十五點開始"}, {"id": "c", "text": "週六十七點開始"}]}
- 答後三語解說：{"en": "Say the Friday shift starts at 17:00", "zh-Hans": "告知周五十七点开始", "zh-Hant": "告知週五十七點開始"}
- 來源內部正選 ID：`a`。
- 回應："金曜日の十七時ですね。"
- 答後內部狀態（非真實完成）："理解指示並按本店操作；僅示意，不執行現實操作。"
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "first 金曜日は十七時からです。", "sha256": "fc397afba854830520b1ac9d3d0b5a313f43873798e60f5a2debbdcc04f53949", "text": "金曜日は十七時からです。"}, {"label": "review 金曜のシフトは十七時開始です。", "sha256": "31a7032e9c43e5f4b68023635f886b751292f690f4c5331354840334955d1b16", "text": "金曜のシフトは十七時開始です。"}, {"label": "review-fast 金曜日は午後五時から入ってください。", "sha256": "a0e521cccf1ecfbc7188e55dc31d92bd1fdd54fa43745a2033582e91cdefd1b2", "text": "金曜日は午後五時から入ってください。"}, {"label": "回應", "sha256": "51fae0cdaa73fda4e5adaeaf2f451db9e149dba0f04179484ec2651c85435c16", "text": "金曜日の十七時ですね。"}]
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## shift-requests.read-roster

- 收件題版 `f764752b4ee80b5474075ade122065783f149225ae89a739ed4f853b907d1e39`；來源版本 `854958291b4d57b420925a43ad128f2133536e74a8df5032716c142786d9a29e`，題級可採用，不推逐語審查。
- 題前：{"en": "Read the fictional roster and find Friday’s shift start time.", "zh-Hans": "请看虚构排班表，找出周五的上班开始时间。", "zh-Hant": "請看虛構班表，找出週五的上班開始時間。"}
- 三語選項（受審外層優先）：{"en": [{"id": "a", "text": "17:00"}, {"id": "b", "text": "15:00"}, {"id": "c", "text": "19:00"}], "zh-Hans": [{"id": "a", "text": "17:00"}, {"id": "b", "text": "15:00"}, {"id": "c", "text": "19:00"}], "zh-Hant": [{"id": "a", "text": "17:00"}, {"id": "b", "text": "15:00"}, {"id": "c", "text": "19:00"}]}
- 答後三語解說：{"en": "The Friday shift starts at 17:00.", "zh-Hans": "周五的班次从 17:00 开始。", "zh-Hant": "週五的班次從 17:00 開始。"}
- 來源內部正選 ID：`a`。
- 回應："17:00"
- 答後內部狀態（非真實完成）："標示週五開始時間 17:00；靜態SVG不直接互動。"
- 有聲問法：無；以下按來源畫面題處理。
- 畫面版本、題面與選項位置映射：[{"correct_position_internal": "A", "id": "shift-requests.read-roster.screen1", "path": "screen-v5/read-roster-screen1.svg", "position_to_choice_id": {"A": "a", "B": "b", "C": "c"}, "sha256": "4dcd877ce350fe83a8b549dfd4e5c910acccd0a2194ae53aa0707686679b2f91", "target_prompt": "金曜日は何時から？"}, {"correct_position_internal": "B", "id": "shift-requests.read-roster.screen2", "path": "screen-v5/read-roster-screen2.svg", "position_to_choice_id": {"A": "c", "B": "a", "C": "b"}, "sha256": "9bff311be5e3f1bee2a24f92a5e0b258a3a16e8962b4f16f99f94e58c0c77853", "target_prompt": "金曜の開始時刻は？"}, {"correct_position_internal": "C", "id": "shift-requests.read-roster.screen3", "path": "screen-v5/read-roster-screen3.svg", "position_to_choice_id": {"A": "b", "B": "c", "C": "a"}, "sha256": "e9132ff968cbcb2e62e66669b2577c5d77b2543221a7b738681a0f23fed04966", "target_prompt": "金曜日の開始時間を選択"}]
- 本題為無聲畫面；逐版 stable ID／位置應依上列原始映射，真實 UI 與讀屏待驗。
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## 圖片與來源檔案固定證據

以下清冊僅提供版本及 SHA，未將媒體納入本工作樹：

```json
{
  "background.png": "f6cac1f2fec6f159fdadf397e9b425261492494433096da88d0b3af0fbad27a3",
  "roster.png": "d91facdafa38832c5da7a792aa7da021b0ba49bd4f439be299a5d3cd42fc2ca6",
  "read-roster-screen1.svg": "4dcd877ce350fe83a8b549dfd4e5c910acccd0a2194ae53aa0707686679b2f91",
  "read-roster-screen2.svg": "9bff311be5e3f1bee2a24f92a5e0b258a3a16e8962b4f16f99f94e58c0c77853",
  "read-roster-screen3.svg": "e9132ff968cbcb2e62e66669b2577c5d77b2543221a7b738681a0f23fed04966",
  "index.html": "8a09add03a7ee7915c3416dbbe532ec7a494c697a485ee0fdc4ff50c2abe3acb",
  "app.js": "e3332820f64d0a771349f95934d52531167daff3680e99a144fc43fe6b516b5f",
  "data.json": "d868a49d09462e05fbbb817fbffddd818ba9113a2f91513997c5de5a8666c9a0"
}
```

未決的母語、時序、防洩答、無障礙、真 UI 與媒體權利須完成；同版題級採用不代替這些工作。
