# city-bus：逐題內容工作稿

**非正式格式、不可發布；含答案、非盲測。** 固定實景題級收件，不能推每一語言、音軌、素材權利或實機已驗。題前與答後必須分開，歷史版本不可覆蓋較新決定。

來源 `jp-city-bus-realistic-2026-12-04/data.json` SHA `c7035bfd67924a59aa40bf6d6807d4094ca52fe110b9a60ef195f4454cc36e24`；使用者原始匯出 SHA `15e08a459d30d518100f6cd2f5f6c3bcae4377fe8cca14b13e1915462f651457`；收件 SHA `d759898e308be41baaa252de76a6791063d60acc6cb76dd400c6d004c0742083`；圖片與頁面 manifest SHA `d09e2bb4e6410ee6b51e5002602d54c91e096abc7431ab3f0198e9933211dfe5`。圖片未複製，權利與 UI 尚未完成。

## city-bus.front-door

- 收件題版 `6fb447fd539c72a212f8082333776be435a332193665f44d01fbe7a7c6100db0`；來源版本 `aa302fbc4ff1cf4ff5649512020a472b89c5013174ccd2e5f414d07f953ac8e0`，題級可採用，不推逐語審查。
- 題前：{"en": "This bus collects the fare on boarding; you are at the stop and ask which door to use.", "zh-Hans": "这趟巴士采用上车时付费；你在站牌边，询问要从哪个门上车。", "zh-Hant": "這趟巴士採上車時付費；你在站牌邊，詢問要從哪個門上車。"}
- 三語選項（優先受審 review_text.選項）：[{"id": "a", "text": {"en": "Board at the front door", "zh-Hans": "从前门上车", "zh-Hant": "從前門上車"}}, {"id": "b", "text": {"en": "Board at the rear door", "zh-Hans": "从后门上车", "zh-Hant": "從後門上車"}}, {"id": "c", "text": {"en": "Get off at the front door", "zh-Hans": "从前门下车", "zh-Hant": "從前門下車"}}]
- 來源可證正選 ID：`a`。
- 回應："前からですね。"
- 答後三語個案／解說：{"after": null, "explanation": {"en": "This example boards at the front and pays first; procedures vary.", "zh-Hans": "本例前门上车先付；实际因线路而异。", "zh-Hant": "本例前門上車先付；實際依路線而異。"}}
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "p1 前のドアからお乗りください。", "sha256": "9c64bb0c5130796329eaa3fed1d124c327701bee49345727a1d6134dddad9599", "text": "前のドアからお乗りください。"}, {"label": "p2 ご乗車は前のドアからお願いします。", "sha256": "4cc65be30519edeece365838f7b71c712f80eddfc84a569eac64a3e1b1b48730", "text": "ご乗車は前のドアからお願いします。"}, {"label": "p3 前からお乗りください。", "sha256": "81f3cb29697b0b2342e07394c8fd640bf73728548be953cc1c04f1637e01a3fc", "text": "前からお乗りください。"}, {"label": "response 前からですね。", "sha256": "cbaf512ba5683bba1d9369b8d0e6751d343c4283e9c9c22baabd757e7cba6dcc", "text": "前からですね。"}]
- 車站／巴士地點、方向與同步指示依來源場景限定，勿把指示解讀成已完成實際操作。
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## city-bus.numbered-ticket

- 收件題版 `1561a7820f870294f0a77fa40de12081d33a3dcfe954a0029c12e1179d368918`；來源版本 `8e2fa191bed0501c57ce38f1e3d97b6ed2369ad2a0023fe01f1e056be1da7e93`，題級可採用，不推逐語審查。
- 題前：{"en": "You are preparing to board this pay-on-exit bus after its first stop and will pay cash, without an IC card.", "zh-Hans": "你准备乘坐这趟后付现金巴士，从非始发站上车，不使用 IC 卡。", "zh-Hant": "你準備搭乘這趟後付現金巴士，從非起站上車，不使用 IC 卡。"}
- 三語選項（優先受審 review_text.選項）：["現金乘客取整理券 / 現金乘客取路線圖 / 現金乘客取時刻表", "现金乘客取整理券 / 现金乘客取路线图 / 现金乘客取时刻表", "The cash passenger takes a numbered ticket / The cash passenger takes a route map / The cash passenger takes a timetable"]
- 來源可證正選 ID：`a`。
- 回應："整理券を取ります。"
- 答後三語個案／解說：{"after": {"en": {"action": "Take a numbered ticket from the middle-door machine when boarding.", "after_example": "In this example, take a numbered ticket on boarding.", "before": "You are preparing to board this pay-on-exit bus after its first stop and will pay cash, without an IC card.", "correct_feedback": "In this example cash passengers take a ticket; IC procedures vary.", "original_context": "Separate Tama-style rear-boarding, pay-on-exit example: a cash passenger boards after the first stop, without an IC card.", "response": "整理券を取ります。", "response_translation": "I will take a numbered ticket."}, "zh-Hans": {"action": "上车时从中门设备取整理券。", "after_example": "本例上车时取整理券。", "before": "你准备乘坐这趟后付现金巴士，从非始发站上车，不使用 IC 卡。", "correct_feedback": "本例现金乘客取整理券；IC 卡处理因车型而异。", "original_context": "另一趟多摩型后门后付示意：现金乘客从非始发站上车，未用 IC 卡。", "response": "整理券を取ります。", "response_translation": "我拿整理券。"}, "zh-Hant": {"action": "上車時從中門設備取整理券。", "after_example": "本例上車時取整理券。", "before": "你準備搭乘這趟後付現金巴士，從非起站上車，不使用 IC 卡。", "correct_feedback": "本例現金乘客取整理券；IC 卡處理依車種不同。", "original_context": "另一趟多摩型後門後付示意：現金乘客從非起站上車，未用 IC 卡。", "response": "整理券を取ります。", "response_translation": "我拿整理券。"}}, "explanation": {"en": "In this example cash passengers take a ticket; IC procedures vary.", "zh-Hans": "本例现金乘客取整理券；IC 卡处理因车型而异。", "zh-Hant": "本例現金乘客取整理券；IC 卡處理依車種不同。"}}
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "p1 整理券をお取りください。", "sha256": "708aa6844939858faac41fc21338a9feaaef8fcd3e228535fcc9798065007cd9", "text": "整理券をお取りください。"}, {"label": "p2 ご乗車の際に中ドアで整理券をお取りください。", "sha256": "c41f20bfd258f140814b1493854bb4eedf662387e613504e8e7027a6abcd4498", "text": "ご乗車の際に中ドアで整理券をお取りください。"}, {"label": "p3 現金のお客様は整理券をお願いします。", "sha256": "ff137bebf2dcc6e138ea083c824420e59b0a3878a4e2bb3589109d7f2d8d0c00", "text": "現金のお客様は整理券をお願いします。"}, {"label": "response 整理券を取ります。", "sha256": "787295283a8bcf0e2deabc141605e9c316698e0b38edfcb297f8a9a40ef0aebe", "text": "整理券を取ります。"}]
- 車站／巴士地點、方向與同步指示依來源場景限定，勿把指示解讀成已完成實際操作。
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## city-bus.ic-reader

- 收件題版 `83d417a69b4b949a7d296889a036a10947fec03e6c36107e80facfe639c03d74`；來源版本 `7aaaef757b82b36422c45f820b52252c40ebe2eca3b3ad02481608a92c48e755`，題級可採用，不推逐語審查。
- 題前：{"en": "Another passenger boards a Tama-style pay-on-exit bus through the middle door with an IC card.", "zh-Hans": "另一位乘客搭多摩型后付巴士，由中门上车并持 IC 卡。", "zh-Hant": "另一位乘客搭多摩型後付巴士，由中門上車並持 IC 卡。"}
- 三語選項（優先受審 review_text.選項）：["在上車處讀卡機感應 / 在上車處讀卡機領取新的 IC 卡 / 把 IC 卡交給司機保管", "在上车处读卡机感应 / 在上车处读卡机领取新的 IC 卡 / 把 IC 卡交给司机保管", "Tap the boarding reader / Collect a new IC card at the boarding reader / Hand your IC card to the driver for safekeeping"]
- 來源可證正選 ID：`a`。
- 回應："こちらですね。"
- 答後三語個案／解說：{"after": {"en": {"after_example": "A separate passenger boards a Tama-style pay-on-exit bus through the middle door and uses an IC card.", "before": "Another passenger boards a Tama-style pay-on-exit bus through the middle door with an IC card.", "correct_feedback": "In this pay-on-exit IC example, tap on boarding and on exit; no numbered ticket is needed.", "original_context": "A separate passenger boards a Tama-style pay-on-exit bus through the middle door and uses an IC card.", "response": "こちらですね。", "response_translation": "Here, right?"}, "zh-Hans": {"after_example": "另一位乘客搭多摩型后付巴士，以 IC 卡付款；从中门上车，指示上车感应器位置。", "before": "另一位乘客搭多摩型后付巴士，由中门上车并持 IC 卡。", "correct_feedback": "此后付 IC 示例上下车均感应；无需取整理券。", "original_context": "另一位乘客搭多摩型后付巴士，以 IC 卡付款；从中门上车，指示上车感应器位置。", "response": "こちらですね。", "response_translation": "这里，对吧。"}, "zh-Hant": {"after_example": "另一位乘客搭多摩型後付巴士，以 IC 卡付款；從中門上車，指示入站感應器位置。", "before": "另一位乘客搭多摩型後付巴士，由中門上車並持 IC 卡。", "correct_feedback": "此後付 IC 示例上車與下車皆感應；無需取整理券。", "original_context": "另一位乘客搭多摩型後付巴士，以 IC 卡付款；從中門上車，指示入站感應器位置。", "response": "こちらですね。", "response_translation": "這裡，對吧。"}}, "explanation": {"en": "In this pay-on-exit IC example, tap on boarding and on exit; no numbered ticket is needed.", "zh-Hans": "此后付 IC 示例上下车均感应；无需取整理券。", "zh-Hant": "此後付 IC 示例上車與下車皆感應；無需取整理券。"}}
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "p1 ICカードは、こちらの読み取り機にタッチしてください。", "sha256": "47a41bb989b16525e69359d846b1cf1d9e55fa4f05bdbf069bd0b143519bfdc3", "text": "ICカードは、こちらの読み取り機にタッチしてください。"}, {"label": "p2 カードはこちらの読み取り機にタッチしてください。", "sha256": "03aa0036ee4816d9f6a21a2112f093b378f3f9705ac4ba7293e4f39b45d2eb50", "text": "カードはこちらの読み取り機にタッチしてください。"}, {"label": "p3 ICカードはこちらにタッチをお願いします。", "sha256": "ae7fd90c4ed1b5958f0c04d93a29f04f0207c258bb50d37a247164c9e0c6effe", "text": "ICカードはこちらにタッチをお願いします。"}, {"label": "response こちらですね。", "sha256": "0a0957afa81cfdab7dd78a14d48fafdc5d61bef4f93e76e1a0622b236f29090b", "text": "こちらですね。"}]
- 車站／巴士地點、方向與同步指示依來源場景限定，勿把指示解讀成已完成實際操作。
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## city-bus.next-stop

- 收件題版 `cf2340a50640278f9efafa457a5a65b34682d38b673b336b75472a27c3909ecd`；來源版本 `713d41159678a7103d0e65ea5a95adfd50020a40b088dd7b01cb222d456a844a`，題級可採用，不推逐語審查。
- 題前：{"en": "You want to get off at fictional Sakura Park and listen for the next stop.", "zh-Hans": "车上听下一站，想在「桜公園」下车；站名为虚构。", "zh-Hant": "車上聽下一站，想在「桜公園」下車；站名為虛構。"}
- 三語選項（優先受審 review_text.選項）：["下一站是桜公園 / 下一站是中央駅 / 桜公園不停靠", "下一站是桜公園 / 下一站是中央駅 / 桜公園不停靠", "The next stop is Sakura Park / The next stop is Chuo Station / The bus will not stop at Sakura Park"]
- 來源可證正選 ID：`a`。
- 回應："次は桜公園ですね。"
- 答後三語個案／解說：{"after": {"en": {"after_example": "You want to get off at fictional Sakura Park and listen for the next stop.", "before": "You want to get off at fictional Sakura Park and listen for the next stop.", "correct_feedback": "次は introduces the next stop.", "original_context": "You want to get off at fictional Sakura Park and listen for the next stop.", "response": "次は桜公園ですね。", "response_translation": "Sakura Park is next, right?"}, "zh-Hans": {"after_example": "车上听下一站，想在「桜公園」下车；站名为虚构。", "before": "车上听下一站，想在「桜公園」下车；站名为虚构。", "correct_feedback": "次は表示下一站。", "original_context": "车上听下一站，想在「桜公園」下车；站名为虚构。", "response": "次は桜公園ですね。", "response_translation": "下一站是桜公園，对吧。"}, "zh-Hant": {"after_example": "車上聽下一站，想在「桜公園」下車；站名為虛構。", "before": "車上聽下一站，想在「桜公園」下車；站名為虛構。", "correct_feedback": "次は表示下一站。", "original_context": "車上聽下一站，想在「桜公園」下車；站名為虛構。", "response": "次は桜公園ですね。", "response_translation": "下一站是桜公園，對吧。"}}, "explanation": {"en": "次は introduces the next stop.", "zh-Hans": "次は表示下一站。", "zh-Hant": "次は表示下一站。"}}
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "p1 次は、桜公園です。", "sha256": "fc56f9f3187cab5bbe60ad5da08041b9645afb3c4521f26a384517bdbb62d3fe", "text": "次は、桜公園です。"}, {"label": "p2 次の停留所は桜公園です。", "sha256": "dc999a3334f9a57e865edd322acafe2d2671a0234c82fbff88f70713a88324a1", "text": "次の停留所は桜公園です。"}, {"label": "p3 次は桜公園、まもなく到着します。", "sha256": "464ed21519aa26952fc321dba76baccacccd2abc9d5b2e2ca1d9cf7663c8f13f", "text": "次は桜公園、まもなく到着します。"}, {"label": "response 次は桜公園ですね。", "sha256": "a689e1c2c57b27af807852a9557cef9779f12f10349762bf198b030cf8fcfbf0", "text": "次は桜公園ですね。"}]
- 車站／巴士地點、方向與同步指示依來源場景限定，勿把指示解讀成已完成實際操作。
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## city-bus.stop-button

- 收件題版 `d13c7214477043574d5100678f547760941490aba10dae4b7316b0eeac701752`；來源版本 `80f63e3f3b1358e2aa42330f4356a938a8b1a4a0d1f332e9954a8f2cd47ca580`，題級可採用，不推逐語審查。
- 題前：{"en": "Your stop has been announced; you want the bus to stop there.", "zh-Hans": "目的地已被广播；准备请求在下一站下车。", "zh-Hant": "目的地已被廣播；準備要求在下一站下車。"}
- 三語選項（優先受審 review_text.選項）：["按下車按鈕通知司機 / 不按按鈕，用口頭通知司機 / 不按按鈕，向司機出示整理券", "按下车按钮通知司机 / 不按按钮，用口头通知司机 / 不按按钮，向司机出示整理券", "Press the stop-request button to notify the driver / Notify the driver verbally without pressing the button / Show the driver a numbered ticket without pressing the button"]
- 來源可證正選 ID：`a`。
- 回應：null
- 答後三語個案／解說：{"after": {"en": {"action": "Press the stop-request button.", "after_example": "Press the stop-request button to notify the driver.", "before": "Your stop has been announced; you want the bus to stop there.", "correct_feedback": "The button tells the driver you want to get off at the next stop.", "original_context": "Your stop has been announced; you want the bus to stop there.", "response": null, "response_translation": ""}, "zh-Hans": {"action": "按下车按钮。", "after_example": "按下车按钮通知司机。", "before": "目的地已被广播；准备请求在下一站下车。", "correct_feedback": "按钮用于通知司机在下一站下车。", "original_context": "目的地已被广播；准备请求在下一站下车。", "response": null, "response_translation": ""}, "zh-Hant": {"action": "按下車按鈕。", "after_example": "按下車按鈕通知司機。", "before": "目的地已被廣播；準備要求在下一站下車。", "correct_feedback": "按鈕是通知司機在下一站下車。", "original_context": "目的地已被廣播；準備要求在下一站下車。", "response": null, "response_translation": ""}}, "explanation": {"en": "The button tells the driver you want to get off at the next stop.", "zh-Hans": "按钮用于通知司机在下一站下车。", "zh-Hant": "按鈕是通知司機在下一站下車。"}}
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "p1 お降りの方は降車ボタンを押してください。", "sha256": "0643040f2f6cbbd3e340cd875d3eb0c8ac9a4c1659267aaaa825dfbceed57d26", "text": "お降りの方は降車ボタンを押してください。"}, {"label": "p2 次で降りる方はボタンを押してください。", "sha256": "6eebfbec1049c4c1cca54cb443879bde1ef54147accc41496213f82249c5f5a7", "text": "次で降りる方はボタンを押してください。"}, {"label": "p3 降車される方はボタンでお知らせください。", "sha256": "daa340ddac50853c1ac3ee1ec08b3fee0f87ace1d9d209abf14cfcced5144719", "text": "降車される方はボタンでお知らせください。"}]
- 車站／巴士地點、方向與同步指示依來源場景限定，勿把指示解讀成已完成實際操作。
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## city-bus.change-when-stopped

- 收件題版 `ff9d99903170e26a298205c4723c8323ee26c7ac4bea50c6464611df7ad65309`；來源版本 `7149dbace858e56e9943986c4384859b21b75e8eccd2a95b2036938768e9160a`，題級可採用，不推逐語審查。
- 題前：{"en": "You are on a moving pay-on-exit cash bus.", "zh-Hans": "你搭后付现金巴士，车正在行驶。", "zh-Hant": "你搭後付現金巴士，車正在行駛。"}
- 三語選項（優先受審 review_text.選項）：["等車停妥後換零錢 / 等車停妥後支付車資 / 等車停妥後出示整理券", "等车停稳后换零钱 / 等车停稳后支付车资 / 等车停稳后出示整理券", "Change money after the bus stops / Pay the fare after the bus stops / Show a numbered ticket after the bus stops"]
- 來源可證正選 ID：`a`。
- 回應："止まってからですね。"
- 答後三語個案／解說：{"after": {"en": {"action": "Wait until the bus stops before changing money.", "after_example": "You are on a moving pay-on-exit cash bus and want to change money.", "before": "You are on a moving pay-on-exit cash bus.", "correct_feedback": "両替 means changing money; wait until the bus stops.", "original_context": "You are on a moving pay-on-exit cash bus and want to change money.", "response": "止まってからですね。", "response_translation": "After the bus stops, right?"}, "zh-Hans": {"action": "等车停稳后再换零钱。", "after_example": "你搭后付现金巴士，车正在行驶；想换零钱。", "before": "你搭后付现金巴士，车正在行驶。", "correct_feedback": "両替是换零钱；请等停车。", "original_context": "你搭后付现金巴士，车正在行驶；想换零钱。", "response": "止まってからですね。", "response_translation": "等停车后，对吧。"}, "zh-Hant": {"action": "等車停妥後再換零錢。", "after_example": "你搭後付現金巴士，車正在行駛；想換零錢。", "before": "你搭後付現金巴士，車正在行駛。", "correct_feedback": "両替是換零錢；請等停車。", "original_context": "你搭後付現金巴士，車正在行駛；想換零錢。", "response": "止まってからですね。", "response_translation": "等停車後，對吧。"}}, "explanation": {"en": "両替 means changing money; wait until the bus stops.", "zh-Hans": "両替是换零钱；请等停车。", "zh-Hant": "両替是換零錢；請等停車。"}}
- 三問法與音軌（文字及 SHA；不表示播放或權利驗收）：[{"label": "p1 両替はバスが止まってからお願いします。", "sha256": "18209fa880cea0c7213cd91d9d08d1a2ba9278e903643f51b82b20a5bce45396", "text": "両替はバスが止まってからお願いします。"}, {"label": "p2 両替は停車中にお願いします。", "sha256": "368fbf60a49a238f2fe3708727d55d47b0d0ba694a55bdcc38d2f0744088604d", "text": "両替は停車中にお願いします。"}, {"label": "p3 バスが停車してから両替してください。", "sha256": "acd6b774dc63e80928f70b7f853256e3a691704537262775ed4fcd90d7aaf6f4", "text": "バスが停車してから両替してください。"}, {"label": "response 止まってからですね。", "sha256": "e0184bde7fb29b4910a4310f1dac156e77dfb0295b3ed011b168e84711bc1d98", "text": "止まってからですね。"}]
- 車站／巴士地點、方向與同步指示依來源場景限定，勿把指示解讀成已完成實際操作。
- 圖片來源及 SHA：見本稿附錄；不代表圖片已複製、獲授權或可提前顯示。

## 圖片與來源檔案固定證據

以下清冊僅提供版本及 SHA，未將媒體納入本工作樹：

```json
{
  "background.png": "95344803cd9c1dd01d0c5cf1603838390a05373c41a56b8975ac773fa7e35b14",
  "reader.png": "b9803fef2cd2d4da5ee4f2c69057f9ca7d8cbc81b18069d3d49c1e3e0934d517",
  "interior.png": "e4c1d4289c190d2d06dff0ba3e1e359d93da6c63c39b31aad130e3a2c781befe",
  "index.html": "b99512baafa59f36d37c5dce183f1dc878c5204d43814e7556d7d77795f28bb0",
  "app.js": "60dc32c400564e1dee5a57a6575d98554e166b697d878ccd1f9f2de444265a59",
  "data.json": "c7035bfd67924a59aa40bf6d6807d4094ca52fe110b9a60ef195f4454cc36e24"
}
```

未決的母語、時序、防洩答、無障礙、真 UI 與媒體權利須完成；同版題級採用不代替這些工作。
