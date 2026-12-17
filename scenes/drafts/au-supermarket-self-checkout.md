# 超市自助結帳 — au-supermarket-self-checkout

**舊版固定來源，非可發布定稿。** 客群：澳洲旅遊；來源 `source-8766-snapshot.json` SHA-256 `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。下列原始欄位完整照錄，包含題前、問法、選項／回應及媒體引用，正選僅以來源可證資料為準；來源若未明示則不得推斷。題前和答後不可互換；視覺、語音、音床、權利、詞條及 App 時序均待核。後續決定高於本基底；逐題未對齊的新決定與待決問題必須合併後才能交付。

## au-supermarket-self-checkout.loyalty

```json
{
  "audio": [],
  "batch": "scenes-au-travel-01",
  "candidate_revision": {
    "derived_manifest_sha256": "63dac36c50d9080b1ddfc692fa6996f28a8174a3fa1743ccce52f13a22077e18",
    "interactive_data_sha256": "14256238081dd999dd57c5ab9baca987d4569b9e9b00579008618877eb38f865",
    "interactive_manifest_sha256": "e89fad064022fe92dc6001682daec3092502f697f11c7679cf327bc19fd2f12e",
    "interactive_version": "2045b6862bbc100d3ca4b430ed67df4e5d885f208c13ec4f950b1c3bbac87aa6",
    "source_version_sha256": "9cf950387dacb44bfd7da58fd2a349d5ef860a5dc91c36e6bc58009ee05e7c7b",
    "status": "未經使用者確認的審稿候選"
  },
  "context": {
    "zh-Hans": "你正在自助结账。",
    "zh-Hant": "你正在自助結帳。"
  },
  "disabled": false,
  "id": "au-supermarket-self-checkout.loyalty",
  "images": [
    {
      "alt": "虛構自助結帳機台：Scan your loyalty card or select Skip",
      "label": "第 1 版 zh-Hant（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/f2967984eec998434aee6a07a8c2484488e5c3e59c51065b8110ea0c293bd12e.svg",
      "sha256": "f2967984eec998434aee6a07a8c2484488e5c3e59c51065b8110ea0c293bd12e",
      "url": "/media/f2967984eec998434aee6a07a8c2484488e5c3e59c51065b8110ea0c293bd12e"
    },
    {
      "alt": "虚构自助结账机台：Scan your loyalty card or select Skip",
      "label": "第 1 版 zh-Hans（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/dc54725e34fbf483ec79ae3b20c29365649791be703edf95ac9381f55a4b3b39.svg",
      "sha256": "dc54725e34fbf483ec79ae3b20c29365649791be703edf95ac9381f55a4b3b39",
      "url": "/media/dc54725e34fbf483ec79ae3b20c29365649791be703edf95ac9381f55a4b3b39"
    },
    {
      "alt": "虛構自助結帳機台：Scan loyalty card / Skip",
      "label": "第 2 版 zh-Hant（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/a91c3a81ef7535e0f76b877a6f8a7a6912703c506f117a7c1f93b7dac80ddf14.svg",
      "sha256": "a91c3a81ef7535e0f76b877a6f8a7a6912703c506f117a7c1f93b7dac80ddf14",
      "url": "/media/a91c3a81ef7535e0f76b877a6f8a7a6912703c506f117a7c1f93b7dac80ddf14"
    },
    {
      "alt": "虚构自助结账机台：Scan loyalty card / Skip",
      "label": "第 2 版 zh-Hans（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/8883e454a6a03fe688cfa67bd022bcf480156f90e2752b03e1a76df88b58a2d0.svg",
      "sha256": "8883e454a6a03fe688cfa67bd022bcf480156f90e2752b03e1a76df88b58a2d0",
      "url": "/media/8883e454a6a03fe688cfa67bd022bcf480156f90e2752b03e1a76df88b58a2d0"
    },
    {
      "alt": "虛構自助結帳機台：Loyalty card: scan or skip",
      "label": "第 3 版 zh-Hant（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/d7ce9a9b72beb3952bc37701d4a8ed8493133e1ff5d091bf06b6f0e186284d55.svg",
      "sha256": "d7ce9a9b72beb3952bc37701d4a8ed8493133e1ff5d091bf06b6f0e186284d55",
      "url": "/media/d7ce9a9b72beb3952bc37701d4a8ed8493133e1ff5d091bf06b6f0e186284d55"
    },
    {
      "alt": "虚构自助结账机台：Loyalty card: scan or skip",
      "label": "第 3 版 zh-Hans（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/77c50172c4f790314ecc5b1a35ec7a9d5809ad33ed123bb573c6e20fd13ccc9b.svg",
      "sha256": "77c50172c4f790314ecc5b1a35ec7a9d5809ad33ed123bb573c6e20fd13ccc9b",
      "url": "/media/77c50172c4f790314ecc5b1a35ec7a9d5809ad33ed123bb573c6e20fd13ccc9b"
    }
  ],
  "review_text": {
    "after_correct_case": {
      "zh-Hans": "你有会员卡，想要使用。",
      "zh-Hant": "你有會員卡，想要使用。"
    },
    "after_feedback": {
      "zh-Hans": "扫描会员卡或跳过；想使用会员卡时可扫描。",
      "zh-Hant": "掃描會員卡或略過；想使用會員卡時可掃描。"
    },
    "atlas": {
      "candidates": [
        {
          "binding": "候選；正式綁定及地區圖片待核",
          "id": "point-card",
          "imageUrl": "https://img.nexflow.team/word-images/winter-checkout-2026-10/point-card-v1-966db51b2ea2.webp",
          "image_verdict": "未找到可核對本機圖片；日本外觀待查，CDN未讀取",
          "presentation_policy": "完成核對且答後展示",
          "word": "loyalty card"
        }
      ],
      "dependency": "候選未正式綁定；空列非證明缺詞，須圖鑑查重與產品確認",
      "learning": "zh-en",
      "presentation": "題前不展示含答案的詞條／圖片",
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505"
    },
    "before": {
      "zh-Hans": "你正在自助结账。",
      "zh-Hant": "你正在自助結帳。"
    },
    "choices": [
      {
        "id": "a",
        "zh-Hans": "扫描会员卡或跳过",
        "zh-Hant": "掃描會員卡或略過"
      },
      {
        "id": "b",
        "zh-Hans": "付款后扫描会员卡",
        "zh-Hant": "付款後掃描會員卡"
      },
      {
        "id": "c",
        "zh-Hans": "打印会员卡或跳过",
        "zh-Hant": "列印會員卡或略過"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-supermarket-self-checkout.loyalty",
    "kind": "screen",
    "localized_action_candidate": {
      "zh-Hans": "扫描会员卡",
      "zh-Hant": "掃描會員卡"
    },
    "meaning_zh-Hans": "扫描会员卡或跳过",
    "meaning_zh-Hant": "掃描會員卡或略過",
    "media": {
      "locale": "en-AU",
      "p1": null,
      "p2": null,
      "p3": null,
      "p3_processing": "不適用：畫面題無口語問句",
      "response": null,
      "screen_ids": [
        "au-supermarket-self-checkout.loyalty.screen1",
        "au-supermarket-self-checkout.loyalty.screen2",
        "au-supermarket-self-checkout.loyalty.screen3"
      ],
      "screen_variants": "同題三版，同狀態及穩定 choice ID，各有繁簡審稿靜態圖；非可互動成品",
      "status": "靜態畫面候選已產生；無口語問句，App 互動與輔具待驗證",
      "visual": "visual-v4/manifest.json；繁簡各三版靜態審稿圖；待獨立複審",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede；帳號可用與澳洲口音需確認"
    },
    "native_review": "制度類及澳洲口音依需求待審",
    "phrasings": [
      "Scan your loyalty card or select Skip",
      "Scan loyalty card / Skip",
      "Loyalty card: scan or skip"
    ],
    "question_prompt": {
      "zh-Hans": "机器画面的意思是什么？",
      "zh-Hant": "機台畫面的意思是什麼？"
    },
    "response": {
      "action_zh-Hant": "掃描會員卡",
      "spoken_en_AU": null,
      "zh-Hans": null,
      "zh-Hant": null
    },
    "review": "未進行",
    "screen_presentation_contract": {
      "after": "正確與錯誤回饋及各題模擬狀態轉移待另繪／實作，不等同已驗收。",
      "before": "繁簡題前與機台英文須同屏或連續清楚呈現；不可提前顯示解釋或正答。",
      "privacy": "correct_choice_id_internal 僅供內部判分，不可題前顯示。",
      "response": "依 locale 載入對應素材；圖內 App 區僅供審稿。實際以原生可及選項及對應穩定 ID 判分，避免圖中文字選項與原生選項重複。三道理解題明確詢問機台畫面含義，答後再示例操作。"
    },
    "screen_review_correct_id": "a",
    "screen_review_feedback": {
      "zh-Hans": {
        "b": "注意画面是否提到付款之后。",
        "c": "注意画面要求对会员卡做什么。",
        "correct": "扫描会员卡或跳过；想使用会员卡时可扫描。"
      },
      "zh-Hant": {
        "b": "注意畫面是否提到付款之後。",
        "c": "注意畫面要求對會員卡做什麼。",
        "correct": "掃描會員卡或略過；想使用會員卡時可掃描。"
      }
    },
    "screen_review_interactive_version": "2045b6862bbc100d3ca4b430ed67df4e5d885f208c13ec4f950b1c3bbac87aa6",
    "screen_review_variants": [
      {
        "choices": {
          "a": "掃描會員卡或略過",
          "b": "付款後掃描會員卡",
          "c": "列印會員卡或略過"
        },
        "image_sha256": "f2967984eec998434aee6a07a8c2484488e5c3e59c51065b8110ea0c293bd12e",
        "locale": "zh-Hant",
        "position_to_stable_id": {
          "A": "a",
          "B": "b",
          "C": "c"
        },
        "prompt": "Scan your loyalty card or select Skip",
        "variant": 1
      },
      {
        "choices": {
          "a": "扫描会员卡或跳过",
          "b": "付款后扫描会员卡",
          "c": "打印会员卡或跳过"
        },
        "image_sha256": "dc54725e34fbf483ec79ae3b20c29365649791be703edf95ac9381f55a4b3b39",
        "locale": "zh-Hans",
        "position_to_stable_id": {
          "A": "a",
          "B": "b",
          "C": "c"
        },
        "prompt": "Scan your loyalty card or select Skip",
        "variant": 1
      },
      {
        "choices": {
          "a": "掃描會員卡或略過",
          "b": "付款後掃描會員卡",
          "c": "列印會員卡或略過"
        },
        "image_sha256": "a91c3a81ef7535e0f76b877a6f8a7a6912703c506f117a7c1f93b7dac80ddf14",
        "locale": "zh-Hant",
        "position_to_stable_id": {
          "A": "b",
          "B": "c",
          "C": "a"
        },
        "prompt": "Scan loyalty card / Skip",
        "variant": 2
      },
      {
        "choices": {
          "a": "扫描会员卡或跳过",
          "b": "付款后扫描会员卡",
          "c": "打印会员卡或跳过"
        },
        "image_sha256": "8883e454a6a03fe688cfa67bd022bcf480156f90e2752b03e1a76df88b58a2d0",
        "locale": "zh-Hans",
        "position_to_stable_id": {
          "A": "b",
          "B": "c",
          "C": "a"
        },
        "prompt": "Scan loyalty card / Skip",
        "variant": 2
      },
      {
        "choices": {
          "a": "掃描會員卡或略過",
          "b": "付款後掃描會員卡",
          "c": "列印會員卡或略過"
        },
        "image_sha256": "d7ce9a9b72beb3952bc37701d4a8ed8493133e1ff5d091bf06b6f0e186284d55",
        "locale": "zh-Hant",
        "position_to_stable_id": {
          "A": "c",
          "B": "a",
          "C": "b"
        },
        "prompt": "Loyalty card: scan or skip",
        "variant": 3
      },
      {
        "choices": {
          "a": "扫描会员卡或跳过",
          "b": "付款后扫描会员卡",
          "c": "打印会员卡或跳过"
        },
        "image_sha256": "77c50172c4f790314ecc5b1a35ec7a9d5809ad33ed123bb573c6e20fd13ccc9b",
        "locale": "zh-Hans",
        "position_to_stable_id": {
          "A": "c",
          "B": "a",
          "C": "b"
        },
        "prompt": "Loyalty card: scan or skip",
        "variant": 3
      }
    ],
    "screens": [
      {
        "asset": "visual-v4/loyalty-screen1-zh-Hant.svg",
        "asset_manifest_sha256": "af41247e9db62ed8ffb0ea7da2a4c5409c5830642879ffa03916b46ce034b974",
        "asset_status": "繁簡靜態審稿示意，待獨立複審",
        "hash": "b90fdf5dec2bfbc7d37e5d0ffdd9dd507bb3bd2e0122b5ab38ace4fcaa79f92b",
        "heading": "Scan your loyalty card or select Skip",
        "id": "au-supermarket-self-checkout.loyalty.screen1",
        "localized_assets": {
          "zh-Hans": {
            "asset": "visual-v4/loyalty-screen1-zh-Hans.svg",
            "hash": "f16278bd7f2018c62fbf34334b206259c6d98ca126f448c6de4a86937193cdda",
            "position_to_stable_choice_id": {
              "A": "a",
              "B": "b",
              "C": "c"
            }
          },
          "zh-Hant": {
            "asset": "visual-v4/loyalty-screen1-zh-Hant.svg",
            "hash": "b90fdf5dec2bfbc7d37e5d0ffdd9dd507bb3bd2e0122b5ab38ace4fcaa79f92b",
            "position_to_stable_choice_id": {
              "A": "a",
              "B": "b",
              "C": "c"
            }
          }
        },
        "machine_physical_controls": "另繪實體掃描器／裝袋區；選項是 App 的回應而非聲稱為真實機器按鈕",
        "position_to_stable_choice_id": {
          "A": "a",
          "B": "b",
          "C": "c"
        },
        "review_response_options": [
          {
            "choice_id": "a",
            "en": "Scan loyalty card or skip"
          },
          {
            "choice_id": "b",
            "en": "Scan loyalty card after payment"
          },
          {
            "choice_id": "c",
            "en": "Print loyalty card or skip"
          }
        ],
        "state": "虛構示意；答案後方可顯示操作結果"
      },
      {
        "asset": "visual-v4/loyalty-screen2-zh-Hant.svg",
        "asset_manifest_sha256": "af41247e9db62ed8ffb0ea7da2a4c5409c5830642879ffa03916b46ce034b974",
        "asset_status": "繁簡靜態審稿示意，待獨立複審",
        "hash": "785a46a146663803947cb64feacd0598303614ef59475684fc5e7bff7727d1fd",
        "heading": "Scan loyalty card / Skip",
        "id": "au-supermarket-self-checkout.loyalty.screen2",
        "localized_assets": {
          "zh-Hans": {
            "asset": "visual-v4/loyalty-screen2-zh-Hans.svg",
            "hash": "42e574533c0be1b8e4d9b36858692242e3253ede536da6dba03a484ee9fd3b80",
            "position_to_stable_choice_id": {
              "A": "b",
              "B": "c",
              "C": "a"
            }
          },
          "zh-Hant": {
            "asset": "visual-v4/loyalty-screen2-zh-Hant.svg",
            "hash": "785a46a146663803947cb64feacd0598303614ef59475684fc5e7bff7727d1fd",
            "position_to_stable_choice_id": {
              "A": "b",
              "B": "c",
              "C": "a"
            }
          }
        },
        "machine_physical_controls": "另繪實體掃描器／裝袋區；選項是 App 的回應而非聲稱為真實機器按鈕",
        "position_to_stable_choice_id": {
          "A": "b",
          "B": "c",
          "C": "a"
        },
        "review_response_options": [
          {
            "choice_id": "a",
            "en": "Scan loyalty card or skip"
          },
          {
            "choice_id": "b",
            "en": "Scan loyalty card after payment"
          },
          {
            "choice_id": "c",
            "en": "Print loyalty card or skip"
          }
        ],
        "state": "虛構示意；答案後方可顯示操作結果"
      },
      {
        "asset": "visual-v4/loyalty-screen3-zh-Hant.svg",
        "asset_manifest_sha256": "af41247e9db62ed8ffb0ea7da2a4c5409c5830642879ffa03916b46ce034b974",
        "asset_status": "繁簡靜態審稿示意，待獨立複審",
        "hash": "138ae18b80d2b53733a303210af13defe493bd97e6b13286c6045504516f2db7",
        "heading": "Loyalty card: scan or skip",
        "id": "au-supermarket-self-checkout.loyalty.screen3",
        "localized_assets": {
          "zh-Hans": {
            "asset": "visual-v4/loyalty-screen3-zh-Hans.svg",
            "hash": "c5e77f7134c82df7d597991c4f8a14436844ec8f885aa09a163a7cb95170a32f",
            "position_to_stable_choice_id": {
              "A": "c",
              "B": "a",
              "C": "b"
            }
          },
          "zh-Hant": {
            "asset": "visual-v4/loyalty-screen3-zh-Hant.svg",
            "hash": "138ae18b80d2b53733a303210af13defe493bd97e6b13286c6045504516f2db7",
            "position_to_stable_choice_id": {
              "A": "c",
              "B": "a",
              "C": "b"
            }
          }
        },
        "machine_physical_controls": "另繪實體掃描器／裝袋區；選項是 App 的回應而非聲稱為真實機器按鈕",
        "position_to_stable_choice_id": {
          "A": "c",
          "B": "a",
          "C": "b"
        },
        "review_response_options": [
          {
            "choice_id": "a",
            "en": "Scan loyalty card or skip"
          },
          {
            "choice_id": "b",
            "en": "Scan loyalty card after payment"
          },
          {
            "choice_id": "c",
            "en": "Print loyalty card or skip"
          }
        ],
        "state": "虛構示意；答案後方可顯示操作結果"
      }
    ],
    "speaker": "screen",
    "status": "文字初稿，待獨立審查",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_path": "scenes-au-travel-01/draft-v6.json",
  "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
  "version_sha256": "0a5fbcadb3085d813fad5878c639b0bd60dd31b08eee40e045f7333b7341c0ca"
}
```
## au-supermarket-self-checkout.bagging

```json
{
  "audio": [],
  "batch": "scenes-au-travel-01",
  "candidate_revision": {
    "derived_manifest_sha256": "63dac36c50d9080b1ddfc692fa6996f28a8174a3fa1743ccce52f13a22077e18",
    "interactive_data_sha256": "14256238081dd999dd57c5ab9baca987d4569b9e9b00579008618877eb38f865",
    "interactive_manifest_sha256": "e89fad064022fe92dc6001682daec3092502f697f11c7679cf327bc19fd2f12e",
    "interactive_version": "2045b6862bbc100d3ca4b430ed67df4e5d885f208c13ec4f950b1c3bbac87aa6",
    "source_version_sha256": "1796028c8621e60e25c32116bba3b3630ae763229667c766ea0a8baccf3ac93f",
    "status": "未經使用者確認的審稿候選"
  },
  "context": {
    "zh-Hans": "你正在自助结账。",
    "zh-Hant": "你正在自助結帳。"
  },
  "disabled": false,
  "id": "au-supermarket-self-checkout.bagging",
  "images": [
    {
      "alt": "虛構自助結帳機台：Place item in bagging area",
      "label": "第 1 版 zh-Hant（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/f0b01f14afe0aa17eb980e22bd5e3cfc2251614e52c3f95692f051ee34feb96e.svg",
      "sha256": "f0b01f14afe0aa17eb980e22bd5e3cfc2251614e52c3f95692f051ee34feb96e",
      "url": "/media/f0b01f14afe0aa17eb980e22bd5e3cfc2251614e52c3f95692f051ee34feb96e"
    },
    {
      "alt": "虚构自助结账机台：Place item in bagging area",
      "label": "第 1 版 zh-Hans（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/9a7b74c879d6a129351e481df5656e01e2e10c350fdbf5f2e3cd4b8d5f0db256.svg",
      "sha256": "9a7b74c879d6a129351e481df5656e01e2e10c350fdbf5f2e3cd4b8d5f0db256",
      "url": "/media/9a7b74c879d6a129351e481df5656e01e2e10c350fdbf5f2e3cd4b8d5f0db256"
    },
    {
      "alt": "虛構自助結帳機台：Put the item in the bagging area",
      "label": "第 2 版 zh-Hant（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/15a98bf82b83d774cedb7076cb022bb212a3645f2a409c025308a95e43115ac5.svg",
      "sha256": "15a98bf82b83d774cedb7076cb022bb212a3645f2a409c025308a95e43115ac5",
      "url": "/media/15a98bf82b83d774cedb7076cb022bb212a3645f2a409c025308a95e43115ac5"
    },
    {
      "alt": "虚构自助结账机台：Put the item in the bagging area",
      "label": "第 2 版 zh-Hans（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/55163a168801f430eebf7a1f98e669f1151870fda46021d84c003d24b02a75b1.svg",
      "sha256": "55163a168801f430eebf7a1f98e669f1151870fda46021d84c003d24b02a75b1",
      "url": "/media/55163a168801f430eebf7a1f98e669f1151870fda46021d84c003d24b02a75b1"
    },
    {
      "alt": "虛構自助結帳機台：Please place your item in the bagging area",
      "label": "第 3 版 zh-Hant（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/8e7bface149bad57212e546c21372e257bb5dcbba9cd70c904f24dea014d6fa6.svg",
      "sha256": "8e7bface149bad57212e546c21372e257bb5dcbba9cd70c904f24dea014d6fa6",
      "url": "/media/8e7bface149bad57212e546c21372e257bb5dcbba9cd70c904f24dea014d6fa6"
    },
    {
      "alt": "虚构自助结账机台：Please place your item in the bagging area",
      "label": "第 3 版 zh-Hans（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/a3e6436463cd5eb8434e589ba476c6d7122acd37243b48bd8ce884efef54a995.svg",
      "sha256": "a3e6436463cd5eb8434e589ba476c6d7122acd37243b48bd8ce884efef54a995",
      "url": "/media/a3e6436463cd5eb8434e589ba476c6d7122acd37243b48bd8ce884efef54a995"
    }
  ],
  "review_text": {
    "after_correct_case": {
      "zh-Hans": "你已扫描一件商品，画面提示下一步。",
      "zh-Hant": "你已掃描一件商品，畫面提示下一步。"
    },
    "after_feedback": {
      "zh-Hans": "把商品放到装袋区。",
      "zh-Hant": "把商品放到裝袋區。"
    },
    "atlas": {
      "candidates": [],
      "dependency": "候選未正式綁定；空列非證明缺詞，須圖鑑查重與產品確認",
      "learning": "zh-en",
      "presentation": "題前不展示含答案的詞條／圖片",
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505"
    },
    "before": {
      "zh-Hans": "你正在自助结账。",
      "zh-Hant": "你正在自助結帳。"
    },
    "choices": [
      {
        "id": "a",
        "zh-Hans": "把商品放到装袋区",
        "zh-Hant": "把商品放到裝袋區"
      },
      {
        "id": "b",
        "zh-Hans": "把商品放回货架",
        "zh-Hant": "把商品放回貨架"
      },
      {
        "id": "c",
        "zh-Hans": "直接离开",
        "zh-Hant": "直接離開"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-supermarket-self-checkout.bagging",
    "kind": "screen",
    "localized_action_candidate": {
      "zh-Hans": "放入装袋区",
      "zh-Hant": "放入裝袋區"
    },
    "meaning_zh-Hans": "把商品放到装袋区",
    "meaning_zh-Hant": "把商品放到裝袋區",
    "media": {
      "locale": "en-AU",
      "p1": null,
      "p2": null,
      "p3": null,
      "p3_processing": "不適用：畫面題無口語問句",
      "response": null,
      "screen_ids": [
        "au-supermarket-self-checkout.bagging.screen1",
        "au-supermarket-self-checkout.bagging.screen2",
        "au-supermarket-self-checkout.bagging.screen3"
      ],
      "screen_variants": "同題三版，同狀態及穩定 choice ID，各有繁簡審稿靜態圖；非可互動成品",
      "status": "靜態畫面候選已產生；無口語問句，App 互動與輔具待驗證",
      "visual": "visual-v4/manifest.json；繁簡各三版靜態審稿圖；待獨立複審",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede；帳號可用與澳洲口音需確認"
    },
    "native_review": "制度類及澳洲口音依需求待審",
    "phrasings": [
      "Place item in bagging area",
      "Put the item in the bagging area",
      "Please place your item in the bagging area"
    ],
    "response": {
      "action_zh-Hant": "放入裝袋區",
      "spoken_en_AU": null,
      "zh-Hans": null,
      "zh-Hant": null
    },
    "review": "未進行",
    "screen_presentation_contract": {
      "after": "正確與錯誤回饋及各題模擬狀態轉移待另繪／實作，不等同已驗收。",
      "before": "繁簡題前與機台英文須同屏或連續清楚呈現；不可提前顯示解釋或正答。",
      "privacy": "correct_choice_id_internal 僅供內部判分，不可題前顯示。",
      "response": "依 locale 載入對應素材；圖內 App 區僅供審稿。實際以原生可及選項及對應穩定 ID 判分，避免圖中文字選項與原生選項重複。三道理解題明確詢問機台畫面含義，答後再示例操作。"
    },
    "screen_review_correct_id": "a",
    "screen_review_feedback": {
      "zh-Hans": {
        "b": "注意画面指的是哪个区域。",
        "c": "再看画面要求如何处理商品。",
        "correct": "把商品放到装袋区。"
      },
      "zh-Hant": {
        "b": "注意畫面指的是哪個區域。",
        "c": "再看畫面要求如何處理商品。",
        "correct": "把商品放到裝袋區。"
      }
    },
    "screen_review_interactive_version": "2045b6862bbc100d3ca4b430ed67df4e5d885f208c13ec4f950b1c3bbac87aa6",
    "screen_review_variants": [
      {
        "choices": {
          "a": "把商品放到裝袋區",
          "b": "把商品放回貨架",
          "c": "直接離開"
        },
        "image_sha256": "f0b01f14afe0aa17eb980e22bd5e3cfc2251614e52c3f95692f051ee34feb96e",
        "locale": "zh-Hant",
        "position_to_stable_id": {
          "A": "b",
          "B": "c",
          "C": "a"
        },
        "prompt": "Place item in bagging area",
        "variant": 1
      },
      {
        "choices": {
          "a": "把商品放到装袋区",
          "b": "把商品放回货架",
          "c": "直接离开"
        },
        "image_sha256": "9a7b74c879d6a129351e481df5656e01e2e10c350fdbf5f2e3cd4b8d5f0db256",
        "locale": "zh-Hans",
        "position_to_stable_id": {
          "A": "b",
          "B": "c",
          "C": "a"
        },
        "prompt": "Place item in bagging area",
        "variant": 1
      },
      {
        "choices": {
          "a": "把商品放到裝袋區",
          "b": "把商品放回貨架",
          "c": "直接離開"
        },
        "image_sha256": "15a98bf82b83d774cedb7076cb022bb212a3645f2a409c025308a95e43115ac5",
        "locale": "zh-Hant",
        "position_to_stable_id": {
          "A": "c",
          "B": "a",
          "C": "b"
        },
        "prompt": "Put the item in the bagging area",
        "variant": 2
      },
      {
        "choices": {
          "a": "把商品放到装袋区",
          "b": "把商品放回货架",
          "c": "直接离开"
        },
        "image_sha256": "55163a168801f430eebf7a1f98e669f1151870fda46021d84c003d24b02a75b1",
        "locale": "zh-Hans",
        "position_to_stable_id": {
          "A": "c",
          "B": "a",
          "C": "b"
        },
        "prompt": "Put the item in the bagging area",
        "variant": 2
      },
      {
        "choices": {
          "a": "把商品放到裝袋區",
          "b": "把商品放回貨架",
          "c": "直接離開"
        },
        "image_sha256": "8e7bface149bad57212e546c21372e257bb5dcbba9cd70c904f24dea014d6fa6",
        "locale": "zh-Hant",
        "position_to_stable_id": {
          "A": "a",
          "B": "b",
          "C": "c"
        },
        "prompt": "Please place your item in the bagging area",
        "variant": 3
      },
      {
        "choices": {
          "a": "把商品放到装袋区",
          "b": "把商品放回货架",
          "c": "直接离开"
        },
        "image_sha256": "a3e6436463cd5eb8434e589ba476c6d7122acd37243b48bd8ce884efef54a995",
        "locale": "zh-Hans",
        "position_to_stable_id": {
          "A": "a",
          "B": "b",
          "C": "c"
        },
        "prompt": "Please place your item in the bagging area",
        "variant": 3
      }
    ],
    "screens": [
      {
        "asset": "visual-v4/bagging-screen1-zh-Hant.svg",
        "asset_manifest_sha256": "af41247e9db62ed8ffb0ea7da2a4c5409c5830642879ffa03916b46ce034b974",
        "asset_status": "繁簡靜態審稿示意，待獨立複審",
        "hash": "48640bd5aca729408ebec267cd413ea4affd4fb58823f33841f3e9a96a99229c",
        "heading": "Place item in bagging area",
        "id": "au-supermarket-self-checkout.bagging.screen1",
        "localized_assets": {
          "zh-Hans": {
            "asset": "visual-v4/bagging-screen1-zh-Hans.svg",
            "hash": "45bb37ceffde7818299f360ef126a124aa3c770b25eae75fe66fb1b2ccb5ea81",
            "position_to_stable_choice_id": {
              "A": "b",
              "B": "c",
              "C": "a"
            }
          },
          "zh-Hant": {
            "asset": "visual-v4/bagging-screen1-zh-Hant.svg",
            "hash": "48640bd5aca729408ebec267cd413ea4affd4fb58823f33841f3e9a96a99229c",
            "position_to_stable_choice_id": {
              "A": "b",
              "B": "c",
              "C": "a"
            }
          }
        },
        "machine_physical_controls": "另繪實體掃描器／裝袋區；選項是 App 的回應而非聲稱為真實機器按鈕",
        "position_to_stable_choice_id": {
          "A": "b",
          "B": "c",
          "C": "a"
        },
        "review_response_options": [
          {
            "choice_id": "a",
            "en": "Place item in bagging area"
          },
          {
            "choice_id": "b",
            "en": "Return item to shelf"
          },
          {
            "choice_id": "c",
            "en": "Leave"
          }
        ],
        "state": "虛構示意；答案後方可顯示操作結果"
      },
      {
        "asset": "visual-v4/bagging-screen2-zh-Hant.svg",
        "asset_manifest_sha256": "af41247e9db62ed8ffb0ea7da2a4c5409c5830642879ffa03916b46ce034b974",
        "asset_status": "繁簡靜態審稿示意，待獨立複審",
        "hash": "776ad6eda6071e8e8d4181c72198938e673c656e229a9a5a0477c908c2e6a17f",
        "heading": "Put the item in the bagging area",
        "id": "au-supermarket-self-checkout.bagging.screen2",
        "localized_assets": {
          "zh-Hans": {
            "asset": "visual-v4/bagging-screen2-zh-Hans.svg",
            "hash": "05901058c35faafddc92090ec374da81d141e7ba235e9e18d08087e3f2414016",
            "position_to_stable_choice_id": {
              "A": "c",
              "B": "a",
              "C": "b"
            }
          },
          "zh-Hant": {
            "asset": "visual-v4/bagging-screen2-zh-Hant.svg",
            "hash": "776ad6eda6071e8e8d4181c72198938e673c656e229a9a5a0477c908c2e6a17f",
            "position_to_stable_choice_id": {
              "A": "c",
              "B": "a",
              "C": "b"
            }
          }
        },
        "machine_physical_controls": "另繪實體掃描器／裝袋區；選項是 App 的回應而非聲稱為真實機器按鈕",
        "position_to_stable_choice_id": {
          "A": "c",
          "B": "a",
          "C": "b"
        },
        "review_response_options": [
          {
            "choice_id": "a",
            "en": "Place item in bagging area"
          },
          {
            "choice_id": "b",
            "en": "Return item to shelf"
          },
          {
            "choice_id": "c",
            "en": "Leave"
          }
        ],
        "state": "虛構示意；答案後方可顯示操作結果"
      },
      {
        "asset": "visual-v4/bagging-screen3-zh-Hant.svg",
        "asset_manifest_sha256": "af41247e9db62ed8ffb0ea7da2a4c5409c5830642879ffa03916b46ce034b974",
        "asset_status": "繁簡靜態審稿示意，待獨立複審",
        "hash": "3361879697c6b4408c21e504014376ccd506d1fee13d27fc5294fdb66648f084",
        "heading": "Please place your item in the bagging area",
        "id": "au-supermarket-self-checkout.bagging.screen3",
        "localized_assets": {
          "zh-Hans": {
            "asset": "visual-v4/bagging-screen3-zh-Hans.svg",
            "hash": "0aa98676e1734da7960090d8e99f109c4c56a1683b4f0ef18ad4c923079b7f35",
            "position_to_stable_choice_id": {
              "A": "a",
              "B": "b",
              "C": "c"
            }
          },
          "zh-Hant": {
            "asset": "visual-v4/bagging-screen3-zh-Hant.svg",
            "hash": "3361879697c6b4408c21e504014376ccd506d1fee13d27fc5294fdb66648f084",
            "position_to_stable_choice_id": {
              "A": "a",
              "B": "b",
              "C": "c"
            }
          }
        },
        "machine_physical_controls": "另繪實體掃描器／裝袋區；選項是 App 的回應而非聲稱為真實機器按鈕",
        "position_to_stable_choice_id": {
          "A": "a",
          "B": "b",
          "C": "c"
        },
        "review_response_options": [
          {
            "choice_id": "a",
            "en": "Place item in bagging area"
          },
          {
            "choice_id": "b",
            "en": "Return item to shelf"
          },
          {
            "choice_id": "c",
            "en": "Leave"
          }
        ],
        "state": "虛構示意；答案後方可顯示操作結果"
      }
    ],
    "speaker": "screen",
    "status": "文字初稿，待獨立審查",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_path": "scenes-au-travel-01/draft-v6.json",
  "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
  "version_sha256": "8a36ecc754e39740296483d91ef8d2ec71d2eb0984ca8880efec3045d0706c98"
}
```
## au-supermarket-self-checkout.unexpected

```json
{
  "audio": [],
  "batch": "scenes-au-travel-01",
  "candidate_revision": {
    "derived_manifest_sha256": "63dac36c50d9080b1ddfc692fa6996f28a8174a3fa1743ccce52f13a22077e18",
    "interactive_data_sha256": "14256238081dd999dd57c5ab9baca987d4569b9e9b00579008618877eb38f865",
    "interactive_manifest_sha256": "e89fad064022fe92dc6001682daec3092502f697f11c7679cf327bc19fd2f12e",
    "interactive_version": "2045b6862bbc100d3ca4b430ed67df4e5d885f208c13ec4f950b1c3bbac87aa6",
    "source_version_sha256": "d375d4c621c28e6637fe6713f1bafa3879e6659268bfa1876f6bc530f1dfd5ac",
    "status": "未經使用者確認的審稿候選"
  },
  "context": {
    "zh-Hans": "你正在自助结账。",
    "zh-Hant": "你正在自助結帳。"
  },
  "disabled": false,
  "id": "au-supermarket-self-checkout.unexpected",
  "images": [
    {
      "alt": "虛構自助結帳機台：Unexpected item in bagging area. Please wait for assistance.",
      "label": "第 1 版 zh-Hant（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/7d99142553d22efabcfd13f5f2554c5f7922ad1f4de159427efd891cdd9b6455.svg",
      "sha256": "7d99142553d22efabcfd13f5f2554c5f7922ad1f4de159427efd891cdd9b6455",
      "url": "/media/7d99142553d22efabcfd13f5f2554c5f7922ad1f4de159427efd891cdd9b6455"
    },
    {
      "alt": "虚构自助结账机台：Unexpected item in bagging area. Please wait for assistance.",
      "label": "第 1 版 zh-Hans（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/56d375db6f317c16f1240463dfb19a1b428f041991098e4439b32b8886f315ef.svg",
      "sha256": "56d375db6f317c16f1240463dfb19a1b428f041991098e4439b32b8886f315ef",
      "url": "/media/56d375db6f317c16f1240463dfb19a1b428f041991098e4439b32b8886f315ef"
    },
    {
      "alt": "虛構自助結帳機台：Unexpected item. Please wait for a team member.",
      "label": "第 2 版 zh-Hant（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/29ad59b82b49ab86a3e79db701a1d8dc988bb52f835cce96ef9f39448a812216.svg",
      "sha256": "29ad59b82b49ab86a3e79db701a1d8dc988bb52f835cce96ef9f39448a812216",
      "url": "/media/29ad59b82b49ab86a3e79db701a1d8dc988bb52f835cce96ef9f39448a812216"
    },
    {
      "alt": "虚构自助结账机台：Unexpected item. Please wait for a team member.",
      "label": "第 2 版 zh-Hans（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/9b0f3329a192d78e716091da01320ff610af02808f6819512d893f837dc81071.svg",
      "sha256": "9b0f3329a192d78e716091da01320ff610af02808f6819512d893f837dc81071",
      "url": "/media/9b0f3329a192d78e716091da01320ff610af02808f6819512d893f837dc81071"
    },
    {
      "alt": "虛構自助結帳機台：Please wait for staff: unexpected item in bagging area.",
      "label": "第 3 版 zh-Hant（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/52849dbf75869412138c4d61b6887445d3fec7d50bc546c420134af135b3148c.svg",
      "sha256": "52849dbf75869412138c4d61b6887445d3fec7d50bc546c420134af135b3148c",
      "url": "/media/52849dbf75869412138c4d61b6887445d3fec7d50bc546c420134af135b3148c"
    },
    {
      "alt": "虚构自助结账机台：Please wait for staff: unexpected item in bagging area.",
      "label": "第 3 版 zh-Hans（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/6283f8c058cbf99b907fb992a331fa15208f901c2919500f2662abc73e5106d1.svg",
      "sha256": "6283f8c058cbf99b907fb992a331fa15208f901c2919500f2662abc73e5106d1",
      "url": "/media/6283f8c058cbf99b907fb992a331fa15208f901c2919500f2662abc73e5106d1"
    }
  ],
  "review_text": {
    "after_correct_case": {
      "zh-Hans": "机器暂停，店员就在旁边。",
      "zh-Hant": "機器暫停，店員就在旁邊。"
    },
    "after_feedback": {
      "zh-Hans": "等待店员协助。",
      "zh-Hant": "等待店員協助。"
    },
    "atlas": {
      "candidates": [],
      "dependency": "候選未正式綁定；空列非證明缺詞，須圖鑑查重與產品確認",
      "learning": "zh-en",
      "presentation": "題前不展示含答案的詞條／圖片",
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505"
    },
    "before": {
      "zh-Hans": "你正在自助结账。",
      "zh-Hant": "你正在自助結帳。"
    },
    "choices": [
      {
        "id": "a",
        "zh-Hans": "等待店员协助",
        "zh-Hant": "等待店員協助"
      },
      {
        "id": "b",
        "zh-Hans": "自行取消所有商品",
        "zh-Hant": "自行取消所有商品"
      },
      {
        "id": "c",
        "zh-Hans": "直接付款离开",
        "zh-Hant": "直接付款離開"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-supermarket-self-checkout.unexpected",
    "kind": "screen",
    "localized_action_candidate": {
      "zh-Hans": "等待店员处理",
      "zh-Hant": "等待店員處理"
    },
    "meaning_zh-Hans": "等待店员协助",
    "meaning_zh-Hant": "等待店員協助",
    "media": {
      "locale": "en-AU",
      "p1": null,
      "p2": null,
      "p3": null,
      "p3_processing": "不適用：畫面題無口語問句",
      "response": null,
      "screen_ids": [
        "au-supermarket-self-checkout.unexpected.screen1",
        "au-supermarket-self-checkout.unexpected.screen2",
        "au-supermarket-self-checkout.unexpected.screen3"
      ],
      "screen_variants": "同題三版，同狀態及穩定 choice ID，各有繁簡審稿靜態圖；非可互動成品",
      "status": "靜態畫面候選已產生；無口語問句，App 互動與輔具待驗證",
      "visual": "visual-v4/manifest.json；繁簡各三版靜態審稿圖；待獨立複審",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede；帳號可用與澳洲口音需確認"
    },
    "native_review": "制度類及澳洲口音依需求待審",
    "phrasings": [
      "Unexpected item in bagging area. Please wait for assistance.",
      "Unexpected item. Please wait for a team member.",
      "Please wait for staff: unexpected item in bagging area."
    ],
    "response": {
      "action_zh-Hant": "等待店員處理",
      "spoken_en_AU": null,
      "zh-Hans": null,
      "zh-Hant": null
    },
    "review": "未進行",
    "screen_presentation_contract": {
      "after": "正確與錯誤回饋及各題模擬狀態轉移待另繪／實作，不等同已驗收。",
      "before": "繁簡題前與機台英文須同屏或連續清楚呈現；不可提前顯示解釋或正答。",
      "privacy": "correct_choice_id_internal 僅供內部判分，不可題前顯示。",
      "response": "依 locale 載入對應素材；圖內 App 區僅供審稿。實際以原生可及選項及對應穩定 ID 判分，避免圖中文字選項與原生選項重複。三道理解題明確詢問機台畫面含義，答後再示例操作。"
    },
    "screen_review_correct_id": "a",
    "screen_review_feedback": {
      "zh-Hans": {
        "b": "注意画面要求你先做什么。",
        "c": "注意画面要求你先做什么。",
        "correct": "等待店员协助。"
      },
      "zh-Hant": {
        "b": "注意畫面要求你先做什麼。",
        "c": "注意畫面要求你先做什麼。",
        "correct": "等待店員協助。"
      }
    },
    "screen_review_interactive_version": "2045b6862bbc100d3ca4b430ed67df4e5d885f208c13ec4f950b1c3bbac87aa6",
    "screen_review_variants": [
      {
        "choices": {
          "a": "等待店員協助",
          "b": "自行取消所有商品",
          "c": "直接付款離開"
        },
        "image_sha256": "7d99142553d22efabcfd13f5f2554c5f7922ad1f4de159427efd891cdd9b6455",
        "locale": "zh-Hant",
        "position_to_stable_id": {
          "A": "c",
          "B": "a",
          "C": "b"
        },
        "prompt": "Unexpected item in bagging area. Please wait for assistance.",
        "variant": 1
      },
      {
        "choices": {
          "a": "等待店员协助",
          "b": "自行取消所有商品",
          "c": "直接付款离开"
        },
        "image_sha256": "56d375db6f317c16f1240463dfb19a1b428f041991098e4439b32b8886f315ef",
        "locale": "zh-Hans",
        "position_to_stable_id": {
          "A": "c",
          "B": "a",
          "C": "b"
        },
        "prompt": "Unexpected item in bagging area. Please wait for assistance.",
        "variant": 1
      },
      {
        "choices": {
          "a": "等待店員協助",
          "b": "自行取消所有商品",
          "c": "直接付款離開"
        },
        "image_sha256": "29ad59b82b49ab86a3e79db701a1d8dc988bb52f835cce96ef9f39448a812216",
        "locale": "zh-Hant",
        "position_to_stable_id": {
          "A": "a",
          "B": "b",
          "C": "c"
        },
        "prompt": "Unexpected item. Please wait for a team member.",
        "variant": 2
      },
      {
        "choices": {
          "a": "等待店员协助",
          "b": "自行取消所有商品",
          "c": "直接付款离开"
        },
        "image_sha256": "9b0f3329a192d78e716091da01320ff610af02808f6819512d893f837dc81071",
        "locale": "zh-Hans",
        "position_to_stable_id": {
          "A": "a",
          "B": "b",
          "C": "c"
        },
        "prompt": "Unexpected item. Please wait for a team member.",
        "variant": 2
      },
      {
        "choices": {
          "a": "等待店員協助",
          "b": "自行取消所有商品",
          "c": "直接付款離開"
        },
        "image_sha256": "52849dbf75869412138c4d61b6887445d3fec7d50bc546c420134af135b3148c",
        "locale": "zh-Hant",
        "position_to_stable_id": {
          "A": "b",
          "B": "c",
          "C": "a"
        },
        "prompt": "Please wait for staff: unexpected item in bagging area.",
        "variant": 3
      },
      {
        "choices": {
          "a": "等待店员协助",
          "b": "自行取消所有商品",
          "c": "直接付款离开"
        },
        "image_sha256": "6283f8c058cbf99b907fb992a331fa15208f901c2919500f2662abc73e5106d1",
        "locale": "zh-Hans",
        "position_to_stable_id": {
          "A": "b",
          "B": "c",
          "C": "a"
        },
        "prompt": "Please wait for staff: unexpected item in bagging area.",
        "variant": 3
      }
    ],
    "screens": [
      {
        "asset": "visual-v4/unexpected-screen1-zh-Hant.svg",
        "asset_manifest_sha256": "af41247e9db62ed8ffb0ea7da2a4c5409c5830642879ffa03916b46ce034b974",
        "asset_status": "繁簡靜態審稿示意，待獨立複審",
        "hash": "965281ce505f643aed4d00d350f09f5911f51fafe1d452c89a84fa6bb3756b42",
        "heading": "Unexpected item in bagging area. Please wait for assistance.",
        "id": "au-supermarket-self-checkout.unexpected.screen1",
        "localized_assets": {
          "zh-Hans": {
            "asset": "visual-v4/unexpected-screen1-zh-Hans.svg",
            "hash": "420f4b6c3ad88d5964bbe0976aba1b58aac48a1e89441450f126b1151647300d",
            "position_to_stable_choice_id": {
              "A": "c",
              "B": "a",
              "C": "b"
            }
          },
          "zh-Hant": {
            "asset": "visual-v4/unexpected-screen1-zh-Hant.svg",
            "hash": "965281ce505f643aed4d00d350f09f5911f51fafe1d452c89a84fa6bb3756b42",
            "position_to_stable_choice_id": {
              "A": "c",
              "B": "a",
              "C": "b"
            }
          }
        },
        "machine_physical_controls": "另繪實體掃描器／裝袋區；選項是 App 的回應而非聲稱為真實機器按鈕",
        "position_to_stable_choice_id": {
          "A": "c",
          "B": "a",
          "C": "b"
        },
        "review_response_options": [
          {
            "choice_id": "a",
            "en": "Wait for assistance"
          },
          {
            "choice_id": "b",
            "en": "Cancel all items"
          },
          {
            "choice_id": "c",
            "en": "Leave"
          }
        ],
        "state": "虛構示意；答案後方可顯示操作結果"
      },
      {
        "asset": "visual-v4/unexpected-screen2-zh-Hant.svg",
        "asset_manifest_sha256": "af41247e9db62ed8ffb0ea7da2a4c5409c5830642879ffa03916b46ce034b974",
        "asset_status": "繁簡靜態審稿示意，待獨立複審",
        "hash": "491d03161ed681fc1e62f4612481b595bdbd404c4640055bbba97e59e0c6902d",
        "heading": "Unexpected item. Please wait for a team member.",
        "id": "au-supermarket-self-checkout.unexpected.screen2",
        "localized_assets": {
          "zh-Hans": {
            "asset": "visual-v4/unexpected-screen2-zh-Hans.svg",
            "hash": "83f53a3fdb69f7d6cb75ba3acf400bea5eef40fa020fb46a9de5518aa62eaffb",
            "position_to_stable_choice_id": {
              "A": "a",
              "B": "b",
              "C": "c"
            }
          },
          "zh-Hant": {
            "asset": "visual-v4/unexpected-screen2-zh-Hant.svg",
            "hash": "491d03161ed681fc1e62f4612481b595bdbd404c4640055bbba97e59e0c6902d",
            "position_to_stable_choice_id": {
              "A": "a",
              "B": "b",
              "C": "c"
            }
          }
        },
        "machine_physical_controls": "另繪實體掃描器／裝袋區；選項是 App 的回應而非聲稱為真實機器按鈕",
        "position_to_stable_choice_id": {
          "A": "a",
          "B": "b",
          "C": "c"
        },
        "review_response_options": [
          {
            "choice_id": "a",
            "en": "Wait for assistance"
          },
          {
            "choice_id": "b",
            "en": "Cancel all items"
          },
          {
            "choice_id": "c",
            "en": "Leave"
          }
        ],
        "state": "虛構示意；答案後方可顯示操作結果"
      },
      {
        "asset": "visual-v4/unexpected-screen3-zh-Hant.svg",
        "asset_manifest_sha256": "af41247e9db62ed8ffb0ea7da2a4c5409c5830642879ffa03916b46ce034b974",
        "asset_status": "繁簡靜態審稿示意，待獨立複審",
        "hash": "ca85c6f9b5b53b5c7e059d8054b33cea8dc9d5c5a8b0fb7dfa24eee161667ae0",
        "heading": "Please wait for staff: unexpected item in bagging area.",
        "id": "au-supermarket-self-checkout.unexpected.screen3",
        "localized_assets": {
          "zh-Hans": {
            "asset": "visual-v4/unexpected-screen3-zh-Hans.svg",
            "hash": "e326297324e866a4c797497216249040580192da3990c8490d9b19a0910fbd45",
            "position_to_stable_choice_id": {
              "A": "b",
              "B": "c",
              "C": "a"
            }
          },
          "zh-Hant": {
            "asset": "visual-v4/unexpected-screen3-zh-Hant.svg",
            "hash": "ca85c6f9b5b53b5c7e059d8054b33cea8dc9d5c5a8b0fb7dfa24eee161667ae0",
            "position_to_stable_choice_id": {
              "A": "b",
              "B": "c",
              "C": "a"
            }
          }
        },
        "machine_physical_controls": "另繪實體掃描器／裝袋區；選項是 App 的回應而非聲稱為真實機器按鈕",
        "position_to_stable_choice_id": {
          "A": "b",
          "B": "c",
          "C": "a"
        },
        "review_response_options": [
          {
            "choice_id": "a",
            "en": "Wait for assistance"
          },
          {
            "choice_id": "b",
            "en": "Cancel all items"
          },
          {
            "choice_id": "c",
            "en": "Leave"
          }
        ],
        "state": "虛構示意；答案後方可顯示操作結果"
      }
    ],
    "speaker": "screen",
    "status": "文字初稿，待獨立審查",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_path": "scenes-au-travel-01/draft-v6.json",
  "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
  "version_sha256": "2d264be0c6a3415cf8b0a77850d5821a494f9a0beb694c5be1c5bec5c7b89c68"
}
```
## au-supermarket-self-checkout.bags

```json
{
  "audio": [],
  "batch": "scenes-au-travel-01",
  "candidate_revision": {
    "derived_manifest_sha256": "63dac36c50d9080b1ddfc692fa6996f28a8174a3fa1743ccce52f13a22077e18",
    "interactive_data_sha256": "14256238081dd999dd57c5ab9baca987d4569b9e9b00579008618877eb38f865",
    "interactive_manifest_sha256": "e89fad064022fe92dc6001682daec3092502f697f11c7679cf327bc19fd2f12e",
    "interactive_version": "2045b6862bbc100d3ca4b430ed67df4e5d885f208c13ec4f950b1c3bbac87aa6",
    "source_version_sha256": "e13840ecbcb5ea9a195c41072d5a96b4700227f28fef5ac503d3978241e14509",
    "status": "未經使用者確認的審稿候選"
  },
  "context": {
    "zh-Hans": "你正在自助结账。",
    "zh-Hant": "你正在自助結帳。"
  },
  "disabled": false,
  "id": "au-supermarket-self-checkout.bags",
  "images": [
    {
      "alt": "虛構自助結帳機台：How many bags did you use?",
      "label": "第 1 版 zh-Hant（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/98fb3f0de0ddb5f0259acca39008e9269e1ebf81e143e7136a264090d11c855a.svg",
      "sha256": "98fb3f0de0ddb5f0259acca39008e9269e1ebf81e143e7136a264090d11c855a",
      "url": "/media/98fb3f0de0ddb5f0259acca39008e9269e1ebf81e143e7136a264090d11c855a"
    },
    {
      "alt": "虚构自助结账机台：How many bags did you use?",
      "label": "第 1 版 zh-Hans（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/e1de65c3ae142158d7e8d414c8df650913bf69ac6c608853da4fa77fb74f65fe.svg",
      "sha256": "e1de65c3ae142158d7e8d414c8df650913bf69ac6c608853da4fa77fb74f65fe",
      "url": "/media/e1de65c3ae142158d7e8d414c8df650913bf69ac6c608853da4fa77fb74f65fe"
    },
    {
      "alt": "虛構自助結帳機台：Select number of bags used",
      "label": "第 2 版 zh-Hant（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/fafc53d03a607c8824942dc5391dac2b1f3873aa45b25d62cbd5ce6b80b039b4.svg",
      "sha256": "fafc53d03a607c8824942dc5391dac2b1f3873aa45b25d62cbd5ce6b80b039b4",
      "url": "/media/fafc53d03a607c8824942dc5391dac2b1f3873aa45b25d62cbd5ce6b80b039b4"
    },
    {
      "alt": "虚构自助结账机台：Select number of bags used",
      "label": "第 2 版 zh-Hans（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/ede5c4fcfcb3a13932dbcc03a229118a578d50d04ea97516b817170b7bebbdb1.svg",
      "sha256": "ede5c4fcfcb3a13932dbcc03a229118a578d50d04ea97516b817170b7bebbdb1",
      "url": "/media/ede5c4fcfcb3a13932dbcc03a229118a578d50d04ea97516b817170b7bebbdb1"
    },
    {
      "alt": "虛構自助結帳機台：Bags used: select quantity",
      "label": "第 3 版 zh-Hant（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/8218cf08a90e03dc67f61e2bc932ca3d40f47da0b8d1e019627fe484fb59dd8c.svg",
      "sha256": "8218cf08a90e03dc67f61e2bc932ca3d40f47da0b8d1e019627fe484fb59dd8c",
      "url": "/media/8218cf08a90e03dc67f61e2bc932ca3d40f47da0b8d1e019627fe484fb59dd8c"
    },
    {
      "alt": "虚构自助结账机台：Bags used: select quantity",
      "label": "第 3 版 zh-Hans（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/254b57ee66ef8da7ed3b0a8dfe31fbedc26f9a6f8c70856a39c5f3a16f0eabaa.svg",
      "sha256": "254b57ee66ef8da7ed3b0a8dfe31fbedc26f9a6f8c70856a39c5f3a16f0eabaa",
      "url": "/media/254b57ee66ef8da7ed3b0a8dfe31fbedc26f9a6f8c70856a39c5f3a16f0eabaa"
    }
  ],
  "review_text": {
    "after_correct_case": {
      "zh-Hans": "你正在自助结账。",
      "zh-Hant": "你正在自助結帳。"
    },
    "after_feedback": {
      "zh-Hans": "画面询问已使用的袋子数量；例如本次没有使用袋子，可以选 0。",
      "zh-Hant": "畫面詢問已使用的袋子數量；例如本次沒有使用袋子，可以選 0。"
    },
    "atlas": {
      "candidates": [],
      "dependency": "候選未正式綁定；空列非證明缺詞，須圖鑑查重與產品確認",
      "learning": "zh-en",
      "presentation": "題前不展示含答案的詞條／圖片",
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505"
    },
    "before": {
      "zh-Hans": "你正在自助结账。",
      "zh-Hant": "你正在自助結帳。"
    },
    "choices": [
      {
        "id": "a",
        "zh-Hans": "选择已使用的袋子数量",
        "zh-Hant": "選擇已使用的袋子數量"
      },
      {
        "id": "b",
        "zh-Hans": "选择要购买的商品数量",
        "zh-Hant": "選擇要購買的商品數量"
      },
      {
        "id": "c",
        "zh-Hans": "选择每个袋子的价格",
        "zh-Hant": "選擇每個袋子的價格"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-supermarket-self-checkout.bags",
    "kind": "screen",
    "localized_action_candidate": {
      "zh-Hans": "答后示例：若没有使用袋子，选择 0 个袋子",
      "zh-Hant": "答後示例：若沒有使用袋子，選擇 0 個袋子"
    },
    "meaning_zh-Hans": "选择已使用的袋子数量",
    "meaning_zh-Hant": "選擇已使用的袋子數量",
    "media": {
      "locale": "en-AU",
      "p1": null,
      "p2": null,
      "p3": null,
      "p3_processing": "不適用：畫面題無口語問句",
      "response": null,
      "screen_ids": [
        "au-supermarket-self-checkout.bags.screen1",
        "au-supermarket-self-checkout.bags.screen2",
        "au-supermarket-self-checkout.bags.screen3"
      ],
      "screen_variants": "同題三版，同狀態及穩定 choice ID，各有繁簡審稿靜態圖；非可互動成品",
      "status": "靜態畫面候選已產生；無口語問句，App 互動與輔具待驗證",
      "visual": "visual-v4/manifest.json；繁簡各三版靜態審稿圖；待獨立複審",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede；帳號可用與澳洲口音需確認"
    },
    "native_review": "制度類及澳洲口音依需求待審",
    "phrasings": [
      "How many bags did you use?",
      "Select number of bags used",
      "Bags used: select quantity"
    ],
    "question_prompt": {
      "zh-Hans": "机器画面的意思是什么？",
      "zh-Hant": "機台畫面的意思是什麼？"
    },
    "response": {
      "action_zh-Hant": "答後示例：若沒有使用袋子，選擇 0 個袋子",
      "spoken_en_AU": null,
      "zh-Hans": null,
      "zh-Hant": null
    },
    "review": "未進行",
    "screen_presentation_contract": {
      "after": "正確與錯誤回饋及各題模擬狀態轉移待另繪／實作，不等同已驗收。",
      "before": "繁簡題前與機台英文須同屏或連續清楚呈現；不可提前顯示解釋或正答。",
      "privacy": "correct_choice_id_internal 僅供內部判分，不可題前顯示。",
      "response": "依 locale 載入對應素材；圖內 App 區僅供審稿。實際以原生可及選項及對應穩定 ID 判分，避免圖中文字選項與原生選項重複。三道理解題明確詢問機台畫面含義，答後再示例操作。"
    },
    "screen_review_correct_id": "a",
    "screen_review_feedback": {
      "zh-Hans": {
        "b": "注意画面询问的是哪一种数量。",
        "c": "注意画面是在问数量还是价格。",
        "correct": "画面询问已使用的袋子数量；例如本次没有使用袋子，可以选 0。"
      },
      "zh-Hant": {
        "b": "注意畫面詢問的是哪一種數量。",
        "c": "注意畫面是在問數量還是價格。",
        "correct": "畫面詢問已使用的袋子數量；例如本次沒有使用袋子，可以選 0。"
      }
    },
    "screen_review_interactive_version": "2045b6862bbc100d3ca4b430ed67df4e5d885f208c13ec4f950b1c3bbac87aa6",
    "screen_review_variants": [
      {
        "choices": {
          "a": "選擇已使用的袋子數量",
          "b": "選擇要購買的商品數量",
          "c": "選擇每個袋子的價格"
        },
        "image_sha256": "98fb3f0de0ddb5f0259acca39008e9269e1ebf81e143e7136a264090d11c855a",
        "locale": "zh-Hant",
        "position_to_stable_id": {
          "A": "a",
          "B": "b",
          "C": "c"
        },
        "prompt": "How many bags did you use?",
        "variant": 1
      },
      {
        "choices": {
          "a": "选择已使用的袋子数量",
          "b": "选择要购买的商品数量",
          "c": "选择每个袋子的价格"
        },
        "image_sha256": "e1de65c3ae142158d7e8d414c8df650913bf69ac6c608853da4fa77fb74f65fe",
        "locale": "zh-Hans",
        "position_to_stable_id": {
          "A": "a",
          "B": "b",
          "C": "c"
        },
        "prompt": "How many bags did you use?",
        "variant": 1
      },
      {
        "choices": {
          "a": "選擇已使用的袋子數量",
          "b": "選擇要購買的商品數量",
          "c": "選擇每個袋子的價格"
        },
        "image_sha256": "fafc53d03a607c8824942dc5391dac2b1f3873aa45b25d62cbd5ce6b80b039b4",
        "locale": "zh-Hant",
        "position_to_stable_id": {
          "A": "b",
          "B": "c",
          "C": "a"
        },
        "prompt": "Select number of bags used",
        "variant": 2
      },
      {
        "choices": {
          "a": "选择已使用的袋子数量",
          "b": "选择要购买的商品数量",
          "c": "选择每个袋子的价格"
        },
        "image_sha256": "ede5c4fcfcb3a13932dbcc03a229118a578d50d04ea97516b817170b7bebbdb1",
        "locale": "zh-Hans",
        "position_to_stable_id": {
          "A": "b",
          "B": "c",
          "C": "a"
        },
        "prompt": "Select number of bags used",
        "variant": 2
      },
      {
        "choices": {
          "a": "選擇已使用的袋子數量",
          "b": "選擇要購買的商品數量",
          "c": "選擇每個袋子的價格"
        },
        "image_sha256": "8218cf08a90e03dc67f61e2bc932ca3d40f47da0b8d1e019627fe484fb59dd8c",
        "locale": "zh-Hant",
        "position_to_stable_id": {
          "A": "c",
          "B": "a",
          "C": "b"
        },
        "prompt": "Bags used: select quantity",
        "variant": 3
      },
      {
        "choices": {
          "a": "选择已使用的袋子数量",
          "b": "选择要购买的商品数量",
          "c": "选择每个袋子的价格"
        },
        "image_sha256": "254b57ee66ef8da7ed3b0a8dfe31fbedc26f9a6f8c70856a39c5f3a16f0eabaa",
        "locale": "zh-Hans",
        "position_to_stable_id": {
          "A": "c",
          "B": "a",
          "C": "b"
        },
        "prompt": "Bags used: select quantity",
        "variant": 3
      }
    ],
    "screens": [
      {
        "asset": "visual-v4/bags-screen1-zh-Hant.svg",
        "asset_manifest_sha256": "af41247e9db62ed8ffb0ea7da2a4c5409c5830642879ffa03916b46ce034b974",
        "asset_status": "繁簡靜態審稿示意，待獨立複審",
        "hash": "9cb0ff107b9dbb61758ea3d01c93a08939c1adf144971dae3d1a4c715c6a365b",
        "heading": "How many bags did you use?",
        "id": "au-supermarket-self-checkout.bags.screen1",
        "localized_assets": {
          "zh-Hans": {
            "asset": "visual-v4/bags-screen1-zh-Hans.svg",
            "hash": "a1723477469a1308000543e445c99c47b3268a89333d05a3ca49211f48d0a08d",
            "position_to_stable_choice_id": {
              "A": "a",
              "B": "b",
              "C": "c"
            }
          },
          "zh-Hant": {
            "asset": "visual-v4/bags-screen1-zh-Hant.svg",
            "hash": "9cb0ff107b9dbb61758ea3d01c93a08939c1adf144971dae3d1a4c715c6a365b",
            "position_to_stable_choice_id": {
              "A": "a",
              "B": "b",
              "C": "c"
            }
          }
        },
        "machine_physical_controls": "另繪實體掃描器／裝袋區；選項是 App 的回應而非聲稱為真實機器按鈕",
        "position_to_stable_choice_id": {
          "A": "a",
          "B": "b",
          "C": "c"
        },
        "review_response_options": [
          {
            "choice_id": "a",
            "en": "Select the number of bags used"
          },
          {
            "choice_id": "b",
            "en": "Select the number of items to buy"
          },
          {
            "choice_id": "c",
            "en": "Select the price per bag"
          }
        ],
        "state": "虛構示意；答案後方可顯示操作結果"
      },
      {
        "asset": "visual-v4/bags-screen2-zh-Hant.svg",
        "asset_manifest_sha256": "af41247e9db62ed8ffb0ea7da2a4c5409c5830642879ffa03916b46ce034b974",
        "asset_status": "繁簡靜態審稿示意，待獨立複審",
        "hash": "97ac6313e34eb6849c50a85973af59d40cba50c82c853b1f1836c83b795c531d",
        "heading": "Select number of bags used",
        "id": "au-supermarket-self-checkout.bags.screen2",
        "localized_assets": {
          "zh-Hans": {
            "asset": "visual-v4/bags-screen2-zh-Hans.svg",
            "hash": "764956e0c8c921f9a38d98509e288dd2031af4345d287873a729fdc220717b3b",
            "position_to_stable_choice_id": {
              "A": "b",
              "B": "c",
              "C": "a"
            }
          },
          "zh-Hant": {
            "asset": "visual-v4/bags-screen2-zh-Hant.svg",
            "hash": "97ac6313e34eb6849c50a85973af59d40cba50c82c853b1f1836c83b795c531d",
            "position_to_stable_choice_id": {
              "A": "b",
              "B": "c",
              "C": "a"
            }
          }
        },
        "machine_physical_controls": "另繪實體掃描器／裝袋區；選項是 App 的回應而非聲稱為真實機器按鈕",
        "position_to_stable_choice_id": {
          "A": "b",
          "B": "c",
          "C": "a"
        },
        "review_response_options": [
          {
            "choice_id": "a",
            "en": "Select the number of bags used"
          },
          {
            "choice_id": "b",
            "en": "Select the number of items to buy"
          },
          {
            "choice_id": "c",
            "en": "Select the price per bag"
          }
        ],
        "state": "虛構示意；答案後方可顯示操作結果"
      },
      {
        "asset": "visual-v4/bags-screen3-zh-Hant.svg",
        "asset_manifest_sha256": "af41247e9db62ed8ffb0ea7da2a4c5409c5830642879ffa03916b46ce034b974",
        "asset_status": "繁簡靜態審稿示意，待獨立複審",
        "hash": "b09e175fb1a6049917a7292945f5e2b8c1bc3f44a5731414dfeca40636f7926c",
        "heading": "Bags used: select quantity",
        "id": "au-supermarket-self-checkout.bags.screen3",
        "localized_assets": {
          "zh-Hans": {
            "asset": "visual-v4/bags-screen3-zh-Hans.svg",
            "hash": "906ae438fd535dfb80f3982e2994f46e048cd246f5fef55a4162b448c03d547c",
            "position_to_stable_choice_id": {
              "A": "c",
              "B": "a",
              "C": "b"
            }
          },
          "zh-Hant": {
            "asset": "visual-v4/bags-screen3-zh-Hant.svg",
            "hash": "b09e175fb1a6049917a7292945f5e2b8c1bc3f44a5731414dfeca40636f7926c",
            "position_to_stable_choice_id": {
              "A": "c",
              "B": "a",
              "C": "b"
            }
          }
        },
        "machine_physical_controls": "另繪實體掃描器／裝袋區；選項是 App 的回應而非聲稱為真實機器按鈕",
        "position_to_stable_choice_id": {
          "A": "c",
          "B": "a",
          "C": "b"
        },
        "review_response_options": [
          {
            "choice_id": "a",
            "en": "Select the number of bags used"
          },
          {
            "choice_id": "b",
            "en": "Select the number of items to buy"
          },
          {
            "choice_id": "c",
            "en": "Select the price per bag"
          }
        ],
        "state": "虛構示意；答案後方可顯示操作結果"
      }
    ],
    "speaker": "screen",
    "status": "文字初稿，待獨立審查",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_path": "scenes-au-travel-01/draft-v6.json",
  "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
  "version_sha256": "c3111b70d0686796254f5736c11e7df82139bce9dcc67792c9de0671515f2a26"
}
```
## au-supermarket-self-checkout.payment

```json
{
  "audio": [],
  "batch": "scenes-au-travel-01",
  "candidate_revision": {
    "derived_manifest_sha256": "63dac36c50d9080b1ddfc692fa6996f28a8174a3fa1743ccce52f13a22077e18",
    "interactive_data_sha256": "14256238081dd999dd57c5ab9baca987d4569b9e9b00579008618877eb38f865",
    "interactive_manifest_sha256": "e89fad064022fe92dc6001682daec3092502f697f11c7679cf327bc19fd2f12e",
    "interactive_version": "2045b6862bbc100d3ca4b430ed67df4e5d885f208c13ec4f950b1c3bbac87aa6",
    "source_version_sha256": "a43bf25f061ce3f595e0fc3be81bd777812cb4565afadc87f267086ac1a24c24",
    "status": "未經使用者確認的審稿候選"
  },
  "context": {
    "zh-Hans": "你正在自助结账。",
    "zh-Hant": "你正在自助結帳。"
  },
  "disabled": false,
  "id": "au-supermarket-self-checkout.payment",
  "images": [
    {
      "alt": "虛構自助結帳機台：Choose a payment method",
      "label": "第 1 版 zh-Hant（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/03dd9d119e145eb1c82423f6f1d80937b1e317e29a5b68e07044cc3889a8d09e.svg",
      "sha256": "03dd9d119e145eb1c82423f6f1d80937b1e317e29a5b68e07044cc3889a8d09e",
      "url": "/media/03dd9d119e145eb1c82423f6f1d80937b1e317e29a5b68e07044cc3889a8d09e"
    },
    {
      "alt": "虚构自助结账机台：Choose a payment method",
      "label": "第 1 版 zh-Hans（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/352cd2b86eb004de12150dcb7c3331156056f381fc119717731928bdceff7e6d.svg",
      "sha256": "352cd2b86eb004de12150dcb7c3331156056f381fc119717731928bdceff7e6d",
      "url": "/media/352cd2b86eb004de12150dcb7c3331156056f381fc119717731928bdceff7e6d"
    },
    {
      "alt": "虛構自助結帳機台：Select how you would like to pay",
      "label": "第 2 版 zh-Hant（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/70a224f464ad8ad8551edd8074178b88eedfc2225dbf7fa3745006d61d691770.svg",
      "sha256": "70a224f464ad8ad8551edd8074178b88eedfc2225dbf7fa3745006d61d691770",
      "url": "/media/70a224f464ad8ad8551edd8074178b88eedfc2225dbf7fa3745006d61d691770"
    },
    {
      "alt": "虚构自助结账机台：Select how you would like to pay",
      "label": "第 2 版 zh-Hans（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/c0335ad1250a5842b1b07631af3219d1904e2cbc5db110708a0504505bfc7813.svg",
      "sha256": "c0335ad1250a5842b1b07631af3219d1904e2cbc5db110708a0504505bfc7813",
      "url": "/media/c0335ad1250a5842b1b07631af3219d1904e2cbc5db110708a0504505bfc7813"
    },
    {
      "alt": "虛構自助結帳機台：Payment method: choose one",
      "label": "第 3 版 zh-Hant（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/0be0cccbbfb2f349bc594a922b82751e75207e23b9ef1c3d334abb9539ea8337.svg",
      "sha256": "0be0cccbbfb2f349bc594a922b82751e75207e23b9ef1c3d334abb9539ea8337",
      "url": "/media/0be0cccbbfb2f349bc594a922b82751e75207e23b9ef1c3d334abb9539ea8337"
    },
    {
      "alt": "虚构自助结账机台：Payment method: choose one",
      "label": "第 3 版 zh-Hans（裁切舊選項）",
      "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/e6bf157d440eae9d86ed7b051853ee82668219b42dd808bed1c7a5b7672d2230.svg",
      "sha256": "e6bf157d440eae9d86ed7b051853ee82668219b42dd808bed1c7a5b7672d2230",
      "url": "/media/e6bf157d440eae9d86ed7b051853ee82668219b42dd808bed1c7a5b7672d2230"
    }
  ],
  "review_text": {
    "after_correct_case": {
      "zh-Hans": "商品已扫描，你想用卡付款。",
      "zh-Hant": "商品已掃描，你想用卡付款。"
    },
    "after_feedback": {
      "zh-Hans": "画面要求选择付款方式；想用卡可选 Card。",
      "zh-Hant": "畫面要求選擇付款方式；想用卡可選 Card。"
    },
    "atlas": {
      "candidates": [],
      "dependency": "候選未正式綁定；空列非證明缺詞，須圖鑑查重與產品確認",
      "learning": "zh-en",
      "presentation": "題前不展示含答案的詞條／圖片",
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505"
    },
    "before": {
      "zh-Hans": "你正在自助结账。",
      "zh-Hant": "你正在自助結帳。"
    },
    "choices": [
      {
        "id": "a",
        "zh-Hans": "选择付款方式",
        "zh-Hant": "選擇付款方式"
      },
      {
        "id": "b",
        "zh-Hans": "确认付款已完成",
        "zh-Hant": "確認付款已完成"
      },
      {
        "id": "c",
        "zh-Hans": "输入银行卡密码",
        "zh-Hant": "輸入卡片密碼"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-supermarket-self-checkout.payment",
    "kind": "screen",
    "localized_action_candidate": {
      "zh-Hans": "选择卡片付款",
      "zh-Hant": "選擇卡片付款"
    },
    "meaning_zh-Hans": "选择付款方式",
    "meaning_zh-Hant": "選擇付款方式",
    "media": {
      "locale": "en-AU",
      "p1": null,
      "p2": null,
      "p3": null,
      "p3_processing": "不適用：畫面題無口語問句",
      "response": null,
      "screen_ids": [
        "au-supermarket-self-checkout.payment.screen1",
        "au-supermarket-self-checkout.payment.screen2",
        "au-supermarket-self-checkout.payment.screen3"
      ],
      "screen_variants": "同題三版，同狀態及穩定 choice ID，各有繁簡審稿靜態圖；非可互動成品",
      "status": "靜態畫面候選已產生；無口語問句，App 互動與輔具待驗證",
      "visual": "visual-v4/manifest.json；繁簡各三版靜態審稿圖；待獨立複審",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede；帳號可用與澳洲口音需確認"
    },
    "native_review": "制度類及澳洲口音依需求待審",
    "phrasings": [
      "Choose a payment method",
      "Select how you would like to pay",
      "Payment method: choose one"
    ],
    "question_prompt": {
      "zh-Hans": "机器画面的意思是什么？",
      "zh-Hant": "機台畫面的意思是什麼？"
    },
    "response": {
      "action_zh-Hant": "選擇卡片付款",
      "spoken_en_AU": null,
      "zh-Hans": null,
      "zh-Hant": null
    },
    "review": "未進行",
    "screen_presentation_contract": {
      "after": "正確與錯誤回饋及各題模擬狀態轉移待另繪／實作，不等同已驗收。",
      "before": "繁簡題前與機台英文須同屏或連續清楚呈現；不可提前顯示解釋或正答。",
      "privacy": "correct_choice_id_internal 僅供內部判分，不可題前顯示。",
      "response": "依 locale 載入對應素材；圖內 App 區僅供審稿。實際以原生可及選項及對應穩定 ID 判分，避免圖中文字選項與原生選項重複。三道理解題明確詢問機台畫面含義，答後再示例操作。"
    },
    "screen_review_correct_id": "a",
    "screen_review_feedback": {
      "zh-Hans": {
        "b": "注意画面要求现在做什么。",
        "c": "注意画面是在选择方式，还是输入资料。",
        "correct": "画面要求选择付款方式；想用卡可选 Card。"
      },
      "zh-Hant": {
        "b": "注意畫面要求現在做什麼。",
        "c": "注意畫面是在選擇方式，還是輸入資料。",
        "correct": "畫面要求選擇付款方式；想用卡可選 Card。"
      }
    },
    "screen_review_interactive_version": "2045b6862bbc100d3ca4b430ed67df4e5d885f208c13ec4f950b1c3bbac87aa6",
    "screen_review_variants": [
      {
        "choices": {
          "a": "選擇付款方式",
          "b": "確認付款已完成",
          "c": "輸入卡片密碼"
        },
        "image_sha256": "03dd9d119e145eb1c82423f6f1d80937b1e317e29a5b68e07044cc3889a8d09e",
        "locale": "zh-Hant",
        "position_to_stable_id": {
          "A": "b",
          "B": "c",
          "C": "a"
        },
        "prompt": "Choose a payment method",
        "variant": 1
      },
      {
        "choices": {
          "a": "选择付款方式",
          "b": "确认付款已完成",
          "c": "输入银行卡密码"
        },
        "image_sha256": "352cd2b86eb004de12150dcb7c3331156056f381fc119717731928bdceff7e6d",
        "locale": "zh-Hans",
        "position_to_stable_id": {
          "A": "b",
          "B": "c",
          "C": "a"
        },
        "prompt": "Choose a payment method",
        "variant": 1
      },
      {
        "choices": {
          "a": "選擇付款方式",
          "b": "確認付款已完成",
          "c": "輸入卡片密碼"
        },
        "image_sha256": "70a224f464ad8ad8551edd8074178b88eedfc2225dbf7fa3745006d61d691770",
        "locale": "zh-Hant",
        "position_to_stable_id": {
          "A": "c",
          "B": "a",
          "C": "b"
        },
        "prompt": "Select how you would like to pay",
        "variant": 2
      },
      {
        "choices": {
          "a": "选择付款方式",
          "b": "确认付款已完成",
          "c": "输入银行卡密码"
        },
        "image_sha256": "c0335ad1250a5842b1b07631af3219d1904e2cbc5db110708a0504505bfc7813",
        "locale": "zh-Hans",
        "position_to_stable_id": {
          "A": "c",
          "B": "a",
          "C": "b"
        },
        "prompt": "Select how you would like to pay",
        "variant": 2
      },
      {
        "choices": {
          "a": "選擇付款方式",
          "b": "確認付款已完成",
          "c": "輸入卡片密碼"
        },
        "image_sha256": "0be0cccbbfb2f349bc594a922b82751e75207e23b9ef1c3d334abb9539ea8337",
        "locale": "zh-Hant",
        "position_to_stable_id": {
          "A": "a",
          "B": "b",
          "C": "c"
        },
        "prompt": "Payment method: choose one",
        "variant": 3
      },
      {
        "choices": {
          "a": "选择付款方式",
          "b": "确认付款已完成",
          "c": "输入银行卡密码"
        },
        "image_sha256": "e6bf157d440eae9d86ed7b051853ee82668219b42dd808bed1c7a5b7672d2230",
        "locale": "zh-Hans",
        "position_to_stable_id": {
          "A": "a",
          "B": "b",
          "C": "c"
        },
        "prompt": "Payment method: choose one",
        "variant": 3
      }
    ],
    "screens": [
      {
        "asset": "visual-v4/payment-screen1-zh-Hant.svg",
        "asset_manifest_sha256": "af41247e9db62ed8ffb0ea7da2a4c5409c5830642879ffa03916b46ce034b974",
        "asset_status": "繁簡靜態審稿示意，待獨立複審",
        "hash": "7114ef2586ed81bb58e3ab7ac58cc43be90b8422ffbc8b4a24c609d013b4a4bd",
        "heading": "Choose a payment method",
        "id": "au-supermarket-self-checkout.payment.screen1",
        "localized_assets": {
          "zh-Hans": {
            "asset": "visual-v4/payment-screen1-zh-Hans.svg",
            "hash": "2357fba40cf1097d724c4cf517b0d1a630c4c4b0c698e560dec1240764ef95e2",
            "position_to_stable_choice_id": {
              "A": "b",
              "B": "c",
              "C": "a"
            }
          },
          "zh-Hant": {
            "asset": "visual-v4/payment-screen1-zh-Hant.svg",
            "hash": "7114ef2586ed81bb58e3ab7ac58cc43be90b8422ffbc8b4a24c609d013b4a4bd",
            "position_to_stable_choice_id": {
              "A": "b",
              "B": "c",
              "C": "a"
            }
          }
        },
        "machine_physical_controls": "另繪實體掃描器／裝袋區；選項是 App 的回應而非聲稱為真實機器按鈕",
        "position_to_stable_choice_id": {
          "A": "b",
          "B": "c",
          "C": "a"
        },
        "review_response_options": [
          {
            "choice_id": "a",
            "en": "Choose a payment method"
          },
          {
            "choice_id": "b",
            "en": "Confirm payment is complete"
          },
          {
            "choice_id": "c",
            "en": "Enter card PIN"
          }
        ],
        "state": "虛構示意；答案後方可顯示操作結果"
      },
      {
        "asset": "visual-v4/payment-screen2-zh-Hant.svg",
        "asset_manifest_sha256": "af41247e9db62ed8ffb0ea7da2a4c5409c5830642879ffa03916b46ce034b974",
        "asset_status": "繁簡靜態審稿示意，待獨立複審",
        "hash": "ff4b85ead3818c333d39f31bd2e04891397768b66fbee03b450c21176772f9c4",
        "heading": "Select how you would like to pay",
        "id": "au-supermarket-self-checkout.payment.screen2",
        "localized_assets": {
          "zh-Hans": {
            "asset": "visual-v4/payment-screen2-zh-Hans.svg",
            "hash": "c5528771b82148f621a90d4588167047cf72dc23b866efc6aa0065874c737c39",
            "position_to_stable_choice_id": {
              "A": "c",
              "B": "a",
              "C": "b"
            }
          },
          "zh-Hant": {
            "asset": "visual-v4/payment-screen2-zh-Hant.svg",
            "hash": "ff4b85ead3818c333d39f31bd2e04891397768b66fbee03b450c21176772f9c4",
            "position_to_stable_choice_id": {
              "A": "c",
              "B": "a",
              "C": "b"
            }
          }
        },
        "machine_physical_controls": "另繪實體掃描器／裝袋區；選項是 App 的回應而非聲稱為真實機器按鈕",
        "position_to_stable_choice_id": {
          "A": "c",
          "B": "a",
          "C": "b"
        },
        "review_response_options": [
          {
            "choice_id": "a",
            "en": "Choose a payment method"
          },
          {
            "choice_id": "b",
            "en": "Confirm payment is complete"
          },
          {
            "choice_id": "c",
            "en": "Enter card PIN"
          }
        ],
        "state": "虛構示意；答案後方可顯示操作結果"
      },
      {
        "asset": "visual-v4/payment-screen3-zh-Hant.svg",
        "asset_manifest_sha256": "af41247e9db62ed8ffb0ea7da2a4c5409c5830642879ffa03916b46ce034b974",
        "asset_status": "繁簡靜態審稿示意，待獨立複審",
        "hash": "7c9f09419458cbdb64761c4d5e45d5b8fa57805eaaa8a3cc366f070a37cb2507",
        "heading": "Payment method: choose one",
        "id": "au-supermarket-self-checkout.payment.screen3",
        "localized_assets": {
          "zh-Hans": {
            "asset": "visual-v4/payment-screen3-zh-Hans.svg",
            "hash": "d7874becc47b8cac9403bdd8d2008fe6121e052f4c6f8da9ac6392645e984229",
            "position_to_stable_choice_id": {
              "A": "a",
              "B": "b",
              "C": "c"
            }
          },
          "zh-Hant": {
            "asset": "visual-v4/payment-screen3-zh-Hant.svg",
            "hash": "7c9f09419458cbdb64761c4d5e45d5b8fa57805eaaa8a3cc366f070a37cb2507",
            "position_to_stable_choice_id": {
              "A": "a",
              "B": "b",
              "C": "c"
            }
          }
        },
        "machine_physical_controls": "另繪實體掃描器／裝袋區；選項是 App 的回應而非聲稱為真實機器按鈕",
        "position_to_stable_choice_id": {
          "A": "a",
          "B": "b",
          "C": "c"
        },
        "review_response_options": [
          {
            "choice_id": "a",
            "en": "Choose a payment method"
          },
          {
            "choice_id": "b",
            "en": "Confirm payment is complete"
          },
          {
            "choice_id": "c",
            "en": "Enter card PIN"
          }
        ],
        "state": "虛構示意；答案後方可顯示操作結果"
      }
    ],
    "speaker": "screen",
    "status": "文字初稿，待獨立審查",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_path": "scenes-au-travel-01/draft-v6.json",
  "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
  "version_sha256": "efe9d3afc06d85184db8561797b5384bff872d4fa2a0d0b68b6c1f75967f1f5f"
}
```
## au-supermarket-self-checkout.help

```json
{
  "audio": [
    {
      "label": "p1 Do you need a hand?",
      "path": "scenes-au-travel-01/audio-v2/dry/au-supermarket-self-checkout.help-p1.mp3",
      "sha256": "92bd8ff4f83cf1887872ea2f2d5aa1aefc98ad70a974a7a07d7934f296eb94e1",
      "transcript_verified": "Do you need a hand?",
      "url": "/media/92bd8ff4f83cf1887872ea2f2d5aa1aefc98ad70a974a7a07d7934f296eb94e1"
    },
    {
      "label": "p2 Can I help you with that?",
      "path": "scenes-au-travel-01/audio-v2/dry/au-supermarket-self-checkout.help-p2.mp3",
      "sha256": "cc48032d47511cf1e66d213fb710296d39acce48b5d49ed3ca5d5e8be728d7da",
      "transcript_verified": "Can I help you with that?",
      "url": "/media/cc48032d47511cf1e66d213fb710296d39acce48b5d49ed3ca5d5e8be728d7da"
    },
    {
      "label": "p3_mix Would you like some help?",
      "path": "scenes-au-travel-01/audio-v2/mix/au-supermarket-self-checkout.help-p3.mp3",
      "sha256": "38560ac3121fe04e37bbde3d953f4827c74a40bbff74472565ff27063217f816",
      "transcript_verified": "Would you like some help?",
      "url": "/media/38560ac3121fe04e37bbde3d953f4827c74a40bbff74472565ff27063217f816"
    },
    {
      "label": "response",
      "path": "scenes-au-travel-01/audio-v2/dry/au-supermarket-self-checkout.help-response.mp3",
      "sha256": "1d71e0ad2a841274d28f1df5d496e2e085f126c04ed825b50ec6ea1099653974",
      "transcript_verified": "Yes, please.",
      "url": "/media/1d71e0ad2a841274d28f1df5d496e2e085f126c04ed825b50ec6ea1099653974"
    }
  ],
  "batch": "scenes-au-travel-01",
  "candidate_revision": {
    "candidate_file_sha256": "41d4cbcb4c772bfb47cc96e8f8f85f3f17f72642ef11c8705992f5ed7fc09648",
    "candidate_path": "scenes-three-audiences/au-reveal-context-options-final-2026-12-03/candidates.json",
    "candidate_sha256": "fcb7c83c1580cc35c0791f493deba219525264a06db37faee1f87c0b35b36c15",
    "scope": "isolated two-question review proposal; not learner state machine",
    "source_version_sha256": "5f509c67c55e161767929a815b0811364eef10230550c31d4cc19a200744fc84",
    "unapproved": true
  },
  "context": {
    "zh-Hans": "机器暂停，店员走近。",
    "zh-Hant": "機器暫停，店員走近。"
  },
  "disabled": false,
  "id": "au-supermarket-self-checkout.help",
  "images": [
    {
      "label": "題前 zh-Hant",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-supermarket-self-checkout.help.before.zh-Hant.svg",
      "sha256": "aaae8a22e17055d892ae824a4a31a49c02963452c0db2e650545ba49e72543aa",
      "url": "/media/aaae8a22e17055d892ae824a4a31a49c02963452c0db2e650545ba49e72543aa"
    },
    {
      "label": "答後 zh-Hant",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-supermarket-self-checkout.help.after.zh-Hant.svg",
      "sha256": "5960e9daca88fe1910d8ed671b62885338815801d057159af3c6453208881e05",
      "url": "/media/5960e9daca88fe1910d8ed671b62885338815801d057159af3c6453208881e05"
    },
    {
      "label": "題前 zh-Hans",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-supermarket-self-checkout.help.before.zh-Hans.svg",
      "sha256": "25106a372f289323d70e8351a5600f6f86c3d94065af3c606114a666c79d24f7",
      "url": "/media/25106a372f289323d70e8351a5600f6f86c3d94065af3c606114a666c79d24f7"
    },
    {
      "label": "答後 zh-Hans",
      "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-supermarket-self-checkout.help.after.zh-Hans.svg",
      "sha256": "979d3fbde2bc436c12f75acca06159b263474abee299aa8a2d8e754dd9e6a7f9",
      "url": "/media/979d3fbde2bc436c12f75acca06159b263474abee299aa8a2d8e754dd9e6a7f9"
    }
  ],
  "review_text": {
    "after_feedback": {
      "zh-Hans": "询问是否需要帮助。",
      "zh-Hant": "詢問是否需要幫忙。"
    },
    "atlas": {
      "candidates": [],
      "dependency": "候選未正式綁定；空列非證明缺詞，須圖鑑查重與產品確認",
      "learning": "zh-en",
      "presentation": "題前不展示含答案的詞條／圖片",
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505"
    },
    "before": {
      "zh-Hans": "机器暂停，店员走近。",
      "zh-Hant": "機器暫停，店員走近。"
    },
    "candidate_limits": [
      "依音句不得臆造店家政策或保證權益；保留此題虛構個案、健康與安全前提。",
      "錯選合理性與三問法對應須逐題獨立審查；尚非真人無音盲測或使用者採用。",
      "舊版審稿依原版本保留；新錯選使用新 stable ID，不得承接 b/c 分析。",
      "錯答是此段音訊未直接提出的具體問題；不代表店員後續不可能協助取消交易或更改付款方式。"
    ],
    "choices": [
      {
        "id": "a",
        "zh-Hans": "询问是否需要帮助",
        "zh-Hant": "詢問是否需要幫忙"
      },
      {
        "id": "cancel",
        "zh-Hans": "询问是否想取消交易",
        "zh-Hant": "詢問是否想取消交易"
      },
      {
        "id": "change-payment",
        "zh-Hans": "询问是否想更改付款方式",
        "zh-Hant": "詢問是否想更改付款方式"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-supermarket-self-checkout.help",
    "kind": "listening",
    "meaning_zh-Hans": "询问是否需要帮助",
    "meaning_zh-Hant": "詢問是否需要幫忙",
    "media": {
      "audio_manifest": "audio-v2/manifest.json",
      "audio_manifest_sha256": "8978cf99539888a6137382a2e61366d1941c8385208bc2ec2d71b0bfbc0972d9",
      "locale": "en-AU",
      "p1": "audio-v2/dry/au-supermarket-self-checkout.help-p1.mp3",
      "p2": "audio-v2/dry/au-supermarket-self-checkout.help-p2.mp3",
      "p3": "audio-v2/mix/au-supermarket-self-checkout.help-p3.mp3",
      "p3_dry": "audio-v2/dry/au-supermarket-self-checkout.help-p3.mp3",
      "p3_fast_dry": "audio-v2/fast/au-supermarket-self-checkout.help-p3.mp3",
      "p3_processing": "p3 為 atempo=1.25 的快速版，已混入合成音床；播放不得再次疊加音床",
      "response": "audio-v2/dry/au-supermarket-self-checkout.help-response.mp3",
      "screen_ids": [],
      "screen_variants": null,
      "status": "本機音訊候選已產生；待真人聽審、權利與 App 驗證",
      "visual": "未生成；虛構品牌，逐題操作與介面待製",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede；帳號可用與澳洲口音需確認"
    },
    "native_review": "制度類及澳洲口音依需求待審",
    "phrasings": [
      "Do you need a hand?",
      "Can I help you with that?",
      "Would you like some help?"
    ],
    "question_prompt": {
      "zh-Hans": "店员直接问了什么？",
      "zh-Hant": "店員直接問了什麼？"
    },
    "response": {
      "action_zh-Hant": null,
      "spoken_en_AU": "Yes, please.",
      "zh-Hans": "好的，谢谢。",
      "zh-Hant": "好的，謝謝。"
    },
    "review": "未進行",
    "speaker": "自助機／店員",
    "status": "文字初稿，待獨立審查",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_path": "scenes-au-travel-01/draft-v6.json",
  "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
  "version_sha256": "5727e5adf63d9c76f3f264cf8279ce025a06f8c0261b74e9a79610472ca5be22"
}
```

## 後續已採用：五題 30 格繁簡畫面

原始使用者收件 `supermarket-new.json` SHA `b17cb29f96b9daacec12135cebab4d6f6e3d43e651eea4974d33bd48d86f4576`：五題 × 三版 × 繁簡 30 格均 accept，僅限來源版本 `46d9ed44f7129235c8560d30fdf404488e4012a7ebfeb9580bdcfdbdb9338fbd`；不含第六題、不延伸手機新排版或 App。以下是對應欄位、穩定 ID、來源圖 SHA 與答後材料的證據映射，並非已重用圖片或接線；答後不得提前顯示。原始收件為用戶匯出，非測試匯出。欄位映射 SHA `c5c244a806dd905ad40e2e7c4007e4f724ef119ab525aab14e8ab2cb818343ae`。

```json
{
  "schema": "evidence-only-screen-contract-v1",
  "source_version": "46d9ed44f7129235c8560d30fdf404488e4012a7ebfeb9580bdcfdbdb9338fbd",
  "source_pins": {
    "page": [
      "au-supermarket-realistic-five-2026-12-04/data.js",
      "7e438cf86e8050ef334e388ed6c77270b1a9e25cc12621fcc38d65b1e9a73cb6"
    ],
    "receipt": [
      "au-supermarket-30-review-received-v2-2026-12-08/receipt.json",
      "6e3026af05ccb92737a3e8a558c6490e31c99a64236c274070e3f34b5abcdc53"
    ],
    "evidence": [
      "native-au-supermarket-six-prototype-2026-12-13/DO-NOT-SHIP-candidate/evidence.json",
      "dcb64653ea6bf5c6415af51c1c95761b8a557cb507013cbe4114248d664e7b89"
    ]
  },
  "runtime_authorized": false,
  "production_guard_unchanged": true,
  "states": {
    "before": "no after_correct_case or after_correct_example",
    "wrong": "no after_correct_case or after_correct_example; retry subject to native session proof",
    "correct": "after_correct_case and after_correct_example may be presented only after verified correct event",
    "skip": "blocked pending native session proof"
  },
  "entries": [
    {
      "question_id": "au-supermarket-self-checkout.bagging",
      "variant": 1,
      "screen_id": "au-supermarket-self-checkout.bagging.screen1",
      "locale": "zh-Hans",
      "prompt": "Place item in bagging area",
      "choices": {
        "a": "把商品放到装袋区",
        "b": "把商品放回货架",
        "c": "直接离开"
      },
      "position_to_choice_id": {
        "A": "b",
        "B": "c",
        "C": "a"
      },
      "correct_internal": "a",
      "after_correct_case": "你已扫描一件商品，画面提示下一步。",
      "after_correct_example": "放入装袋区",
      "feedback": {
        "b": "注意画面指的是哪个区域。",
        "c": "再看画面要求如何处理商品。",
        "correct": "把商品放到装袋区。"
      },
      "source_svg_sha256": "45bb37ceffde7818299f360ef126a124aa3c770b25eae75fe66fb1b2ccb5ea81"
    },
    {
      "question_id": "au-supermarket-self-checkout.bagging",
      "variant": 1,
      "screen_id": "au-supermarket-self-checkout.bagging.screen1",
      "locale": "zh-Hant",
      "prompt": "Place item in bagging area",
      "choices": {
        "a": "把商品放到裝袋區",
        "b": "把商品放回貨架",
        "c": "直接離開"
      },
      "position_to_choice_id": {
        "A": "b",
        "B": "c",
        "C": "a"
      },
      "correct_internal": "a",
      "after_correct_case": "你已掃描一件商品，畫面提示下一步。",
      "after_correct_example": "放入裝袋區",
      "feedback": {
        "b": "注意畫面指的是哪個區域。",
        "c": "再看畫面要求如何處理商品。",
        "correct": "把商品放到裝袋區。"
      },
      "source_svg_sha256": "48640bd5aca729408ebec267cd413ea4affd4fb58823f33841f3e9a96a99229c"
    },
    {
      "question_id": "au-supermarket-self-checkout.bagging",
      "variant": 2,
      "screen_id": "au-supermarket-self-checkout.bagging.screen2",
      "locale": "zh-Hans",
      "prompt": "Put the item in the bagging area",
      "choices": {
        "a": "把商品放到装袋区",
        "b": "把商品放回货架",
        "c": "直接离开"
      },
      "position_to_choice_id": {
        "A": "c",
        "B": "a",
        "C": "b"
      },
      "correct_internal": "a",
      "after_correct_case": "你已扫描一件商品，画面提示下一步。",
      "after_correct_example": "放入装袋区",
      "feedback": {
        "b": "注意画面指的是哪个区域。",
        "c": "再看画面要求如何处理商品。",
        "correct": "把商品放到装袋区。"
      },
      "source_svg_sha256": "05901058c35faafddc92090ec374da81d141e7ba235e9e18d08087e3f2414016"
    },
    {
      "question_id": "au-supermarket-self-checkout.bagging",
      "variant": 2,
      "screen_id": "au-supermarket-self-checkout.bagging.screen2",
      "locale": "zh-Hant",
      "prompt": "Put the item in the bagging area",
      "choices": {
        "a": "把商品放到裝袋區",
        "b": "把商品放回貨架",
        "c": "直接離開"
      },
      "position_to_choice_id": {
        "A": "c",
        "B": "a",
        "C": "b"
      },
      "correct_internal": "a",
      "after_correct_case": "你已掃描一件商品，畫面提示下一步。",
      "after_correct_example": "放入裝袋區",
      "feedback": {
        "b": "注意畫面指的是哪個區域。",
        "c": "再看畫面要求如何處理商品。",
        "correct": "把商品放到裝袋區。"
      },
      "source_svg_sha256": "776ad6eda6071e8e8d4181c72198938e673c656e229a9a5a0477c908c2e6a17f"
    },
    {
      "question_id": "au-supermarket-self-checkout.bagging",
      "variant": 3,
      "screen_id": "au-supermarket-self-checkout.bagging.screen3",
      "locale": "zh-Hans",
      "prompt": "Please place your item in the bagging area",
      "choices": {
        "a": "把商品放到装袋区",
        "b": "把商品放回货架",
        "c": "直接离开"
      },
      "position_to_choice_id": {
        "A": "a",
        "B": "b",
        "C": "c"
      },
      "correct_internal": "a",
      "after_correct_case": "你已扫描一件商品，画面提示下一步。",
      "after_correct_example": "放入装袋区",
      "feedback": {
        "b": "注意画面指的是哪个区域。",
        "c": "再看画面要求如何处理商品。",
        "correct": "把商品放到装袋区。"
      },
      "source_svg_sha256": "0aa98676e1734da7960090d8e99f109c4c56a1683b4f0ef18ad4c923079b7f35"
    },
    {
      "question_id": "au-supermarket-self-checkout.bagging",
      "variant": 3,
      "screen_id": "au-supermarket-self-checkout.bagging.screen3",
      "locale": "zh-Hant",
      "prompt": "Please place your item in the bagging area",
      "choices": {
        "a": "把商品放到裝袋區",
        "b": "把商品放回貨架",
        "c": "直接離開"
      },
      "position_to_choice_id": {
        "A": "a",
        "B": "b",
        "C": "c"
      },
      "correct_internal": "a",
      "after_correct_case": "你已掃描一件商品，畫面提示下一步。",
      "after_correct_example": "放入裝袋區",
      "feedback": {
        "b": "注意畫面指的是哪個區域。",
        "c": "再看畫面要求如何處理商品。",
        "correct": "把商品放到裝袋區。"
      },
      "source_svg_sha256": "3361879697c6b4408c21e504014376ccd506d1fee13d27fc5294fdb66648f084"
    },
    {
      "question_id": "au-supermarket-self-checkout.bags",
      "variant": 1,
      "screen_id": "au-supermarket-self-checkout.bags.screen1",
      "locale": "zh-Hans",
      "prompt": "How many bags did you use?",
      "choices": {
        "a": "选择已使用的袋子数量",
        "b": "选择要购买的商品数量",
        "c": "选择每个袋子的价格"
      },
      "position_to_choice_id": {
        "A": "a",
        "B": "b",
        "C": "c"
      },
      "correct_internal": "a",
      "after_correct_case": "你正在自助结账。",
      "after_correct_example": "答后示例：若没有使用袋子，选择 0 个袋子",
      "feedback": {
        "b": "注意画面询问的是哪一种数量。",
        "c": "注意画面是在问数量还是价格。",
        "correct": "画面询问已使用的袋子数量；例如本次没有使用袋子，可以选 0。"
      },
      "source_svg_sha256": "a1723477469a1308000543e445c99c47b3268a89333d05a3ca49211f48d0a08d"
    },
    {
      "question_id": "au-supermarket-self-checkout.bags",
      "variant": 1,
      "screen_id": "au-supermarket-self-checkout.bags.screen1",
      "locale": "zh-Hant",
      "prompt": "How many bags did you use?",
      "choices": {
        "a": "選擇已使用的袋子數量",
        "b": "選擇要購買的商品數量",
        "c": "選擇每個袋子的價格"
      },
      "position_to_choice_id": {
        "A": "a",
        "B": "b",
        "C": "c"
      },
      "correct_internal": "a",
      "after_correct_case": "你正在自助結帳。",
      "after_correct_example": "答後示例：若沒有使用袋子，選擇 0 個袋子",
      "feedback": {
        "b": "注意畫面詢問的是哪一種數量。",
        "c": "注意畫面是在問數量還是價格。",
        "correct": "畫面詢問已使用的袋子數量；例如本次沒有使用袋子，可以選 0。"
      },
      "source_svg_sha256": "9cb0ff107b9dbb61758ea3d01c93a08939c1adf144971dae3d1a4c715c6a365b"
    },
    {
      "question_id": "au-supermarket-self-checkout.bags",
      "variant": 2,
      "screen_id": "au-supermarket-self-checkout.bags.screen2",
      "locale": "zh-Hans",
      "prompt": "Select number of bags used",
      "choices": {
        "a": "选择已使用的袋子数量",
        "b": "选择要购买的商品数量",
        "c": "选择每个袋子的价格"
      },
      "position_to_choice_id": {
        "A": "b",
        "B": "c",
        "C": "a"
      },
      "correct_internal": "a",
      "after_correct_case": "你正在自助结账。",
      "after_correct_example": "答后示例：若没有使用袋子，选择 0 个袋子",
      "feedback": {
        "b": "注意画面询问的是哪一种数量。",
        "c": "注意画面是在问数量还是价格。",
        "correct": "画面询问已使用的袋子数量；例如本次没有使用袋子，可以选 0。"
      },
      "source_svg_sha256": "764956e0c8c921f9a38d98509e288dd2031af4345d287873a729fdc220717b3b"
    },
    {
      "question_id": "au-supermarket-self-checkout.bags",
      "variant": 2,
      "screen_id": "au-supermarket-self-checkout.bags.screen2",
      "locale": "zh-Hant",
      "prompt": "Select number of bags used",
      "choices": {
        "a": "選擇已使用的袋子數量",
        "b": "選擇要購買的商品數量",
        "c": "選擇每個袋子的價格"
      },
      "position_to_choice_id": {
        "A": "b",
        "B": "c",
        "C": "a"
      },
      "correct_internal": "a",
      "after_correct_case": "你正在自助結帳。",
      "after_correct_example": "答後示例：若沒有使用袋子，選擇 0 個袋子",
      "feedback": {
        "b": "注意畫面詢問的是哪一種數量。",
        "c": "注意畫面是在問數量還是價格。",
        "correct": "畫面詢問已使用的袋子數量；例如本次沒有使用袋子，可以選 0。"
      },
      "source_svg_sha256": "97ac6313e34eb6849c50a85973af59d40cba50c82c853b1f1836c83b795c531d"
    },
    {
      "question_id": "au-supermarket-self-checkout.bags",
      "variant": 3,
      "screen_id": "au-supermarket-self-checkout.bags.screen3",
      "locale": "zh-Hans",
      "prompt": "Bags used: select quantity",
      "choices": {
        "a": "选择已使用的袋子数量",
        "b": "选择要购买的商品数量",
        "c": "选择每个袋子的价格"
      },
      "position_to_choice_id": {
        "A": "c",
        "B": "a",
        "C": "b"
      },
      "correct_internal": "a",
      "after_correct_case": "你正在自助结账。",
      "after_correct_example": "答后示例：若没有使用袋子，选择 0 个袋子",
      "feedback": {
        "b": "注意画面询问的是哪一种数量。",
        "c": "注意画面是在问数量还是价格。",
        "correct": "画面询问已使用的袋子数量；例如本次没有使用袋子，可以选 0。"
      },
      "source_svg_sha256": "906ae438fd535dfb80f3982e2994f46e048cd246f5fef55a4162b448c03d547c"
    },
    {
      "question_id": "au-supermarket-self-checkout.bags",
      "variant": 3,
      "screen_id": "au-supermarket-self-checkout.bags.screen3",
      "locale": "zh-Hant",
      "prompt": "Bags used: select quantity",
      "choices": {
        "a": "選擇已使用的袋子數量",
        "b": "選擇要購買的商品數量",
        "c": "選擇每個袋子的價格"
      },
      "position_to_choice_id": {
        "A": "c",
        "B": "a",
        "C": "b"
      },
      "correct_internal": "a",
      "after_correct_case": "你正在自助結帳。",
      "after_correct_example": "答後示例：若沒有使用袋子，選擇 0 個袋子",
      "feedback": {
        "b": "注意畫面詢問的是哪一種數量。",
        "c": "注意畫面是在問數量還是價格。",
        "correct": "畫面詢問已使用的袋子數量；例如本次沒有使用袋子，可以選 0。"
      },
      "source_svg_sha256": "b09e175fb1a6049917a7292945f5e2b8c1bc3f44a5731414dfeca40636f7926c"
    },
    {
      "question_id": "au-supermarket-self-checkout.loyalty",
      "variant": 1,
      "screen_id": "au-supermarket-self-checkout.loyalty.screen1",
      "locale": "zh-Hans",
      "prompt": "Scan your loyalty card or select Skip",
      "choices": {
        "a": "扫描会员卡或跳过",
        "b": "付款后扫描会员卡",
        "c": "打印会员卡或跳过"
      },
      "position_to_choice_id": {
        "A": "a",
        "B": "b",
        "C": "c"
      },
      "correct_internal": "a",
      "after_correct_case": "你有会员卡，想要使用。",
      "after_correct_example": "扫描会员卡",
      "feedback": {
        "b": "注意画面是否提到付款之后。",
        "c": "注意画面要求对会员卡做什么。",
        "correct": "扫描会员卡或跳过；想使用会员卡时可扫描。"
      },
      "source_svg_sha256": "f16278bd7f2018c62fbf34334b206259c6d98ca126f448c6de4a86937193cdda"
    },
    {
      "question_id": "au-supermarket-self-checkout.loyalty",
      "variant": 1,
      "screen_id": "au-supermarket-self-checkout.loyalty.screen1",
      "locale": "zh-Hant",
      "prompt": "Scan your loyalty card or select Skip",
      "choices": {
        "a": "掃描會員卡或略過",
        "b": "付款後掃描會員卡",
        "c": "列印會員卡或略過"
      },
      "position_to_choice_id": {
        "A": "a",
        "B": "b",
        "C": "c"
      },
      "correct_internal": "a",
      "after_correct_case": "你有會員卡，想要使用。",
      "after_correct_example": "掃描會員卡",
      "feedback": {
        "b": "注意畫面是否提到付款之後。",
        "c": "注意畫面要求對會員卡做什麼。",
        "correct": "掃描會員卡或略過；想使用會員卡時可掃描。"
      },
      "source_svg_sha256": "b90fdf5dec2bfbc7d37e5d0ffdd9dd507bb3bd2e0122b5ab38ace4fcaa79f92b"
    },
    {
      "question_id": "au-supermarket-self-checkout.loyalty",
      "variant": 2,
      "screen_id": "au-supermarket-self-checkout.loyalty.screen2",
      "locale": "zh-Hans",
      "prompt": "Scan loyalty card / Skip",
      "choices": {
        "a": "扫描会员卡或跳过",
        "b": "付款后扫描会员卡",
        "c": "打印会员卡或跳过"
      },
      "position_to_choice_id": {
        "A": "b",
        "B": "c",
        "C": "a"
      },
      "correct_internal": "a",
      "after_correct_case": "你有会员卡，想要使用。",
      "after_correct_example": "扫描会员卡",
      "feedback": {
        "b": "注意画面是否提到付款之后。",
        "c": "注意画面要求对会员卡做什么。",
        "correct": "扫描会员卡或跳过；想使用会员卡时可扫描。"
      },
      "source_svg_sha256": "42e574533c0be1b8e4d9b36858692242e3253ede536da6dba03a484ee9fd3b80"
    },
    {
      "question_id": "au-supermarket-self-checkout.loyalty",
      "variant": 2,
      "screen_id": "au-supermarket-self-checkout.loyalty.screen2",
      "locale": "zh-Hant",
      "prompt": "Scan loyalty card / Skip",
      "choices": {
        "a": "掃描會員卡或略過",
        "b": "付款後掃描會員卡",
        "c": "列印會員卡或略過"
      },
      "position_to_choice_id": {
        "A": "b",
        "B": "c",
        "C": "a"
      },
      "correct_internal": "a",
      "after_correct_case": "你有會員卡，想要使用。",
      "after_correct_example": "掃描會員卡",
      "feedback": {
        "b": "注意畫面是否提到付款之後。",
        "c": "注意畫面要求對會員卡做什麼。",
        "correct": "掃描會員卡或略過；想使用會員卡時可掃描。"
      },
      "source_svg_sha256": "785a46a146663803947cb64feacd0598303614ef59475684fc5e7bff7727d1fd"
    },
    {
      "question_id": "au-supermarket-self-checkout.loyalty",
      "variant": 3,
      "screen_id": "au-supermarket-self-checkout.loyalty.screen3",
      "locale": "zh-Hans",
      "prompt": "Loyalty card: scan or skip",
      "choices": {
        "a": "扫描会员卡或跳过",
        "b": "付款后扫描会员卡",
        "c": "打印会员卡或跳过"
      },
      "position_to_choice_id": {
        "A": "c",
        "B": "a",
        "C": "b"
      },
      "correct_internal": "a",
      "after_correct_case": "你有会员卡，想要使用。",
      "after_correct_example": "扫描会员卡",
      "feedback": {
        "b": "注意画面是否提到付款之后。",
        "c": "注意画面要求对会员卡做什么。",
        "correct": "扫描会员卡或跳过；想使用会员卡时可扫描。"
      },
      "source_svg_sha256": "c5e77f7134c82df7d597991c4f8a14436844ec8f885aa09a163a7cb95170a32f"
    },
    {
      "question_id": "au-supermarket-self-checkout.loyalty",
      "variant": 3,
      "screen_id": "au-supermarket-self-checkout.loyalty.screen3",
      "locale": "zh-Hant",
      "prompt": "Loyalty card: scan or skip",
      "choices": {
        "a": "掃描會員卡或略過",
        "b": "付款後掃描會員卡",
        "c": "列印會員卡或略過"
      },
      "position_to_choice_id": {
        "A": "c",
        "B": "a",
        "C": "b"
      },
      "correct_internal": "a",
      "after_correct_case": "你有會員卡，想要使用。",
      "after_correct_example": "掃描會員卡",
      "feedback": {
        "b": "注意畫面是否提到付款之後。",
        "c": "注意畫面要求對會員卡做什麼。",
        "correct": "掃描會員卡或略過；想使用會員卡時可掃描。"
      },
      "source_svg_sha256": "138ae18b80d2b53733a303210af13defe493bd97e6b13286c6045504516f2db7"
    },
    {
      "question_id": "au-supermarket-self-checkout.payment",
      "variant": 1,
      "screen_id": "au-supermarket-self-checkout.payment.screen1",
      "locale": "zh-Hans",
      "prompt": "Choose a payment method",
      "choices": {
        "a": "选择付款方式",
        "b": "确认付款已完成",
        "c": "输入银行卡密码"
      },
      "position_to_choice_id": {
        "A": "b",
        "B": "c",
        "C": "a"
      },
      "correct_internal": "a",
      "after_correct_case": "商品已扫描，你想用卡付款。",
      "after_correct_example": "选择卡片付款",
      "feedback": {
        "b": "注意画面要求现在做什么。",
        "c": "注意画面是在选择方式，还是输入资料。",
        "correct": "画面要求选择付款方式；想用卡可选 Card。"
      },
      "source_svg_sha256": "2357fba40cf1097d724c4cf517b0d1a630c4c4b0c698e560dec1240764ef95e2"
    },
    {
      "question_id": "au-supermarket-self-checkout.payment",
      "variant": 1,
      "screen_id": "au-supermarket-self-checkout.payment.screen1",
      "locale": "zh-Hant",
      "prompt": "Choose a payment method",
      "choices": {
        "a": "選擇付款方式",
        "b": "確認付款已完成",
        "c": "輸入卡片密碼"
      },
      "position_to_choice_id": {
        "A": "b",
        "B": "c",
        "C": "a"
      },
      "correct_internal": "a",
      "after_correct_case": "商品已掃描，你想用卡付款。",
      "after_correct_example": "選擇卡片付款",
      "feedback": {
        "b": "注意畫面要求現在做什麼。",
        "c": "注意畫面是在選擇方式，還是輸入資料。",
        "correct": "畫面要求選擇付款方式；想用卡可選 Card。"
      },
      "source_svg_sha256": "7114ef2586ed81bb58e3ab7ac58cc43be90b8422ffbc8b4a24c609d013b4a4bd"
    },
    {
      "question_id": "au-supermarket-self-checkout.payment",
      "variant": 2,
      "screen_id": "au-supermarket-self-checkout.payment.screen2",
      "locale": "zh-Hans",
      "prompt": "Select how you would like to pay",
      "choices": {
        "a": "选择付款方式",
        "b": "确认付款已完成",
        "c": "输入银行卡密码"
      },
      "position_to_choice_id": {
        "A": "c",
        "B": "a",
        "C": "b"
      },
      "correct_internal": "a",
      "after_correct_case": "商品已扫描，你想用卡付款。",
      "after_correct_example": "选择卡片付款",
      "feedback": {
        "b": "注意画面要求现在做什么。",
        "c": "注意画面是在选择方式，还是输入资料。",
        "correct": "画面要求选择付款方式；想用卡可选 Card。"
      },
      "source_svg_sha256": "c5528771b82148f621a90d4588167047cf72dc23b866efc6aa0065874c737c39"
    },
    {
      "question_id": "au-supermarket-self-checkout.payment",
      "variant": 2,
      "screen_id": "au-supermarket-self-checkout.payment.screen2",
      "locale": "zh-Hant",
      "prompt": "Select how you would like to pay",
      "choices": {
        "a": "選擇付款方式",
        "b": "確認付款已完成",
        "c": "輸入卡片密碼"
      },
      "position_to_choice_id": {
        "A": "c",
        "B": "a",
        "C": "b"
      },
      "correct_internal": "a",
      "after_correct_case": "商品已掃描，你想用卡付款。",
      "after_correct_example": "選擇卡片付款",
      "feedback": {
        "b": "注意畫面要求現在做什麼。",
        "c": "注意畫面是在選擇方式，還是輸入資料。",
        "correct": "畫面要求選擇付款方式；想用卡可選 Card。"
      },
      "source_svg_sha256": "ff4b85ead3818c333d39f31bd2e04891397768b66fbee03b450c21176772f9c4"
    },
    {
      "question_id": "au-supermarket-self-checkout.payment",
      "variant": 3,
      "screen_id": "au-supermarket-self-checkout.payment.screen3",
      "locale": "zh-Hans",
      "prompt": "Payment method: choose one",
      "choices": {
        "a": "选择付款方式",
        "b": "确认付款已完成",
        "c": "输入银行卡密码"
      },
      "position_to_choice_id": {
        "A": "a",
        "B": "b",
        "C": "c"
      },
      "correct_internal": "a",
      "after_correct_case": "商品已扫描，你想用卡付款。",
      "after_correct_example": "选择卡片付款",
      "feedback": {
        "b": "注意画面要求现在做什么。",
        "c": "注意画面是在选择方式，还是输入资料。",
        "correct": "画面要求选择付款方式；想用卡可选 Card。"
      },
      "source_svg_sha256": "d7874becc47b8cac9403bdd8d2008fe6121e052f4c6f8da9ac6392645e984229"
    },
    {
      "question_id": "au-supermarket-self-checkout.payment",
      "variant": 3,
      "screen_id": "au-supermarket-self-checkout.payment.screen3",
      "locale": "zh-Hant",
      "prompt": "Payment method: choose one",
      "choices": {
        "a": "選擇付款方式",
        "b": "確認付款已完成",
        "c": "輸入卡片密碼"
      },
      "position_to_choice_id": {
        "A": "a",
        "B": "b",
        "C": "c"
      },
      "correct_internal": "a",
      "after_correct_case": "商品已掃描，你想用卡付款。",
      "after_correct_example": "選擇卡片付款",
      "feedback": {
        "b": "注意畫面要求現在做什麼。",
        "c": "注意畫面是在選擇方式，還是輸入資料。",
        "correct": "畫面要求選擇付款方式；想用卡可選 Card。"
      },
      "source_svg_sha256": "7c9f09419458cbdb64761c4d5e45d5b8fa57805eaaa8a3cc366f070a37cb2507"
    },
    {
      "question_id": "au-supermarket-self-checkout.unexpected",
      "variant": 1,
      "screen_id": "au-supermarket-self-checkout.unexpected.screen1",
      "locale": "zh-Hans",
      "prompt": "Unexpected item in bagging area. Please wait for assistance.",
      "choices": {
        "a": "等待店员协助",
        "b": "自行取消所有商品",
        "c": "直接付款离开"
      },
      "position_to_choice_id": {
        "A": "c",
        "B": "a",
        "C": "b"
      },
      "correct_internal": "a",
      "after_correct_case": "机器暂停，店员就在旁边。",
      "after_correct_example": "等待店员处理",
      "feedback": {
        "b": "注意画面要求你先做什么。",
        "c": "注意画面要求你先做什么。",
        "correct": "等待店员协助。"
      },
      "source_svg_sha256": "420f4b6c3ad88d5964bbe0976aba1b58aac48a1e89441450f126b1151647300d"
    },
    {
      "question_id": "au-supermarket-self-checkout.unexpected",
      "variant": 1,
      "screen_id": "au-supermarket-self-checkout.unexpected.screen1",
      "locale": "zh-Hant",
      "prompt": "Unexpected item in bagging area. Please wait for assistance.",
      "choices": {
        "a": "等待店員協助",
        "b": "自行取消所有商品",
        "c": "直接付款離開"
      },
      "position_to_choice_id": {
        "A": "c",
        "B": "a",
        "C": "b"
      },
      "correct_internal": "a",
      "after_correct_case": "機器暫停，店員就在旁邊。",
      "after_correct_example": "等待店員處理",
      "feedback": {
        "b": "注意畫面要求你先做什麼。",
        "c": "注意畫面要求你先做什麼。",
        "correct": "等待店員協助。"
      },
      "source_svg_sha256": "965281ce505f643aed4d00d350f09f5911f51fafe1d452c89a84fa6bb3756b42"
    },
    {
      "question_id": "au-supermarket-self-checkout.unexpected",
      "variant": 2,
      "screen_id": "au-supermarket-self-checkout.unexpected.screen2",
      "locale": "zh-Hans",
      "prompt": "Unexpected item. Please wait for a team member.",
      "choices": {
        "a": "等待店员协助",
        "b": "自行取消所有商品",
        "c": "直接付款离开"
      },
      "position_to_choice_id": {
        "A": "a",
        "B": "b",
        "C": "c"
      },
      "correct_internal": "a",
      "after_correct_case": "机器暂停，店员就在旁边。",
      "after_correct_example": "等待店员处理",
      "feedback": {
        "b": "注意画面要求你先做什么。",
        "c": "注意画面要求你先做什么。",
        "correct": "等待店员协助。"
      },
      "source_svg_sha256": "83f53a3fdb69f7d6cb75ba3acf400bea5eef40fa020fb46a9de5518aa62eaffb"
    },
    {
      "question_id": "au-supermarket-self-checkout.unexpected",
      "variant": 2,
      "screen_id": "au-supermarket-self-checkout.unexpected.screen2",
      "locale": "zh-Hant",
      "prompt": "Unexpected item. Please wait for a team member.",
      "choices": {
        "a": "等待店員協助",
        "b": "自行取消所有商品",
        "c": "直接付款離開"
      },
      "position_to_choice_id": {
        "A": "a",
        "B": "b",
        "C": "c"
      },
      "correct_internal": "a",
      "after_correct_case": "機器暫停，店員就在旁邊。",
      "after_correct_example": "等待店員處理",
      "feedback": {
        "b": "注意畫面要求你先做什麼。",
        "c": "注意畫面要求你先做什麼。",
        "correct": "等待店員協助。"
      },
      "source_svg_sha256": "491d03161ed681fc1e62f4612481b595bdbd404c4640055bbba97e59e0c6902d"
    },
    {
      "question_id": "au-supermarket-self-checkout.unexpected",
      "variant": 3,
      "screen_id": "au-supermarket-self-checkout.unexpected.screen3",
      "locale": "zh-Hans",
      "prompt": "Please wait for staff: unexpected item in bagging area.",
      "choices": {
        "a": "等待店员协助",
        "b": "自行取消所有商品",
        "c": "直接付款离开"
      },
      "position_to_choice_id": {
        "A": "b",
        "B": "c",
        "C": "a"
      },
      "correct_internal": "a",
      "after_correct_case": "机器暂停，店员就在旁边。",
      "after_correct_example": "等待店员处理",
      "feedback": {
        "b": "注意画面要求你先做什么。",
        "c": "注意画面要求你先做什么。",
        "correct": "等待店员协助。"
      },
      "source_svg_sha256": "e326297324e866a4c797497216249040580192da3990c8490d9b19a0910fbd45"
    },
    {
      "question_id": "au-supermarket-self-checkout.unexpected",
      "variant": 3,
      "screen_id": "au-supermarket-self-checkout.unexpected.screen3",
      "locale": "zh-Hant",
      "prompt": "Please wait for staff: unexpected item in bagging area.",
      "choices": {
        "a": "等待店員協助",
        "b": "自行取消所有商品",
        "c": "直接付款離開"
      },
      "position_to_choice_id": {
        "A": "b",
        "B": "c",
        "C": "a"
      },
      "correct_internal": "a",
      "after_correct_case": "機器暫停，店員就在旁邊。",
      "after_correct_example": "等待店員處理",
      "feedback": {
        "b": "注意畫面要求你先做什麼。",
        "c": "注意畫面要求你先做什麼。",
        "correct": "等待店員協助。"
      },
      "source_svg_sha256": "ca85c6f9b5b53b5c7e059d8054b33cea8dc9d5c5a8b0fb7dfa24eee161667ae0"
    }
  ]
}
```

## 澳洲日文字幕：已採用版本限定

使用者原始匯出之日文文字 accept，僅限下列題 ID、來源版本、音軌索引或畫面版；收件 SHA `81e2b37945974570040793cc14b6729e97b0aa06df9963daeb763bde0debe4ba`。不得自動移轉到其他題版或較新實景；原候選的待審標籤由此同版收件覆蓋，其餘權利、母語、時序與 App 不因此通過。畫面文字先維持答後及時序封鎖；未核對音訊播放，既有免重聽保持原範圍。

```json
[
  {
    "question_id": "au-supermarket-self-checkout.loyalty",
    "source_version": "0a5fbcadb3085d813fad5878c639b0bd60dd31b08eee40e045f7333b7341c0ca",
    "type": null,
    "audio_index": null,
    "variant": 1,
    "original_text": "Scan your loyalty card or select Skip",
    "ja_accepted": "会員カードをスキャンするか、「スキップ」を選んでください。",
    "source_pointer": "/entries/3/prompt",
    "audio_sha256": null,
    "source_image_sha256": "b90fdf5dec2bfbc7d37e5d0ffdd9dd507bb3bd2e0122b5ab38ace4fcaa79f92b",
    "review_file": "tuji-au-ja-screen-after-review-v1.json",
    "review_sha256": "b22f681783db9e4f2fa0aeea0fd49195977b1ef528f19ee5618be9bfbd342cde",
    "candidate_sha256": "3eacaecc019474c26cb77fed4d8f5683035faaa99afbb35496684c1fe7a61c48",
    "timing_source": "after_correct_only_candidate_not_wired",
    "decision": "accept"
  },
  {
    "question_id": "au-supermarket-self-checkout.loyalty",
    "source_version": "0a5fbcadb3085d813fad5878c639b0bd60dd31b08eee40e045f7333b7341c0ca",
    "type": null,
    "audio_index": null,
    "variant": 2,
    "original_text": "Scan loyalty card / Skip",
    "ja_accepted": "会員カードをスキャン／スキップ",
    "source_pointer": "/entries/5/prompt",
    "audio_sha256": null,
    "source_image_sha256": "785a46a146663803947cb64feacd0598303614ef59475684fc5e7bff7727d1fd",
    "review_file": "tuji-au-ja-screen-after-review-v1.json",
    "review_sha256": "b22f681783db9e4f2fa0aeea0fd49195977b1ef528f19ee5618be9bfbd342cde",
    "candidate_sha256": "3eacaecc019474c26cb77fed4d8f5683035faaa99afbb35496684c1fe7a61c48",
    "timing_source": "after_correct_only_candidate_not_wired",
    "decision": "accept"
  },
  {
    "question_id": "au-supermarket-self-checkout.loyalty",
    "source_version": "0a5fbcadb3085d813fad5878c639b0bd60dd31b08eee40e045f7333b7341c0ca",
    "type": null,
    "audio_index": null,
    "variant": 3,
    "original_text": "Loyalty card: scan or skip",
    "ja_accepted": "会員カード：スキャンまたはスキップ",
    "source_pointer": "/entries/7/prompt",
    "audio_sha256": null,
    "source_image_sha256": "138ae18b80d2b53733a303210af13defe493bd97e6b13286c6045504516f2db7",
    "review_file": "tuji-au-ja-screen-after-review-v1.json",
    "review_sha256": "b22f681783db9e4f2fa0aeea0fd49195977b1ef528f19ee5618be9bfbd342cde",
    "candidate_sha256": "3eacaecc019474c26cb77fed4d8f5683035faaa99afbb35496684c1fe7a61c48",
    "timing_source": "after_correct_only_candidate_not_wired",
    "decision": "accept"
  },
  {
    "question_id": "au-supermarket-self-checkout.bagging",
    "source_version": "8a36ecc754e39740296483d91ef8d2ec71d2eb0984ca8880efec3045d0706c98",
    "type": null,
    "audio_index": null,
    "variant": 1,
    "original_text": "Place item in bagging area",
    "ja_accepted": "商品を袋詰めエリアに置いてください。",
    "source_pointer": "/entries/9/prompt",
    "audio_sha256": null,
    "source_image_sha256": "48640bd5aca729408ebec267cd413ea4affd4fb58823f33841f3e9a96a99229c",
    "review_file": "tuji-au-ja-screen-after-review-v1.json",
    "review_sha256": "b22f681783db9e4f2fa0aeea0fd49195977b1ef528f19ee5618be9bfbd342cde",
    "candidate_sha256": "3eacaecc019474c26cb77fed4d8f5683035faaa99afbb35496684c1fe7a61c48",
    "timing_source": "after_correct_only_candidate_not_wired",
    "decision": "accept"
  },
  {
    "question_id": "au-supermarket-self-checkout.bagging",
    "source_version": "8a36ecc754e39740296483d91ef8d2ec71d2eb0984ca8880efec3045d0706c98",
    "type": null,
    "audio_index": null,
    "variant": 2,
    "original_text": "Put the item in the bagging area",
    "ja_accepted": "商品を袋詰めエリアに置いてください。",
    "source_pointer": "/entries/11/prompt",
    "audio_sha256": null,
    "source_image_sha256": "776ad6eda6071e8e8d4181c72198938e673c656e229a9a5a0477c908c2e6a17f",
    "review_file": "tuji-au-ja-screen-after-review-v1.json",
    "review_sha256": "b22f681783db9e4f2fa0aeea0fd49195977b1ef528f19ee5618be9bfbd342cde",
    "candidate_sha256": "3eacaecc019474c26cb77fed4d8f5683035faaa99afbb35496684c1fe7a61c48",
    "timing_source": "after_correct_only_candidate_not_wired",
    "decision": "accept"
  },
  {
    "question_id": "au-supermarket-self-checkout.bagging",
    "source_version": "8a36ecc754e39740296483d91ef8d2ec71d2eb0984ca8880efec3045d0706c98",
    "type": null,
    "audio_index": null,
    "variant": 3,
    "original_text": "Please place your item in the bagging area",
    "ja_accepted": "商品を袋詰めエリアに置いてください。",
    "source_pointer": "/entries/13/prompt",
    "audio_sha256": null,
    "source_image_sha256": "3361879697c6b4408c21e504014376ccd506d1fee13d27fc5294fdb66648f084",
    "review_file": "tuji-au-ja-screen-after-review-v1.json",
    "review_sha256": "b22f681783db9e4f2fa0aeea0fd49195977b1ef528f19ee5618be9bfbd342cde",
    "candidate_sha256": "3eacaecc019474c26cb77fed4d8f5683035faaa99afbb35496684c1fe7a61c48",
    "timing_source": "after_correct_only_candidate_not_wired",
    "decision": "accept"
  },
  {
    "question_id": "au-supermarket-self-checkout.unexpected",
    "source_version": "2d264be0c6a3415cf8b0a77850d5821a494f9a0beb694c5be1c5bec5c7b89c68",
    "type": null,
    "audio_index": null,
    "variant": 1,
    "original_text": "Unexpected item in bagging area. Please wait for assistance.",
    "ja_accepted": "袋詰めエリアに予期しない商品があります。係員の対応をお待ちください。",
    "source_pointer": "/entries/15/prompt",
    "audio_sha256": null,
    "source_image_sha256": "965281ce505f643aed4d00d350f09f5911f51fafe1d452c89a84fa6bb3756b42",
    "review_file": "tuji-au-ja-screen-after-review-v1.json",
    "review_sha256": "b22f681783db9e4f2fa0aeea0fd49195977b1ef528f19ee5618be9bfbd342cde",
    "candidate_sha256": "3eacaecc019474c26cb77fed4d8f5683035faaa99afbb35496684c1fe7a61c48",
    "timing_source": "after_correct_only_candidate_not_wired",
    "decision": "accept"
  },
  {
    "question_id": "au-supermarket-self-checkout.unexpected",
    "source_version": "2d264be0c6a3415cf8b0a77850d5821a494f9a0beb694c5be1c5bec5c7b89c68",
    "type": null,
    "audio_index": null,
    "variant": 2,
    "original_text": "Unexpected item. Please wait for a team member.",
    "ja_accepted": "予期しない商品があります。係員をお待ちください。",
    "source_pointer": "/entries/17/prompt",
    "audio_sha256": null,
    "source_image_sha256": "491d03161ed681fc1e62f4612481b595bdbd404c4640055bbba97e59e0c6902d",
    "review_file": "tuji-au-ja-screen-after-review-v1.json",
    "review_sha256": "b22f681783db9e4f2fa0aeea0fd49195977b1ef528f19ee5618be9bfbd342cde",
    "candidate_sha256": "3eacaecc019474c26cb77fed4d8f5683035faaa99afbb35496684c1fe7a61c48",
    "timing_source": "after_correct_only_candidate_not_wired",
    "decision": "accept"
  },
  {
    "question_id": "au-supermarket-self-checkout.unexpected",
    "source_version": "2d264be0c6a3415cf8b0a77850d5821a494f9a0beb694c5be1c5bec5c7b89c68",
    "type": null,
    "audio_index": null,
    "variant": 3,
    "original_text": "Please wait for staff: unexpected item in bagging area.",
    "ja_accepted": "袋詰めエリアに予期しない商品があります。係員をお待ちください。",
    "source_pointer": "/entries/19/prompt",
    "audio_sha256": null,
    "source_image_sha256": "ca85c6f9b5b53b5c7e059d8054b33cea8dc9d5c5a8b0fb7dfa24eee161667ae0",
    "review_file": "tuji-au-ja-screen-after-review-v1.json",
    "review_sha256": "b22f681783db9e4f2fa0aeea0fd49195977b1ef528f19ee5618be9bfbd342cde",
    "candidate_sha256": "3eacaecc019474c26cb77fed4d8f5683035faaa99afbb35496684c1fe7a61c48",
    "timing_source": "after_correct_only_candidate_not_wired",
    "decision": "accept"
  },
  {
    "question_id": "au-supermarket-self-checkout.bags",
    "source_version": "c3111b70d0686796254f5736c11e7df82139bce9dcc67792c9de0671515f2a26",
    "type": null,
    "audio_index": null,
    "variant": 1,
    "original_text": "How many bags did you use?",
    "ja_accepted": "袋を何枚使いましたか。",
    "source_pointer": "/entries/21/prompt",
    "audio_sha256": null,
    "source_image_sha256": "9cb0ff107b9dbb61758ea3d01c93a08939c1adf144971dae3d1a4c715c6a365b",
    "review_file": "tuji-au-ja-screen-after-review-v1.json",
    "review_sha256": "b22f681783db9e4f2fa0aeea0fd49195977b1ef528f19ee5618be9bfbd342cde",
    "candidate_sha256": "3eacaecc019474c26cb77fed4d8f5683035faaa99afbb35496684c1fe7a61c48",
    "timing_source": "after_correct_only_candidate_not_wired",
    "decision": "accept"
  },
  {
    "question_id": "au-supermarket-self-checkout.bags",
    "source_version": "c3111b70d0686796254f5736c11e7df82139bce9dcc67792c9de0671515f2a26",
    "type": null,
    "audio_index": null,
    "variant": 2,
    "original_text": "Select number of bags used",
    "ja_accepted": "使用した袋の枚数を選んでください。",
    "source_pointer": "/entries/23/prompt",
    "audio_sha256": null,
    "source_image_sha256": "97ac6313e34eb6849c50a85973af59d40cba50c82c853b1f1836c83b795c531d",
    "review_file": "tuji-au-ja-screen-after-review-v1.json",
    "review_sha256": "b22f681783db9e4f2fa0aeea0fd49195977b1ef528f19ee5618be9bfbd342cde",
    "candidate_sha256": "3eacaecc019474c26cb77fed4d8f5683035faaa99afbb35496684c1fe7a61c48",
    "timing_source": "after_correct_only_candidate_not_wired",
    "decision": "accept"
  },
  {
    "question_id": "au-supermarket-self-checkout.bags",
    "source_version": "c3111b70d0686796254f5736c11e7df82139bce9dcc67792c9de0671515f2a26",
    "type": null,
    "audio_index": null,
    "variant": 3,
    "original_text": "Bags used: select quantity",
    "ja_accepted": "使用した袋：枚数を選択",
    "source_pointer": "/entries/25/prompt",
    "audio_sha256": null,
    "source_image_sha256": "b09e175fb1a6049917a7292945f5e2b8c1bc3f44a5731414dfeca40636f7926c",
    "review_file": "tuji-au-ja-screen-after-review-v1.json",
    "review_sha256": "b22f681783db9e4f2fa0aeea0fd49195977b1ef528f19ee5618be9bfbd342cde",
    "candidate_sha256": "3eacaecc019474c26cb77fed4d8f5683035faaa99afbb35496684c1fe7a61c48",
    "timing_source": "after_correct_only_candidate_not_wired",
    "decision": "accept"
  },
  {
    "question_id": "au-supermarket-self-checkout.payment",
    "source_version": "efe9d3afc06d85184db8561797b5384bff872d4fa2a0d0b68b6c1f75967f1f5f",
    "type": null,
    "audio_index": null,
    "variant": 1,
    "original_text": "Choose a payment method",
    "ja_accepted": "支払い方法を選んでください。",
    "source_pointer": "/entries/27/prompt",
    "audio_sha256": null,
    "source_image_sha256": "7114ef2586ed81bb58e3ab7ac58cc43be90b8422ffbc8b4a24c609d013b4a4bd",
    "review_file": "tuji-au-ja-screen-after-review-v1.json",
    "review_sha256": "b22f681783db9e4f2fa0aeea0fd49195977b1ef528f19ee5618be9bfbd342cde",
    "candidate_sha256": "3eacaecc019474c26cb77fed4d8f5683035faaa99afbb35496684c1fe7a61c48",
    "timing_source": "after_correct_only_candidate_not_wired",
    "decision": "accept"
  },
  {
    "question_id": "au-supermarket-self-checkout.payment",
    "source_version": "efe9d3afc06d85184db8561797b5384bff872d4fa2a0d0b68b6c1f75967f1f5f",
    "type": null,
    "audio_index": null,
    "variant": 2,
    "original_text": "Select how you would like to pay",
    "ja_accepted": "支払い方法を選んでください。",
    "source_pointer": "/entries/29/prompt",
    "audio_sha256": null,
    "source_image_sha256": "ff4b85ead3818c333d39f31bd2e04891397768b66fbee03b450c21176772f9c4",
    "review_file": "tuji-au-ja-screen-after-review-v1.json",
    "review_sha256": "b22f681783db9e4f2fa0aeea0fd49195977b1ef528f19ee5618be9bfbd342cde",
    "candidate_sha256": "3eacaecc019474c26cb77fed4d8f5683035faaa99afbb35496684c1fe7a61c48",
    "timing_source": "after_correct_only_candidate_not_wired",
    "decision": "accept"
  },
  {
    "question_id": "au-supermarket-self-checkout.payment",
    "source_version": "efe9d3afc06d85184db8561797b5384bff872d4fa2a0d0b68b6c1f75967f1f5f",
    "type": null,
    "audio_index": null,
    "variant": 3,
    "original_text": "Payment method: choose one",
    "ja_accepted": "支払い方法：一つ選択",
    "source_pointer": "/entries/31/prompt",
    "audio_sha256": null,
    "source_image_sha256": "7c9f09419458cbdb64761c4d5e45d5b8fa57805eaaa8a3cc366f070a37cb2507",
    "review_file": "tuji-au-ja-screen-after-review-v1.json",
    "review_sha256": "b22f681783db9e4f2fa0aeea0fd49195977b1ef528f19ee5618be9bfbd342cde",
    "candidate_sha256": "3eacaecc019474c26cb77fed4d8f5683035faaa99afbb35496684c1fe7a61c48",
    "timing_source": "after_correct_only_candidate_not_wired",
    "decision": "accept"
  },
  {
    "question_id": "au-supermarket-self-checkout.help",
    "source_version": "5727e5adf63d9c76f3f264cf8279ce025a06f8c0261b74e9a79610472ca5be22",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Do you need a hand?",
    "ja_accepted": "お手伝いが必要ですか。",
    "source_pointer": "/5/scenes/2/questions/5/review_text/phrasings/0",
    "audio_sha256": "92bd8ff4f83cf1887872ea2f2d5aa1aefc98ad70a974a7a07d7934f296eb94e1",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-supermarket-subtitle-review-v1.json",
    "review_sha256": "348569219461a40a928da74a74ef3f329749db6a84aefae8ae0e0a4a529be2c9",
    "candidate_sha256": "bfb8ccab1eb09f10b970f72bc1cf2f4f7ed9d5a4279844f0732d8569a2e56771",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-supermarket-self-checkout.help",
    "source_version": "5727e5adf63d9c76f3f264cf8279ce025a06f8c0261b74e9a79610472ca5be22",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Can I help you with that?",
    "ja_accepted": "お手伝いしましょうか。",
    "source_pointer": "/5/scenes/2/questions/5/review_text/phrasings/1",
    "audio_sha256": "cc48032d47511cf1e66d213fb710296d39acce48b5d49ed3ca5d5e8be728d7da",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-supermarket-subtitle-review-v1.json",
    "review_sha256": "348569219461a40a928da74a74ef3f329749db6a84aefae8ae0e0a4a529be2c9",
    "candidate_sha256": "bfb8ccab1eb09f10b970f72bc1cf2f4f7ed9d5a4279844f0732d8569a2e56771",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-supermarket-self-checkout.help",
    "source_version": "5727e5adf63d9c76f3f264cf8279ce025a06f8c0261b74e9a79610472ca5be22",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Would you like some help?",
    "ja_accepted": "お手伝いしましょうか。",
    "source_pointer": "/5/scenes/2/questions/5/review_text/phrasings/2",
    "audio_sha256": "38560ac3121fe04e37bbde3d953f4827c74a40bbff74472565ff27063217f816",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-supermarket-subtitle-review-v1.json",
    "review_sha256": "348569219461a40a928da74a74ef3f329749db6a84aefae8ae0e0a4a529be2c9",
    "candidate_sha256": "bfb8ccab1eb09f10b970f72bc1cf2f4f7ed9d5a4279844f0732d8569a2e56771",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-supermarket-self-checkout.help",
    "source_version": "5727e5adf63d9c76f3f264cf8279ce025a06f8c0261b74e9a79610472ca5be22",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Yes, please.",
    "ja_accepted": "はい、お願いします。",
    "source_pointer": "/5/scenes/2/questions/5/review_text/response/spoken_en_AU",
    "audio_sha256": "1d71e0ad2a841274d28f1df5d496e2e085f126c04ed825b50ec6ea1099653974",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-supermarket-subtitle-review-v1.json",
    "review_sha256": "348569219461a40a928da74a74ef3f329749db6a84aefae8ae0e0a4a529be2c9",
    "candidate_sha256": "bfb8ccab1eb09f10b970f72bc1cf2f4f7ed9d5a4279844f0732d8569a2e56771",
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
    "question_id": "au-supermarket-self-checkout.help",
    "source_version": "5727e5adf63d9c76f3f264cf8279ce025a06f8c0261b74e9a79610472ca5be22",
    "review_version_sha256": "4ccdaced9f89f9880ba6e4c56a11a138f8fa099471512946ab14e489667bf2ba",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-supermarket-help-realistic-v2-review.json",
    "original_sha256": "56a2a6285bfec7f87e43ce8fc5cdd33dcc6619804af80b50911930738b463ae3",
    "page": "au-supermarket-help-realistic-v2-2026-12-04",
    "page_data_sha256": "79727220a872737c05d7c498548cd360ea6ecab626c9a69ba746246b30d48f5d",
    "page_manifest_sha256": "ffa2f07c5bb1da6edd3f6969ebd25fa3645af2db927c5c026455444a26b644e0",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  }
]
```

## 12/03 同版題級原始收件

逐題固定來源、版本、原始匯出及同版狀態；原件 SHA `a712c6d8bfa5a8ce15126dc15db92fc8657193b2a502d2c41eb5cf0d824101c5`、清冊 SHA `6c566afc5df7f5835ad77f1e94d08185a4f93f83109efb5a6eb2ebb0cb19332f`、8766 快照 SHA `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。可採用僅限原題級及該版，未記逐語檢視；僅舊版表示此快照未見同版收件，不代表未審或拒絕。較新收件可覆蓋此歷史狀態，不能倒退套用；引用媒體雜湊不等於新增音訊採用或可重用權利。

```json
[
  {
    "question_id": "au-supermarket-self-checkout.loyalty",
    "batch": "scenes-au-travel-01",
    "source_path": "scenes-au-travel-01/draft-v6.json",
    "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
    "version_sha256": "0a5fbcadb3085d813fad5878c639b0bd60dd31b08eee40e045f7333b7341c0ca",
    "same_version_status": "僅舊版",
    "same_version_original_records": [],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "images",
        "label": "第 1 版 zh-Hant（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/f2967984eec998434aee6a07a8c2484488e5c3e59c51065b8110ea0c293bd12e.svg",
        "sha256": "f2967984eec998434aee6a07a8c2484488e5c3e59c51065b8110ea0c293bd12e",
        "actual_sha256": "f2967984eec998434aee6a07a8c2484488e5c3e59c51065b8110ea0c293bd12e",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 1 版 zh-Hans（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/dc54725e34fbf483ec79ae3b20c29365649791be703edf95ac9381f55a4b3b39.svg",
        "sha256": "dc54725e34fbf483ec79ae3b20c29365649791be703edf95ac9381f55a4b3b39",
        "actual_sha256": "dc54725e34fbf483ec79ae3b20c29365649791be703edf95ac9381f55a4b3b39",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 2 版 zh-Hant（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/a91c3a81ef7535e0f76b877a6f8a7a6912703c506f117a7c1f93b7dac80ddf14.svg",
        "sha256": "a91c3a81ef7535e0f76b877a6f8a7a6912703c506f117a7c1f93b7dac80ddf14",
        "actual_sha256": "a91c3a81ef7535e0f76b877a6f8a7a6912703c506f117a7c1f93b7dac80ddf14",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 2 版 zh-Hans（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/8883e454a6a03fe688cfa67bd022bcf480156f90e2752b03e1a76df88b58a2d0.svg",
        "sha256": "8883e454a6a03fe688cfa67bd022bcf480156f90e2752b03e1a76df88b58a2d0",
        "actual_sha256": "8883e454a6a03fe688cfa67bd022bcf480156f90e2752b03e1a76df88b58a2d0",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 3 版 zh-Hant（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/d7ce9a9b72beb3952bc37701d4a8ed8493133e1ff5d091bf06b6f0e186284d55.svg",
        "sha256": "d7ce9a9b72beb3952bc37701d4a8ed8493133e1ff5d091bf06b6f0e186284d55",
        "actual_sha256": "d7ce9a9b72beb3952bc37701d4a8ed8493133e1ff5d091bf06b6f0e186284d55",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 3 版 zh-Hans（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/77c50172c4f790314ecc5b1a35ec7a9d5809ad33ed123bb573c6e20fd13ccc9b.svg",
        "sha256": "77c50172c4f790314ecc5b1a35ec7a9d5809ad33ed123bb573c6e20fd13ccc9b",
        "actual_sha256": "77c50172c4f790314ecc5b1a35ec7a9d5809ad33ed123bb573c6e20fd13ccc9b",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-supermarket-self-checkout.bagging",
    "batch": "scenes-au-travel-01",
    "source_path": "scenes-au-travel-01/draft-v6.json",
    "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
    "version_sha256": "8a36ecc754e39740296483d91ef8d2ec71d2eb0984ca8880efec3045d0706c98",
    "same_version_status": "僅舊版",
    "same_version_original_records": [],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "images",
        "label": "第 1 版 zh-Hant（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/f0b01f14afe0aa17eb980e22bd5e3cfc2251614e52c3f95692f051ee34feb96e.svg",
        "sha256": "f0b01f14afe0aa17eb980e22bd5e3cfc2251614e52c3f95692f051ee34feb96e",
        "actual_sha256": "f0b01f14afe0aa17eb980e22bd5e3cfc2251614e52c3f95692f051ee34feb96e",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 1 版 zh-Hans（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/9a7b74c879d6a129351e481df5656e01e2e10c350fdbf5f2e3cd4b8d5f0db256.svg",
        "sha256": "9a7b74c879d6a129351e481df5656e01e2e10c350fdbf5f2e3cd4b8d5f0db256",
        "actual_sha256": "9a7b74c879d6a129351e481df5656e01e2e10c350fdbf5f2e3cd4b8d5f0db256",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 2 版 zh-Hant（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/15a98bf82b83d774cedb7076cb022bb212a3645f2a409c025308a95e43115ac5.svg",
        "sha256": "15a98bf82b83d774cedb7076cb022bb212a3645f2a409c025308a95e43115ac5",
        "actual_sha256": "15a98bf82b83d774cedb7076cb022bb212a3645f2a409c025308a95e43115ac5",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 2 版 zh-Hans（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/55163a168801f430eebf7a1f98e669f1151870fda46021d84c003d24b02a75b1.svg",
        "sha256": "55163a168801f430eebf7a1f98e669f1151870fda46021d84c003d24b02a75b1",
        "actual_sha256": "55163a168801f430eebf7a1f98e669f1151870fda46021d84c003d24b02a75b1",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 3 版 zh-Hant（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/8e7bface149bad57212e546c21372e257bb5dcbba9cd70c904f24dea014d6fa6.svg",
        "sha256": "8e7bface149bad57212e546c21372e257bb5dcbba9cd70c904f24dea014d6fa6",
        "actual_sha256": "8e7bface149bad57212e546c21372e257bb5dcbba9cd70c904f24dea014d6fa6",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 3 版 zh-Hans（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/a3e6436463cd5eb8434e589ba476c6d7122acd37243b48bd8ce884efef54a995.svg",
        "sha256": "a3e6436463cd5eb8434e589ba476c6d7122acd37243b48bd8ce884efef54a995",
        "actual_sha256": "a3e6436463cd5eb8434e589ba476c6d7122acd37243b48bd8ce884efef54a995",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-supermarket-self-checkout.unexpected",
    "batch": "scenes-au-travel-01",
    "source_path": "scenes-au-travel-01/draft-v6.json",
    "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
    "version_sha256": "2d264be0c6a3415cf8b0a77850d5821a494f9a0beb694c5be1c5bec5c7b89c68",
    "same_version_status": "僅舊版",
    "same_version_original_records": [],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "images",
        "label": "第 1 版 zh-Hant（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/7d99142553d22efabcfd13f5f2554c5f7922ad1f4de159427efd891cdd9b6455.svg",
        "sha256": "7d99142553d22efabcfd13f5f2554c5f7922ad1f4de159427efd891cdd9b6455",
        "actual_sha256": "7d99142553d22efabcfd13f5f2554c5f7922ad1f4de159427efd891cdd9b6455",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 1 版 zh-Hans（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/56d375db6f317c16f1240463dfb19a1b428f041991098e4439b32b8886f315ef.svg",
        "sha256": "56d375db6f317c16f1240463dfb19a1b428f041991098e4439b32b8886f315ef",
        "actual_sha256": "56d375db6f317c16f1240463dfb19a1b428f041991098e4439b32b8886f315ef",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 2 版 zh-Hant（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/29ad59b82b49ab86a3e79db701a1d8dc988bb52f835cce96ef9f39448a812216.svg",
        "sha256": "29ad59b82b49ab86a3e79db701a1d8dc988bb52f835cce96ef9f39448a812216",
        "actual_sha256": "29ad59b82b49ab86a3e79db701a1d8dc988bb52f835cce96ef9f39448a812216",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 2 版 zh-Hans（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/9b0f3329a192d78e716091da01320ff610af02808f6819512d893f837dc81071.svg",
        "sha256": "9b0f3329a192d78e716091da01320ff610af02808f6819512d893f837dc81071",
        "actual_sha256": "9b0f3329a192d78e716091da01320ff610af02808f6819512d893f837dc81071",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 3 版 zh-Hant（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/52849dbf75869412138c4d61b6887445d3fec7d50bc546c420134af135b3148c.svg",
        "sha256": "52849dbf75869412138c4d61b6887445d3fec7d50bc546c420134af135b3148c",
        "actual_sha256": "52849dbf75869412138c4d61b6887445d3fec7d50bc546c420134af135b3148c",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 3 版 zh-Hans（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/6283f8c058cbf99b907fb992a331fa15208f901c2919500f2662abc73e5106d1.svg",
        "sha256": "6283f8c058cbf99b907fb992a331fa15208f901c2919500f2662abc73e5106d1",
        "actual_sha256": "6283f8c058cbf99b907fb992a331fa15208f901c2919500f2662abc73e5106d1",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-supermarket-self-checkout.bags",
    "batch": "scenes-au-travel-01",
    "source_path": "scenes-au-travel-01/draft-v6.json",
    "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
    "version_sha256": "c3111b70d0686796254f5736c11e7df82139bce9dcc67792c9de0671515f2a26",
    "same_version_status": "僅舊版",
    "same_version_original_records": [],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "images",
        "label": "第 1 版 zh-Hant（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/98fb3f0de0ddb5f0259acca39008e9269e1ebf81e143e7136a264090d11c855a.svg",
        "sha256": "98fb3f0de0ddb5f0259acca39008e9269e1ebf81e143e7136a264090d11c855a",
        "actual_sha256": "98fb3f0de0ddb5f0259acca39008e9269e1ebf81e143e7136a264090d11c855a",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 1 版 zh-Hans（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/e1de65c3ae142158d7e8d414c8df650913bf69ac6c608853da4fa77fb74f65fe.svg",
        "sha256": "e1de65c3ae142158d7e8d414c8df650913bf69ac6c608853da4fa77fb74f65fe",
        "actual_sha256": "e1de65c3ae142158d7e8d414c8df650913bf69ac6c608853da4fa77fb74f65fe",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 2 版 zh-Hant（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/fafc53d03a607c8824942dc5391dac2b1f3873aa45b25d62cbd5ce6b80b039b4.svg",
        "sha256": "fafc53d03a607c8824942dc5391dac2b1f3873aa45b25d62cbd5ce6b80b039b4",
        "actual_sha256": "fafc53d03a607c8824942dc5391dac2b1f3873aa45b25d62cbd5ce6b80b039b4",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 2 版 zh-Hans（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/ede5c4fcfcb3a13932dbcc03a229118a578d50d04ea97516b817170b7bebbdb1.svg",
        "sha256": "ede5c4fcfcb3a13932dbcc03a229118a578d50d04ea97516b817170b7bebbdb1",
        "actual_sha256": "ede5c4fcfcb3a13932dbcc03a229118a578d50d04ea97516b817170b7bebbdb1",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 3 版 zh-Hant（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/8218cf08a90e03dc67f61e2bc932ca3d40f47da0b8d1e019627fe484fb59dd8c.svg",
        "sha256": "8218cf08a90e03dc67f61e2bc932ca3d40f47da0b8d1e019627fe484fb59dd8c",
        "actual_sha256": "8218cf08a90e03dc67f61e2bc932ca3d40f47da0b8d1e019627fe484fb59dd8c",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 3 版 zh-Hans（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/254b57ee66ef8da7ed3b0a8dfe31fbedc26f9a6f8c70856a39c5f3a16f0eabaa.svg",
        "sha256": "254b57ee66ef8da7ed3b0a8dfe31fbedc26f9a6f8c70856a39c5f3a16f0eabaa",
        "actual_sha256": "254b57ee66ef8da7ed3b0a8dfe31fbedc26f9a6f8c70856a39c5f3a16f0eabaa",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-supermarket-self-checkout.payment",
    "batch": "scenes-au-travel-01",
    "source_path": "scenes-au-travel-01/draft-v6.json",
    "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
    "version_sha256": "efe9d3afc06d85184db8561797b5384bff872d4fa2a0d0b68b6c1f75967f1f5f",
    "same_version_status": "僅舊版",
    "same_version_original_records": [],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "images",
        "label": "第 1 版 zh-Hant（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/03dd9d119e145eb1c82423f6f1d80937b1e317e29a5b68e07044cc3889a8d09e.svg",
        "sha256": "03dd9d119e145eb1c82423f6f1d80937b1e317e29a5b68e07044cc3889a8d09e",
        "actual_sha256": "03dd9d119e145eb1c82423f6f1d80937b1e317e29a5b68e07044cc3889a8d09e",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 1 版 zh-Hans（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/352cd2b86eb004de12150dcb7c3331156056f381fc119717731928bdceff7e6d.svg",
        "sha256": "352cd2b86eb004de12150dcb7c3331156056f381fc119717731928bdceff7e6d",
        "actual_sha256": "352cd2b86eb004de12150dcb7c3331156056f381fc119717731928bdceff7e6d",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 2 版 zh-Hant（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/70a224f464ad8ad8551edd8074178b88eedfc2225dbf7fa3745006d61d691770.svg",
        "sha256": "70a224f464ad8ad8551edd8074178b88eedfc2225dbf7fa3745006d61d691770",
        "actual_sha256": "70a224f464ad8ad8551edd8074178b88eedfc2225dbf7fa3745006d61d691770",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 2 版 zh-Hans（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/c0335ad1250a5842b1b07631af3219d1904e2cbc5db110708a0504505bfc7813.svg",
        "sha256": "c0335ad1250a5842b1b07631af3219d1904e2cbc5db110708a0504505bfc7813",
        "actual_sha256": "c0335ad1250a5842b1b07631af3219d1904e2cbc5db110708a0504505bfc7813",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 3 版 zh-Hant（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/0be0cccbbfb2f349bc594a922b82751e75207e23b9ef1c3d334abb9539ea8337.svg",
        "sha256": "0be0cccbbfb2f349bc594a922b82751e75207e23b9ef1c3d334abb9539ea8337",
        "actual_sha256": "0be0cccbbfb2f349bc594a922b82751e75207e23b9ef1c3d334abb9539ea8337",
        "match": true
      },
      {
        "kind": "images",
        "label": "第 3 版 zh-Hans（裁切舊選項）",
        "path": "scenes-three-audiences/screen-states-review-2026-12-02/assets/e6bf157d440eae9d86ed7b051853ee82668219b42dd808bed1c7a5b7672d2230.svg",
        "sha256": "e6bf157d440eae9d86ed7b051853ee82668219b42dd808bed1c7a5b7672d2230",
        "actual_sha256": "e6bf157d440eae9d86ed7b051853ee82668219b42dd808bed1c7a5b7672d2230",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-supermarket-self-checkout.help",
    "batch": "scenes-au-travel-01",
    "source_path": "scenes-au-travel-01/draft-v6.json",
    "source_sha256": "7eceb2894777adeaed60957f80b415e3eeb350282e34d11fd49970acd7ee7f74",
    "version_sha256": "5727e5adf63d9c76f3f264cf8279ce025a06f8c0261b74e9a79610472ca5be22",
    "same_version_status": "僅舊版",
    "same_version_original_records": [],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 Do you need a hand?",
        "path": "scenes-au-travel-01/audio-v2/dry/au-supermarket-self-checkout.help-p1.mp3",
        "sha256": "92bd8ff4f83cf1887872ea2f2d5aa1aefc98ad70a974a7a07d7934f296eb94e1",
        "actual_sha256": "92bd8ff4f83cf1887872ea2f2d5aa1aefc98ad70a974a7a07d7934f296eb94e1",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 Can I help you with that?",
        "path": "scenes-au-travel-01/audio-v2/dry/au-supermarket-self-checkout.help-p2.mp3",
        "sha256": "cc48032d47511cf1e66d213fb710296d39acce48b5d49ed3ca5d5e8be728d7da",
        "actual_sha256": "cc48032d47511cf1e66d213fb710296d39acce48b5d49ed3ca5d5e8be728d7da",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix Would you like some help?",
        "path": "scenes-au-travel-01/audio-v2/mix/au-supermarket-self-checkout.help-p3.mp3",
        "sha256": "38560ac3121fe04e37bbde3d953f4827c74a40bbff74472565ff27063217f816",
        "actual_sha256": "38560ac3121fe04e37bbde3d953f4827c74a40bbff74472565ff27063217f816",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-travel-01/audio-v2/dry/au-supermarket-self-checkout.help-response.mp3",
        "sha256": "1d71e0ad2a841274d28f1df5d496e2e085f126c04ed825b50ec6ea1099653974",
        "actual_sha256": "1d71e0ad2a841274d28f1df5d496e2e085f126c04ed825b50ec6ea1099653974",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-supermarket-self-checkout.help.before.zh-Hant.svg",
        "sha256": "aaae8a22e17055d892ae824a4a31a49c02963452c0db2e650545ba49e72543aa",
        "actual_sha256": "aaae8a22e17055d892ae824a4a31a49c02963452c0db2e650545ba49e72543aa",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-supermarket-self-checkout.help.after.zh-Hant.svg",
        "sha256": "5960e9daca88fe1910d8ed671b62885338815801d057159af3c6453208881e05",
        "actual_sha256": "5960e9daca88fe1910d8ed671b62885338815801d057159af3c6453208881e05",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-supermarket-self-checkout.help.before.zh-Hans.svg",
        "sha256": "25106a372f289323d70e8351a5600f6f86c3d94065af3c606114a666c79d24f7",
        "actual_sha256": "25106a372f289323d70e8351a5600f6f86c3d94065af3c606114a666c79d24f7",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-au-travel-01/visual-completion-v3-2026-12-02/au-supermarket-self-checkout.help.after.zh-Hans.svg",
        "sha256": "979d3fbde2bc436c12f75acca06159b263474abee299aa8a2d8e754dd9e6a7f9",
        "actual_sha256": "979d3fbde2bc436c12f75acca06159b263474abee299aa8a2d8e754dd9e6a7f9",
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
    "question_id": "au-supermarket-self-checkout.help",
    "baseline_version_sha256": "5727e5adf63d9c76f3f264cf8279ce025a06f8c0261b74e9a79610472ca5be22",
    "scope": "來源題版匹配；同版實景頁，非各語音／互動採用",
    "receipts": [
      {
        "receipt": {
          "question_id": "au-supermarket-self-checkout.help",
          "version_sha256": "4ccdaced9f89f9880ba6e4c56a11a138f8fa099471512946ab14e489667bf2ba",
          "source_version": "5727e5adf63d9c76f3f264cf8279ce025a06f8c0261b74e9a79610472ca5be22",
          "status": "可採用",
          "comment": "",
          "updated_at": "2026-12-07T04:49:15.253Z"
        },
        "original_export_sha256": "56a2a6285bfec7f87e43ce8fc5cdd33dcc6619804af80b50911930738b463ae3",
        "review_data_sha256": "79727220a872737c05d7c498548cd360ea6ecab626c9a69ba746246b30d48f5d",
        "review_data_path": "au-supermarket-help-realistic-v2-2026-12-04/data.json"
      }
    ],
    "reviewed_question": {
      "id": "au-supermarket-self-checkout.help",
      "batch": "scenes-au-travel-01",
      "context": {
        "zh-Hans": "机器暂停，店员走近。",
        "zh-Hant": "機器暫停，店員走近。"
      },
      "audio": [
        {
          "label": "p1 Do you need a hand?",
          "path": "scenes-au-travel-01/audio-v2/dry/au-supermarket-self-checkout.help-p1.mp3",
          "sha256": "92bd8ff4f83cf1887872ea2f2d5aa1aefc98ad70a974a7a07d7934f296eb94e1",
          "transcript_verified": "Do you need a hand?",
          "url": "/media/92bd8ff4f83cf1887872ea2f2d5aa1aefc98ad70a974a7a07d7934f296eb94e1"
        },
        {
          "label": "p2 Can I help you with that?",
          "path": "scenes-au-travel-01/audio-v2/dry/au-supermarket-self-checkout.help-p2.mp3",
          "sha256": "cc48032d47511cf1e66d213fb710296d39acce48b5d49ed3ca5d5e8be728d7da",
          "transcript_verified": "Can I help you with that?",
          "url": "/media/cc48032d47511cf1e66d213fb710296d39acce48b5d49ed3ca5d5e8be728d7da"
        },
        {
          "label": "p3_mix Would you like some help?",
          "path": "scenes-au-travel-01/audio-v2/mix/au-supermarket-self-checkout.help-p3.mp3",
          "sha256": "38560ac3121fe04e37bbde3d953f4827c74a40bbff74472565ff27063217f816",
          "transcript_verified": "Would you like some help?",
          "url": "/media/38560ac3121fe04e37bbde3d953f4827c74a40bbff74472565ff27063217f816"
        },
        {
          "label": "response",
          "path": "scenes-au-travel-01/audio-v2/dry/au-supermarket-self-checkout.help-response.mp3",
          "sha256": "1d71e0ad2a841274d28f1df5d496e2e085f126c04ed825b50ec6ea1099653974",
          "transcript_verified": "Yes, please.",
          "url": "/media/1d71e0ad2a841274d28f1df5d496e2e085f126c04ed825b50ec6ea1099653974"
        }
      ],
      "review_text": {
        "after_feedback": {
          "zh-Hans": "询问是否需要帮助。",
          "zh-Hant": "詢問是否需要幫忙。"
        },
        "atlas": {
          "candidates": [],
          "dependency": "候選未正式綁定；空列非證明缺詞，須圖鑑查重與產品確認",
          "learning": "zh-en",
          "presentation": "題前不展示含答案的詞條／圖片",
          "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505"
        },
        "before": {
          "zh-Hans": "机器暂停，店员走近。",
          "zh-Hant": "機器暫停，店員走近。"
        },
        "candidate_limits": [
          "依音句不得臆造店家政策或保證權益；保留此題虛構個案、健康與安全前提。",
          "錯選合理性與三問法對應須逐題獨立審查；尚非真人無音盲測或使用者採用。",
          "舊版審稿依原版本保留；新錯選使用新 stable ID，不得承接 b/c 分析。",
          "錯答是此段音訊未直接提出的具體問題；不代表店員後續不可能協助取消交易或更改付款方式。"
        ],
        "choices": [
          {
            "id": "a",
            "zh-Hans": "询问是否需要帮助",
            "zh-Hant": "詢問是否需要幫忙"
          },
          {
            "id": "cancel",
            "zh-Hans": "询问是否想取消交易",
            "zh-Hant": "詢問是否想取消交易"
          },
          {
            "id": "change-payment",
            "zh-Hans": "询问是否想更改付款方式",
            "zh-Hant": "詢問是否想更改付款方式"
          }
        ],
        "correct_choice_id_internal": "a",
        "id": "au-supermarket-self-checkout.help",
        "kind": "listening",
        "meaning_zh-Hans": "询问是否需要帮助",
        "meaning_zh-Hant": "詢問是否需要幫忙",
        "media": {
          "audio_manifest": "audio-v2/manifest.json",
          "audio_manifest_sha256": "8978cf99539888a6137382a2e61366d1941c8385208bc2ec2d71b0bfbc0972d9",
          "locale": "en-AU",
          "p1": "audio-v2/dry/au-supermarket-self-checkout.help-p1.mp3",
          "p2": "audio-v2/dry/au-supermarket-self-checkout.help-p2.mp3",
          "p3": "audio-v2/mix/au-supermarket-self-checkout.help-p3.mp3",
          "p3_dry": "audio-v2/dry/au-supermarket-self-checkout.help-p3.mp3",
          "p3_fast_dry": "audio-v2/fast/au-supermarket-self-checkout.help-p3.mp3",
          "p3_processing": "p3 為 atempo=1.25 的快速版，已混入合成音床；播放不得再次疊加音床",
          "response": "audio-v2/dry/au-supermarket-self-checkout.help-response.mp3",
          "screen_ids": [],
          "screen_variants": null,
          "status": "本機音訊候選已產生；待真人聽審、權利與 App 驗證",
          "visual": "未生成；虛構品牌，逐題操作與介面待製",
          "voice_candidate": "en-AU-Chirp3-HD-Aoede；帳號可用與澳洲口音需確認"
        },
        "native_review": "制度類及澳洲口音依需求待審",
        "phrasings": [
          "Do you need a hand?",
          "Can I help you with that?",
          "Would you like some help?"
        ],
        "question_prompt": {
          "zh-Hans": "店员直接问了什么？",
          "zh-Hant": "店員直接問了什麼？"
        },
        "response": {
          "action_zh-Hant": null,
          "spoken_en_AU": "Yes, please.",
          "zh-Hans": "好的，谢谢。",
          "zh-Hant": "好的，謝謝。"
        },
        "review": "未進行",
        "speaker": "自助機／店員",
        "status": "文字初稿，待獨立審查",
        "work_time": {
          "draft": "未逐題計時",
          "review": "未進行",
          "rework": "未進行"
        }
      },
      "warning": null,
      "source_version": "5727e5adf63d9c76f3f264cf8279ce025a06f8c0261b74e9a79610472ca5be22",
      "version_sha256": "4ccdaced9f89f9880ba6e4c56a11a138f8fa099471512946ab14e489667bf2ba"
    }
  }
]
```
