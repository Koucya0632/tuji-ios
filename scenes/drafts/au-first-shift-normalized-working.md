# au-first-shift：逐題內容工作稿

**非正式格式、不可發布；含答案，非盲測。** 下列以固定來源對照呈現原文與已知決定，不宣稱 schema 3、原生 UI、語音、素材權利或逐語母語驗收。題前、答後與內部案例必須分開；原始已採用範圍不自動跨版。

場面基底 SHA `133b533f27671881d9b18e8be22f8a2ed8fcfbcf753c44609069ce46e0fd4c9b`；題級證據 SHA `b0486e02581b88293991cdc5b86975e182cc4f08a0a7128cb1d9d7681d0f539c`；日文字幕收件 SHA `81e2b37945974570040793cc14b6729e97b0aa06df9963daeb763bde0debe4ba`。來源細節與收件仍見同場既有工作稿。

- 班表及求助表達差異需母語／情境審查；不代表真實打卡。

## au-first-shift.clock-in

- 說話者／角色：["manager", "manager", "manager"]
- 題前（候選）：{"ja": "架空のアプリにログイン済みです。Clock in、Roster、Help を選べます。", "zh-Hans": "你已登录虚构 app；可选 Clock in、Roster 或 Help。", "zh-Hant": "你已登入虛構 app；可選 Clock in、Roster 或 Help。"}
- 選項：[{"correct": true, "id": "a", "text": {"ja": "出勤時にアプリで打刻する", "zh-Hans": "开始上班时在 app 打卡", "zh-Hant": "開始上班時在 app 打卡"}}, {"correct": false, "id": "b", "text": {"ja": "アプリでシフト表を見る", "zh-Hans": "在 app 查看排班表", "zh-Hant": "在 app 查看班表"}}, {"correct": false, "id": "c", "text": {"ja": "アプリでヘルプを見る", "zh-Hans": "在 app 查看帮助", "zh-Hant": "在 app 查看說明"}}]
- 正選 ID：["a"]
- 回應：{"actionInstruction": {"ja": "「Clock in」をタップ", "zh-Hans": "点击 Clock in。", "zh-Hant": "點選 Clock in。"}, "answerPolicy": {"kind": "one-attempt-action-on-correct", "sourceVersion": "52f339c75c5f88be2812d4f36eff6979e8dfe1b48ae105a86ee7760cd5ebbd42"}, "audio": null, "presentation": "action", "text": "點選 Clock in", "voice": null}
- 答後解說：{"ja": "勤務開始時にアプリで打刻します。", "zh-Hans": "开始上班时在 app 打卡。", "zh-Hant": "開始上班時在 app 打卡。"}
- 問法／畫面 au-first-shift.clock-in.p1：{"audio_sha_if_named": "0f4d467bafa67e617c42624acd03ec0952924b6b8cfa726ad4d5830ecf5e62c0", "screen": {"buttons": [{"choiceId": "a", "text": "Clock in"}, {"choiceId": "b", "text": "Roster"}, {"choiceId": "c", "text": "Help"}], "heading": "虛構 app · 已登入 / 已登录", "interaction": "read-only"}, "text": "Tap Clock in on the app when you start."}
- 問法／畫面 au-first-shift.clock-in.p2：{"audio_sha_if_named": "133b90a88d107bd54016f2a2537d62d871008d3002fe0ca5a77ef0b7a6f5c307", "screen": null, "text": "Use the app to clock in at the start of your shift."}
- 問法／畫面 au-first-shift.clock-in.p3：{"audio_sha_if_named": "18ab9f0789fac2e4a245b88457fcec0aedf383d53f4a0f82f05a99d5b1b5dd55", "screen": null, "text": "At the start, tap Clock in on the app."}
- 來源題版與題級收件範圍：{"review_status": null, "source_version": "52f339c75c5f88be2812d4f36eff6979e8dfe1b48ae105a86ee7760cd5ebbd42"}
- 答後個案／動作證據（僅依其時序，不代表事件成功）：{}
- 同版日文審稿紀錄（下列各自來源版；僅音檔 SHA 匹配才與此稿音軌對齊，畫面日文維持答後／版次封鎖）：[{"ja": "勤務を始めるときに、アプリの「Clock in」をタップしてください。", "matches_current_audio_bytes": true, "source_audio_sha256": "0f4d467bafa67e617c42624acd03ec0952924b6b8cfa726ad4d5830ecf5e62c0", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "52f339c75c5f88be2812d4f36eff6979e8dfe1b48ae105a86ee7760cd5ebbd42", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "勤務開始時にアプリで出勤を記録してください。", "matches_current_audio_bytes": true, "source_audio_sha256": "133b90a88d107bd54016f2a2537d62d871008d3002fe0ca5a77ef0b7a6f5c307", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "52f339c75c5f88be2812d4f36eff6979e8dfe1b48ae105a86ee7760cd5ebbd42", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "勤務開始時にアプリの「Clock in」をタップしてください。", "matches_current_audio_bytes": true, "source_audio_sha256": "18ab9f0789fac2e4a245b88457fcec0aedf383d53f4a0f82f05a99d5b1b5dd55", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "52f339c75c5f88be2812d4f36eff6979e8dfe1b48ae105a86ee7760cd5ebbd42", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}]
- 圖片與詞條來源、權利、版本和時序：見該場既有逐題證據及 SHA；本稿不表示素材已搬入或使用許可成立。

## au-first-shift.roster

- 說話者／角色：["coworker", "coworker", "coworker"]
- 題前（候選）：{"ja": "架空のアプリにログイン済みです。", "zh-Hans": "你已登录虚构 app。", "zh-Hant": "你已登入虛構 app。"}
- 選項：[{"correct": true, "id": "a", "text": {"ja": "アプリでシフト表を見る", "zh-Hans": "在 app 查看排班表", "zh-Hant": "在 app 查看班表"}}, {"correct": false, "id": "b", "text": {"ja": "アプリで出勤を打刻する", "zh-Hans": "在 app 上班打卡", "zh-Hant": "在 app 上班打卡"}}, {"correct": false, "id": "c", "text": {"ja": "アプリでヘルプを見る", "zh-Hans": "在 app 查看帮助", "zh-Hant": "在 app 查看說明"}}]
- 正選 ID：["a"]
- 回應：{"audio": "aaecdcb80803402dc0bd07ece83264b4d26dc2396d954a73a05b241870454220.mp3", "text": "I’ll check the app.", "translation": {"ja": "アプリを確認します。", "zh-Hans": "我会查看 app。", "zh-Hant": "我會查看 app。"}, "voice": "en-AU-Chirp3-HD-Orus"}
- 答後解說：{"ja": "アプリでシフト表を確認します。", "zh-Hans": "在 app 查看排班表。", "zh-Hant": "在 app 查看班表。"}
- 問法／畫面 au-first-shift.roster.p1：{"audio_sha_if_named": "938a59e6c4b06e721154d6dfbdb6de17d01822413c20a4260b55297a6f74fc13", "screen": null, "text": "The roster is in the app."}
- 問法／畫面 au-first-shift.roster.p2：{"audio_sha_if_named": "6249fea51874a5583a8652a77f9474ffdd3472e9a0e76dcfeab48d18a3c5b4fa", "screen": null, "text": "You can find the roster in the app."}
- 問法／畫面 au-first-shift.roster.p3：{"audio_sha_if_named": "1f3e69d9433a28843cf39dd22d619974a69cfaefbc8bd6db2b5210c0d20f58a2", "screen": null, "text": "Check the app for the roster."}
- 來源題版與題級收件範圍：{"review_status": null, "source_version": "d88f2e47c829fe0c4f1d18968bc83451b64cbb11fbb9e923ffab115a92507859"}
- 答後個案／動作證據（僅依其時序，不代表事件成功）：{}
- 同版日文審稿紀錄（下列各自來源版；僅音檔 SHA 匹配才與此稿音軌對齊，畫面日文維持答後／版次封鎖）：[{"ja": "勤務表はアプリにあります。", "matches_current_audio_bytes": true, "source_audio_sha256": "938a59e6c4b06e721154d6dfbdb6de17d01822413c20a4260b55297a6f74fc13", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "d88f2e47c829fe0c4f1d18968bc83451b64cbb11fbb9e923ffab115a92507859", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "勤務表はアプリで確認できます。", "matches_current_audio_bytes": true, "source_audio_sha256": "6249fea51874a5583a8652a77f9474ffdd3472e9a0e76dcfeab48d18a3c5b4fa", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "d88f2e47c829fe0c4f1d18968bc83451b64cbb11fbb9e923ffab115a92507859", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "勤務表はアプリで確認してください。", "matches_current_audio_bytes": true, "source_audio_sha256": "1f3e69d9433a28843cf39dd22d619974a69cfaefbc8bd6db2b5210c0d20f58a2", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "d88f2e47c829fe0c4f1d18968bc83451b64cbb11fbb9e923ffab115a92507859", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "アプリを確認します。", "matches_current_audio_bytes": true, "source_audio_sha256": "aaecdcb80803402dc0bd07ece83264b4d26dc2396d954a73a05b241870454220", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "d88f2e47c829fe0c4f1d18968bc83451b64cbb11fbb9e923ffab115a92507859", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "response", "variant": null}]
- 圖片與詞條來源、權利、版本和時序：見該場既有逐題證據及 SHA；本稿不表示素材已搬入或使用許可成立。

## au-first-shift.break

- 說話者／角色：["manager", "manager", "manager"]
- 題前（候選）：{"ja": "架空のレストランで働いています。", "zh-Hans": "你正在虚构餐厅上班。", "zh-Hant": "你正在虛構餐廳上班。"}
- 選項：[{"correct": true, "id": "a", "text": {"ja": "このシフトの休憩は30分", "zh-Hans": "本班休息三十分钟", "zh-Hant": "本班休息三十分鐘"}}, {"correct": false, "id": "b", "text": {"ja": "休憩は15分", "zh-Hans": "本班休息十五分钟", "zh-Hant": "本班休息十五分鐘"}}, {"correct": false, "id": "c", "text": {"ja": "休憩はない", "zh-Hans": "本班没有休息", "zh-Hant": "本班沒有休息"}}]
- 正選 ID：["a"]
- 回應：{"audio": "13b87d4d463017ddcc23dff6068927ee2c46e49b055cc03f9c8d8565aa9d34df.mp3", "text": "Thirty minutes.", "translation": {"ja": "30分ですね。", "zh-Hans": "三十分钟。", "zh-Hant": "三十分鐘。"}, "voice": "en-AU-Chirp3-HD-Orus"}
- 答後解說：{"ja": "このシフトの休憩は30分です。", "zh-Hans": "本班休息三十分钟。", "zh-Hant": "本班休息三十分鐘。"}
- 問法／畫面 au-first-shift.break.p1：{"audio_sha_if_named": "b3bdc5f027fb6047b4ee3f35192f13038e80522c427c1821341ede50d5524778", "screen": null, "text": "You have a thirty-minute break today."}
- 問法／畫面 au-first-shift.break.p2：{"audio_sha_if_named": "80188284b49951060783f64dd848a508a1adbb2bbc68956bfce76e58d3c75c43", "screen": null, "text": "Your break today is thirty minutes."}
- 問法／畫面 au-first-shift.break.p3：{"audio_sha_if_named": "90722dabd2e2d316c1ab7135f4f9c57990edd558c56d28b6c3b4d848d3b58dde", "screen": null, "text": "You get thirty minutes for your break today."}
- 來源題版與題級收件範圍：{"review_status": null, "source_version": "72d23337d629f58f90df76deb4c0c609abab957ace7234cd99d10b777223bda1"}
- 答後個案／動作證據（僅依其時序，不代表事件成功）：{}
- 同版日文審稿紀錄（下列各自來源版；僅音檔 SHA 匹配才與此稿音軌對齊，畫面日文維持答後／版次封鎖）：[{"ja": "今日は30分の休憩があります。", "matches_current_audio_bytes": true, "source_audio_sha256": "b3bdc5f027fb6047b4ee3f35192f13038e80522c427c1821341ede50d5524778", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "72d23337d629f58f90df76deb4c0c609abab957ace7234cd99d10b777223bda1", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "今日の休憩は30分です。", "matches_current_audio_bytes": true, "source_audio_sha256": "80188284b49951060783f64dd848a508a1adbb2bbc68956bfce76e58d3c75c43", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "72d23337d629f58f90df76deb4c0c609abab957ace7234cd99d10b777223bda1", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "今日の休憩は30分です。", "matches_current_audio_bytes": true, "source_audio_sha256": "90722dabd2e2d316c1ab7135f4f9c57990edd558c56d28b6c3b4d848d3b58dde", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "72d23337d629f58f90df76deb4c0c609abab957ace7234cd99d10b777223bda1", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "30分ですね。", "matches_current_audio_bytes": true, "source_audio_sha256": "13b87d4d463017ddcc23dff6068927ee2c46e49b055cc03f9c8d8565aa9d34df", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "72d23337d629f58f90df76deb4c0c609abab957ace7234cd99d10b777223bda1", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "response", "variant": null}]
- 圖片與詞條來源、權利、版本和時序：見該場既有逐題證據及 SHA；本稿不表示素材已搬入或使用許可成立。

## au-first-shift.register

- 說話者／角色：["coworker", "coworker", "coworker"]
- 題前（候選）：{"ja": "架空のレストランで働いています。", "zh-Hans": "你正在虚构餐厅上班。", "zh-Hant": "你正在虛構餐廳上班。"}
- 選項：[{"correct": true, "id": "a", "text": {"ja": "レジを引き継ぐ", "zh-Hans": "接手收银台", "zh-Hant": "接手收銀台"}}, {"correct": false, "id": "b", "text": {"ja": "倉庫を整理する", "zh-Hans": "整理储藏室", "zh-Hant": "整理儲藏室"}}, {"correct": false, "id": "c", "text": {"ja": "客を席へ案内する", "zh-Hans": "为客人带位", "zh-Hant": "為客人帶位"}}]
- 正選 ID：["a"]
- 回應：{"audio": "ec8195c1ecbbe695622813e5da011b8853d5a2e5bf1249ecbc4ac371532f8bbe.mp3", "text": "Sure, I’ll take over.", "translation": {"ja": "はい、代わります。", "zh-Hans": "好的，我接手。", "zh-Hant": "好的，我接手。"}, "voice": "en-AU-Chirp3-HD-Orus"}
- 答後解說：{"ja": "レジを引き継ぎます。", "zh-Hans": "接手收银台。", "zh-Hant": "接手收銀台。"}
- 問法／畫面 au-first-shift.register.p1：{"audio_sha_if_named": "c81df93459beb86da9a0b14138373a1293fdb4251135442ede5ecc1a05bf845c", "screen": null, "text": "Can you take over the register?"}
- 問法／畫面 au-first-shift.register.p2：{"audio_sha_if_named": "6145774420e60db4899bcf4ac204178f46e9c6a0018bc1ebffd3fc2a24aeecb0", "screen": null, "text": "Could you take over at the till?"}
- 問法／畫面 au-first-shift.register.p3：{"audio_sha_if_named": "2ee6565f1d9e411b90e72bd888918448792ece1c6ea20279d127e48303a300f9", "screen": null, "text": "Can you take the register from here?"}
- 來源題版與題級收件範圍：{"review_status": null, "source_version": "a97b4e0b00dead24b742d8677cd752166f75aa5ca08509f1a48412dea7a90594"}
- 答後個案／動作證據（僅依其時序，不代表事件成功）：{}
- 同版日文審稿紀錄（下列各自來源版；僅音檔 SHA 匹配才與此稿音軌對齊，畫面日文維持答後／版次封鎖）：[{"ja": "レジを代わってもらえますか。", "matches_current_audio_bytes": true, "source_audio_sha256": "c81df93459beb86da9a0b14138373a1293fdb4251135442ede5ecc1a05bf845c", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "a97b4e0b00dead24b742d8677cd752166f75aa5ca08509f1a48412dea7a90594", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "レジを代わってもらえますか。", "matches_current_audio_bytes": true, "source_audio_sha256": "6145774420e60db4899bcf4ac204178f46e9c6a0018bc1ebffd3fc2a24aeecb0", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "a97b4e0b00dead24b742d8677cd752166f75aa5ca08509f1a48412dea7a90594", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "ここからレジを代わってもらえますか。", "matches_current_audio_bytes": true, "source_audio_sha256": "2ee6565f1d9e411b90e72bd888918448792ece1c6ea20279d127e48303a300f9", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "a97b4e0b00dead24b742d8677cd752166f75aa5ca08509f1a48412dea7a90594", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "はい、代わります。", "matches_current_audio_bytes": true, "source_audio_sha256": "ec8195c1ecbbe695622813e5da011b8853d5a2e5bf1249ecbc4ac371532f8bbe", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "a97b4e0b00dead24b742d8677cd752166f75aa5ca08509f1a48412dea7a90594", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "response", "variant": null}]
- 圖片與詞條來源、權利、版本和時序：見該場既有逐題證據及 SHA；本稿不表示素材已搬入或使用許可成立。

## au-first-shift.closing

- 說話者／角色：["manager", "manager", "manager"]
- 題前（候選）：{"ja": "架空のレストランで働いています。", "zh-Hans": "你正在虚构餐厅上班。", "zh-Hant": "你正在虛構餐廳上班。"}
- 選項：[{"correct": true, "id": "a", "text": {"ja": "閉店前にテーブルを拭く", "zh-Hans": "打烊前擦桌子", "zh-Hant": "打烊前擦桌子"}}, {"correct": false, "id": "b", "text": {"ja": "閉店後に店を開ける", "zh-Hans": "打烊后开门", "zh-Hant": "打烊後開門"}}, {"correct": false, "id": "c", "text": {"ja": "客の予約を受ける", "zh-Hans": "收下顾客预约", "zh-Hant": "收下顧客預約"}}]
- 正選 ID：["a"]
- 回應：{"audio": "e0cbf02a2be5f0d2479961af3518344abca6f352b909f63a324b915da14bff9a.mp3", "text": "Sure, I’ll wipe them.", "translation": {"ja": "はい、拭きます。", "zh-Hans": "好，我会擦桌子。", "zh-Hant": "好，我會擦桌子。"}, "voice": "en-AU-Chirp3-HD-Orus"}
- 答後解說：{"ja": "閉店前にテーブルを拭きます。", "zh-Hans": "打烊前擦桌子。", "zh-Hant": "打烊前擦桌子。"}
- 問法／畫面 au-first-shift.closing.p1：{"audio_sha_if_named": "abe8d0588704b0b4c4c840ba78093a5ec2c50ecf2b785e1ad873363ab8867e51", "screen": null, "text": "Please wipe down the tables before closing."}
- 問法／畫面 au-first-shift.closing.p2：{"audio_sha_if_named": "046fc12e332c3eb06f1469e24b008bdd81c43e6278556a3bee80632ed8ff2e7b", "screen": null, "text": "Before we close, wipe the tables down."}
- 問法／畫面 au-first-shift.closing.p3：{"audio_sha_if_named": "d66addc5a5f0a6dd81e7f815a79ae9893b4861accef6a95c3eaf168631d49ae2", "screen": null, "text": "Can you wipe the tables before we close?"}
- 來源題版與題級收件範圍：{"review_status": null, "source_version": "18b26dc5422e99ce46f7dd7526da623537568277dda7d80e1504088ecbd10200"}
- 答後個案／動作證據（僅依其時序，不代表事件成功）：{}
- 同版日文審稿紀錄（下列各自來源版；僅音檔 SHA 匹配才與此稿音軌對齊，畫面日文維持答後／版次封鎖）：[{"ja": "閉店前にテーブルを拭いてください。", "matches_current_audio_bytes": true, "source_audio_sha256": "abe8d0588704b0b4c4c840ba78093a5ec2c50ecf2b785e1ad873363ab8867e51", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "18b26dc5422e99ce46f7dd7526da623537568277dda7d80e1504088ecbd10200", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "閉店前にテーブルを拭いてください。", "matches_current_audio_bytes": true, "source_audio_sha256": "046fc12e332c3eb06f1469e24b008bdd81c43e6278556a3bee80632ed8ff2e7b", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "18b26dc5422e99ce46f7dd7526da623537568277dda7d80e1504088ecbd10200", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "閉店前にテーブルを拭いてもらえますか。", "matches_current_audio_bytes": true, "source_audio_sha256": "d66addc5a5f0a6dd81e7f815a79ae9893b4861accef6a95c3eaf168631d49ae2", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "18b26dc5422e99ce46f7dd7526da623537568277dda7d80e1504088ecbd10200", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "はい、拭きます。", "matches_current_audio_bytes": true, "source_audio_sha256": "e0cbf02a2be5f0d2479961af3518344abca6f352b909f63a324b915da14bff9a", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "18b26dc5422e99ce46f7dd7526da623537568277dda7d80e1504088ecbd10200", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "response", "variant": null}]
- 圖片與詞條來源、權利、版本和時序：見該場既有逐題證據及 SHA；本稿不表示素材已搬入或使用許可成立。

## au-first-shift.help

- 說話者／角色：["coworker", "coworker", "coworker"]
- 題前（候選）：{"ja": "架空のレストランで働いています。", "zh-Hans": "你正在虚构餐厅上班。", "zh-Hant": "你正在虛構餐廳上班。"}
- 選項：[{"correct": true, "id": "a", "text": {"ja": "助けが必要なら同僚に伝える", "zh-Hans": "需要帮忙就告诉同事", "zh-Hant": "需要幫忙就告訴同事"}}, {"correct": false, "id": "b", "text": {"ja": "同僚に助けを求めてはいけない", "zh-Hans": "不可以请同事帮忙", "zh-Hant": "不可以請同事幫忙"}}, {"correct": false, "id": "c", "text": {"ja": "同僚に今帰るよう伝える", "zh-Hans": "请同事现在离开", "zh-Hant": "請同事現在離開"}}]
- 正選 ID：["a"]
- 回應：{"audio": "d0025f04fbee1c04dffe6fe30bd84c331f5c2f1ade463e02e97bc8edb8ff6364.mp3", "text": "Thanks, I will.", "translation": {"ja": "ありがとうございます。そうします。", "zh-Hans": "谢谢，我会的。", "zh-Hant": "謝謝，我會的。"}, "voice": "en-AU-Chirp3-HD-Orus"}
- 答後解說：{"ja": "助けが必要なら同僚に伝えます。", "zh-Hans": "需要帮忙就告诉同事。", "zh-Hant": "需要幫忙就告訴同事。"}
- 問法／畫面 au-first-shift.help.p1：{"audio_sha_if_named": "b700804afa9c64987540b990a28881e35cb6b91789fbf93907f6a59981c1f754", "screen": null, "text": "If you need help, give me a shout."}
- 問法／畫面 au-first-shift.help.p2：{"audio_sha_if_named": "0fbfcfaab2b74bde5cc620bf36c06d4152629290a8e92655d5e5245f317657bd", "screen": null, "text": "Call out to me if you need a hand."}
- 問法／畫面 au-first-shift.help.p3：{"audio_sha_if_named": "8637c75dd035dfe6ce21a65a64fe6e36140b945163d78992e26f85f97055e5e7", "screen": null, "text": "If you need a hand, just let me know."}
- 來源題版與題級收件範圍：{"review_status": null, "source_version": "48589871292ad42a8ee8b4f120893d414e608da35208dff35daa8233e0d91809"}
- 答後個案／動作證據（僅依其時序，不代表事件成功）：{}
- 同版日文審稿紀錄（下列各自來源版；僅音檔 SHA 匹配才與此稿音軌對齊，畫面日文維持答後／版次封鎖）：[{"ja": "手伝いが必要なら声をかけてください。", "matches_current_audio_bytes": true, "source_audio_sha256": "b700804afa9c64987540b990a28881e35cb6b91789fbf93907f6a59981c1f754", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "48589871292ad42a8ee8b4f120893d414e608da35208dff35daa8233e0d91809", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "手伝いが必要なら声をかけてください。", "matches_current_audio_bytes": true, "source_audio_sha256": "0fbfcfaab2b74bde5cc620bf36c06d4152629290a8e92655d5e5245f317657bd", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "48589871292ad42a8ee8b4f120893d414e608da35208dff35daa8233e0d91809", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "手伝いが必要なら知らせてください。", "matches_current_audio_bytes": true, "source_audio_sha256": "8637c75dd035dfe6ce21a65a64fe6e36140b945163d78992e26f85f97055e5e7", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "48589871292ad42a8ee8b4f120893d414e608da35208dff35daa8233e0d91809", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "ありがとうございます。そうします。", "matches_current_audio_bytes": true, "source_audio_sha256": "d0025f04fbee1c04dffe6fe30bd84c331f5c2f1ade463e02e97bc8edb8ff6364", "source_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb", "source_version": "48589871292ad42a8ee8b4f120893d414e608da35208dff35daa8233e0d91809", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "response", "variant": null}]
- 圖片與詞條來源、權利、版本和時序：見該場既有逐題證據及 SHA；本稿不表示素材已搬入或使用許可成立。

## 限制與後續

原生候選、標題摘要與畫面不是正式 schema 3 資料。來源標示已採用的部分仍須核對實際承載與時序；未確定的角色、圖鑑、音訊權利、母語、無障礙與裝置不得補猜。既有已確認音檔與免重聽範圍保留，本次不播放或解碼。
