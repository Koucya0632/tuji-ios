# 餐廳外場（店員） — au-restaurant-floor-shift

**舊版固定來源，非可發布定稿。** 客群：澳洲打工；來源 `source-8766-snapshot.json` SHA-256 `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。下列原始欄位完整照錄，包含題前、問法、選項／回應及媒體引用，正選僅以來源可證資料為準；來源若未明示則不得推斷。題前和答後不可互換；視覺、語音、音床、權利、詞條及 App 時序均待核。後續決定高於本基底；逐題未對齊的新決定與待決問題必須合併後才能交付。

## au-restaurant-floor-shift.party-size

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.party-size.p1.mp3",
      "sha256": "f1932a8daf4900801e2fa4aa5ce78a8de7454023c486bd3aae6e5dade8317c35",
      "transcript_verified": "Two people, please.",
      "url": "/media/f1932a8daf4900801e2fa4aa5ce78a8de7454023c486bd3aae6e5dade8317c35"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.party-size.p2.mp3",
      "sha256": "bce3c3b1465650f9dd4cd4f6005147a7d8b6df57656ad554cea3f7a7f2645e14",
      "transcript_verified": "There are two of us.",
      "url": "/media/bce3c3b1465650f9dd4cd4f6005147a7d8b6df57656ad554cea3f7a7f2645e14"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-v1/au-restaurant-floor-shift.party-size.p3.mix.mp3",
      "sha256": "52e2949fd944b6bd8ab2eae946b6b5605734b82d7dcfac6ebcc000f2092fd51b",
      "transcript_verified": "A table for two, please.",
      "url": "/media/52e2949fd944b6bd8ab2eae946b6b5605734b82d7dcfac6ebcc000f2092fd51b"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.party-size.response.mp3",
      "sha256": "421b7cd9848e24429131c987be414e5f338189a843f68a0842ac6e1943e379fa",
      "transcript_verified": "Two people, sure.",
      "url": "/media/421b7cd9848e24429131c987be414e5f338189a843f68a0842ac6e1943e379fa"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你先詢問客人用餐人數，客人回答。",
  "disabled": false,
  "id": "au-restaurant-floor-shift.party-size",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.party-size.before.svg",
      "sha256": "d08bb595b3f55036d78ccc96bd8aada79a2e588f5cc30d5dd96011d669ffb8ff",
      "url": "/media/d08bb595b3f55036d78ccc96bd8aada79a2e588f5cc30d5dd96011d669ffb8ff"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.party-size.after.svg",
      "sha256": "e4594a4f57c318f30185543fb316f77ddee3138d6fb3bf5a581e71a25d6a4e16",
      "url": "/media/e4594a4f57c318f30185543fb316f77ddee3138d6fb3bf5a581e71a25d6a4e16"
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
        "zh_hans": "客人有两位",
        "zh_hant": "客人有兩位"
      },
      {
        "id": "b",
        "zh_hans": "客人有三位",
        "zh_hant": "客人有三位"
      },
      {
        "id": "c",
        "zh_hans": "客人要两份菜单",
        "zh_hant": "客人要兩份菜單"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "客人有两位。",
    "feedback_zh_hant": "客人有兩位。",
    "id": "au-restaurant-floor-shift.party-size",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "不得洩答或與題目設定衝突；畫面待製作、審查與實測。"
    },
    "meaning_zh_hant": "客人回答兩位",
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
        "id": "au-restaurant-floor-shift.party-size.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Two people, please.",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-restaurant-floor-shift.party-size.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "There are two of us.",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-restaurant-floor-shift.party-size.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "A table for two, please.",
        "voice": null
      }
    ],
    "pre_zh_hans": "你先询问客人用餐人数，客人回答。",
    "pre_zh_hant": "你先詢問客人用餐人數，客人回答。",
    "response": "Two people, sure.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "你先询问用餐人数，客人回答。",
      "zh_hant": "你先詢問用餐人數，客人回答。"
    },
    "response_zh_hans": "两位，好的。",
    "response_zh_hant": "兩位，好的。",
    "speaker": "客人",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "65ac8d96ac08df4d388ab66c727e4d3cd3a7f9a9ac286c76b40c8bdbdf7bcc3d"
}
```
## au-restaurant-floor-shift.menu

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.menu.p1.mp3",
      "sha256": "f2e2d816218efaa85a181d4a9215c0cedc05d8869c76a41a22cd9ad4b6f97b7d",
      "transcript_verified": "Could we have the menu, please?",
      "url": "/media/f2e2d816218efaa85a181d4a9215c0cedc05d8869c76a41a22cd9ad4b6f97b7d"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.menu.p2.mp3",
      "sha256": "4fb65c46b15ad9ce162cf99e805b0305108afeb5685964c49f238b3339c4dde3",
      "transcript_verified": "Can we get a menu?",
      "url": "/media/4fb65c46b15ad9ce162cf99e805b0305108afeb5685964c49f238b3339c4dde3"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-v1/au-restaurant-floor-shift.menu.p3.mix.mp3",
      "sha256": "58793a2304c95a6fef23a1a9a47c65b064eb0069fa64cbe311c2b8e5439e93b6",
      "transcript_verified": "May we have a menu, please?",
      "url": "/media/58793a2304c95a6fef23a1a9a47c65b064eb0069fa64cbe311c2b8e5439e93b6"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.menu.response.mp3",
      "sha256": "07b2edecaa9b69da875ed0db76461e19ed994fa52b879dadf3982a67971b1416",
      "transcript_verified": "Sure, here you are.",
      "url": "/media/07b2edecaa9b69da875ed0db76461e19ed994fa52b879dadf3982a67971b1416"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你在虛構餐廳外場工作。",
  "disabled": false,
  "id": "au-restaurant-floor-shift.menu",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.menu.before.svg",
      "sha256": "d465caeb33affdc719cf804bec484576de240fd5d3fe791bbf2b0c3258bbc49f",
      "url": "/media/d465caeb33affdc719cf804bec484576de240fd5d3fe791bbf2b0c3258bbc49f"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.menu.after.svg",
      "sha256": "a2ff97dea2e9d59f7353162a2d851287d06a518ffe39b273c6c2cd0df2fc84ab",
      "url": "/media/a2ff97dea2e9d59f7353162a2d851287d06a518ffe39b273c6c2cd0df2fc84ab"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "menu：本機候選為英文咖啡菜單及澳元符號，未見日本介面，非本題餐廳菜單；澳洲／雪梨適用性、正式 CDN 及實機未核准。",
      "learning": "zh-en",
      "missing_or_conditional": "",
      "recommended_candidates": [
        "menu"
      ]
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "客人要菜单",
        "zh_hant": "客人要菜單"
      },
      {
        "id": "b",
        "zh_hans": "客人要账单",
        "zh_hant": "客人要帳單"
      },
      {
        "id": "c",
        "zh_hans": "客人要水",
        "zh_hant": "客人要水"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "客人要菜单。",
    "feedback_zh_hant": "客人要菜單。",
    "id": "au-restaurant-floor-shift.menu",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "候選為咖啡菜單，不得作本餐廳菜單或題前答案；答後僅可標示不同場所的相關詞彙示意。"
    },
    "meaning_zh_hant": "客人要菜單",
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
        "id": "au-restaurant-floor-shift.menu.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Could we have the menu, please?",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-restaurant-floor-shift.menu.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Can we get a menu?",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-restaurant-floor-shift.menu.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "May we have a menu, please?",
        "voice": null
      }
    ],
    "pre_zh_hans": "你在虚构餐厅外场工作。",
    "pre_zh_hant": "你在虛構餐廳外場工作。",
    "response": "Sure, here you are.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "客人已入座。",
      "zh_hant": "客人已入座。"
    },
    "response_zh_hans": "好的，给您。",
    "response_zh_hant": "好的，給您。",
    "speaker": "客人",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "3d4876c1895e72e07752efa581185939b9f317f8a83a54b72a1175e94f4b39f0"
}
```
## au-restaurant-floor-shift.ready

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.ready.p1.mp3",
      "sha256": "28a07149b27507279d5523923e279ce5b436434bf520f16a328a924cb3f8327d",
      "transcript_verified": "We’re ready to order.",
      "url": "/media/28a07149b27507279d5523923e279ce5b436434bf520f16a328a924cb3f8327d"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.ready.p2.mp3",
      "sha256": "8a3bbe7f7edaa3458fd693e9a502e7f5ce578b9e628253fda780c0904677ee8c",
      "transcript_verified": "We’re ready to order now.",
      "url": "/media/8a3bbe7f7edaa3458fd693e9a502e7f5ce578b9e628253fda780c0904677ee8c"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-v1/au-restaurant-floor-shift.ready.p3.mix.mp3",
      "sha256": "f987ceba1027283bcaa2dbf53fc67f18a3eb7fc8ef60f91861847325e1334d3d",
      "transcript_verified": "We’d like to order now, please.",
      "url": "/media/f987ceba1027283bcaa2dbf53fc67f18a3eb7fc8ef60f91861847325e1334d3d"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.ready.response.mp3",
      "sha256": "c7cda0b7dbc95b4b9c71b2f9df56ad51fec50330741df9b38d1a525d41349da2",
      "transcript_verified": "Sure, what would you like?",
      "url": "/media/c7cda0b7dbc95b4b9c71b2f9df56ad51fec50330741df9b38d1a525d41349da2"
    }
  ],
  "batch": "scenes-au-wh-01",
  "candidate_revision": {
    "candidate_file_sha256": "41d4cbcb4c772bfb47cc96e8f8f85f3f17f72642ef11c8705992f5ed7fc09648",
    "candidate_path": "scenes-three-audiences/au-reveal-context-options-final-2026-12-03/candidates.json",
    "candidate_sha256": "d474cb653d9f5cf33e03a1f23bea072d5083e4fe720ba6495111604dbf0dc9e2",
    "scope": "isolated review proposal; not a learner state machine",
    "source_version_sha256": "1d60e27e1251281ec4b10ab34d92d8fd705d3718f039ae87b4c38ea1765da1bc",
    "unapproved": true
  },
  "context": "客人坐在餐桌旁看菜單。",
  "disabled": false,
  "id": "au-restaurant-floor-shift.ready",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.ready.before.svg",
      "sha256": "e6ff25a35871473cf4f9f9ee39037ac51eeae6454691c08305f79e369d334260",
      "url": "/media/e6ff25a35871473cf4f9f9ee39037ac51eeae6454691c08305f79e369d334260"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.ready.after.svg",
      "sha256": "67634afe98eb1b728e3ae8f05dc32488ec63702c987cb7e500bf633750698792",
      "url": "/media/67634afe98eb1b728e3ae8f05dc32488ec63702c987cb7e500bf633750698792"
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
        "zh-Hans": "客人准备点餐",
        "zh-Hant": "客人準備點餐"
      },
      {
        "id": "not-ready",
        "zh-Hans": "客人还在看菜单，尚未准备点餐",
        "zh-Hant": "客人還在看菜單，尚未準備點餐"
      },
      {
        "id": "finished",
        "zh-Hans": "客人已完成点餐，现在不再点餐",
        "zh-Hant": "客人已完成點餐，現在不再點餐"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "客人准备点餐。",
    "feedback_zh_hant": "客人準備點餐。",
    "id": "au-restaurant-floor-shift.ready",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "不得洩答或與題目設定衝突；畫面待製作、審查與實測。"
    },
    "meaning_zh_hant": "客人準備點餐",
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
        "id": "au-restaurant-floor-shift.ready.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "We’re ready to order.",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-restaurant-floor-shift.ready.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "We’re ready to order now.",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-restaurant-floor-shift.ready.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "We’d like to order now, please.",
        "voice": null
      }
    ],
    "pre_zh_hans": "客人坐在餐桌旁看菜单。",
    "pre_zh_hant": "客人坐在餐桌旁看菜單。",
    "response": "Sure, what would you like?",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "客人正在看菜单。",
      "zh_hant": "客人正在看菜單。"
    },
    "response_zh_hans": "好的，请问想点什么？",
    "response_zh_hant": "好的，請問想點什麼？",
    "speaker": "客人",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "0dc115dd8b4a8caf2e4487406d98c5a0d7a902736def0dedde4b0fd837cf0536"
}
```
## au-restaurant-floor-shift.tap-water

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.tap-water.p1.mp3",
      "sha256": "0f217127f3ec41c5d96791343d0e9d89e39944ebce69a134e1e0cbd1879c393f",
      "transcript_verified": "Could we have some tap water, please?",
      "url": "/media/0f217127f3ec41c5d96791343d0e9d89e39944ebce69a134e1e0cbd1879c393f"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.tap-water.p2.mp3",
      "sha256": "95190a554f72e797d4e6973c19c8dc2132e2ff83690dc77b81214b82e92c3397",
      "transcript_verified": "Can we get tap water, please?",
      "url": "/media/95190a554f72e797d4e6973c19c8dc2132e2ff83690dc77b81214b82e92c3397"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-v1/au-restaurant-floor-shift.tap-water.p3.mix.mp3",
      "sha256": "4e08626dc04f55bbe97a7cf459f3c5bfb91931c8296c184b1ab24c10d8f7075e",
      "transcript_verified": "Some tap water, please.",
      "url": "/media/4e08626dc04f55bbe97a7cf459f3c5bfb91931c8296c184b1ab24c10d8f7075e"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.tap-water.response.mp3",
      "sha256": "fc9dc3386594bc2b4ccf200f01c57da74a2f42d6a521927401722ba29a764713",
      "transcript_verified": "Certainly.",
      "url": "/media/fc9dc3386594bc2b4ccf200f01c57da74a2f42d6a521927401722ba29a764713"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你在虛構餐廳外場工作。",
  "disabled": false,
  "id": "au-restaurant-floor-shift.tap-water",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.tap-water.before.svg",
      "sha256": "d465caeb33affdc719cf804bec484576de240fd5d3fe791bbf2b0c3258bbc49f",
      "url": "/media/d465caeb33affdc719cf804bec484576de240fd5d3fe791bbf2b0c3258bbc49f"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.tap-water.after.svg",
      "sha256": "e15f24fe4ba81f6d5a3dc897f9f297aa18e13194c8c8c714f88e0e0cf224c269",
      "url": "/media/e15f24fe4ba81f6d5a3dc897f9f297aa18e13194c8c8c714f88e0e0cf224c269"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "本題無已核實候選圖片；澳洲／雪梨適用性及是否誤用日本外觀待取得實圖後確認，缺詞由圖鑑流程查重。",
      "learning": "zh-en",
      "missing_or_conditional": "tap water 詞條及澳洲用水圖待圖鑑查重。",
      "recommended_candidates": []
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "客人要自来水",
        "zh_hant": "客人要自來水"
      },
      {
        "id": "b",
        "zh_hans": "客人要气泡水",
        "zh_hant": "客人要氣泡水"
      },
      {
        "id": "c",
        "zh_hans": "客人要热茶",
        "zh_hant": "客人要熱茶"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "客人要自来水。",
    "feedback_zh_hant": "客人要自來水。",
    "id": "au-restaurant-floor-shift.tap-water",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "不得洩答或與題目設定衝突；畫面待製作、審查與實測。"
    },
    "meaning_zh_hant": "客人要自來水",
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
        "id": "au-restaurant-floor-shift.tap-water.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Could we have some tap water, please?",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-restaurant-floor-shift.tap-water.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Can we get tap water, please?",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-restaurant-floor-shift.tap-water.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "Some tap water, please.",
        "voice": null
      }
    ],
    "pre_zh_hans": "你在虚构餐厅外场工作。",
    "pre_zh_hant": "你在虛構餐廳外場工作。",
    "response": "Certainly.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "客人已入座。",
      "zh_hant": "客人已入座。"
    },
    "response_zh_hans": "好的。",
    "response_zh_hant": "好的。",
    "speaker": "客人",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "7598b29fb1d447d1291885b97ec95c73177cef692925c1affb1a09a018f66919"
}
```
## au-restaurant-floor-shift.split-bill

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.split-bill.p1.mp3",
      "sha256": "8f2091c5630fc1dc873adea299c63b464f91e381a2aab960161d70edb0164ac8",
      "transcript_verified": "Can we pay separately?",
      "url": "/media/8f2091c5630fc1dc873adea299c63b464f91e381a2aab960161d70edb0164ac8"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.split-bill.p2.mp3",
      "sha256": "1c9d8d3740b8815d4c2686379885234bd4063abb67a30027aa481dc84b3fb7d6",
      "transcript_verified": "Could we split the bill, please?",
      "url": "/media/1c9d8d3740b8815d4c2686379885234bd4063abb67a30027aa481dc84b3fb7d6"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-v1/au-restaurant-floor-shift.split-bill.p3.mix.mp3",
      "sha256": "d786d22aab98a3bd914d5049bd82b5b326e054aadab89b9613fc8eaad94437b5",
      "transcript_verified": "Can we each pay separately?",
      "url": "/media/d786d22aab98a3bd914d5049bd82b5b326e054aadab89b9613fc8eaad94437b5"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.split-bill.response.mp3",
      "sha256": "dde0e8ee838563ab2f7d0acda49a3c1d5e028d1e8ce094699fc183aa6964e3fb",
      "transcript_verified": "Sure, I’ll help you with that.",
      "url": "/media/dde0e8ee838563ab2f7d0acda49a3c1d5e028d1e8ce094699fc183aa6964e3fb"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你在虛構餐廳外場工作。",
  "disabled": false,
  "id": "au-restaurant-floor-shift.split-bill",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.split-bill.before.svg",
      "sha256": "d465caeb33affdc719cf804bec484576de240fd5d3fe791bbf2b0c3258bbc49f",
      "url": "/media/d465caeb33affdc719cf804bec484576de240fd5d3fe791bbf2b0c3258bbc49f"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.split-bill.after.svg",
      "sha256": "40cb9b29ab59e43c235734503fb6b237b530027a43bbc41b0945747449b3fa25",
      "url": "/media/40cb9b29ab59e43c235734503fb6b237b530027a43bbc41b0945747449b3fa25"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "本題無已核實候選圖片；澳洲／雪梨適用性及是否誤用日本外觀待取得實圖後確認，缺詞由圖鑑流程查重。",
      "learning": "zh-en",
      "missing_or_conditional": "split the bill 詞條待查重。",
      "recommended_candidates": []
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "客人要分开付款",
        "zh_hant": "客人要分開付款"
      },
      {
        "id": "b",
        "zh_hans": "客人要合并账单",
        "zh_hant": "客人要合併帳單"
      },
      {
        "id": "c",
        "zh_hans": "客人要再点餐",
        "zh_hant": "客人要再點餐"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "客人要分开付款。",
    "feedback_zh_hant": "客人要分開付款。",
    "id": "au-restaurant-floor-shift.split-bill",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "不得洩答或與題目設定衝突；畫面待製作、審查與實測。"
    },
    "meaning_zh_hant": "客人要分開付款",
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
        "id": "au-restaurant-floor-shift.split-bill.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Can we pay separately?",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-restaurant-floor-shift.split-bill.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Could we split the bill, please?",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-restaurant-floor-shift.split-bill.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "Can we each pay separately?",
        "voice": null
      }
    ],
    "pre_zh_hans": "你在虚构餐厅外场工作。",
    "pre_zh_hant": "你在虛構餐廳外場工作。",
    "response": "Sure, I’ll help you with that.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "客人准备结账。",
      "zh_hant": "客人準備結帳。"
    },
    "response_zh_hans": "好的，我来协助。",
    "response_zh_hant": "好的，我來協助。",
    "speaker": "客人",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "d41123265a1dad75b856e1c897e8aff50a8fb47097b98e6b96806e77ea30e4ec"
}
```
## au-restaurant-floor-shift.gluten

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.gluten.p1.mp3",
      "sha256": "123304249fe399969e6e6f0dbfbebaaaa58b69b5828fbfabed872c5b671c2fd8",
      "transcript_verified": "Does this dish contain gluten?",
      "url": "/media/123304249fe399969e6e6f0dbfbebaaaa58b69b5828fbfabed872c5b671c2fd8"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.gluten.p2.mp3",
      "sha256": "ff35802345a2010dbf7c1664c166f191ef79aef49c80cfe606ce32c7bd2e2f2c",
      "transcript_verified": "Is there gluten in this dish?",
      "url": "/media/ff35802345a2010dbf7c1664c166f191ef79aef49c80cfe606ce32c7bd2e2f2c"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-v1/au-restaurant-floor-shift.gluten.p3.mix.mp3",
      "sha256": "9f9ca5d6de2833e27f17bc9d6d2d75ba81c32123f8283f4353690b67348faca7",
      "transcript_verified": "Does this have any gluten in it?",
      "url": "/media/9f9ca5d6de2833e27f17bc9d6d2d75ba81c32123f8283f4353690b67348faca7"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.gluten.response.mp3",
      "sha256": "c0a22cffa4b9de9fe77ae9c4fd02c9ca42ed40cb5c5861f7b7852622e875f3b9",
      "transcript_verified": "I’ll check with the kitchen.",
      "url": "/media/c0a22cffa4b9de9fe77ae9c4fd02c9ca42ed40cb5c5861f7b7852622e875f3b9"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "客人指著菜單中的一道菜。",
  "disabled": false,
  "id": "au-restaurant-floor-shift.gluten",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.gluten.before.svg",
      "sha256": "36e2ebb960984f401d432988c78bc9c84f674fdb1eb4e1faba1cca46a548d42f",
      "url": "/media/36e2ebb960984f401d432988c78bc9c84f674fdb1eb4e1faba1cca46a548d42f"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.gluten.after.svg",
      "sha256": "7f7085ec3c0e2f3ad29cb43d940e67dcdf114e52ad5a8a41ab90191e98d82190",
      "url": "/media/7f7085ec3c0e2f3ad29cb43d940e67dcdf114e52ad5a8a41ab90191e98d82190"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "本題無已核實候選圖片；澳洲／雪梨適用性及是否誤用日本外觀待取得實圖後確認，缺詞由圖鑑流程查重。",
      "learning": "zh-en",
      "missing_or_conditional": "gluten 詞條待查重；不判斷、保證菜餚或交叉接觸安全。",
      "recommended_candidates": []
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "这道菜是否含麸质",
        "zh_hant": "這道菜是否含麩質"
      },
      {
        "id": "b",
        "zh_hans": "这道菜是否有辣",
        "zh_hant": "這道菜是否有辣"
      },
      {
        "id": "c",
        "zh_hans": "这道菜多少钱",
        "zh_hant": "這道菜多少錢"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "这道菜是否含麸质。",
    "feedback_zh_hant": "這道菜是否含麩質。",
    "id": "au-restaurant-floor-shift.gluten",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "不得洩答或與題目設定衝突；畫面待製作、審查與實測。"
    },
    "meaning_zh_hant": "客人詢問這道菜是否含麩質",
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
        "id": "au-restaurant-floor-shift.gluten.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Does this dish contain gluten?",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-restaurant-floor-shift.gluten.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Is there gluten in this dish?",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-restaurant-floor-shift.gluten.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "Does this have any gluten in it?",
        "voice": null
      }
    ],
    "pre_zh_hans": "客人指着菜单中的一道菜。",
    "pre_zh_hant": "客人指著菜單中的一道菜。",
    "response": "I’ll check with the kitchen.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "客人指着菜单上某道菜；你不知道其成分。",
      "zh_hant": "客人指著菜單上某道菜；你不知道其成分。"
    },
    "response_zh_hans": "我去问厨房。",
    "response_zh_hant": "我去問廚房。",
    "speaker": "客人",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "e2fa1e1c2310d1b18aa619af2685d8e316f3c5d05950c2821ca87e98a9bb6233"
}
```
## au-restaurant-floor-shift.table-ready

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.table-ready.p1.mp3",
      "sha256": "505a581e074366fd8c04087765900c60e85671bc1a7d20cb536bb4203de4767a",
      "transcript_verified": "Table four is ready to order.",
      "url": "/media/505a581e074366fd8c04087765900c60e85671bc1a7d20cb536bb4203de4767a"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.table-ready.p2.mp3",
      "sha256": "18eb8abbfddcdedf40927c194befae25426cc1bbf45414596c2685351a32ab1b",
      "transcript_verified": "Table four is ready to place their order.",
      "url": "/media/18eb8abbfddcdedf40927c194befae25426cc1bbf45414596c2685351a32ab1b"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-v1/au-restaurant-floor-shift.table-ready.p3.mix.mp3",
      "sha256": "20f7bb3df8fac48638909fe0ae3c38638de5b948fc74dc741d017ef807197b5c",
      "transcript_verified": "The guests at table four are ready to order.",
      "url": "/media/20f7bb3df8fac48638909fe0ae3c38638de5b948fc74dc741d017ef807197b5c"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.table-ready.response.mp3",
      "sha256": "573c5f19297c77b2614ceed779de2082aaa5a093ef1e39ad6f6666c5a23e664b",
      "transcript_verified": "I’ll go to table four.",
      "url": "/media/573c5f19297c77b2614ceed779de2082aaa5a093ef1e39ad6f6666c5a23e664b"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你在外場；四張桌子的桌號牌清楚可見。",
  "disabled": false,
  "id": "au-restaurant-floor-shift.table-ready",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.table-ready.before.svg",
      "sha256": "586abad115dbcd753361f181b9ee5ff3deb00889760584d9ecc596bca64a9b2b",
      "url": "/media/586abad115dbcd753361f181b9ee5ff3deb00889760584d9ecc596bca64a9b2b"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.table-ready.after.svg",
      "sha256": "ae3e1b167906b6d09dd67ec0f4c0210b1500d2c368efa165eac9bb6da31e87d9",
      "url": "/media/ae3e1b167906b6d09dd67ec0f4c0210b1500d2c368efa165eac9bb6da31e87d9"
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
        "zh_hans": "四号桌准备点餐",
        "zh_hant": "四號桌準備點餐"
      },
      {
        "id": "b",
        "zh_hans": "四号桌准备离开",
        "zh_hant": "四號桌準備離開"
      },
      {
        "id": "c",
        "zh_hans": "五号桌准备点餐",
        "zh_hant": "五號桌準備點餐"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "四号桌准备点餐。",
    "feedback_zh_hant": "四號桌準備點餐。",
    "id": "au-restaurant-floor-shift.table-ready",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "需可辨識桌號，但題前不得標示四號桌已可點餐；答後才標示。"
    },
    "meaning_zh_hant": "經理說四號桌準備點餐",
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
        "id": "au-restaurant-floor-shift.table-ready.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Table four is ready to order.",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-restaurant-floor-shift.table-ready.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Table four is ready to place their order.",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-restaurant-floor-shift.table-ready.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "The guests at table four are ready to order.",
        "voice": null
      }
    ],
    "pre_zh_hans": "你在外场；四张桌子的桌号牌清楚可见。",
    "pre_zh_hant": "你在外場；四張桌子的桌號牌清楚可見。",
    "response": "I’ll go to table four.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "你在外场；桌号牌清楚显示各桌号。",
      "zh_hant": "你在外場；桌號牌清楚顯示各桌號。"
    },
    "response_zh_hans": "我去四号桌。",
    "response_zh_hant": "我去四號桌。",
    "speaker": "經理",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "b43cb925ac901b5f544bc3039c00452de21a493921113060d5b51a50d39d764f"
}
```

## 後續採用的角色文案項目

整項採用範圍以固定來源為準，並非 UI 已接線或逐語母語驗收；來源合併候選 SHA `4777c62de2c80505f83f7b7a35d0af01f77ffe7df7e23b56b0602264519b055f`。

```json
{
  "source_pointer": "/0",
  "original_data_item": {
    "title": "新增角色與中性提示",
    "source": "native-au-speaker-extensions-2026-12-11/使用者待確認.md",
    "sha256": "426510e3ea21e9ee14bbfbfab104177fb09c414aa77e04d35750f58993a6a383",
    "text": "# 澳洲場面新增角色文字\n\n這兩組是新加的介面文字，請由使用者確認；不是正式場面資料，也不代表內容已經上線。\n\n| 原稿角色 | 繁體中文 | 簡體中文 | 英文 | 日文 |\n| --- | --- | --- | --- | --- |\n| 合租主租客 | 主租客 | 主租客 | Head tenant | 主たる借り手 |\n| 餐廳經理 | 餐廳經理 | 餐厅经理 | Restaurant manager | レストランのマネージャー |\n\n兩種角色的 iOS 聽辨提示採「對方說了什麼？」（简中：对方说了什么？；英文：What did they say?；日文：何と言いましたか？），可涵蓋提問與陳述。餐廳其餘六題沿用已存在的「客人」角色。既有「店長」文字及既有審稿保留。\n"
  },
  "export_decision": {
    "title": "新增角色與中性提示",
    "source": "native-au-speaker-extensions-2026-12-11/使用者待確認.md",
    "sha256": "426510e3ea21e9ee14bbfbfab104177fb09c414aa77e04d35750f58993a6a383",
    "decision": "採用",
    "comment": ""
  },
  "decision_scope": "item-level source version; not proof each language was individually reviewed"
}
```

## 後續採用的角色文案項目

整項採用範圍以固定來源為準，並非 UI 已接線或逐語母語驗收；來源合併候選 SHA `4777c62de2c80505f83f7b7a35d0af01f77ffe7df7e23b56b0602264519b055f`。

```json
{
  "source_pointer": "/1",
  "original_data_item": {
    "title": "客人聽辨提示",
    "source": "native-customer-prompt-fix-2026-12-11/README.md",
    "sha256": "5040d05014c1c2a43ac898430a641f0a1a99ee3428e5e77c5092685e45a24244",
    "text": "iOS 非 staged `customer` 的提示改為中性的「客人說了什麼？」；四語新文案為繁中「客人說了什麼？」、簡中「顾客说了什么？」、英文 “What did the customer say?”、日文「お客さんは何と言いましたか？」。這是待使用者確認的新增文案；舊字串保留，既有角色未改。"
  },
  "export_decision": {
    "title": "客人聽辨提示",
    "source": "native-customer-prompt-fix-2026-12-11/README.md",
    "sha256": "5040d05014c1c2a43ac898430a641f0a1a99ee3428e5e77c5092685e45a24244",
    "decision": "採用",
    "comment": ""
  },
  "decision_scope": "item-level source version; not proof each language was individually reviewed"
}
```

## 澳洲日文字幕：已採用版本限定

使用者原始匯出之日文文字 accept，僅限下列題 ID、來源版本、音軌索引或畫面版；收件 SHA `81e2b37945974570040793cc14b6729e97b0aa06df9963daeb763bde0debe4ba`。不得自動移轉到其他題版或較新實景；原候選的待審標籤由此同版收件覆蓋，其餘權利、母語、時序與 App 不因此通過。畫面文字先維持答後及時序封鎖；未核對音訊播放，既有免重聽保持原範圍。

```json
[
  {
    "question_id": "au-restaurant-floor-shift.party-size",
    "source_version": "65ac8d96ac08df4d388ab66c727e4d3cd3a7f9a9ac286c76b40c8bdbdf7bcc3d",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Two people, please.",
    "ja_accepted": "2人です。",
    "source_pointer": "/4/scenes/3/questions/0/review_text/phrasings/0",
    "audio_sha256": "f1932a8daf4900801e2fa4aa5ce78a8de7454023c486bd3aae6e5dade8317c35",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.party-size",
    "source_version": "65ac8d96ac08df4d388ab66c727e4d3cd3a7f9a9ac286c76b40c8bdbdf7bcc3d",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "There are two of us.",
    "ja_accepted": "2人です。",
    "source_pointer": "/4/scenes/3/questions/0/review_text/phrasings/1",
    "audio_sha256": "bce3c3b1465650f9dd4cd4f6005147a7d8b6df57656ad554cea3f7a7f2645e14",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.party-size",
    "source_version": "65ac8d96ac08df4d388ab66c727e4d3cd3a7f9a9ac286c76b40c8bdbdf7bcc3d",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "A table for two, please.",
    "ja_accepted": "2人席をお願いします。",
    "source_pointer": "/4/scenes/3/questions/0/review_text/phrasings/2",
    "audio_sha256": "52e2949fd944b6bd8ab2eae946b6b5605734b82d7dcfac6ebcc000f2092fd51b",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.party-size",
    "source_version": "65ac8d96ac08df4d388ab66c727e4d3cd3a7f9a9ac286c76b40c8bdbdf7bcc3d",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Two people, sure.",
    "ja_accepted": "2名様ですね。",
    "source_pointer": "/4/scenes/3/questions/0/review_text/response",
    "audio_sha256": "421b7cd9848e24429131c987be414e5f338189a843f68a0842ac6e1943e379fa",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.menu",
    "source_version": "3d4876c1895e72e07752efa581185939b9f317f8a83a54b72a1175e94f4b39f0",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Could we have the menu, please?",
    "ja_accepted": "メニューをいただけますか。",
    "source_pointer": "/4/scenes/3/questions/1/review_text/phrasings/0",
    "audio_sha256": "f2e2d816218efaa85a181d4a9215c0cedc05d8869c76a41a22cd9ad4b6f97b7d",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.menu",
    "source_version": "3d4876c1895e72e07752efa581185939b9f317f8a83a54b72a1175e94f4b39f0",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Can we get a menu?",
    "ja_accepted": "メニューをもらえますか。",
    "source_pointer": "/4/scenes/3/questions/1/review_text/phrasings/1",
    "audio_sha256": "4fb65c46b15ad9ce162cf99e805b0305108afeb5685964c49f238b3339c4dde3",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.menu",
    "source_version": "3d4876c1895e72e07752efa581185939b9f317f8a83a54b72a1175e94f4b39f0",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "May we have a menu, please?",
    "ja_accepted": "メニューをいただけますか。",
    "source_pointer": "/4/scenes/3/questions/1/review_text/phrasings/2",
    "audio_sha256": "58793a2304c95a6fef23a1a9a47c65b064eb0069fa64cbe311c2b8e5439e93b6",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.menu",
    "source_version": "3d4876c1895e72e07752efa581185939b9f317f8a83a54b72a1175e94f4b39f0",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Sure, here you are.",
    "ja_accepted": "はい、どうぞ。",
    "source_pointer": "/4/scenes/3/questions/1/review_text/response",
    "audio_sha256": "07b2edecaa9b69da875ed0db76461e19ed994fa52b879dadf3982a67971b1416",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.ready",
    "source_version": "0dc115dd8b4a8caf2e4487406d98c5a0d7a902736def0dedde4b0fd837cf0536",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "We’re ready to order.",
    "ja_accepted": "注文をお願いします。",
    "source_pointer": "/4/scenes/3/questions/2/review_text/phrasings/0",
    "audio_sha256": "28a07149b27507279d5523923e279ce5b436434bf520f16a328a924cb3f8327d",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.ready",
    "source_version": "0dc115dd8b4a8caf2e4487406d98c5a0d7a902736def0dedde4b0fd837cf0536",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "We’re ready to order now.",
    "ja_accepted": "注文をお願いします。",
    "source_pointer": "/4/scenes/3/questions/2/review_text/phrasings/1",
    "audio_sha256": "8a3bbe7f7edaa3458fd693e9a502e7f5ce578b9e628253fda780c0904677ee8c",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.ready",
    "source_version": "0dc115dd8b4a8caf2e4487406d98c5a0d7a902736def0dedde4b0fd837cf0536",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "We’d like to order now, please.",
    "ja_accepted": "注文をお願いします。",
    "source_pointer": "/4/scenes/3/questions/2/review_text/phrasings/2",
    "audio_sha256": "f987ceba1027283bcaa2dbf53fc67f18a3eb7fc8ef60f91861847325e1334d3d",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.ready",
    "source_version": "0dc115dd8b4a8caf2e4487406d98c5a0d7a902736def0dedde4b0fd837cf0536",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Sure, what would you like?",
    "ja_accepted": "はい、ご注文は何になさいますか。",
    "source_pointer": "/4/scenes/3/questions/2/review_text/response",
    "audio_sha256": "c7cda0b7dbc95b4b9c71b2f9df56ad51fec50330741df9b38d1a525d41349da2",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.tap-water",
    "source_version": "7598b29fb1d447d1291885b97ec95c73177cef692925c1affb1a09a018f66919",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Could we have some tap water, please?",
    "ja_accepted": "水道水をいただけますか。",
    "source_pointer": "/4/scenes/3/questions/3/review_text/phrasings/0",
    "audio_sha256": "0f217127f3ec41c5d96791343d0e9d89e39944ebce69a134e1e0cbd1879c393f",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.tap-water",
    "source_version": "7598b29fb1d447d1291885b97ec95c73177cef692925c1affb1a09a018f66919",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Can we get tap water, please?",
    "ja_accepted": "水道水をもらえますか。",
    "source_pointer": "/4/scenes/3/questions/3/review_text/phrasings/1",
    "audio_sha256": "95190a554f72e797d4e6973c19c8dc2132e2ff83690dc77b81214b82e92c3397",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.tap-water",
    "source_version": "7598b29fb1d447d1291885b97ec95c73177cef692925c1affb1a09a018f66919",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Some tap water, please.",
    "ja_accepted": "水道水をお願いします。",
    "source_pointer": "/4/scenes/3/questions/3/review_text/phrasings/2",
    "audio_sha256": "4e08626dc04f55bbe97a7cf459f3c5bfb91931c8296c184b1ab24c10d8f7075e",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.tap-water",
    "source_version": "7598b29fb1d447d1291885b97ec95c73177cef692925c1affb1a09a018f66919",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Certainly.",
    "ja_accepted": "かしこまりました。",
    "source_pointer": "/4/scenes/3/questions/3/review_text/response",
    "audio_sha256": "fc9dc3386594bc2b4ccf200f01c57da74a2f42d6a521927401722ba29a764713",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.split-bill",
    "source_version": "d41123265a1dad75b856e1c897e8aff50a8fb47097b98e6b96806e77ea30e4ec",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Can we pay separately?",
    "ja_accepted": "別々に払えますか。",
    "source_pointer": "/4/scenes/3/questions/4/review_text/phrasings/0",
    "audio_sha256": "8f2091c5630fc1dc873adea299c63b464f91e381a2aab960161d70edb0164ac8",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.split-bill",
    "source_version": "d41123265a1dad75b856e1c897e8aff50a8fb47097b98e6b96806e77ea30e4ec",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Could we split the bill, please?",
    "ja_accepted": "お会計を分けてもらえますか。",
    "source_pointer": "/4/scenes/3/questions/4/review_text/phrasings/1",
    "audio_sha256": "1c9d8d3740b8815d4c2686379885234bd4063abb67a30027aa481dc84b3fb7d6",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.split-bill",
    "source_version": "d41123265a1dad75b856e1c897e8aff50a8fb47097b98e6b96806e77ea30e4ec",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Can we each pay separately?",
    "ja_accepted": "それぞれ別々に払えますか。",
    "source_pointer": "/4/scenes/3/questions/4/review_text/phrasings/2",
    "audio_sha256": "d786d22aab98a3bd914d5049bd82b5b326e054aadab89b9613fc8eaad94437b5",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.split-bill",
    "source_version": "d41123265a1dad75b856e1c897e8aff50a8fb47097b98e6b96806e77ea30e4ec",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Sure, I’ll help you with that.",
    "ja_accepted": "はい、対応します。",
    "source_pointer": "/4/scenes/3/questions/4/review_text/response",
    "audio_sha256": "dde0e8ee838563ab2f7d0acda49a3c1d5e028d1e8ce094699fc183aa6964e3fb",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.gluten",
    "source_version": "e2fa1e1c2310d1b18aa619af2685d8e316f3c5d05950c2821ca87e98a9bb6233",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Does this dish contain gluten?",
    "ja_accepted": "この料理にはグルテンが含まれていますか。",
    "source_pointer": "/4/scenes/3/questions/5/review_text/phrasings/0",
    "audio_sha256": "123304249fe399969e6e6f0dbfbebaaaa58b69b5828fbfabed872c5b671c2fd8",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.gluten",
    "source_version": "e2fa1e1c2310d1b18aa619af2685d8e316f3c5d05950c2821ca87e98a9bb6233",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Is there gluten in this dish?",
    "ja_accepted": "この料理にはグルテンが含まれていますか。",
    "source_pointer": "/4/scenes/3/questions/5/review_text/phrasings/1",
    "audio_sha256": "ff35802345a2010dbf7c1664c166f191ef79aef49c80cfe606ce32c7bd2e2f2c",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.gluten",
    "source_version": "e2fa1e1c2310d1b18aa619af2685d8e316f3c5d05950c2821ca87e98a9bb6233",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Does this have any gluten in it?",
    "ja_accepted": "これにはグルテンが含まれていますか。",
    "source_pointer": "/4/scenes/3/questions/5/review_text/phrasings/2",
    "audio_sha256": "9f9ca5d6de2833e27f17bc9d6d2d75ba81c32123f8283f4353690b67348faca7",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.gluten",
    "source_version": "e2fa1e1c2310d1b18aa619af2685d8e316f3c5d05950c2821ca87e98a9bb6233",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "I’ll check with the kitchen.",
    "ja_accepted": "キッチンに確認します。",
    "source_pointer": "/4/scenes/3/questions/5/review_text/response",
    "audio_sha256": "c0a22cffa4b9de9fe77ae9c4fd02c9ca42ed40cb5c5861f7b7852622e875f3b9",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.table-ready",
    "source_version": "b43cb925ac901b5f544bc3039c00452de21a493921113060d5b51a50d39d764f",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Table four is ready to order.",
    "ja_accepted": "4番テーブルのお客様が注文できる状態です。",
    "source_pointer": "/4/scenes/3/questions/6/review_text/phrasings/0",
    "audio_sha256": "505a581e074366fd8c04087765900c60e85671bc1a7d20cb536bb4203de4767a",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.table-ready",
    "source_version": "b43cb925ac901b5f544bc3039c00452de21a493921113060d5b51a50d39d764f",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Table four is ready to place their order.",
    "ja_accepted": "4番テーブルのお客様が注文できる状態です。",
    "source_pointer": "/4/scenes/3/questions/6/review_text/phrasings/1",
    "audio_sha256": "18eb8abbfddcdedf40927c194befae25426cc1bbf45414596c2685351a32ab1b",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.table-ready",
    "source_version": "b43cb925ac901b5f544bc3039c00452de21a493921113060d5b51a50d39d764f",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "The guests at table four are ready to order.",
    "ja_accepted": "4番テーブルのお客様が注文できる状態です。",
    "source_pointer": "/4/scenes/3/questions/6/review_text/phrasings/2",
    "audio_sha256": "20f7bb3df8fac48638909fe0ae3c38638de5b948fc74dc741d017ef807197b5c",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-restaurant-floor-shift.table-ready",
    "source_version": "b43cb925ac901b5f544bc3039c00452de21a493921113060d5b51a50d39d764f",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "I’ll go to table four.",
    "ja_accepted": "4番テーブルに行きます。",
    "source_pointer": "/4/scenes/3/questions/6/review_text/response",
    "audio_sha256": "573c5f19297c77b2614ceed779de2082aaa5a093ef1e39ad6f6666c5a23e664b",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-restaurant-subtitle-review-v1.json",
    "review_sha256": "adc479bc62a2814b8d4584b09d934afc1cc2b939d1ee5a03a6e29a565bde9043",
    "candidate_sha256": "fe76bcecbfb9a91f7f920216de6b38aeaf87aad6ae1cdbc80a350c4be85bf5f8",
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
    "question_id": "au-restaurant-floor-shift.party-size",
    "source_version": "65ac8d96ac08df4d388ab66c727e4d3cd3a7f9a9ac286c76b40c8bdbdf7bcc3d",
    "review_version_sha256": "75300ccc8bc3afc71424507914614b5a33d0f8b66de09d264de60ea58e8c6dfc",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-restaurant-floor-realistic-v2-review.json",
    "original_sha256": "69eca8ba2c574af6464a96e43a1e5a829a99f69fa2c6c59dd46d2996c93e9403",
    "page": "au-restaurant-floor-realistic-v2-2026-12-04",
    "page_data_sha256": "11256a76742a507d64a08cab669321c25da02d25b78be716b20c904e59c3bea6",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-restaurant-floor-shift.menu",
    "source_version": "3d4876c1895e72e07752efa581185939b9f317f8a83a54b72a1175e94f4b39f0",
    "review_version_sha256": "0c7857ebcc9d4b5917e0b964a9b3c128b3bae90d1b5e0b08fbfc8c3cb99d211c",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-restaurant-floor-realistic-v2-review.json",
    "original_sha256": "69eca8ba2c574af6464a96e43a1e5a829a99f69fa2c6c59dd46d2996c93e9403",
    "page": "au-restaurant-floor-realistic-v2-2026-12-04",
    "page_data_sha256": "11256a76742a507d64a08cab669321c25da02d25b78be716b20c904e59c3bea6",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-restaurant-floor-shift.ready",
    "source_version": "0dc115dd8b4a8caf2e4487406d98c5a0d7a902736def0dedde4b0fd837cf0536",
    "review_version_sha256": "fcf9f5cb442e591f735d93f2ff98c994bf13abcbb53cdaa18e3e74602d566695",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-restaurant-floor-realistic-v2-review.json",
    "original_sha256": "69eca8ba2c574af6464a96e43a1e5a829a99f69fa2c6c59dd46d2996c93e9403",
    "page": "au-restaurant-floor-realistic-v2-2026-12-04",
    "page_data_sha256": "11256a76742a507d64a08cab669321c25da02d25b78be716b20c904e59c3bea6",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-restaurant-floor-shift.tap-water",
    "source_version": "7598b29fb1d447d1291885b97ec95c73177cef692925c1affb1a09a018f66919",
    "review_version_sha256": "acfae63d5b4427baf310b1df3674471fa675795bf85b5c6e43c5ae94c3cf3547",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-restaurant-floor-realistic-v2-review.json",
    "original_sha256": "69eca8ba2c574af6464a96e43a1e5a829a99f69fa2c6c59dd46d2996c93e9403",
    "page": "au-restaurant-floor-realistic-v2-2026-12-04",
    "page_data_sha256": "11256a76742a507d64a08cab669321c25da02d25b78be716b20c904e59c3bea6",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-restaurant-floor-shift.split-bill",
    "source_version": "d41123265a1dad75b856e1c897e8aff50a8fb47097b98e6b96806e77ea30e4ec",
    "review_version_sha256": "5ac234d95947395c3afd5d02e9e88202b6693a50d21a817bb67f138d53389f8b",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-restaurant-floor-realistic-v2-review.json",
    "original_sha256": "69eca8ba2c574af6464a96e43a1e5a829a99f69fa2c6c59dd46d2996c93e9403",
    "page": "au-restaurant-floor-realistic-v2-2026-12-04",
    "page_data_sha256": "11256a76742a507d64a08cab669321c25da02d25b78be716b20c904e59c3bea6",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-restaurant-floor-shift.gluten",
    "source_version": "e2fa1e1c2310d1b18aa619af2685d8e316f3c5d05950c2821ca87e98a9bb6233",
    "review_version_sha256": "8d935334467d22fb87dd8c745d77d74d9f218bccb696f2403d76b7ec2f439cac",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-restaurant-floor-realistic-v2-review.json",
    "original_sha256": "69eca8ba2c574af6464a96e43a1e5a829a99f69fa2c6c59dd46d2996c93e9403",
    "page": "au-restaurant-floor-realistic-v2-2026-12-04",
    "page_data_sha256": "11256a76742a507d64a08cab669321c25da02d25b78be716b20c904e59c3bea6",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-restaurant-floor-shift.table-ready",
    "source_version": "b43cb925ac901b5f544bc3039c00452de21a493921113060d5b51a50d39d764f",
    "review_version_sha256": "7c14bc82ac121c5fd236043e8dd9e96935aa5398722f959cc860417d197a90fc",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-restaurant-floor-realistic-v2-review.json",
    "original_sha256": "69eca8ba2c574af6464a96e43a1e5a829a99f69fa2c6c59dd46d2996c93e9403",
    "page": "au-restaurant-floor-realistic-v2-2026-12-04",
    "page_data_sha256": "11256a76742a507d64a08cab669321c25da02d25b78be716b20c904e59c3bea6",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-restaurant-floor-shift.party-size",
    "source_version": "65ac8d96ac08df4d388ab66c727e4d3cd3a7f9a9ac286c76b40c8bdbdf7bcc3d",
    "review_version_sha256": "bca27a7c0e2c4220c5be2cdd1a2b8284488939889fa58c5ace14094296262d28",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-restaurant-floor-realistic-v3-review.json",
    "original_sha256": "79b6194caeb8402ac9e32a17cd4ef121afd7919b200fbb073a1aee81f96982e5",
    "page": "au-restaurant-floor-realistic-v3-2026-12-04",
    "page_data_sha256": "02339ecc5cf18772dae14481dfde8219a3991d80cf4d8b701dd1726817698e8f",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-restaurant-floor-shift.menu",
    "source_version": "3d4876c1895e72e07752efa581185939b9f317f8a83a54b72a1175e94f4b39f0",
    "review_version_sha256": "37284fa44e75ce7a4fe8e2c86bc5c4ecb8dc79b310c2d803fd38e118133f646c",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-restaurant-floor-realistic-v3-review.json",
    "original_sha256": "79b6194caeb8402ac9e32a17cd4ef121afd7919b200fbb073a1aee81f96982e5",
    "page": "au-restaurant-floor-realistic-v3-2026-12-04",
    "page_data_sha256": "02339ecc5cf18772dae14481dfde8219a3991d80cf4d8b701dd1726817698e8f",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-restaurant-floor-shift.ready",
    "source_version": "0dc115dd8b4a8caf2e4487406d98c5a0d7a902736def0dedde4b0fd837cf0536",
    "review_version_sha256": "322583e16a8a52de3f7d9dbc0da45164c411df17fe3dd27412209c87dd9f0c5f",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-restaurant-floor-realistic-v3-review.json",
    "original_sha256": "79b6194caeb8402ac9e32a17cd4ef121afd7919b200fbb073a1aee81f96982e5",
    "page": "au-restaurant-floor-realistic-v3-2026-12-04",
    "page_data_sha256": "02339ecc5cf18772dae14481dfde8219a3991d80cf4d8b701dd1726817698e8f",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-restaurant-floor-shift.tap-water",
    "source_version": "7598b29fb1d447d1291885b97ec95c73177cef692925c1affb1a09a018f66919",
    "review_version_sha256": "d18b9d871560572875297f9e44a1be4a97df00a43a246e6286eecb3c17166f8f",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-restaurant-floor-realistic-v3-review.json",
    "original_sha256": "79b6194caeb8402ac9e32a17cd4ef121afd7919b200fbb073a1aee81f96982e5",
    "page": "au-restaurant-floor-realistic-v3-2026-12-04",
    "page_data_sha256": "02339ecc5cf18772dae14481dfde8219a3991d80cf4d8b701dd1726817698e8f",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-restaurant-floor-shift.split-bill",
    "source_version": "d41123265a1dad75b856e1c897e8aff50a8fb47097b98e6b96806e77ea30e4ec",
    "review_version_sha256": "0518416c661ddeacbb9ee07ca4ab261e00f2d0b646dc7e92ba75d052cc8f2603",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-restaurant-floor-realistic-v3-review.json",
    "original_sha256": "79b6194caeb8402ac9e32a17cd4ef121afd7919b200fbb073a1aee81f96982e5",
    "page": "au-restaurant-floor-realistic-v3-2026-12-04",
    "page_data_sha256": "02339ecc5cf18772dae14481dfde8219a3991d80cf4d8b701dd1726817698e8f",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-restaurant-floor-shift.gluten",
    "source_version": "e2fa1e1c2310d1b18aa619af2685d8e316f3c5d05950c2821ca87e98a9bb6233",
    "review_version_sha256": "08fdd2661663052e075feaaa393cba4a80e8f356a4acff58ec34460e2195170c",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-restaurant-floor-realistic-v3-review.json",
    "original_sha256": "79b6194caeb8402ac9e32a17cd4ef121afd7919b200fbb073a1aee81f96982e5",
    "page": "au-restaurant-floor-realistic-v3-2026-12-04",
    "page_data_sha256": "02339ecc5cf18772dae14481dfde8219a3991d80cf4d8b701dd1726817698e8f",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-restaurant-floor-shift.table-ready",
    "source_version": "b43cb925ac901b5f544bc3039c00452de21a493921113060d5b51a50d39d764f",
    "review_version_sha256": "4ca9568317fe0fa6523911281f9d61f20bce635ef2a211d3a6955873e591394b",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-restaurant-floor-realistic-v3-review.json",
    "original_sha256": "79b6194caeb8402ac9e32a17cd4ef121afd7919b200fbb073a1aee81f96982e5",
    "page": "au-restaurant-floor-realistic-v3-2026-12-04",
    "page_data_sha256": "02339ecc5cf18772dae14481dfde8219a3991d80cf4d8b701dd1726817698e8f",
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
    "question_id": "au-restaurant-floor-shift.party-size",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v7.json",
    "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
    "version_sha256": "65ac8d96ac08df4d388ab66c727e4d3cd3a7f9a9ac286c76b40c8bdbdf7bcc3d",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-restaurant-floor-shift.party-size",
        "version_sha256": "65ac8d96ac08df4d388ab66c727e4d3cd3a7f9a9ac286c76b40c8bdbdf7bcc3d",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:28:45.807Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "1",
        "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.party-size.p1.mp3",
        "sha256": "f1932a8daf4900801e2fa4aa5ce78a8de7454023c486bd3aae6e5dade8317c35",
        "actual_sha256": "f1932a8daf4900801e2fa4aa5ce78a8de7454023c486bd3aae6e5dade8317c35",
        "match": true
      },
      {
        "kind": "audio",
        "label": "2",
        "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.party-size.p2.mp3",
        "sha256": "bce3c3b1465650f9dd4cd4f6005147a7d8b6df57656ad554cea3f7a7f2645e14",
        "actual_sha256": "bce3c3b1465650f9dd4cd4f6005147a7d8b6df57656ad554cea3f7a7f2645e14",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix",
        "path": "scenes-au-wh-01/ambient-mix-v1/au-restaurant-floor-shift.party-size.p3.mix.mp3",
        "sha256": "52e2949fd944b6bd8ab2eae946b6b5605734b82d7dcfac6ebcc000f2092fd51b",
        "actual_sha256": "52e2949fd944b6bd8ab2eae946b6b5605734b82d7dcfac6ebcc000f2092fd51b",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.party-size.response.mp3",
        "sha256": "421b7cd9848e24429131c987be414e5f338189a843f68a0842ac6e1943e379fa",
        "actual_sha256": "421b7cd9848e24429131c987be414e5f338189a843f68a0842ac6e1943e379fa",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.party-size.before.svg",
        "sha256": "d08bb595b3f55036d78ccc96bd8aada79a2e588f5cc30d5dd96011d669ffb8ff",
        "actual_sha256": "d08bb595b3f55036d78ccc96bd8aada79a2e588f5cc30d5dd96011d669ffb8ff",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.party-size.after.svg",
        "sha256": "e4594a4f57c318f30185543fb316f77ddee3138d6fb3bf5a581e71a25d6a4e16",
        "actual_sha256": "e4594a4f57c318f30185543fb316f77ddee3138d6fb3bf5a581e71a25d6a4e16",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-restaurant-floor-shift.menu",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v7.json",
    "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
    "version_sha256": "3d4876c1895e72e07752efa581185939b9f317f8a83a54b72a1175e94f4b39f0",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-restaurant-floor-shift.menu",
        "version_sha256": "3d4876c1895e72e07752efa581185939b9f317f8a83a54b72a1175e94f4b39f0",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:28:58.839Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "1",
        "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.menu.p1.mp3",
        "sha256": "f2e2d816218efaa85a181d4a9215c0cedc05d8869c76a41a22cd9ad4b6f97b7d",
        "actual_sha256": "f2e2d816218efaa85a181d4a9215c0cedc05d8869c76a41a22cd9ad4b6f97b7d",
        "match": true
      },
      {
        "kind": "audio",
        "label": "2",
        "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.menu.p2.mp3",
        "sha256": "4fb65c46b15ad9ce162cf99e805b0305108afeb5685964c49f238b3339c4dde3",
        "actual_sha256": "4fb65c46b15ad9ce162cf99e805b0305108afeb5685964c49f238b3339c4dde3",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix",
        "path": "scenes-au-wh-01/ambient-mix-v1/au-restaurant-floor-shift.menu.p3.mix.mp3",
        "sha256": "58793a2304c95a6fef23a1a9a47c65b064eb0069fa64cbe311c2b8e5439e93b6",
        "actual_sha256": "58793a2304c95a6fef23a1a9a47c65b064eb0069fa64cbe311c2b8e5439e93b6",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.menu.response.mp3",
        "sha256": "07b2edecaa9b69da875ed0db76461e19ed994fa52b879dadf3982a67971b1416",
        "actual_sha256": "07b2edecaa9b69da875ed0db76461e19ed994fa52b879dadf3982a67971b1416",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.menu.before.svg",
        "sha256": "d465caeb33affdc719cf804bec484576de240fd5d3fe791bbf2b0c3258bbc49f",
        "actual_sha256": "d465caeb33affdc719cf804bec484576de240fd5d3fe791bbf2b0c3258bbc49f",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.menu.after.svg",
        "sha256": "a2ff97dea2e9d59f7353162a2d851287d06a518ffe39b273c6c2cd0df2fc84ab",
        "actual_sha256": "a2ff97dea2e9d59f7353162a2d851287d06a518ffe39b273c6c2cd0df2fc84ab",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-restaurant-floor-shift.ready",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v7.json",
    "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
    "version_sha256": "0dc115dd8b4a8caf2e4487406d98c5a0d7a902736def0dedde4b0fd837cf0536",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-restaurant-floor-shift.ready",
        "version_sha256": "0dc115dd8b4a8caf2e4487406d98c5a0d7a902736def0dedde4b0fd837cf0536",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:27:01.575Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "1",
        "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.ready.p1.mp3",
        "sha256": "28a07149b27507279d5523923e279ce5b436434bf520f16a328a924cb3f8327d",
        "actual_sha256": "28a07149b27507279d5523923e279ce5b436434bf520f16a328a924cb3f8327d",
        "match": true
      },
      {
        "kind": "audio",
        "label": "2",
        "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.ready.p2.mp3",
        "sha256": "8a3bbe7f7edaa3458fd693e9a502e7f5ce578b9e628253fda780c0904677ee8c",
        "actual_sha256": "8a3bbe7f7edaa3458fd693e9a502e7f5ce578b9e628253fda780c0904677ee8c",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix",
        "path": "scenes-au-wh-01/ambient-mix-v1/au-restaurant-floor-shift.ready.p3.mix.mp3",
        "sha256": "f987ceba1027283bcaa2dbf53fc67f18a3eb7fc8ef60f91861847325e1334d3d",
        "actual_sha256": "f987ceba1027283bcaa2dbf53fc67f18a3eb7fc8ef60f91861847325e1334d3d",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.ready.response.mp3",
        "sha256": "c7cda0b7dbc95b4b9c71b2f9df56ad51fec50330741df9b38d1a525d41349da2",
        "actual_sha256": "c7cda0b7dbc95b4b9c71b2f9df56ad51fec50330741df9b38d1a525d41349da2",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.ready.before.svg",
        "sha256": "e6ff25a35871473cf4f9f9ee39037ac51eeae6454691c08305f79e369d334260",
        "actual_sha256": "e6ff25a35871473cf4f9f9ee39037ac51eeae6454691c08305f79e369d334260",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.ready.after.svg",
        "sha256": "67634afe98eb1b728e3ae8f05dc32488ec63702c987cb7e500bf633750698792",
        "actual_sha256": "67634afe98eb1b728e3ae8f05dc32488ec63702c987cb7e500bf633750698792",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-restaurant-floor-shift.tap-water",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v7.json",
    "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
    "version_sha256": "7598b29fb1d447d1291885b97ec95c73177cef692925c1affb1a09a018f66919",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-restaurant-floor-shift.tap-water",
        "version_sha256": "7598b29fb1d447d1291885b97ec95c73177cef692925c1affb1a09a018f66919",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:29:47.421Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "1",
        "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.tap-water.p1.mp3",
        "sha256": "0f217127f3ec41c5d96791343d0e9d89e39944ebce69a134e1e0cbd1879c393f",
        "actual_sha256": "0f217127f3ec41c5d96791343d0e9d89e39944ebce69a134e1e0cbd1879c393f",
        "match": true
      },
      {
        "kind": "audio",
        "label": "2",
        "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.tap-water.p2.mp3",
        "sha256": "95190a554f72e797d4e6973c19c8dc2132e2ff83690dc77b81214b82e92c3397",
        "actual_sha256": "95190a554f72e797d4e6973c19c8dc2132e2ff83690dc77b81214b82e92c3397",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix",
        "path": "scenes-au-wh-01/ambient-mix-v1/au-restaurant-floor-shift.tap-water.p3.mix.mp3",
        "sha256": "4e08626dc04f55bbe97a7cf459f3c5bfb91931c8296c184b1ab24c10d8f7075e",
        "actual_sha256": "4e08626dc04f55bbe97a7cf459f3c5bfb91931c8296c184b1ab24c10d8f7075e",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.tap-water.response.mp3",
        "sha256": "fc9dc3386594bc2b4ccf200f01c57da74a2f42d6a521927401722ba29a764713",
        "actual_sha256": "fc9dc3386594bc2b4ccf200f01c57da74a2f42d6a521927401722ba29a764713",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.tap-water.before.svg",
        "sha256": "d465caeb33affdc719cf804bec484576de240fd5d3fe791bbf2b0c3258bbc49f",
        "actual_sha256": "d465caeb33affdc719cf804bec484576de240fd5d3fe791bbf2b0c3258bbc49f",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.tap-water.after.svg",
        "sha256": "e15f24fe4ba81f6d5a3dc897f9f297aa18e13194c8c8c714f88e0e0cf224c269",
        "actual_sha256": "e15f24fe4ba81f6d5a3dc897f9f297aa18e13194c8c8c714f88e0e0cf224c269",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-restaurant-floor-shift.split-bill",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v7.json",
    "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
    "version_sha256": "d41123265a1dad75b856e1c897e8aff50a8fb47097b98e6b96806e77ea30e4ec",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-restaurant-floor-shift.split-bill",
        "version_sha256": "d41123265a1dad75b856e1c897e8aff50a8fb47097b98e6b96806e77ea30e4ec",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:29:59.670Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "1",
        "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.split-bill.p1.mp3",
        "sha256": "8f2091c5630fc1dc873adea299c63b464f91e381a2aab960161d70edb0164ac8",
        "actual_sha256": "8f2091c5630fc1dc873adea299c63b464f91e381a2aab960161d70edb0164ac8",
        "match": true
      },
      {
        "kind": "audio",
        "label": "2",
        "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.split-bill.p2.mp3",
        "sha256": "1c9d8d3740b8815d4c2686379885234bd4063abb67a30027aa481dc84b3fb7d6",
        "actual_sha256": "1c9d8d3740b8815d4c2686379885234bd4063abb67a30027aa481dc84b3fb7d6",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix",
        "path": "scenes-au-wh-01/ambient-mix-v1/au-restaurant-floor-shift.split-bill.p3.mix.mp3",
        "sha256": "d786d22aab98a3bd914d5049bd82b5b326e054aadab89b9613fc8eaad94437b5",
        "actual_sha256": "d786d22aab98a3bd914d5049bd82b5b326e054aadab89b9613fc8eaad94437b5",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.split-bill.response.mp3",
        "sha256": "dde0e8ee838563ab2f7d0acda49a3c1d5e028d1e8ce094699fc183aa6964e3fb",
        "actual_sha256": "dde0e8ee838563ab2f7d0acda49a3c1d5e028d1e8ce094699fc183aa6964e3fb",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.split-bill.before.svg",
        "sha256": "d465caeb33affdc719cf804bec484576de240fd5d3fe791bbf2b0c3258bbc49f",
        "actual_sha256": "d465caeb33affdc719cf804bec484576de240fd5d3fe791bbf2b0c3258bbc49f",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.split-bill.after.svg",
        "sha256": "40cb9b29ab59e43c235734503fb6b237b530027a43bbc41b0945747449b3fa25",
        "actual_sha256": "40cb9b29ab59e43c235734503fb6b237b530027a43bbc41b0945747449b3fa25",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-restaurant-floor-shift.gluten",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v7.json",
    "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
    "version_sha256": "e2fa1e1c2310d1b18aa619af2685d8e316f3c5d05950c2821ca87e98a9bb6233",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-restaurant-floor-shift.gluten",
        "version_sha256": "e2fa1e1c2310d1b18aa619af2685d8e316f3c5d05950c2821ca87e98a9bb6233",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:30:11.470Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "1",
        "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.gluten.p1.mp3",
        "sha256": "123304249fe399969e6e6f0dbfbebaaaa58b69b5828fbfabed872c5b671c2fd8",
        "actual_sha256": "123304249fe399969e6e6f0dbfbebaaaa58b69b5828fbfabed872c5b671c2fd8",
        "match": true
      },
      {
        "kind": "audio",
        "label": "2",
        "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.gluten.p2.mp3",
        "sha256": "ff35802345a2010dbf7c1664c166f191ef79aef49c80cfe606ce32c7bd2e2f2c",
        "actual_sha256": "ff35802345a2010dbf7c1664c166f191ef79aef49c80cfe606ce32c7bd2e2f2c",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix",
        "path": "scenes-au-wh-01/ambient-mix-v1/au-restaurant-floor-shift.gluten.p3.mix.mp3",
        "sha256": "9f9ca5d6de2833e27f17bc9d6d2d75ba81c32123f8283f4353690b67348faca7",
        "actual_sha256": "9f9ca5d6de2833e27f17bc9d6d2d75ba81c32123f8283f4353690b67348faca7",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.gluten.response.mp3",
        "sha256": "c0a22cffa4b9de9fe77ae9c4fd02c9ca42ed40cb5c5861f7b7852622e875f3b9",
        "actual_sha256": "c0a22cffa4b9de9fe77ae9c4fd02c9ca42ed40cb5c5861f7b7852622e875f3b9",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.gluten.before.svg",
        "sha256": "36e2ebb960984f401d432988c78bc9c84f674fdb1eb4e1faba1cca46a548d42f",
        "actual_sha256": "36e2ebb960984f401d432988c78bc9c84f674fdb1eb4e1faba1cca46a548d42f",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.gluten.after.svg",
        "sha256": "7f7085ec3c0e2f3ad29cb43d940e67dcdf114e52ad5a8a41ab90191e98d82190",
        "actual_sha256": "7f7085ec3c0e2f3ad29cb43d940e67dcdf114e52ad5a8a41ab90191e98d82190",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-restaurant-floor-shift.table-ready",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v7.json",
    "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
    "version_sha256": "b43cb925ac901b5f544bc3039c00452de21a493921113060d5b51a50d39d764f",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-restaurant-floor-shift.table-ready",
        "version_sha256": "b43cb925ac901b5f544bc3039c00452de21a493921113060d5b51a50d39d764f",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:30:26.535Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "1",
        "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.table-ready.p1.mp3",
        "sha256": "505a581e074366fd8c04087765900c60e85671bc1a7d20cb536bb4203de4767a",
        "actual_sha256": "505a581e074366fd8c04087765900c60e85671bc1a7d20cb536bb4203de4767a",
        "match": true
      },
      {
        "kind": "audio",
        "label": "2",
        "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.table-ready.p2.mp3",
        "sha256": "18eb8abbfddcdedf40927c194befae25426cc1bbf45414596c2685351a32ab1b",
        "actual_sha256": "18eb8abbfddcdedf40927c194befae25426cc1bbf45414596c2685351a32ab1b",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix",
        "path": "scenes-au-wh-01/ambient-mix-v1/au-restaurant-floor-shift.table-ready.p3.mix.mp3",
        "sha256": "20f7bb3df8fac48638909fe0ae3c38638de5b948fc74dc741d017ef807197b5c",
        "actual_sha256": "20f7bb3df8fac48638909fe0ae3c38638de5b948fc74dc741d017ef807197b5c",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-wh-01/audio-dry-v1/au-restaurant-floor-shift.table-ready.response.mp3",
        "sha256": "573c5f19297c77b2614ceed779de2082aaa5a093ef1e39ad6f6666c5a23e664b",
        "actual_sha256": "573c5f19297c77b2614ceed779de2082aaa5a093ef1e39ad6f6666c5a23e664b",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.table-ready.before.svg",
        "sha256": "586abad115dbcd753361f181b9ee5ff3deb00889760584d9ecc596bca64a9b2b",
        "actual_sha256": "586abad115dbcd753361f181b9ee5ff3deb00889760584d9ecc596bca64a9b2b",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-restaurant-floor-shift.table-ready.after.svg",
        "sha256": "ae3e1b167906b6d09dd67ec0f4c0210b1500d2c368efa165eac9bb6da31e87d9",
        "actual_sha256": "ae3e1b167906b6d09dd67ec0f4c0210b1500d2c368efa165eac9bb6da31e87d9",
        "match": true
      }
    ]
  }
]
```
