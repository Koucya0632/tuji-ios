# 海灘救生員指示 — au-beach-lifeguard

**舊版固定來源，非可發布定稿。** 客群：澳洲旅遊；來源 `source-8766-snapshot.json` SHA-256 `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。下列原始欄位完整照錄，包含題前、問法、選項／回應及媒體引用，正選僅以來源可證資料為準；來源若未明示則不得推斷。題前和答後不可互換；視覺、語音、音床、權利、詞條及 App 時序均待核。後續決定高於本基底；逐題未對齊的新決定與待決問題必須合併後才能交付。

## 較新已採用安全補充及本題資料

安全文字必須於此題答對、答錯、跳過後顯示；答前隱藏，不能為避免提示而延後。跳過進度與跨題呈現另待決；草稿不代表原生已接線。來源 `beach-safety-accepted-integration-2026-12-15/data.json` SHA `f661f7f78a204dc72b4ded81f201bcaf388bd737c35a4f55f8ae02c90b9ac343`。

```json
{
  "id": "au-beach-lifeguard.return-flags",
  "source_version": "ee08baad2d52d308d09b6dd1f60cf88c583b4094a961bf040b49f1b035e07667",
  "context": {
    "zh-Hans": "你在海边水中，救生员向你说话。",
    "zh-Hant": "你在海邊水中，救生員向你說話。"
  },
  "before": {
    "zh-Hans": "你在海边水中，救生员向你说话。",
    "zh-Hant": "你在海邊水中，救生員向你說話。"
  },
  "choices": [
    {
      "id": "a",
      "zh-Hans": "回到旗子之间",
      "zh-Hant": "回到旗子之間"
    },
    {
      "id": "b",
      "zh-Hans": "往旗子外游",
      "zh-Hant": "往旗子外游"
    },
    {
      "id": "c",
      "zh-Hans": "往岩石区游",
      "zh-Hant": "往岩石區游"
    }
  ],
  "correct": "a",
  "after_feedback": {
    "zh-Hans": "回到旗子之间。",
    "zh-Hant": "回到旗子之間。"
  },
  "after_correct_case": null,
  "response": {
    "action_zh-Hant": "依指示返回旗子之間",
    "spoken_en_AU": "Okay.",
    "zh-Hans": "好的。",
    "zh-Hant": "好的。"
  },
  "localized_action": null,
  "audio": [
    {
      "label": "p1 Please come back between the flags.",
      "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.return-flags-p1.mp3",
      "sha256": "81dac72c385b7b4604fd29134961b589a7abe3a3ec0b143bea74a391e08718e6",
      "transcript_verified": "Please come back between the flags.",
      "url": "../../scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.return-flags-p1.mp3"
    },
    {
      "label": "p2 Come back to the area between the flags, please.",
      "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.return-flags-p2.mp3",
      "sha256": "4a2d44ec35278773b60342ba9dfd5738492e4de687faa6c13496a51e49244584",
      "transcript_verified": "Come back to the area between the flags, please.",
      "url": "../../scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.return-flags-p2.mp3"
    },
    {
      "label": "p3_mix Please return to the area between the flags.",
      "path": "scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.return-flags-p3.mp3",
      "sha256": "5ea90cf2e40a64284d8d161f2653c8baab50ad2acaf33981256d0dc1d1641938",
      "transcript_verified": "Please return to the area between the flags.",
      "url": "../../scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.return-flags-p3.mp3"
    },
    {
      "label": "response",
      "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.return-flags-response.mp3",
      "sha256": "7327215f4ff4371afcd3a3d550c291eeaa6b3976c9da1896b2ccff1ed5e3e405",
      "transcript_verified": "Okay.",
      "url": "../../scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.return-flags-response.mp3"
    }
  ],
  "version_sha256": "4639471a91bc2aac4c00dbb2db6cb659774de04e81cfb015354c54cfb8e01495",
  "safety_after_question": {
    "zh-Hans": "这是救生员在此例中的指示。如果被离岸流困住，保持冷静、漂浮，举手并呼救，不要逆流硬游。",
    "zh-Hant": "這是救生員在此例中的指示。若被離岸流困住，保持冷靜、漂浮，舉手並呼救，不要逆流硬游。"
  }
}
```
## au-beach-lifeguard.between-flags

```json
{
  "audio": [
    {
      "label": "p1 Please swim between the red and yellow flags.",
      "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.between-flags-p1.mp3",
      "sha256": "e29ff224a663e9e7a8fc6a06780e68f4e85fdf947bc543a2215264e9d2f2d566",
      "transcript_verified": "Please swim between the red and yellow flags.",
      "url": "/media/e29ff224a663e9e7a8fc6a06780e68f4e85fdf947bc543a2215264e9d2f2d566"
    },
    {
      "label": "p2 Stay between the red and yellow flags when you swim.",
      "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.between-flags-p2.mp3",
      "sha256": "040156716434e6f2f1db69e9cf87c8375d9f29a93efbc0d441e9ea0cb8861fb3",
      "transcript_verified": "Stay between the red and yellow flags when you swim.",
      "url": "/media/040156716434e6f2f1db69e9cf87c8375d9f29a93efbc0d441e9ea0cb8861fb3"
    },
    {
      "label": "p3_mix Swim in between those red and yellow flags, please.",
      "path": "scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.between-flags-p3.mp3",
      "sha256": "d166b7c7db6f0e09a9158ef1b77954fd89bce5f4e1a55db54dfbca83f477ccb2",
      "transcript_verified": "Swim in between those red and yellow flags, please.",
      "url": "/media/d166b7c7db6f0e09a9158ef1b77954fd89bce5f4e1a55db54dfbca83f477ccb2"
    },
    {
      "label": "response",
      "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.between-flags-response.mp3",
      "sha256": "2b62c2e391faec7967388e8163a64f93f47df0fef67b6ece9ab7de144a8da425",
      "transcript_verified": "Okay.",
      "url": "/media/2b62c2e391faec7967388e8163a64f93f47df0fef67b6ece9ab7de144a8da425"
    }
  ],
  "batch": "scenes-au-travel-01",
  "context": {
    "zh-Hans": "海滩有救生员巡逻，红黄旗已设置。",
    "zh-Hant": "海灘有救生員巡邏，紅黃旗已設置。"
  },
  "disabled": false,
  "id": "au-beach-lifeguard.between-flags",
  "images": [
    {
      "label": "題前 zh-Hant",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.between-flags.before.zh-Hant.svg",
      "sha256": "d1ca24f2a8e72cdc9cbf3cfb7efb865e3a6b74e944da5ae4310db674ddf4ff99",
      "url": "/media/d1ca24f2a8e72cdc9cbf3cfb7efb865e3a6b74e944da5ae4310db674ddf4ff99"
    },
    {
      "label": "答後 zh-Hant",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.between-flags.after.zh-Hant.svg",
      "sha256": "f403785bbde453ea5b6e95164be05fcd7e0ed8fdd9392bc07fd5cc310078ce03",
      "url": "/media/f403785bbde453ea5b6e95164be05fcd7e0ed8fdd9392bc07fd5cc310078ce03"
    },
    {
      "label": "題前 zh-Hans",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.between-flags.before.zh-Hans.svg",
      "sha256": "d46b5adafd04d40413cc326113c9268cb5d9f470b8c84a4c2cd3e0e5fdc016f5",
      "url": "/media/d46b5adafd04d40413cc326113c9268cb5d9f470b8c84a4c2cd3e0e5fdc016f5"
    },
    {
      "label": "答後 zh-Hans",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.between-flags.after.zh-Hans.svg",
      "sha256": "763bf561d53f6aa2e7bf421224b7858fa77294e9683e5828de1e0fc4a52fc468",
      "url": "/media/763bf561d53f6aa2e7bf421224b7858fa77294e9683e5828de1e0fc4a52fc468"
    }
  ],
  "review_text": {
    "after_feedback": {
      "zh-Hans": "在红黄旗之间游泳。",
      "zh-Hant": "在紅黃旗之間游泳。"
    },
    "atlas": {
      "candidates": [],
      "dependency": "候選未正式綁定；空列非證明缺詞，須圖鑑查重與產品確認",
      "learning": "zh-en",
      "presentation": "題前不展示含答案的詞條／圖片",
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505"
    },
    "before": {
      "zh-Hans": "海滩有救生员巡逻，红黄旗已设置。",
      "zh-Hant": "海灘有救生員巡邏，紅黃旗已設置。"
    },
    "choices": [
      {
        "id": "a",
        "zh-Hans": "在红黄旗之间游泳",
        "zh-Hant": "在紅黃旗之間游泳"
      },
      {
        "id": "b",
        "zh-Hans": "在两旗外游泳",
        "zh-Hant": "在兩旗外游泳"
      },
      {
        "id": "c",
        "zh-Hans": "沿岩石旁游泳",
        "zh-Hant": "沿岩石旁游泳"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-beach-lifeguard.between-flags",
    "kind": "listening",
    "meaning_zh-Hans": "在红黄旗之间游泳",
    "meaning_zh-Hant": "在紅黃旗之間游泳",
    "media": {
      "audio_manifest": "audio-v2/manifest.json",
      "audio_manifest_sha256": "8978cf99539888a6137382a2e61366d1941c8385208bc2ec2d71b0bfbc0972d9",
      "locale": "en-AU",
      "p1": "audio-v2/dry/au-beach-lifeguard.between-flags-p1.mp3",
      "p2": "audio-v2/dry/au-beach-lifeguard.between-flags-p2.mp3",
      "p3": "audio-v2/mix/au-beach-lifeguard.between-flags-p3.mp3",
      "p3_dry": "audio-v2/dry/au-beach-lifeguard.between-flags-p3.mp3",
      "p3_fast_dry": "audio-v2/fast/au-beach-lifeguard.between-flags-p3.mp3",
      "p3_processing": "p3 為 atempo=1.25 的快速版，已混入合成音床；播放不得再次疊加音床",
      "response": "audio-v2/dry/au-beach-lifeguard.between-flags-response.mp3",
      "screen_ids": [],
      "screen_variants": null,
      "status": "本機音訊候選已產生；待真人聽審、權利與 App 驗證",
      "visual": "未生成；虛構品牌，逐題操作與介面待製",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede；帳號可用與澳洲口音需確認"
    },
    "native_review": "制度類及澳洲口音依需求待審",
    "phrasings": [
      "Please swim between the red and yellow flags.",
      "Stay between the red and yellow flags when you swim.",
      "Swim in between those red and yellow flags, please."
    ],
    "response": {
      "action_zh-Hant": "只在紅黃旗之間游泳",
      "spoken_en_AU": "Okay.",
      "zh-Hans": "好的。",
      "zh-Hant": "好的。"
    },
    "review": "未進行",
    "speaker": "救生員",
    "status": "文字初稿，待獨立審查",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_path": "scenes-au-travel-01/draft-v6.json",
  "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
  "version_sha256": "a5ea34de5a0bc6ee3a5b73b25bd91c10c7fe0b653e860f100ce2f57c833fc1ff"
}
```
## au-beach-lifeguard.rip-warning

```json
{
  "audio": [
    {
      "label": "p1 There’s a rip over there.",
      "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.rip-warning-p1.mp3",
      "sha256": "95fa4eaa1fc0b6a484cc1eedebb480201b6b00c47ae9ba5f50cef166fb66a412",
      "transcript_verified": "There’s a rip over there.",
      "url": "/media/95fa4eaa1fc0b6a484cc1eedebb480201b6b00c47ae9ba5f50cef166fb66a412"
    },
    {
      "label": "p2 There’s a rip current over there.",
      "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.rip-warning-p2.mp3",
      "sha256": "c6d21c65ecde28e35ad36f34692974a1e63a2ebef2f5a05ac3761497b7cde538",
      "transcript_verified": "There’s a rip current over there.",
      "url": "/media/c6d21c65ecde28e35ad36f34692974a1e63a2ebef2f5a05ac3761497b7cde538"
    },
    {
      "label": "p3_mix That area over there has a rip.",
      "path": "scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.rip-warning-p3.mp3",
      "sha256": "8f6091e71d348c51a45436670eedc5c30cab46e60828d5e0acc2af73928adc7d",
      "transcript_verified": "That area over there has a rip.",
      "url": "/media/8f6091e71d348c51a45436670eedc5c30cab46e60828d5e0acc2af73928adc7d"
    },
    {
      "label": "response",
      "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.rip-warning-response.mp3",
      "sha256": "827e259954ba9617138378048c0746932803b62373640f8fc9b449a0933bdbf3",
      "transcript_verified": "Okay, thanks.",
      "url": "/media/827e259954ba9617138378048c0746932803b62373640f8fc9b449a0933bdbf3"
    }
  ],
  "batch": "scenes-au-travel-01",
  "candidate_revision": {
    "candidate_file_sha256": "41d4cbcb4c772bfb47cc96e8f8f85f3f17f72642ef11c8705992f5ed7fc09648",
    "candidate_path": "scenes-three-audiences/au-reveal-context-options-final-2026-12-03/candidates.json",
    "candidate_sha256": "bf174b6796ca28a886dd303a233affe9410d98c5fd365028ab82c82d69674939",
    "scope": "isolated review proposal; not a learner state machine",
    "source_version_sha256": "aa1550b0b92ef83b060e0bd860225afc4acace3a605cf7a1f31e80db00731f7d",
    "unapproved": true
  },
  "context": {
    "zh-Hans": "救生员指着海中一处，正在警告危险。",
    "zh-Hant": "救生員指著海中一處，正在警告危險。"
  },
  "disabled": false,
  "id": "au-beach-lifeguard.rip-warning",
  "images": [
    {
      "label": "題前 zh-Hant",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.rip-warning.before.zh-Hant.svg",
      "sha256": "11571401fb03374b37e437b10b9e3e80302f258d64223cb1722cc79c7b1201e8",
      "url": "/media/11571401fb03374b37e437b10b9e3e80302f258d64223cb1722cc79c7b1201e8"
    },
    {
      "label": "答後 zh-Hant",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.rip-warning.after.zh-Hant.svg",
      "sha256": "e7ae03ee24f3b077267d0172816ccbf1cc3bcc6b81d44a5e7493962466482162",
      "url": "/media/e7ae03ee24f3b077267d0172816ccbf1cc3bcc6b81d44a5e7493962466482162"
    },
    {
      "label": "題前 zh-Hans",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.rip-warning.before.zh-Hans.svg",
      "sha256": "1574a4588ba4787edf3f8ebbd11e0103e1bd64c0a340d3126bb36b14d18edd45",
      "url": "/media/1574a4588ba4787edf3f8ebbd11e0103e1bd64c0a340d3126bb36b14d18edd45"
    },
    {
      "label": "答後 zh-Hans",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.rip-warning.after.zh-Hans.svg",
      "sha256": "d7d24d2c9d137673920d87f37e5ddac554d4bef7c550971ef3bd1e2a70ca7833",
      "url": "/media/d7d24d2c9d137673920d87f37e5ddac554d4bef7c550971ef3bd1e2a70ca7833"
    }
  ],
  "review_text": {
    "after_feedback": {
      "zh-Hans": "那边有离岸流。",
      "zh-Hant": "那邊有離岸流。"
    },
    "atlas": {
      "candidates": [],
      "dependency": "候選未正式綁定；空列非證明缺詞，須圖鑑查重與產品確認",
      "learning": "zh-en",
      "presentation": "題前不展示含答案的詞條／圖片",
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505"
    },
    "before": {
      "zh-Hans": "救生员指着海中一处，正在警告危险。",
      "zh-Hant": "救生員指著海中一處，正在警告危險。"
    },
    "choices": [
      {
        "id": "a",
        "zh-Hans": "那边有离岸流",
        "zh-Hant": "那邊有離岸流"
      },
      {
        "id": "jellyfish",
        "zh-Hans": "那边有水母",
        "zh-Hant": "那邊有水母"
      },
      {
        "id": "submerged-rocks",
        "zh-Hans": "那边有暗礁",
        "zh-Hant": "那邊有暗礁"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-beach-lifeguard.rip-warning",
    "kind": "listening",
    "localized_action_candidate": {
      "zh-Hans": "避开救生员指示的危险区",
      "zh-Hant": "避開救生員指示的危險區"
    },
    "meaning_zh-Hans": "那边有离岸流",
    "meaning_zh-Hant": "那邊有離岸流",
    "media": {
      "audio_manifest": "audio-v2/manifest.json",
      "audio_manifest_sha256": "8978cf99539888a6137382a2e61366d1941c8385208bc2ec2d71b0bfbc0972d9",
      "locale": "en-AU",
      "p1": "audio-v2/dry/au-beach-lifeguard.rip-warning-p1.mp3",
      "p2": "audio-v2/dry/au-beach-lifeguard.rip-warning-p2.mp3",
      "p3": "audio-v2/mix/au-beach-lifeguard.rip-warning-p3.mp3",
      "p3_dry": "audio-v2/dry/au-beach-lifeguard.rip-warning-p3.mp3",
      "p3_fast_dry": "audio-v2/fast/au-beach-lifeguard.rip-warning-p3.mp3",
      "p3_processing": "p3 為 atempo=1.25 的快速版，已混入合成音床；播放不得再次疊加音床",
      "response": "audio-v2/dry/au-beach-lifeguard.rip-warning-response.mp3",
      "screen_ids": [],
      "screen_variants": null,
      "status": "本機音訊候選已產生；待真人聽審、權利與 App 驗證",
      "visual": "未生成；虛構品牌，逐題操作與介面待製",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede；帳號可用與澳洲口音需確認"
    },
    "native_review": "制度類及澳洲口音依需求待審",
    "phrasings": [
      "There’s a rip over there.",
      "There’s a rip current over there.",
      "That area over there has a rip."
    ],
    "response": {
      "action_zh-Hant": "避開救生員指示的危險區",
      "spoken_en_AU": "Okay, thanks.",
      "zh-Hans": "好的，谢谢。",
      "zh-Hant": "好的，謝謝。"
    },
    "review": "未進行",
    "speaker": "救生員",
    "status": "文字初稿，待獨立審查",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_path": "scenes-au-travel-01/draft-v6.json",
  "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
  "version_sha256": "807eb15c3fa29b90df64756aecb4f87d270efcfc795fe2e99bae6d5d37d71cc4"
}
```
## au-beach-lifeguard.closed

```json
{
  "audio": [
    {
      "label": "p1 The beach is closed. Please don’t enter the water.",
      "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.closed-p1.mp3",
      "sha256": "c45cf2dae99f19400c8182192f6639d82d490d0b4ec46e5b59a97d04dd822fe3",
      "transcript_verified": "The beach is closed. Please don’t enter the water.",
      "url": "/media/c45cf2dae99f19400c8182192f6639d82d490d0b4ec46e5b59a97d04dd822fe3"
    },
    {
      "label": "p2 The beach is closed, so stay out of the water.",
      "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.closed-p2.mp3",
      "sha256": "7ee7bf2333095bd1a49a136ac45231347833533eb1bfa019c66a0e25009a3ed2",
      "transcript_verified": "The beach is closed, so stay out of the water.",
      "url": "/media/7ee7bf2333095bd1a49a136ac45231347833533eb1bfa019c66a0e25009a3ed2"
    },
    {
      "label": "p3_mix The beach is closed. Don’t go into the water.",
      "path": "scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.closed-p3.mp3",
      "sha256": "153bd6f099bda5d3060d63d168923ec5c55c6bfc433a6f866b8a298b91a5f787",
      "transcript_verified": "The beach is closed. Don’t go into the water.",
      "url": "/media/153bd6f099bda5d3060d63d168923ec5c55c6bfc433a6f866b8a298b91a5f787"
    },
    {
      "label": "response",
      "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.closed-response.mp3",
      "sha256": "f33751da5b6ea27cc2b138468448e8c3a93f887bdded23351a252d072bfa7a5e",
      "transcript_verified": "Okay.",
      "url": "/media/f33751da5b6ea27cc2b138468448e8c3a93f887bdded23351a252d072bfa7a5e"
    }
  ],
  "batch": "scenes-au-travel-01",
  "context": {
    "zh-Hans": "救生员在海滩入口发出指示。",
    "zh-Hant": "救生員在海灘入口發出指示。"
  },
  "disabled": false,
  "id": "au-beach-lifeguard.closed",
  "images": [
    {
      "label": "題前 zh-Hant",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.closed.before.zh-Hant.svg",
      "sha256": "d8ea51ea7e45c2608b8cec627dea9e5ab9fd35b71730697db61a104c0988ed11",
      "url": "/media/d8ea51ea7e45c2608b8cec627dea9e5ab9fd35b71730697db61a104c0988ed11"
    },
    {
      "label": "答後 zh-Hant",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.closed.after.zh-Hant.svg",
      "sha256": "e792d8bae57fcf6e884d8bf80a20ac307e7a36cf8cb59fe5f9d091086ed4ec87",
      "url": "/media/e792d8bae57fcf6e884d8bf80a20ac307e7a36cf8cb59fe5f9d091086ed4ec87"
    },
    {
      "label": "題前 zh-Hans",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.closed.before.zh-Hans.svg",
      "sha256": "cec7178c6ee04cd84183c873ac300d76e0aabe84ee31a295c40b6dc424d2bd90",
      "url": "/media/cec7178c6ee04cd84183c873ac300d76e0aabe84ee31a295c40b6dc424d2bd90"
    },
    {
      "label": "答後 zh-Hans",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.closed.after.zh-Hans.svg",
      "sha256": "b178082b349ecebd6a403ec8023f3de3e2d5ec47f3d0644dccb1c7f1934359f6",
      "url": "/media/b178082b349ecebd6a403ec8023f3de3e2d5ec47f3d0644dccb1c7f1934359f6"
    }
  ],
  "review_text": {
    "after_feedback": {
      "zh-Hans": "海滩关闭，不要下水。",
      "zh-Hant": "海灘關閉，不要下水。"
    },
    "atlas": {
      "candidates": [],
      "dependency": "候選未正式綁定；空列非證明缺詞，須圖鑑查重與產品確認",
      "learning": "zh-en",
      "presentation": "題前不展示含答案的詞條／圖片",
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505"
    },
    "before": {
      "zh-Hans": "救生员在海滩入口发出指示。",
      "zh-Hant": "救生員在海灘入口發出指示。"
    },
    "choices": [
      {
        "id": "a",
        "zh-Hans": "海滩关闭，不要下水",
        "zh-Hant": "海灘關閉，不要下水"
      },
      {
        "id": "b",
        "zh-Hans": "海滩开放，可以下水",
        "zh-Hant": "海灘開放，可以下水"
      },
      {
        "id": "c",
        "zh-Hans": "只有游客中心关闭",
        "zh-Hant": "只有遊客中心關閉"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-beach-lifeguard.closed",
    "kind": "listening",
    "meaning_zh-Hans": "海滩关闭，不要下水",
    "meaning_zh-Hant": "海灘關閉，不要下水",
    "media": {
      "audio_manifest": "audio-v2/manifest.json",
      "audio_manifest_sha256": "8978cf99539888a6137382a2e61366d1941c8385208bc2ec2d71b0bfbc0972d9",
      "locale": "en-AU",
      "p1": "audio-v2/dry/au-beach-lifeguard.closed-p1.mp3",
      "p2": "audio-v2/dry/au-beach-lifeguard.closed-p2.mp3",
      "p3": "audio-v2/mix/au-beach-lifeguard.closed-p3.mp3",
      "p3_dry": "audio-v2/dry/au-beach-lifeguard.closed-p3.mp3",
      "p3_fast_dry": "audio-v2/fast/au-beach-lifeguard.closed-p3.mp3",
      "p3_processing": "p3 為 atempo=1.25 的快速版，已混入合成音床；播放不得再次疊加音床",
      "response": "audio-v2/dry/au-beach-lifeguard.closed-response.mp3",
      "screen_ids": [],
      "screen_variants": null,
      "status": "本機音訊候選已產生；待真人聽審、權利與 App 驗證",
      "visual": "未生成；虛構品牌，逐題操作與介面待製",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede；帳號可用與澳洲口音需確認"
    },
    "native_review": "制度類及澳洲口音依需求待審",
    "phrasings": [
      "The beach is closed. Please don’t enter the water.",
      "The beach is closed, so stay out of the water.",
      "The beach is closed. Don’t go into the water."
    ],
    "response": {
      "action_zh-Hant": "留在岸上，不下水",
      "spoken_en_AU": "Okay.",
      "zh-Hans": "好的。",
      "zh-Hant": "好的。"
    },
    "review": "未進行",
    "speaker": "救生員",
    "status": "文字初稿，待獨立審查",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_path": "scenes-au-travel-01/draft-v6.json",
  "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
  "version_sha256": "65683bfd1f2e00702a5d2efdead0e6779f62b90fb06f3a834c8af5ef02836cdd"
}
```
## au-beach-lifeguard.help

```json
{
  "audio": [
    {
      "label": "p1 If you need help, raise your arm and call out.",
      "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.help-p1.mp3",
      "sha256": "a61c7a116455c5a9fac2aaa82ed036910e7beca22aa45cefc672a8f337b2f8b1",
      "transcript_verified": "If you need help, raise your arm and call out.",
      "url": "/media/a61c7a116455c5a9fac2aaa82ed036910e7beca22aa45cefc672a8f337b2f8b1"
    },
    {
      "label": "p2 Raise your arm and call out if you need help.",
      "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.help-p2.mp3",
      "sha256": "c3eca072a5fa3e8b523a07934ea9cfe514495d0f54767ad44889e3e599499f0c",
      "transcript_verified": "Raise your arm and call out if you need help.",
      "url": "/media/c3eca072a5fa3e8b523a07934ea9cfe514495d0f54767ad44889e3e599499f0c"
    },
    {
      "label": "p3_mix If you need help, put your arm up and call out.",
      "path": "scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.help-p3.mp3",
      "sha256": "a5d26f1d9baa66b9c7b2be7e97022b87a58df6f7859954b86b1d1600e2c60e64",
      "transcript_verified": "If you need help, put your arm up and call out.",
      "url": "/media/a5d26f1d9baa66b9c7b2be7e97022b87a58df6f7859954b86b1d1600e2c60e64"
    },
    {
      "label": "response",
      "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.help-response.mp3",
      "sha256": "bbf850404ce4b87e7f839196538d77e55f676c6f29df29e481830424112f5624",
      "transcript_verified": "Okay.",
      "url": "/media/bbf850404ce4b87e7f839196538d77e55f676c6f29df29e481830424112f5624"
    }
  ],
  "batch": "scenes-au-travel-01",
  "candidate_revision": {
    "candidate_file_sha256": "41d4cbcb4c772bfb47cc96e8f8f85f3f17f72642ef11c8705992f5ed7fc09648",
    "candidate_path": "scenes-three-audiences/au-reveal-context-options-final-2026-12-03/candidates.json",
    "candidate_sha256": "868476567dad12ff8a078265b31b1253da9718a57a087f7d0e005a446829eb92",
    "scope": "isolated review proposal; not a learner state machine",
    "source_version_sha256": "8ce534a47e67675d6de0b25b8a76e26aac530ba8a601c7a5f2f348abad72feb3",
    "unapproved": true
  },
  "context": {
    "zh-Hans": "救生员正在说明万一需要救援的求救方式。",
    "zh-Hant": "救生員正在說明萬一需要救援的求救方式。"
  },
  "disabled": false,
  "id": "au-beach-lifeguard.help",
  "images": [
    {
      "label": "題前 zh-Hant",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.help.before.zh-Hant.svg",
      "sha256": "bb132945bab9dab0e48a827d9e8850a5745e9d92b7f10e77b62e2a55ca67f71d",
      "url": "/media/bb132945bab9dab0e48a827d9e8850a5745e9d92b7f10e77b62e2a55ca67f71d"
    },
    {
      "label": "答後 zh-Hant",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.help.after.zh-Hant.svg",
      "sha256": "17e9808c5056b70be57be65c9bf2af349e057f5016e9fc24c342ac4a411e6c0e",
      "url": "/media/17e9808c5056b70be57be65c9bf2af349e057f5016e9fc24c342ac4a411e6c0e"
    },
    {
      "label": "題前 zh-Hans",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.help.before.zh-Hans.svg",
      "sha256": "5ca6be28f3bc712c5eb8baff62ea11b57858d0f0f3b9707c6f8907630e153ceb",
      "url": "/media/5ca6be28f3bc712c5eb8baff62ea11b57858d0f0f3b9707c6f8907630e153ceb"
    },
    {
      "label": "答後 zh-Hans",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.help.after.zh-Hans.svg",
      "sha256": "11ed311f4c82f3bff489bc3a80e203170ee434dd6b89f8dd90cbf0daeb1dc0da",
      "url": "/media/11ed311f4c82f3bff489bc3a80e203170ee434dd6b89f8dd90cbf0daeb1dc0da"
    }
  ],
  "review_text": {
    "after_feedback": {
      "zh-Hans": "需要帮助时举手并呼救。",
      "zh-Hant": "需要幫忙時舉手並呼救。"
    },
    "atlas": {
      "candidates": [],
      "dependency": "候選未正式綁定；空列非證明缺詞，須圖鑑查重與產品確認",
      "learning": "zh-en",
      "presentation": "題前不展示含答案的詞條／圖片",
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505"
    },
    "before": {
      "zh-Hans": "救生员正在说明万一需要救援的求救方式。",
      "zh-Hant": "救生員正在說明萬一需要救援的求救方式。"
    },
    "choices": [
      {
        "id": "a",
        "zh-Hans": "需要帮助时举手并呼救",
        "zh-Hant": "需要幫忙時舉手並呼救"
      },
      {
        "id": "raise-only",
        "zh-Hans": "需要帮助时举手但不要呼救",
        "zh-Hant": "需要幫忙時舉手但不要呼救"
      },
      {
        "id": "call-only",
        "zh-Hans": "需要帮助时呼救但不要举手",
        "zh-Hant": "需要幫忙時呼救但不要舉手"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-beach-lifeguard.help",
    "kind": "listening",
    "localized_action_candidate": {
      "zh-Hans": "需要帮助时举手并呼救",
      "zh-Hant": "需要幫忙時舉手並呼救"
    },
    "meaning_zh-Hans": "需要帮助时举手并呼救",
    "meaning_zh-Hant": "需要幫忙時舉手並呼救",
    "media": {
      "audio_manifest": "audio-v2/manifest.json",
      "audio_manifest_sha256": "8978cf99539888a6137382a2e61366d1941c8385208bc2ec2d71b0bfbc0972d9",
      "locale": "en-AU",
      "p1": "audio-v2/dry/au-beach-lifeguard.help-p1.mp3",
      "p2": "audio-v2/dry/au-beach-lifeguard.help-p2.mp3",
      "p3": "audio-v2/mix/au-beach-lifeguard.help-p3.mp3",
      "p3_dry": "audio-v2/dry/au-beach-lifeguard.help-p3.mp3",
      "p3_fast_dry": "audio-v2/fast/au-beach-lifeguard.help-p3.mp3",
      "p3_processing": "p3 為 atempo=1.25 的快速版，已混入合成音床；播放不得再次疊加音床",
      "response": "audio-v2/dry/au-beach-lifeguard.help-response.mp3",
      "screen_ids": [],
      "screen_variants": null,
      "status": "本機音訊候選已產生；待真人聽審、權利與 App 驗證",
      "visual": "未生成；虛構品牌，逐題操作與介面待製",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede；帳號可用與澳洲口音需確認"
    },
    "native_review": "制度類及澳洲口音依需求待審",
    "phrasings": [
      "If you need help, raise your arm and call out.",
      "Raise your arm and call out if you need help.",
      "If you need help, put your arm up and call out."
    ],
    "response": {
      "action_zh-Hant": "需要幫忙時舉手並呼救",
      "spoken_en_AU": "Okay.",
      "zh-Hans": "好的。",
      "zh-Hant": "好的。"
    },
    "review": "未進行",
    "speaker": "救生員",
    "status": "文字初稿，待獨立審查",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_path": "scenes-au-travel-01/draft-v6.json",
  "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
  "version_sha256": "62916e5d621173f91255da3ebdbabb887aad01a3f301387969a0978205fa9284"
}
```
## au-beach-lifeguard.return-flags

```json
{
  "audio": [
    {
      "label": "p1 Please come back between the flags.",
      "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.return-flags-p1.mp3",
      "sha256": "81dac72c385b7b4604fd29134961b589a7abe3a3ec0b143bea74a391e08718e6",
      "transcript_verified": "Please come back between the flags.",
      "url": "/media/81dac72c385b7b4604fd29134961b589a7abe3a3ec0b143bea74a391e08718e6"
    },
    {
      "label": "p2 Come back to the area between the flags, please.",
      "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.return-flags-p2.mp3",
      "sha256": "4a2d44ec35278773b60342ba9dfd5738492e4de687faa6c13496a51e49244584",
      "transcript_verified": "Come back to the area between the flags, please.",
      "url": "/media/4a2d44ec35278773b60342ba9dfd5738492e4de687faa6c13496a51e49244584"
    },
    {
      "label": "p3_mix Please return to the area between the flags.",
      "path": "scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.return-flags-p3.mp3",
      "sha256": "5ea90cf2e40a64284d8d161f2653c8baab50ad2acaf33981256d0dc1d1641938",
      "transcript_verified": "Please return to the area between the flags.",
      "url": "/media/5ea90cf2e40a64284d8d161f2653c8baab50ad2acaf33981256d0dc1d1641938"
    },
    {
      "label": "response",
      "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.return-flags-response.mp3",
      "sha256": "7327215f4ff4371afcd3a3d550c291eeaa6b3976c9da1896b2ccff1ed5e3e405",
      "transcript_verified": "Okay.",
      "url": "/media/7327215f4ff4371afcd3a3d550c291eeaa6b3976c9da1896b2ccff1ed5e3e405"
    }
  ],
  "batch": "scenes-au-travel-01",
  "context": {
    "zh-Hans": "你在海边水中，救生员向你说话。",
    "zh-Hant": "你在海邊水中，救生員向你說話。"
  },
  "disabled": false,
  "id": "au-beach-lifeguard.return-flags",
  "images": [
    {
      "label": "題前 zh-Hant",
      "path": "scenes-au-travel-01/return-flags-fix-v3-2026-12-02/au-beach-lifeguard.return-flags.before.zh-Hant.svg",
      "sha256": "b3f1463e8b06ccbb0b273018e7f388d7e56293a7abe7eb6cb8c56c18f960527d",
      "url": "/media/b3f1463e8b06ccbb0b273018e7f388d7e56293a7abe7eb6cb8c56c18f960527d"
    },
    {
      "label": "答後 zh-Hant",
      "path": "scenes-au-travel-01/return-flags-fix-v3-2026-12-02/au-beach-lifeguard.return-flags.after.zh-Hant.svg",
      "sha256": "f3a9639b4fbea100e6d9913a61bff6da30d4ab7c15fb59ca1e12d19b391a9da3",
      "url": "/media/f3a9639b4fbea100e6d9913a61bff6da30d4ab7c15fb59ca1e12d19b391a9da3"
    },
    {
      "label": "題前 zh-Hans",
      "path": "scenes-au-travel-01/return-flags-fix-v3-2026-12-02/au-beach-lifeguard.return-flags.before.zh-Hans.svg",
      "sha256": "f6fd676700bfd409f1d481f59752e687d646bdb90b0aea082bb0732e514a059e",
      "url": "/media/f6fd676700bfd409f1d481f59752e687d646bdb90b0aea082bb0732e514a059e"
    },
    {
      "label": "答後 zh-Hans",
      "path": "scenes-au-travel-01/return-flags-fix-v3-2026-12-02/au-beach-lifeguard.return-flags.after.zh-Hans.svg",
      "sha256": "447cea4380e496686f5a4767fc7cf8e52d3eb3ddfc0d1a52e1f2064aa52d4ae4",
      "url": "/media/447cea4380e496686f5a4767fc7cf8e52d3eb3ddfc0d1a52e1f2064aa52d4ae4"
    }
  ],
  "review_text": {
    "after_feedback": {
      "zh-Hans": "回到旗子之间。",
      "zh-Hant": "回到旗子之間。"
    },
    "atlas": {
      "candidates": [],
      "dependency": "候選未正式綁定；空列非證明缺詞，須圖鑑查重與產品確認",
      "learning": "zh-en",
      "presentation": "題前不展示含答案的詞條／圖片",
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505"
    },
    "before": {
      "zh-Hans": "你在海边水中，救生员向你说话。",
      "zh-Hant": "你在海邊水中，救生員向你說話。"
    },
    "choices": [
      {
        "id": "a",
        "zh-Hans": "回到旗子之间",
        "zh-Hant": "回到旗子之間"
      },
      {
        "id": "b",
        "zh-Hans": "往旗子外游",
        "zh-Hant": "往旗子外游"
      },
      {
        "id": "c",
        "zh-Hans": "往岩石区游",
        "zh-Hant": "往岩石區游"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-beach-lifeguard.return-flags",
    "kind": "listening",
    "meaning_zh-Hans": "回到旗子之间",
    "meaning_zh-Hant": "回到旗子之間",
    "media": {
      "audio_manifest": "audio-v2/manifest.json",
      "audio_manifest_sha256": "8978cf99539888a6137382a2e61366d1941c8385208bc2ec2d71b0bfbc0972d9",
      "locale": "en-AU",
      "p1": "audio-v2/dry/au-beach-lifeguard.return-flags-p1.mp3",
      "p2": "audio-v2/dry/au-beach-lifeguard.return-flags-p2.mp3",
      "p3": "audio-v2/mix/au-beach-lifeguard.return-flags-p3.mp3",
      "p3_dry": "audio-v2/dry/au-beach-lifeguard.return-flags-p3.mp3",
      "p3_fast_dry": "audio-v2/fast/au-beach-lifeguard.return-flags-p3.mp3",
      "p3_processing": "p3 為 atempo=1.25 的快速版，已混入合成音床；播放不得再次疊加音床",
      "response": "audio-v2/dry/au-beach-lifeguard.return-flags-response.mp3",
      "screen_ids": [],
      "screen_variants": null,
      "status": "本機音訊候選已產生；待真人聽審、權利與 App 驗證",
      "visual": "未生成；虛構品牌，逐題操作與介面待製",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede；帳號可用與澳洲口音需確認"
    },
    "native_review": "制度類及澳洲口音依需求待審",
    "phrasings": [
      "Please come back between the flags.",
      "Come back to the area between the flags, please.",
      "Please return to the area between the flags."
    ],
    "response": {
      "action_zh-Hant": "依指示返回旗子之間",
      "spoken_en_AU": "Okay.",
      "zh-Hans": "好的。",
      "zh-Hant": "好的。"
    },
    "review": "待獨立審查及新版審稿",
    "speaker": "救生員",
    "status": "候選修訂，待獨立審查",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_override": "scenes-au-travel-01/return-flags-fix-v3-2026-12-02/manifest.json",
  "source_override_sha256": "9c075a97b7fd5504b712d8259fa94f91901cb8d54beb92eb1a6edcbea46faba5",
  "source_path": "scenes-au-travel-01/return-flags-fix-v3-2026-12-02/manifest.json",
  "source_sha256": "9c075a97b7fd5504b712d8259fa94f91901cb8d54beb92eb1a6edcbea46faba5",
  "version_sha256": "ee08baad2d52d308d09b6dd1f60cf88c583b4094a961bf040b49f1b035e07667",
  "warning": "新版題前與畫面已獨立複審；此候選尚待審稿，非正式 App 內容。"
}
```
## au-beach-lifeguard.safety-signs

```json
{
  "audio": [
    {
      "label": "p1 Check the safety signs before you go in.",
      "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.safety-signs-p1.mp3",
      "sha256": "8a9926eaadc927aa884b8f057c8c3fd9e86673b453f374c1d6586edadcb4cda7",
      "transcript_verified": "Check the safety signs before you go in.",
      "url": "/media/8a9926eaadc927aa884b8f057c8c3fd9e86673b453f374c1d6586edadcb4cda7"
    },
    {
      "label": "p2 Please read the safety signs before entering the water.",
      "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.safety-signs-p2.mp3",
      "sha256": "1f1eb8bf36053212095f14844ce8dc9751072d23efbcb3656d7f5b70994d3927",
      "transcript_verified": "Please read the safety signs before entering the water.",
      "url": "/media/1f1eb8bf36053212095f14844ce8dc9751072d23efbcb3656d7f5b70994d3927"
    },
    {
      "label": "p3_mix Before you go in, check the beach safety signs.",
      "path": "scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.safety-signs-p3.mp3",
      "sha256": "7685a61d29fd83e3e4f2ac49a0915dbbf437e904dd11d3dc71d9015ce9d0a620",
      "transcript_verified": "Before you go in, check the beach safety signs.",
      "url": "/media/7685a61d29fd83e3e4f2ac49a0915dbbf437e904dd11d3dc71d9015ce9d0a620"
    },
    {
      "label": "response",
      "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.safety-signs-response.mp3",
      "sha256": "af1a9854b9f0b415c1c7f226266be4cc4a12239f7b4630af2d252f2ac5a25611",
      "transcript_verified": "Okay, thanks.",
      "url": "/media/af1a9854b9f0b415c1c7f226266be4cc4a12239f7b4630af2d252f2ac5a25611"
    }
  ],
  "batch": "scenes-au-travel-01",
  "candidate_revision": {
    "candidate_file_sha256": "41d4cbcb4c772bfb47cc96e8f8f85f3f17f72642ef11c8705992f5ed7fc09648",
    "candidate_path": "scenes-three-audiences/au-reveal-context-options-final-2026-12-03/candidates.json",
    "candidate_sha256": "26732720cfabdd5f438d091fa9cd176f296115da99e39f8de289648a3ab409db",
    "scope": "isolated review proposal; not a learner state machine",
    "source_version_sha256": "2f3a600b138c82c44a5698cf643722a37edc98132be40696e9f05e2a154d2cc1",
    "unapproved": true
  },
  "context": {
    "zh-Hans": "你想下水，救生员提醒你先确认环境。",
    "zh-Hant": "你想下水，救生員提醒你先確認環境。"
  },
  "disabled": false,
  "id": "au-beach-lifeguard.safety-signs",
  "images": [
    {
      "label": "題前 zh-Hant",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.safety-signs.before.zh-Hant.svg",
      "sha256": "05b745735798e0b920676caed3ac3775d3a708478a7b78ad89f8560db9694201",
      "url": "/media/05b745735798e0b920676caed3ac3775d3a708478a7b78ad89f8560db9694201"
    },
    {
      "label": "答後 zh-Hant",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.safety-signs.after.zh-Hant.svg",
      "sha256": "4a2d08905fea0d9ed7dbd12fa810d9f0d5e270150a78ba680650e75a8a9407eb",
      "url": "/media/4a2d08905fea0d9ed7dbd12fa810d9f0d5e270150a78ba680650e75a8a9407eb"
    },
    {
      "label": "題前 zh-Hans",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.safety-signs.before.zh-Hans.svg",
      "sha256": "90c1f9f67241e3225c3d42554d232bb083f1010f38f0a754adb400699e530f9e",
      "url": "/media/90c1f9f67241e3225c3d42554d232bb083f1010f38f0a754adb400699e530f9e"
    },
    {
      "label": "答後 zh-Hans",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.safety-signs.after.zh-Hans.svg",
      "sha256": "275813ac3df235d761a065b3145d69779f7811b46cc2ad80baa5a40bbbf60b22",
      "url": "/media/275813ac3df235d761a065b3145d69779f7811b46cc2ad80baa5a40bbbf60b22"
    }
  ],
  "review_text": {
    "after_feedback": {
      "zh-Hans": "下水前看安全标示。",
      "zh-Hant": "下水前看安全標示。"
    },
    "atlas": {
      "candidates": [],
      "dependency": "候選未正式綁定；空列非證明缺詞，須圖鑑查重與產品確認",
      "learning": "zh-en",
      "presentation": "題前不展示含答案的詞條／圖片",
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505"
    },
    "before": {
      "zh-Hans": "你想下水，救生员提醒你先确认环境。",
      "zh-Hant": "你想下水，救生員提醒你先確認環境。"
    },
    "choices": [
      {
        "id": "a",
        "zh-Hans": "下水前看安全标示",
        "zh-Hant": "下水前看安全標示"
      },
      {
        "id": "water-temperature",
        "zh-Hans": "下水前查看水温信息",
        "zh-Hant": "下水前查看水溫資訊"
      },
      {
        "id": "patrol-hours",
        "zh-Hans": "下水前查看救生员巡逻时间",
        "zh-Hant": "下水前查看救生員巡邏時間"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-beach-lifeguard.safety-signs",
    "kind": "listening",
    "localized_action_candidate": {
      "zh-Hans": "入水前查看安全标示",
      "zh-Hant": "入水前查看安全標示"
    },
    "meaning_zh-Hans": "下水前看安全标示",
    "meaning_zh-Hant": "下水前看安全標示",
    "media": {
      "audio_manifest": "audio-v2/manifest.json",
      "audio_manifest_sha256": "8978cf99539888a6137382a2e61366d1941c8385208bc2ec2d71b0bfbc0972d9",
      "locale": "en-AU",
      "p1": "audio-v2/dry/au-beach-lifeguard.safety-signs-p1.mp3",
      "p2": "audio-v2/dry/au-beach-lifeguard.safety-signs-p2.mp3",
      "p3": "audio-v2/mix/au-beach-lifeguard.safety-signs-p3.mp3",
      "p3_dry": "audio-v2/dry/au-beach-lifeguard.safety-signs-p3.mp3",
      "p3_fast_dry": "audio-v2/fast/au-beach-lifeguard.safety-signs-p3.mp3",
      "p3_processing": "p3 為 atempo=1.25 的快速版，已混入合成音床；播放不得再次疊加音床",
      "response": "audio-v2/dry/au-beach-lifeguard.safety-signs-response.mp3",
      "screen_ids": [],
      "screen_variants": null,
      "status": "本機音訊候選已產生；待真人聽審、權利與 App 驗證",
      "visual": "未生成；虛構品牌，逐題操作與介面待製",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede；帳號可用與澳洲口音需確認"
    },
    "native_review": "制度類及澳洲口音依需求待審",
    "phrasings": [
      "Check the safety signs before you go in.",
      "Please read the safety signs before entering the water.",
      "Before you go in, check the beach safety signs."
    ],
    "response": {
      "action_zh-Hant": "入水前查看安全標示",
      "spoken_en_AU": "Okay, thanks.",
      "zh-Hans": "好的，谢谢。",
      "zh-Hant": "好的，謝謝。"
    },
    "review": "未進行",
    "speaker": "救生員",
    "status": "文字初稿，待獨立審查",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_path": "scenes-au-travel-01/draft-v6.json",
  "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
  "version_sha256": "418333fc48eb95aec5d03ea6b3490d99554fba16d91fef610b7516c63949fdd3"
}
```

## 後續採用：其餘五題繁簡與救生員角色

原始用戶匯出 `original-beach.json` SHA `a178ea7c67af8eced9ba5aec2898b90392c4743038e795bcb2b339854713d4ad`：六題各繁簡 12 筆同版可採用，僅限各題／語言／版本。此前已列 return-flags，本節列其餘五題；四語救生員標籤與提示為另一項整項採用，非逐語聽審或 UI 已接線。來源合併候選 SHA `4777c62de2c80505f83f7b7a35d0af01f77ffe7df7e23b56b0602264519b055f`；答後及安全補充不得提前，return-flags 對／錯／跳後顯示，不得延遲。

```json
{
  "beach_questions": [
    {
      "source_pointer": "/questions/0",
      "original_source_question": {
        "id": "au-beach-lifeguard.between-flags",
        "source_version": "a5ea34de5a0bc6ee3a5b73b25bd91c10c7fe0b653e860f100ce2f57c833fc1ff",
        "context": {
          "zh-Hans": "海滩有救生员巡逻，红黄旗已设置。",
          "zh-Hant": "海灘有救生員巡邏，紅黃旗已設置。"
        },
        "before": {
          "zh-Hans": "海滩有救生员巡逻，红黄旗已设置。",
          "zh-Hant": "海灘有救生員巡邏，紅黃旗已設置。"
        },
        "choices": [
          {
            "id": "a",
            "zh-Hans": "在红黄旗之间游泳",
            "zh-Hant": "在紅黃旗之間游泳"
          },
          {
            "id": "b",
            "zh-Hans": "在两旗外游泳",
            "zh-Hant": "在兩旗外游泳"
          },
          {
            "id": "c",
            "zh-Hans": "沿岩石旁游泳",
            "zh-Hant": "沿岩石旁游泳"
          }
        ],
        "correct": "a",
        "after_feedback": {
          "zh-Hans": "在红黄旗之间游泳。",
          "zh-Hant": "在紅黃旗之間游泳。"
        },
        "after_correct_case": null,
        "response": {
          "action_zh-Hant": "只在紅黃旗之間游泳",
          "spoken_en_AU": "Okay.",
          "zh-Hans": "好的。",
          "zh-Hant": "好的。"
        },
        "localized_action": null,
        "audio": [
          {
            "label": "p1 Please swim between the red and yellow flags.",
            "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.between-flags-p1.mp3",
            "sha256": "e29ff224a663e9e7a8fc6a06780e68f4e85fdf947bc543a2215264e9d2f2d566",
            "transcript_verified": "Please swim between the red and yellow flags.",
            "url": "../../scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.between-flags-p1.mp3"
          },
          {
            "label": "p2 Stay between the red and yellow flags when you swim.",
            "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.between-flags-p2.mp3",
            "sha256": "040156716434e6f2f1db69e9cf87c8375d9f29a93efbc0d441e9ea0cb8861fb3",
            "transcript_verified": "Stay between the red and yellow flags when you swim.",
            "url": "../../scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.between-flags-p2.mp3"
          },
          {
            "label": "p3_mix Swim in between those red and yellow flags, please.",
            "path": "scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.between-flags-p3.mp3",
            "sha256": "d166b7c7db6f0e09a9158ef1b77954fd89bce5f4e1a55db54dfbca83f477ccb2",
            "transcript_verified": "Swim in between those red and yellow flags, please.",
            "url": "../../scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.between-flags-p3.mp3"
          },
          {
            "label": "response",
            "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.between-flags-response.mp3",
            "sha256": "2b62c2e391faec7967388e8163a64f93f47df0fef67b6ece9ab7de144a8da425",
            "transcript_verified": "Okay.",
            "url": "../../scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.between-flags-response.mp3"
          }
        ],
        "version_sha256": "01c4082cbd6924bf609bb980a81edd25d63def2472bea2fe08df977e75f83ab4"
      },
      "adopted_language_records": [
        {
          "locale": "zh-Hant",
          "decision": "可採用",
          "comment": "",
          "version_sha256": "01c4082cbd6924bf609bb980a81edd25d63def2472bea2fe08df977e75f83ab4",
          "source_version": "a5ea34de5a0bc6ee3a5b73b25bd91c10c7fe0b653e860f100ce2f57c833fc1ff",
          "updated_at": "2026-12-15T05:41:45.335Z"
        },
        {
          "locale": "zh-Hans",
          "decision": "可採用",
          "comment": "",
          "version_sha256": "01c4082cbd6924bf609bb980a81edd25d63def2472bea2fe08df977e75f83ab4",
          "source_version": "a5ea34de5a0bc6ee3a5b73b25bd91c10c7fe0b653e860f100ce2f57c833fc1ff",
          "updated_at": "2026-12-15T05:44:02.514Z"
        }
      ]
    },
    {
      "source_pointer": "/questions/1",
      "original_source_question": {
        "id": "au-beach-lifeguard.rip-warning",
        "source_version": "807eb15c3fa29b90df64756aecb4f87d270efcfc795fe2e99bae6d5d37d71cc4",
        "context": {
          "zh-Hans": "救生员指着海中一处，正在警告危险。",
          "zh-Hant": "救生員指著海中一處，正在警告危險。"
        },
        "before": {
          "zh-Hans": "救生员指着海中一处，正在警告危险。",
          "zh-Hant": "救生員指著海中一處，正在警告危險。"
        },
        "choices": [
          {
            "id": "a",
            "zh-Hans": "那边有离岸流",
            "zh-Hant": "那邊有離岸流"
          },
          {
            "id": "jellyfish",
            "zh-Hans": "那边有水母",
            "zh-Hant": "那邊有水母"
          },
          {
            "id": "submerged-rocks",
            "zh-Hans": "那边有暗礁",
            "zh-Hant": "那邊有暗礁"
          }
        ],
        "correct": "a",
        "after_feedback": {
          "zh-Hans": "那边有离岸流。",
          "zh-Hant": "那邊有離岸流。"
        },
        "after_correct_case": null,
        "response": {
          "action_zh-Hant": "避開救生員指示的危險區",
          "spoken_en_AU": "Okay, thanks.",
          "zh-Hans": "好的，谢谢。",
          "zh-Hant": "好的，謝謝。"
        },
        "localized_action": {
          "zh-Hans": "避开救生员指示的危险区",
          "zh-Hant": "避開救生員指示的危險區"
        },
        "audio": [
          {
            "label": "p1 There’s a rip over there.",
            "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.rip-warning-p1.mp3",
            "sha256": "95fa4eaa1fc0b6a484cc1eedebb480201b6b00c47ae9ba5f50cef166fb66a412",
            "transcript_verified": "There’s a rip over there.",
            "url": "../../scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.rip-warning-p1.mp3"
          },
          {
            "label": "p2 There’s a rip current over there.",
            "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.rip-warning-p2.mp3",
            "sha256": "c6d21c65ecde28e35ad36f34692974a1e63a2ebef2f5a05ac3761497b7cde538",
            "transcript_verified": "There’s a rip current over there.",
            "url": "../../scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.rip-warning-p2.mp3"
          },
          {
            "label": "p3_mix That area over there has a rip.",
            "path": "scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.rip-warning-p3.mp3",
            "sha256": "8f6091e71d348c51a45436670eedc5c30cab46e60828d5e0acc2af73928adc7d",
            "transcript_verified": "That area over there has a rip.",
            "url": "../../scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.rip-warning-p3.mp3"
          },
          {
            "label": "response",
            "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.rip-warning-response.mp3",
            "sha256": "827e259954ba9617138378048c0746932803b62373640f8fc9b449a0933bdbf3",
            "transcript_verified": "Okay, thanks.",
            "url": "../../scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.rip-warning-response.mp3"
          }
        ],
        "version_sha256": "ca3423ec0910d61aa051b195faba7c8a5e5a673e9b35c17cf054ef0d8673f34e"
      },
      "adopted_language_records": [
        {
          "locale": "zh-Hant",
          "decision": "可採用",
          "comment": "",
          "version_sha256": "ca3423ec0910d61aa051b195faba7c8a5e5a673e9b35c17cf054ef0d8673f34e",
          "source_version": "807eb15c3fa29b90df64756aecb4f87d270efcfc795fe2e99bae6d5d37d71cc4",
          "updated_at": "2026-12-15T05:42:17.218Z"
        },
        {
          "locale": "zh-Hans",
          "decision": "可採用",
          "comment": "",
          "version_sha256": "ca3423ec0910d61aa051b195faba7c8a5e5a673e9b35c17cf054ef0d8673f34e",
          "source_version": "807eb15c3fa29b90df64756aecb4f87d270efcfc795fe2e99bae6d5d37d71cc4",
          "updated_at": "2026-12-15T05:43:57.864Z"
        }
      ]
    },
    {
      "source_pointer": "/questions/2",
      "original_source_question": {
        "id": "au-beach-lifeguard.closed",
        "source_version": "65683bfd1f2e00702a5d2efdead0e6779f62b90fb06f3a834c8af5ef02836cdd",
        "context": {
          "zh-Hans": "救生员在海滩入口发出指示。",
          "zh-Hant": "救生員在海灘入口發出指示。"
        },
        "before": {
          "zh-Hans": "救生员在海滩入口发出指示。",
          "zh-Hant": "救生員在海灘入口發出指示。"
        },
        "choices": [
          {
            "id": "a",
            "zh-Hans": "海滩关闭，不要下水",
            "zh-Hant": "海灘關閉，不要下水"
          },
          {
            "id": "b",
            "zh-Hans": "海滩开放，可以下水",
            "zh-Hant": "海灘開放，可以下水"
          },
          {
            "id": "c",
            "zh-Hans": "只有游客中心关闭",
            "zh-Hant": "只有遊客中心關閉"
          }
        ],
        "correct": "a",
        "after_feedback": {
          "zh-Hans": "海滩关闭，不要下水。",
          "zh-Hant": "海灘關閉，不要下水。"
        },
        "after_correct_case": null,
        "response": {
          "action_zh-Hant": "留在岸上，不下水",
          "spoken_en_AU": "Okay.",
          "zh-Hans": "好的。",
          "zh-Hant": "好的。"
        },
        "localized_action": null,
        "audio": [
          {
            "label": "p1 The beach is closed. Please don’t enter the water.",
            "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.closed-p1.mp3",
            "sha256": "c45cf2dae99f19400c8182192f6639d82d490d0b4ec46e5b59a97d04dd822fe3",
            "transcript_verified": "The beach is closed. Please don’t enter the water.",
            "url": "../../scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.closed-p1.mp3"
          },
          {
            "label": "p2 The beach is closed, so stay out of the water.",
            "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.closed-p2.mp3",
            "sha256": "7ee7bf2333095bd1a49a136ac45231347833533eb1bfa019c66a0e25009a3ed2",
            "transcript_verified": "The beach is closed, so stay out of the water.",
            "url": "../../scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.closed-p2.mp3"
          },
          {
            "label": "p3_mix The beach is closed. Don’t go into the water.",
            "path": "scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.closed-p3.mp3",
            "sha256": "153bd6f099bda5d3060d63d168923ec5c55c6bfc433a6f866b8a298b91a5f787",
            "transcript_verified": "The beach is closed. Don’t go into the water.",
            "url": "../../scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.closed-p3.mp3"
          },
          {
            "label": "response",
            "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.closed-response.mp3",
            "sha256": "f33751da5b6ea27cc2b138468448e8c3a93f887bdded23351a252d072bfa7a5e",
            "transcript_verified": "Okay.",
            "url": "../../scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.closed-response.mp3"
          }
        ],
        "version_sha256": "b42d931f1586aff31b11bd36ede4fb37dc1694aa96371003bbd1622b5ac1f5ed"
      },
      "adopted_language_records": [
        {
          "locale": "zh-Hant",
          "decision": "可採用",
          "comment": "",
          "version_sha256": "b42d931f1586aff31b11bd36ede4fb37dc1694aa96371003bbd1622b5ac1f5ed",
          "source_version": "65683bfd1f2e00702a5d2efdead0e6779f62b90fb06f3a834c8af5ef02836cdd",
          "updated_at": "2026-12-15T05:42:35.000Z"
        },
        {
          "locale": "zh-Hans",
          "decision": "可採用",
          "comment": "",
          "version_sha256": "b42d931f1586aff31b11bd36ede4fb37dc1694aa96371003bbd1622b5ac1f5ed",
          "source_version": "65683bfd1f2e00702a5d2efdead0e6779f62b90fb06f3a834c8af5ef02836cdd",
          "updated_at": "2026-12-15T05:43:53.398Z"
        }
      ]
    },
    {
      "source_pointer": "/questions/3",
      "original_source_question": {
        "id": "au-beach-lifeguard.help",
        "source_version": "62916e5d621173f91255da3ebdbabb887aad01a3f301387969a0978205fa9284",
        "context": {
          "zh-Hans": "救生员正在说明万一需要救援的求救方式。",
          "zh-Hant": "救生員正在說明萬一需要救援的求救方式。"
        },
        "before": {
          "zh-Hans": "救生员正在说明万一需要救援的求救方式。",
          "zh-Hant": "救生員正在說明萬一需要救援的求救方式。"
        },
        "choices": [
          {
            "id": "a",
            "zh-Hans": "需要帮助时举手并呼救",
            "zh-Hant": "需要幫忙時舉手並呼救"
          },
          {
            "id": "raise-only",
            "zh-Hans": "需要帮助时举手但不要呼救",
            "zh-Hant": "需要幫忙時舉手但不要呼救"
          },
          {
            "id": "call-only",
            "zh-Hans": "需要帮助时呼救但不要举手",
            "zh-Hant": "需要幫忙時呼救但不要舉手"
          }
        ],
        "correct": "a",
        "after_feedback": {
          "zh-Hans": "需要帮助时举手并呼救。",
          "zh-Hant": "需要幫忙時舉手並呼救。"
        },
        "after_correct_case": null,
        "response": {
          "action_zh-Hant": "需要幫忙時舉手並呼救",
          "spoken_en_AU": "Okay.",
          "zh-Hans": "好的。",
          "zh-Hant": "好的。"
        },
        "localized_action": {
          "zh-Hans": "需要帮助时举手并呼救",
          "zh-Hant": "需要幫忙時舉手並呼救"
        },
        "audio": [
          {
            "label": "p1 If you need help, raise your arm and call out.",
            "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.help-p1.mp3",
            "sha256": "a61c7a116455c5a9fac2aaa82ed036910e7beca22aa45cefc672a8f337b2f8b1",
            "transcript_verified": "If you need help, raise your arm and call out.",
            "url": "../../scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.help-p1.mp3"
          },
          {
            "label": "p2 Raise your arm and call out if you need help.",
            "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.help-p2.mp3",
            "sha256": "c3eca072a5fa3e8b523a07934ea9cfe514495d0f54767ad44889e3e599499f0c",
            "transcript_verified": "Raise your arm and call out if you need help.",
            "url": "../../scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.help-p2.mp3"
          },
          {
            "label": "p3_mix If you need help, put your arm up and call out.",
            "path": "scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.help-p3.mp3",
            "sha256": "a5d26f1d9baa66b9c7b2be7e97022b87a58df6f7859954b86b1d1600e2c60e64",
            "transcript_verified": "If you need help, put your arm up and call out.",
            "url": "../../scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.help-p3.mp3"
          },
          {
            "label": "response",
            "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.help-response.mp3",
            "sha256": "bbf850404ce4b87e7f839196538d77e55f676c6f29df29e481830424112f5624",
            "transcript_verified": "Okay.",
            "url": "../../scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.help-response.mp3"
          }
        ],
        "version_sha256": "e78b67283a411599d7e09a3d188f449f132f2f85948cb71c5efb941916a64b5a"
      },
      "adopted_language_records": [
        {
          "locale": "zh-Hant",
          "decision": "可採用",
          "comment": "",
          "version_sha256": "e78b67283a411599d7e09a3d188f449f132f2f85948cb71c5efb941916a64b5a",
          "source_version": "62916e5d621173f91255da3ebdbabb887aad01a3f301387969a0978205fa9284",
          "updated_at": "2026-12-15T05:42:50.934Z"
        },
        {
          "locale": "zh-Hans",
          "decision": "可採用",
          "comment": "",
          "version_sha256": "e78b67283a411599d7e09a3d188f449f132f2f85948cb71c5efb941916a64b5a",
          "source_version": "62916e5d621173f91255da3ebdbabb887aad01a3f301387969a0978205fa9284",
          "updated_at": "2026-12-15T05:43:44.216Z"
        }
      ]
    },
    {
      "source_pointer": "/questions/5",
      "original_source_question": {
        "id": "au-beach-lifeguard.safety-signs",
        "source_version": "418333fc48eb95aec5d03ea6b3490d99554fba16d91fef610b7516c63949fdd3",
        "context": {
          "zh-Hans": "你想下水，救生员提醒你先确认环境。",
          "zh-Hant": "你想下水，救生員提醒你先確認環境。"
        },
        "before": {
          "zh-Hans": "你想下水，救生员提醒你先确认环境。",
          "zh-Hant": "你想下水，救生員提醒你先確認環境。"
        },
        "choices": [
          {
            "id": "a",
            "zh-Hans": "下水前看安全标示",
            "zh-Hant": "下水前看安全標示"
          },
          {
            "id": "water-temperature",
            "zh-Hans": "下水前查看水温信息",
            "zh-Hant": "下水前查看水溫資訊"
          },
          {
            "id": "patrol-hours",
            "zh-Hans": "下水前查看救生员巡逻时间",
            "zh-Hant": "下水前查看救生員巡邏時間"
          }
        ],
        "correct": "a",
        "after_feedback": {
          "zh-Hans": "下水前看安全标示。",
          "zh-Hant": "下水前看安全標示。"
        },
        "after_correct_case": null,
        "response": {
          "action_zh-Hant": "入水前查看安全標示",
          "spoken_en_AU": "Okay, thanks.",
          "zh-Hans": "好的，谢谢。",
          "zh-Hant": "好的，謝謝。"
        },
        "localized_action": {
          "zh-Hans": "入水前查看安全标示",
          "zh-Hant": "入水前查看安全標示"
        },
        "audio": [
          {
            "label": "p1 Check the safety signs before you go in.",
            "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.safety-signs-p1.mp3",
            "sha256": "8a9926eaadc927aa884b8f057c8c3fd9e86673b453f374c1d6586edadcb4cda7",
            "transcript_verified": "Check the safety signs before you go in.",
            "url": "../../scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.safety-signs-p1.mp3"
          },
          {
            "label": "p2 Please read the safety signs before entering the water.",
            "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.safety-signs-p2.mp3",
            "sha256": "1f1eb8bf36053212095f14844ce8dc9751072d23efbcb3656d7f5b70994d3927",
            "transcript_verified": "Please read the safety signs before entering the water.",
            "url": "../../scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.safety-signs-p2.mp3"
          },
          {
            "label": "p3_mix Before you go in, check the beach safety signs.",
            "path": "scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.safety-signs-p3.mp3",
            "sha256": "7685a61d29fd83e3e4f2ac49a0915dbbf437e904dd11d3dc71d9015ce9d0a620",
            "transcript_verified": "Before you go in, check the beach safety signs.",
            "url": "../../scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.safety-signs-p3.mp3"
          },
          {
            "label": "response",
            "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.safety-signs-response.mp3",
            "sha256": "af1a9854b9f0b415c1c7f226266be4cc4a12239f7b4630af2d252f2ac5a25611",
            "transcript_verified": "Okay, thanks.",
            "url": "../../scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.safety-signs-response.mp3"
          }
        ],
        "version_sha256": "806b09970a42abc03934b6bd6b3759f9e059918a439dee85ec765afa5893e1ec"
      },
      "adopted_language_records": [
        {
          "locale": "zh-Hant",
          "decision": "可採用",
          "comment": "",
          "version_sha256": "806b09970a42abc03934b6bd6b3759f9e059918a439dee85ec765afa5893e1ec",
          "source_version": "418333fc48eb95aec5d03ea6b3490d99554fba16d91fef610b7516c63949fdd3",
          "updated_at": "2026-12-15T05:43:26.432Z"
        },
        {
          "locale": "zh-Hans",
          "decision": "可採用",
          "comment": "",
          "version_sha256": "806b09970a42abc03934b6bd6b3759f9e059918a439dee85ec765afa5893e1ec",
          "source_version": "418333fc48eb95aec5d03ea6b3490d99554fba16d91fef610b7516c63949fdd3",
          "updated_at": "2026-12-15T05:43:32.448Z"
        }
      ]
    }
  ],
  "lifeguard_role": {
    "source_pointer": "/2",
    "original_data_item": {
      "title": "救生員角色標籤與提示",
      "source": "native-au-lifeguard-words-draft-2026-12-11/review.html",
      "sha256": "5c972b428fdd704141c42264eeef1caabe6885356c9c2b34e0d1a80cad1b96cb",
      "text": "{\n  \"label_zh-Hant\": \"救生員\",\n  \"label_zh-Hans\": \"救生员\",\n  \"label_en\": \"Lifeguard\",\n  \"label_ja\": \"ライフセーバー\",\n  \"prompt_zh-Hant\": \"救生員說了什麼？\",\n  \"prompt_zh-Hans\": \"救生员说了什么？\",\n  \"prompt_en\": \"What did the lifeguard say?\",\n  \"prompt_ja\": \"ライフセーバーは何と言いましたか？\"\n}"
    },
    "export_decision": {
      "title": "救生員角色標籤與提示",
      "source": "native-au-lifeguard-words-draft-2026-12-11/review.html",
      "sha256": "5c972b428fdd704141c42264eeef1caabe6885356c9c2b34e0d1a80cad1b96cb",
      "decision": "採用",
      "comment": ""
    },
    "decision_scope": "item-level source version; not proof each language was individually reviewed"
  }
}
```

## 澳洲日文字幕：已採用版本限定

使用者原始匯出之日文文字 accept，僅限下列題 ID、來源版本、音軌索引或畫面版；收件 SHA `81e2b37945974570040793cc14b6729e97b0aa06df9963daeb763bde0debe4ba`。不得自動移轉到其他題版或較新實景；原候選的待審標籤由此同版收件覆蓋，其餘權利、母語、時序與 App 不因此通過。畫面文字先維持答後及時序封鎖；未核對音訊播放，既有免重聽保持原範圍。

```json
[
  {
    "question_id": "au-beach-lifeguard.between-flags",
    "source_version": "a5ea34de5a0bc6ee3a5b73b25bd91c10c7fe0b653e860f100ce2f57c833fc1ff",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Please swim between the red and yellow flags.",
    "ja_accepted": "赤と黄色の旗の間で泳いでください。",
    "source_pointer": "/5/scenes/4/questions/0/review_text/phrasings/0",
    "audio_sha256": "e29ff224a663e9e7a8fc6a06780e68f4e85fdf947bc543a2215264e9d2f2d566",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.between-flags",
    "source_version": "a5ea34de5a0bc6ee3a5b73b25bd91c10c7fe0b653e860f100ce2f57c833fc1ff",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Stay between the red and yellow flags when you swim.",
    "ja_accepted": "泳ぐときは赤と黄色の旗の間にいてください。",
    "source_pointer": "/5/scenes/4/questions/0/review_text/phrasings/1",
    "audio_sha256": "040156716434e6f2f1db69e9cf87c8375d9f29a93efbc0d441e9ea0cb8861fb3",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.between-flags",
    "source_version": "a5ea34de5a0bc6ee3a5b73b25bd91c10c7fe0b653e860f100ce2f57c833fc1ff",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Swim in between those red and yellow flags, please.",
    "ja_accepted": "あの赤と黄色の旗の間で泳いでください。",
    "source_pointer": "/5/scenes/4/questions/0/review_text/phrasings/2",
    "audio_sha256": "d166b7c7db6f0e09a9158ef1b77954fd89bce5f4e1a55db54dfbca83f477ccb2",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.between-flags",
    "source_version": "a5ea34de5a0bc6ee3a5b73b25bd91c10c7fe0b653e860f100ce2f57c833fc1ff",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Okay.",
    "ja_accepted": "分かりました。",
    "source_pointer": "/5/scenes/4/questions/0/review_text/response/spoken_en_AU",
    "audio_sha256": "2b62c2e391faec7967388e8163a64f93f47df0fef67b6ece9ab7de144a8da425",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.rip-warning",
    "source_version": "807eb15c3fa29b90df64756aecb4f87d270efcfc795fe2e99bae6d5d37d71cc4",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "There’s a rip over there.",
    "ja_accepted": "あそこに離岸流があります。",
    "source_pointer": "/5/scenes/4/questions/1/review_text/phrasings/0",
    "audio_sha256": "95fa4eaa1fc0b6a484cc1eedebb480201b6b00c47ae9ba5f50cef166fb66a412",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.rip-warning",
    "source_version": "807eb15c3fa29b90df64756aecb4f87d270efcfc795fe2e99bae6d5d37d71cc4",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "There’s a rip current over there.",
    "ja_accepted": "あそこに離岸流があります。",
    "source_pointer": "/5/scenes/4/questions/1/review_text/phrasings/1",
    "audio_sha256": "c6d21c65ecde28e35ad36f34692974a1e63a2ebef2f5a05ac3761497b7cde538",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.rip-warning",
    "source_version": "807eb15c3fa29b90df64756aecb4f87d270efcfc795fe2e99bae6d5d37d71cc4",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "That area over there has a rip.",
    "ja_accepted": "あの辺りに離岸流があります。",
    "source_pointer": "/5/scenes/4/questions/1/review_text/phrasings/2",
    "audio_sha256": "8f6091e71d348c51a45436670eedc5c30cab46e60828d5e0acc2af73928adc7d",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.rip-warning",
    "source_version": "807eb15c3fa29b90df64756aecb4f87d270efcfc795fe2e99bae6d5d37d71cc4",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Okay, thanks.",
    "ja_accepted": "分かりました。ありがとうございます。",
    "source_pointer": "/5/scenes/4/questions/1/review_text/response/spoken_en_AU",
    "audio_sha256": "827e259954ba9617138378048c0746932803b62373640f8fc9b449a0933bdbf3",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.closed",
    "source_version": "65683bfd1f2e00702a5d2efdead0e6779f62b90fb06f3a834c8af5ef02836cdd",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "The beach is closed. Please don’t enter the water.",
    "ja_accepted": "ビーチは閉鎖されています。海に入らないでください。",
    "source_pointer": "/5/scenes/4/questions/2/review_text/phrasings/0",
    "audio_sha256": "c45cf2dae99f19400c8182192f6639d82d490d0b4ec46e5b59a97d04dd822fe3",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.closed",
    "source_version": "65683bfd1f2e00702a5d2efdead0e6779f62b90fb06f3a834c8af5ef02836cdd",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "The beach is closed, so stay out of the water.",
    "ja_accepted": "ビーチは閉鎖されているので、海に入らないでください。",
    "source_pointer": "/5/scenes/4/questions/2/review_text/phrasings/1",
    "audio_sha256": "7ee7bf2333095bd1a49a136ac45231347833533eb1bfa019c66a0e25009a3ed2",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.closed",
    "source_version": "65683bfd1f2e00702a5d2efdead0e6779f62b90fb06f3a834c8af5ef02836cdd",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "The beach is closed. Don’t go into the water.",
    "ja_accepted": "ビーチは閉鎖されています。海に入らないでください。",
    "source_pointer": "/5/scenes/4/questions/2/review_text/phrasings/2",
    "audio_sha256": "153bd6f099bda5d3060d63d168923ec5c55c6bfc433a6f866b8a298b91a5f787",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.closed",
    "source_version": "65683bfd1f2e00702a5d2efdead0e6779f62b90fb06f3a834c8af5ef02836cdd",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Okay.",
    "ja_accepted": "分かりました。",
    "source_pointer": "/5/scenes/4/questions/2/review_text/response/spoken_en_AU",
    "audio_sha256": "f33751da5b6ea27cc2b138468448e8c3a93f887bdded23351a252d072bfa7a5e",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.help",
    "source_version": "62916e5d621173f91255da3ebdbabb887aad01a3f301387969a0978205fa9284",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "If you need help, raise your arm and call out.",
    "ja_accepted": "助けが必要なときは、腕を上げて、大声で助けを呼んでください。",
    "source_pointer": "/5/scenes/4/questions/3/review_text/phrasings/0",
    "audio_sha256": "a61c7a116455c5a9fac2aaa82ed036910e7beca22aa45cefc672a8f337b2f8b1",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.help",
    "source_version": "62916e5d621173f91255da3ebdbabb887aad01a3f301387969a0978205fa9284",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Raise your arm and call out if you need help.",
    "ja_accepted": "助けが必要なときは、腕を上げて、大声で助けを呼んでください。",
    "source_pointer": "/5/scenes/4/questions/3/review_text/phrasings/1",
    "audio_sha256": "c3eca072a5fa3e8b523a07934ea9cfe514495d0f54767ad44889e3e599499f0c",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.help",
    "source_version": "62916e5d621173f91255da3ebdbabb887aad01a3f301387969a0978205fa9284",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "If you need help, put your arm up and call out.",
    "ja_accepted": "助けが必要なときは、腕を上げて、大声で助けを呼んでください。",
    "source_pointer": "/5/scenes/4/questions/3/review_text/phrasings/2",
    "audio_sha256": "a5d26f1d9baa66b9c7b2be7e97022b87a58df6f7859954b86b1d1600e2c60e64",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.help",
    "source_version": "62916e5d621173f91255da3ebdbabb887aad01a3f301387969a0978205fa9284",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Okay.",
    "ja_accepted": "分かりました。",
    "source_pointer": "/5/scenes/4/questions/3/review_text/response/spoken_en_AU",
    "audio_sha256": "bbf850404ce4b87e7f839196538d77e55f676c6f29df29e481830424112f5624",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.return-flags",
    "source_version": "ee08baad2d52d308d09b6dd1f60cf88c583b4094a961bf040b49f1b035e07667",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Please come back between the flags.",
    "ja_accepted": "旗の間に戻ってください。",
    "source_pointer": "/5/scenes/4/questions/4/review_text/phrasings/0",
    "audio_sha256": "81dac72c385b7b4604fd29134961b589a7abe3a3ec0b143bea74a391e08718e6",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.return-flags",
    "source_version": "ee08baad2d52d308d09b6dd1f60cf88c583b4094a961bf040b49f1b035e07667",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Come back to the area between the flags, please.",
    "ja_accepted": "旗の間の区域に戻ってください。",
    "source_pointer": "/5/scenes/4/questions/4/review_text/phrasings/1",
    "audio_sha256": "4a2d44ec35278773b60342ba9dfd5738492e4de687faa6c13496a51e49244584",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.return-flags",
    "source_version": "ee08baad2d52d308d09b6dd1f60cf88c583b4094a961bf040b49f1b035e07667",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Please return to the area between the flags.",
    "ja_accepted": "旗の間の区域に戻ってください。",
    "source_pointer": "/5/scenes/4/questions/4/review_text/phrasings/2",
    "audio_sha256": "5ea90cf2e40a64284d8d161f2653c8baab50ad2acaf33981256d0dc1d1641938",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.return-flags",
    "source_version": "ee08baad2d52d308d09b6dd1f60cf88c583b4094a961bf040b49f1b035e07667",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Okay.",
    "ja_accepted": "分かりました。",
    "source_pointer": "/5/scenes/4/questions/4/review_text/response/spoken_en_AU",
    "audio_sha256": "7327215f4ff4371afcd3a3d550c291eeaa6b3976c9da1896b2ccff1ed5e3e405",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.safety-signs",
    "source_version": "418333fc48eb95aec5d03ea6b3490d99554fba16d91fef610b7516c63949fdd3",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Check the safety signs before you go in.",
    "ja_accepted": "入る前に安全標識を確認してください。",
    "source_pointer": "/5/scenes/4/questions/5/review_text/phrasings/0",
    "audio_sha256": "8a9926eaadc927aa884b8f057c8c3fd9e86673b453f374c1d6586edadcb4cda7",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.safety-signs",
    "source_version": "418333fc48eb95aec5d03ea6b3490d99554fba16d91fef610b7516c63949fdd3",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Please read the safety signs before entering the water.",
    "ja_accepted": "海に入る前に安全標識を読んでください。",
    "source_pointer": "/5/scenes/4/questions/5/review_text/phrasings/1",
    "audio_sha256": "1f1eb8bf36053212095f14844ce8dc9751072d23efbcb3656d7f5b70994d3927",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.safety-signs",
    "source_version": "418333fc48eb95aec5d03ea6b3490d99554fba16d91fef610b7516c63949fdd3",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Before you go in, check the beach safety signs.",
    "ja_accepted": "入る前にビーチの安全標識を確認してください。",
    "source_pointer": "/5/scenes/4/questions/5/review_text/phrasings/2",
    "audio_sha256": "7685a61d29fd83e3e4f2ac49a0915dbbf437e904dd11d3dc71d9015ce9d0a620",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-beach-lifeguard.safety-signs",
    "source_version": "418333fc48eb95aec5d03ea6b3490d99554fba16d91fef610b7516c63949fdd3",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Okay, thanks.",
    "ja_accepted": "分かりました。ありがとうございます。",
    "source_pointer": "/5/scenes/4/questions/5/review_text/response/spoken_en_AU",
    "audio_sha256": "af1a9854b9f0b415c1c7f226266be4cc4a12239f7b4630af2d252f2ac5a25611",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-beach-subtitle-review-v2.json",
    "review_sha256": "4a2506236c38ad6c84e09496a707665220cc3e1e9a62d0de20ada64ad4dbe330",
    "candidate_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91",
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
    "question_id": "au-beach-lifeguard.between-flags",
    "source_version": "a5ea34de5a0bc6ee3a5b73b25bd91c10c7fe0b653e860f100ce2f57c833fc1ff",
    "review_version_sha256": "2725f6f6c9843815d46c19481bbe6baca1c32edb2d22bd8fd8808c3883e68e22",
    "locale": "zh-Hant",
    "status": "可採用",
    "original_export": "tuji-au-beach-realistic-v4-review.json",
    "original_sha256": "063d7dd7b524e3a210939cba1ec30a0bc49c16df414a4bfe208ed97bc3292c18",
    "page": "au-beach-realistic-v4-2026-12-04",
    "page_data_sha256": "a0126c474545cb7c117bfdd1c84b80f4f6165bb755df20b895713604b072212b",
    "page_manifest_sha256": "d32b947c351fda0bbfd9f1219b3ab9bb0d7c0b23276463d628a6b1f73dd89281",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-beach-lifeguard.rip-warning",
    "source_version": "807eb15c3fa29b90df64756aecb4f87d270efcfc795fe2e99bae6d5d37d71cc4",
    "review_version_sha256": "3d53c6b6321f3402fb18fe2392b38b7acfe4a1156f56ceca812404d75536f818",
    "locale": "zh-Hant",
    "status": "可採用",
    "original_export": "tuji-au-beach-realistic-v4-review.json",
    "original_sha256": "063d7dd7b524e3a210939cba1ec30a0bc49c16df414a4bfe208ed97bc3292c18",
    "page": "au-beach-realistic-v4-2026-12-04",
    "page_data_sha256": "a0126c474545cb7c117bfdd1c84b80f4f6165bb755df20b895713604b072212b",
    "page_manifest_sha256": "d32b947c351fda0bbfd9f1219b3ab9bb0d7c0b23276463d628a6b1f73dd89281",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-beach-lifeguard.closed",
    "source_version": "65683bfd1f2e00702a5d2efdead0e6779f62b90fb06f3a834c8af5ef02836cdd",
    "review_version_sha256": "e39312e2b15948ba2a8281f2217db9e6aa07c12aedb35739384dc08e96e82438",
    "locale": "zh-Hant",
    "status": "可採用",
    "original_export": "tuji-au-beach-realistic-v4-review.json",
    "original_sha256": "063d7dd7b524e3a210939cba1ec30a0bc49c16df414a4bfe208ed97bc3292c18",
    "page": "au-beach-realistic-v4-2026-12-04",
    "page_data_sha256": "a0126c474545cb7c117bfdd1c84b80f4f6165bb755df20b895713604b072212b",
    "page_manifest_sha256": "d32b947c351fda0bbfd9f1219b3ab9bb0d7c0b23276463d628a6b1f73dd89281",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-beach-lifeguard.help",
    "source_version": "62916e5d621173f91255da3ebdbabb887aad01a3f301387969a0978205fa9284",
    "review_version_sha256": "7867d84a4fe122c633137cfd1745cb83ac8cf209ff94ac46fc321fc24c0dff37",
    "locale": "zh-Hant",
    "status": "可採用",
    "original_export": "tuji-au-beach-realistic-v4-review.json",
    "original_sha256": "063d7dd7b524e3a210939cba1ec30a0bc49c16df414a4bfe208ed97bc3292c18",
    "page": "au-beach-realistic-v4-2026-12-04",
    "page_data_sha256": "a0126c474545cb7c117bfdd1c84b80f4f6165bb755df20b895713604b072212b",
    "page_manifest_sha256": "d32b947c351fda0bbfd9f1219b3ab9bb0d7c0b23276463d628a6b1f73dd89281",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-beach-lifeguard.return-flags",
    "source_version": "ee08baad2d52d308d09b6dd1f60cf88c583b4094a961bf040b49f1b035e07667",
    "review_version_sha256": "9a353527837f0dc82a6e797264faeb29b7106884d314f6f61b123f0e127d42ad",
    "locale": "zh-Hant",
    "status": "可採用",
    "original_export": "tuji-au-beach-realistic-v4-review.json",
    "original_sha256": "063d7dd7b524e3a210939cba1ec30a0bc49c16df414a4bfe208ed97bc3292c18",
    "page": "au-beach-realistic-v4-2026-12-04",
    "page_data_sha256": "a0126c474545cb7c117bfdd1c84b80f4f6165bb755df20b895713604b072212b",
    "page_manifest_sha256": "d32b947c351fda0bbfd9f1219b3ab9bb0d7c0b23276463d628a6b1f73dd89281",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-beach-lifeguard.safety-signs",
    "source_version": "418333fc48eb95aec5d03ea6b3490d99554fba16d91fef610b7516c63949fdd3",
    "review_version_sha256": "034d6e591e773ad408ec48ddb2a38bfd4f4cb744b8188a83e2da8b230fef707b",
    "locale": "zh-Hant",
    "status": "可採用",
    "original_export": "tuji-au-beach-realistic-v4-review.json",
    "original_sha256": "063d7dd7b524e3a210939cba1ec30a0bc49c16df414a4bfe208ed97bc3292c18",
    "page": "au-beach-realistic-v4-2026-12-04",
    "page_data_sha256": "a0126c474545cb7c117bfdd1c84b80f4f6165bb755df20b895713604b072212b",
    "page_manifest_sha256": "d32b947c351fda0bbfd9f1219b3ab9bb0d7c0b23276463d628a6b1f73dd89281",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-beach-lifeguard.safety-signs",
    "source_version": "418333fc48eb95aec5d03ea6b3490d99554fba16d91fef610b7516c63949fdd3",
    "review_version_sha256": "034d6e591e773ad408ec48ddb2a38bfd4f4cb744b8188a83e2da8b230fef707b",
    "locale": "zh-Hans",
    "status": "可採用",
    "original_export": "tuji-au-beach-realistic-v4-review.json",
    "original_sha256": "063d7dd7b524e3a210939cba1ec30a0bc49c16df414a4bfe208ed97bc3292c18",
    "page": "au-beach-realistic-v4-2026-12-04",
    "page_data_sha256": "a0126c474545cb7c117bfdd1c84b80f4f6165bb755df20b895713604b072212b",
    "page_manifest_sha256": "d32b947c351fda0bbfd9f1219b3ab9bb0d7c0b23276463d628a6b1f73dd89281",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-beach-lifeguard.return-flags",
    "source_version": "ee08baad2d52d308d09b6dd1f60cf88c583b4094a961bf040b49f1b035e07667",
    "review_version_sha256": "9a353527837f0dc82a6e797264faeb29b7106884d314f6f61b123f0e127d42ad",
    "locale": "zh-Hans",
    "status": "可採用",
    "original_export": "tuji-au-beach-realistic-v4-review.json",
    "original_sha256": "063d7dd7b524e3a210939cba1ec30a0bc49c16df414a4bfe208ed97bc3292c18",
    "page": "au-beach-realistic-v4-2026-12-04",
    "page_data_sha256": "a0126c474545cb7c117bfdd1c84b80f4f6165bb755df20b895713604b072212b",
    "page_manifest_sha256": "d32b947c351fda0bbfd9f1219b3ab9bb0d7c0b23276463d628a6b1f73dd89281",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-beach-lifeguard.help",
    "source_version": "62916e5d621173f91255da3ebdbabb887aad01a3f301387969a0978205fa9284",
    "review_version_sha256": "7867d84a4fe122c633137cfd1745cb83ac8cf209ff94ac46fc321fc24c0dff37",
    "locale": "zh-Hans",
    "status": "可採用",
    "original_export": "tuji-au-beach-realistic-v4-review.json",
    "original_sha256": "063d7dd7b524e3a210939cba1ec30a0bc49c16df414a4bfe208ed97bc3292c18",
    "page": "au-beach-realistic-v4-2026-12-04",
    "page_data_sha256": "a0126c474545cb7c117bfdd1c84b80f4f6165bb755df20b895713604b072212b",
    "page_manifest_sha256": "d32b947c351fda0bbfd9f1219b3ab9bb0d7c0b23276463d628a6b1f73dd89281",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-beach-lifeguard.closed",
    "source_version": "65683bfd1f2e00702a5d2efdead0e6779f62b90fb06f3a834c8af5ef02836cdd",
    "review_version_sha256": "e39312e2b15948ba2a8281f2217db9e6aa07c12aedb35739384dc08e96e82438",
    "locale": "zh-Hans",
    "status": "可採用",
    "original_export": "tuji-au-beach-realistic-v4-review.json",
    "original_sha256": "063d7dd7b524e3a210939cba1ec30a0bc49c16df414a4bfe208ed97bc3292c18",
    "page": "au-beach-realistic-v4-2026-12-04",
    "page_data_sha256": "a0126c474545cb7c117bfdd1c84b80f4f6165bb755df20b895713604b072212b",
    "page_manifest_sha256": "d32b947c351fda0bbfd9f1219b3ab9bb0d7c0b23276463d628a6b1f73dd89281",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-beach-lifeguard.rip-warning",
    "source_version": "807eb15c3fa29b90df64756aecb4f87d270efcfc795fe2e99bae6d5d37d71cc4",
    "review_version_sha256": "3d53c6b6321f3402fb18fe2392b38b7acfe4a1156f56ceca812404d75536f818",
    "locale": "zh-Hans",
    "status": "可採用",
    "original_export": "tuji-au-beach-realistic-v4-review.json",
    "original_sha256": "063d7dd7b524e3a210939cba1ec30a0bc49c16df414a4bfe208ed97bc3292c18",
    "page": "au-beach-realistic-v4-2026-12-04",
    "page_data_sha256": "a0126c474545cb7c117bfdd1c84b80f4f6165bb755df20b895713604b072212b",
    "page_manifest_sha256": "d32b947c351fda0bbfd9f1219b3ab9bb0d7c0b23276463d628a6b1f73dd89281",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-beach-lifeguard.between-flags",
    "source_version": "a5ea34de5a0bc6ee3a5b73b25bd91c10c7fe0b653e860f100ce2f57c833fc1ff",
    "review_version_sha256": "2725f6f6c9843815d46c19481bbe6baca1c32edb2d22bd8fd8808c3883e68e22",
    "locale": "zh-Hans",
    "status": "可採用",
    "original_export": "tuji-au-beach-realistic-v4-review.json",
    "original_sha256": "063d7dd7b524e3a210939cba1ec30a0bc49c16df414a4bfe208ed97bc3292c18",
    "page": "au-beach-realistic-v4-2026-12-04",
    "page_data_sha256": "a0126c474545cb7c117bfdd1c84b80f4f6165bb755df20b895713604b072212b",
    "page_manifest_sha256": "d32b947c351fda0bbfd9f1219b3ab9bb0d7c0b23276463d628a6b1f73dd89281",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  }
]
```

## 12/03 同版題級原始收件

逐題固定來源、版本、原始匯出及同版狀態；原件 SHA `a712c6d8bfa5a8ce15126dc15db92fc8657193b2a502d2c41eb5cf0d824101c5`、清冊 SHA `6c566afc5df7f5835ad77f1e94d08185a4f93f83109efb5a6eb2ebb0cb19332f`、8766 快照 SHA `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。可採用僅限原題級及該版，未記逐語檢視；僅舊版表示此快照未見同版收件，不代表未審或拒絕。較新收件可覆蓋此歷史狀態，不能倒退套用；引用媒體雜湊不等於新增音訊採用或可重用權利。

```json
[
  {
    "question_id": "au-beach-lifeguard.between-flags",
    "batch": "scenes-au-travel-01",
    "source_path": "scenes-au-travel-01/draft-v6.json",
    "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
    "version_sha256": "a5ea34de5a0bc6ee3a5b73b25bd91c10c7fe0b653e860f100ce2f57c833fc1ff",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-travel-01",
        "question_id": "au-beach-lifeguard.between-flags",
        "version_sha256": "a5ea34de5a0bc6ee3a5b73b25bd91c10c7fe0b653e860f100ce2f57c833fc1ff",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T11:02:44.063Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 Please swim between the red and yellow flags.",
        "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.between-flags-p1.mp3",
        "sha256": "e29ff224a663e9e7a8fc6a06780e68f4e85fdf947bc543a2215264e9d2f2d566",
        "actual_sha256": "e29ff224a663e9e7a8fc6a06780e68f4e85fdf947bc543a2215264e9d2f2d566",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 Stay between the red and yellow flags when you swim.",
        "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.between-flags-p2.mp3",
        "sha256": "040156716434e6f2f1db69e9cf87c8375d9f29a93efbc0d441e9ea0cb8861fb3",
        "actual_sha256": "040156716434e6f2f1db69e9cf87c8375d9f29a93efbc0d441e9ea0cb8861fb3",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix Swim in between those red and yellow flags, please.",
        "path": "scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.between-flags-p3.mp3",
        "sha256": "d166b7c7db6f0e09a9158ef1b77954fd89bce5f4e1a55db54dfbca83f477ccb2",
        "actual_sha256": "d166b7c7db6f0e09a9158ef1b77954fd89bce5f4e1a55db54dfbca83f477ccb2",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.between-flags-response.mp3",
        "sha256": "2b62c2e391faec7967388e8163a64f93f47df0fef67b6ece9ab7de144a8da425",
        "actual_sha256": "2b62c2e391faec7967388e8163a64f93f47df0fef67b6ece9ab7de144a8da425",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.between-flags.before.zh-Hant.svg",
        "sha256": "d1ca24f2a8e72cdc9cbf3cfb7efb865e3a6b74e944da5ae4310db674ddf4ff99",
        "actual_sha256": "d1ca24f2a8e72cdc9cbf3cfb7efb865e3a6b74e944da5ae4310db674ddf4ff99",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.between-flags.after.zh-Hant.svg",
        "sha256": "f403785bbde453ea5b6e95164be05fcd7e0ed8fdd9392bc07fd5cc310078ce03",
        "actual_sha256": "f403785bbde453ea5b6e95164be05fcd7e0ed8fdd9392bc07fd5cc310078ce03",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.between-flags.before.zh-Hans.svg",
        "sha256": "d46b5adafd04d40413cc326113c9268cb5d9f470b8c84a4c2cd3e0e5fdc016f5",
        "actual_sha256": "d46b5adafd04d40413cc326113c9268cb5d9f470b8c84a4c2cd3e0e5fdc016f5",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.between-flags.after.zh-Hans.svg",
        "sha256": "763bf561d53f6aa2e7bf421224b7858fa77294e9683e5828de1e0fc4a52fc468",
        "actual_sha256": "763bf561d53f6aa2e7bf421224b7858fa77294e9683e5828de1e0fc4a52fc468",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-beach-lifeguard.rip-warning",
    "batch": "scenes-au-travel-01",
    "source_path": "scenes-au-travel-01/draft-v6.json",
    "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
    "version_sha256": "807eb15c3fa29b90df64756aecb4f87d270efcfc795fe2e99bae6d5d37d71cc4",
    "same_version_status": "僅舊版",
    "same_version_original_records": [],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 There’s a rip over there.",
        "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.rip-warning-p1.mp3",
        "sha256": "95fa4eaa1fc0b6a484cc1eedebb480201b6b00c47ae9ba5f50cef166fb66a412",
        "actual_sha256": "95fa4eaa1fc0b6a484cc1eedebb480201b6b00c47ae9ba5f50cef166fb66a412",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 There’s a rip current over there.",
        "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.rip-warning-p2.mp3",
        "sha256": "c6d21c65ecde28e35ad36f34692974a1e63a2ebef2f5a05ac3761497b7cde538",
        "actual_sha256": "c6d21c65ecde28e35ad36f34692974a1e63a2ebef2f5a05ac3761497b7cde538",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix That area over there has a rip.",
        "path": "scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.rip-warning-p3.mp3",
        "sha256": "8f6091e71d348c51a45436670eedc5c30cab46e60828d5e0acc2af73928adc7d",
        "actual_sha256": "8f6091e71d348c51a45436670eedc5c30cab46e60828d5e0acc2af73928adc7d",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.rip-warning-response.mp3",
        "sha256": "827e259954ba9617138378048c0746932803b62373640f8fc9b449a0933bdbf3",
        "actual_sha256": "827e259954ba9617138378048c0746932803b62373640f8fc9b449a0933bdbf3",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.rip-warning.before.zh-Hant.svg",
        "sha256": "11571401fb03374b37e437b10b9e3e80302f258d64223cb1722cc79c7b1201e8",
        "actual_sha256": "11571401fb03374b37e437b10b9e3e80302f258d64223cb1722cc79c7b1201e8",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.rip-warning.after.zh-Hant.svg",
        "sha256": "e7ae03ee24f3b077267d0172816ccbf1cc3bcc6b81d44a5e7493962466482162",
        "actual_sha256": "e7ae03ee24f3b077267d0172816ccbf1cc3bcc6b81d44a5e7493962466482162",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.rip-warning.before.zh-Hans.svg",
        "sha256": "1574a4588ba4787edf3f8ebbd11e0103e1bd64c0a340d3126bb36b14d18edd45",
        "actual_sha256": "1574a4588ba4787edf3f8ebbd11e0103e1bd64c0a340d3126bb36b14d18edd45",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.rip-warning.after.zh-Hans.svg",
        "sha256": "d7d24d2c9d137673920d87f37e5ddac554d4bef7c550971ef3bd1e2a70ca7833",
        "actual_sha256": "d7d24d2c9d137673920d87f37e5ddac554d4bef7c550971ef3bd1e2a70ca7833",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-beach-lifeguard.closed",
    "batch": "scenes-au-travel-01",
    "source_path": "scenes-au-travel-01/draft-v6.json",
    "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
    "version_sha256": "65683bfd1f2e00702a5d2efdead0e6779f62b90fb06f3a834c8af5ef02836cdd",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-travel-01",
        "question_id": "au-beach-lifeguard.closed",
        "version_sha256": "65683bfd1f2e00702a5d2efdead0e6779f62b90fb06f3a834c8af5ef02836cdd",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T11:03:09.995Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 The beach is closed. Please don’t enter the water.",
        "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.closed-p1.mp3",
        "sha256": "c45cf2dae99f19400c8182192f6639d82d490d0b4ec46e5b59a97d04dd822fe3",
        "actual_sha256": "c45cf2dae99f19400c8182192f6639d82d490d0b4ec46e5b59a97d04dd822fe3",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 The beach is closed, so stay out of the water.",
        "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.closed-p2.mp3",
        "sha256": "7ee7bf2333095bd1a49a136ac45231347833533eb1bfa019c66a0e25009a3ed2",
        "actual_sha256": "7ee7bf2333095bd1a49a136ac45231347833533eb1bfa019c66a0e25009a3ed2",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix The beach is closed. Don’t go into the water.",
        "path": "scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.closed-p3.mp3",
        "sha256": "153bd6f099bda5d3060d63d168923ec5c55c6bfc433a6f866b8a298b91a5f787",
        "actual_sha256": "153bd6f099bda5d3060d63d168923ec5c55c6bfc433a6f866b8a298b91a5f787",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.closed-response.mp3",
        "sha256": "f33751da5b6ea27cc2b138468448e8c3a93f887bdded23351a252d072bfa7a5e",
        "actual_sha256": "f33751da5b6ea27cc2b138468448e8c3a93f887bdded23351a252d072bfa7a5e",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.closed.before.zh-Hant.svg",
        "sha256": "d8ea51ea7e45c2608b8cec627dea9e5ab9fd35b71730697db61a104c0988ed11",
        "actual_sha256": "d8ea51ea7e45c2608b8cec627dea9e5ab9fd35b71730697db61a104c0988ed11",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.closed.after.zh-Hant.svg",
        "sha256": "e792d8bae57fcf6e884d8bf80a20ac307e7a36cf8cb59fe5f9d091086ed4ec87",
        "actual_sha256": "e792d8bae57fcf6e884d8bf80a20ac307e7a36cf8cb59fe5f9d091086ed4ec87",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.closed.before.zh-Hans.svg",
        "sha256": "cec7178c6ee04cd84183c873ac300d76e0aabe84ee31a295c40b6dc424d2bd90",
        "actual_sha256": "cec7178c6ee04cd84183c873ac300d76e0aabe84ee31a295c40b6dc424d2bd90",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.closed.after.zh-Hans.svg",
        "sha256": "b178082b349ecebd6a403ec8023f3de3e2d5ec47f3d0644dccb1c7f1934359f6",
        "actual_sha256": "b178082b349ecebd6a403ec8023f3de3e2d5ec47f3d0644dccb1c7f1934359f6",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-beach-lifeguard.help",
    "batch": "scenes-au-travel-01",
    "source_path": "scenes-au-travel-01/draft-v6.json",
    "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
    "version_sha256": "62916e5d621173f91255da3ebdbabb887aad01a3f301387969a0978205fa9284",
    "same_version_status": "僅舊版",
    "same_version_original_records": [],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 If you need help, raise your arm and call out.",
        "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.help-p1.mp3",
        "sha256": "a61c7a116455c5a9fac2aaa82ed036910e7beca22aa45cefc672a8f337b2f8b1",
        "actual_sha256": "a61c7a116455c5a9fac2aaa82ed036910e7beca22aa45cefc672a8f337b2f8b1",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 Raise your arm and call out if you need help.",
        "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.help-p2.mp3",
        "sha256": "c3eca072a5fa3e8b523a07934ea9cfe514495d0f54767ad44889e3e599499f0c",
        "actual_sha256": "c3eca072a5fa3e8b523a07934ea9cfe514495d0f54767ad44889e3e599499f0c",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix If you need help, put your arm up and call out.",
        "path": "scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.help-p3.mp3",
        "sha256": "a5d26f1d9baa66b9c7b2be7e97022b87a58df6f7859954b86b1d1600e2c60e64",
        "actual_sha256": "a5d26f1d9baa66b9c7b2be7e97022b87a58df6f7859954b86b1d1600e2c60e64",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.help-response.mp3",
        "sha256": "bbf850404ce4b87e7f839196538d77e55f676c6f29df29e481830424112f5624",
        "actual_sha256": "bbf850404ce4b87e7f839196538d77e55f676c6f29df29e481830424112f5624",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.help.before.zh-Hant.svg",
        "sha256": "bb132945bab9dab0e48a827d9e8850a5745e9d92b7f10e77b62e2a55ca67f71d",
        "actual_sha256": "bb132945bab9dab0e48a827d9e8850a5745e9d92b7f10e77b62e2a55ca67f71d",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.help.after.zh-Hant.svg",
        "sha256": "17e9808c5056b70be57be65c9bf2af349e057f5016e9fc24c342ac4a411e6c0e",
        "actual_sha256": "17e9808c5056b70be57be65c9bf2af349e057f5016e9fc24c342ac4a411e6c0e",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.help.before.zh-Hans.svg",
        "sha256": "5ca6be28f3bc712c5eb8baff62ea11b57858d0f0f3b9707c6f8907630e153ceb",
        "actual_sha256": "5ca6be28f3bc712c5eb8baff62ea11b57858d0f0f3b9707c6f8907630e153ceb",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.help.after.zh-Hans.svg",
        "sha256": "11ed311f4c82f3bff489bc3a80e203170ee434dd6b89f8dd90cbf0daeb1dc0da",
        "actual_sha256": "11ed311f4c82f3bff489bc3a80e203170ee434dd6b89f8dd90cbf0daeb1dc0da",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-beach-lifeguard.return-flags",
    "batch": "scenes-au-travel-01",
    "source_path": "scenes-au-travel-01/return-flags-fix-v3-2026-12-02/manifest.json",
    "source_sha256": "9c075a97b7fd5504b712d8259fa94f91901cb8d54beb92eb1a6edcbea46faba5",
    "version_sha256": "ee08baad2d52d308d09b6dd1f60cf88c583b4094a961bf040b49f1b035e07667",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-travel-01",
        "question_id": "au-beach-lifeguard.return-flags",
        "version_sha256": "ee08baad2d52d308d09b6dd1f60cf88c583b4094a961bf040b49f1b035e07667",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T11:03:35.028Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 Please come back between the flags.",
        "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.return-flags-p1.mp3",
        "sha256": "81dac72c385b7b4604fd29134961b589a7abe3a3ec0b143bea74a391e08718e6",
        "actual_sha256": "81dac72c385b7b4604fd29134961b589a7abe3a3ec0b143bea74a391e08718e6",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 Come back to the area between the flags, please.",
        "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.return-flags-p2.mp3",
        "sha256": "4a2d44ec35278773b60342ba9dfd5738492e4de687faa6c13496a51e49244584",
        "actual_sha256": "4a2d44ec35278773b60342ba9dfd5738492e4de687faa6c13496a51e49244584",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix Please return to the area between the flags.",
        "path": "scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.return-flags-p3.mp3",
        "sha256": "5ea90cf2e40a64284d8d161f2653c8baab50ad2acaf33981256d0dc1d1641938",
        "actual_sha256": "5ea90cf2e40a64284d8d161f2653c8baab50ad2acaf33981256d0dc1d1641938",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.return-flags-response.mp3",
        "sha256": "7327215f4ff4371afcd3a3d550c291eeaa6b3976c9da1896b2ccff1ed5e3e405",
        "actual_sha256": "7327215f4ff4371afcd3a3d550c291eeaa6b3976c9da1896b2ccff1ed5e3e405",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-au-travel-01/return-flags-fix-v3-2026-12-02/au-beach-lifeguard.return-flags.before.zh-Hant.svg",
        "sha256": "b3f1463e8b06ccbb0b273018e7f388d7e56293a7abe7eb6cb8c56c18f960527d",
        "actual_sha256": "b3f1463e8b06ccbb0b273018e7f388d7e56293a7abe7eb6cb8c56c18f960527d",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-au-travel-01/return-flags-fix-v3-2026-12-02/au-beach-lifeguard.return-flags.after.zh-Hant.svg",
        "sha256": "f3a9639b4fbea100e6d9913a61bff6da30d4ab7c15fb59ca1e12d19b391a9da3",
        "actual_sha256": "f3a9639b4fbea100e6d9913a61bff6da30d4ab7c15fb59ca1e12d19b391a9da3",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-au-travel-01/return-flags-fix-v3-2026-12-02/au-beach-lifeguard.return-flags.before.zh-Hans.svg",
        "sha256": "f6fd676700bfd409f1d481f59752e687d646bdb90b0aea082bb0732e514a059e",
        "actual_sha256": "f6fd676700bfd409f1d481f59752e687d646bdb90b0aea082bb0732e514a059e",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-au-travel-01/return-flags-fix-v3-2026-12-02/au-beach-lifeguard.return-flags.after.zh-Hans.svg",
        "sha256": "447cea4380e496686f5a4767fc7cf8e52d3eb3ddfc0d1a52e1f2064aa52d4ae4",
        "actual_sha256": "447cea4380e496686f5a4767fc7cf8e52d3eb3ddfc0d1a52e1f2064aa52d4ae4",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-beach-lifeguard.safety-signs",
    "batch": "scenes-au-travel-01",
    "source_path": "scenes-au-travel-01/draft-v6.json",
    "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
    "version_sha256": "418333fc48eb95aec5d03ea6b3490d99554fba16d91fef610b7516c63949fdd3",
    "same_version_status": "僅舊版",
    "same_version_original_records": [],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 Check the safety signs before you go in.",
        "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.safety-signs-p1.mp3",
        "sha256": "8a9926eaadc927aa884b8f057c8c3fd9e86673b453f374c1d6586edadcb4cda7",
        "actual_sha256": "8a9926eaadc927aa884b8f057c8c3fd9e86673b453f374c1d6586edadcb4cda7",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 Please read the safety signs before entering the water.",
        "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.safety-signs-p2.mp3",
        "sha256": "1f1eb8bf36053212095f14844ce8dc9751072d23efbcb3656d7f5b70994d3927",
        "actual_sha256": "1f1eb8bf36053212095f14844ce8dc9751072d23efbcb3656d7f5b70994d3927",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix Before you go in, check the beach safety signs.",
        "path": "scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.safety-signs-p3.mp3",
        "sha256": "7685a61d29fd83e3e4f2ac49a0915dbbf437e904dd11d3dc71d9015ce9d0a620",
        "actual_sha256": "7685a61d29fd83e3e4f2ac49a0915dbbf437e904dd11d3dc71d9015ce9d0a620",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.safety-signs-response.mp3",
        "sha256": "af1a9854b9f0b415c1c7f226266be4cc4a12239f7b4630af2d252f2ac5a25611",
        "actual_sha256": "af1a9854b9f0b415c1c7f226266be4cc4a12239f7b4630af2d252f2ac5a25611",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.safety-signs.before.zh-Hant.svg",
        "sha256": "05b745735798e0b920676caed3ac3775d3a708478a7b78ad89f8560db9694201",
        "actual_sha256": "05b745735798e0b920676caed3ac3775d3a708478a7b78ad89f8560db9694201",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.safety-signs.after.zh-Hant.svg",
        "sha256": "4a2d08905fea0d9ed7dbd12fa810d9f0d5e270150a78ba680650e75a8a9407eb",
        "actual_sha256": "4a2d08905fea0d9ed7dbd12fa810d9f0d5e270150a78ba680650e75a8a9407eb",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.safety-signs.before.zh-Hans.svg",
        "sha256": "90c1f9f67241e3225c3d42554d232bb083f1010f38f0a754adb400699e530f9e",
        "actual_sha256": "90c1f9f67241e3225c3d42554d232bb083f1010f38f0a754adb400699e530f9e",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-beach-lifeguard.safety-signs.after.zh-Hans.svg",
        "sha256": "275813ac3df235d761a065b3145d69779f7811b46cc2ad80baa5a40bbbf60b22",
        "actual_sha256": "275813ac3df235d761a065b3145d69779f7811b46cc2ad80baa5a40bbbf60b22",
        "match": true
      }
    ]
  }
]
```

## 12/03 舊版缺口：後續逐題內容對照

以下真實 12/07 匯出與頁面內容逐筆核對，來源題版對應 12/03 固定快照；語言範圍依各收件列示。來源頁另有自身受審版本，兩者不可混同。海灘更晚繁簡整合與安全補充以本稿前述決定優先；圖片未複製或授權，答後不可提前。

```json
[
  {
    "question_id": "au-beach-lifeguard.rip-warning",
    "baseline_version_sha256": "807eb15c3fa29b90df64756aecb4f87d270efcfc795fe2e99bae6d5d37d71cc4",
    "scope": "來源題版匹配；同版實景頁，非各語音／互動採用",
    "receipts": [
      {
        "receipt": {
          "question_id": "au-beach-lifeguard.rip-warning",
          "version_sha256": "3d53c6b6321f3402fb18fe2392b38b7acfe4a1156f56ceca812404d75536f818",
          "source_version": "807eb15c3fa29b90df64756aecb4f87d270efcfc795fe2e99bae6d5d37d71cc4",
          "locale": "zh-Hant",
          "status": "可採用",
          "comment": "",
          "updated_at": "2026-12-07T12:57:42.502Z"
        },
        "original_export_sha256": "063d7dd7b524e3a210939cba1ec30a0bc49c16df414a4bfe208ed97bc3292c18",
        "review_data_sha256": "a0126c474545cb7c117bfdd1c84b80f4f6165bb755df20b895713604b072212b",
        "review_data_path": "au-beach-realistic-v4-2026-12-04/data.json"
      },
      {
        "receipt": {
          "question_id": "au-beach-lifeguard.rip-warning",
          "version_sha256": "3d53c6b6321f3402fb18fe2392b38b7acfe4a1156f56ceca812404d75536f818",
          "source_version": "807eb15c3fa29b90df64756aecb4f87d270efcfc795fe2e99bae6d5d37d71cc4",
          "locale": "zh-Hans",
          "status": "可採用",
          "comment": "",
          "updated_at": "2026-12-07T12:58:27.268Z"
        },
        "original_export_sha256": "063d7dd7b524e3a210939cba1ec30a0bc49c16df414a4bfe208ed97bc3292c18",
        "review_data_sha256": "a0126c474545cb7c117bfdd1c84b80f4f6165bb755df20b895713604b072212b",
        "review_data_path": "au-beach-realistic-v4-2026-12-04/data.json"
      }
    ],
    "reviewed_question": {
      "id": "au-beach-lifeguard.rip-warning",
      "source_version": "807eb15c3fa29b90df64756aecb4f87d270efcfc795fe2e99bae6d5d37d71cc4",
      "context": {
        "zh-Hans": "救生员指着海中一处，正在警告危险。",
        "zh-Hant": "救生員指著海中一處，正在警告危險。"
      },
      "before": {
        "zh-Hans": "救生员指着海中一处，正在警告危险。",
        "zh-Hant": "救生員指著海中一處，正在警告危險。"
      },
      "choices": [
        {
          "id": "a",
          "zh-Hans": "那边有离岸流",
          "zh-Hant": "那邊有離岸流"
        },
        {
          "id": "jellyfish",
          "zh-Hans": "那边有水母",
          "zh-Hant": "那邊有水母"
        },
        {
          "id": "submerged-rocks",
          "zh-Hans": "那边有暗礁",
          "zh-Hant": "那邊有暗礁"
        }
      ],
      "correct": "a",
      "after_feedback": {
        "zh-Hans": "那边有离岸流。",
        "zh-Hant": "那邊有離岸流。"
      },
      "after_correct_case": null,
      "response": {
        "action_zh-Hant": "避開救生員指示的危險區",
        "spoken_en_AU": "Okay, thanks.",
        "zh-Hans": "好的，谢谢。",
        "zh-Hant": "好的，謝謝。"
      },
      "localized_action": {
        "zh-Hans": "避开救生员指示的危险区",
        "zh-Hant": "避開救生員指示的危險區"
      },
      "audio": [
        {
          "label": "p1 There’s a rip over there.",
          "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.rip-warning-p1.mp3",
          "sha256": "95fa4eaa1fc0b6a484cc1eedebb480201b6b00c47ae9ba5f50cef166fb66a412",
          "transcript_verified": "There’s a rip over there.",
          "url": "/media/95fa4eaa1fc0b6a484cc1eedebb480201b6b00c47ae9ba5f50cef166fb66a412"
        },
        {
          "label": "p2 There’s a rip current over there.",
          "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.rip-warning-p2.mp3",
          "sha256": "c6d21c65ecde28e35ad36f34692974a1e63a2ebef2f5a05ac3761497b7cde538",
          "transcript_verified": "There’s a rip current over there.",
          "url": "/media/c6d21c65ecde28e35ad36f34692974a1e63a2ebef2f5a05ac3761497b7cde538"
        },
        {
          "label": "p3_mix That area over there has a rip.",
          "path": "scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.rip-warning-p3.mp3",
          "sha256": "8f6091e71d348c51a45436670eedc5c30cab46e60828d5e0acc2af73928adc7d",
          "transcript_verified": "That area over there has a rip.",
          "url": "/media/8f6091e71d348c51a45436670eedc5c30cab46e60828d5e0acc2af73928adc7d"
        },
        {
          "label": "response",
          "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.rip-warning-response.mp3",
          "sha256": "827e259954ba9617138378048c0746932803b62373640f8fc9b449a0933bdbf3",
          "transcript_verified": "Okay, thanks.",
          "url": "/media/827e259954ba9617138378048c0746932803b62373640f8fc9b449a0933bdbf3"
        }
      ],
      "version_sha256": "3d53c6b6321f3402fb18fe2392b38b7acfe4a1156f56ceca812404d75536f818"
    }
  },
  {
    "question_id": "au-beach-lifeguard.help",
    "baseline_version_sha256": "62916e5d621173f91255da3ebdbabb887aad01a3f301387969a0978205fa9284",
    "scope": "來源題版匹配；同版實景頁，非各語音／互動採用",
    "receipts": [
      {
        "receipt": {
          "question_id": "au-beach-lifeguard.help",
          "version_sha256": "7867d84a4fe122c633137cfd1745cb83ac8cf209ff94ac46fc321fc24c0dff37",
          "source_version": "62916e5d621173f91255da3ebdbabb887aad01a3f301387969a0978205fa9284",
          "locale": "zh-Hant",
          "status": "可採用",
          "comment": "",
          "updated_at": "2026-12-07T12:57:51.219Z"
        },
        "original_export_sha256": "063d7dd7b524e3a210939cba1ec30a0bc49c16df414a4bfe208ed97bc3292c18",
        "review_data_sha256": "a0126c474545cb7c117bfdd1c84b80f4f6165bb755df20b895713604b072212b",
        "review_data_path": "au-beach-realistic-v4-2026-12-04/data.json"
      },
      {
        "receipt": {
          "question_id": "au-beach-lifeguard.help",
          "version_sha256": "7867d84a4fe122c633137cfd1745cb83ac8cf209ff94ac46fc321fc24c0dff37",
          "source_version": "62916e5d621173f91255da3ebdbabb887aad01a3f301387969a0978205fa9284",
          "locale": "zh-Hans",
          "status": "可採用",
          "comment": "",
          "updated_at": "2026-12-07T12:58:19.018Z"
        },
        "original_export_sha256": "063d7dd7b524e3a210939cba1ec30a0bc49c16df414a4bfe208ed97bc3292c18",
        "review_data_sha256": "a0126c474545cb7c117bfdd1c84b80f4f6165bb755df20b895713604b072212b",
        "review_data_path": "au-beach-realistic-v4-2026-12-04/data.json"
      }
    ],
    "reviewed_question": {
      "id": "au-beach-lifeguard.help",
      "source_version": "62916e5d621173f91255da3ebdbabb887aad01a3f301387969a0978205fa9284",
      "context": {
        "zh-Hans": "救生员正在说明万一需要救援的求救方式。",
        "zh-Hant": "救生員正在說明萬一需要救援的求救方式。"
      },
      "before": {
        "zh-Hans": "救生员正在说明万一需要救援的求救方式。",
        "zh-Hant": "救生員正在說明萬一需要救援的求救方式。"
      },
      "choices": [
        {
          "id": "a",
          "zh-Hans": "需要帮助时举手并呼救",
          "zh-Hant": "需要幫忙時舉手並呼救"
        },
        {
          "id": "raise-only",
          "zh-Hans": "需要帮助时举手但不要呼救",
          "zh-Hant": "需要幫忙時舉手但不要呼救"
        },
        {
          "id": "call-only",
          "zh-Hans": "需要帮助时呼救但不要举手",
          "zh-Hant": "需要幫忙時呼救但不要舉手"
        }
      ],
      "correct": "a",
      "after_feedback": {
        "zh-Hans": "需要帮助时举手并呼救。",
        "zh-Hant": "需要幫忙時舉手並呼救。"
      },
      "after_correct_case": null,
      "response": {
        "action_zh-Hant": "需要幫忙時舉手並呼救",
        "spoken_en_AU": "Okay.",
        "zh-Hans": "好的。",
        "zh-Hant": "好的。"
      },
      "localized_action": {
        "zh-Hans": "需要帮助时举手并呼救",
        "zh-Hant": "需要幫忙時舉手並呼救"
      },
      "audio": [
        {
          "label": "p1 If you need help, raise your arm and call out.",
          "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.help-p1.mp3",
          "sha256": "a61c7a116455c5a9fac2aaa82ed036910e7beca22aa45cefc672a8f337b2f8b1",
          "transcript_verified": "If you need help, raise your arm and call out.",
          "url": "/media/a61c7a116455c5a9fac2aaa82ed036910e7beca22aa45cefc672a8f337b2f8b1"
        },
        {
          "label": "p2 Raise your arm and call out if you need help.",
          "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.help-p2.mp3",
          "sha256": "c3eca072a5fa3e8b523a07934ea9cfe514495d0f54767ad44889e3e599499f0c",
          "transcript_verified": "Raise your arm and call out if you need help.",
          "url": "/media/c3eca072a5fa3e8b523a07934ea9cfe514495d0f54767ad44889e3e599499f0c"
        },
        {
          "label": "p3_mix If you need help, put your arm up and call out.",
          "path": "scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.help-p3.mp3",
          "sha256": "a5d26f1d9baa66b9c7b2be7e97022b87a58df6f7859954b86b1d1600e2c60e64",
          "transcript_verified": "If you need help, put your arm up and call out.",
          "url": "/media/a5d26f1d9baa66b9c7b2be7e97022b87a58df6f7859954b86b1d1600e2c60e64"
        },
        {
          "label": "response",
          "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.help-response.mp3",
          "sha256": "bbf850404ce4b87e7f839196538d77e55f676c6f29df29e481830424112f5624",
          "transcript_verified": "Okay.",
          "url": "/media/bbf850404ce4b87e7f839196538d77e55f676c6f29df29e481830424112f5624"
        }
      ],
      "version_sha256": "7867d84a4fe122c633137cfd1745cb83ac8cf209ff94ac46fc321fc24c0dff37"
    }
  },
  {
    "question_id": "au-beach-lifeguard.safety-signs",
    "baseline_version_sha256": "418333fc48eb95aec5d03ea6b3490d99554fba16d91fef610b7516c63949fdd3",
    "scope": "來源題版匹配；同版實景頁，非各語音／互動採用",
    "receipts": [
      {
        "receipt": {
          "question_id": "au-beach-lifeguard.safety-signs",
          "version_sha256": "034d6e591e773ad408ec48ddb2a38bfd4f4cb744b8188a83e2da8b230fef707b",
          "source_version": "418333fc48eb95aec5d03ea6b3490d99554fba16d91fef610b7516c63949fdd3",
          "locale": "zh-Hant",
          "status": "可採用",
          "comment": "",
          "updated_at": "2026-12-07T12:58:05.652Z"
        },
        "original_export_sha256": "063d7dd7b524e3a210939cba1ec30a0bc49c16df414a4bfe208ed97bc3292c18",
        "review_data_sha256": "a0126c474545cb7c117bfdd1c84b80f4f6165bb755df20b895713604b072212b",
        "review_data_path": "au-beach-realistic-v4-2026-12-04/data.json"
      },
      {
        "receipt": {
          "question_id": "au-beach-lifeguard.safety-signs",
          "version_sha256": "034d6e591e773ad408ec48ddb2a38bfd4f4cb744b8188a83e2da8b230fef707b",
          "source_version": "418333fc48eb95aec5d03ea6b3490d99554fba16d91fef610b7516c63949fdd3",
          "locale": "zh-Hans",
          "status": "可採用",
          "comment": "",
          "updated_at": "2026-12-07T12:58:10.285Z"
        },
        "original_export_sha256": "063d7dd7b524e3a210939cba1ec30a0bc49c16df414a4bfe208ed97bc3292c18",
        "review_data_sha256": "a0126c474545cb7c117bfdd1c84b80f4f6165bb755df20b895713604b072212b",
        "review_data_path": "au-beach-realistic-v4-2026-12-04/data.json"
      }
    ],
    "reviewed_question": {
      "id": "au-beach-lifeguard.safety-signs",
      "source_version": "418333fc48eb95aec5d03ea6b3490d99554fba16d91fef610b7516c63949fdd3",
      "context": {
        "zh-Hans": "你想下水，救生员提醒你先确认环境。",
        "zh-Hant": "你想下水，救生員提醒你先確認環境。"
      },
      "before": {
        "zh-Hans": "你想下水，救生员提醒你先确认环境。",
        "zh-Hant": "你想下水，救生員提醒你先確認環境。"
      },
      "choices": [
        {
          "id": "a",
          "zh-Hans": "下水前看安全标示",
          "zh-Hant": "下水前看安全標示"
        },
        {
          "id": "water-temperature",
          "zh-Hans": "下水前查看水温信息",
          "zh-Hant": "下水前查看水溫資訊"
        },
        {
          "id": "patrol-hours",
          "zh-Hans": "下水前查看救生员巡逻时间",
          "zh-Hant": "下水前查看救生員巡邏時間"
        }
      ],
      "correct": "a",
      "after_feedback": {
        "zh-Hans": "下水前看安全标示。",
        "zh-Hant": "下水前看安全標示。"
      },
      "after_correct_case": null,
      "response": {
        "action_zh-Hant": "入水前查看安全標示",
        "spoken_en_AU": "Okay, thanks.",
        "zh-Hans": "好的，谢谢。",
        "zh-Hant": "好的，謝謝。"
      },
      "localized_action": {
        "zh-Hans": "入水前查看安全标示",
        "zh-Hant": "入水前查看安全標示"
      },
      "audio": [
        {
          "label": "p1 Check the safety signs before you go in.",
          "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.safety-signs-p1.mp3",
          "sha256": "8a9926eaadc927aa884b8f057c8c3fd9e86673b453f374c1d6586edadcb4cda7",
          "transcript_verified": "Check the safety signs before you go in.",
          "url": "/media/8a9926eaadc927aa884b8f057c8c3fd9e86673b453f374c1d6586edadcb4cda7"
        },
        {
          "label": "p2 Please read the safety signs before entering the water.",
          "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.safety-signs-p2.mp3",
          "sha256": "1f1eb8bf36053212095f14844ce8dc9751072d23efbcb3656d7f5b70994d3927",
          "transcript_verified": "Please read the safety signs before entering the water.",
          "url": "/media/1f1eb8bf36053212095f14844ce8dc9751072d23efbcb3656d7f5b70994d3927"
        },
        {
          "label": "p3_mix Before you go in, check the beach safety signs.",
          "path": "scenes-au-travel-01/audio-v2/mix/au-beach-lifeguard.safety-signs-p3.mp3",
          "sha256": "7685a61d29fd83e3e4f2ac49a0915dbbf437e904dd11d3dc71d9015ce9d0a620",
          "transcript_verified": "Before you go in, check the beach safety signs.",
          "url": "/media/7685a61d29fd83e3e4f2ac49a0915dbbf437e904dd11d3dc71d9015ce9d0a620"
        },
        {
          "label": "response",
          "path": "scenes-au-travel-01/audio-v2/dry/au-beach-lifeguard.safety-signs-response.mp3",
          "sha256": "af1a9854b9f0b415c1c7f226266be4cc4a12239f7b4630af2d252f2ac5a25611",
          "transcript_verified": "Okay, thanks.",
          "url": "/media/af1a9854b9f0b415c1c7f226266be4cc4a12239f7b4630af2d252f2ac5a25611"
        }
      ],
      "version_sha256": "034d6e591e773ad408ec48ddb2a38bfd4f4cb744b8188a83e2da8b230fef707b"
    }
  }
]
```
