# 飯店房務（店員） — au-hotel-housekeeping-shift

**舊版固定來源，非可發布定稿。** 客群：澳洲打工；來源 `source-8766-snapshot.json` SHA-256 `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。下列原始欄位完整照錄，包含題前、問法、選項／回應及媒體引用，正選僅以來源可證資料為準；來源若未明示則不得推斷。題前和答後不可互換；視覺、語音、音床、權利、詞條及 App 時序均待核。後續決定高於本基底；逐題未對齊的新決定與待決問題必須合併後才能交付。

## au-hotel-housekeeping-shift.checkout-first

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.checkout-first.p1.mp3",
      "sha256": "2e48c12283dd569cd61ec291fab495f471b60f921090c6f7ea4985797c3e7137",
      "transcript_verified": "Please clean the check-out rooms on level three first.",
      "url": "/media/2e48c12283dd569cd61ec291fab495f471b60f921090c6f7ea4985797c3e7137"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.checkout-first.p2.mp3",
      "sha256": "ab83e3edff0df6e7d83487f8f17179fdd7f4a141f706eac6ab133c15b8cefe54",
      "transcript_verified": "Start with the check-out rooms on level three.",
      "url": "/media/ab83e3edff0df6e7d83487f8f17179fdd7f4a141f706eac6ab133c15b8cefe54"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-v1/au-hotel-housekeeping-shift.checkout-first.p3.mix.mp3",
      "sha256": "6743094eb0c8be986d7973e6c3c5a983b958474e36003cc80ddad2996bab3f50",
      "transcript_verified": "Do the level-three check-out rooms first, please.",
      "url": "/media/6743094eb0c8be986d7973e6c3c5a983b958474e36003cc80ddad2996bab3f50"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.checkout-first.response.mp3",
      "sha256": "7f4294dfe1d08379bf76df2cdf3e78eac39022d5b8c5f13206feb1cbbf3409e4",
      "transcript_verified": "I’ll start on level three.",
      "url": "/media/7f4294dfe1d08379bf76df2cdf3e78eac39022d5b8c5f13206feb1cbbf3409e4"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你在虛構飯店擔任房務員。",
  "disabled": false,
  "id": "au-hotel-housekeeping-shift.checkout-first",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.checkout-first.before.svg",
      "sha256": "c2ea77252488408e3754a011cdf2155e5c2af0c638ee88851ed6ab5f1fb5d11b",
      "url": "/media/c2ea77252488408e3754a011cdf2155e5c2af0c638ee88851ed6ab5f1fb5d11b"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.checkout-first.after.svg",
      "sha256": "164f94c9f9a70cc2cdae37220a7c30ff49666f15c71dd25b383377d67db6b597",
      "url": "/media/164f94c9f9a70cc2cdae37220a7c30ff49666f15c71dd25b383377d67db6b597"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "本題無已核實候選圖片；澳洲／雪梨適用性及是否誤用日本外觀待取得實圖後確認，缺詞由圖鑑流程查重。",
      "learning": "zh-en",
      "missing_or_conditional": "checkout room 和樓層概念待圖鑑查重。",
      "recommended_candidates": []
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "先打扫三楼退房房间",
        "zh_hant": "先打掃三樓退房房間"
      },
      {
        "id": "b",
        "zh_hans": "先打扫三楼续住房间",
        "zh_hant": "先打掃三樓續住房間"
      },
      {
        "id": "c",
        "zh_hans": "先打扫四楼退房房间",
        "zh_hant": "先打掃四樓退房房間"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "先打扫三楼退房房间。",
    "feedback_zh_hant": "先打掃三樓退房房間。",
    "id": "au-hotel-housekeeping-shift.checkout-first",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "題前房號清單不顯示優先類型與樓層的正解組合；答後才顯示。"
    },
    "meaning_zh_hant": "先打掃三樓退房房間",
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
        "id": "au-hotel-housekeeping-shift.checkout-first.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Please clean the check-out rooms on level three first.",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-hotel-housekeeping-shift.checkout-first.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Start with the check-out rooms on level three.",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-hotel-housekeeping-shift.checkout-first.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "Do the level-three check-out rooms first, please.",
        "voice": null
      }
    ],
    "pre_zh_hans": "你在虚构酒店担任客房服务员。",
    "pre_zh_hant": "你在虛構飯店擔任房務員。",
    "response": "I’ll start on level three.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "今天本班主管安排先做部分房间；房号清单不标示优先顺序。",
      "zh_hant": "今日本班主管安排先做部分房間；房號清單不標示優先順序。"
    },
    "response_zh_hans": "我先去三楼。",
    "response_zh_hant": "我先去三樓。",
    "speaker": "主管",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "1c9a2f71db54be440658450764c41fad7dae0753fbbdfe41c63df36b7cdefa93"
}
```
## au-hotel-housekeeping-shift.stayover

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.stayover.p1.mp3",
      "sha256": "4b5d5a26f3ee97c4b105786a28e3baac328a4645090bddb52cfdd0c6ff1b2e7c",
      "transcript_verified": "Give the stayover rooms a light clean.",
      "url": "/media/4b5d5a26f3ee97c4b105786a28e3baac328a4645090bddb52cfdd0c6ff1b2e7c"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.stayover.p2.mp3",
      "sha256": "f142a96b04d62d51abce2b8523f63678a96adc4a1e983402d2d5404c600a4781",
      "transcript_verified": "Please give the stayover rooms a light clean.",
      "url": "/media/f142a96b04d62d51abce2b8523f63678a96adc4a1e983402d2d5404c600a4781"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-v1/au-hotel-housekeeping-shift.stayover.p3.mix.mp3",
      "sha256": "d02253e453d3f04195f058ba06a16bc7b5580ffa82dcdc1e55318c2bf21387ad",
      "transcript_verified": "For the stayover rooms, just do a light clean.",
      "url": "/media/d02253e453d3f04195f058ba06a16bc7b5580ffa82dcdc1e55318c2bf21387ad"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.stayover.response.mp3",
      "sha256": "b64ea1dde3cd9ccf6fa2649dbb86272992839fa74c5937300044b90cffe1c412",
      "transcript_verified": "I’ll do a light clean.",
      "url": "/media/b64ea1dde3cd9ccf6fa2649dbb86272992839fa74c5937300044b90cffe1c412"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你在虛構飯店擔任房務員。",
  "disabled": false,
  "id": "au-hotel-housekeeping-shift.stayover",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.stayover.before.svg",
      "sha256": "c2ea77252488408e3754a011cdf2155e5c2af0c638ee88851ed6ab5f1fb5d11b",
      "url": "/media/c2ea77252488408e3754a011cdf2155e5c2af0c638ee88851ed6ab5f1fb5d11b"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.stayover.after.svg",
      "sha256": "0ae562716845abf897a1ecc706aa0ef83f2944bafc5222057ffdd4090f128e43",
      "url": "/media/0ae562716845abf897a1ecc706aa0ef83f2944bafc5222057ffdd4090f128e43"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "本題無已核實候選圖片；澳洲／雪梨適用性及是否誤用日本外觀待取得實圖後確認，缺詞由圖鑑流程查重。",
      "learning": "zh-en",
      "missing_or_conditional": "stayover room 圖鑑待查重。",
      "recommended_candidates": []
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "续住房简单整理",
        "zh_hant": "續住房簡單整理"
      },
      {
        "id": "b",
        "zh_hans": "退房房间简单整理",
        "zh_hant": "退房房間簡單整理"
      },
      {
        "id": "c",
        "zh_hans": "续住房完全不整理",
        "zh_hant": "續住房完全不整理"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "续住房简单整理。",
    "feedback_zh_hant": "續住房簡單整理。",
    "id": "au-hotel-housekeeping-shift.stayover",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "不得洩答或與題目設定衝突；畫面待製作、審查與實測。"
    },
    "meaning_zh_hant": "續住房只需簡單整理",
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
        "id": "au-hotel-housekeeping-shift.stayover.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Give the stayover rooms a light clean.",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-hotel-housekeeping-shift.stayover.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Please give the stayover rooms a light clean.",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-hotel-housekeeping-shift.stayover.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "For the stayover rooms, just do a light clean.",
        "voice": null
      }
    ],
    "pre_zh_hans": "你在虚构酒店担任客房服务员。",
    "pre_zh_hant": "你在虛構飯店擔任房務員。",
    "response": "I’ll do a light clean.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "主管说明仍住客房的安排。",
      "zh_hant": "主管說明仍住客房的安排。"
    },
    "response_zh_hans": "我会简单整理。",
    "response_zh_hant": "我會簡單整理。",
    "speaker": "主管",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "4a5e555ba2d06148d8cac5b965234440f008cb10fc5a78f57b9c6f942aaf8aae"
}
```
## au-hotel-housekeeping-shift.dnd

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.dnd.p1.mp3",
      "sha256": "c514ab0eb0f72b0ed98672085813b296268bc59733cff5af7d4ead688ac0e3cd",
      "transcript_verified": "Skip any room with a Do not disturb sign.",
      "url": "/media/c514ab0eb0f72b0ed98672085813b296268bc59733cff5af7d4ead688ac0e3cd"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.dnd.p2.mp3",
      "sha256": "cd5f71d4b26d35d1f64d862952b9594a59fdba6608654b94f5b87c94bcd60105",
      "transcript_verified": "Leave rooms with a Do not disturb sign for now.",
      "url": "/media/cd5f71d4b26d35d1f64d862952b9594a59fdba6608654b94f5b87c94bcd60105"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-v1/au-hotel-housekeeping-shift.dnd.p3.mix.mp3",
      "sha256": "79eb8efe24300fa2b63df642d44a00bbb0672e942ef94bf8fe172f8230be4652",
      "transcript_verified": "If the Do not disturb sign is up, skip that room.",
      "url": "/media/79eb8efe24300fa2b63df642d44a00bbb0672e942ef94bf8fe172f8230be4652"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.dnd.response.mp3",
      "sha256": "bfcf00a326e26154438865ebe7f153da89ac9cbfb85363caca025f4d15b11722",
      "transcript_verified": "I’ll skip those rooms.",
      "url": "/media/bfcf00a326e26154438865ebe7f153da89ac9cbfb85363caca025f4d15b11722"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "走廊房門上掛著勿擾牌。",
  "disabled": false,
  "id": "au-hotel-housekeeping-shift.dnd",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.dnd.before.svg",
      "sha256": "8713d3738a3e3ae8029514335840bfa5b7d66b7de6ede1f53c8163f070d1ee4f",
      "url": "/media/8713d3738a3e3ae8029514335840bfa5b7d66b7de6ede1f53c8163f070d1ee4f"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.dnd.after.svg",
      "sha256": "12b909cad608b494094c5f1c929ad9af52fcf85c045bfcb6f5e723dba4f27419",
      "url": "/media/12b909cad608b494094c5f1c929ad9af52fcf85c045bfcb6f5e723dba4f27419"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "本題無已核實候選圖片；澳洲／雪梨適用性及是否誤用日本外觀待取得實圖後確認，缺詞由圖鑑流程查重。",
      "learning": "zh-en",
      "missing_or_conditional": "請勿打擾掛牌圖片／詞條待查澳洲版本。",
      "recommended_candidates": []
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "跳过挂请勿打扰牌的房间",
        "zh_hant": "跳過掛勿擾牌的房間"
      },
      {
        "id": "b",
        "zh_hans": "敲门进入所有房间",
        "zh_hant": "敲門進入所有房間"
      },
      {
        "id": "c",
        "zh_hans": "把请勿打扰牌拿走",
        "zh_hant": "把勿擾牌拿走"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "跳过挂请勿打扰牌的房间。",
    "feedback_zh_hant": "跳過掛勿擾牌的房間。",
    "id": "au-hotel-housekeeping-shift.dnd",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "題前可以顯示勿擾掛牌，但不可顯示要跳過的操作；答後顯示暫時跳過。"
    },
    "meaning_zh_hant": "跳過掛勿擾牌的房間",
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
        "id": "au-hotel-housekeeping-shift.dnd.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Skip any room with a Do not disturb sign.",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-hotel-housekeeping-shift.dnd.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Leave rooms with a Do not disturb sign for now.",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-hotel-housekeeping-shift.dnd.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "If the Do not disturb sign is up, skip that room.",
        "voice": null
      }
    ],
    "pre_zh_hans": "走廊房门上挂着请勿打扰牌。",
    "pre_zh_hant": "走廊房門上掛著勿擾牌。",
    "response": "I’ll skip those rooms.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "房门有「Do not disturb」挂牌，主管说明处理方式。",
      "zh_hant": "房門有「Do not disturb」掛牌，主管說明處理方式。"
    },
    "response_zh_hans": "我会跳过那些房间。",
    "response_zh_hant": "我會跳過那些房間。",
    "speaker": "主管",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "b6534082c130e786f25f1512a9de708d7108f994a266937c2fed197de46efe5c"
}
```
## au-hotel-housekeeping-shift.broken

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.broken.p1.mp3",
      "sha256": "5de35cd3f7addf91cdee5fce8568b07edc08ca4bb616d441fc68a9318d868fb5",
      "transcript_verified": "Please report anything that’s broken.",
      "url": "/media/5de35cd3f7addf91cdee5fce8568b07edc08ca4bb616d441fc68a9318d868fb5"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.broken.p2.mp3",
      "sha256": "da94ba6b9466f1b0151a952492b10b8ee2a59e88afc1d5b1adce44ee24b10007",
      "transcript_verified": "Let me know if you find anything broken.",
      "url": "/media/da94ba6b9466f1b0151a952492b10b8ee2a59e88afc1d5b1adce44ee24b10007"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-v1/au-hotel-housekeeping-shift.broken.p3.mix.mp3",
      "sha256": "3faa7aa066edf951ffd28d16bffb690ee8675938fbaf5ea992355adfc26c0457",
      "transcript_verified": "Report any broken items you find.",
      "url": "/media/3faa7aa066edf951ffd28d16bffb690ee8675938fbaf5ea992355adfc26c0457"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.broken.response.mp3",
      "sha256": "07e63e2cfb1f3ddba0ad039da1913911da352ff18cf293a50862b7db1be2f485",
      "transcript_verified": "I’ll report it.",
      "url": "/media/07e63e2cfb1f3ddba0ad039da1913911da352ff18cf293a50862b7db1be2f485"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你在虛構飯店擔任房務員。",
  "disabled": false,
  "id": "au-hotel-housekeeping-shift.broken",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.broken.before.svg",
      "sha256": "c2ea77252488408e3754a011cdf2155e5c2af0c638ee88851ed6ab5f1fb5d11b",
      "url": "/media/c2ea77252488408e3754a011cdf2155e5c2af0c638ee88851ed6ab5f1fb5d11b"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.broken.after.svg",
      "sha256": "e9356d7605d692314a393b4e8a9d2e659c9de1f8f91b27d0dfb2535ddae461ca",
      "url": "/media/e9356d7605d692314a393b4e8a9d2e659c9de1f8f91b27d0dfb2535ddae461ca"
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
        "zh_hans": "发现损坏物品要汇报",
        "zh_hant": "發現損壞物品要回報"
      },
      {
        "id": "b",
        "zh_hans": "损坏物品要自行丢弃",
        "zh_hant": "損壞物品要自行丟棄"
      },
      {
        "id": "c",
        "zh_hans": "损坏物品不用处理",
        "zh_hant": "損壞物品不用處理"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "发现损坏物品要汇报。",
    "feedback_zh_hant": "發現損壞物品要回報。",
    "id": "au-hotel-housekeeping-shift.broken",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "不得洩答或與題目設定衝突；畫面待製作、審查與實測。"
    },
    "meaning_zh_hant": "損壞要回報",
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
        "id": "au-hotel-housekeeping-shift.broken.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Please report anything that’s broken.",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-hotel-housekeeping-shift.broken.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Let me know if you find anything broken.",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-hotel-housekeeping-shift.broken.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "Report any broken items you find.",
        "voice": null
      }
    ],
    "pre_zh_hans": "你在虚构酒店担任客房服务员。",
    "pre_zh_hant": "你在虛構飯店擔任房務員。",
    "response": "I’ll report it.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "交班时主管说明遇到损坏物品的程序。",
      "zh_hant": "交班時主管說明遇到損壞物件的程序。"
    },
    "response_zh_hans": "我会汇报。",
    "response_zh_hant": "我會回報。",
    "speaker": "主管",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "ad58ec94398b7b6b649378a4fcbeec6ffd1e4ee5e99af6a0246cc49a21848697"
}
```
## au-hotel-housekeeping-shift.towel

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.towel.p1.mp3",
      "sha256": "f6cedc5373ce010fc8153e92c5d642e2760df8b753a3c75ea4a072a5d80f3cf8",
      "transcript_verified": "Could I have another towel, please?",
      "url": "/media/f6cedc5373ce010fc8153e92c5d642e2760df8b753a3c75ea4a072a5d80f3cf8"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.towel.p2.mp3",
      "sha256": "7d260fc5c99ed2cbcb08b412b78f842ccdd215582cea95cd6a198fe0552d3034",
      "transcript_verified": "Can I get one more towel?",
      "url": "/media/7d260fc5c99ed2cbcb08b412b78f842ccdd215582cea95cd6a198fe0552d3034"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-v1/au-hotel-housekeeping-shift.towel.p3.mix.mp3",
      "sha256": "7ecee9d782c0f57e8464984e710e512dcf6c8797dd85da3dad272260401a0d2c",
      "transcript_verified": "May I have an extra towel, please?",
      "url": "/media/7ecee9d782c0f57e8464984e710e512dcf6c8797dd85da3dad272260401a0d2c"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.towel.response.mp3",
      "sha256": "0bf328a0f8060bab5e2b42922a8a51c508a91cc59c537f0e79dbab88b79426f4",
      "transcript_verified": "Certainly, here you are.",
      "url": "/media/0bf328a0f8060bab5e2b42922a8a51c508a91cc59c537f0e79dbab88b79426f4"
    }
  ],
  "batch": "scenes-au-wh-01",
  "candidate_revision": {
    "candidate_file_sha256": "41d4cbcb4c772bfb47cc96e8f8f85f3f17f72642ef11c8705992f5ed7fc09648",
    "candidate_path": "scenes-three-audiences/au-reveal-context-options-final-2026-12-03/candidates.json",
    "candidate_sha256": "39403742e36ab410da3301f36f131ff5bf30dd62fe213804df378b032991ff4a",
    "scope": "isolated review proposal; not a learner state machine",
    "source_version_sha256": "1dc6288e129564d6ac1f5046d6fc070deb89f3289d8230afea8cc81e273b04ef",
    "unapproved": true
  },
  "context": "房客在走廊與你說話，備品車在一旁。",
  "disabled": false,
  "id": "au-hotel-housekeeping-shift.towel",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.towel.before.svg",
      "sha256": "2fabd0337e75382d162ed45f8808b82177ceef9d571cabbdd6339af6b02c4367",
      "url": "/media/2fabd0337e75382d162ed45f8808b82177ceef9d571cabbdd6339af6b02c4367"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.towel.after.svg",
      "sha256": "0378cbc8573a153773a549440eba9ba306930dbca960f1a676ecfb6158950b93",
      "url": "/media/0378cbc8573a153773a549440eba9ba306930dbca960f1a676ecfb6158950b93"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "towel：無可認證本機圖，是否日式、澳洲／雪梨適用性及正式圖均未查。",
      "learning": "zh-en",
      "missing_or_conditional": "",
      "recommended_candidates": [
        "towel"
      ]
    },
    "choices": [
      {
        "id": "a",
        "zh-Hans": "房客再要一条毛巾",
        "zh-Hant": "房客再要一條毛巾"
      },
      {
        "id": "two-towels",
        "zh-Hans": "房客再要两条毛巾",
        "zh-Hant": "房客再要兩條毛巾"
      },
      {
        "id": "no-towel",
        "zh-Hans": "房客不需要额外毛巾",
        "zh-Hant": "房客不需要額外毛巾"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "房客再要一条毛巾。",
    "feedback_zh_hant": "房客再要一條毛巾。",
    "id": "au-hotel-housekeeping-shift.towel",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "towel 無可認證本機圖，澳洲地區外觀尚未核實。"
    },
    "meaning_zh_hant": "房客要一條額外毛巾",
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
        "id": "au-hotel-housekeeping-shift.towel.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Could I have another towel, please?",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-hotel-housekeeping-shift.towel.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Can I get one more towel?",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-hotel-housekeeping-shift.towel.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "May I have an extra towel, please?",
        "voice": null
      }
    ],
    "pre_zh_hans": "房客在走廊与你说话，备品车在一旁。",
    "pre_zh_hant": "房客在走廊與你說話，備品車在一旁。",
    "response": "Certainly, here you are.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "房客在走廊拦住你，备品车上有毛巾。",
      "zh_hant": "房客在走廊攔住你，備品車上有毛巾。"
    },
    "response_zh_hans": "好的，给您。",
    "response_zh_hant": "好的，給您。",
    "speaker": "房客",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "b219a4c07d872743541ff57966dccd825cf7112292ff3be850cbb18f0c983d26"
}
```
## au-hotel-housekeeping-shift.later

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.later.p1.mp3",
      "sha256": "2e6290ff1b3adcdb3b576813cced82ce35477b5bfdff2a618bc72978ecec971a",
      "transcript_verified": "Could you come back later?",
      "url": "/media/2e6290ff1b3adcdb3b576813cced82ce35477b5bfdff2a618bc72978ecec971a"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.later.p2.mp3",
      "sha256": "21ba4f2d1eafdeda85d2f2b5fe7ff7053287ab60dcd1908e36dd2cb796137618",
      "transcript_verified": "Can you come back a bit later, please?",
      "url": "/media/21ba4f2d1eafdeda85d2f2b5fe7ff7053287ab60dcd1908e36dd2cb796137618"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-v1/au-hotel-housekeeping-shift.later.p3.mix.mp3",
      "sha256": "c1091dadcfe139c0f6fc159409f19c6565544930fa67973c6c284d6f5b09d7c0",
      "transcript_verified": "Would you mind coming back later?",
      "url": "/media/c1091dadcfe139c0f6fc159409f19c6565544930fa67973c6c284d6f5b09d7c0"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.later.response.mp3",
      "sha256": "921b995f63017dcfecf752acdc9116e9f0d7c2018f2a7727d7f411fc0dee64b4",
      "transcript_verified": "Certainly, I’ll come back later.",
      "url": "/media/921b995f63017dcfecf752acdc9116e9f0d7c2018f2a7727d7f411fc0dee64b4"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你在房門口詢問能否進房整理，房客在房內。",
  "disabled": false,
  "id": "au-hotel-housekeeping-shift.later",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.later.before.svg",
      "sha256": "4553d0dc4fb75a93b3c2ef74ee6ee4353a812493b4b498dfadecca5ae8c2c4c6",
      "url": "/media/4553d0dc4fb75a93b3c2ef74ee6ee4353a812493b4b498dfadecca5ae8c2c4c6"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.later.after.svg",
      "sha256": "82fbe4a1359d9ec2628cf475e6d4e8721d6777872aabb8463475d25629a137e8",
      "url": "/media/82fbe4a1359d9ec2628cf475e6d4e8721d6777872aabb8463475d25629a137e8"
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
        "zh_hans": "房客请稍后再来",
        "zh_hant": "房客請稍後再來"
      },
      {
        "id": "b",
        "zh_hans": "房客请现在进房",
        "zh_hant": "房客請現在進房"
      },
      {
        "id": "c",
        "zh_hans": "房客请取消预约",
        "zh_hant": "房客請取消預約"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "房客请稍后再来。",
    "feedback_zh_hant": "房客請稍後再來。",
    "id": "au-hotel-housekeeping-shift.later",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "不得洩答或與題目設定衝突；畫面待製作、審查與實測。"
    },
    "meaning_zh_hant": "房客請稍後再來",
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
        "id": "au-hotel-housekeeping-shift.later.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Could you come back later?",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-hotel-housekeeping-shift.later.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Can you come back a bit later, please?",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-hotel-housekeeping-shift.later.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "Would you mind coming back later?",
        "voice": null
      }
    ],
    "pre_zh_hans": "你在房门口询问能否进房整理，房客在房内。",
    "pre_zh_hant": "你在房門口詢問能否進房整理，房客在房內。",
    "response": "Certainly, I’ll come back later.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "你正在门口询问是否能进房整理；房客在房间内。",
      "zh_hant": "你正在門口詢問是否能進房整理；房客在房間內。"
    },
    "response_zh_hans": "好的，我稍后再来。",
    "response_zh_hant": "好的，我稍後再來。",
    "speaker": "房客",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "3b5e760dcb5ae1416df10804ff7d4e1b2a19fa9ea2e056e04f593d8924e9ccf7"
}
```

## 澳洲日文字幕：已採用版本限定

使用者原始匯出之日文文字 accept，僅限下列題 ID、來源版本、音軌索引或畫面版；收件 SHA `81e2b37945974570040793cc14b6729e97b0aa06df9963daeb763bde0debe4ba`。不得自動移轉到其他題版或較新實景；原候選的待審標籤由此同版收件覆蓋，其餘權利、母語、時序與 App 不因此通過。畫面文字先維持答後及時序封鎖；未核對音訊播放，既有免重聽保持原範圍。

```json
[
  {
    "question_id": "au-hotel-housekeeping-shift.checkout-first",
    "source_version": "1c9a2f71db54be440658450764c41fad7dae0753fbbdfe41c63df36b7cdefa93",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Please clean the check-out rooms on level three first.",
    "ja_accepted": "3階のチェックアウト済みの部屋から先に清掃してください。",
    "source_pointer": "/4/scenes/4/questions/0/review_text/phrasings/0",
    "audio_sha256": "2e48c12283dd569cd61ec291fab495f471b60f921090c6f7ea4985797c3e7137",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.checkout-first",
    "source_version": "1c9a2f71db54be440658450764c41fad7dae0753fbbdfe41c63df36b7cdefa93",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Start with the check-out rooms on level three.",
    "ja_accepted": "3階のチェックアウト済みの部屋から始めてください。",
    "source_pointer": "/4/scenes/4/questions/0/review_text/phrasings/1",
    "audio_sha256": "ab83e3edff0df6e7d83487f8f17179fdd7f4a141f706eac6ab133c15b8cefe54",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.checkout-first",
    "source_version": "1c9a2f71db54be440658450764c41fad7dae0753fbbdfe41c63df36b7cdefa93",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Do the level-three check-out rooms first, please.",
    "ja_accepted": "3階のチェックアウト済みの部屋を先にお願いします。",
    "source_pointer": "/4/scenes/4/questions/0/review_text/phrasings/2",
    "audio_sha256": "6743094eb0c8be986d7973e6c3c5a983b958474e36003cc80ddad2996bab3f50",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.checkout-first",
    "source_version": "1c9a2f71db54be440658450764c41fad7dae0753fbbdfe41c63df36b7cdefa93",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "I’ll start on level three.",
    "ja_accepted": "3階から始めます。",
    "source_pointer": "/4/scenes/4/questions/0/review_text/response",
    "audio_sha256": "7f4294dfe1d08379bf76df2cdf3e78eac39022d5b8c5f13206feb1cbbf3409e4",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.stayover",
    "source_version": "4a5e555ba2d06148d8cac5b965234440f008cb10fc5a78f57b9c6f942aaf8aae",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Give the stayover rooms a light clean.",
    "ja_accepted": "連泊中の部屋は簡単に清掃してください。",
    "source_pointer": "/4/scenes/4/questions/1/review_text/phrasings/0",
    "audio_sha256": "4b5d5a26f3ee97c4b105786a28e3baac328a4645090bddb52cfdd0c6ff1b2e7c",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.stayover",
    "source_version": "4a5e555ba2d06148d8cac5b965234440f008cb10fc5a78f57b9c6f942aaf8aae",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Please give the stayover rooms a light clean.",
    "ja_accepted": "連泊中の部屋は簡単に清掃してください。",
    "source_pointer": "/4/scenes/4/questions/1/review_text/phrasings/1",
    "audio_sha256": "f142a96b04d62d51abce2b8523f63678a96adc4a1e983402d2d5404c600a4781",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.stayover",
    "source_version": "4a5e555ba2d06148d8cac5b965234440f008cb10fc5a78f57b9c6f942aaf8aae",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "For the stayover rooms, just do a light clean.",
    "ja_accepted": "連泊中の部屋は簡単な清掃だけにしてください。",
    "source_pointer": "/4/scenes/4/questions/1/review_text/phrasings/2",
    "audio_sha256": "d02253e453d3f04195f058ba06a16bc7b5580ffa82dcdc1e55318c2bf21387ad",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.stayover",
    "source_version": "4a5e555ba2d06148d8cac5b965234440f008cb10fc5a78f57b9c6f942aaf8aae",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "I’ll do a light clean.",
    "ja_accepted": "簡単に清掃します。",
    "source_pointer": "/4/scenes/4/questions/1/review_text/response",
    "audio_sha256": "b64ea1dde3cd9ccf6fa2649dbb86272992839fa74c5937300044b90cffe1c412",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.dnd",
    "source_version": "b6534082c130e786f25f1512a9de708d7108f994a266937c2fed197de46efe5c",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Skip any room with a Do not disturb sign.",
    "ja_accepted": "「邪魔しないでください」の札がある部屋は飛ばしてください。",
    "source_pointer": "/4/scenes/4/questions/2/review_text/phrasings/0",
    "audio_sha256": "c514ab0eb0f72b0ed98672085813b296268bc59733cff5af7d4ead688ac0e3cd",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.dnd",
    "source_version": "b6534082c130e786f25f1512a9de708d7108f994a266937c2fed197de46efe5c",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Leave rooms with a Do not disturb sign for now.",
    "ja_accepted": "「邪魔しないでください」の札がある部屋は今はそのままにしてください。",
    "source_pointer": "/4/scenes/4/questions/2/review_text/phrasings/1",
    "audio_sha256": "cd5f71d4b26d35d1f64d862952b9594a59fdba6608654b94f5b87c94bcd60105",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.dnd",
    "source_version": "b6534082c130e786f25f1512a9de708d7108f994a266937c2fed197de46efe5c",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "If the Do not disturb sign is up, skip that room.",
    "ja_accepted": "「邪魔しないでください」の札が出ている部屋は飛ばしてください。",
    "source_pointer": "/4/scenes/4/questions/2/review_text/phrasings/2",
    "audio_sha256": "79eb8efe24300fa2b63df642d44a00bbb0672e942ef94bf8fe172f8230be4652",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.dnd",
    "source_version": "b6534082c130e786f25f1512a9de708d7108f994a266937c2fed197de46efe5c",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "I’ll skip those rooms.",
    "ja_accepted": "その部屋は飛ばします。",
    "source_pointer": "/4/scenes/4/questions/2/review_text/response",
    "audio_sha256": "bfcf00a326e26154438865ebe7f153da89ac9cbfb85363caca025f4d15b11722",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.broken",
    "source_version": "ad58ec94398b7b6b649378a4fcbeec6ffd1e4ee5e99af6a0246cc49a21848697",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Please report anything that’s broken.",
    "ja_accepted": "壊れているものがあれば報告してください。",
    "source_pointer": "/4/scenes/4/questions/3/review_text/phrasings/0",
    "audio_sha256": "5de35cd3f7addf91cdee5fce8568b07edc08ca4bb616d441fc68a9318d868fb5",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.broken",
    "source_version": "ad58ec94398b7b6b649378a4fcbeec6ffd1e4ee5e99af6a0246cc49a21848697",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Let me know if you find anything broken.",
    "ja_accepted": "壊れているものを見つけたら知らせてください。",
    "source_pointer": "/4/scenes/4/questions/3/review_text/phrasings/1",
    "audio_sha256": "da94ba6b9466f1b0151a952492b10b8ee2a59e88afc1d5b1adce44ee24b10007",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.broken",
    "source_version": "ad58ec94398b7b6b649378a4fcbeec6ffd1e4ee5e99af6a0246cc49a21848697",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Report any broken items you find.",
    "ja_accepted": "壊れているものを見つけたら報告してください。",
    "source_pointer": "/4/scenes/4/questions/3/review_text/phrasings/2",
    "audio_sha256": "3faa7aa066edf951ffd28d16bffb690ee8675938fbaf5ea992355adfc26c0457",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.broken",
    "source_version": "ad58ec94398b7b6b649378a4fcbeec6ffd1e4ee5e99af6a0246cc49a21848697",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "I’ll report it.",
    "ja_accepted": "報告します。",
    "source_pointer": "/4/scenes/4/questions/3/review_text/response",
    "audio_sha256": "07e63e2cfb1f3ddba0ad039da1913911da352ff18cf293a50862b7db1be2f485",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.towel",
    "source_version": "b219a4c07d872743541ff57966dccd825cf7112292ff3be850cbb18f0c983d26",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Could I have another towel, please?",
    "ja_accepted": "タオルをもう1枚いただけますか。",
    "source_pointer": "/4/scenes/4/questions/4/review_text/phrasings/0",
    "audio_sha256": "f6cedc5373ce010fc8153e92c5d642e2760df8b753a3c75ea4a072a5d80f3cf8",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.towel",
    "source_version": "b219a4c07d872743541ff57966dccd825cf7112292ff3be850cbb18f0c983d26",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Can I get one more towel?",
    "ja_accepted": "タオルをもう1枚もらえますか。",
    "source_pointer": "/4/scenes/4/questions/4/review_text/phrasings/1",
    "audio_sha256": "7d260fc5c99ed2cbcb08b412b78f842ccdd215582cea95cd6a198fe0552d3034",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.towel",
    "source_version": "b219a4c07d872743541ff57966dccd825cf7112292ff3be850cbb18f0c983d26",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "May I have an extra towel, please?",
    "ja_accepted": "追加のタオルをいただけますか。",
    "source_pointer": "/4/scenes/4/questions/4/review_text/phrasings/2",
    "audio_sha256": "7ecee9d782c0f57e8464984e710e512dcf6c8797dd85da3dad272260401a0d2c",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.towel",
    "source_version": "b219a4c07d872743541ff57966dccd825cf7112292ff3be850cbb18f0c983d26",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Certainly, here you are.",
    "ja_accepted": "かしこまりました。どうぞ。",
    "source_pointer": "/4/scenes/4/questions/4/review_text/response",
    "audio_sha256": "0bf328a0f8060bab5e2b42922a8a51c508a91cc59c537f0e79dbab88b79426f4",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.later",
    "source_version": "3b5e760dcb5ae1416df10804ff7d4e1b2a19fa9ea2e056e04f593d8924e9ccf7",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Could you come back later?",
    "ja_accepted": "後でもう一度来ていただけますか。",
    "source_pointer": "/4/scenes/4/questions/5/review_text/phrasings/0",
    "audio_sha256": "2e6290ff1b3adcdb3b576813cced82ce35477b5bfdff2a618bc72978ecec971a",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.later",
    "source_version": "3b5e760dcb5ae1416df10804ff7d4e1b2a19fa9ea2e056e04f593d8924e9ccf7",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Can you come back a bit later, please?",
    "ja_accepted": "少し後でもう一度来てもらえますか。",
    "source_pointer": "/4/scenes/4/questions/5/review_text/phrasings/1",
    "audio_sha256": "21ba4f2d1eafdeda85d2f2b5fe7ff7053287ab60dcd1908e36dd2cb796137618",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.later",
    "source_version": "3b5e760dcb5ae1416df10804ff7d4e1b2a19fa9ea2e056e04f593d8924e9ccf7",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Would you mind coming back later?",
    "ja_accepted": "後でもう一度来ていただけますか。",
    "source_pointer": "/4/scenes/4/questions/5/review_text/phrasings/2",
    "audio_sha256": "c1091dadcfe139c0f6fc159409f19c6565544930fa67973c6c284d6f5b09d7c0",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.later",
    "source_version": "3b5e760dcb5ae1416df10804ff7d4e1b2a19fa9ea2e056e04f593d8924e9ccf7",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Certainly, I’ll come back later.",
    "ja_accepted": "かしこまりました。後ほど戻ります。",
    "source_pointer": "/4/scenes/4/questions/5/review_text/response",
    "audio_sha256": "921b995f63017dcfecf752acdc9116e9f0d7c2018f2a7727d7f411fc0dee64b4",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-hotel-subtitle-review-v2.json",
    "review_sha256": "e718b2fa28d2580c3fef2f3d134251d221f92037bc24844c945f7648637f1f22",
    "candidate_sha256": "3713e5e91feb0f324c07761105c77cac758bb9db5cfc2bf7b77423a7a2295533",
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
    "question_id": "au-hotel-housekeeping-shift.later",
    "source_version": "3b5e760dcb5ae1416df10804ff7d4e1b2a19fa9ea2e056e04f593d8924e9ccf7",
    "review_version_sha256": "7aeeea412d7d216748cfe1881a162b5a4c462f7bb6b35b90df70553ddf8cb1de",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-hotel-housekeeping-realistic-v2-review.json",
    "original_sha256": "b96429f400b8dde71362f756a5ad546b6de73d33ae0853fb7eb22896830adb44",
    "page": "au-hotel-housekeeping-realistic-v2-2026-12-04",
    "page_data_sha256": "42ebdb3ee019a925e670a77da4092cf846abcbf0930fda0fa00fc3f5ef7593e0",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.towel",
    "source_version": "b219a4c07d872743541ff57966dccd825cf7112292ff3be850cbb18f0c983d26",
    "review_version_sha256": "a8b7ee7a522ee0fd92b8c7a517d22b88b29ea41427cc862050da4f75d4d72c73",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-hotel-housekeeping-realistic-v2-review.json",
    "original_sha256": "b96429f400b8dde71362f756a5ad546b6de73d33ae0853fb7eb22896830adb44",
    "page": "au-hotel-housekeeping-realistic-v2-2026-12-04",
    "page_data_sha256": "42ebdb3ee019a925e670a77da4092cf846abcbf0930fda0fa00fc3f5ef7593e0",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.broken",
    "source_version": "ad58ec94398b7b6b649378a4fcbeec6ffd1e4ee5e99af6a0246cc49a21848697",
    "review_version_sha256": "4c9c9dbc9f186b4d80c5ee099af6f8d6277a4ddd177612123c5b751b13abbb12",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-hotel-housekeeping-realistic-v2-review.json",
    "original_sha256": "b96429f400b8dde71362f756a5ad546b6de73d33ae0853fb7eb22896830adb44",
    "page": "au-hotel-housekeeping-realistic-v2-2026-12-04",
    "page_data_sha256": "42ebdb3ee019a925e670a77da4092cf846abcbf0930fda0fa00fc3f5ef7593e0",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.dnd",
    "source_version": "b6534082c130e786f25f1512a9de708d7108f994a266937c2fed197de46efe5c",
    "review_version_sha256": "c8c1ac813336393797b8660d600c9be9a2710ce4d83a63f195088a87459d3519",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-hotel-housekeeping-realistic-v2-review.json",
    "original_sha256": "b96429f400b8dde71362f756a5ad546b6de73d33ae0853fb7eb22896830adb44",
    "page": "au-hotel-housekeeping-realistic-v2-2026-12-04",
    "page_data_sha256": "42ebdb3ee019a925e670a77da4092cf846abcbf0930fda0fa00fc3f5ef7593e0",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.stayover",
    "source_version": "4a5e555ba2d06148d8cac5b965234440f008cb10fc5a78f57b9c6f942aaf8aae",
    "review_version_sha256": "20c041cc7c0d1f9c23075d5d154d9ac81cc2a920f04ad45e0cc7fab341bb7cdb",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-hotel-housekeeping-realistic-v2-review.json",
    "original_sha256": "b96429f400b8dde71362f756a5ad546b6de73d33ae0853fb7eb22896830adb44",
    "page": "au-hotel-housekeeping-realistic-v2-2026-12-04",
    "page_data_sha256": "42ebdb3ee019a925e670a77da4092cf846abcbf0930fda0fa00fc3f5ef7593e0",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.checkout-first",
    "source_version": "1c9a2f71db54be440658450764c41fad7dae0753fbbdfe41c63df36b7cdefa93",
    "review_version_sha256": "121da3f1dfd66f52b88ebde4e515be27f16212872e1d1ecacecca8e8e1a25790",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-hotel-housekeeping-realistic-v2-review.json",
    "original_sha256": "b96429f400b8dde71362f756a5ad546b6de73d33ae0853fb7eb22896830adb44",
    "page": "au-hotel-housekeeping-realistic-v2-2026-12-04",
    "page_data_sha256": "42ebdb3ee019a925e670a77da4092cf846abcbf0930fda0fa00fc3f5ef7593e0",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.checkout-first",
    "source_version": "1c9a2f71db54be440658450764c41fad7dae0753fbbdfe41c63df36b7cdefa93",
    "review_version_sha256": "c77311803d538f51d1ceed21a7e741f6392b6ff333c36edab612a4fe7b2df447",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-hotel-housekeeping-realistic-v3-review.json",
    "original_sha256": "5eb93af5be81edf5a6776734cdab82a2628017acfb334f0a1ec4db4f7ec3987e",
    "page": "au-hotel-housekeeping-realistic-v3-2026-12-04",
    "page_data_sha256": "8ffe1067d9abb7e143ee9442e8490f166cec64bedabaeea79cf8f71111ce0370",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.stayover",
    "source_version": "4a5e555ba2d06148d8cac5b965234440f008cb10fc5a78f57b9c6f942aaf8aae",
    "review_version_sha256": "523d2c595134157bcd83e7ba9f5580ebe527227ed6cd4f583f6c4407eb46b1ac",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-hotel-housekeeping-realistic-v3-review.json",
    "original_sha256": "5eb93af5be81edf5a6776734cdab82a2628017acfb334f0a1ec4db4f7ec3987e",
    "page": "au-hotel-housekeeping-realistic-v3-2026-12-04",
    "page_data_sha256": "8ffe1067d9abb7e143ee9442e8490f166cec64bedabaeea79cf8f71111ce0370",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.dnd",
    "source_version": "b6534082c130e786f25f1512a9de708d7108f994a266937c2fed197de46efe5c",
    "review_version_sha256": "4e45237dbcbbe9d707155482840cb16845eff9b17092cbacfc7d60cc439a6f25",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-hotel-housekeeping-realistic-v3-review.json",
    "original_sha256": "5eb93af5be81edf5a6776734cdab82a2628017acfb334f0a1ec4db4f7ec3987e",
    "page": "au-hotel-housekeeping-realistic-v3-2026-12-04",
    "page_data_sha256": "8ffe1067d9abb7e143ee9442e8490f166cec64bedabaeea79cf8f71111ce0370",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.broken",
    "source_version": "ad58ec94398b7b6b649378a4fcbeec6ffd1e4ee5e99af6a0246cc49a21848697",
    "review_version_sha256": "2e2bce8c555a96dd360b3d85ffb136b4301f2d956c3a98840897c99c1496c713",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-hotel-housekeeping-realistic-v3-review.json",
    "original_sha256": "5eb93af5be81edf5a6776734cdab82a2628017acfb334f0a1ec4db4f7ec3987e",
    "page": "au-hotel-housekeeping-realistic-v3-2026-12-04",
    "page_data_sha256": "8ffe1067d9abb7e143ee9442e8490f166cec64bedabaeea79cf8f71111ce0370",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.towel",
    "source_version": "b219a4c07d872743541ff57966dccd825cf7112292ff3be850cbb18f0c983d26",
    "review_version_sha256": "8745999fa54fd45e565dbe0ec8d2ea1925d0021124cee85c2028cb64343abcaa",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-hotel-housekeeping-realistic-v3-review.json",
    "original_sha256": "5eb93af5be81edf5a6776734cdab82a2628017acfb334f0a1ec4db4f7ec3987e",
    "page": "au-hotel-housekeeping-realistic-v3-2026-12-04",
    "page_data_sha256": "8ffe1067d9abb7e143ee9442e8490f166cec64bedabaeea79cf8f71111ce0370",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-hotel-housekeeping-shift.later",
    "source_version": "3b5e760dcb5ae1416df10804ff7d4e1b2a19fa9ea2e056e04f593d8924e9ccf7",
    "review_version_sha256": "393c78b267b5ebea0444f9c25423286683d1b1621a8ada9f0b5bfaaae6a94676",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-hotel-housekeeping-realistic-v3-review.json",
    "original_sha256": "5eb93af5be81edf5a6776734cdab82a2628017acfb334f0a1ec4db4f7ec3987e",
    "page": "au-hotel-housekeeping-realistic-v3-2026-12-04",
    "page_data_sha256": "8ffe1067d9abb7e143ee9442e8490f166cec64bedabaeea79cf8f71111ce0370",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  }
]
```

## 12/03 同版題級原始收件

逐題固定來源、版本、原始匯出及同版狀態；原件 SHA `a712c6d8bfa5a8ce15126dc15db92fc8657193b2a502d2c41eb5cf0d824101c5`、清冊 SHA `6c566afc5df7f5835ad77f1e94d08185a4f93f83109efb5a6eb2ebb0cb19332f`、8766 快照 SHA `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。可採用僅限原題級及該版，未記逐語檢視；僅舊版表示此快照未見同版收件，不代表未審或拒絕。較新收件可覆蓋此歷史狀態，不能倒退套用；引用媒體雜湊不等於新增音訊採用或可重用權利。

```json
[
  {
    "question_id": "au-hotel-housekeeping-shift.checkout-first",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v7.json",
    "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
    "version_sha256": "1c9a2f71db54be440658450764c41fad7dae0753fbbdfe41c63df36b7cdefa93",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-hotel-housekeeping-shift.checkout-first",
        "version_sha256": "1c9a2f71db54be440658450764c41fad7dae0753fbbdfe41c63df36b7cdefa93",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:30:58.717Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "1",
        "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.checkout-first.p1.mp3",
        "sha256": "2e48c12283dd569cd61ec291fab495f471b60f921090c6f7ea4985797c3e7137",
        "actual_sha256": "2e48c12283dd569cd61ec291fab495f471b60f921090c6f7ea4985797c3e7137",
        "match": true
      },
      {
        "kind": "audio",
        "label": "2",
        "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.checkout-first.p2.mp3",
        "sha256": "ab83e3edff0df6e7d83487f8f17179fdd7f4a141f706eac6ab133c15b8cefe54",
        "actual_sha256": "ab83e3edff0df6e7d83487f8f17179fdd7f4a141f706eac6ab133c15b8cefe54",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix",
        "path": "scenes-au-wh-01/ambient-mix-v1/au-hotel-housekeeping-shift.checkout-first.p3.mix.mp3",
        "sha256": "6743094eb0c8be986d7973e6c3c5a983b958474e36003cc80ddad2996bab3f50",
        "actual_sha256": "6743094eb0c8be986d7973e6c3c5a983b958474e36003cc80ddad2996bab3f50",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.checkout-first.response.mp3",
        "sha256": "7f4294dfe1d08379bf76df2cdf3e78eac39022d5b8c5f13206feb1cbbf3409e4",
        "actual_sha256": "7f4294dfe1d08379bf76df2cdf3e78eac39022d5b8c5f13206feb1cbbf3409e4",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.checkout-first.before.svg",
        "sha256": "c2ea77252488408e3754a011cdf2155e5c2af0c638ee88851ed6ab5f1fb5d11b",
        "actual_sha256": "c2ea77252488408e3754a011cdf2155e5c2af0c638ee88851ed6ab5f1fb5d11b",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.checkout-first.after.svg",
        "sha256": "164f94c9f9a70cc2cdae37220a7c30ff49666f15c71dd25b383377d67db6b597",
        "actual_sha256": "164f94c9f9a70cc2cdae37220a7c30ff49666f15c71dd25b383377d67db6b597",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-hotel-housekeeping-shift.stayover",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v7.json",
    "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
    "version_sha256": "4a5e555ba2d06148d8cac5b965234440f008cb10fc5a78f57b9c6f942aaf8aae",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-hotel-housekeeping-shift.stayover",
        "version_sha256": "4a5e555ba2d06148d8cac5b965234440f008cb10fc5a78f57b9c6f942aaf8aae",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:31:24.300Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "1",
        "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.stayover.p1.mp3",
        "sha256": "4b5d5a26f3ee97c4b105786a28e3baac328a4645090bddb52cfdd0c6ff1b2e7c",
        "actual_sha256": "4b5d5a26f3ee97c4b105786a28e3baac328a4645090bddb52cfdd0c6ff1b2e7c",
        "match": true
      },
      {
        "kind": "audio",
        "label": "2",
        "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.stayover.p2.mp3",
        "sha256": "f142a96b04d62d51abce2b8523f63678a96adc4a1e983402d2d5404c600a4781",
        "actual_sha256": "f142a96b04d62d51abce2b8523f63678a96adc4a1e983402d2d5404c600a4781",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix",
        "path": "scenes-au-wh-01/ambient-mix-v1/au-hotel-housekeeping-shift.stayover.p3.mix.mp3",
        "sha256": "d02253e453d3f04195f058ba06a16bc7b5580ffa82dcdc1e55318c2bf21387ad",
        "actual_sha256": "d02253e453d3f04195f058ba06a16bc7b5580ffa82dcdc1e55318c2bf21387ad",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.stayover.response.mp3",
        "sha256": "b64ea1dde3cd9ccf6fa2649dbb86272992839fa74c5937300044b90cffe1c412",
        "actual_sha256": "b64ea1dde3cd9ccf6fa2649dbb86272992839fa74c5937300044b90cffe1c412",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.stayover.before.svg",
        "sha256": "c2ea77252488408e3754a011cdf2155e5c2af0c638ee88851ed6ab5f1fb5d11b",
        "actual_sha256": "c2ea77252488408e3754a011cdf2155e5c2af0c638ee88851ed6ab5f1fb5d11b",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.stayover.after.svg",
        "sha256": "0ae562716845abf897a1ecc706aa0ef83f2944bafc5222057ffdd4090f128e43",
        "actual_sha256": "0ae562716845abf897a1ecc706aa0ef83f2944bafc5222057ffdd4090f128e43",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-hotel-housekeeping-shift.dnd",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v7.json",
    "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
    "version_sha256": "b6534082c130e786f25f1512a9de708d7108f994a266937c2fed197de46efe5c",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-hotel-housekeeping-shift.dnd",
        "version_sha256": "b6534082c130e786f25f1512a9de708d7108f994a266937c2fed197de46efe5c",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:31:50.666Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "1",
        "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.dnd.p1.mp3",
        "sha256": "c514ab0eb0f72b0ed98672085813b296268bc59733cff5af7d4ead688ac0e3cd",
        "actual_sha256": "c514ab0eb0f72b0ed98672085813b296268bc59733cff5af7d4ead688ac0e3cd",
        "match": true
      },
      {
        "kind": "audio",
        "label": "2",
        "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.dnd.p2.mp3",
        "sha256": "cd5f71d4b26d35d1f64d862952b9594a59fdba6608654b94f5b87c94bcd60105",
        "actual_sha256": "cd5f71d4b26d35d1f64d862952b9594a59fdba6608654b94f5b87c94bcd60105",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix",
        "path": "scenes-au-wh-01/ambient-mix-v1/au-hotel-housekeeping-shift.dnd.p3.mix.mp3",
        "sha256": "79eb8efe24300fa2b63df642d44a00bbb0672e942ef94bf8fe172f8230be4652",
        "actual_sha256": "79eb8efe24300fa2b63df642d44a00bbb0672e942ef94bf8fe172f8230be4652",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.dnd.response.mp3",
        "sha256": "bfcf00a326e26154438865ebe7f153da89ac9cbfb85363caca025f4d15b11722",
        "actual_sha256": "bfcf00a326e26154438865ebe7f153da89ac9cbfb85363caca025f4d15b11722",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.dnd.before.svg",
        "sha256": "8713d3738a3e3ae8029514335840bfa5b7d66b7de6ede1f53c8163f070d1ee4f",
        "actual_sha256": "8713d3738a3e3ae8029514335840bfa5b7d66b7de6ede1f53c8163f070d1ee4f",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.dnd.after.svg",
        "sha256": "12b909cad608b494094c5f1c929ad9af52fcf85c045bfcb6f5e723dba4f27419",
        "actual_sha256": "12b909cad608b494094c5f1c929ad9af52fcf85c045bfcb6f5e723dba4f27419",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-hotel-housekeeping-shift.broken",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v7.json",
    "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
    "version_sha256": "ad58ec94398b7b6b649378a4fcbeec6ffd1e4ee5e99af6a0246cc49a21848697",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-hotel-housekeeping-shift.broken",
        "version_sha256": "ad58ec94398b7b6b649378a4fcbeec6ffd1e4ee5e99af6a0246cc49a21848697",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:37:44.453Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "1",
        "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.broken.p1.mp3",
        "sha256": "5de35cd3f7addf91cdee5fce8568b07edc08ca4bb616d441fc68a9318d868fb5",
        "actual_sha256": "5de35cd3f7addf91cdee5fce8568b07edc08ca4bb616d441fc68a9318d868fb5",
        "match": true
      },
      {
        "kind": "audio",
        "label": "2",
        "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.broken.p2.mp3",
        "sha256": "da94ba6b9466f1b0151a952492b10b8ee2a59e88afc1d5b1adce44ee24b10007",
        "actual_sha256": "da94ba6b9466f1b0151a952492b10b8ee2a59e88afc1d5b1adce44ee24b10007",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix",
        "path": "scenes-au-wh-01/ambient-mix-v1/au-hotel-housekeeping-shift.broken.p3.mix.mp3",
        "sha256": "3faa7aa066edf951ffd28d16bffb690ee8675938fbaf5ea992355adfc26c0457",
        "actual_sha256": "3faa7aa066edf951ffd28d16bffb690ee8675938fbaf5ea992355adfc26c0457",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.broken.response.mp3",
        "sha256": "07e63e2cfb1f3ddba0ad039da1913911da352ff18cf293a50862b7db1be2f485",
        "actual_sha256": "07e63e2cfb1f3ddba0ad039da1913911da352ff18cf293a50862b7db1be2f485",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.broken.before.svg",
        "sha256": "c2ea77252488408e3754a011cdf2155e5c2af0c638ee88851ed6ab5f1fb5d11b",
        "actual_sha256": "c2ea77252488408e3754a011cdf2155e5c2af0c638ee88851ed6ab5f1fb5d11b",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.broken.after.svg",
        "sha256": "e9356d7605d692314a393b4e8a9d2e659c9de1f8f91b27d0dfb2535ddae461ca",
        "actual_sha256": "e9356d7605d692314a393b4e8a9d2e659c9de1f8f91b27d0dfb2535ddae461ca",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-hotel-housekeeping-shift.towel",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v7.json",
    "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
    "version_sha256": "b219a4c07d872743541ff57966dccd825cf7112292ff3be850cbb18f0c983d26",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-hotel-housekeeping-shift.towel",
        "version_sha256": "b219a4c07d872743541ff57966dccd825cf7112292ff3be850cbb18f0c983d26",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:27:17.958Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "1",
        "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.towel.p1.mp3",
        "sha256": "f6cedc5373ce010fc8153e92c5d642e2760df8b753a3c75ea4a072a5d80f3cf8",
        "actual_sha256": "f6cedc5373ce010fc8153e92c5d642e2760df8b753a3c75ea4a072a5d80f3cf8",
        "match": true
      },
      {
        "kind": "audio",
        "label": "2",
        "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.towel.p2.mp3",
        "sha256": "7d260fc5c99ed2cbcb08b412b78f842ccdd215582cea95cd6a198fe0552d3034",
        "actual_sha256": "7d260fc5c99ed2cbcb08b412b78f842ccdd215582cea95cd6a198fe0552d3034",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix",
        "path": "scenes-au-wh-01/ambient-mix-v1/au-hotel-housekeeping-shift.towel.p3.mix.mp3",
        "sha256": "7ecee9d782c0f57e8464984e710e512dcf6c8797dd85da3dad272260401a0d2c",
        "actual_sha256": "7ecee9d782c0f57e8464984e710e512dcf6c8797dd85da3dad272260401a0d2c",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.towel.response.mp3",
        "sha256": "0bf328a0f8060bab5e2b42922a8a51c508a91cc59c537f0e79dbab88b79426f4",
        "actual_sha256": "0bf328a0f8060bab5e2b42922a8a51c508a91cc59c537f0e79dbab88b79426f4",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.towel.before.svg",
        "sha256": "2fabd0337e75382d162ed45f8808b82177ceef9d571cabbdd6339af6b02c4367",
        "actual_sha256": "2fabd0337e75382d162ed45f8808b82177ceef9d571cabbdd6339af6b02c4367",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.towel.after.svg",
        "sha256": "0378cbc8573a153773a549440eba9ba306930dbca960f1a676ecfb6158950b93",
        "actual_sha256": "0378cbc8573a153773a549440eba9ba306930dbca960f1a676ecfb6158950b93",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-hotel-housekeeping-shift.later",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v7.json",
    "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
    "version_sha256": "3b5e760dcb5ae1416df10804ff7d4e1b2a19fa9ea2e056e04f593d8924e9ccf7",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-hotel-housekeeping-shift.later",
        "version_sha256": "3b5e760dcb5ae1416df10804ff7d4e1b2a19fa9ea2e056e04f593d8924e9ccf7",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:38:15.452Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "1",
        "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.later.p1.mp3",
        "sha256": "2e6290ff1b3adcdb3b576813cced82ce35477b5bfdff2a618bc72978ecec971a",
        "actual_sha256": "2e6290ff1b3adcdb3b576813cced82ce35477b5bfdff2a618bc72978ecec971a",
        "match": true
      },
      {
        "kind": "audio",
        "label": "2",
        "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.later.p2.mp3",
        "sha256": "21ba4f2d1eafdeda85d2f2b5fe7ff7053287ab60dcd1908e36dd2cb796137618",
        "actual_sha256": "21ba4f2d1eafdeda85d2f2b5fe7ff7053287ab60dcd1908e36dd2cb796137618",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix",
        "path": "scenes-au-wh-01/ambient-mix-v1/au-hotel-housekeeping-shift.later.p3.mix.mp3",
        "sha256": "c1091dadcfe139c0f6fc159409f19c6565544930fa67973c6c284d6f5b09d7c0",
        "actual_sha256": "c1091dadcfe139c0f6fc159409f19c6565544930fa67973c6c284d6f5b09d7c0",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-wh-01/audio-dry-v1/au-hotel-housekeeping-shift.later.response.mp3",
        "sha256": "921b995f63017dcfecf752acdc9116e9f0d7c2018f2a7727d7f411fc0dee64b4",
        "actual_sha256": "921b995f63017dcfecf752acdc9116e9f0d7c2018f2a7727d7f411fc0dee64b4",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.later.before.svg",
        "sha256": "4553d0dc4fb75a93b3c2ef74ee6ee4353a812493b4b498dfadecca5ae8c2c4c6",
        "actual_sha256": "4553d0dc4fb75a93b3c2ef74ee6ee4353a812493b4b498dfadecca5ae8c2c4c6",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-hotel-housekeeping-shift.later.after.svg",
        "sha256": "82fbe4a1359d9ec2628cf475e6d4e8721d6777872aabb8463475d25629a137e8",
        "actual_sha256": "82fbe4a1359d9ec2628cf475e6d4e8721d6777872aabb8463475d25629a137e8",
        "match": true
      }
    ]
  }
]
```
