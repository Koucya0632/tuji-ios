# 澳洲大學 tutorial：結構化內容工作稿

**不可執行、尚未發布；含答案，非盲測。** 這是人工可編輯的六題歸一稿，根據已採用整合內容與同版日文字幕收件；不是 schema 3 場面。角色 tutor、答後動作與顯示時序不得被省略。未採用標題／摘要不在此自選。

場景：虛構雪梨 Harbour Valley University，學生聽 tutor 的課堂指示；免費。三人組包含本人；期限及 portal 為本例，不推所有課程規則。來源內部前提：免費，無加標。虛構 Harbour Valley University 的 tutorial，tutor 指示學生完成活動；01 的三人含本人，04 的虛構截止時間是 星期五下午 5 時（雪梨當地時間），06 的使用者名為 Lin；portal、課程、日期均虛構。en-AU；試聽聲音與產製狀態見 素材核對（來源內部路徑 `assets/README.md`，非本草稿連結）；母語審聽待完成。每題人物為 tutor，第三版本疊教室背景。圖鑑 C 批 student portal 為候選依賴，詞條 ID 與澳洲圖片判定待查。

來源固定：整合 v2 SHA `b82c894368c07834cfcc3f2aeccefeb2660bed8579405c1a3b1b7cd1f4666c6a`；欄位交接 SHA `20017fbdd526c2da87d00e3b84ea75cb0172d9c8075de311b2e0f46e47137b90`；日文字幕候選 SHA `48b0c8d194e821b8e35028d866dea47b9fb01edb56d176f2ec6afb6848927063`，19 份收件 SHA `81e2b37945974570040793cc14b6729e97b0aa06df9963daeb763bde0debe4ba`。原始用戶決定以對應題版及語言為限，日文字幕需答後且音畫對齊後才考慮顯示；不得因此推定音訊新獲採用、已聽審或 UI 接線。

## au-tutorial.tutorial-01

- 說話者：tutor（來源角色；正式 enum 映射未決）。
- 情境（內部）：分三人一組
- 題前繁中：你在教室、未分組
- 題前簡中：你在教室，还没有分组。
- 題前日文：來源無已採用欄位，待審；不得從字幕推導。
- 正選 ID：`a`。

| ID | 繁中選項 | 簡中選項 |
| --- | --- | --- |
| a | 與另外兩人組隊 | 与另外两人组队 |
| b | 與另外三人組隊 | 与另外三人组队 |
| c | 一個人做 | 一个人做 |

三問法（英語；日文是該音軌後顯字幕，非題前）：

- au-tutorial.tutorial-01.p1：Get into groups of three. ／ 日文：3人組になってください。；音檔 SHA `147d2b3da2bced692c63919e4a3e2c00a7469792af22d8498c0668433304fcfc`。
- au-tutorial.tutorial-01.p2：Please form groups of three. ／ 日文：3人組を作ってください。；音檔 SHA `9e874e90f9e86f10c86a1196e06abf5e68596b8c335205787f0f90981a784878`。
- au-tutorial.tutorial-01.p3：Work in groups of three, please. ／ 日文：3人組で取り組んでください。；音檔 SHA `98e05eccc2f27b697268bd13bcbc2757d9b438d38a0e97a44b932223329e5f59`。

- 答後繁中：請與另外兩人組成三人一組。
- 答後簡中：与另外两人组成三人一组。
- 答後動作三語（交接候選，顯示與實作待驗）：{"ja": "他の2人とグループを作る｜3人1組。", "zh-Hans": "与两人组队｜每组三人。", "zh-Hant": "與兩人組隊｜每組三人。"}
- 口語回應：來源為 null；不得補造。
- 答後狀態（內部，不代表真實事件）：三人示意組成一組
- 圖鑑：no_suitable_confirmed_id_dependency_or_empty_decision_required

## au-tutorial.tutorial-02

- 說話者：tutor（來源角色；正式 enum 映射未決）。
- 情境（內部）：看第 4 張投影片
- 題前繁中：畫面有投影片 3、4、5
- 題前簡中：画面有第 3、4、5 张幻灯片。
- 題前日文：來源無已採用欄位，待審；不得從字幕推導。
- 正選 ID：`a`。

| ID | 繁中選項 | 簡中選項 |
| --- | --- | --- |
| a | 看第 4 張 | 看第 4 张 |
| b | 看第 3 張 | 看第 3 张 |
| c | 看第 5 張 | 看第 5 张 |

三問法（英語；日文是該音軌後顯字幕，非題前）：

- au-tutorial.tutorial-02.p1：Look at slide four first. ／ 日文：まずスライド4を見てください。；音檔 SHA `6e93b61bc01f072830bc97b2a5797369e792fd3eda1a83c777570a691cbaac85`。
- au-tutorial.tutorial-02.p2：Start with slide four. ／ 日文：スライド4から始めてください。；音檔 SHA `7a0c52dd45be93677d6d03f5b2781861a2f4cfc17e135b6be7d3cd5040115b1d`。
- au-tutorial.tutorial-02.p3：Please begin by looking at slide four. ／ 日文：まずスライド4を見るところから始めてください。；音檔 SHA `e24ed2c45cd97a95389f34ba363b5f788c3467e38ca83a838239e383522235af`。

- 答後繁中：請先看第 4 張投影片。
- 答後簡中：请先看第 4 张幻灯片。
- 答後動作三語（交接候選，顯示與實作待驗）：{"ja": "4枚目を開く｜まず4枚目を見る。", "zh-Hans": "打开第 4 张｜先看第 4 张。", "zh-Hant": "打開第 4 張｜先看第 4 張。"}
- 口語回應：來源為 null；不得補造。
- 答後狀態（內部，不代表真實事件）：高亮第 4 張
- 圖鑑：no_suitable_confirmed_id_dependency_or_empty_decision_required

## au-tutorial.tutorial-03

- 說話者：tutor（來源角色；正式 enum 映射未決）。
- 情境（內部）：交作業至課程 portal
- 題前繁中：作業已備妥，等待 tutor 說明交件方式。
- 題前簡中：作业已准备好，等待 tutor 说明提交方式。
- 題前日文：來源無已採用欄位，待審；不得從字幕推導。
- 正選 ID：`a`。

| ID | 繁中選項 | 簡中選項 |
| --- | --- | --- |
| a | 上傳至 student portal | 上传至 student portal |
| b | 印出放桌上 | 印出放桌上 |
| c | 寄至任意 email | 寄至任意邮箱 |

三問法（英語；日文是該音軌後顯字幕，非題前）：

- au-tutorial.tutorial-03.p1：Submit your assignment through the student portal. ／ 日文：課題は学生ポータルから提出してください。；音檔 SHA `ca885b2168f2039a67e2967930f5ae0b8ec093376c3e24201de0bd2df16fdf7c`。
- au-tutorial.tutorial-03.p2：Upload your assignment to the student portal. ／ 日文：課題を学生ポータルにアップロードしてください。；音檔 SHA `7ae671eed7a009af30ff584f35ac87418f981962810bdb18c04a770b4f6bc9a6`。
- au-tutorial.tutorial-03.p3：Please hand in your assignment via the student portal. ／ 日文：学生ポータルから課題を提出してください。；音檔 SHA `41c116a498ef452417377afda3e0764797095dd4e14cdf25619d4c885811953d`。

- 答後繁中：此例請透過 student portal 上傳作業。
- 答後簡中：此例请通过 student portal 上传作业。
- 答後動作三語（交接候選，顯示與實作待驗）：{"ja": "portal にアップロード｜この架空の授業では portal を指定しています。ほかの授業でメールが禁止されているとは限りません。", "zh-Hans": "在 portal 上传｜本虚构课程指定 portal，并不推论其他课程禁止 email。", "zh-Hant": "在 portal 上傳｜本虛構課程指定 portal，並不推論其他課程禁止 email。"}
- 口語回應：來源為 null；不得補造。
- 答後狀態（內部，不代表真實事件）：只顯示模擬上傳狀態，不上傳真檔
- 圖鑑：reviewed_recommendation_not_formal_binding

## au-tutorial.tutorial-04

- 說話者：tutor（來源角色；正式 enum 映射未決）。
- 情境（內部）：截止週五下午五時，虛構班級規定
- 題前繁中：老師將說明這份作業的截止時間，時間以雪梨當地時間為準。
- 題前簡中：老师将说明这份作业的截止时间，时间以悉尼当地时间为准。
- 題前日文：來源無已採用欄位，待審；不得從字幕推導。
- 正選 ID：`a`。

| ID | 繁中選項 | 簡中選項 |
| --- | --- | --- |
| a | 週五下午 5 點 | 周五下午 5 点 |
| b | 週五早上 5 點 | 周五早上 5 点 |
| c | 週六下午 5 點 | 周六下午 5 点 |

三問法（英語；日文是該音軌後顯字幕，非題前）：

- au-tutorial.tutorial-04.p1：It's due Friday at five p.m. ／ 日文：締め切りは金曜日の午後5時です。；音檔 SHA `0f2c159071f8f175200ba26d7c138d18ad3b2c3d33b2b8b306b0f930ae738341`。
- au-tutorial.tutorial-04.p2：The deadline is five p.m. on Friday. ／ 日文：締め切りは金曜日の午後5時です。；音檔 SHA `8be8b059e164133e7c3a391b1c93678fcf234637ab18986ca0abf7d0ea3f3aed`。
- au-tutorial.tutorial-04.p3：Please submit it by five on Friday afternoon. ／ 日文：金曜日の午後5時までに提出してください。；音檔 SHA `14aee92f3147623c0ba25f6deea0156a3361d96c179f4d20343e4f861649d98c`。

- 答後繁中：截止時間是星期五下午 5 點，雪梨當地時間。
- 答後簡中：截止时间是周五下午 5 点，悉尼当地时间。
- 答後日文（交接限定）：締切はシドニー現地時間の金曜日午後5時です。
- 答後動作三語：本題無此欄，不憑空新增。
- 口語回應：{"text": "Friday, five p.m.", "audio": {"path": "assets/audio-v3/tutorial-04-reply.mp3", "sha256": "5c321bbeff0de7857b30029cde0fbf23348885e7c67a123c150eb89aeb49068c"}, "voice": "en-AU-Chirp3-HD-Orus", "language": "en-AU", "translation_review_candidate": {"ja": "金曜日の午後5時です。", "zh-Hans": "周五下午五点。", "zh-Hant": "星期五下午五點。"}}
- 答後狀態（內部，不代表真實事件）：顯示 Friday, 5 pm Sydney time
- 圖鑑：no_suitable_confirmed_id_dependency_or_empty_decision_required

- 回應日文字幕（同版採用、顯示時序未接）：金曜日の午後5時ですね。

## au-tutorial.tutorial-05

- 說話者：tutor（來源角色；正式 enum 映射未決）。
- 情境（內部）：要延期須走校內申請
- 題前繁中：你想申請延期，等待 tutor 說明怎麼申請。
- 題前簡中：你想申请延期，等待 tutor 说明怎么申请。
- 題前日文：來源無已採用欄位，待審；不得從字幕推導。
- 正選 ID：`a`。

| ID | 繁中選項 | 簡中選項 |
| --- | --- | --- |
| a | 透過 portal 申請延期 | 通过 portal 申请延期 |
| b | 自動延後一週 | 自动延后一周 |
| c | 不需要申請 | 不需要申请 |

三問法（英語；日文是該音軌後顯字幕，非題前）：

- au-tutorial.tutorial-05.p1：If you need an extension, use the extension application in the portal. ／ 日文：延長が必要な場合は、ポータルの延長申請を使ってください。；音檔 SHA `6ead3cae82c218eb1ef151dd90ee9fe6e038d441f15277231ef2fc16a158e27c`。
- au-tutorial.tutorial-05.p2：Apply for an extension through the portal if you need one. ／ 日文：延長が必要な場合は、ポータルから申請してください。；音檔 SHA `63397613c72f755e921475567ea05a943365445df9742e9f8311bd0cccae8099`。
- au-tutorial.tutorial-05.p3：Need an extension? Submit an extension application in the portal. ／ 日文：延長が必要ですか。ポータルから延長申請を提出してください。；音檔 SHA `2d1e57f30ffa71aa043fe1612ea1ddcde2285b910206fec66779c4114430ed73`。

- 答後繁中：此例請透過 portal 申請延期，不保證核准。
- 答後簡中：通过 portal 申请延期；不保证获准。
- 答後動作三語（交接候選，顯示與實作待驗）：{"ja": "portal から期限延長を申請｜架空の授業での例であり、承認されるとは限りません。", "zh-Hans": "使用 portal 的延期申请｜此为虚构课程，不保证获准。", "zh-Hant": "使用 portal 的延期申請｜此為虛構課程，不保證獲准。"}
- 口語回應：來源為 null；不得補造。
- 答後狀態（內部，不代表真實事件）：標示申請入口，顯示不保證核准
- 圖鑑：reviewed_recommendation_not_formal_binding

## au-tutorial.tutorial-06

- 說話者：tutor（來源角色；正式 enum 映射未決）。
- 情境（內部）：tutor 叫虛構姓名 Lin
- 題前繁中：你的虛構名字為 Lin
- 題前簡中：你的虚构名字是 Lin。
- 題前日文：來源無已採用欄位，待審；不得從字幕推導。
- 正選 ID：`a`。

| ID | 繁中選項 | 簡中選項 |
| --- | --- | --- |
| a | Here. | Here. |
| b | I'm absent. | I'm absent. |
| c | Later. | Later. |

三問法（英語；日文是該音軌後顯字幕，非題前）：

- au-tutorial.tutorial-06.p1：Is Lin here? ／ 日文：リンさんはいますか。；音檔 SHA `2044631438a1910dd8ab477566769ec326bfde01e7983c51c75f459e51fee03b`。
- au-tutorial.tutorial-06.p2：Lin, are you here? ／ 日文：リンさん、いますか。；音檔 SHA `9bd5335c8cc00f74ef9b6b64a17575131a9e7f49c6c41f29765dc98c3722c265`。
- au-tutorial.tutorial-06.p3：Is Lin present today? ／ 日文：リンさんは今日いますか。；音檔 SHA `d0519c2f326f5438d95622b03c729b0d3718b3acae414a736129183c4736cd40`。

- 答後繁中：老師正在叫 Lin 的名字。回應：Here.
- 答後簡中：回应 Here. 表示到场。
- 答後動作三語：本題無此欄，不憑空新增。
- 口語回應：{"text": "Here.", "audio": {"path": "assets/audio-v3/tutorial-06-reply.mp3", "sha256": "e696f086e573c6c652de6dc8ebf9e9f77e7171f0ba455a07b3f28845952a9b13"}, "voice": "en-AU-Chirp3-HD-Orus", "language": "en-AU", "translation_review_candidate": {"ja": "はい、います。", "zh-Hans": "到。", "zh-Hant": "到。"}}
- 答後狀態（內部，不代表真實事件）：顯示 Here.；此為點名示意
- 圖鑑：no_suitable_confirmed_id_dependency_or_empty_decision_required

- 回應日文字幕（同版採用、顯示時序未接）：はい、います。

## 無法直接寫入現行場面 JSON 的原因

- `Phrasing.Speaker` 只有 clerk／staff／register／screen；來源 tutor 並無可證等價映射，不能降成其他角色。
- 現行 `SceneQuestion` 只定義 goal、phrasings、choices、response、explanation 和 wordIds，沒有已確認的逐題答後狀態與四語動作欄位／顯示時序；不能把答後個案移至題前。
- 沒有口語回應的四題及詞條空列策略仍需工程／產品確認；字幕時序、素材授權與裝置均未驗。不可藉填入虛構口語、忽略動作或放寬 guard 強制通過。
- 04 無固定日期的答後文字以整合 v2 為準；Friday 5 p.m. 僅為本例，並非普遍截止時間。日文題前、中文之外的選項、標題摘要及未決事項不得推定採用。

此稿待獨立審查與母語、權利、無障礙和產品實作確認；不改 App、不發布、不播放音訊。
