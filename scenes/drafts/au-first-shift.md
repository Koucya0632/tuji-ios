# 第一班 — au-first-shift

**舊版固定來源，非可發布定稿。** 客群：澳洲打工；來源 `source-8766-snapshot.json` SHA-256 `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。下列原始欄位完整照錄，包含題前、問法、選項／回應及媒體引用，正選僅以來源可證資料為準；來源若未明示則不得推斷。題前和答後不可互換；視覺、語音、音床、權利、詞條及 App 時序均待核。後續決定高於本基底；逐題未對齊的新決定與待決問題必須合併後才能交付。

## au-first-shift.clock-in

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.clock-in.p1.mp3",
      "sha256": "0f4d467bafa67e617c42624acd03ec0952924b6b8cfa726ad4d5830ecf5e62c0",
      "transcript_verified": "Tap Clock in on the app when you start.",
      "url": "/media/0f4d467bafa67e617c42624acd03ec0952924b6b8cfa726ad4d5830ecf5e62c0"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.clock-in.p2.mp3",
      "sha256": "133b90a88d107bd54016f2a2537d62d871008d3002fe0ca5a77ef0b7a6f5c307",
      "transcript_verified": "Use the app to clock in at the start of your shift.",
      "url": "/media/133b90a88d107bd54016f2a2537d62d871008d3002fe0ca5a77ef0b7a6f5c307"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-v1/au-first-shift.clock-in.p3.mix.mp3",
      "sha256": "18ab9f0789fac2e4a245b88457fcec0aedf383d53f4a0f82f05a99d5b1b5dd55",
      "transcript_verified": "At the start, tap Clock in on the app.",
      "url": "/media/18ab9f0789fac2e4a245b88457fcec0aedf383d53f4a0f82f05a99d5b1b5dd55"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你已登入虛構 app；可選 Clock in、Roster 或 Help。",
  "disabled": false,
  "id": "au-first-shift.clock-in",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.clock-in.before.svg",
      "sha256": "2295c939758d6cd16513b7bd71a52da3f786f264835f365108aa700cd7e529bc",
      "url": "/media/2295c939758d6cd16513b7bd71a52da3f786f264835f365108aa700cd7e529bc"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.clock-in.after.svg",
      "sha256": "b51e83edb4e0c03f92f402f73c87fd3c191f55264194708c89ef4220e8024a7b",
      "url": "/media/b51e83edb4e0c03f92f402f73c87fd3c191f55264194708c89ef4220e8024a7b"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "本題無已核實候選圖片；澳洲／雪梨適用性及是否誤用日本外觀待取得實圖後確認，缺詞由圖鑑流程查重。",
      "learning": "zh-en",
      "missing_or_conditional": "clock in 詞條待查重；畫面為虛構。",
      "recommended_candidates": []
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "开始上班时在 app 打卡",
        "zh_hant": "開始上班時在 app 打卡"
      },
      {
        "id": "b",
        "zh_hans": "在 app 查看排班表",
        "zh_hant": "在 app 查看班表"
      },
      {
        "id": "c",
        "zh_hans": "在 app 查看帮助",
        "zh_hant": "在 app 查看說明"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "开始上班时在 app 打卡。",
    "feedback_zh_hant": "開始上班時在 app 打卡。",
    "id": "au-first-shift.clock-in",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "題前 app 未呈現正確操作提示；答後繪製可辨識 Clock in 控制，仍待互動測試。"
    },
    "meaning_zh_hant": "指示按 Clock in 打卡",
    "media": {
      "app_test": "未進行",
      "human_listening": "未進行",
      "p1_p2_p3": "TTS 尚未產生；p3 需實際加速並疊合法情境音",
      "response": "待生成，動作不配音",
      "visual": "逐題狀態及圖鑑條件見 image_timing；場面圖尚未製作與實測"
    },
    "on_correct_internal": "顯示正解、回應及解說；繼續",
    "on_wrong_internal": "顯示正解與解說；不重試，繼續",
    "phrasings": [
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-first-shift.clock-in.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Tap Clock in on the app when you start.",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-first-shift.clock-in.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Use the app to clock in at the start of your shift.",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-first-shift.clock-in.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "At the start, tap Clock in on the app.",
        "voice": null
      }
    ],
    "pre_zh_hans": "你已登录虚构 app；可选 Clock in、Roster 或 Help。",
    "pre_zh_hant": "你已登入虛構 app；可選 Clock in、Roster 或 Help。",
    "response": "點選 Clock in",
    "response_zh_hans": "点击 Clock in。",
    "response_zh_hant": "點選 Clock in。",
    "speaker": "經理",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "52f339c75c5f88be2812d4f36eff6979e8dfe1b48ae105a86ee7760cd5ebbd42"
}
```
## au-first-shift.roster

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.roster.p1.mp3",
      "sha256": "938a59e6c4b06e721154d6dfbdb6de17d01822413c20a4260b55297a6f74fc13",
      "transcript_verified": "The roster is in the app.",
      "url": "/media/938a59e6c4b06e721154d6dfbdb6de17d01822413c20a4260b55297a6f74fc13"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.roster.p2.mp3",
      "sha256": "6249fea51874a5583a8652a77f9474ffdd3472e9a0e76dcfeab48d18a3c5b4fa",
      "transcript_verified": "You can find the roster in the app.",
      "url": "/media/6249fea51874a5583a8652a77f9474ffdd3472e9a0e76dcfeab48d18a3c5b4fa"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-v1/au-first-shift.roster.p3.mix.mp3",
      "sha256": "1f3e69d9433a28843cf39dd22d619974a69cfaefbc8bd6db2b5210c0d20f58a2",
      "transcript_verified": "Check the app for the roster.",
      "url": "/media/1f3e69d9433a28843cf39dd22d619974a69cfaefbc8bd6db2b5210c0d20f58a2"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.roster.response.mp3",
      "sha256": "aaecdcb80803402dc0bd07ece83264b4d26dc2396d954a73a05b241870454220",
      "transcript_verified": "I’ll check the app.",
      "url": "/media/aaecdcb80803402dc0bd07ece83264b4d26dc2396d954a73a05b241870454220"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你已登入虛構 app。",
  "disabled": false,
  "id": "au-first-shift.roster",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.roster.before.svg",
      "sha256": "880951391ea7cedaed20746415f9b6fd23fc558b894500f439f59c70cb2254f1",
      "url": "/media/880951391ea7cedaed20746415f9b6fd23fc558b894500f439f59c70cb2254f1"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.roster.after.svg",
      "sha256": "0b09d94b89318e9c6fbab76936fd5fd1b18b5e264bf16bb77c67d07b96be9c1c",
      "url": "/media/0b09d94b89318e9c6fbab76936fd5fd1b18b5e264bf16bb77c67d07b96be9c1c"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "roster：本機候選英文紙本班表未見日本字樣，不是 app；澳洲／雪梨適用性、正式 CDN 及實機未核准。",
      "learning": "zh-en",
      "missing_or_conditional": "",
      "recommended_candidates": [
        "roster"
      ]
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "在 app 查看排班表",
        "zh_hant": "在 app 查看班表"
      },
      {
        "id": "b",
        "zh_hans": "在 app 上班打卡",
        "zh_hant": "在 app 上班打卡"
      },
      {
        "id": "c",
        "zh_hans": "在 app 查看帮助",
        "zh_hant": "在 app 查看說明"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "在 app 查看排班表。",
    "feedback_zh_hant": "在 app 查看班表。",
    "id": "au-first-shift.roster",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "候選圖是紙本班表，不可冒充題目 app；答後若展示應標明紙本相關示意，app 待另製。"
    },
    "meaning_zh_hant": "告知班表在 app",
    "media": {
      "app_test": "未進行",
      "human_listening": "未進行",
      "p1_p2_p3": "TTS 尚未產生；p3 需實際加速並疊合法情境音",
      "response": "待生成，動作不配音",
      "visual": "逐題狀態及圖鑑條件見 image_timing；場面圖尚未製作與實測"
    },
    "on_correct_internal": "聽辨完成後顯示正解與解說，再顯示 response_context，然後才要求或示範回應；繼續。",
    "on_wrong_internal": "聽辨完成後顯示正解與解說，不重試；再顯示 response_context，然後才要求或示範回應；繼續。",
    "phrasings": [
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-first-shift.roster.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "The roster is in the app.",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-first-shift.roster.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "You can find the roster in the app.",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-first-shift.roster.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "Check the app for the roster.",
        "voice": null
      }
    ],
    "pre_zh_hans": "你已登录虚构 app。",
    "pre_zh_hant": "你已登入虛構 app。",
    "response": "I’ll check the app.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "你打开虚构 app 的首页。",
      "zh_hant": "你開啟虛構 app 的主頁。"
    },
    "response_zh_hans": "我会查看 app。",
    "response_zh_hant": "我會查看 app。",
    "speaker": "同事",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "d88f2e47c829fe0c4f1d18968bc83451b64cbb11fbb9e923ffab115a92507859"
}
```
## au-first-shift.break

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.break.p1.mp3",
      "sha256": "b3bdc5f027fb6047b4ee3f35192f13038e80522c427c1821341ede50d5524778",
      "transcript_verified": "You have a thirty-minute break today.",
      "url": "/media/b3bdc5f027fb6047b4ee3f35192f13038e80522c427c1821341ede50d5524778"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.break.p2.mp3",
      "sha256": "80188284b49951060783f64dd848a508a1adbb2bbc68956bfce76e58d3c75c43",
      "transcript_verified": "Your break today is thirty minutes.",
      "url": "/media/80188284b49951060783f64dd848a508a1adbb2bbc68956bfce76e58d3c75c43"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-v1/au-first-shift.break.p3.mix.mp3",
      "sha256": "90722dabd2e2d316c1ab7135f4f9c57990edd558c56d28b6c3b4d848d3b58dde",
      "transcript_verified": "You get thirty minutes for your break today.",
      "url": "/media/90722dabd2e2d316c1ab7135f4f9c57990edd558c56d28b6c3b4d848d3b58dde"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.break.response.mp3",
      "sha256": "13b87d4d463017ddcc23dff6068927ee2c46e49b055cc03f9c8d8565aa9d34df",
      "transcript_verified": "Thirty minutes.",
      "url": "/media/13b87d4d463017ddcc23dff6068927ee2c46e49b055cc03f9c8d8565aa9d34df"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你正在虛構餐廳上班。",
  "disabled": false,
  "id": "au-first-shift.break",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.break.before.svg",
      "sha256": "fb6266ade2031e948766ecc2091563fa71bbe99b44b87d4524803a3382d14085",
      "url": "/media/fb6266ade2031e948766ecc2091563fa71bbe99b44b87d4524803a3382d14085"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.break.after.svg",
      "sha256": "c6912056ff70a9994f71f359c1b2c8657f580ee840dd0fbcdb5f0786922d3194",
      "url": "/media/c6912056ff70a9994f71f359c1b2c8657f580ee840dd0fbcdb5f0786922d3194"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "本題無已核實候選圖片；澳洲／雪梨適用性及是否誤用日本外觀待取得實圖後確認，缺詞由圖鑑流程查重。",
      "learning": "zh-en",
      "missing_or_conditional": "本題時間為虛構班次，不作全國休息權益結論。",
      "recommended_candidates": []
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "本班休息三十分钟",
        "zh_hant": "本班休息三十分鐘"
      },
      {
        "id": "b",
        "zh_hans": "本班休息十五分钟",
        "zh_hant": "本班休息十五分鐘"
      },
      {
        "id": "c",
        "zh_hans": "本班没有休息",
        "zh_hant": "本班沒有休息"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "本班休息三十分钟。",
    "feedback_zh_hant": "本班休息三十分鐘。",
    "id": "au-first-shift.break",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "不得洩答或與題目設定衝突；畫面待製作、審查與實測。"
    },
    "meaning_zh_hant": "告知本班休息時間",
    "media": {
      "app_test": "未進行",
      "human_listening": "未進行",
      "p1_p2_p3": "TTS 尚未產生；p3 需實際加速並疊合法情境音",
      "response": "待生成，動作不配音",
      "visual": "逐題狀態及圖鑑條件見 image_timing；場面圖尚未製作與實測"
    },
    "on_correct_internal": "聽辨完成後顯示正解與解說，再顯示 response_context，然後才要求或示範回應；繼續。",
    "on_wrong_internal": "聽辨完成後顯示正解與解說，不重試；再顯示 response_context，然後才要求或示範回應；繼續。",
    "phrasings": [
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-first-shift.break.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "You have a thirty-minute break today.",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-first-shift.break.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Your break today is thirty minutes.",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-first-shift.break.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "You get thirty minutes for your break today.",
        "voice": null
      }
    ],
    "pre_zh_hans": "你正在虚构餐厅上班。",
    "pre_zh_hant": "你正在虛構餐廳上班。",
    "response": "Thirty minutes.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "虚构店家的经理正在说明本班的休息安排。",
      "zh_hant": "虛構店家的經理正說明本班的休息安排。"
    },
    "response_zh_hans": "三十分钟。",
    "response_zh_hant": "三十分鐘。",
    "speaker": "經理",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "72d23337d629f58f90df76deb4c0c609abab957ace7234cd99d10b777223bda1"
}
```
## au-first-shift.register

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.register.p1.mp3",
      "sha256": "c81df93459beb86da9a0b14138373a1293fdb4251135442ede5ecc1a05bf845c",
      "transcript_verified": "Can you take over the register?",
      "url": "/media/c81df93459beb86da9a0b14138373a1293fdb4251135442ede5ecc1a05bf845c"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.register.p2.mp3",
      "sha256": "6145774420e60db4899bcf4ac204178f46e9c6a0018bc1ebffd3fc2a24aeecb0",
      "transcript_verified": "Could you take over at the till?",
      "url": "/media/6145774420e60db4899bcf4ac204178f46e9c6a0018bc1ebffd3fc2a24aeecb0"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-v1/au-first-shift.register.p3.mix.mp3",
      "sha256": "2ee6565f1d9e411b90e72bd888918448792ece1c6ea20279d127e48303a300f9",
      "transcript_verified": "Can you take the register from here?",
      "url": "/media/2ee6565f1d9e411b90e72bd888918448792ece1c6ea20279d127e48303a300f9"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.register.response.mp3",
      "sha256": "ec8195c1ecbbe695622813e5da011b8853d5a2e5bf1249ecbc4ac371532f8bbe",
      "transcript_verified": "Sure, I’ll take over.",
      "url": "/media/ec8195c1ecbbe695622813e5da011b8853d5a2e5bf1249ecbc4ac371532f8bbe"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你正在虛構餐廳上班。",
  "disabled": false,
  "id": "au-first-shift.register",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.register.before.svg",
      "sha256": "45f912401f6eb7cc263e961a6380363332a383b5a47742ebfa811a55014abd45",
      "url": "/media/45f912401f6eb7cc263e961a6380363332a383b5a47742ebfa811a55014abd45"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.register.after.svg",
      "sha256": "cde5d6eeabbf57ee17d814206e5157b56fdfe8ed6f9e8a03c31bab00cbbcc45b",
      "url": "/media/cde5d6eeabbf57ee17d814206e5157b56fdfe8ed6f9e8a03c31bab00cbbcc45b"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "shift-handover：本機候選交接情境未見可確認日本標誌，未具澳洲特徵且非收銀；澳洲／雪梨適用性、正式 CDN 及實機未核准。；cash-register：無可認證本機圖，是否日式、澳洲／雪梨適用性及正式圖均未查。",
      "learning": "zh-en",
      "missing_or_conditional": "收銀機無可認證本機圖；須取得實圖，確認是否日式及澳洲／雪梨適用性。",
      "recommended_candidates": [
        "shift-handover",
        "cash-register"
      ]
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "接手收银台",
        "zh_hant": "接手收銀台"
      },
      {
        "id": "b",
        "zh_hans": "整理储藏室",
        "zh_hant": "整理儲藏室"
      },
      {
        "id": "c",
        "zh_hans": "为客人带位",
        "zh_hant": "為客人帶位"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "接手收银台。",
    "feedback_zh_hant": "接手收銀台。",
    "id": "au-first-shift.register",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "shift-handover 只為相關詞彙，不必然是收銀交接；cash-register 無可認證本機圖，不可視為已核澳洲圖片。"
    },
    "meaning_zh_hant": "請你接手收銀",
    "media": {
      "app_test": "未進行",
      "human_listening": "未進行",
      "p1_p2_p3": "TTS 尚未產生；p3 需實際加速並疊合法情境音",
      "response": "待生成，動作不配音",
      "visual": "逐題狀態及圖鑑條件見 image_timing；場面圖尚未製作與實測"
    },
    "on_correct_internal": "聽辨完成後顯示正解與解說，再顯示 response_context，然後才要求或示範回應；繼續。",
    "on_wrong_internal": "聽辨完成後顯示正解與解說，不重試；再顯示 response_context，然後才要求或示範回應；繼續。",
    "phrasings": [
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-first-shift.register.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Can you take over the register?",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-first-shift.register.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Could you take over at the till?",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-first-shift.register.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "Can you take the register from here?",
        "voice": null
      }
    ],
    "pre_zh_hans": "你正在虚构餐厅上班。",
    "pre_zh_hant": "你正在虛構餐廳上班。",
    "response": "Sure, I’ll take over.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "同事在收银台交班。",
      "zh_hant": "同事在收銀台交班。"
    },
    "response_zh_hans": "好的，我接手。",
    "response_zh_hant": "好的，我接手。",
    "speaker": "同事",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "a97b4e0b00dead24b742d8677cd752166f75aa5ca08509f1a48412dea7a90594"
}
```
## au-first-shift.closing

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.closing.p1.mp3",
      "sha256": "abe8d0588704b0b4c4c840ba78093a5ec2c50ecf2b785e1ad873363ab8867e51",
      "transcript_verified": "Please wipe down the tables before closing.",
      "url": "/media/abe8d0588704b0b4c4c840ba78093a5ec2c50ecf2b785e1ad873363ab8867e51"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.closing.p2.mp3",
      "sha256": "046fc12e332c3eb06f1469e24b008bdd81c43e6278556a3bee80632ed8ff2e7b",
      "transcript_verified": "Before we close, wipe the tables down.",
      "url": "/media/046fc12e332c3eb06f1469e24b008bdd81c43e6278556a3bee80632ed8ff2e7b"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-v1/au-first-shift.closing.p3.mix.mp3",
      "sha256": "d66addc5a5f0a6dd81e7f815a79ae9893b4861accef6a95c3eaf168631d49ae2",
      "transcript_verified": "Can you wipe the tables before we close?",
      "url": "/media/d66addc5a5f0a6dd81e7f815a79ae9893b4861accef6a95c3eaf168631d49ae2"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.closing.response.mp3",
      "sha256": "e0cbf02a2be5f0d2479961af3518344abca6f352b909f63a324b915da14bff9a",
      "transcript_verified": "Sure, I’ll wipe them.",
      "url": "/media/e0cbf02a2be5f0d2479961af3518344abca6f352b909f63a324b915da14bff9a"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你正在虛構餐廳上班。",
  "disabled": false,
  "id": "au-first-shift.closing",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.closing.before.svg",
      "sha256": "fb6266ade2031e948766ecc2091563fa71bbe99b44b87d4524803a3382d14085",
      "url": "/media/fb6266ade2031e948766ecc2091563fa71bbe99b44b87d4524803a3382d14085"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.closing.after.svg",
      "sha256": "33f8930913571221759a559df0278cd5925b85f2d4e59e7cccbaa614b413c4b6",
      "url": "/media/33f8930913571221759a559df0278cd5925b85f2d4e59e7cccbaa614b413c4b6"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "本題無已核實候選圖片；澳洲／雪梨適用性及是否誤用日本外觀待取得實圖後確認，缺詞由圖鑑流程查重。",
      "learning": "zh-en",
      "missing_or_conditional": "",
      "recommended_candidates": []
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "打烊前擦桌子",
        "zh_hant": "打烊前擦桌子"
      },
      {
        "id": "b",
        "zh_hans": "打烊后开门",
        "zh_hant": "打烊後開門"
      },
      {
        "id": "c",
        "zh_hans": "收下顾客预约",
        "zh_hant": "收下顧客預約"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "打烊前擦桌子。",
    "feedback_zh_hant": "打烊前擦桌子。",
    "id": "au-first-shift.closing",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "不得洩答或與題目設定衝突；畫面待製作、審查與實測。"
    },
    "meaning_zh_hant": "打烊擦桌",
    "media": {
      "app_test": "未進行",
      "human_listening": "未進行",
      "p1_p2_p3": "TTS 尚未產生；p3 需實際加速並疊合法情境音",
      "response": "待生成，動作不配音",
      "visual": "逐題狀態及圖鑑條件見 image_timing；場面圖尚未製作與實測"
    },
    "on_correct_internal": "聽辨完成後顯示正解與解說，再顯示 response_context，然後才要求或示範回應；繼續。",
    "on_wrong_internal": "聽辨完成後顯示正解與解說，不重試；再顯示 response_context，然後才要求或示範回應；繼續。",
    "phrasings": [
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-first-shift.closing.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Please wipe down the tables before closing.",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-first-shift.closing.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Before we close, wipe the tables down.",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-first-shift.closing.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "Can you wipe the tables before we close?",
        "voice": null
      }
    ],
    "pre_zh_hans": "你正在虚构餐厅上班。",
    "pre_zh_hant": "你正在虛構餐廳上班。",
    "response": "Sure, I’ll wipe them.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "餐厅即将打烊，经理指定最后工作。",
      "zh_hant": "餐廳即將打烊，經理指定最後工作。"
    },
    "response_zh_hans": "好，我会擦桌子。",
    "response_zh_hant": "好，我會擦桌子。",
    "speaker": "經理",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "18b26dc5422e99ce46f7dd7526da623537568277dda7d80e1504088ecbd10200"
}
```
## au-first-shift.help

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.help.p1.mp3",
      "sha256": "b700804afa9c64987540b990a28881e35cb6b91789fbf93907f6a59981c1f754",
      "transcript_verified": "If you need help, give me a shout.",
      "url": "/media/b700804afa9c64987540b990a28881e35cb6b91789fbf93907f6a59981c1f754"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.help.p2.mp3",
      "sha256": "0fbfcfaab2b74bde5cc620bf36c06d4152629290a8e92655d5e5245f317657bd",
      "transcript_verified": "Call out to me if you need a hand.",
      "url": "/media/0fbfcfaab2b74bde5cc620bf36c06d4152629290a8e92655d5e5245f317657bd"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-v1/au-first-shift.help.p3.mix.mp3",
      "sha256": "8637c75dd035dfe6ce21a65a64fe6e36140b945163d78992e26f85f97055e5e7",
      "transcript_verified": "If you need a hand, just let me know.",
      "url": "/media/8637c75dd035dfe6ce21a65a64fe6e36140b945163d78992e26f85f97055e5e7"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.help.response.mp3",
      "sha256": "d0025f04fbee1c04dffe6fe30bd84c331f5c2f1ade463e02e97bc8edb8ff6364",
      "transcript_verified": "Thanks, I will.",
      "url": "/media/d0025f04fbee1c04dffe6fe30bd84c331f5c2f1ade463e02e97bc8edb8ff6364"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你正在虛構餐廳上班。",
  "disabled": false,
  "id": "au-first-shift.help",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.help.before.svg",
      "sha256": "45f912401f6eb7cc263e961a6380363332a383b5a47742ebfa811a55014abd45",
      "url": "/media/45f912401f6eb7cc263e961a6380363332a383b5a47742ebfa811a55014abd45"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.help.after.svg",
      "sha256": "3b8d95123a7e90f39b6907ebd8896f533b0c9a358315a6cf3da07cd6de56e4be",
      "url": "/media/3b8d95123a7e90f39b6907ebd8896f533b0c9a358315a6cf3da07cd6de56e4be"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "本題無已核實候選圖片；澳洲／雪梨適用性及是否誤用日本外觀待取得實圖後確認，缺詞由圖鑑流程查重。",
      "learning": "zh-en",
      "missing_or_conditional": "",
      "recommended_candidates": []
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "需要帮忙就告诉同事",
        "zh_hant": "需要幫忙就告訴同事"
      },
      {
        "id": "b",
        "zh_hans": "不可以请同事帮忙",
        "zh_hant": "不可以請同事幫忙"
      },
      {
        "id": "c",
        "zh_hans": "请同事现在离开",
        "zh_hant": "請同事現在離開"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "需要帮忙就告诉同事。",
    "feedback_zh_hant": "需要幫忙就告訴同事。",
    "id": "au-first-shift.help",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "不得洩答或與題目設定衝突；畫面待製作、審查與實測。"
    },
    "meaning_zh_hant": "需要協助時叫同事",
    "media": {
      "app_test": "未進行",
      "human_listening": "未進行",
      "p1_p2_p3": "TTS 尚未產生；p3 需實際加速並疊合法情境音",
      "response": "待生成，動作不配音",
      "visual": "逐題狀態及圖鑑條件見 image_timing；場面圖尚未製作與實測"
    },
    "on_correct_internal": "聽辨完成後顯示正解與解說，再顯示 response_context，然後才要求或示範回應；繼續。",
    "on_wrong_internal": "聽辨完成後顯示正解與解說，不重試；再顯示 response_context，然後才要求或示範回應；繼續。",
    "phrasings": [
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-first-shift.help.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "If you need help, give me a shout.",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-first-shift.help.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Call out to me if you need a hand.",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-first-shift.help.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "If you need a hand, just let me know.",
        "voice": null
      }
    ],
    "pre_zh_hans": "你正在虚构餐厅上班。",
    "pre_zh_hant": "你正在虛構餐廳上班。",
    "response": "Thanks, I will.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "同事介绍求助方式。",
      "zh_hant": "同事介紹求助方式。"
    },
    "response_zh_hans": "谢谢，我会的。",
    "response_zh_hant": "謝謝，我會的。",
    "speaker": "同事",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "48589871292ad42a8ee8b4f120893d414e608da35208dff35daa8233e0d91809"
}
```

## 澳洲日文字幕：已採用版本限定

使用者原始匯出之日文文字 accept，僅限下列題 ID、來源版本、音軌索引或畫面版；收件 SHA `81e2b37945974570040793cc14b6729e97b0aa06df9963daeb763bde0debe4ba`。不得自動移轉到其他題版或較新實景；原候選的待審標籤由此同版收件覆蓋，其餘權利、母語、時序與 App 不因此通過。畫面文字先維持答後及時序封鎖；未核對音訊播放，既有免重聽保持原範圍。

```json
[
  {
    "question_id": "au-first-shift.clock-in",
    "source_version": "52f339c75c5f88be2812d4f36eff6979e8dfe1b48ae105a86ee7760cd5ebbd42",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Tap Clock in on the app when you start.",
    "ja_accepted": "勤務を始めるときに、アプリの「Clock in」をタップしてください。",
    "source_pointer": "/4/scenes/2/questions/0/review_text/phrasings/0",
    "audio_sha256": "0f4d467bafa67e617c42624acd03ec0952924b6b8cfa726ad4d5830ecf5e62c0",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-first-shift.clock-in",
    "source_version": "52f339c75c5f88be2812d4f36eff6979e8dfe1b48ae105a86ee7760cd5ebbd42",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Use the app to clock in at the start of your shift.",
    "ja_accepted": "勤務開始時にアプリで出勤を記録してください。",
    "source_pointer": "/4/scenes/2/questions/0/review_text/phrasings/1",
    "audio_sha256": "133b90a88d107bd54016f2a2537d62d871008d3002fe0ca5a77ef0b7a6f5c307",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-first-shift.clock-in",
    "source_version": "52f339c75c5f88be2812d4f36eff6979e8dfe1b48ae105a86ee7760cd5ebbd42",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "At the start, tap Clock in on the app.",
    "ja_accepted": "勤務開始時にアプリの「Clock in」をタップしてください。",
    "source_pointer": "/4/scenes/2/questions/0/review_text/phrasings/2",
    "audio_sha256": "18ab9f0789fac2e4a245b88457fcec0aedf383d53f4a0f82f05a99d5b1b5dd55",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-first-shift.roster",
    "source_version": "d88f2e47c829fe0c4f1d18968bc83451b64cbb11fbb9e923ffab115a92507859",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "The roster is in the app.",
    "ja_accepted": "勤務表はアプリにあります。",
    "source_pointer": "/4/scenes/2/questions/1/review_text/phrasings/0",
    "audio_sha256": "938a59e6c4b06e721154d6dfbdb6de17d01822413c20a4260b55297a6f74fc13",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-first-shift.roster",
    "source_version": "d88f2e47c829fe0c4f1d18968bc83451b64cbb11fbb9e923ffab115a92507859",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "You can find the roster in the app.",
    "ja_accepted": "勤務表はアプリで確認できます。",
    "source_pointer": "/4/scenes/2/questions/1/review_text/phrasings/1",
    "audio_sha256": "6249fea51874a5583a8652a77f9474ffdd3472e9a0e76dcfeab48d18a3c5b4fa",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-first-shift.roster",
    "source_version": "d88f2e47c829fe0c4f1d18968bc83451b64cbb11fbb9e923ffab115a92507859",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Check the app for the roster.",
    "ja_accepted": "勤務表はアプリで確認してください。",
    "source_pointer": "/4/scenes/2/questions/1/review_text/phrasings/2",
    "audio_sha256": "1f3e69d9433a28843cf39dd22d619974a69cfaefbc8bd6db2b5210c0d20f58a2",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-first-shift.roster",
    "source_version": "d88f2e47c829fe0c4f1d18968bc83451b64cbb11fbb9e923ffab115a92507859",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "I’ll check the app.",
    "ja_accepted": "アプリを確認します。",
    "source_pointer": "/4/scenes/2/questions/1/review_text/response",
    "audio_sha256": "aaecdcb80803402dc0bd07ece83264b4d26dc2396d954a73a05b241870454220",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-first-shift.break",
    "source_version": "72d23337d629f58f90df76deb4c0c609abab957ace7234cd99d10b777223bda1",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "You have a thirty-minute break today.",
    "ja_accepted": "今日は30分の休憩があります。",
    "source_pointer": "/4/scenes/2/questions/2/review_text/phrasings/0",
    "audio_sha256": "b3bdc5f027fb6047b4ee3f35192f13038e80522c427c1821341ede50d5524778",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-first-shift.break",
    "source_version": "72d23337d629f58f90df76deb4c0c609abab957ace7234cd99d10b777223bda1",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Your break today is thirty minutes.",
    "ja_accepted": "今日の休憩は30分です。",
    "source_pointer": "/4/scenes/2/questions/2/review_text/phrasings/1",
    "audio_sha256": "80188284b49951060783f64dd848a508a1adbb2bbc68956bfce76e58d3c75c43",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-first-shift.break",
    "source_version": "72d23337d629f58f90df76deb4c0c609abab957ace7234cd99d10b777223bda1",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "You get thirty minutes for your break today.",
    "ja_accepted": "今日の休憩は30分です。",
    "source_pointer": "/4/scenes/2/questions/2/review_text/phrasings/2",
    "audio_sha256": "90722dabd2e2d316c1ab7135f4f9c57990edd558c56d28b6c3b4d848d3b58dde",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-first-shift.break",
    "source_version": "72d23337d629f58f90df76deb4c0c609abab957ace7234cd99d10b777223bda1",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Thirty minutes.",
    "ja_accepted": "30分ですね。",
    "source_pointer": "/4/scenes/2/questions/2/review_text/response",
    "audio_sha256": "13b87d4d463017ddcc23dff6068927ee2c46e49b055cc03f9c8d8565aa9d34df",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-first-shift.register",
    "source_version": "a97b4e0b00dead24b742d8677cd752166f75aa5ca08509f1a48412dea7a90594",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Can you take over the register?",
    "ja_accepted": "レジを代わってもらえますか。",
    "source_pointer": "/4/scenes/2/questions/3/review_text/phrasings/0",
    "audio_sha256": "c81df93459beb86da9a0b14138373a1293fdb4251135442ede5ecc1a05bf845c",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-first-shift.register",
    "source_version": "a97b4e0b00dead24b742d8677cd752166f75aa5ca08509f1a48412dea7a90594",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Could you take over at the till?",
    "ja_accepted": "レジを代わってもらえますか。",
    "source_pointer": "/4/scenes/2/questions/3/review_text/phrasings/1",
    "audio_sha256": "6145774420e60db4899bcf4ac204178f46e9c6a0018bc1ebffd3fc2a24aeecb0",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-first-shift.register",
    "source_version": "a97b4e0b00dead24b742d8677cd752166f75aa5ca08509f1a48412dea7a90594",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Can you take the register from here?",
    "ja_accepted": "ここからレジを代わってもらえますか。",
    "source_pointer": "/4/scenes/2/questions/3/review_text/phrasings/2",
    "audio_sha256": "2ee6565f1d9e411b90e72bd888918448792ece1c6ea20279d127e48303a300f9",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-first-shift.register",
    "source_version": "a97b4e0b00dead24b742d8677cd752166f75aa5ca08509f1a48412dea7a90594",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Sure, I’ll take over.",
    "ja_accepted": "はい、代わります。",
    "source_pointer": "/4/scenes/2/questions/3/review_text/response",
    "audio_sha256": "ec8195c1ecbbe695622813e5da011b8853d5a2e5bf1249ecbc4ac371532f8bbe",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-first-shift.closing",
    "source_version": "18b26dc5422e99ce46f7dd7526da623537568277dda7d80e1504088ecbd10200",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Please wipe down the tables before closing.",
    "ja_accepted": "閉店前にテーブルを拭いてください。",
    "source_pointer": "/4/scenes/2/questions/4/review_text/phrasings/0",
    "audio_sha256": "abe8d0588704b0b4c4c840ba78093a5ec2c50ecf2b785e1ad873363ab8867e51",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-first-shift.closing",
    "source_version": "18b26dc5422e99ce46f7dd7526da623537568277dda7d80e1504088ecbd10200",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Before we close, wipe the tables down.",
    "ja_accepted": "閉店前にテーブルを拭いてください。",
    "source_pointer": "/4/scenes/2/questions/4/review_text/phrasings/1",
    "audio_sha256": "046fc12e332c3eb06f1469e24b008bdd81c43e6278556a3bee80632ed8ff2e7b",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-first-shift.closing",
    "source_version": "18b26dc5422e99ce46f7dd7526da623537568277dda7d80e1504088ecbd10200",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Can you wipe the tables before we close?",
    "ja_accepted": "閉店前にテーブルを拭いてもらえますか。",
    "source_pointer": "/4/scenes/2/questions/4/review_text/phrasings/2",
    "audio_sha256": "d66addc5a5f0a6dd81e7f815a79ae9893b4861accef6a95c3eaf168631d49ae2",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-first-shift.closing",
    "source_version": "18b26dc5422e99ce46f7dd7526da623537568277dda7d80e1504088ecbd10200",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Sure, I’ll wipe them.",
    "ja_accepted": "はい、拭きます。",
    "source_pointer": "/4/scenes/2/questions/4/review_text/response",
    "audio_sha256": "e0cbf02a2be5f0d2479961af3518344abca6f352b909f63a324b915da14bff9a",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-first-shift.help",
    "source_version": "48589871292ad42a8ee8b4f120893d414e608da35208dff35daa8233e0d91809",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "If you need help, give me a shout.",
    "ja_accepted": "手伝いが必要なら声をかけてください。",
    "source_pointer": "/4/scenes/2/questions/5/review_text/phrasings/0",
    "audio_sha256": "b700804afa9c64987540b990a28881e35cb6b91789fbf93907f6a59981c1f754",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-first-shift.help",
    "source_version": "48589871292ad42a8ee8b4f120893d414e608da35208dff35daa8233e0d91809",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Call out to me if you need a hand.",
    "ja_accepted": "手伝いが必要なら声をかけてください。",
    "source_pointer": "/4/scenes/2/questions/5/review_text/phrasings/1",
    "audio_sha256": "0fbfcfaab2b74bde5cc620bf36c06d4152629290a8e92655d5e5245f317657bd",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-first-shift.help",
    "source_version": "48589871292ad42a8ee8b4f120893d414e608da35208dff35daa8233e0d91809",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "If you need a hand, just let me know.",
    "ja_accepted": "手伝いが必要なら知らせてください。",
    "source_pointer": "/4/scenes/2/questions/5/review_text/phrasings/2",
    "audio_sha256": "8637c75dd035dfe6ce21a65a64fe6e36140b945163d78992e26f85f97055e5e7",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-first-shift.help",
    "source_version": "48589871292ad42a8ee8b4f120893d414e608da35208dff35daa8233e0d91809",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Thanks, I will.",
    "ja_accepted": "ありがとうございます。そうします。",
    "source_pointer": "/4/scenes/2/questions/5/review_text/response",
    "audio_sha256": "d0025f04fbee1c04dffe6fe30bd84c331f5c2f1ade463e02e97bc8edb8ff6364",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-first-shift-subtitle-review-v1.json",
    "review_sha256": "9d025aa1ef66eff59057e8332b63909060ce8705396a863b79915f6cd8df072f",
    "candidate_sha256": "9226891ddf3a9a9818b441685b6ca77ebdd2f8297b97f39bb10ccdf9ddb76eeb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  }
]
```

## 歷次實景逐題收件（各版限定）

以下為原始用戶匯出之逐題接受記錄，限定頁面與版本；不代表逐語、逐畫面互動、音訊或 App 已驗，圖片未複製，不能推定已整合。新舊版本不互相覆蓋，較新海灘及超市採用另見上文；需對應每版素材與後續決定再整合。

```json
[
  {
    "question_id": "au-first-shift.clock-in",
    "source_version": "52f339c75c5f88be2812d4f36eff6979e8dfe1b48ae105a86ee7760cd5ebbd42",
    "review_version_sha256": "68d481188f3c67eded724942dd563b35463f97c4e618bda419c2af2c627b2ee9",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-first-shift-realistic-v2-review.json",
    "original_sha256": "7d23e105a3981d30d023da0b739c6fda6902a75b1381ba49764a612ccc3da1f3",
    "page": "au-first-shift-realistic-v2-2026-12-04",
    "page_data_sha256": "622dbef30421f5170e2ff2189f2f5f932da0b239608a30da35c8abf189b97f89",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-first-shift.roster",
    "source_version": "d88f2e47c829fe0c4f1d18968bc83451b64cbb11fbb9e923ffab115a92507859",
    "review_version_sha256": "a895ee956e1886c03d11da22f0f821d2e233e3c752dcf1f59022bb6292a276dc",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-first-shift-realistic-v2-review.json",
    "original_sha256": "7d23e105a3981d30d023da0b739c6fda6902a75b1381ba49764a612ccc3da1f3",
    "page": "au-first-shift-realistic-v2-2026-12-04",
    "page_data_sha256": "622dbef30421f5170e2ff2189f2f5f932da0b239608a30da35c8abf189b97f89",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-first-shift.break",
    "source_version": "72d23337d629f58f90df76deb4c0c609abab957ace7234cd99d10b777223bda1",
    "review_version_sha256": "aa4300284d3388b3e534427ffd1524eb09db2c54c4de11a718cb4d3e0f429151",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-first-shift-realistic-v2-review.json",
    "original_sha256": "7d23e105a3981d30d023da0b739c6fda6902a75b1381ba49764a612ccc3da1f3",
    "page": "au-first-shift-realistic-v2-2026-12-04",
    "page_data_sha256": "622dbef30421f5170e2ff2189f2f5f932da0b239608a30da35c8abf189b97f89",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-first-shift.register",
    "source_version": "a97b4e0b00dead24b742d8677cd752166f75aa5ca08509f1a48412dea7a90594",
    "review_version_sha256": "3148a59713f19ccf612b40adf0d810a5bcf9f5f497e977e538b314d474a53920",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-first-shift-realistic-v2-review.json",
    "original_sha256": "7d23e105a3981d30d023da0b739c6fda6902a75b1381ba49764a612ccc3da1f3",
    "page": "au-first-shift-realistic-v2-2026-12-04",
    "page_data_sha256": "622dbef30421f5170e2ff2189f2f5f932da0b239608a30da35c8abf189b97f89",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-first-shift.closing",
    "source_version": "18b26dc5422e99ce46f7dd7526da623537568277dda7d80e1504088ecbd10200",
    "review_version_sha256": "7de4282a8a7c34924d7b01b50f7a2f21f94a1ae2884016f9a9ef958cb38bc3ea",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-first-shift-realistic-v2-review.json",
    "original_sha256": "7d23e105a3981d30d023da0b739c6fda6902a75b1381ba49764a612ccc3da1f3",
    "page": "au-first-shift-realistic-v2-2026-12-04",
    "page_data_sha256": "622dbef30421f5170e2ff2189f2f5f932da0b239608a30da35c8abf189b97f89",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-first-shift.help",
    "source_version": "48589871292ad42a8ee8b4f120893d414e608da35208dff35daa8233e0d91809",
    "review_version_sha256": "485e9f9d96e965c6f208a8577bd64bf9f5cc6b8efe59bcefae82456ab8b475c8",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-first-shift-realistic-v2-review.json",
    "original_sha256": "7d23e105a3981d30d023da0b739c6fda6902a75b1381ba49764a612ccc3da1f3",
    "page": "au-first-shift-realistic-v2-2026-12-04",
    "page_data_sha256": "622dbef30421f5170e2ff2189f2f5f932da0b239608a30da35c8abf189b97f89",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  }
]
```

## 已採用無音日文文字（時序仍封鎖）

原始使用者匯出 SHA `fb290f9c82e0c93465d884ffa8f2240e1b2e60bd116a4a1b79d1de6ad9f2ccf5`，文字來源 SHA `6594616a3194eca57b724434f59e3420a930a5935b9408804fc60e2d6bd7ca20`；僅下列版次日文文字採用，不證畫面或操作已採用，原有 answer/timing 封鎖維持。

```json
[
  {
    "source": {
      "id": "clock-in-action",
      "question_id": "au-first-shift.clock-in",
      "variant_index": 3,
      "source_version": "52f339c75c5f88be2812d4f36eff6979e8dfe1b48ae105a86ee7760cd5ebbd42",
      "source_pointer": "/4/scenes/2/questions/0/review_text/response",
      "source_text": "點選 Clock in",
      "ja_candidate": "「Clock in」をタップ",
      "source_kind": "action_text_no_audio",
      "timing": "blocked_until_interaction_timing_and_screen_version_verified",
      "candidate_sha256": "f163680d9638173bde779788077eeca64a39277d3dd509a311f2a91a9fe4f4b3"
    },
    "receipt": {
      "id": "clock-in-action",
      "question_id": "au-first-shift.clock-in",
      "variant_index": 3,
      "source_kind": "action_text_no_audio",
      "source_version": "52f339c75c5f88be2812d4f36eff6979e8dfe1b48ae105a86ee7760cd5ebbd42",
      "candidate_sha256": "f163680d9638173bde779788077eeca64a39277d3dd509a311f2a91a9fe4f4b3",
      "timing": "blocked_until_interaction_timing_and_screen_version_verified",
      "status": "accept",
      "note": ""
    }
  }
]
```

## 12/03 同版題級原始收件

逐題固定來源、版本、原始匯出及同版狀態；原件 SHA `a712c6d8bfa5a8ce15126dc15db92fc8657193b2a502d2c41eb5cf0d824101c5`、清冊 SHA `6c566afc5df7f5835ad77f1e94d08185a4f93f83109efb5a6eb2ebb0cb19332f`、8766 快照 SHA `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。可採用僅限原題級及該版，未記逐語檢視；僅舊版表示此快照未見同版收件，不代表未審或拒絕。較新收件可覆蓋此歷史狀態，不能倒退套用；引用媒體雜湊不等於新增音訊採用或可重用權利。

```json
[
  {
    "question_id": "au-first-shift.clock-in",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v7.json",
    "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
    "version_sha256": "52f339c75c5f88be2812d4f36eff6979e8dfe1b48ae105a86ee7760cd5ebbd42",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-first-shift.clock-in",
        "version_sha256": "52f339c75c5f88be2812d4f36eff6979e8dfe1b48ae105a86ee7760cd5ebbd42",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:27:11.010Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "1",
        "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.clock-in.p1.mp3",
        "sha256": "0f4d467bafa67e617c42624acd03ec0952924b6b8cfa726ad4d5830ecf5e62c0",
        "actual_sha256": "0f4d467bafa67e617c42624acd03ec0952924b6b8cfa726ad4d5830ecf5e62c0",
        "match": true
      },
      {
        "kind": "audio",
        "label": "2",
        "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.clock-in.p2.mp3",
        "sha256": "133b90a88d107bd54016f2a2537d62d871008d3002fe0ca5a77ef0b7a6f5c307",
        "actual_sha256": "133b90a88d107bd54016f2a2537d62d871008d3002fe0ca5a77ef0b7a6f5c307",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix",
        "path": "scenes-au-wh-01/ambient-mix-v1/au-first-shift.clock-in.p3.mix.mp3",
        "sha256": "18ab9f0789fac2e4a245b88457fcec0aedf383d53f4a0f82f05a99d5b1b5dd55",
        "actual_sha256": "18ab9f0789fac2e4a245b88457fcec0aedf383d53f4a0f82f05a99d5b1b5dd55",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.clock-in.before.svg",
        "sha256": "2295c939758d6cd16513b7bd71a52da3f786f264835f365108aa700cd7e529bc",
        "actual_sha256": "2295c939758d6cd16513b7bd71a52da3f786f264835f365108aa700cd7e529bc",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.clock-in.after.svg",
        "sha256": "b51e83edb4e0c03f92f402f73c87fd3c191f55264194708c89ef4220e8024a7b",
        "actual_sha256": "b51e83edb4e0c03f92f402f73c87fd3c191f55264194708c89ef4220e8024a7b",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-first-shift.roster",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v7.json",
    "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
    "version_sha256": "d88f2e47c829fe0c4f1d18968bc83451b64cbb11fbb9e923ffab115a92507859",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-first-shift.roster",
        "version_sha256": "d88f2e47c829fe0c4f1d18968bc83451b64cbb11fbb9e923ffab115a92507859",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:27:31.576Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "1",
        "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.roster.p1.mp3",
        "sha256": "938a59e6c4b06e721154d6dfbdb6de17d01822413c20a4260b55297a6f74fc13",
        "actual_sha256": "938a59e6c4b06e721154d6dfbdb6de17d01822413c20a4260b55297a6f74fc13",
        "match": true
      },
      {
        "kind": "audio",
        "label": "2",
        "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.roster.p2.mp3",
        "sha256": "6249fea51874a5583a8652a77f9474ffdd3472e9a0e76dcfeab48d18a3c5b4fa",
        "actual_sha256": "6249fea51874a5583a8652a77f9474ffdd3472e9a0e76dcfeab48d18a3c5b4fa",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix",
        "path": "scenes-au-wh-01/ambient-mix-v1/au-first-shift.roster.p3.mix.mp3",
        "sha256": "1f3e69d9433a28843cf39dd22d619974a69cfaefbc8bd6db2b5210c0d20f58a2",
        "actual_sha256": "1f3e69d9433a28843cf39dd22d619974a69cfaefbc8bd6db2b5210c0d20f58a2",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.roster.response.mp3",
        "sha256": "aaecdcb80803402dc0bd07ece83264b4d26dc2396d954a73a05b241870454220",
        "actual_sha256": "aaecdcb80803402dc0bd07ece83264b4d26dc2396d954a73a05b241870454220",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.roster.before.svg",
        "sha256": "880951391ea7cedaed20746415f9b6fd23fc558b894500f439f59c70cb2254f1",
        "actual_sha256": "880951391ea7cedaed20746415f9b6fd23fc558b894500f439f59c70cb2254f1",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.roster.after.svg",
        "sha256": "0b09d94b89318e9c6fbab76936fd5fd1b18b5e264bf16bb77c67d07b96be9c1c",
        "actual_sha256": "0b09d94b89318e9c6fbab76936fd5fd1b18b5e264bf16bb77c67d07b96be9c1c",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-first-shift.break",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v7.json",
    "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
    "version_sha256": "72d23337d629f58f90df76deb4c0c609abab957ace7234cd99d10b777223bda1",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-first-shift.break",
        "version_sha256": "72d23337d629f58f90df76deb4c0c609abab957ace7234cd99d10b777223bda1",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:27:44.125Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "1",
        "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.break.p1.mp3",
        "sha256": "b3bdc5f027fb6047b4ee3f35192f13038e80522c427c1821341ede50d5524778",
        "actual_sha256": "b3bdc5f027fb6047b4ee3f35192f13038e80522c427c1821341ede50d5524778",
        "match": true
      },
      {
        "kind": "audio",
        "label": "2",
        "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.break.p2.mp3",
        "sha256": "80188284b49951060783f64dd848a508a1adbb2bbc68956bfce76e58d3c75c43",
        "actual_sha256": "80188284b49951060783f64dd848a508a1adbb2bbc68956bfce76e58d3c75c43",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix",
        "path": "scenes-au-wh-01/ambient-mix-v1/au-first-shift.break.p3.mix.mp3",
        "sha256": "90722dabd2e2d316c1ab7135f4f9c57990edd558c56d28b6c3b4d848d3b58dde",
        "actual_sha256": "90722dabd2e2d316c1ab7135f4f9c57990edd558c56d28b6c3b4d848d3b58dde",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.break.response.mp3",
        "sha256": "13b87d4d463017ddcc23dff6068927ee2c46e49b055cc03f9c8d8565aa9d34df",
        "actual_sha256": "13b87d4d463017ddcc23dff6068927ee2c46e49b055cc03f9c8d8565aa9d34df",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.break.before.svg",
        "sha256": "fb6266ade2031e948766ecc2091563fa71bbe99b44b87d4524803a3382d14085",
        "actual_sha256": "fb6266ade2031e948766ecc2091563fa71bbe99b44b87d4524803a3382d14085",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.break.after.svg",
        "sha256": "c6912056ff70a9994f71f359c1b2c8657f580ee840dd0fbcdb5f0786922d3194",
        "actual_sha256": "c6912056ff70a9994f71f359c1b2c8657f580ee840dd0fbcdb5f0786922d3194",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-first-shift.register",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v7.json",
    "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
    "version_sha256": "a97b4e0b00dead24b742d8677cd752166f75aa5ca08509f1a48412dea7a90594",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-first-shift.register",
        "version_sha256": "a97b4e0b00dead24b742d8677cd752166f75aa5ca08509f1a48412dea7a90594",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:28:00.841Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "1",
        "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.register.p1.mp3",
        "sha256": "c81df93459beb86da9a0b14138373a1293fdb4251135442ede5ecc1a05bf845c",
        "actual_sha256": "c81df93459beb86da9a0b14138373a1293fdb4251135442ede5ecc1a05bf845c",
        "match": true
      },
      {
        "kind": "audio",
        "label": "2",
        "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.register.p2.mp3",
        "sha256": "6145774420e60db4899bcf4ac204178f46e9c6a0018bc1ebffd3fc2a24aeecb0",
        "actual_sha256": "6145774420e60db4899bcf4ac204178f46e9c6a0018bc1ebffd3fc2a24aeecb0",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix",
        "path": "scenes-au-wh-01/ambient-mix-v1/au-first-shift.register.p3.mix.mp3",
        "sha256": "2ee6565f1d9e411b90e72bd888918448792ece1c6ea20279d127e48303a300f9",
        "actual_sha256": "2ee6565f1d9e411b90e72bd888918448792ece1c6ea20279d127e48303a300f9",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.register.response.mp3",
        "sha256": "ec8195c1ecbbe695622813e5da011b8853d5a2e5bf1249ecbc4ac371532f8bbe",
        "actual_sha256": "ec8195c1ecbbe695622813e5da011b8853d5a2e5bf1249ecbc4ac371532f8bbe",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.register.before.svg",
        "sha256": "45f912401f6eb7cc263e961a6380363332a383b5a47742ebfa811a55014abd45",
        "actual_sha256": "45f912401f6eb7cc263e961a6380363332a383b5a47742ebfa811a55014abd45",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.register.after.svg",
        "sha256": "cde5d6eeabbf57ee17d814206e5157b56fdfe8ed6f9e8a03c31bab00cbbcc45b",
        "actual_sha256": "cde5d6eeabbf57ee17d814206e5157b56fdfe8ed6f9e8a03c31bab00cbbcc45b",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-first-shift.closing",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v7.json",
    "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
    "version_sha256": "18b26dc5422e99ce46f7dd7526da623537568277dda7d80e1504088ecbd10200",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-first-shift.closing",
        "version_sha256": "18b26dc5422e99ce46f7dd7526da623537568277dda7d80e1504088ecbd10200",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:28:16.258Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "1",
        "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.closing.p1.mp3",
        "sha256": "abe8d0588704b0b4c4c840ba78093a5ec2c50ecf2b785e1ad873363ab8867e51",
        "actual_sha256": "abe8d0588704b0b4c4c840ba78093a5ec2c50ecf2b785e1ad873363ab8867e51",
        "match": true
      },
      {
        "kind": "audio",
        "label": "2",
        "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.closing.p2.mp3",
        "sha256": "046fc12e332c3eb06f1469e24b008bdd81c43e6278556a3bee80632ed8ff2e7b",
        "actual_sha256": "046fc12e332c3eb06f1469e24b008bdd81c43e6278556a3bee80632ed8ff2e7b",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix",
        "path": "scenes-au-wh-01/ambient-mix-v1/au-first-shift.closing.p3.mix.mp3",
        "sha256": "d66addc5a5f0a6dd81e7f815a79ae9893b4861accef6a95c3eaf168631d49ae2",
        "actual_sha256": "d66addc5a5f0a6dd81e7f815a79ae9893b4861accef6a95c3eaf168631d49ae2",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.closing.response.mp3",
        "sha256": "e0cbf02a2be5f0d2479961af3518344abca6f352b909f63a324b915da14bff9a",
        "actual_sha256": "e0cbf02a2be5f0d2479961af3518344abca6f352b909f63a324b915da14bff9a",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.closing.before.svg",
        "sha256": "fb6266ade2031e948766ecc2091563fa71bbe99b44b87d4524803a3382d14085",
        "actual_sha256": "fb6266ade2031e948766ecc2091563fa71bbe99b44b87d4524803a3382d14085",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.closing.after.svg",
        "sha256": "33f8930913571221759a559df0278cd5925b85f2d4e59e7cccbaa614b413c4b6",
        "actual_sha256": "33f8930913571221759a559df0278cd5925b85f2d4e59e7cccbaa614b413c4b6",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-first-shift.help",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v7.json",
    "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
    "version_sha256": "48589871292ad42a8ee8b4f120893d414e608da35208dff35daa8233e0d91809",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-first-shift.help",
        "version_sha256": "48589871292ad42a8ee8b4f120893d414e608da35208dff35daa8233e0d91809",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:28:30.040Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "1",
        "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.help.p1.mp3",
        "sha256": "b700804afa9c64987540b990a28881e35cb6b91789fbf93907f6a59981c1f754",
        "actual_sha256": "b700804afa9c64987540b990a28881e35cb6b91789fbf93907f6a59981c1f754",
        "match": true
      },
      {
        "kind": "audio",
        "label": "2",
        "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.help.p2.mp3",
        "sha256": "0fbfcfaab2b74bde5cc620bf36c06d4152629290a8e92655d5e5245f317657bd",
        "actual_sha256": "0fbfcfaab2b74bde5cc620bf36c06d4152629290a8e92655d5e5245f317657bd",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix",
        "path": "scenes-au-wh-01/ambient-mix-v1/au-first-shift.help.p3.mix.mp3",
        "sha256": "8637c75dd035dfe6ce21a65a64fe6e36140b945163d78992e26f85f97055e5e7",
        "actual_sha256": "8637c75dd035dfe6ce21a65a64fe6e36140b945163d78992e26f85f97055e5e7",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-wh-01/audio-dry-v1/au-first-shift.help.response.mp3",
        "sha256": "d0025f04fbee1c04dffe6fe30bd84c331f5c2f1ade463e02e97bc8edb8ff6364",
        "actual_sha256": "d0025f04fbee1c04dffe6fe30bd84c331f5c2f1ade463e02e97bc8edb8ff6364",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.help.before.svg",
        "sha256": "45f912401f6eb7cc263e961a6380363332a383b5a47742ebfa811a55014abd45",
        "actual_sha256": "45f912401f6eb7cc263e961a6380363332a383b5a47742ebfa811a55014abd45",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-first-shift.help.after.svg",
        "sha256": "3b8d95123a7e90f39b6907ebd8896f533b0c9a358315a6cf3da07cd6de56e4be",
        "actual_sha256": "3b8d95123a7e90f39b6907ebd8896f533b0c9a358315a6cf3da07cd6de56e4be",
        "match": true
      }
    ]
  }
]
```
