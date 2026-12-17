# 咖啡店點餐 — au-cafe-order

**舊版固定來源，非可發布定稿。** 客群：澳洲旅遊；來源 `source-8766-snapshot.json` SHA-256 `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。下列原始欄位完整照錄，包含題前、問法、選項／回應及媒體引用，正選僅以來源可證資料為準；來源若未明示則不得推斷。題前和答後不可互換；視覺、語音、音床、權利、詞條及 App 時序均待核。後續決定高於本基底；逐題未對齊的新決定與待決問題必須合併後才能交付。

## au-cafe-order.surcharge-pending

```json
{
  "audio": [
    {
      "label": "p1 Just so you know, there is a 10 per cent weekend surcharge. Is that okay?",
      "path": "scenes-au-travel-01/audio-fee-v1/dry/au-cafe-order.surcharge-pending-p1.mp3",
      "sha256": "65d9f015791bc406d52b9b4efe9c81982853f5166173e751943e21a68b98ca75",
      "transcript_verified": "Just so you know, there is a 10 per cent weekend surcharge. Is that okay?",
      "url": "/media/65d9f015791bc406d52b9b4efe9c81982853f5166173e751943e21a68b98ca75"
    },
    {
      "label": "p2 We have a 10 per cent surcharge on weekends. Is that all right?",
      "path": "scenes-au-travel-01/audio-fee-v1/dry/au-cafe-order.surcharge-pending-p2.mp3",
      "sha256": "c0ffaf486da3b7368608897edb0979ef4d059a37315b2a2b3687b48e91f3b5f0",
      "transcript_verified": "We have a 10 per cent surcharge on weekends. Is that all right?",
      "url": "/media/c0ffaf486da3b7368608897edb0979ef4d059a37315b2a2b3687b48e91f3b5f0"
    },
    {
      "label": "p3_mix There is an extra 10 per cent on weekends. Is that okay?",
      "path": "scenes-au-travel-01/audio-fee-v1/mix/au-cafe-order.surcharge-pending-p3.mp3",
      "sha256": "275937f169acae1790a099b8abac27f5464c112cd283b25ef26d47b3681d4ebf",
      "transcript_verified": "There is an extra 10 per cent on weekends. Is that okay?",
      "url": "/media/275937f169acae1790a099b8abac27f5464c112cd283b25ef26d47b3681d4ebf"
    },
    {
      "label": "response",
      "path": "scenes-au-travel-01/audio-fee-v1/dry/au-cafe-order.surcharge-pending-response.mp3",
      "sha256": "6ee62654709cb8141539fa8359302a9c56f8f9231ad7cce45a340132d6059352",
      "transcript_verified": "Yes, that’s fine.",
      "url": "/media/6ee62654709cb8141539fa8359302a9c56f8f9231ad7cce45a340132d6059352"
    }
  ],
  "batch": "scenes-au-travel-01",
  "candidate_revision": {
    "path": "scenes-three-audiences/delivery-gaps-followup-v4-2026-12-02/review-binding.json",
    "sha256": "ea701fff40a5020332faa334e17feff9730a5b172373330f7acf56ef160a5899",
    "source_version_sha256": "37ae5e79cd6a972407c53f48fb4677230548b50a80e533d860aeb0783fdf93e2"
  },
  "context": {
    "zh-Hans": "你在咖啡店，准备决定是否点餐；店员开口。",
    "zh-Hant": "你在咖啡店，準備決定是否點餐；店員開口。"
  },
  "disabled": false,
  "id": "au-cafe-order.surcharge-pending",
  "images": [
    {
      "label": "共用背景候選",
      "path": "scenes-three-audiences/delivery-gaps-followup-v4-2026-12-02/shared-cafe-background.svg",
      "sha256": "542eab533c6947027eda49725dbdf54ab999e728e6fba6d991a24481a053508f",
      "url": "/media/542eab533c6947027eda49725dbdf54ab999e728e6fba6d991a24481a053508f"
    },
    {
      "label": "共用菜單候選",
      "path": "scenes-three-audiences/delivery-gaps-followup-v4-2026-12-02/shared-cafe-menu.svg",
      "sha256": "09d0941e90c12b8962eb2fe2cdd99ac068d497110ee14ef3c507fff2b7dc01f3",
      "url": "/media/09d0941e90c12b8962eb2fe2cdd99ac068d497110ee14ef3c507fff2b7dc01f3"
    },
    {
      "label": "共用杯型候選",
      "path": "scenes-three-audiences/delivery-gaps-followup-v4-2026-12-02/shared-cafe-cups.svg",
      "sha256": "b58fce43556dd848eaff63d0a15b99ff5746ebb3c0dd9da7d85ff910b6b6dc0b",
      "url": "/media/b58fce43556dd848eaff63d0a15b99ff5746ebb3c0dd9da7d85ff910b6b6dc0b"
    },
    {
      "label": "週末告示候選",
      "path": "scenes-three-audiences/delivery-gaps-followup-v4-2026-12-02/weekend-disclosure.svg",
      "sha256": "759622cf79e1d7ffb4658b4771ed748fb95ba60bb499ba06f3e7f307a120fd44",
      "url": "/media/759622cf79e1d7ffb4658b4771ed748fb95ba60bb499ba06f3e7f307a120fd44"
    }
  ],
  "review_text": {
    "after_feedback": {
      "zh-Hans": "这家虚构店周末加收 10%，与付款方式无关。听辨后再决定是否点餐。",
      "zh-Hant": "這家虛構店週末加收 10%，與付款方式無關。聽辨後再決定是否點餐。"
    },
    "choices": [
      {
        "id": "correct",
        "zh-Hans": "确认你是否接受这笔附加费",
        "zh-Hant": "確認你是否接受這筆附加費"
      },
      {
        "id": "calculation",
        "zh-Hans": "确认你是否想了解附加费的计算方式",
        "zh-Hant": "確認你是否想了解附加費的計算方式"
      },
      {
        "id": "total",
        "zh-Hans": "确认你是否想先查看含附加费的总额",
        "zh-Hant": "確認你是否想先查看含附加費的總額"
      }
    ],
    "correct_choice_id_internal": "correct",
    "phrasings": [
      "Just so you know, there is a 10 per cent weekend surcharge. Is that okay?",
      "We have a 10 per cent surcharge on weekends. Is that all right?",
      "There is an extra 10 per cent on weekends. Is that okay?"
    ],
    "response": {
      "spoken_en_AU": "Yes, that’s fine.",
      "zh-Hans": "好的，没问题。",
      "zh-Hant": "好的，沒問題。"
    }
  },
  "scene_notice": {
    "binding_sha256": "ea701fff40a5020332faa334e17feff9730a5b172373330f7acf56ef160a5899",
    "context": "虛構店家的週末費率；題前與點餐過程持續可見，與付款方式無關；不推定公共假日。",
    "text": "Weekend surcharge: 10%\nApplies regardless of payment method",
    "warning": "同場既有靜態圖未內嵌此告示；此處為頁面外層候選，非正式 App 場景。"
  },
  "source_path": "scenes-au-travel-01/draft-v6.json",
  "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
  "version_sha256": "d0390dc473a4571b70c0d49519f6e3715255c7b9fdf4df737e8c23d0b2b692fd",
  "warning": "新版考確認意圖；音檔沿用候選，仍須聽審。告示及點餐時序為審稿示意，非正式 App 實作。"
}
```
## au-cafe-order.order

```json
{
  "audio": [
    {
      "label": "p1 What can I get you?",
      "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.order-p1.mp3",
      "sha256": "cff8b3bdfdfe139b67f0a99bfd44364eae85428653635d305fec2300461f77e1",
      "transcript_verified": "What can I get you?",
      "url": "/media/cff8b3bdfdfe139b67f0a99bfd44364eae85428653635d305fec2300461f77e1"
    },
    {
      "label": "p2 What would you like to order?",
      "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.order-p2.mp3",
      "sha256": "0783e13e43d80e31c7a274affa9ff275d5884f0cebe8f588014175b344fd4814",
      "transcript_verified": "What would you like to order?",
      "url": "/media/0783e13e43d80e31c7a274affa9ff275d5884f0cebe8f588014175b344fd4814"
    },
    {
      "label": "p3_mix What can I get for you today?",
      "path": "scenes-au-travel-01/audio-v2/mix/au-cafe-order.order-p3.mp3",
      "sha256": "f1dabf8c72b64a5234d109146fae4f4265e3b9e6cc016c1292ace6fb7d838926",
      "transcript_verified": "What can I get for you today?",
      "url": "/media/f1dabf8c72b64a5234d109146fae4f4265e3b9e6cc016c1292ace6fb7d838926"
    },
    {
      "label": "response",
      "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.order-response.mp3",
      "sha256": "e1fe02830357afd1cd386d610c4eef15b79d834e6b3427c894bb518beaa6d2ca",
      "transcript_verified": "A flat white, please.",
      "url": "/media/e1fe02830357afd1cd386d610c4eef15b79d834e6b3427c894bb518beaa6d2ca"
    }
  ],
  "batch": "scenes-au-travel-01",
  "candidate_revision": {
    "candidate_file_sha256": "4e2177c4f3e2aa1238a9a889233e1c96af91cc12f0f153dbfb3554eb8dc1e324",
    "candidate_path": "scenes-three-audiences/au-reveal-followup-2026-12-03/candidates.json",
    "candidate_sha256": "251a7fc714bea35bc925d07ca26b34f5941309030e9099b7407c3b82614ae5bf",
    "scope": "isolated review proposal; not a learner state machine",
    "source_version_sha256": "6b6780283b9a5aae7a12288c20751aea735c66c1b62ebf76d2a82ba78bdf2e38",
    "unapproved": true
  },
  "context": {
    "zh-Hans": "在此独立例子中，你已看过告示并自行决定继续点餐；店员开口。",
    "zh-Hant": "在此獨立例子中，你已看過告示並自行決定繼續點餐；店員開口。"
  },
  "disabled": false,
  "id": "au-cafe-order.order",
  "images": [
    {
      "alt": "點餐顧客 · 題前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。練習情境重建；等待對方開口。",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/au-reveal-followup-2026-12-03/visuals/au-cafe-order.order.before.zh-Hant.svg",
      "sha256": "738f85bcae72b8885c313560ddf8b2094624e399ab0b42ae247b0da3f4e746e2",
      "url": "/media/738f85bcae72b8885c313560ddf8b2094624e399ab0b42ae247b0da3f4e746e2"
    },
    {
      "alt": "點餐顧客 · 答後示範。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。示範回應：A flat white, please.這是示範，不代表已下單或付款。",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/au-reveal-followup-2026-12-03/visuals/au-cafe-order.order.after.zh-Hant.svg",
      "sha256": "cd295c83b8b88a72bbf5b47e204e3182bbe3bc192d6f4ee4817437e18e9647b4",
      "url": "/media/cd295c83b8b88a72bbf5b47e204e3182bbe3bc192d6f4ee4817437e18e9647b4"
    },
    {
      "alt": "虚构咖啡店柜台及完整无价菜单；周末附加费 10%，与付款方式无关。练习场景，等待对方开口。",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/au-reveal-followup-2026-12-03/visuals/au-cafe-order.order.before.zh-Hans.svg",
      "sha256": "1b6a84f40581a0213af3689f4801f6be43ed0c67408ba7006358cdb154443d4e",
      "url": "/media/1b6a84f40581a0213af3689f4801f6be43ed0c67408ba7006358cdb154443d4e"
    },
    {
      "alt": "虚构咖啡店柜台及完整无价菜单；周末附加费 10%，与付款方式无关。答后示范，不表示已下单或付款。",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/au-reveal-followup-2026-12-03/visuals/au-cafe-order.order.after.zh-Hans.svg",
      "sha256": "9f74776e12a83ad2185dd2f934a47eb5ab83dae261102f81223738e716e84cab",
      "url": "/media/9f74776e12a83ad2185dd2f934a47eb5ab83dae261102f81223738e716e84cab"
    }
  ],
  "review_text": {
    "after_correct_case": {
      "zh-Hans": "在这个虚构例子中，你想点一杯 flat white。",
      "zh-Hant": "在這個虛構例子中，你想點一杯 flat white。"
    },
    "after_feedback": {
      "zh-Hans": "询问要点什么。",
      "zh-Hant": "詢問要點什麼。"
    },
    "atlas": {
      "candidates": [
        {
          "binding": "候選；正式綁定及地區圖片待核",
          "id": "menu",
          "imageUrl": "https://img.nexflow.team/word-images/australia/words/menu-au/df30ade4a3b80fa8dd2154bc4e50a592a70f40777335983e0719a9a7d165bd67.webp",
          "image_verdict": "本機澳洲菜單候選完整hash與API URL一致，英文菜單未見日本外觀；CDN未讀取",
          "presentation_policy": "完成核對且答後展示",
          "word": "menu"
        }
      ],
      "dependency": "候選未正式綁定；空列非證明缺詞，須圖鑑查重與產品確認",
      "learning": "zh-en",
      "presentation": "題前不展示含答案的詞條／圖片",
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505"
    },
    "before": {
      "zh-Hans": "在此独立例子中，你已看过告示并自行决定继续点餐；店员开口。",
      "zh-Hant": "在此獨立例子中，你已看過告示並自行決定繼續點餐；店員開口。"
    },
    "choices": [
      {
        "id": "a",
        "zh-Hans": "询问要点什么",
        "zh-Hant": "詢問要點什麼"
      },
      {
        "id": "b",
        "zh-Hans": "询问要坐哪里",
        "zh-Hant": "詢問要坐哪裡"
      },
      {
        "id": "c",
        "zh-Hans": "询问何时打烊",
        "zh-Hant": "詢問何時打烊"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-cafe-order.order",
    "kind": "listening",
    "localized_action_candidate": null,
    "meaning_zh-Hans": "询问要点什么",
    "meaning_zh-Hant": "詢問要點什麼",
    "media": {
      "audio_manifest": "audio-v2/manifest.json",
      "audio_manifest_sha256": "8978cf99539888a6137382a2e61366d1941c8385208bc2ec2d71b0bfbc0972d9",
      "locale": "en-AU",
      "p1": "audio-v2/dry/au-cafe-order.order-p1.mp3",
      "p2": "audio-v2/dry/au-cafe-order.order-p2.mp3",
      "p3": "audio-v2/mix/au-cafe-order.order-p3.mp3",
      "p3_dry": "audio-v2/dry/au-cafe-order.order-p3.mp3",
      "p3_fast_dry": "audio-v2/fast/au-cafe-order.order-p3.mp3",
      "p3_processing": "p3 為 atempo=1.25 的快速版，已混入合成音床；播放不得再次疊加音床",
      "response": "audio-v2/dry/au-cafe-order.order-response.mp3",
      "screen_ids": [],
      "screen_variants": null,
      "status": "本機音訊候選已產生；待真人聽審、權利與 App 驗證",
      "visual": "未生成；虛構品牌，逐題操作與介面待製",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede；帳號可用與澳洲口音需確認"
    },
    "native_review": "制度類及澳洲口音依需求待審",
    "original_visuals_for_reference": [
      {
        "label": "題前 zh-Hant",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-cafe-order.order.before.zh-Hant.svg",
        "sha256": "852736b0a8d146956faad805fa813d04969499bf0d2acfcb0f33cf7aa6c0d35e",
        "url": "/media/852736b0a8d146956faad805fa813d04969499bf0d2acfcb0f33cf7aa6c0d35e"
      },
      {
        "label": "答後 zh-Hant",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-cafe-order.order.after.zh-Hant.svg",
        "sha256": "6fd0e2372760975a2ec1f0a8946a7fb8b5d34603df4930c2a4dfdcf83955e0df",
        "url": "/media/6fd0e2372760975a2ec1f0a8946a7fb8b5d34603df4930c2a4dfdcf83955e0df"
      },
      {
        "label": "題前 zh-Hans",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-cafe-order.order.before.zh-Hans.svg",
        "sha256": "864a31a5e34adf2360f5fb4ae608f18048ce1654f0b6d7ffc4eb3474ae120c0b",
        "url": "/media/864a31a5e34adf2360f5fb4ae608f18048ce1654f0b6d7ffc4eb3474ae120c0b"
      },
      {
        "label": "答後 zh-Hans",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-cafe-order.order.after.zh-Hans.svg",
        "sha256": "63a18ea4cbc33edd58179f647285ccf5b8f51da605dbbc1c3fa4b9c56373a2c0",
        "url": "/media/63a18ea4cbc33edd58179f647285ccf5b8f51da605dbbc1c3fa4b9c56373a2c0"
      }
    ],
    "phrasings": [
      "What can I get you?",
      "What would you like to order?",
      "What can I get for you today?"
    ],
    "response": {
      "action_zh-Hant": null,
      "spoken_en_AU": "A flat white, please.",
      "zh-Hans": "一杯 flat white，谢谢。",
      "zh-Hant": "一杯 flat white，謝謝。"
    },
    "review": "未進行",
    "speaker": "咖啡店店員",
    "status": "文字初稿，待獨立審查",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "scene_notice": {
    "binding_sha256": "ea701fff40a5020332faa334e17feff9730a5b172373330f7acf56ef160a5899",
    "context": "虛構店家的週末費率；題前與點餐過程持續可見，與付款方式無關；不推定公共假日。",
    "text": "Weekend surcharge: 10%\nApplies regardless of payment method",
    "warning": "同場既有靜態圖未內嵌此告示；此處為頁面外層候選，非正式 App 場景。"
  },
  "source_path": "scenes-au-travel-01/draft-v6.json",
  "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
  "version_sha256": "8f5159f8aa0cf80c45109560593fd1fe4cff869beeb8c53af1af63556904dea3"
}
```
## au-cafe-order.size

```json
{
  "audio": [
    {
      "label": "p1 What size would you like?",
      "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.size-p1.mp3",
      "sha256": "6da44ceb508dfe1f1c3a304bb5291885aeaa8b33b63f8a0b28559327816d0f65",
      "transcript_verified": "What size would you like?",
      "url": "/media/6da44ceb508dfe1f1c3a304bb5291885aeaa8b33b63f8a0b28559327816d0f65"
    },
    {
      "label": "p2 Would you like a small or a large?",
      "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.size-p2.mp3",
      "sha256": "2272ec6ba319b9cb6907cb7bb1a30b089dbeee9d24bd8169dbc93b2949ef0cc0",
      "transcript_verified": "Would you like a small or a large?",
      "url": "/media/2272ec6ba319b9cb6907cb7bb1a30b089dbeee9d24bd8169dbc93b2949ef0cc0"
    },
    {
      "label": "p3_mix What size would you like your coffee?",
      "path": "scenes-au-travel-01/audio-v2/mix/au-cafe-order.size-p3.mp3",
      "sha256": "21ba633e012ab2f9e92495e915889c563d1aff09d3cb8fa5e6e5a97bb96fdb45",
      "transcript_verified": "What size would you like your coffee?",
      "url": "/media/21ba633e012ab2f9e92495e915889c563d1aff09d3cb8fa5e6e5a97bb96fdb45"
    },
    {
      "label": "response",
      "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.size-response.mp3",
      "sha256": "30968271a486ca2f236dadf74d08e7823f549d26f40a5f876ec5138d3efb424c",
      "transcript_verified": "A large, please.",
      "url": "/media/30968271a486ca2f236dadf74d08e7823f549d26f40a5f876ec5138d3efb424c"
    }
  ],
  "batch": "scenes-au-travel-01",
  "candidate_revision": {
    "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/candidate.json",
    "sha256": "76000804439fdcb1bd071164c13b9f86f478a96ba5123889e64eb202bc110b50",
    "source_version_sha256": "941ee43ebad6744886d02df483d4b97d3f387df5dd5553d6d59da659614421e3"
  },
  "context": {
    "zh-Hans": "你在咖啡店柜台，店员开口。",
    "zh-Hant": "你在咖啡店櫃台，店員開口。"
  },
  "disabled": false,
  "id": "au-cafe-order.size",
  "images": [
    {
      "alt": "虛構咖啡店櫃台、咖啡機及空白訂單。你在咖啡店櫃台，店員開口。 Weekend surcharge: 10%. Applies regardless of payment method.",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/before.zh-Hant.svg",
      "sha256": "be83f55e4b12bc49cb13c70fe946c156b572b27f57cd829bae2903fc48e0d397",
      "url": "/media/be83f55e4b12bc49cb13c70fe946c156b572b27f57cd829bae2903fc48e0d397"
    },
    {
      "alt": "虚构咖啡店柜台、咖啡机及空白订单。你在咖啡店柜台，店员开口。 Weekend surcharge: 10%. Applies regardless of payment method.",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/before.zh-Hans.svg",
      "sha256": "960692c1d7fab51bb9f78e325eccc20a9d15f79a5e53db04f921050cd8cd0dde",
      "url": "/media/960692c1d7fab51bb9f78e325eccc20a9d15f79a5e53db04f921050cd8cd0dde"
    },
    {
      "alt": "虛構咖啡店櫃台、咖啡機及空白訂單。如果你想要大杯，可以回答：A large, please. Weekend surcharge: 10%. Applies regardless of payment method.",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/size.after.zh-Hant.svg",
      "sha256": "198606fc7dfc648ed499f20fce75182dddcc375d6e3e6cf5bf9462271ce82777",
      "url": "/media/198606fc7dfc648ed499f20fce75182dddcc375d6e3e6cf5bf9462271ce82777"
    },
    {
      "alt": "虚构咖啡店柜台、咖啡机及空白订单。如果你想要大杯，可以回答：A large, please. Weekend surcharge: 10%. Applies regardless of payment method.",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/size.after.zh-Hans.svg",
      "sha256": "c2ce292d3bf6d8f2615cecf519bb98b0cb8f0ba8205b33967b450a07d157cf93",
      "url": "/media/c2ce292d3bf6d8f2615cecf519bb98b0cb8f0ba8205b33967b450a07d157cf93"
    }
  ],
  "review_text": {
    "after_feedback": {
      "zh-Hans": "询问杯量。",
      "zh-Hant": "詢問杯量。"
    },
    "atlas": {
      "candidates": [],
      "dependency": "候選未正式綁定；空列非證明缺詞，須圖鑑查重與產品確認",
      "learning": "zh-en",
      "presentation": "題前不展示含答案的詞條／圖片",
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505"
    },
    "before": {
      "zh-Hans": "你在咖啡店柜台，店员开口。",
      "zh-Hant": "你在咖啡店櫃台，店員開口。"
    },
    "choices": [
      {
        "id": "a",
        "zh-Hans": "询问杯量",
        "zh-Hant": "詢問杯量"
      },
      {
        "id": "b",
        "zh-Hans": "询问牛奶种类",
        "zh-Hant": "詢問牛奶種類"
      },
      {
        "id": "c",
        "zh-Hans": "询问付款方式",
        "zh-Hant": "詢問付款方式"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-cafe-order.size",
    "kind": "listening",
    "meaning_zh-Hans": "询问杯量",
    "meaning_zh-Hant": "詢問杯量",
    "media": {
      "audio_manifest": "audio-v2/manifest.json",
      "audio_manifest_sha256": "8978cf99539888a6137382a2e61366d1941c8385208bc2ec2d71b0bfbc0972d9",
      "locale": "en-AU",
      "p1": "audio-v2/dry/au-cafe-order.size-p1.mp3",
      "p2": "audio-v2/dry/au-cafe-order.size-p2.mp3",
      "p3": "audio-v2/mix/au-cafe-order.size-p3.mp3",
      "p3_dry": "audio-v2/dry/au-cafe-order.size-p3.mp3",
      "p3_fast_dry": "audio-v2/fast/au-cafe-order.size-p3.mp3",
      "p3_processing": "p3 為 atempo=1.25 的快速版，已混入合成音床；播放不得再次疊加音床",
      "response": "audio-v2/dry/au-cafe-order.size-response.mp3",
      "screen_ids": [],
      "screen_variants": null,
      "status": "本機音訊候選已產生；待真人聽審、權利與 App 驗證",
      "visual": "未生成；虛構品牌，逐題操作與介面待製",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede；帳號可用與澳洲口音需確認"
    },
    "native_review": "制度類及澳洲口音依需求待審",
    "phrasings": [
      "What size would you like?",
      "Would you like a small or a large?",
      "What size would you like your coffee?"
    ],
    "response": {
      "action_zh-Hant": null,
      "spoken_en_AU": "A large, please.",
      "zh-Hans": "大杯，谢谢。",
      "zh-Hant": "大杯，謝謝。"
    },
    "review": "未進行",
    "speaker": "咖啡店店員",
    "status": "文字初稿，待獨立審查",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    },
    "答後示範偏好": {
      "zh-Hans": "如果你想要大杯，可以回答：A large, please.",
      "zh-Hant": "如果你想要大杯，可以回答：A large, please."
    }
  },
  "scene_notice": {
    "binding_sha256": "ea701fff40a5020332faa334e17feff9730a5b172373330f7acf56ef160a5899",
    "context": "虛構店家的週末費率；題前與點餐過程持續可見，與付款方式無關；不推定公共假日。",
    "text": "Weekend surcharge: 10%\nApplies regardless of payment method",
    "warning": "同場既有靜態圖未內嵌此告示；此處為頁面外層候選，非正式 App 場景。"
  },
  "source_path": "scenes-au-travel-01/draft-v6.json",
  "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
  "version_sha256": "ebebbc39275212920b3ffaa85e56fc57a1deac91735b4775dc55a61c48d61ead",
  "warning": "題前改為中性情境，作答回饋後才示範偏好及原回應；此新版須重新審稿。音檔沿用，告示與答題時序非正式 App 實作。"
}
```
## au-cafe-order.milk

```json
{
  "audio": [
    {
      "label": "p1 What milk would you like?",
      "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.milk-p1.mp3",
      "sha256": "4f445bbe06a223f2160678cfbd976e20a261cd7e794fccac6edaea081e0fbf9a",
      "transcript_verified": "What milk would you like?",
      "url": "/media/4f445bbe06a223f2160678cfbd976e20a261cd7e794fccac6edaea081e0fbf9a"
    },
    {
      "label": "p2 Which milk would you like in that?",
      "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.milk-p2.mp3",
      "sha256": "3d4669e3c67774ae29b9721bde70627e920a3f0d8a63c00a85c25b4408466d8a",
      "transcript_verified": "Which milk would you like in that?",
      "url": "/media/3d4669e3c67774ae29b9721bde70627e920a3f0d8a63c00a85c25b4408466d8a"
    },
    {
      "label": "p3_mix What kind of milk would you like?",
      "path": "scenes-au-travel-01/audio-v2/mix/au-cafe-order.milk-p3.mp3",
      "sha256": "b24691c9a8a9d9003d5bda0b77aeae129f93f848b6e97677dfaf029d2ec27509",
      "transcript_verified": "What kind of milk would you like?",
      "url": "/media/b24691c9a8a9d9003d5bda0b77aeae129f93f848b6e97677dfaf029d2ec27509"
    },
    {
      "label": "response",
      "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.milk-response.mp3",
      "sha256": "3c1d888e305eda765cf94359e8cb2c4daf195fe05ad0efdd2d4707c54b3aa057",
      "transcript_verified": "Oat milk, please.",
      "url": "/media/3c1d888e305eda765cf94359e8cb2c4daf195fe05ad0efdd2d4707c54b3aa057"
    }
  ],
  "batch": "scenes-au-travel-01",
  "candidate_revision": {
    "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/candidate.json",
    "sha256": "76000804439fdcb1bd071164c13b9f86f478a96ba5123889e64eb202bc110b50",
    "source_version_sha256": "298df4d0a8a06bc71e99dcbaea54c162e54fbcac3d5a9dfe5935a700ea407b8c"
  },
  "context": {
    "zh-Hans": "你在咖啡店柜台，店员开口。",
    "zh-Hant": "你在咖啡店櫃台，店員開口。"
  },
  "disabled": false,
  "id": "au-cafe-order.milk",
  "images": [
    {
      "alt": "虛構咖啡店櫃台、咖啡機及空白訂單。你在咖啡店櫃台，店員開口。 Weekend surcharge: 10%. Applies regardless of payment method.",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/before.zh-Hant.svg",
      "sha256": "be83f55e4b12bc49cb13c70fe946c156b572b27f57cd829bae2903fc48e0d397",
      "url": "/media/be83f55e4b12bc49cb13c70fe946c156b572b27f57cd829bae2903fc48e0d397"
    },
    {
      "alt": "虚构咖啡店柜台、咖啡机及空白订单。你在咖啡店柜台，店员开口。 Weekend surcharge: 10%. Applies regardless of payment method.",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/before.zh-Hans.svg",
      "sha256": "960692c1d7fab51bb9f78e325eccc20a9d15f79a5e53db04f921050cd8cd0dde",
      "url": "/media/960692c1d7fab51bb9f78e325eccc20a9d15f79a5e53db04f921050cd8cd0dde"
    },
    {
      "alt": "虛構咖啡店櫃台、咖啡機及空白訂單。如果你想要燕麥奶，可以回答：Oat milk, please. Weekend surcharge: 10%. Applies regardless of payment method.",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/milk.after.zh-Hant.svg",
      "sha256": "d1a126b1592a9db1ca426e0951498f7f22b86101a00992d7897588e10c9cc922",
      "url": "/media/d1a126b1592a9db1ca426e0951498f7f22b86101a00992d7897588e10c9cc922"
    },
    {
      "alt": "虚构咖啡店柜台、咖啡机及空白订单。如果你想要燕麦奶，可以回答：Oat milk, please. Weekend surcharge: 10%. Applies regardless of payment method.",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/milk.after.zh-Hans.svg",
      "sha256": "7020d6044c9803d170b1b807804bbbbe9abe392de4f437a9673423ddd13cb16c",
      "url": "/media/7020d6044c9803d170b1b807804bbbbe9abe392de4f437a9673423ddd13cb16c"
    }
  ],
  "review_text": {
    "after_feedback": {
      "zh-Hans": "询问牛奶种类。",
      "zh-Hant": "詢問牛奶種類。"
    },
    "atlas": {
      "candidates": [],
      "dependency": "候選未正式綁定；空列非證明缺詞，須圖鑑查重與產品確認",
      "learning": "zh-en",
      "presentation": "題前不展示含答案的詞條／圖片",
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505"
    },
    "before": {
      "zh-Hans": "你在咖啡店柜台，店员开口。",
      "zh-Hant": "你在咖啡店櫃台，店員開口。"
    },
    "choices": [
      {
        "id": "a",
        "zh-Hans": "询问牛奶种类",
        "zh-Hant": "詢問牛奶種類"
      },
      {
        "id": "b",
        "zh-Hans": "询问杯量",
        "zh-Hant": "詢問杯量"
      },
      {
        "id": "c",
        "zh-Hans": "询问外带或堂食",
        "zh-Hant": "詢問外帶或內用"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-cafe-order.milk",
    "kind": "listening",
    "meaning_zh-Hans": "询问牛奶种类",
    "meaning_zh-Hant": "詢問牛奶種類",
    "media": {
      "audio_manifest": "audio-v2/manifest.json",
      "audio_manifest_sha256": "8978cf99539888a6137382a2e61366d1941c8385208bc2ec2d71b0bfbc0972d9",
      "locale": "en-AU",
      "p1": "audio-v2/dry/au-cafe-order.milk-p1.mp3",
      "p2": "audio-v2/dry/au-cafe-order.milk-p2.mp3",
      "p3": "audio-v2/mix/au-cafe-order.milk-p3.mp3",
      "p3_dry": "audio-v2/dry/au-cafe-order.milk-p3.mp3",
      "p3_fast_dry": "audio-v2/fast/au-cafe-order.milk-p3.mp3",
      "p3_processing": "p3 為 atempo=1.25 的快速版，已混入合成音床；播放不得再次疊加音床",
      "response": "audio-v2/dry/au-cafe-order.milk-response.mp3",
      "screen_ids": [],
      "screen_variants": null,
      "status": "本機音訊候選已產生；待真人聽審、權利與 App 驗證",
      "visual": "未生成；虛構品牌，逐題操作與介面待製",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede；帳號可用與澳洲口音需確認"
    },
    "native_review": "制度類及澳洲口音依需求待審",
    "phrasings": [
      "What milk would you like?",
      "Which milk would you like in that?",
      "What kind of milk would you like?"
    ],
    "response": {
      "action_zh-Hant": null,
      "spoken_en_AU": "Oat milk, please.",
      "zh-Hans": "燕麦奶，谢谢。",
      "zh-Hant": "燕麥奶，謝謝。"
    },
    "review": "未進行",
    "speaker": "咖啡店店員",
    "status": "文字初稿，待獨立審查",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    },
    "答後示範偏好": {
      "zh-Hans": "如果你想要燕麦奶，可以回答：Oat milk, please.",
      "zh-Hant": "如果你想要燕麥奶，可以回答：Oat milk, please."
    }
  },
  "scene_notice": {
    "binding_sha256": "ea701fff40a5020332faa334e17feff9730a5b172373330f7acf56ef160a5899",
    "context": "虛構店家的週末費率；題前與點餐過程持續可見，與付款方式無關；不推定公共假日。",
    "text": "Weekend surcharge: 10%\nApplies regardless of payment method",
    "warning": "同場既有靜態圖未內嵌此告示；此處為頁面外層候選，非正式 App 場景。"
  },
  "source_path": "scenes-au-travel-01/draft-v6.json",
  "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
  "version_sha256": "54745be8653a5ab44cca77a2dbb4b667fb115b31805f5ce4d624c2f7b3732a96",
  "warning": "題前改為中性情境，作答回饋後才示範偏好及原回應；此新版須重新審稿。音檔沿用，告示與答題時序非正式 App 實作。"
}
```
## au-cafe-order.takeaway

```json
{
  "audio": [
    {
      "label": "p1 Is that for here or takeaway?",
      "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.takeaway-p1.mp3",
      "sha256": "1af49598a4fbe7b548e03ecd96e1f9eb3557e5b2ff706d3feb74bdca0f738689",
      "transcript_verified": "Is that for here or takeaway?",
      "url": "/media/1af49598a4fbe7b548e03ecd96e1f9eb3557e5b2ff706d3feb74bdca0f738689"
    },
    {
      "label": "p2 Is that dine in or takeaway?",
      "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.takeaway-p2.mp3",
      "sha256": "47ab9230c1af02b7ca89e2929c24d1f44b1db4a69674de7df984838eaf058277",
      "transcript_verified": "Is that dine in or takeaway?",
      "url": "/media/47ab9230c1af02b7ca89e2929c24d1f44b1db4a69674de7df984838eaf058277"
    },
    {
      "label": "p3_mix Would you like that here or to take away?",
      "path": "scenes-au-travel-01/audio-v2/mix/au-cafe-order.takeaway-p3.mp3",
      "sha256": "5669820ef938d3c61e888f70105c5e317af0bbcfe39b6269fc236ba6873f8d6a",
      "transcript_verified": "Would you like that here or to take away?",
      "url": "/media/5669820ef938d3c61e888f70105c5e317af0bbcfe39b6269fc236ba6873f8d6a"
    },
    {
      "label": "response",
      "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.takeaway-response.mp3",
      "sha256": "49b6244e5d96802a70629f8378df959f660260a73fba9eda45ebb6876a7ca8cd",
      "transcript_verified": "Takeaway, please.",
      "url": "/media/49b6244e5d96802a70629f8378df959f660260a73fba9eda45ebb6876a7ca8cd"
    }
  ],
  "batch": "scenes-au-travel-01",
  "candidate_revision": {
    "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/candidate.json",
    "sha256": "76000804439fdcb1bd071164c13b9f86f478a96ba5123889e64eb202bc110b50",
    "source_version_sha256": "c3aab4ab51b17bd0d66d883bf68ac7ead3855fba360ce9a5e424fb0f2f09e9bb"
  },
  "context": {
    "zh-Hans": "你在咖啡店柜台，店员开口。",
    "zh-Hant": "你在咖啡店櫃台，店員開口。"
  },
  "disabled": false,
  "id": "au-cafe-order.takeaway",
  "images": [
    {
      "alt": "虛構咖啡店櫃台、咖啡機及空白訂單。你在咖啡店櫃台，店員開口。 Weekend surcharge: 10%. Applies regardless of payment method.",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/before.zh-Hant.svg",
      "sha256": "be83f55e4b12bc49cb13c70fe946c156b572b27f57cd829bae2903fc48e0d397",
      "url": "/media/be83f55e4b12bc49cb13c70fe946c156b572b27f57cd829bae2903fc48e0d397"
    },
    {
      "alt": "虚构咖啡店柜台、咖啡机及空白订单。你在咖啡店柜台，店员开口。 Weekend surcharge: 10%. Applies regardless of payment method.",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/before.zh-Hans.svg",
      "sha256": "960692c1d7fab51bb9f78e325eccc20a9d15f79a5e53db04f921050cd8cd0dde",
      "url": "/media/960692c1d7fab51bb9f78e325eccc20a9d15f79a5e53db04f921050cd8cd0dde"
    },
    {
      "alt": "虛構咖啡店櫃台、咖啡機及空白訂單。如果你想外帶，可以回答：Takeaway, please. Weekend surcharge: 10%. Applies regardless of payment method.",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/takeaway.after.zh-Hant.svg",
      "sha256": "7ae0a2b4f3d8fd898d6dafa9dba374dee26b9c08b957d92fa7fae922dc4b6c24",
      "url": "/media/7ae0a2b4f3d8fd898d6dafa9dba374dee26b9c08b957d92fa7fae922dc4b6c24"
    },
    {
      "alt": "虚构咖啡店柜台、咖啡机及空白订单。如果你想外带，可以回答：Takeaway, please. Weekend surcharge: 10%. Applies regardless of payment method.",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/takeaway.after.zh-Hans.svg",
      "sha256": "0b77332add19f4e9e04655bf91d5a9b38270ce56874b67e42882f3713065ea7a",
      "url": "/media/0b77332add19f4e9e04655bf91d5a9b38270ce56874b67e42882f3713065ea7a"
    }
  ],
  "review_text": {
    "after_feedback": {
      "zh-Hans": "询问堂食或外带。",
      "zh-Hant": "詢問內用或外帶。"
    },
    "atlas": {
      "candidates": [],
      "dependency": "候選未正式綁定；空列非證明缺詞，須圖鑑查重與產品確認",
      "learning": "zh-en",
      "presentation": "題前不展示含答案的詞條／圖片",
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505"
    },
    "before": {
      "zh-Hans": "你在咖啡店柜台，店员开口。",
      "zh-Hant": "你在咖啡店櫃台，店員開口。"
    },
    "choices": [
      {
        "id": "a",
        "zh-Hans": "询问堂食或外带",
        "zh-Hant": "詢問內用或外帶"
      },
      {
        "id": "b",
        "zh-Hans": "询问杯量",
        "zh-Hant": "詢問杯量"
      },
      {
        "id": "c",
        "zh-Hans": "询问名字",
        "zh-Hant": "詢問名字"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-cafe-order.takeaway",
    "kind": "listening",
    "meaning_zh-Hans": "询问堂食或外带",
    "meaning_zh-Hant": "詢問內用或外帶",
    "media": {
      "audio_manifest": "audio-v2/manifest.json",
      "audio_manifest_sha256": "8978cf99539888a6137382a2e61366d1941c8385208bc2ec2d71b0bfbc0972d9",
      "locale": "en-AU",
      "p1": "audio-v2/dry/au-cafe-order.takeaway-p1.mp3",
      "p2": "audio-v2/dry/au-cafe-order.takeaway-p2.mp3",
      "p3": "audio-v2/mix/au-cafe-order.takeaway-p3.mp3",
      "p3_dry": "audio-v2/dry/au-cafe-order.takeaway-p3.mp3",
      "p3_fast_dry": "audio-v2/fast/au-cafe-order.takeaway-p3.mp3",
      "p3_processing": "p3 為 atempo=1.25 的快速版，已混入合成音床；播放不得再次疊加音床",
      "response": "audio-v2/dry/au-cafe-order.takeaway-response.mp3",
      "screen_ids": [],
      "screen_variants": null,
      "status": "本機音訊候選已產生；待真人聽審、權利與 App 驗證",
      "visual": "未生成；虛構品牌，逐題操作與介面待製",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede；帳號可用與澳洲口音需確認"
    },
    "native_review": "制度類及澳洲口音依需求待審",
    "phrasings": [
      "Is that for here or takeaway?",
      "Is that dine in or takeaway?",
      "Would you like that here or to take away?"
    ],
    "response": {
      "action_zh-Hant": null,
      "spoken_en_AU": "Takeaway, please.",
      "zh-Hans": "外带，谢谢。",
      "zh-Hant": "外帶，謝謝。"
    },
    "review": "未進行",
    "speaker": "咖啡店店員",
    "status": "文字初稿，待獨立審查",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    },
    "答後示範偏好": {
      "zh-Hans": "如果你想外带，可以回答：Takeaway, please.",
      "zh-Hant": "如果你想外帶，可以回答：Takeaway, please."
    }
  },
  "scene_notice": {
    "binding_sha256": "ea701fff40a5020332faa334e17feff9730a5b172373330f7acf56ef160a5899",
    "context": "虛構店家的週末費率；題前與點餐過程持續可見，與付款方式無關；不推定公共假日。",
    "text": "Weekend surcharge: 10%\nApplies regardless of payment method",
    "warning": "同場既有靜態圖未內嵌此告示；此處為頁面外層候選，非正式 App 場景。"
  },
  "source_path": "scenes-au-travel-01/draft-v6.json",
  "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
  "version_sha256": "92a8374acb39422ab214fec13c2afdcaa826d4991087d13bb4742a8d95c699b1",
  "warning": "題前改為中性情境，作答回饋後才示範偏好及原回應；此新版須重新審稿。音檔沿用，告示與答題時序非正式 App 實作。"
}
```
## au-cafe-order.name

```json
{
  "audio": [
    {
      "label": "p1 Can I get a name for the order?",
      "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.name-p1.mp3",
      "sha256": "d41ce99b15f2c2ad48cd3590ad0852a50fd5e0025d92d92ad5dcb1b3c2e0b696",
      "transcript_verified": "Can I get a name for the order?",
      "url": "/media/d41ce99b15f2c2ad48cd3590ad0852a50fd5e0025d92d92ad5dcb1b3c2e0b696"
    },
    {
      "label": "p2 What name should I put on the order?",
      "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.name-p2.mp3",
      "sha256": "69401e5cac2d7702fd5daf406841a4d9d78a2f02ad86c9ae06397ba22abec899",
      "transcript_verified": "What name should I put on the order?",
      "url": "/media/69401e5cac2d7702fd5daf406841a4d9d78a2f02ad86c9ae06397ba22abec899"
    },
    {
      "label": "p3_mix Can I have your name for the order?",
      "path": "scenes-au-travel-01/audio-v2/mix/au-cafe-order.name-p3.mp3",
      "sha256": "b936cea356ee066201003626ef2651e8c274d6acf0b1470fdf0ca4693a6a20c8",
      "transcript_verified": "Can I have your name for the order?",
      "url": "/media/b936cea356ee066201003626ef2651e8c274d6acf0b1470fdf0ca4693a6a20c8"
    },
    {
      "label": "response",
      "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.name-response.mp3",
      "sha256": "725f52fb9c87a51c015b6082335d3407520c11b23a34c2dce63fba7511104e96",
      "transcript_verified": "Sam.",
      "url": "/media/725f52fb9c87a51c015b6082335d3407520c11b23a34c2dce63fba7511104e96"
    }
  ],
  "batch": "scenes-au-travel-01",
  "candidate_revision": {
    "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/candidate.json",
    "sha256": "76000804439fdcb1bd071164c13b9f86f478a96ba5123889e64eb202bc110b50",
    "source_version_sha256": "8f5ab3802a933cd035a195e056faf46c718ad97349637feecb1d1cf7641a58eb"
  },
  "context": {
    "zh-Hans": "你在咖啡店柜台，店员开口。",
    "zh-Hant": "你在咖啡店櫃台，店員開口。"
  },
  "disabled": false,
  "id": "au-cafe-order.name",
  "images": [
    {
      "alt": "虛構咖啡店櫃台、咖啡機及空白訂單。你在咖啡店櫃台，店員開口。 Weekend surcharge: 10%. Applies regardless of payment method.",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/before.zh-Hant.svg",
      "sha256": "be83f55e4b12bc49cb13c70fe946c156b572b27f57cd829bae2903fc48e0d397",
      "url": "/media/be83f55e4b12bc49cb13c70fe946c156b572b27f57cd829bae2903fc48e0d397"
    },
    {
      "alt": "虚构咖啡店柜台、咖啡机及空白订单。你在咖啡店柜台，店员开口。 Weekend surcharge: 10%. Applies regardless of payment method.",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/before.zh-Hans.svg",
      "sha256": "960692c1d7fab51bb9f78e325eccc20a9d15f79a5e53db04f921050cd8cd0dde",
      "url": "/media/960692c1d7fab51bb9f78e325eccc20a9d15f79a5e53db04f921050cd8cd0dde"
    },
    {
      "alt": "虛構咖啡店櫃台、咖啡機及空白訂單。假設你叫 Sam，可以回答：Sam. Weekend surcharge: 10%. Applies regardless of payment method.",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/name.after.zh-Hant.svg",
      "sha256": "ac07e81f89b58ecf42fb93f801bee0c9fa21398ee519c212e8954f64e0121dfb",
      "url": "/media/ac07e81f89b58ecf42fb93f801bee0c9fa21398ee519c212e8954f64e0121dfb"
    },
    {
      "alt": "虚构咖啡店柜台、咖啡机及空白订单。假设你叫 Sam，可以回答：Sam. Weekend surcharge: 10%. Applies regardless of payment method.",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/name.after.zh-Hans.svg",
      "sha256": "5bc7521ab6f75ee9a8ba89022454faf2e77ef868a8abaafa33ecefe04a77b10e",
      "url": "/media/5bc7521ab6f75ee9a8ba89022454faf2e77ef868a8abaafa33ecefe04a77b10e"
    }
  ],
  "review_text": {
    "after_feedback": {
      "zh-Hans": "询问订单名字。",
      "zh-Hant": "詢問訂單名字。"
    },
    "atlas": {
      "candidates": [],
      "dependency": "候選未正式綁定；空列非證明缺詞，須圖鑑查重與產品確認",
      "learning": "zh-en",
      "presentation": "題前不展示含答案的詞條／圖片",
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505"
    },
    "before": {
      "zh-Hans": "你在咖啡店柜台，店员开口。",
      "zh-Hant": "你在咖啡店櫃台，店員開口。"
    },
    "choices": [
      {
        "id": "a",
        "zh-Hans": "询问订单名字",
        "zh-Hant": "詢問訂單名字"
      },
      {
        "id": "b",
        "zh-Hans": "询问座位数",
        "zh-Hant": "詢問座位數"
      },
      {
        "id": "c",
        "zh-Hans": "询问电话号码",
        "zh-Hant": "詢問電話號碼"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-cafe-order.name",
    "kind": "listening",
    "meaning_zh-Hans": "询问订单名字",
    "meaning_zh-Hant": "詢問訂單名字",
    "media": {
      "audio_manifest": "audio-v2/manifest.json",
      "audio_manifest_sha256": "8978cf99539888a6137382a2e61366d1941c8385208bc2ec2d71b0bfbc0972d9",
      "locale": "en-AU",
      "p1": "audio-v2/dry/au-cafe-order.name-p1.mp3",
      "p2": "audio-v2/dry/au-cafe-order.name-p2.mp3",
      "p3": "audio-v2/mix/au-cafe-order.name-p3.mp3",
      "p3_dry": "audio-v2/dry/au-cafe-order.name-p3.mp3",
      "p3_fast_dry": "audio-v2/fast/au-cafe-order.name-p3.mp3",
      "p3_processing": "p3 為 atempo=1.25 的快速版，已混入合成音床；播放不得再次疊加音床",
      "response": "audio-v2/dry/au-cafe-order.name-response.mp3",
      "screen_ids": [],
      "screen_variants": null,
      "status": "本機音訊候選已產生；待真人聽審、權利與 App 驗證",
      "visual": "未生成；虛構品牌，逐題操作與介面待製",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede；帳號可用與澳洲口音需確認"
    },
    "native_review": "制度類及澳洲口音依需求待審",
    "phrasings": [
      "Can I get a name for the order?",
      "What name should I put on the order?",
      "Can I have your name for the order?"
    ],
    "response": {
      "action_zh-Hant": null,
      "spoken_en_AU": "Sam.",
      "zh-Hans": "Sam。",
      "zh-Hant": "Sam。"
    },
    "review": "未進行",
    "speaker": "咖啡店店員",
    "status": "文字初稿，待獨立審查",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    },
    "答後示範偏好": {
      "zh-Hans": "假设你叫 Sam，可以回答：Sam.",
      "zh-Hant": "假設你叫 Sam，可以回答：Sam."
    }
  },
  "scene_notice": {
    "binding_sha256": "ea701fff40a5020332faa334e17feff9730a5b172373330f7acf56ef160a5899",
    "context": "虛構店家的週末費率；題前與點餐過程持續可見，與付款方式無關；不推定公共假日。",
    "text": "Weekend surcharge: 10%\nApplies regardless of payment method",
    "warning": "同場既有靜態圖未內嵌此告示；此處為頁面外層候選，非正式 App 場景。"
  },
  "source_path": "scenes-au-travel-01/draft-v6.json",
  "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
  "version_sha256": "cd847dd901c65bb18b6643ffaa2efe680bc5ce228e702c069da2977362c1e684",
  "warning": "題前改為中性情境，作答回饋後才示範偏好及原回應；此新版須重新審稿。音檔沿用，告示與答題時序非正式 App 實作。"
}
```

## 澳洲日文字幕：已採用版本限定

使用者原始匯出之日文文字 accept，僅限下列題 ID、來源版本、音軌索引或畫面版；收件 SHA `81e2b37945974570040793cc14b6729e97b0aa06df9963daeb763bde0debe4ba`。不得自動移轉到其他題版或較新實景；原候選的待審標籤由此同版收件覆蓋，其餘權利、母語、時序與 App 不因此通過。畫面文字先維持答後及時序封鎖；未核對音訊播放，既有免重聽保持原範圍。

```json
[
  {
    "question_id": "au-cafe-order.surcharge-pending",
    "source_version": "d0390dc473a4571b70c0d49519f6e3715255c7b9fdf4df737e8c23d0b2b692fd",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Just so you know, there is a 10 per cent weekend surcharge. Is that okay?",
    "ja_accepted": "週末は10%の追加料金がかかります。よろしいですか。",
    "source_pointer": "/5/scenes/0/questions/0/review_text/phrasings/0",
    "audio_sha256": "65d9f015791bc406d52b9b4efe9c81982853f5166173e751943e21a68b98ca75",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.surcharge-pending",
    "source_version": "d0390dc473a4571b70c0d49519f6e3715255c7b9fdf4df737e8c23d0b2b692fd",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "We have a 10 per cent surcharge on weekends. Is that all right?",
    "ja_accepted": "週末は10%の追加料金がかかります。よろしいですか。",
    "source_pointer": "/5/scenes/0/questions/0/review_text/phrasings/1",
    "audio_sha256": "c0ffaf486da3b7368608897edb0979ef4d059a37315b2a2b3687b48e91f3b5f0",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.surcharge-pending",
    "source_version": "d0390dc473a4571b70c0d49519f6e3715255c7b9fdf4df737e8c23d0b2b692fd",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "There is an extra 10 per cent on weekends. Is that okay?",
    "ja_accepted": "週末は10%の追加料金がかかります。よろしいですか。",
    "source_pointer": "/5/scenes/0/questions/0/review_text/phrasings/2",
    "audio_sha256": "275937f169acae1790a099b8abac27f5464c112cd283b25ef26d47b3681d4ebf",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.surcharge-pending",
    "source_version": "d0390dc473a4571b70c0d49519f6e3715255c7b9fdf4df737e8c23d0b2b692fd",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Yes, that’s fine.",
    "ja_accepted": "はい、大丈夫です。",
    "source_pointer": "/5/scenes/0/questions/0/review_text/response/spoken_en_AU",
    "audio_sha256": "6ee62654709cb8141539fa8359302a9c56f8f9231ad7cce45a340132d6059352",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.order",
    "source_version": "8f5159f8aa0cf80c45109560593fd1fe4cff869beeb8c53af1af63556904dea3",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "What can I get you?",
    "ja_accepted": "ご注文は何になさいますか。",
    "source_pointer": "/5/scenes/0/questions/1/review_text/phrasings/0",
    "audio_sha256": "cff8b3bdfdfe139b67f0a99bfd44364eae85428653635d305fec2300461f77e1",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.order",
    "source_version": "8f5159f8aa0cf80c45109560593fd1fe4cff869beeb8c53af1af63556904dea3",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "What would you like to order?",
    "ja_accepted": "ご注文は何になさいますか。",
    "source_pointer": "/5/scenes/0/questions/1/review_text/phrasings/1",
    "audio_sha256": "0783e13e43d80e31c7a274affa9ff275d5884f0cebe8f588014175b344fd4814",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.order",
    "source_version": "8f5159f8aa0cf80c45109560593fd1fe4cff869beeb8c53af1af63556904dea3",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "What can I get for you today?",
    "ja_accepted": "本日のご注文は何になさいますか。",
    "source_pointer": "/5/scenes/0/questions/1/review_text/phrasings/2",
    "audio_sha256": "f1dabf8c72b64a5234d109146fae4f4265e3b9e6cc016c1292ace6fb7d838926",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.order",
    "source_version": "8f5159f8aa0cf80c45109560593fd1fe4cff869beeb8c53af1af63556904dea3",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "A flat white, please.",
    "ja_accepted": "フラットホワイトをお願いします。",
    "source_pointer": "/5/scenes/0/questions/1/review_text/response/spoken_en_AU",
    "audio_sha256": "e1fe02830357afd1cd386d610c4eef15b79d834e6b3427c894bb518beaa6d2ca",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.size",
    "source_version": "ebebbc39275212920b3ffaa85e56fc57a1deac91735b4775dc55a61c48d61ead",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "What size would you like?",
    "ja_accepted": "サイズはどうなさいますか。",
    "source_pointer": "/5/scenes/0/questions/2/review_text/phrasings/0",
    "audio_sha256": "6da44ceb508dfe1f1c3a304bb5291885aeaa8b33b63f8a0b28559327816d0f65",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.size",
    "source_version": "ebebbc39275212920b3ffaa85e56fc57a1deac91735b4775dc55a61c48d61ead",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Would you like a small or a large?",
    "ja_accepted": "スモールとラージのどちらになさいますか。",
    "source_pointer": "/5/scenes/0/questions/2/review_text/phrasings/1",
    "audio_sha256": "2272ec6ba319b9cb6907cb7bb1a30b089dbeee9d24bd8169dbc93b2949ef0cc0",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.size",
    "source_version": "ebebbc39275212920b3ffaa85e56fc57a1deac91735b4775dc55a61c48d61ead",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "What size would you like your coffee?",
    "ja_accepted": "コーヒーのサイズはどうなさいますか。",
    "source_pointer": "/5/scenes/0/questions/2/review_text/phrasings/2",
    "audio_sha256": "21ba633e012ab2f9e92495e915889c563d1aff09d3cb8fa5e6e5a97bb96fdb45",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.size",
    "source_version": "ebebbc39275212920b3ffaa85e56fc57a1deac91735b4775dc55a61c48d61ead",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "A large, please.",
    "ja_accepted": "ラージをお願いします。",
    "source_pointer": "/5/scenes/0/questions/2/review_text/response/spoken_en_AU",
    "audio_sha256": "30968271a486ca2f236dadf74d08e7823f549d26f40a5f876ec5138d3efb424c",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.milk",
    "source_version": "54745be8653a5ab44cca77a2dbb4b667fb115b31805f5ce4d624c2f7b3732a96",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "What milk would you like?",
    "ja_accepted": "ミルクは何になさいますか。",
    "source_pointer": "/5/scenes/0/questions/3/review_text/phrasings/0",
    "audio_sha256": "4f445bbe06a223f2160678cfbd976e20a261cd7e794fccac6edaea081e0fbf9a",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.milk",
    "source_version": "54745be8653a5ab44cca77a2dbb4b667fb115b31805f5ce4d624c2f7b3732a96",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Which milk would you like in that?",
    "ja_accepted": "ミルクはどれになさいますか。",
    "source_pointer": "/5/scenes/0/questions/3/review_text/phrasings/1",
    "audio_sha256": "3d4669e3c67774ae29b9721bde70627e920a3f0d8a63c00a85c25b4408466d8a",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.milk",
    "source_version": "54745be8653a5ab44cca77a2dbb4b667fb115b31805f5ce4d624c2f7b3732a96",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "What kind of milk would you like?",
    "ja_accepted": "ミルクの種類はどうなさいますか。",
    "source_pointer": "/5/scenes/0/questions/3/review_text/phrasings/2",
    "audio_sha256": "b24691c9a8a9d9003d5bda0b77aeae129f93f848b6e97677dfaf029d2ec27509",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.milk",
    "source_version": "54745be8653a5ab44cca77a2dbb4b667fb115b31805f5ce4d624c2f7b3732a96",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Oat milk, please.",
    "ja_accepted": "オーツミルクをお願いします。",
    "source_pointer": "/5/scenes/0/questions/3/review_text/response/spoken_en_AU",
    "audio_sha256": "3c1d888e305eda765cf94359e8cb2c4daf195fe05ad0efdd2d4707c54b3aa057",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.takeaway",
    "source_version": "92a8374acb39422ab214fec13c2afdcaa826d4991087d13bb4742a8d95c699b1",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Is that for here or takeaway?",
    "ja_accepted": "店内でお召し上がりですか、それともお持ち帰りですか。",
    "source_pointer": "/5/scenes/0/questions/4/review_text/phrasings/0",
    "audio_sha256": "1af49598a4fbe7b548e03ecd96e1f9eb3557e5b2ff706d3feb74bdca0f738689",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.takeaway",
    "source_version": "92a8374acb39422ab214fec13c2afdcaa826d4991087d13bb4742a8d95c699b1",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Is that dine in or takeaway?",
    "ja_accepted": "店内でお召し上がりですか、それともお持ち帰りですか。",
    "source_pointer": "/5/scenes/0/questions/4/review_text/phrasings/1",
    "audio_sha256": "47ab9230c1af02b7ca89e2929c24d1f44b1db4a69674de7df984838eaf058277",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.takeaway",
    "source_version": "92a8374acb39422ab214fec13c2afdcaa826d4991087d13bb4742a8d95c699b1",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Would you like that here or to take away?",
    "ja_accepted": "店内でお召し上がりですか、それともお持ち帰りですか。",
    "source_pointer": "/5/scenes/0/questions/4/review_text/phrasings/2",
    "audio_sha256": "5669820ef938d3c61e888f70105c5e317af0bbcfe39b6269fc236ba6873f8d6a",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.takeaway",
    "source_version": "92a8374acb39422ab214fec13c2afdcaa826d4991087d13bb4742a8d95c699b1",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Takeaway, please.",
    "ja_accepted": "持ち帰りでお願いします。",
    "source_pointer": "/5/scenes/0/questions/4/review_text/response/spoken_en_AU",
    "audio_sha256": "49b6244e5d96802a70629f8378df959f660260a73fba9eda45ebb6876a7ca8cd",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.name",
    "source_version": "cd847dd901c65bb18b6643ffaa2efe680bc5ce228e702c069da2977362c1e684",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Can I get a name for the order?",
    "ja_accepted": "ご注文のお名前を伺ってもよろしいですか。",
    "source_pointer": "/5/scenes/0/questions/5/review_text/phrasings/0",
    "audio_sha256": "d41ce99b15f2c2ad48cd3590ad0852a50fd5e0025d92d92ad5dcb1b3c2e0b696",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.name",
    "source_version": "cd847dd901c65bb18b6643ffaa2efe680bc5ce228e702c069da2977362c1e684",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "What name should I put on the order?",
    "ja_accepted": "ご注文のお名前は何とお書きしますか。",
    "source_pointer": "/5/scenes/0/questions/5/review_text/phrasings/1",
    "audio_sha256": "69401e5cac2d7702fd5daf406841a4d9d78a2f02ad86c9ae06397ba22abec899",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.name",
    "source_version": "cd847dd901c65bb18b6643ffaa2efe680bc5ce228e702c069da2977362c1e684",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Can I have your name for the order?",
    "ja_accepted": "ご注文のお名前を伺ってもよろしいですか。",
    "source_pointer": "/5/scenes/0/questions/5/review_text/phrasings/2",
    "audio_sha256": "b936cea356ee066201003626ef2651e8c274d6acf0b1470fdf0ca4693a6a20c8",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-order.name",
    "source_version": "cd847dd901c65bb18b6643ffaa2efe680bc5ce228e702c069da2977362c1e684",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Sam.",
    "ja_accepted": "サムです。",
    "source_pointer": "/5/scenes/0/questions/5/review_text/response/spoken_en_AU",
    "audio_sha256": "725f52fb9c87a51c015b6082335d3407520c11b23a34c2dce63fba7511104e96",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-cafe-order-subtitle-review-v1.json",
    "review_sha256": "11c49a3bf129de24f153670b7b682285881b95d249d5c7fd608de83e01bd65de",
    "candidate_sha256": "e2a3911065448bc9b851126bb9a6e0fc27039487582104ba248e4de00186e5e1",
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
    "question_id": "au-cafe-order.surcharge-pending",
    "source_version": "d0390dc473a4571b70c0d49519f6e3715255c7b9fdf4df737e8c23d0b2b692fd",
    "review_version_sha256": "a6620a080289ddac159d967aefc4d57c8dc33c2a6fb3d087e9492f36ebd3ceee",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-cafe-realistic-v5-review.json",
    "original_sha256": "0c63fc9e985bcc1bcd08912388d9318693a85341c2bcf11780ed72379025705d",
    "page": "au-cafe-realistic-v5-2026-12-04",
    "page_data_sha256": "4dbc6ba8c31f5088cd44e4f4c5b62241721d1f4753b6d26546346c02b006900c",
    "page_manifest_sha256": "3f11c4d7589759f8a0340645c47f66118a17464e6ce0e5b2b063c050e2aca601",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-cafe-order.order",
    "source_version": "8f5159f8aa0cf80c45109560593fd1fe4cff869beeb8c53af1af63556904dea3",
    "review_version_sha256": "14ad80d95e7136b68952b060852a48a6ce80d782545bc6a20f7d7da269fc4e6b",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-cafe-realistic-v5-review.json",
    "original_sha256": "0c63fc9e985bcc1bcd08912388d9318693a85341c2bcf11780ed72379025705d",
    "page": "au-cafe-realistic-v5-2026-12-04",
    "page_data_sha256": "4dbc6ba8c31f5088cd44e4f4c5b62241721d1f4753b6d26546346c02b006900c",
    "page_manifest_sha256": "3f11c4d7589759f8a0340645c47f66118a17464e6ce0e5b2b063c050e2aca601",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-cafe-order.size",
    "source_version": "ebebbc39275212920b3ffaa85e56fc57a1deac91735b4775dc55a61c48d61ead",
    "review_version_sha256": "99ce7b67ce8f97c8f0d5ac9b49f91706053a08ae9050572ac4870419a0ae961c",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-cafe-realistic-v5-review.json",
    "original_sha256": "0c63fc9e985bcc1bcd08912388d9318693a85341c2bcf11780ed72379025705d",
    "page": "au-cafe-realistic-v5-2026-12-04",
    "page_data_sha256": "4dbc6ba8c31f5088cd44e4f4c5b62241721d1f4753b6d26546346c02b006900c",
    "page_manifest_sha256": "3f11c4d7589759f8a0340645c47f66118a17464e6ce0e5b2b063c050e2aca601",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-cafe-order.milk",
    "source_version": "54745be8653a5ab44cca77a2dbb4b667fb115b31805f5ce4d624c2f7b3732a96",
    "review_version_sha256": "72813615fd02728e7ed40979ef794c57cf6b19ce39d0ca0bf3a2747cd2d43f10",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-cafe-realistic-v5-review.json",
    "original_sha256": "0c63fc9e985bcc1bcd08912388d9318693a85341c2bcf11780ed72379025705d",
    "page": "au-cafe-realistic-v5-2026-12-04",
    "page_data_sha256": "4dbc6ba8c31f5088cd44e4f4c5b62241721d1f4753b6d26546346c02b006900c",
    "page_manifest_sha256": "3f11c4d7589759f8a0340645c47f66118a17464e6ce0e5b2b063c050e2aca601",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-cafe-order.takeaway",
    "source_version": "92a8374acb39422ab214fec13c2afdcaa826d4991087d13bb4742a8d95c699b1",
    "review_version_sha256": "b0e825ee3b85bfcc7cfe495a664984037b236e6bf43cff425d4704d2dfeb98f8",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-cafe-realistic-v5-review.json",
    "original_sha256": "0c63fc9e985bcc1bcd08912388d9318693a85341c2bcf11780ed72379025705d",
    "page": "au-cafe-realistic-v5-2026-12-04",
    "page_data_sha256": "4dbc6ba8c31f5088cd44e4f4c5b62241721d1f4753b6d26546346c02b006900c",
    "page_manifest_sha256": "3f11c4d7589759f8a0340645c47f66118a17464e6ce0e5b2b063c050e2aca601",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-cafe-order.name",
    "source_version": "cd847dd901c65bb18b6643ffaa2efe680bc5ce228e702c069da2977362c1e684",
    "review_version_sha256": "b9b8ed1a6a578ba51aaaf0075cf65940fb0a17e31913d2733722569f015c01ee",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-cafe-realistic-v5-review.json",
    "original_sha256": "0c63fc9e985bcc1bcd08912388d9318693a85341c2bcf11780ed72379025705d",
    "page": "au-cafe-realistic-v5-2026-12-04",
    "page_data_sha256": "4dbc6ba8c31f5088cd44e4f4c5b62241721d1f4753b6d26546346c02b006900c",
    "page_manifest_sha256": "3f11c4d7589759f8a0340645c47f66118a17464e6ce0e5b2b063c050e2aca601",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  }
]
```

## 12/03 校準及畫面原始收件

下列為指定題版的原始使用者收件及固定資料對照，收件清冊 SHA `95b7a7a52d07b4361b7a52c21048c0b1ee59acb8fa5a41624b702bcac719d3f8`。畫面決定僅所列版次與語言，不推及空白或未提供的畫面；題級記錄未記逐語檢視。既有較新決定優先；IC 04 原圖存在題前線索疑慮，後續中性畫面候選未採用，不因歷史收件解除風險。答後不得提前。

```json
[
  {
    "receipt": {
      "tool": "cafe",
      "question_id": "au-cafe-order.surcharge-pending",
      "current_version_sha256": "d7fb0cc0c088afcfed1c3be131c99afd42eb74dfb1803d9a14df63f5de179a18",
      "current_source_version": "d0390dc473a4571b70c0d49519f6e3715255c7b9fdf4df737e8c23d0b2b692fd",
      "version_match": true,
      "status": "可採用",
      "record": {
        "question_id": "au-cafe-order.surcharge-pending",
        "version_sha256": "d7fb0cc0c088afcfed1c3be131c99afd42eb74dfb1803d9a14df63f5de179a18",
        "source_version": "d0390dc473a4571b70c0d49519f6e3715255c7b9fdf4df737e8c23d0b2b692fd",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:53:55.564Z"
      }
    },
    "reviewed_question": {
      "audio": [
        {
          "alt": "",
          "label": "p1 Just so you know, there is a 10 per cent weekend surcharge. Is that okay?",
          "sha256": "65d9f015791bc406d52b9b4efe9c81982853f5166173e751943e21a68b98ca75",
          "url": "/media/65d9f015791bc406d52b9b4efe9c81982853f5166173e751943e21a68b98ca75"
        },
        {
          "alt": "",
          "label": "p2 We have a 10 per cent surcharge on weekends. Is that all right?",
          "sha256": "c0ffaf486da3b7368608897edb0979ef4d059a37315b2a2b3687b48e91f3b5f0",
          "url": "/media/c0ffaf486da3b7368608897edb0979ef4d059a37315b2a2b3687b48e91f3b5f0"
        },
        {
          "alt": "",
          "label": "p3_mix There is an extra 10 per cent on weekends. Is that okay?",
          "sha256": "275937f169acae1790a099b8abac27f5464c112cd283b25ef26d47b3681d4ebf",
          "url": "/media/275937f169acae1790a099b8abac27f5464c112cd283b25ef26d47b3681d4ebf"
        },
        {
          "alt": "",
          "label": "response",
          "sha256": "6ee62654709cb8141539fa8359302a9c56f8f9231ad7cce45a340132d6059352",
          "url": "/media/6ee62654709cb8141539fa8359302a9c56f8f9231ad7cce45a340132d6059352"
        }
      ],
      "context": {
        "zh-Hans": "你在咖啡店，准备决定是否点餐；店员开口。",
        "zh-Hant": "你在咖啡店，準備決定是否點餐；店員開口。"
      },
      "decision_images": [
        {
          "alt": "另行決定繼續 zh-Hant：附加費告示仍顯示；未完成下單或付款。",
          "label": "另行決定繼續 zh-Hant",
          "sha256": "51efea6a90955626853879b4f5496d646e8101dcc62e3b74b321ac199aae2e07",
          "url": "/media/51efea6a90955626853879b4f5496d646e8101dcc62e3b74b321ac199aae2e07"
        },
        {
          "alt": "另行決定暫不點餐 zh-Hant：附加費告示仍顯示；未完成下單或付款。",
          "label": "另行決定暫不點餐 zh-Hant",
          "sha256": "36ae0a75418a497f84c19d4e0a76a8668ff43aea22d1d5749c0fc6f8fa4255b0",
          "url": "/media/36ae0a75418a497f84c19d4e0a76a8668ff43aea22d1d5749c0fc6f8fa4255b0"
        },
        {
          "alt": "音訊失敗 zh-Hant：附加費告示仍顯示；未完成下單或付款。",
          "label": "音訊失敗 zh-Hant",
          "sha256": "d94a8f0752fecc0b6bbd3172eb7747008432c093f825bd85f5330f09ecc8c653",
          "url": "/media/d94a8f0752fecc0b6bbd3172eb7747008432c093f825bd85f5330f09ecc8c653"
        },
        {
          "alt": "另行決定繼續 zh-Hans：附加費告示仍顯示；未完成下單或付款。",
          "label": "另行決定繼續 zh-Hans",
          "sha256": "fa97fc4fa74a53ebfd2544f85ff461cfc1d8940bbf5dd4a349f939cf68231bd4",
          "url": "/media/fa97fc4fa74a53ebfd2544f85ff461cfc1d8940bbf5dd4a349f939cf68231bd4"
        },
        {
          "alt": "另行決定暫不點餐 zh-Hans：附加費告示仍顯示；未完成下單或付款。",
          "label": "另行決定暫不點餐 zh-Hans",
          "sha256": "e5cf27bea575536b2563f4da51b7e1746cab3424fe702108f2601c308aa73836",
          "url": "/media/e5cf27bea575536b2563f4da51b7e1746cab3424fe702108f2601c308aa73836"
        },
        {
          "alt": "音訊失敗 zh-Hans：附加費告示仍顯示；未完成下單或付款。",
          "label": "音訊失敗 zh-Hans",
          "sha256": "d80a81dcb8ac07cecf922182d7e29c693a880b32b820409eb1e957b438310bfa",
          "url": "/media/d80a81dcb8ac07cecf922182d7e29c693a880b32b820409eb1e957b438310bfa"
        }
      ],
      "group": "旅遊點餐（顧客）",
      "id": "au-cafe-order.surcharge-pending",
      "images": [
        {
          "alt": "點餐顧客 · 題前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。練習情境重建；等待對方開口。",
          "label": "題前 zh-Hant",
          "sha256": "738f85bcae72b8885c313560ddf8b2094624e399ab0b42ae247b0da3f4e746e2",
          "url": "/media/738f85bcae72b8885c313560ddf8b2094624e399ab0b42ae247b0da3f4e746e2"
        },
        {
          "alt": "點餐顧客 · 答後示範。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。作答回饋後，請另行選擇是否繼續這是示範，不代表已下單或付款。暫不點餐時不播放肯定回應。",
          "label": "答後示範 zh-Hant",
          "sha256": "df46e3df9e85d7fe6d967093041f9b2173c854491c71025cadd5030b99d3ffb0",
          "url": "/media/df46e3df9e85d7fe6d967093041f9b2173c854491c71025cadd5030b99d3ffb0"
        },
        {
          "alt": "点餐顾客 · 题前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。练习情境重建；等待对方开口。",
          "label": "題前 zh-Hans",
          "sha256": "1b6a84f40581a0213af3689f4801f6be43ed0c67408ba7006358cdb154443d4e",
          "url": "/media/1b6a84f40581a0213af3689f4801f6be43ed0c67408ba7006358cdb154443d4e"
        },
        {
          "alt": "点餐顾客 · 答后示范。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。作答反馈后，请另行选择是否继续这是示范，不代表已下单或付款。暂不点餐时不播放肯定回应。",
          "label": "答後示範 zh-Hans",
          "sha256": "bfe956fea86bc68981d0c9777f4d99fc26f14d9c3f2fe0b3960277d83633a9a2",
          "url": "/media/bfe956fea86bc68981d0c9777f4d99fc26f14d9c3f2fe0b3960277d83633a9a2"
        }
      ],
      "phrases": [
        "Just so you know, there is a 10 per cent weekend surcharge. Is that okay?",
        "We have a 10 per cent surcharge on weekends. Is that all right?",
        "There is an extra 10 per cent on weekends. Is that okay?"
      ],
      "response": {
        "spoken_en_AU": "Yes, that’s fine.",
        "zh-Hans": "好的，没问题。",
        "zh-Hant": "好的，沒問題。"
      },
      "source_version": "d0390dc473a4571b70c0d49519f6e3715255c7b9fdf4df737e8c23d0b2b692fd",
      "version_sha256": "d7fb0cc0c088afcfed1c3be131c99afd42eb74dfb1803d9a14df63f5de179a18"
    },
    "data_sha256": "0989cf9093a0f376056bcabee479a4851f5bb082c645053e0b684f0d005c08e0",
    "original_sha256": "b6587308e993f8d0d53f64a2e5fcf01ca6ef9cebe44567e3b11e5a95349dff86"
  },
  {
    "receipt": {
      "tool": "cafe",
      "question_id": "au-cafe-order.order",
      "current_version_sha256": "5e749c080c49df8f5949a4eb50299651873397c491173585fb18db7f2d29f3cf",
      "current_source_version": "6b6780283b9a5aae7a12288c20751aea735c66c1b62ebf76d2a82ba78bdf2e38",
      "version_match": true,
      "status": "可採用",
      "record": {
        "question_id": "au-cafe-order.order",
        "version_sha256": "5e749c080c49df8f5949a4eb50299651873397c491173585fb18db7f2d29f3cf",
        "source_version": "6b6780283b9a5aae7a12288c20751aea735c66c1b62ebf76d2a82ba78bdf2e38",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:54:07.931Z"
      }
    },
    "reviewed_question": {
      "audio": [
        {
          "alt": "",
          "label": "p1 What can I get you?",
          "sha256": "cff8b3bdfdfe139b67f0a99bfd44364eae85428653635d305fec2300461f77e1",
          "url": "/media/cff8b3bdfdfe139b67f0a99bfd44364eae85428653635d305fec2300461f77e1"
        },
        {
          "alt": "",
          "label": "p2 What would you like to order?",
          "sha256": "0783e13e43d80e31c7a274affa9ff275d5884f0cebe8f588014175b344fd4814",
          "url": "/media/0783e13e43d80e31c7a274affa9ff275d5884f0cebe8f588014175b344fd4814"
        },
        {
          "alt": "",
          "label": "p3_mix What can I get for you today?",
          "sha256": "f1dabf8c72b64a5234d109146fae4f4265e3b9e6cc016c1292ace6fb7d838926",
          "url": "/media/f1dabf8c72b64a5234d109146fae4f4265e3b9e6cc016c1292ace6fb7d838926"
        },
        {
          "alt": "",
          "label": "response",
          "sha256": "e1fe02830357afd1cd386d610c4eef15b79d834e6b3427c894bb518beaa6d2ca",
          "url": "/media/e1fe02830357afd1cd386d610c4eef15b79d834e6b3427c894bb518beaa6d2ca"
        }
      ],
      "context": {
        "zh-Hans": "你到柜台，菜单有 flat white。",
        "zh-Hant": "你到櫃台，菜單有 flat white。"
      },
      "decision_images": [],
      "group": "旅遊點餐（顧客）",
      "id": "au-cafe-order.order",
      "images": [
        {
          "alt": "點餐顧客 · 題前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。練習情境重建；等待對方開口。",
          "label": "題前 zh-Hant",
          "sha256": "738f85bcae72b8885c313560ddf8b2094624e399ab0b42ae247b0da3f4e746e2",
          "url": "/media/738f85bcae72b8885c313560ddf8b2094624e399ab0b42ae247b0da3f4e746e2"
        },
        {
          "alt": "點餐顧客 · 答後示範。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。示範回應：A flat white, please.這是示範，不代表已下單或付款。",
          "label": "答後示範 zh-Hant",
          "sha256": "cd295c83b8b88a72bbf5b47e204e3182bbe3bc192d6f4ee4817437e18e9647b4",
          "url": "/media/cd295c83b8b88a72bbf5b47e204e3182bbe3bc192d6f4ee4817437e18e9647b4"
        },
        {
          "alt": "点餐顾客 · 题前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。练习情境重建；等待对方开口。",
          "label": "題前 zh-Hans",
          "sha256": "1b6a84f40581a0213af3689f4801f6be43ed0c67408ba7006358cdb154443d4e",
          "url": "/media/1b6a84f40581a0213af3689f4801f6be43ed0c67408ba7006358cdb154443d4e"
        },
        {
          "alt": "点餐顾客 · 答后示范。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。示范回应：A flat white, please.这是示范，不代表已下单或付款。",
          "label": "答後示範 zh-Hans",
          "sha256": "9f74776e12a83ad2185dd2f934a47eb5ab83dae261102f81223738e716e84cab",
          "url": "/media/9f74776e12a83ad2185dd2f934a47eb5ab83dae261102f81223738e716e84cab"
        }
      ],
      "phrases": [
        "What can I get you?",
        "What would you like to order?",
        "What can I get for you today?"
      ],
      "response": {
        "action_zh-Hant": null,
        "spoken_en_AU": "A flat white, please.",
        "zh-Hans": "一杯 flat white，谢谢。",
        "zh-Hant": "一杯 flat white，謝謝。"
      },
      "source_version": "6b6780283b9a5aae7a12288c20751aea735c66c1b62ebf76d2a82ba78bdf2e38",
      "version_sha256": "5e749c080c49df8f5949a4eb50299651873397c491173585fb18db7f2d29f3cf"
    },
    "data_sha256": "0989cf9093a0f376056bcabee479a4851f5bb082c645053e0b684f0d005c08e0",
    "original_sha256": "b6587308e993f8d0d53f64a2e5fcf01ca6ef9cebe44567e3b11e5a95349dff86"
  },
  {
    "receipt": {
      "tool": "cafe",
      "question_id": "au-cafe-order.size",
      "current_version_sha256": "6c2b1b5b7e550a0ecbc68d2c3aeffda70d584a52feedd070bcf1b09d1d03aa18",
      "current_source_version": "ebebbc39275212920b3ffaa85e56fc57a1deac91735b4775dc55a61c48d61ead",
      "version_match": true,
      "status": "可採用",
      "record": {
        "question_id": "au-cafe-order.size",
        "version_sha256": "6c2b1b5b7e550a0ecbc68d2c3aeffda70d584a52feedd070bcf1b09d1d03aa18",
        "source_version": "ebebbc39275212920b3ffaa85e56fc57a1deac91735b4775dc55a61c48d61ead",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:54:20.614Z"
      }
    },
    "reviewed_question": {
      "audio": [
        {
          "alt": "",
          "label": "p1 What size would you like?",
          "sha256": "6da44ceb508dfe1f1c3a304bb5291885aeaa8b33b63f8a0b28559327816d0f65",
          "url": "/media/6da44ceb508dfe1f1c3a304bb5291885aeaa8b33b63f8a0b28559327816d0f65"
        },
        {
          "alt": "",
          "label": "p2 Would you like a small or a large?",
          "sha256": "2272ec6ba319b9cb6907cb7bb1a30b089dbeee9d24bd8169dbc93b2949ef0cc0",
          "url": "/media/2272ec6ba319b9cb6907cb7bb1a30b089dbeee9d24bd8169dbc93b2949ef0cc0"
        },
        {
          "alt": "",
          "label": "p3_mix What size would you like your coffee?",
          "sha256": "21ba633e012ab2f9e92495e915889c563d1aff09d3cb8fa5e6e5a97bb96fdb45",
          "url": "/media/21ba633e012ab2f9e92495e915889c563d1aff09d3cb8fa5e6e5a97bb96fdb45"
        },
        {
          "alt": "",
          "label": "response",
          "sha256": "30968271a486ca2f236dadf74d08e7823f549d26f40a5f876ec5138d3efb424c",
          "url": "/media/30968271a486ca2f236dadf74d08e7823f549d26f40a5f876ec5138d3efb424c"
        }
      ],
      "context": {
        "zh-Hans": "你在咖啡店柜台，店员开口。",
        "zh-Hant": "你在咖啡店櫃台，店員開口。"
      },
      "decision_images": [],
      "group": "旅遊點餐（顧客）",
      "id": "au-cafe-order.size",
      "images": [
        {
          "alt": "點餐顧客 · 題前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。練習情境重建；等待對方開口。",
          "label": "題前 zh-Hant",
          "sha256": "738f85bcae72b8885c313560ddf8b2094624e399ab0b42ae247b0da3f4e746e2",
          "url": "/media/738f85bcae72b8885c313560ddf8b2094624e399ab0b42ae247b0da3f4e746e2"
        },
        {
          "alt": "點餐顧客 · 答後示範。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。假設想要大杯：A large, please.這是示範，不代表已下單或付款。",
          "label": "答後示範 zh-Hant",
          "sha256": "33bbfacdc6b2cf75f47c2ed673ad175c178e5f888888f2988fca1ea472afd0c4",
          "url": "/media/33bbfacdc6b2cf75f47c2ed673ad175c178e5f888888f2988fca1ea472afd0c4"
        },
        {
          "alt": "点餐顾客 · 题前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。练习情境重建；等待对方开口。",
          "label": "題前 zh-Hans",
          "sha256": "1b6a84f40581a0213af3689f4801f6be43ed0c67408ba7006358cdb154443d4e",
          "url": "/media/1b6a84f40581a0213af3689f4801f6be43ed0c67408ba7006358cdb154443d4e"
        },
        {
          "alt": "点餐顾客 · 答后示范。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。假设想要大杯：A large, please.这是示范，不代表已下单或付款。",
          "label": "答後示範 zh-Hans",
          "sha256": "ef2542b1c088b103632d81c15ce36babb4f2b8b0a9b8bd496bb9ee087ed07d15",
          "url": "/media/ef2542b1c088b103632d81c15ce36babb4f2b8b0a9b8bd496bb9ee087ed07d15"
        }
      ],
      "phrases": [
        "What size would you like?",
        "Would you like a small or a large?",
        "What size would you like your coffee?"
      ],
      "response": {
        "action_zh-Hant": null,
        "spoken_en_AU": "A large, please.",
        "zh-Hans": "大杯，谢谢。",
        "zh-Hant": "大杯，謝謝。"
      },
      "source_version": "ebebbc39275212920b3ffaa85e56fc57a1deac91735b4775dc55a61c48d61ead",
      "version_sha256": "6c2b1b5b7e550a0ecbc68d2c3aeffda70d584a52feedd070bcf1b09d1d03aa18"
    },
    "data_sha256": "0989cf9093a0f376056bcabee479a4851f5bb082c645053e0b684f0d005c08e0",
    "original_sha256": "b6587308e993f8d0d53f64a2e5fcf01ca6ef9cebe44567e3b11e5a95349dff86"
  },
  {
    "receipt": {
      "tool": "cafe",
      "question_id": "au-cafe-order.milk",
      "current_version_sha256": "fab7245d6bf0a7349f07e5433dc43f5b7c4f58c16f7a3772c7f7a8d9ba5f4e0c",
      "current_source_version": "54745be8653a5ab44cca77a2dbb4b667fb115b31805f5ce4d624c2f7b3732a96",
      "version_match": true,
      "status": "可採用",
      "record": {
        "question_id": "au-cafe-order.milk",
        "version_sha256": "fab7245d6bf0a7349f07e5433dc43f5b7c4f58c16f7a3772c7f7a8d9ba5f4e0c",
        "source_version": "54745be8653a5ab44cca77a2dbb4b667fb115b31805f5ce4d624c2f7b3732a96",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:54:31.297Z"
      }
    },
    "reviewed_question": {
      "audio": [
        {
          "alt": "",
          "label": "p1 What milk would you like?",
          "sha256": "4f445bbe06a223f2160678cfbd976e20a261cd7e794fccac6edaea081e0fbf9a",
          "url": "/media/4f445bbe06a223f2160678cfbd976e20a261cd7e794fccac6edaea081e0fbf9a"
        },
        {
          "alt": "",
          "label": "p2 Which milk would you like in that?",
          "sha256": "3d4669e3c67774ae29b9721bde70627e920a3f0d8a63c00a85c25b4408466d8a",
          "url": "/media/3d4669e3c67774ae29b9721bde70627e920a3f0d8a63c00a85c25b4408466d8a"
        },
        {
          "alt": "",
          "label": "p3_mix What kind of milk would you like?",
          "sha256": "b24691c9a8a9d9003d5bda0b77aeae129f93f848b6e97677dfaf029d2ec27509",
          "url": "/media/b24691c9a8a9d9003d5bda0b77aeae129f93f848b6e97677dfaf029d2ec27509"
        },
        {
          "alt": "",
          "label": "response",
          "sha256": "3c1d888e305eda765cf94359e8cb2c4daf195fe05ad0efdd2d4707c54b3aa057",
          "url": "/media/3c1d888e305eda765cf94359e8cb2c4daf195fe05ad0efdd2d4707c54b3aa057"
        }
      ],
      "context": {
        "zh-Hans": "你在咖啡店柜台，店员开口。",
        "zh-Hant": "你在咖啡店櫃台，店員開口。"
      },
      "decision_images": [],
      "group": "旅遊點餐（顧客）",
      "id": "au-cafe-order.milk",
      "images": [
        {
          "alt": "點餐顧客 · 題前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。練習情境重建；等待對方開口。",
          "label": "題前 zh-Hant",
          "sha256": "738f85bcae72b8885c313560ddf8b2094624e399ab0b42ae247b0da3f4e746e2",
          "url": "/media/738f85bcae72b8885c313560ddf8b2094624e399ab0b42ae247b0da3f4e746e2"
        },
        {
          "alt": "點餐顧客 · 答後示範。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。假設想要燕麥奶：Oat milk, please.這是示範，不代表已下單或付款。",
          "label": "答後示範 zh-Hant",
          "sha256": "3787f131fb04570bba6578b10921ab913f03ec2b80fd5d9c8faed0e4466edd64",
          "url": "/media/3787f131fb04570bba6578b10921ab913f03ec2b80fd5d9c8faed0e4466edd64"
        },
        {
          "alt": "点餐顾客 · 题前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。练习情境重建；等待对方开口。",
          "label": "題前 zh-Hans",
          "sha256": "1b6a84f40581a0213af3689f4801f6be43ed0c67408ba7006358cdb154443d4e",
          "url": "/media/1b6a84f40581a0213af3689f4801f6be43ed0c67408ba7006358cdb154443d4e"
        },
        {
          "alt": "点餐顾客 · 答后示范。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。假设想要燕麦奶：Oat milk, please.这是示范，不代表已下单或付款。",
          "label": "答後示範 zh-Hans",
          "sha256": "bb3772c88762af06de918d215c8adcc29cef3b59fb2b7b99a0a841f0fc4bdfd1",
          "url": "/media/bb3772c88762af06de918d215c8adcc29cef3b59fb2b7b99a0a841f0fc4bdfd1"
        }
      ],
      "phrases": [
        "What milk would you like?",
        "Which milk would you like in that?",
        "What kind of milk would you like?"
      ],
      "response": {
        "action_zh-Hant": null,
        "spoken_en_AU": "Oat milk, please.",
        "zh-Hans": "燕麦奶，谢谢。",
        "zh-Hant": "燕麥奶，謝謝。"
      },
      "source_version": "54745be8653a5ab44cca77a2dbb4b667fb115b31805f5ce4d624c2f7b3732a96",
      "version_sha256": "fab7245d6bf0a7349f07e5433dc43f5b7c4f58c16f7a3772c7f7a8d9ba5f4e0c"
    },
    "data_sha256": "0989cf9093a0f376056bcabee479a4851f5bb082c645053e0b684f0d005c08e0",
    "original_sha256": "b6587308e993f8d0d53f64a2e5fcf01ca6ef9cebe44567e3b11e5a95349dff86"
  },
  {
    "receipt": {
      "tool": "cafe",
      "question_id": "au-cafe-order.takeaway",
      "current_version_sha256": "ce3de6261e960e2a9c971ef346eed10f3e012e250d3bff363843d4dbc0ab59e6",
      "current_source_version": "92a8374acb39422ab214fec13c2afdcaa826d4991087d13bb4742a8d95c699b1",
      "version_match": true,
      "status": "可採用",
      "record": {
        "question_id": "au-cafe-order.takeaway",
        "version_sha256": "ce3de6261e960e2a9c971ef346eed10f3e012e250d3bff363843d4dbc0ab59e6",
        "source_version": "92a8374acb39422ab214fec13c2afdcaa826d4991087d13bb4742a8d95c699b1",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:54:43.329Z"
      }
    },
    "reviewed_question": {
      "audio": [
        {
          "alt": "",
          "label": "p1 Is that for here or takeaway?",
          "sha256": "1af49598a4fbe7b548e03ecd96e1f9eb3557e5b2ff706d3feb74bdca0f738689",
          "url": "/media/1af49598a4fbe7b548e03ecd96e1f9eb3557e5b2ff706d3feb74bdca0f738689"
        },
        {
          "alt": "",
          "label": "p2 Is that dine in or takeaway?",
          "sha256": "47ab9230c1af02b7ca89e2929c24d1f44b1db4a69674de7df984838eaf058277",
          "url": "/media/47ab9230c1af02b7ca89e2929c24d1f44b1db4a69674de7df984838eaf058277"
        },
        {
          "alt": "",
          "label": "p3_mix Would you like that here or to take away?",
          "sha256": "5669820ef938d3c61e888f70105c5e317af0bbcfe39b6269fc236ba6873f8d6a",
          "url": "/media/5669820ef938d3c61e888f70105c5e317af0bbcfe39b6269fc236ba6873f8d6a"
        },
        {
          "alt": "",
          "label": "response",
          "sha256": "49b6244e5d96802a70629f8378df959f660260a73fba9eda45ebb6876a7ca8cd",
          "url": "/media/49b6244e5d96802a70629f8378df959f660260a73fba9eda45ebb6876a7ca8cd"
        }
      ],
      "context": {
        "zh-Hans": "你在咖啡店柜台，店员开口。",
        "zh-Hant": "你在咖啡店櫃台，店員開口。"
      },
      "decision_images": [],
      "group": "旅遊點餐（顧客）",
      "id": "au-cafe-order.takeaway",
      "images": [
        {
          "alt": "點餐顧客 · 題前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。練習情境重建；等待對方開口。",
          "label": "題前 zh-Hant",
          "sha256": "738f85bcae72b8885c313560ddf8b2094624e399ab0b42ae247b0da3f4e746e2",
          "url": "/media/738f85bcae72b8885c313560ddf8b2094624e399ab0b42ae247b0da3f4e746e2"
        },
        {
          "alt": "點餐顧客 · 答後示範。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。畫面並列兩個未選取的外帶杯。假設想外帶：Takeaway, please.這是示範，不代表已下單或付款。",
          "label": "答後示範 zh-Hant",
          "sha256": "f5851e1d8c2dc15760bc0c02867f4c16fa873bc89babe3692da3f775a12058e6",
          "url": "/media/f5851e1d8c2dc15760bc0c02867f4c16fa873bc89babe3692da3f775a12058e6"
        },
        {
          "alt": "点餐顾客 · 题前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。练习情境重建；等待对方开口。",
          "label": "題前 zh-Hans",
          "sha256": "1b6a84f40581a0213af3689f4801f6be43ed0c67408ba7006358cdb154443d4e",
          "url": "/media/1b6a84f40581a0213af3689f4801f6be43ed0c67408ba7006358cdb154443d4e"
        },
        {
          "alt": "点餐顾客 · 答后示范。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。画面并列两个未选取的外带杯。假设想外带：Takeaway, please.这是示范，不代表已下单或付款。",
          "label": "答後示範 zh-Hans",
          "sha256": "c1ffa29c8d8d029c91897c776b73fa3d554afcc0ebad9d2c681e07b479504747",
          "url": "/media/c1ffa29c8d8d029c91897c776b73fa3d554afcc0ebad9d2c681e07b479504747"
        }
      ],
      "phrases": [
        "Is that for here or takeaway?",
        "Is that dine in or takeaway?",
        "Would you like that here or to take away?"
      ],
      "response": {
        "action_zh-Hant": null,
        "spoken_en_AU": "Takeaway, please.",
        "zh-Hans": "外带，谢谢。",
        "zh-Hant": "外帶，謝謝。"
      },
      "source_version": "92a8374acb39422ab214fec13c2afdcaa826d4991087d13bb4742a8d95c699b1",
      "version_sha256": "ce3de6261e960e2a9c971ef346eed10f3e012e250d3bff363843d4dbc0ab59e6"
    },
    "data_sha256": "0989cf9093a0f376056bcabee479a4851f5bb082c645053e0b684f0d005c08e0",
    "original_sha256": "b6587308e993f8d0d53f64a2e5fcf01ca6ef9cebe44567e3b11e5a95349dff86"
  },
  {
    "receipt": {
      "tool": "cafe",
      "question_id": "au-cafe-order.name",
      "current_version_sha256": "ea4710c0924fe0c7c9eca3330d53f24e073bdca1047354befcee8be2745a3286",
      "current_source_version": "cd847dd901c65bb18b6643ffaa2efe680bc5ce228e702c069da2977362c1e684",
      "version_match": true,
      "status": "可採用",
      "record": {
        "question_id": "au-cafe-order.name",
        "version_sha256": "ea4710c0924fe0c7c9eca3330d53f24e073bdca1047354befcee8be2745a3286",
        "source_version": "cd847dd901c65bb18b6643ffaa2efe680bc5ce228e702c069da2977362c1e684",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:54:54.781Z"
      }
    },
    "reviewed_question": {
      "audio": [
        {
          "alt": "",
          "label": "p1 Can I get a name for the order?",
          "sha256": "d41ce99b15f2c2ad48cd3590ad0852a50fd5e0025d92d92ad5dcb1b3c2e0b696",
          "url": "/media/d41ce99b15f2c2ad48cd3590ad0852a50fd5e0025d92d92ad5dcb1b3c2e0b696"
        },
        {
          "alt": "",
          "label": "p2 What name should I put on the order?",
          "sha256": "69401e5cac2d7702fd5daf406841a4d9d78a2f02ad86c9ae06397ba22abec899",
          "url": "/media/69401e5cac2d7702fd5daf406841a4d9d78a2f02ad86c9ae06397ba22abec899"
        },
        {
          "alt": "",
          "label": "p3_mix Can I have your name for the order?",
          "sha256": "b936cea356ee066201003626ef2651e8c274d6acf0b1470fdf0ca4693a6a20c8",
          "url": "/media/b936cea356ee066201003626ef2651e8c274d6acf0b1470fdf0ca4693a6a20c8"
        },
        {
          "alt": "",
          "label": "response",
          "sha256": "725f52fb9c87a51c015b6082335d3407520c11b23a34c2dce63fba7511104e96",
          "url": "/media/725f52fb9c87a51c015b6082335d3407520c11b23a34c2dce63fba7511104e96"
        }
      ],
      "context": {
        "zh-Hans": "你在咖啡店柜台，店员开口。",
        "zh-Hant": "你在咖啡店櫃台，店員開口。"
      },
      "decision_images": [],
      "group": "旅遊點餐（顧客）",
      "id": "au-cafe-order.name",
      "images": [
        {
          "alt": "點餐顧客 · 題前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。練習情境重建；等待對方開口。",
          "label": "題前 zh-Hant",
          "sha256": "738f85bcae72b8885c313560ddf8b2094624e399ab0b42ae247b0da3f4e746e2",
          "url": "/media/738f85bcae72b8885c313560ddf8b2094624e399ab0b42ae247b0da3f4e746e2"
        },
        {
          "alt": "點餐顧客 · 答後示範。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。畫面並列兩個未選取的外帶杯。假設叫 Sam：Sam.這是示範，不代表已下單或付款。",
          "label": "答後示範 zh-Hant",
          "sha256": "835849235b2304b6ae88122fa77b45a80630c33d89e4af7c49d16d735f640f3e",
          "url": "/media/835849235b2304b6ae88122fa77b45a80630c33d89e4af7c49d16d735f640f3e"
        },
        {
          "alt": "点餐顾客 · 题前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。练习情境重建；等待对方开口。",
          "label": "題前 zh-Hans",
          "sha256": "1b6a84f40581a0213af3689f4801f6be43ed0c67408ba7006358cdb154443d4e",
          "url": "/media/1b6a84f40581a0213af3689f4801f6be43ed0c67408ba7006358cdb154443d4e"
        },
        {
          "alt": "点餐顾客 · 答后示范。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。画面并列两个未选取的外带杯。假设叫 Sam：Sam.这是示范，不代表已下单或付款。",
          "label": "答後示範 zh-Hans",
          "sha256": "c609e0a563e28aba97d5fdbdabc4b4065db0761bd4341ea96796d2ff5044aa3d",
          "url": "/media/c609e0a563e28aba97d5fdbdabc4b4065db0761bd4341ea96796d2ff5044aa3d"
        }
      ],
      "phrases": [
        "Can I get a name for the order?",
        "What name should I put on the order?",
        "Can I have your name for the order?"
      ],
      "response": {
        "action_zh-Hant": null,
        "spoken_en_AU": "Sam.",
        "zh-Hans": "Sam。",
        "zh-Hant": "Sam。"
      },
      "source_version": "cd847dd901c65bb18b6643ffaa2efe680bc5ce228e702c069da2977362c1e684",
      "version_sha256": "ea4710c0924fe0c7c9eca3330d53f24e073bdca1047354befcee8be2745a3286"
    },
    "data_sha256": "0989cf9093a0f376056bcabee479a4851f5bb082c645053e0b684f0d005c08e0",
    "original_sha256": "b6587308e993f8d0d53f64a2e5fcf01ca6ef9cebe44567e3b11e5a95349dff86"
  }
]
```

## 12/03 同版題級原始收件

逐題固定來源、版本、原始匯出及同版狀態；原件 SHA `a712c6d8bfa5a8ce15126dc15db92fc8657193b2a502d2c41eb5cf0d824101c5`、清冊 SHA `6c566afc5df7f5835ad77f1e94d08185a4f93f83109efb5a6eb2ebb0cb19332f`、8766 快照 SHA `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。可採用僅限原題級及該版，未記逐語檢視；僅舊版表示此快照未見同版收件，不代表未審或拒絕。較新收件可覆蓋此歷史狀態，不能倒退套用；引用媒體雜湊不等於新增音訊採用或可重用權利。

```json
[
  {
    "question_id": "au-cafe-order.surcharge-pending",
    "batch": "scenes-au-travel-01",
    "source_path": "scenes-au-travel-01/draft-v6.json",
    "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
    "version_sha256": "d0390dc473a4571b70c0d49519f6e3715255c7b9fdf4df737e8c23d0b2b692fd",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-travel-01",
        "question_id": "au-cafe-order.surcharge-pending",
        "version_sha256": "d0390dc473a4571b70c0d49519f6e3715255c7b9fdf4df737e8c23d0b2b692fd",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:27:47.024Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 Just so you know, there is a 10 per cent weekend surcharge. Is that okay?",
        "path": "scenes-au-travel-01/audio-fee-v1/dry/au-cafe-order.surcharge-pending-p1.mp3",
        "sha256": "65d9f015791bc406d52b9b4efe9c81982853f5166173e751943e21a68b98ca75",
        "actual_sha256": "65d9f015791bc406d52b9b4efe9c81982853f5166173e751943e21a68b98ca75",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 We have a 10 per cent surcharge on weekends. Is that all right?",
        "path": "scenes-au-travel-01/audio-fee-v1/dry/au-cafe-order.surcharge-pending-p2.mp3",
        "sha256": "c0ffaf486da3b7368608897edb0979ef4d059a37315b2a2b3687b48e91f3b5f0",
        "actual_sha256": "c0ffaf486da3b7368608897edb0979ef4d059a37315b2a2b3687b48e91f3b5f0",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix There is an extra 10 per cent on weekends. Is that okay?",
        "path": "scenes-au-travel-01/audio-fee-v1/mix/au-cafe-order.surcharge-pending-p3.mp3",
        "sha256": "275937f169acae1790a099b8abac27f5464c112cd283b25ef26d47b3681d4ebf",
        "actual_sha256": "275937f169acae1790a099b8abac27f5464c112cd283b25ef26d47b3681d4ebf",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-travel-01/audio-fee-v1/dry/au-cafe-order.surcharge-pending-response.mp3",
        "sha256": "6ee62654709cb8141539fa8359302a9c56f8f9231ad7cce45a340132d6059352",
        "actual_sha256": "6ee62654709cb8141539fa8359302a9c56f8f9231ad7cce45a340132d6059352",
        "match": true
      },
      {
        "kind": "images",
        "label": "共用背景候選",
        "path": "scenes-three-audiences/delivery-gaps-followup-v4-2026-12-02/shared-cafe-background.svg",
        "sha256": "542eab533c6947027eda49725dbdf54ab999e728e6fba6d991a24481a053508f",
        "actual_sha256": "542eab533c6947027eda49725dbdf54ab999e728e6fba6d991a24481a053508f",
        "match": true
      },
      {
        "kind": "images",
        "label": "共用菜單候選",
        "path": "scenes-three-audiences/delivery-gaps-followup-v4-2026-12-02/shared-cafe-menu.svg",
        "sha256": "09d0941e90c12b8962eb2fe2cdd99ac068d497110ee14ef3c507fff2b7dc01f3",
        "actual_sha256": "09d0941e90c12b8962eb2fe2cdd99ac068d497110ee14ef3c507fff2b7dc01f3",
        "match": true
      },
      {
        "kind": "images",
        "label": "共用杯型候選",
        "path": "scenes-three-audiences/delivery-gaps-followup-v4-2026-12-02/shared-cafe-cups.svg",
        "sha256": "b58fce43556dd848eaff63d0a15b99ff5746ebb3c0dd9da7d85ff910b6b6dc0b",
        "actual_sha256": "b58fce43556dd848eaff63d0a15b99ff5746ebb3c0dd9da7d85ff910b6b6dc0b",
        "match": true
      },
      {
        "kind": "images",
        "label": "週末告示候選",
        "path": "scenes-three-audiences/delivery-gaps-followup-v4-2026-12-02/weekend-disclosure.svg",
        "sha256": "759622cf79e1d7ffb4658b4771ed748fb95ba60bb499ba06f3e7f307a120fd44",
        "actual_sha256": "759622cf79e1d7ffb4658b4771ed748fb95ba60bb499ba06f3e7f307a120fd44",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-cafe-order.order",
    "batch": "scenes-au-travel-01",
    "source_path": "scenes-au-travel-01/draft-v6.json",
    "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
    "version_sha256": "8f5159f8aa0cf80c45109560593fd1fe4cff869beeb8c53af1af63556904dea3",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-travel-01",
        "question_id": "au-cafe-order.order",
        "version_sha256": "8f5159f8aa0cf80c45109560593fd1fe4cff869beeb8c53af1af63556904dea3",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:28:00.825Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 What can I get you?",
        "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.order-p1.mp3",
        "sha256": "cff8b3bdfdfe139b67f0a99bfd44364eae85428653635d305fec2300461f77e1",
        "actual_sha256": "cff8b3bdfdfe139b67f0a99bfd44364eae85428653635d305fec2300461f77e1",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 What would you like to order?",
        "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.order-p2.mp3",
        "sha256": "0783e13e43d80e31c7a274affa9ff275d5884f0cebe8f588014175b344fd4814",
        "actual_sha256": "0783e13e43d80e31c7a274affa9ff275d5884f0cebe8f588014175b344fd4814",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix What can I get for you today?",
        "path": "scenes-au-travel-01/audio-v2/mix/au-cafe-order.order-p3.mp3",
        "sha256": "f1dabf8c72b64a5234d109146fae4f4265e3b9e6cc016c1292ace6fb7d838926",
        "actual_sha256": "f1dabf8c72b64a5234d109146fae4f4265e3b9e6cc016c1292ace6fb7d838926",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.order-response.mp3",
        "sha256": "e1fe02830357afd1cd386d610c4eef15b79d834e6b3427c894bb518beaa6d2ca",
        "actual_sha256": "e1fe02830357afd1cd386d610c4eef15b79d834e6b3427c894bb518beaa6d2ca",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/au-reveal-followup-2026-12-03/visuals/au-cafe-order.order.before.zh-Hant.svg",
        "sha256": "738f85bcae72b8885c313560ddf8b2094624e399ab0b42ae247b0da3f4e746e2",
        "actual_sha256": "738f85bcae72b8885c313560ddf8b2094624e399ab0b42ae247b0da3f4e746e2",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/au-reveal-followup-2026-12-03/visuals/au-cafe-order.order.after.zh-Hant.svg",
        "sha256": "cd295c83b8b88a72bbf5b47e204e3182bbe3bc192d6f4ee4817437e18e9647b4",
        "actual_sha256": "cd295c83b8b88a72bbf5b47e204e3182bbe3bc192d6f4ee4817437e18e9647b4",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/au-reveal-followup-2026-12-03/visuals/au-cafe-order.order.before.zh-Hans.svg",
        "sha256": "1b6a84f40581a0213af3689f4801f6be43ed0c67408ba7006358cdb154443d4e",
        "actual_sha256": "1b6a84f40581a0213af3689f4801f6be43ed0c67408ba7006358cdb154443d4e",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/au-reveal-followup-2026-12-03/visuals/au-cafe-order.order.after.zh-Hans.svg",
        "sha256": "9f74776e12a83ad2185dd2f934a47eb5ab83dae261102f81223738e716e84cab",
        "actual_sha256": "9f74776e12a83ad2185dd2f934a47eb5ab83dae261102f81223738e716e84cab",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-cafe-order.size",
    "batch": "scenes-au-travel-01",
    "source_path": "scenes-au-travel-01/draft-v6.json",
    "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
    "version_sha256": "ebebbc39275212920b3ffaa85e56fc57a1deac91735b4775dc55a61c48d61ead",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-travel-01",
        "question_id": "au-cafe-order.size",
        "version_sha256": "ebebbc39275212920b3ffaa85e56fc57a1deac91735b4775dc55a61c48d61ead",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:28:12.458Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 What size would you like?",
        "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.size-p1.mp3",
        "sha256": "6da44ceb508dfe1f1c3a304bb5291885aeaa8b33b63f8a0b28559327816d0f65",
        "actual_sha256": "6da44ceb508dfe1f1c3a304bb5291885aeaa8b33b63f8a0b28559327816d0f65",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 Would you like a small or a large?",
        "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.size-p2.mp3",
        "sha256": "2272ec6ba319b9cb6907cb7bb1a30b089dbeee9d24bd8169dbc93b2949ef0cc0",
        "actual_sha256": "2272ec6ba319b9cb6907cb7bb1a30b089dbeee9d24bd8169dbc93b2949ef0cc0",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix What size would you like your coffee?",
        "path": "scenes-au-travel-01/audio-v2/mix/au-cafe-order.size-p3.mp3",
        "sha256": "21ba633e012ab2f9e92495e915889c563d1aff09d3cb8fa5e6e5a97bb96fdb45",
        "actual_sha256": "21ba633e012ab2f9e92495e915889c563d1aff09d3cb8fa5e6e5a97bb96fdb45",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.size-response.mp3",
        "sha256": "30968271a486ca2f236dadf74d08e7823f549d26f40a5f876ec5138d3efb424c",
        "actual_sha256": "30968271a486ca2f236dadf74d08e7823f549d26f40a5f876ec5138d3efb424c",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/before.zh-Hant.svg",
        "sha256": "be83f55e4b12bc49cb13c70fe946c156b572b27f57cd829bae2903fc48e0d397",
        "actual_sha256": "be83f55e4b12bc49cb13c70fe946c156b572b27f57cd829bae2903fc48e0d397",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/before.zh-Hans.svg",
        "sha256": "960692c1d7fab51bb9f78e325eccc20a9d15f79a5e53db04f921050cd8cd0dde",
        "actual_sha256": "960692c1d7fab51bb9f78e325eccc20a9d15f79a5e53db04f921050cd8cd0dde",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/size.after.zh-Hant.svg",
        "sha256": "198606fc7dfc648ed499f20fce75182dddcc375d6e3e6cf5bf9462271ce82777",
        "actual_sha256": "198606fc7dfc648ed499f20fce75182dddcc375d6e3e6cf5bf9462271ce82777",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/size.after.zh-Hans.svg",
        "sha256": "c2ce292d3bf6d8f2615cecf519bb98b0cb8f0ba8205b33967b450a07d157cf93",
        "actual_sha256": "c2ce292d3bf6d8f2615cecf519bb98b0cb8f0ba8205b33967b450a07d157cf93",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-cafe-order.milk",
    "batch": "scenes-au-travel-01",
    "source_path": "scenes-au-travel-01/draft-v6.json",
    "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
    "version_sha256": "54745be8653a5ab44cca77a2dbb4b667fb115b31805f5ce4d624c2f7b3732a96",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-travel-01",
        "question_id": "au-cafe-order.milk",
        "version_sha256": "54745be8653a5ab44cca77a2dbb4b667fb115b31805f5ce4d624c2f7b3732a96",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:28:23.524Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 What milk would you like?",
        "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.milk-p1.mp3",
        "sha256": "4f445bbe06a223f2160678cfbd976e20a261cd7e794fccac6edaea081e0fbf9a",
        "actual_sha256": "4f445bbe06a223f2160678cfbd976e20a261cd7e794fccac6edaea081e0fbf9a",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 Which milk would you like in that?",
        "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.milk-p2.mp3",
        "sha256": "3d4669e3c67774ae29b9721bde70627e920a3f0d8a63c00a85c25b4408466d8a",
        "actual_sha256": "3d4669e3c67774ae29b9721bde70627e920a3f0d8a63c00a85c25b4408466d8a",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix What kind of milk would you like?",
        "path": "scenes-au-travel-01/audio-v2/mix/au-cafe-order.milk-p3.mp3",
        "sha256": "b24691c9a8a9d9003d5bda0b77aeae129f93f848b6e97677dfaf029d2ec27509",
        "actual_sha256": "b24691c9a8a9d9003d5bda0b77aeae129f93f848b6e97677dfaf029d2ec27509",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.milk-response.mp3",
        "sha256": "3c1d888e305eda765cf94359e8cb2c4daf195fe05ad0efdd2d4707c54b3aa057",
        "actual_sha256": "3c1d888e305eda765cf94359e8cb2c4daf195fe05ad0efdd2d4707c54b3aa057",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/before.zh-Hant.svg",
        "sha256": "be83f55e4b12bc49cb13c70fe946c156b572b27f57cd829bae2903fc48e0d397",
        "actual_sha256": "be83f55e4b12bc49cb13c70fe946c156b572b27f57cd829bae2903fc48e0d397",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/before.zh-Hans.svg",
        "sha256": "960692c1d7fab51bb9f78e325eccc20a9d15f79a5e53db04f921050cd8cd0dde",
        "actual_sha256": "960692c1d7fab51bb9f78e325eccc20a9d15f79a5e53db04f921050cd8cd0dde",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/milk.after.zh-Hant.svg",
        "sha256": "d1a126b1592a9db1ca426e0951498f7f22b86101a00992d7897588e10c9cc922",
        "actual_sha256": "d1a126b1592a9db1ca426e0951498f7f22b86101a00992d7897588e10c9cc922",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/milk.after.zh-Hans.svg",
        "sha256": "7020d6044c9803d170b1b807804bbbbe9abe392de4f437a9673423ddd13cb16c",
        "actual_sha256": "7020d6044c9803d170b1b807804bbbbe9abe392de4f437a9673423ddd13cb16c",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-cafe-order.takeaway",
    "batch": "scenes-au-travel-01",
    "source_path": "scenes-au-travel-01/draft-v6.json",
    "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
    "version_sha256": "92a8374acb39422ab214fec13c2afdcaa826d4991087d13bb4742a8d95c699b1",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-travel-01",
        "question_id": "au-cafe-order.takeaway",
        "version_sha256": "92a8374acb39422ab214fec13c2afdcaa826d4991087d13bb4742a8d95c699b1",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:28:37.574Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 Is that for here or takeaway?",
        "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.takeaway-p1.mp3",
        "sha256": "1af49598a4fbe7b548e03ecd96e1f9eb3557e5b2ff706d3feb74bdca0f738689",
        "actual_sha256": "1af49598a4fbe7b548e03ecd96e1f9eb3557e5b2ff706d3feb74bdca0f738689",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 Is that dine in or takeaway?",
        "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.takeaway-p2.mp3",
        "sha256": "47ab9230c1af02b7ca89e2929c24d1f44b1db4a69674de7df984838eaf058277",
        "actual_sha256": "47ab9230c1af02b7ca89e2929c24d1f44b1db4a69674de7df984838eaf058277",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix Would you like that here or to take away?",
        "path": "scenes-au-travel-01/audio-v2/mix/au-cafe-order.takeaway-p3.mp3",
        "sha256": "5669820ef938d3c61e888f70105c5e317af0bbcfe39b6269fc236ba6873f8d6a",
        "actual_sha256": "5669820ef938d3c61e888f70105c5e317af0bbcfe39b6269fc236ba6873f8d6a",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.takeaway-response.mp3",
        "sha256": "49b6244e5d96802a70629f8378df959f660260a73fba9eda45ebb6876a7ca8cd",
        "actual_sha256": "49b6244e5d96802a70629f8378df959f660260a73fba9eda45ebb6876a7ca8cd",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/before.zh-Hant.svg",
        "sha256": "be83f55e4b12bc49cb13c70fe946c156b572b27f57cd829bae2903fc48e0d397",
        "actual_sha256": "be83f55e4b12bc49cb13c70fe946c156b572b27f57cd829bae2903fc48e0d397",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/before.zh-Hans.svg",
        "sha256": "960692c1d7fab51bb9f78e325eccc20a9d15f79a5e53db04f921050cd8cd0dde",
        "actual_sha256": "960692c1d7fab51bb9f78e325eccc20a9d15f79a5e53db04f921050cd8cd0dde",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/takeaway.after.zh-Hant.svg",
        "sha256": "7ae0a2b4f3d8fd898d6dafa9dba374dee26b9c08b957d92fa7fae922dc4b6c24",
        "actual_sha256": "7ae0a2b4f3d8fd898d6dafa9dba374dee26b9c08b957d92fa7fae922dc4b6c24",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/takeaway.after.zh-Hans.svg",
        "sha256": "0b77332add19f4e9e04655bf91d5a9b38270ce56874b67e42882f3713065ea7a",
        "actual_sha256": "0b77332add19f4e9e04655bf91d5a9b38270ce56874b67e42882f3713065ea7a",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-cafe-order.name",
    "batch": "scenes-au-travel-01",
    "source_path": "scenes-au-travel-01/draft-v6.json",
    "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
    "version_sha256": "cd847dd901c65bb18b6643ffaa2efe680bc5ce228e702c069da2977362c1e684",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-travel-01",
        "question_id": "au-cafe-order.name",
        "version_sha256": "cd847dd901c65bb18b6643ffaa2efe680bc5ce228e702c069da2977362c1e684",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:28:50.857Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 Can I get a name for the order?",
        "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.name-p1.mp3",
        "sha256": "d41ce99b15f2c2ad48cd3590ad0852a50fd5e0025d92d92ad5dcb1b3c2e0b696",
        "actual_sha256": "d41ce99b15f2c2ad48cd3590ad0852a50fd5e0025d92d92ad5dcb1b3c2e0b696",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 What name should I put on the order?",
        "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.name-p2.mp3",
        "sha256": "69401e5cac2d7702fd5daf406841a4d9d78a2f02ad86c9ae06397ba22abec899",
        "actual_sha256": "69401e5cac2d7702fd5daf406841a4d9d78a2f02ad86c9ae06397ba22abec899",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix Can I have your name for the order?",
        "path": "scenes-au-travel-01/audio-v2/mix/au-cafe-order.name-p3.mp3",
        "sha256": "b936cea356ee066201003626ef2651e8c274d6acf0b1470fdf0ca4693a6a20c8",
        "actual_sha256": "b936cea356ee066201003626ef2651e8c274d6acf0b1470fdf0ca4693a6a20c8",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-travel-01/audio-v2/dry/au-cafe-order.name-response.mp3",
        "sha256": "725f52fb9c87a51c015b6082335d3407520c11b23a34c2dce63fba7511104e96",
        "actual_sha256": "725f52fb9c87a51c015b6082335d3407520c11b23a34c2dce63fba7511104e96",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/before.zh-Hant.svg",
        "sha256": "be83f55e4b12bc49cb13c70fe946c156b572b27f57cd829bae2903fc48e0d397",
        "actual_sha256": "be83f55e4b12bc49cb13c70fe946c156b572b27f57cd829bae2903fc48e0d397",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/before.zh-Hans.svg",
        "sha256": "960692c1d7fab51bb9f78e325eccc20a9d15f79a5e53db04f921050cd8cd0dde",
        "actual_sha256": "960692c1d7fab51bb9f78e325eccc20a9d15f79a5e53db04f921050cd8cd0dde",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/name.after.zh-Hant.svg",
        "sha256": "ac07e81f89b58ecf42fb93f801bee0c9fa21398ee519c212e8954f64e0121dfb",
        "actual_sha256": "ac07e81f89b58ecf42fb93f801bee0c9fa21398ee519c212e8954f64e0121dfb",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/cafe-neutral-before-2026-12-02/name.after.zh-Hans.svg",
        "sha256": "5bc7521ab6f75ee9a8ba89022454faf2e77ef868a8abaafa33ecefe04a77b10e",
        "actual_sha256": "5bc7521ab6f75ee9a8ba89022454faf2e77ef868a8abaafa33ecefe04a77b10e",
        "match": true
      }
    ]
  }
]
```
