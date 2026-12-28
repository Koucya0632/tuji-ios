# 便利商店收銀（店員） — konbini-cashier-shift

**校準整合基底，非執行資料。** 來源 `DO-NOT-SHIP-calibration-integrated-v2.json` SHA `b82c894368c07834cfcc3f2aeccefeb2660bed8579405c1a3b1b7cd1f4666c6a`；舊題前、較新視覺及使用者決定須逐題比對，不能由此反向覆蓋。包含內部前提和答案，時序、音畫、權利、圖鑑及原生 App 待核；既有免重聽保留原範圍。

```json
{
  "scene_id": "konbini-cashier-shift",
  "title": "便利商店收銀（店員）",
  "destination": "日本",
  "location": "日本便利商店示意",
  "learning_language": "ja-JP",
  "explanation_languages": [
    "zh-Hant",
    "zh-Hans",
    "en"
  ],
  "primary_audience": "打工度假",
  "additional_audiences": [
    "留學生"
  ],
  "access": "lifetime",
  "user_role": "收銀店員",
  "speaker_or_device": "客人",
  "premise_internal": "永久會員，加標留學生。店員在虛構便利商店收銀，對方是客人，商品與訂單依每題列示；其中 03 題前只顯示年齡確認已完成與未高亮編號商品貨架；12 號一包是內部訂單與答案，禁止在作答前顯示；04 題的虛構門市提供宅配服務；06 題以接受刷卡的終端為前提。目標理解需求並處理。共用現有便利商店結帳背景／收銀道具，需檢查授權與可用性。引用詞條 ID 和打工詞缺口待查。背景為店內聲響。"
}
```
## konbini-cashier-shift.konbini-01

```json
{
  "question_id_candidate": "konbini-cashier-shift.konbini-01",
  "legacy_short_id": "konbini-01",
  "speaker": "客人",
  "situation_internal": "便當要加熱",
  "understanding_and_response_internal_zh_hant": "かしこまりました。｜加熱便當。",
  "explanation_after_zh_hans": "客人请你加热便当。",
  "explanation_after_en_for_ja": "The customer asks you to heat the meal.",
  "learner_facing": {
    "zh-Hant": {
      "before": "桌上有便當",
      "choices": [
        {
          "id": "a",
          "text": "加熱便當"
        },
        {
          "id": "b",
          "text": "扔掉便當"
        },
        {
          "id": "c",
          "text": "不加熱"
        }
      ],
      "after_feedback": "客人希望加熱便當。回應：かしこまりました。"
    },
    "zh-Hans": {
      "before": "桌上有便当。",
      "prompt": "听客人的要求并选择要做的事。",
      "choices": [
        {
          "id": "a",
          "text": "加热便当"
        },
        {
          "id": "b",
          "text": "扔掉便当"
        },
        {
          "id": "c",
          "text": "不加热"
        }
      ],
      "after_feedback": "需要加热便当。回应：かしこまりました。"
    },
    "en": {
      "before": "A meal is on the counter.",
      "prompt": "Listen and choose what to do.",
      "choices": [
        {
          "id": "a",
          "text": "Heat the meal"
        },
        {
          "id": "b",
          "text": "Throw it away"
        },
        {
          "id": "c",
          "text": "Leave it unheated"
        }
      ],
      "after_feedback": "The meal needs heating. Response: かしこまりました。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "顯示「かしこまりました。」及待加熱圖示",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "konbini-cashier-shift.konbini-01.p1",
      "mode": "audio",
      "text": "これ温めてください。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/konbini-01-p1.mp3",
        "sha256": "ccb26344b5a55e1278ac99a938f73c36432d3de9557c43528e86f2875ddb319b"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "konbini-cashier-shift.konbini-01.p2",
      "mode": "audio",
      "text": "お弁当、温めてもらえますか。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/konbini-01-p2.mp3",
        "sha256": "4346ea1065fbd11177790a0b35e926fd530696b13f6b50fa7b3a92ba8d3f82df"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "konbini-cashier-shift.konbini-01.p3",
      "mode": "audio",
      "text": "これ、レンジお願いします。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "final-mix-v1/mix/konbini-01-p3.mp3",
        "sha256": "57b6a2b487321bea97d76a41adbbcfaef7690b753c0eb6b81e601a17c636f982"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "かしこまりました。",
    "audio": {
      "path": "assets/audio-v3/konbini-01-reply.mp3",
      "sha256": "73155473a510e0c0acef945aa4209f5e72a05bb7cde573cd407c3f3912d6d1bc"
    },
    "voice": "ja-JP-Chirp3-HD-Orus",
    "language": "ja-JP"
  },
  "screen_feedback": [],
  "atlas": {
    "direction": "zh-ja",
    "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
    "status": "reviewed_recommendation_not_formal_binding",
    "recommended": [
      {
        "id": "microwave",
        "target_word": "電子レンジ",
        "kind_or_condition": "context"
      }
    ],
    "conditional": [
      {
        "id": "microwave-station",
        "target_word": "電子レンジコーナー",
        "kind_or_condition": "僅當實際畫面顯示加熱區而非僅設備時"
      }
    ],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [],
    "condition": "微波爐是器具語境；不是加熱動詞。",
    "reviewed_judgement": "**可建議連結**：`microwave`；`microwave-station` 需畫面確認",
    "reviewed_rationale": "p3 明說 `レンジ`，`microwave` 為 `電子レンジ`（微波爐）；`microwave-station` 是場所／區域，不是爐子。若題面呈現的是微波加熱區而非爐子，才可另議區域連結；加熱行為本身不是器具詞條。",
    "previous_v5_candidate_ids": [
      "microwave-station"
    ],
    "formal_db_binding": "not_performed",
    "empty_id_policy": "recommendation only; final binding pending"
  },
  "work_minutes": {
    "writing": "not_recorded",
    "review": "not_recorded_per_question",
    "rework": "not_recorded"
  }
}
```
## konbini-cashier-shift.konbini-02

```json
{
  "question_id_candidate": "konbini-cashier-shift.konbini-02",
  "legacy_short_id": "konbini-02",
  "speaker": "客人",
  "situation_internal": "不要袋子",
  "understanding_and_response_internal_zh_hant": "かしこまりました。｜不提供袋子。",
  "explanation_after_zh_hans": "客人不需要袋子。",
  "explanation_after_en_for_ja": "The customer does not need a bag.",
  "learner_facing": {
    "zh-Hant": {
      "before": "結帳時有可提供的袋子",
      "choices": [
        {
          "id": "a",
          "text": "不給袋子"
        },
        {
          "id": "b",
          "text": "給一個袋子"
        },
        {
          "id": "c",
          "text": "給兩個袋子"
        }
      ],
      "after_feedback": "客人不需要袋子。回應：かしこまりました。"
    },
    "zh-Hans": {
      "before": "收银台有可提供的袋子。",
      "prompt": "听客人的选择。",
      "choices": [
        {
          "id": "a",
          "text": "不给袋子"
        },
        {
          "id": "b",
          "text": "给一个袋子"
        },
        {
          "id": "c",
          "text": "给两个袋子"
        }
      ],
      "after_feedback": "不提供袋子。回应：かしこまりました。"
    },
    "en": {
      "before": "Bags are available at the register.",
      "prompt": "Listen to the customer's choice.",
      "choices": [
        {
          "id": "a",
          "text": "Give no bag"
        },
        {
          "id": "b",
          "text": "Give one bag"
        },
        {
          "id": "c",
          "text": "Give two bags"
        }
      ],
      "after_feedback": "Do not give a bag. Response: かしこまりました。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "顯示回應及無袋狀態",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "konbini-cashier-shift.konbini-02.p1",
      "mode": "audio",
      "text": "袋いらないです。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/konbini-02-p1.mp3",
        "sha256": "6668c44bc488caf7f6a7633a0c04186e8fa7e2c52e006b58b92863062904a359"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "konbini-cashier-shift.konbini-02.p2",
      "mode": "audio",
      "text": "袋は要りません。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/konbini-02-p2.mp3",
        "sha256": "8300b7ff86c71e7af7634e4299040eecef7ffd29d448c2ec467db0a5d8b2cca6"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "konbini-cashier-shift.konbini-02.p3",
      "mode": "audio",
      "text": "袋なしでお願いします。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "final-mix-v1/mix/konbini-02-p3.mp3",
        "sha256": "dfde4e67a4584abdca85efef9f9dfbeca308ac23973b32f094b46036f0ec957d"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "かしこまりました。",
    "audio": {
      "path": "assets/audio-v3/konbini-02-reply.mp3",
      "sha256": "e71b5e59426ccc424efd4804dd9aa46fbbf8644e865408b509b07433026d13d7"
    },
    "voice": "ja-JP-Chirp3-HD-Orus",
    "language": "ja-JP"
  },
  "screen_feedback": [],
  "atlas": {
    "direction": "zh-ja",
    "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
    "status": "reviewed_recommendation_not_formal_binding",
    "recommended": [
      {
        "id": "bag",
        "target_word": "袋",
        "kind_or_condition": "direct"
      }
    ],
    "conditional": [
      {
        "id": "plastic-bag",
        "target_word": "ビニール袋",
        "kind_or_condition": "僅當畫面明確顯示塑膠材質時"
      }
    ],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [],
    "condition": "袋未指定材質，塑膠袋不可無條件替代。",
    "reviewed_judgement": "**不宜無條件連結原候選；可建議** `bag`",
    "reviewed_rationale": "原問句只說 `袋`，快照 `bag` 主詞就是 `袋`；`plastic-bag` 是 `ビニール袋`，材質比題目狹窄。除非題面另明確顯示塑膠袋，不能把原候選當等義。兩者圖片仍待各自核實。",
    "previous_v5_candidate_ids": [
      "plastic-bag"
    ],
    "formal_db_binding": "not_performed",
    "empty_id_policy": "recommendation only; final binding pending"
  },
  "work_minutes": {
    "writing": "not_recorded",
    "review": "not_recorded_per_question",
    "rework": "not_recorded"
  }
}
```
## konbini-cashier-shift.konbini-03

```json
{
  "question_id_candidate": "konbini-cashier-shift.konbini-03",
  "legacy_short_id": "konbini-03",
  "speaker": "客人",
  "situation_internal": "請拿 12 號香菸；已完成必要年齡確認",
  "understanding_and_response_internal_zh_hant": "12番ですね。｜取 12 號一包；此例年齡確認已完成。",
  "explanation_after_zh_hans": "已完成年龄确认；客人要一包 12 号香烟。",
  "explanation_after_en_for_ja": "Age verification is complete; the customer wants one pack of number 12.",
  "learner_facing": {
    "zh-Hant": {
      "before": "已完成年齡確認。聽客人的要求，選擇接下來要拿的商品。",
      "choices": [
        {
          "id": "a",
          "text": "拿 12 號一包"
        },
        {
          "id": "b",
          "text": "拿 12 號兩包"
        },
        {
          "id": "c",
          "text": "拿 21 號一包"
        }
      ],
      "after_feedback": "客人要一包 12 號香菸。回應：12番ですね。"
    },
    "zh-Hans": {
      "before": "已完成年龄确认。听顾客的要求，选择接下来要拿的商品。",
      "prompt": "听清号码和数量。",
      "choices": [
        {
          "id": "a",
          "text": "拿 12 号一包"
        },
        {
          "id": "b",
          "text": "拿 12 号两包"
        },
        {
          "id": "c",
          "text": "拿 21 号一包"
        }
      ],
      "after_feedback": "取 12 号香烟一包。回应：12番ですね。"
    },
    "en": {
      "before": "Age verification is complete. Listen to the customer and choose the item to get.",
      "prompt": "Listen for the number and quantity.",
      "choices": [
        {
          "id": "a",
          "text": "Get one pack of number 12"
        },
        {
          "id": "b",
          "text": "Two packs of number 12"
        },
        {
          "id": "c",
          "text": "One pack of number 21"
        }
      ],
      "after_feedback": "Get one pack of number 12. Response: 12番ですね。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "顯示「12番ですね。」及一包示意",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "konbini-cashier-shift.konbini-03.p1",
      "mode": "audio",
      "text": "タバコの12番を一つください。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/konbini-03-p1.mp3",
        "sha256": "5633c786707b04e9b658bea093983ab7da257981ac2fdbf49da1a8b3e061677b"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "konbini-cashier-shift.konbini-03.p2",
      "mode": "audio",
      "text": "12番のたばこを一つお願いします。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/konbini-03-p2.mp3",
        "sha256": "58ff8121d3b81fef7b009c2cb436d1535e66ac5c613344746aacfa9902e53d85"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "konbini-cashier-shift.konbini-03.p3",
      "mode": "audio",
      "text": "たばこ、12番を一つください。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "final-mix-v1/mix/konbini-03-p3.mp3",
        "sha256": "ad4378a8cc7b3a2a606a947c330a70595680557260396c0f9e9c6a4e2f732416"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "12番ですね。",
    "audio": {
      "path": "assets/audio-v3/konbini-03-reply.mp3",
      "sha256": "f55fb11023f92864c765b4960adc53c25bae4ee5e6a9b265f595010a2f4854d3"
    },
    "voice": "ja-JP-Chirp3-HD-Orus",
    "language": "ja-JP"
  },
  "screen_feedback": [],
  "atlas": {
    "direction": "zh-ja",
    "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
    "status": "conditional_only_not_formal_binding",
    "recommended": [],
    "conditional": [
      {
        "id": "tobacco-display",
        "target_word": "たばこ什器",
        "kind_or_condition": "僅實際顯示菸品展示櫃時作語境，題前不得高亮 12 號"
      }
    ],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [
      "たばこ"
    ],
    "condition": "展示櫃不是菸品。",
    "reviewed_judgement": "**確切詞頭缺口（限快照）／需確認** `たばこ`",
    "reviewed_rationale": "無完全相等 `たばこ` 主詞；現有 `tobacco-display` 是 `たばこ什器`（菸品展示櫃），不是菸品。若實際畫面顯示編號展示櫃，可另作**語境**連結，但不能冒充香菸主詞或在作答前高亮 12 號。",
    "previous_v5_candidate_ids": [],
    "formal_db_binding": "not_performed",
    "empty_id_policy": "no suitable confirmed ID: atlas dedup / product decision needed; not completed"
  },
  "work_minutes": {
    "writing": "not_recorded",
    "review": "not_recorded_per_question",
    "rework": "not_recorded"
  }
}
```
## konbini-cashier-shift.konbini-04

```json
{
  "question_id_candidate": "konbini-cashier-shift.konbini-04",
  "legacy_short_id": "konbini-04",
  "speaker": "客人",
  "situation_internal": "客人要寄包裹",
  "understanding_and_response_internal_zh_hant": "かしこまりました。｜請依店內程序處理寄件。",
  "explanation_after_zh_hans": "客人在提供宅配服务的门店寄包裹。",
  "explanation_after_en_for_ja": "The customer wants to send a parcel from this store.",
  "learner_facing": {
    "zh-Hant": {
      "before": "此店提供宅配，客人持包裹",
      "choices": [
        {
          "id": "a",
          "text": "協助寄件"
        },
        {
          "id": "b",
          "text": "幫忙加熱"
        },
        {
          "id": "c",
          "text": "辦理退票"
        }
      ],
      "after_feedback": "客人想寄包裹。回應：かしこまりました。"
    },
    "zh-Hans": {
      "before": "此店提供宅配服务，客人拿着包裹。",
      "prompt": "听客人的要求。",
      "choices": [
        {
          "id": "a",
          "text": "协助寄件"
        },
        {
          "id": "b",
          "text": "帮忙加热"
        },
        {
          "id": "c",
          "text": "办理退票"
        }
      ],
      "after_feedback": "协助办理寄件；这只是示意，不会真的寄送。回应：かしこまりました。"
    },
    "en": {
      "before": "The store offers parcel delivery and the customer has a parcel.",
      "prompt": "Listen to the request.",
      "choices": [
        {
          "id": "a",
          "text": "Help send the parcel"
        },
        {
          "id": "b",
          "text": "Heat the item"
        },
        {
          "id": "c",
          "text": "Process a ticket refund"
        }
      ],
      "after_feedback": "Help with the delivery; this is a simulation and sends nothing. Response: かしこまりました。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "顯示回應及寄件櫃台提示，未真的寄件",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "konbini-cashier-shift.konbini-04.p1",
      "mode": "audio",
      "text": "荷物を送りたいです。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/konbini-04-p1.mp3",
        "sha256": "70eb52f59e92db6695894d546af26b855d9f799ced3b2e20093f3de5ddeafa5a"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "konbini-cashier-shift.konbini-04.p2",
      "mode": "audio",
      "text": "宅配便を送りたいんですが。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/konbini-04-p2.mp3",
        "sha256": "a1e3eb1bc50ddd29c0c26fcd34cd38a704ff754cfcc26ecf183f13e2e95fd385"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "konbini-cashier-shift.konbini-04.p3",
      "mode": "audio",
      "text": "この荷物、発送をお願いします。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "final-mix-v1/mix/konbini-04-p3.mp3",
        "sha256": "03948752844ef3d1b4e11096d319abe04ac6e7d466875fa09cc49868bbc6770c"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "かしこまりました。",
    "audio": {
      "path": "assets/audio-v3/konbini-04-reply.mp3",
      "sha256": "7a52d3224b6ad11a984ee4dfee397af66a2c3d9cf22c831fb47723e6459c95e4"
    },
    "voice": "ja-JP-Chirp3-HD-Orus",
    "language": "ja-JP"
  },
  "screen_feedback": [],
  "atlas": {
    "direction": "zh-ja",
    "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
    "status": "reviewed_recommendation_not_formal_binding",
    "recommended": [
      {
        "id": "parcel",
        "target_word": "小包",
        "kind_or_condition": "context"
      }
    ],
    "conditional": [
      {
        "id": "parcel-counter",
        "target_word": "宅配便受付",
        "kind_or_condition": "僅實際顯示宅配受付櫃檯時作語境"
      }
    ],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [],
    "condition": "包裹不是寄件服務或動作。",
    "reviewed_judgement": "**可建議連結**：`parcel`",
    "reviewed_rationale": "`小包` 為包裹，對應此題客人持包裹的前提；它不是宅配服務的動作。`parcel-counter`（宅配便受付）是櫃檯，只有實際呈現該櫃檯時可討論**語境**連結，不能代替服務概念。",
    "previous_v5_candidate_ids": [
      "parcel"
    ],
    "formal_db_binding": "not_performed",
    "empty_id_policy": "recommendation only; final binding pending"
  },
  "work_minutes": {
    "writing": "not_recorded",
    "review": "not_recorded_per_question",
    "rework": "not_recorded"
  }
}
```
## konbini-cashier-shift.konbini-05

```json
{
  "question_id_candidate": "konbini-cashier-shift.konbini-05",
  "legacy_short_id": "konbini-05",
  "speaker": "客人",
  "situation_internal": "客人要兩雙筷子",
  "understanding_and_response_internal_zh_hant": "二膳ですね。｜準備兩雙。",
  "explanation_after_zh_hans": "客人要两双筷子。",
  "explanation_after_en_for_ja": "The customer wants two pairs of chopsticks.",
  "learner_facing": {
    "zh-Hant": {
      "before": "筷子有足夠庫存",
      "choices": [
        {
          "id": "a",
          "text": "準備兩雙筷子"
        },
        {
          "id": "b",
          "text": "準備一雙"
        },
        {
          "id": "c",
          "text": "準備兩支湯匙"
        }
      ],
      "after_feedback": "客人要兩雙筷子。回應：二膳ですね。"
    },
    "zh-Hans": {
      "before": "店里有足够的筷子。",
      "prompt": "听清需要多少双。",
      "choices": [
        {
          "id": "a",
          "text": "准备两双筷子"
        },
        {
          "id": "b",
          "text": "准备一双"
        },
        {
          "id": "c",
          "text": "准备两支汤匙"
        }
      ],
      "after_feedback": "准备两双筷子。回应：二膳ですね。"
    },
    "en": {
      "before": "There are enough chopsticks in stock.",
      "prompt": "Listen for the number of pairs.",
      "choices": [
        {
          "id": "a",
          "text": "Prepare two pairs of chopsticks"
        },
        {
          "id": "b",
          "text": "One pair"
        },
        {
          "id": "c",
          "text": "Two spoons"
        }
      ],
      "after_feedback": "Prepare two pairs. Response: 二膳ですね。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "「二膳ですね。」及兩雙示意",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "konbini-cashier-shift.konbini-05.p1",
      "mode": "audio",
      "text": "お箸、二膳ください。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/konbini-05-p1.mp3",
        "sha256": "1b1fa48067f25bc92cf0511642585c0eadd9a6bd03a1c45c7049b8b9d699b727"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "konbini-cashier-shift.konbini-05.p2",
      "mode": "audio",
      "text": "お箸を二膳お願いします。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/konbini-05-p2.mp3",
        "sha256": "ed7ad6f352863b93dad4ce60405eb693af636024281351a8b25840b12d606bd3"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "konbini-cashier-shift.konbini-05.p3",
      "mode": "audio",
      "text": "お箸を二膳もらえますか。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "final-mix-v1/mix/konbini-05-p3.mp3",
        "sha256": "8f57d5e2224db0c742baedbb7507a92e4c6cf7a60579ec3de4a08b6e7804f97c"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "二膳ですね。",
    "audio": {
      "path": "assets/audio-v3/konbini-05-reply.mp3",
      "sha256": "30f7a6a4d53813776dfeb825daad92a0e4a2e27b2acd6a5b91084c9f60dda874"
    },
    "voice": "ja-JP-Chirp3-HD-Orus",
    "language": "ja-JP"
  },
  "screen_feedback": [],
  "atlas": {
    "direction": "zh-ja",
    "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
    "status": "reviewed_recommendation_not_formal_binding",
    "recommended": [
      {
        "id": "chopsticks",
        "target_word": "箸",
        "kind_or_condition": "direct"
      }
    ],
    "conditional": [
      {
        "id": "disposable-chopsticks",
        "target_word": "割り箸",
        "kind_or_condition": "僅當畫面或前提明示免洗筷時"
      }
    ],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [],
    "condition": "原題未指定免洗筷，不得擅自增加前提。",
    "reviewed_judgement": "**不宜無條件連結原候選；可建議** `chopsticks`",
    "reviewed_rationale": "原問句與題前只說 `お箸`，`chopsticks` 主詞為 `箸`；`disposable-chopsticks` 是 `割り箸`（免洗筷），需先有實際畫面／前提明示方能使用。不要為這個 ID 擅自把已審情境改成免洗筷。",
    "previous_v5_candidate_ids": [
      "disposable-chopsticks"
    ],
    "formal_db_binding": "not_performed",
    "empty_id_policy": "recommendation only; final binding pending"
  },
  "work_minutes": {
    "writing": "not_recorded",
    "review": "not_recorded_per_question",
    "rework": "not_recorded"
  }
}
```
## konbini-cashier-shift.konbini-06

```json
{
  "question_id_candidate": "konbini-cashier-shift.konbini-06",
  "legacy_short_id": "konbini-06",
  "speaker": "客人",
  "situation_internal": "客人選刷卡付款",
  "understanding_and_response_internal_zh_hant": "かしこまりました。｜以卡片付款，實際終端依店內設備。",
  "explanation_after_zh_hans": "客人选择刷卡付款。",
  "explanation_after_en_for_ja": "The customer chooses to pay by card.",
  "learner_facing": {
    "zh-Hant": {
      "before": "可使用刷卡終端",
      "choices": [
        {
          "id": "a",
          "text": "引導刷卡"
        },
        {
          "id": "b",
          "text": "收現金"
        },
        {
          "id": "c",
          "text": "使用交通卡加值"
        }
      ],
      "after_feedback": "客人選擇刷卡付款。回應：かしこまりました。"
    },
    "zh-Hans": {
      "before": "该店终端接受客人使用的卡。",
      "prompt": "听客人的付款选择。",
      "choices": [
        {
          "id": "a",
          "text": "引导刷卡"
        },
        {
          "id": "b",
          "text": "收现金"
        },
        {
          "id": "c",
          "text": "给交通卡充值"
        }
      ],
      "after_feedback": "引导客人刷卡；此示意不会完成付款。回应：かしこまりました。"
    },
    "en": {
      "before": "The terminal accepts the customer's card.",
      "prompt": "Listen to the payment choice.",
      "choices": [
        {
          "id": "a",
          "text": "Direct the customer to pay by card"
        },
        {
          "id": "b",
          "text": "Take cash"
        },
        {
          "id": "c",
          "text": "Top up a transport card"
        }
      ],
      "after_feedback": "Direct the customer to the card terminal; no payment is made. Response: かしこまりました。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "顯示回應與刷卡終端示意；不模擬付款成功",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "konbini-cashier-shift.konbini-06.p1",
      "mode": "audio",
      "text": "カードで払います。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/konbini-06-p1.mp3",
        "sha256": "ebe67e2b9085e8334aef5147c66b070ef7427a2c10934f8177eaf1ff109c4fbc"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "konbini-cashier-shift.konbini-06.p2",
      "mode": "audio",
      "text": "カード払いでお願いします。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/konbini-06-p2.mp3",
        "sha256": "13a34431071b46cb359d14d560de9528ed6f54e8e554c2c1b452de5b32c0d785"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "konbini-cashier-shift.konbini-06.p3",
      "mode": "audio",
      "text": "支払いはカードで。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "final-mix-v1/mix/konbini-06-p3.mp3",
        "sha256": "c25218bf54738f374ce1f0c7ff414e9eefe83dd549c487c41097dbc47da21212"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "かしこまりました。",
    "audio": {
      "path": "assets/audio-v3/konbini-06-reply.mp3",
      "sha256": "fec27dd31a253295ce6a4135c18432bc03b6e7941ec26661f0c0e0370ba12c76"
    },
    "voice": "ja-JP-Chirp3-HD-Orus",
    "language": "ja-JP"
  },
  "screen_feedback": [],
  "atlas": {
    "direction": "zh-ja",
    "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
    "status": "conditional_only_not_formal_binding",
    "recommended": [],
    "conditional": [
      {
        "id": "cash-register",
        "target_word": "レジ",
        "kind_or_condition": "僅收銀機確為實際畫面背景時作語境"
      }
    ],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [
      "card-reader"
    ],
    "missing_exact_headwords_in_snapshot_only": [],
    "condition": "收銀機不等於刷卡終端或付款方式；phone-internet 分類的 card-reader 不能憑英文名當付款終端。",
    "reviewed_judgement": "**需確認語境**：`cash-register`",
    "reviewed_rationale": "`レジ` 是收銀機，不等於刷卡或付款終端；只在收銀機實際是本題背景時可作**語境**連結，不能說它直接翻譯客人的付款方式。題前寫刷卡終端，但日文快照的 `card-reader` 是 `カードリーダー`、分類 phone-internet，不能只憑英文名判為付款終端。",
    "previous_v5_candidate_ids": [
      "cash-register"
    ],
    "formal_db_binding": "not_performed",
    "empty_id_policy": "no suitable confirmed ID: atlas dedup / product decision needed; not completed"
  },
  "work_minutes": {
    "writing": "not_recorded",
    "review": "not_recorded_per_question",
    "rework": "not_recorded"
  }
}
```

## 12/03 校準及畫面原始收件

下列為指定題版的原始使用者收件及固定資料對照，收件清冊 SHA `95b7a7a52d07b4361b7a52c21048c0b1ee59acb8fa5a41624b702bcac719d3f8`。畫面決定僅所列版次與語言，不推及空白或未提供的畫面；題級記錄未記逐語檢視。既有較新決定優先；IC 04 原圖存在題前線索疑慮，後續中性畫面候選未採用，不因歷史收件解除風險。答後不得提前。

```json
[
  {
    "receipt": {
      "tool": "konbini",
      "question_id": "konbini-cashier-shift.konbini-01",
      "current_version_sha256": "6d3ef2da52b825999506e0e1b17ad9ec200e6964ab2d6d5a2c932409e1c1da2a",
      "current_source_version": "dce97fd73ab3ebe1aef007ef3c40bc2587ce401285b96a105832f9b6aaf85629",
      "version_match": true,
      "status": "可採用",
      "record": {
        "question_id": "konbini-cashier-shift.konbini-01",
        "version_sha256": "6d3ef2da52b825999506e0e1b17ad9ec200e6964ab2d6d5a2c932409e1c1da2a",
        "source_version": "dce97fd73ab3ebe1aef007ef3c40bc2587ce401285b96a105832f9b6aaf85629",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:56:02.330Z"
      }
    },
    "reviewed_question": {
      "audio": [
        {
          "alt": "",
          "label": "問法 1：これ温めてください。",
          "sha256": "ccb26344b5a55e1278ac99a938f73c36432d3de9557c43528e86f2875ddb319b",
          "url": "/media/ccb26344b5a55e1278ac99a938f73c36432d3de9557c43528e86f2875ddb319b"
        },
        {
          "alt": "",
          "label": "問法 2：お弁当、温めてもらえますか。",
          "sha256": "4346ea1065fbd11177790a0b35e926fd530696b13f6b50fa7b3a92ba8d3f82df",
          "url": "/media/4346ea1065fbd11177790a0b35e926fd530696b13f6b50fa7b3a92ba8d3f82df"
        },
        {
          "alt": "",
          "label": "問法 3：これ、レンジお願いします。",
          "sha256": "57b6a2b487321bea97d76a41adbbcfaef7690b753c0eb6b81e601a17c636f982",
          "url": "/media/57b6a2b487321bea97d76a41adbbcfaef7690b753c0eb6b81e601a17c636f982"
        },
        {
          "alt": "",
          "label": "回應：かしこまりました。",
          "sha256": "73155473a510e0c0acef945aa4209f5e72a05bb7cde573cd407c3f3912d6d1bc",
          "url": "/media/73155473a510e0c0acef945aa4209f5e72a05bb7cde573cd407c3f3912d6d1bc"
        }
      ],
      "context": {
        "en": {
          "after_feedback": "The meal needs heating. Response: かしこまりました。",
          "before": "A meal is on the counter.",
          "choices": [
            {
              "id": "a",
              "text": "Heat the meal"
            },
            {
              "id": "b",
              "text": "Throw it away"
            },
            {
              "id": "c",
              "text": "Leave it unheated"
            }
          ],
          "prompt": "Listen and choose what to do."
        },
        "zh-Hans": {
          "after_feedback": "需要加热便当。回应：かしこまりました。",
          "before": "桌上有便当。",
          "choices": [
            {
              "id": "a",
              "text": "加热便当"
            },
            {
              "id": "b",
              "text": "扔掉便当"
            },
            {
              "id": "c",
              "text": "不加热"
            }
          ],
          "prompt": "听客人的要求并选择要做的事。"
        },
        "zh-Hant": {
          "after_feedback": "客人希望加熱便當。回應：かしこまりました。",
          "before": "桌上有便當",
          "choices": [
            {
              "id": "a",
              "text": "加熱便當"
            },
            {
              "id": "b",
              "text": "扔掉便當"
            },
            {
              "id": "c",
              "text": "不加熱"
            }
          ]
        }
      },
      "decision_images": [],
      "group": "日本便利商店店員",
      "id": "konbini-cashier-shift.konbini-01",
      "images": [
        {
          "alt": "你是店員・顧客說話; 題前情境; 你是便利商店店員。桌上有便當",
          "label": "題前 zh-Hant",
          "sha256": "6c4d0ce15d4b57e4c9dd9bce1a812a3fc540bf42dc87b5f8a595fa5ede736bcb",
          "url": "/media/6c4d0ce15d4b57e4c9dd9bce1a812a3fc540bf42dc87b5f8a595fa5ede736bcb"
        },
        {
          "alt": "你是店员・顾客说话; 题前情境; 你是便利店店员。桌上有便当。",
          "label": "題前 zh-Hans",
          "sha256": "8d32bd11113c5e1b06a3050f8ad2e51799bf399dc408dee04a8f64d13ced662c",
          "url": "/media/8d32bd11113c5e1b06a3050f8ad2e51799bf399dc408dee04a8f64d13ced662c"
        },
        {
          "alt": "You: clerk  |  Speaker: customer; Before answering; You are a convenience store clerk. A meal is on the counter.",
          "label": "題前 en",
          "sha256": "c350d088c0d52c80943106c331f243857531bb57a3318f0cfdc1283bef2bb69b",
          "url": "/media/c350d088c0d52c80943106c331f243857531bb57a3318f0cfdc1283bef2bb69b"
        },
        {
          "alt": "你是店員・顧客說話; 答後回饋示例; 客人希望加熱便當。回應：かしこまりました。",
          "label": "答後示範 zh-Hant",
          "sha256": "014206d5a95328a20ca11d12779b494703b4a0cbb8977d5eb6b84a44f40ad2ad",
          "url": "/media/014206d5a95328a20ca11d12779b494703b4a0cbb8977d5eb6b84a44f40ad2ad"
        },
        {
          "alt": "你是店员・顾客说话; 答后反馈示例; 需要加热便当。回应：かしこまりました。",
          "label": "答後示範 zh-Hans",
          "sha256": "1bfbdbf18e50b722e412aa18f04a8d4005f8d6ac0ddfab1658f007d98bbc04f0",
          "url": "/media/1bfbdbf18e50b722e412aa18f04a8d4005f8d6ac0ddfab1658f007d98bbc04f0"
        },
        {
          "alt": "You: clerk  |  Speaker: customer; Example after feedback; The meal needs heating. Response: かしこまりました。",
          "label": "答後示範 en",
          "sha256": "89ba40825a6623d67600f3b2270f1715cbeb41efd0ada5306c7639342a4833aa",
          "url": "/media/89ba40825a6623d67600f3b2270f1715cbeb41efd0ada5306c7639342a4833aa"
        }
      ],
      "phrases": [
        "これ温めてください。",
        "お弁当、温めてもらえますか。",
        "これ、レンジお願いします。"
      ],
      "response": "かしこまりました。",
      "source_version": "dce97fd73ab3ebe1aef007ef3c40bc2587ce401285b96a105832f9b6aaf85629",
      "version_sha256": "6d3ef2da52b825999506e0e1b17ad9ec200e6964ab2d6d5a2c932409e1c1da2a"
    },
    "data_sha256": "9104cb9fe0e7aa30e687540405fe4d535eb2696fa9a7d11b30b9198b6e7270ee",
    "original_sha256": "831b8f1c50341441b8a741e626aa73d7e7aa5608b77f422c8f4ddfb0c6aa8408"
  },
  {
    "receipt": {
      "tool": "konbini",
      "question_id": "konbini-cashier-shift.konbini-02",
      "current_version_sha256": "19d693c31ce2e89a00fc8eddcef9d00409fa3eecc17c1f1e1a719194917376f8",
      "current_source_version": "cde4945cac5e5e7a1e569f95ead90a5d6c88486bd09ec4d37469d8e524458d77",
      "version_match": true,
      "status": "可採用",
      "record": {
        "question_id": "konbini-cashier-shift.konbini-02",
        "version_sha256": "19d693c31ce2e89a00fc8eddcef9d00409fa3eecc17c1f1e1a719194917376f8",
        "source_version": "cde4945cac5e5e7a1e569f95ead90a5d6c88486bd09ec4d37469d8e524458d77",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:56:19.580Z"
      }
    },
    "reviewed_question": {
      "audio": [
        {
          "alt": "",
          "label": "問法 1：袋いらないです。",
          "sha256": "6668c44bc488caf7f6a7633a0c04186e8fa7e2c52e006b58b92863062904a359",
          "url": "/media/6668c44bc488caf7f6a7633a0c04186e8fa7e2c52e006b58b92863062904a359"
        },
        {
          "alt": "",
          "label": "問法 2：袋は要りません。",
          "sha256": "8300b7ff86c71e7af7634e4299040eecef7ffd29d448c2ec467db0a5d8b2cca6",
          "url": "/media/8300b7ff86c71e7af7634e4299040eecef7ffd29d448c2ec467db0a5d8b2cca6"
        },
        {
          "alt": "",
          "label": "問法 3：袋なしでお願いします。",
          "sha256": "dfde4e67a4584abdca85efef9f9dfbeca308ac23973b32f094b46036f0ec957d",
          "url": "/media/dfde4e67a4584abdca85efef9f9dfbeca308ac23973b32f094b46036f0ec957d"
        },
        {
          "alt": "",
          "label": "回應：かしこまりました。",
          "sha256": "e71b5e59426ccc424efd4804dd9aa46fbbf8644e865408b509b07433026d13d7",
          "url": "/media/e71b5e59426ccc424efd4804dd9aa46fbbf8644e865408b509b07433026d13d7"
        }
      ],
      "context": {
        "en": {
          "after_feedback": "Do not give a bag. Response: かしこまりました。",
          "before": "Bags are available at the register.",
          "choices": [
            {
              "id": "a",
              "text": "Give no bag"
            },
            {
              "id": "b",
              "text": "Give one bag"
            },
            {
              "id": "c",
              "text": "Give two bags"
            }
          ],
          "prompt": "Listen to the customer's choice."
        },
        "zh-Hans": {
          "after_feedback": "不提供袋子。回应：かしこまりました。",
          "before": "收银台有可提供的袋子。",
          "choices": [
            {
              "id": "a",
              "text": "不给袋子"
            },
            {
              "id": "b",
              "text": "给一个袋子"
            },
            {
              "id": "c",
              "text": "给两个袋子"
            }
          ],
          "prompt": "听客人的选择。"
        },
        "zh-Hant": {
          "after_feedback": "客人不需要袋子。回應：かしこまりました。",
          "before": "結帳時有可提供的袋子",
          "choices": [
            {
              "id": "a",
              "text": "不給袋子"
            },
            {
              "id": "b",
              "text": "給一個袋子"
            },
            {
              "id": "c",
              "text": "給兩個袋子"
            }
          ]
        }
      },
      "decision_images": [],
      "group": "日本便利商店店員",
      "id": "konbini-cashier-shift.konbini-02",
      "images": [
        {
          "alt": "你是店員・顧客說話; 題前情境; 你是便利商店店員。結帳時有可提供的袋子",
          "label": "題前 zh-Hant",
          "sha256": "7b020fd4681cf6bed9811d7e2fae5b9547c59c56c3c1a41789f5da7f3ff66f08",
          "url": "/media/7b020fd4681cf6bed9811d7e2fae5b9547c59c56c3c1a41789f5da7f3ff66f08"
        },
        {
          "alt": "你是店员・顾客说话; 题前情境; 你是便利店店员。收银台有可提供的袋子。",
          "label": "題前 zh-Hans",
          "sha256": "79c1dccfc3de88459e505f411e85c45873571747bdc4a60911d6ca70485d292c",
          "url": "/media/79c1dccfc3de88459e505f411e85c45873571747bdc4a60911d6ca70485d292c"
        },
        {
          "alt": "You: clerk  |  Speaker: customer; Before answering; You are a convenience store clerk. Bags are available at the register.",
          "label": "題前 en",
          "sha256": "0739ac27226fec4ffe9c59c070408028d18af73721b449bc7e43ff8fecd8557f",
          "url": "/media/0739ac27226fec4ffe9c59c070408028d18af73721b449bc7e43ff8fecd8557f"
        },
        {
          "alt": "你是店員・顧客說話; 答後回饋示例; 客人不需要袋子。回應：かしこまりました。",
          "label": "答後示範 zh-Hant",
          "sha256": "0b4e725b815fa7c99b24ef95b206b5b880d5a379d48824910d71548c5dc2b921",
          "url": "/media/0b4e725b815fa7c99b24ef95b206b5b880d5a379d48824910d71548c5dc2b921"
        },
        {
          "alt": "你是店员・顾客说话; 答后反馈示例; 不提供袋子。回应：かしこまりました。",
          "label": "答後示範 zh-Hans",
          "sha256": "26349f254b8a6642a7ef65c535531cc7bcfc80929724de9c305063aa1a204b60",
          "url": "/media/26349f254b8a6642a7ef65c535531cc7bcfc80929724de9c305063aa1a204b60"
        },
        {
          "alt": "You: clerk  |  Speaker: customer; Example after feedback; Do not give a bag. Response: かしこまりました。",
          "label": "答後示範 en",
          "sha256": "a66be426a1ab5f3edd70d9f289c7fad9581f1ee635f0d4368658b03a05b47850",
          "url": "/media/a66be426a1ab5f3edd70d9f289c7fad9581f1ee635f0d4368658b03a05b47850"
        }
      ],
      "phrases": [
        "袋いらないです。",
        "袋は要りません。",
        "袋なしでお願いします。"
      ],
      "response": "かしこまりました。",
      "source_version": "cde4945cac5e5e7a1e569f95ead90a5d6c88486bd09ec4d37469d8e524458d77",
      "version_sha256": "19d693c31ce2e89a00fc8eddcef9d00409fa3eecc17c1f1e1a719194917376f8"
    },
    "data_sha256": "9104cb9fe0e7aa30e687540405fe4d535eb2696fa9a7d11b30b9198b6e7270ee",
    "original_sha256": "831b8f1c50341441b8a741e626aa73d7e7aa5608b77f422c8f4ddfb0c6aa8408"
  },
  {
    "receipt": {
      "tool": "konbini",
      "question_id": "konbini-cashier-shift.konbini-03",
      "current_version_sha256": "28dd732456c23648123b49705aa645d7360981f6322b96966865a2e9ab681eb6",
      "current_source_version": "dd123cad162f81662cb7cea63a201456489cbe12a2439651c72baaaac8add340",
      "version_match": true,
      "status": "可採用",
      "record": {
        "question_id": "konbini-cashier-shift.konbini-03",
        "version_sha256": "28dd732456c23648123b49705aa645d7360981f6322b96966865a2e9ab681eb6",
        "source_version": "dd123cad162f81662cb7cea63a201456489cbe12a2439651c72baaaac8add340",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:56:36.313Z"
      }
    },
    "reviewed_question": {
      "audio": [
        {
          "alt": "",
          "label": "問法 1：タバコの12番を一つください。",
          "sha256": "5633c786707b04e9b658bea093983ab7da257981ac2fdbf49da1a8b3e061677b",
          "url": "/media/5633c786707b04e9b658bea093983ab7da257981ac2fdbf49da1a8b3e061677b"
        },
        {
          "alt": "",
          "label": "問法 2：12番のたばこを一つお願いします。",
          "sha256": "58ff8121d3b81fef7b009c2cb436d1535e66ac5c613344746aacfa9902e53d85",
          "url": "/media/58ff8121d3b81fef7b009c2cb436d1535e66ac5c613344746aacfa9902e53d85"
        },
        {
          "alt": "",
          "label": "問法 3：たばこ、12番を一つください。",
          "sha256": "ad4378a8cc7b3a2a606a947c330a70595680557260396c0f9e9c6a4e2f732416",
          "url": "/media/ad4378a8cc7b3a2a606a947c330a70595680557260396c0f9e9c6a4e2f732416"
        },
        {
          "alt": "",
          "label": "回應：12番ですね。",
          "sha256": "f55fb11023f92864c765b4960adc53c25bae4ee5e6a9b265f595010a2f4854d3",
          "url": "/media/f55fb11023f92864c765b4960adc53c25bae4ee5e6a9b265f595010a2f4854d3"
        }
      ],
      "context": {
        "en": {
          "after_feedback": "Get one pack of number 12. Response: 12番ですね。",
          "before": "Age verification is complete. Listen to the customer and choose the item to get.",
          "choices": [
            {
              "id": "a",
              "text": "Get one pack of number 12"
            },
            {
              "id": "b",
              "text": "Two packs of number 12"
            },
            {
              "id": "c",
              "text": "One pack of number 21"
            }
          ],
          "prompt": "Listen for the number and quantity."
        },
        "zh-Hans": {
          "after_feedback": "取 12 号香烟一包。回应：12番ですね。",
          "before": "已完成年龄确认。听顾客的要求，选择接下来要拿的商品。",
          "choices": [
            {
              "id": "a",
              "text": "拿 12 号一包"
            },
            {
              "id": "b",
              "text": "拿 12 号两包"
            },
            {
              "id": "c",
              "text": "拿 21 号一包"
            }
          ],
          "prompt": "听清号码和数量。"
        },
        "zh-Hant": {
          "after_feedback": "客人要一包 12 號香菸。回應：12番ですね。",
          "before": "已完成年齡確認。聽客人的要求，選擇接下來要拿的商品。",
          "choices": [
            {
              "id": "a",
              "text": "拿 12 號一包"
            },
            {
              "id": "b",
              "text": "拿 12 號兩包"
            },
            {
              "id": "c",
              "text": "拿 21 號一包"
            }
          ]
        }
      },
      "decision_images": [],
      "group": "日本便利商店店員",
      "id": "konbini-cashier-shift.konbini-03",
      "images": [
        {
          "alt": "你是店員・顧客說話; 題前情境; 你是便利商店店員。已完成年齡確認。聽客人的要求，選擇接下來要拿的商品。",
          "label": "題前 zh-Hant",
          "sha256": "fbfeb3f456d0acab9f0d37b84a5f90c6e9454c4cf48d57ee5cf4e55dc0e8cae1",
          "url": "/media/fbfeb3f456d0acab9f0d37b84a5f90c6e9454c4cf48d57ee5cf4e55dc0e8cae1"
        },
        {
          "alt": "你是店员・顾客说话; 题前情境; 你是便利店店员。已完成年龄确认。听顾客的要求，选择接下来要拿的商品。",
          "label": "題前 zh-Hans",
          "sha256": "a550ca3a3148ebc9ea45f1ad2cb9670774bfcaf80ccdd34b964e4f238ed85280",
          "url": "/media/a550ca3a3148ebc9ea45f1ad2cb9670774bfcaf80ccdd34b964e4f238ed85280"
        },
        {
          "alt": "You: clerk  |  Speaker: customer; Before answering; You are a convenience store clerk. Age verification is complete. Listen to the customer and choose the item to get.",
          "label": "題前 en",
          "sha256": "47abfa1e385591ad33c59e0634798dd4503d0c05e8c7ec088afae5ad9cd863b4",
          "url": "/media/47abfa1e385591ad33c59e0634798dd4503d0c05e8c7ec088afae5ad9cd863b4"
        },
        {
          "alt": "你是店員・顧客說話; 答後回饋示例; 客人要一包 12 號香菸。回應：12番ですね。",
          "label": "答後示範 zh-Hant",
          "sha256": "4e1a909777068371c8e955717faa908e4cc47d3607d645e8ea4f6986f3198637",
          "url": "/media/4e1a909777068371c8e955717faa908e4cc47d3607d645e8ea4f6986f3198637"
        },
        {
          "alt": "你是店员・顾客说话; 答后反馈示例; 取 12 号香烟一包。回应：12番ですね。",
          "label": "答後示範 zh-Hans",
          "sha256": "9be508a3fe20ab4b552bedd354826b7c2de182a81de837d3f2a87b6e25fc4dfd",
          "url": "/media/9be508a3fe20ab4b552bedd354826b7c2de182a81de837d3f2a87b6e25fc4dfd"
        },
        {
          "alt": "You: clerk  |  Speaker: customer; Example after feedback; Get one pack of number 12. Response: 12番ですね。",
          "label": "答後示範 en",
          "sha256": "fa65d2c65cf51cae78062abfc78c2d9b18d57f6ae1b8c4d63a5793a8d6cd9f8b",
          "url": "/media/fa65d2c65cf51cae78062abfc78c2d9b18d57f6ae1b8c4d63a5793a8d6cd9f8b"
        }
      ],
      "phrases": [
        "タバコの12番を一つください。",
        "12番のたばこを一つお願いします。",
        "たばこ、12番を一つください。"
      ],
      "response": "12番ですね。",
      "source_version": "dd123cad162f81662cb7cea63a201456489cbe12a2439651c72baaaac8add340",
      "version_sha256": "28dd732456c23648123b49705aa645d7360981f6322b96966865a2e9ab681eb6"
    },
    "data_sha256": "9104cb9fe0e7aa30e687540405fe4d535eb2696fa9a7d11b30b9198b6e7270ee",
    "original_sha256": "831b8f1c50341441b8a741e626aa73d7e7aa5608b77f422c8f4ddfb0c6aa8408"
  },
  {
    "receipt": {
      "tool": "konbini",
      "question_id": "konbini-cashier-shift.konbini-04",
      "current_version_sha256": "68896e3c6ebcee9bf6830c7ad710ffa61c4ba84239ecc4b20abdd2b141fc164b",
      "current_source_version": "482766b7ee7c2e8bb61f6b4112c06aa2e9b7f5f34a7defd7cfaff47eac0d9200",
      "version_match": true,
      "status": "可採用",
      "record": {
        "question_id": "konbini-cashier-shift.konbini-04",
        "version_sha256": "68896e3c6ebcee9bf6830c7ad710ffa61c4ba84239ecc4b20abdd2b141fc164b",
        "source_version": "482766b7ee7c2e8bb61f6b4112c06aa2e9b7f5f34a7defd7cfaff47eac0d9200",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:56:50.596Z"
      }
    },
    "reviewed_question": {
      "audio": [
        {
          "alt": "",
          "label": "問法 1：荷物を送りたいです。",
          "sha256": "70eb52f59e92db6695894d546af26b855d9f799ced3b2e20093f3de5ddeafa5a",
          "url": "/media/70eb52f59e92db6695894d546af26b855d9f799ced3b2e20093f3de5ddeafa5a"
        },
        {
          "alt": "",
          "label": "問法 2：宅配便を送りたいんですが。",
          "sha256": "a1e3eb1bc50ddd29c0c26fcd34cd38a704ff754cfcc26ecf183f13e2e95fd385",
          "url": "/media/a1e3eb1bc50ddd29c0c26fcd34cd38a704ff754cfcc26ecf183f13e2e95fd385"
        },
        {
          "alt": "",
          "label": "問法 3：この荷物、発送をお願いします。",
          "sha256": "03948752844ef3d1b4e11096d319abe04ac6e7d466875fa09cc49868bbc6770c",
          "url": "/media/03948752844ef3d1b4e11096d319abe04ac6e7d466875fa09cc49868bbc6770c"
        },
        {
          "alt": "",
          "label": "回應：かしこまりました。",
          "sha256": "7a52d3224b6ad11a984ee4dfee397af66a2c3d9cf22c831fb47723e6459c95e4",
          "url": "/media/7a52d3224b6ad11a984ee4dfee397af66a2c3d9cf22c831fb47723e6459c95e4"
        }
      ],
      "context": {
        "en": {
          "after_feedback": "The customer wants to send a parcel. This store offers delivery service; help according to store procedure. Response: かしこまりました。 This is a simulation; nothing is sent.",
          "before": "You are a convenience store clerk at the register. A customer speaks.",
          "choices": [
            {
              "id": "a",
              "text": "Help send the parcel"
            },
            {
              "id": "b",
              "text": "Heat the item"
            },
            {
              "id": "c",
              "text": "Process a ticket refund"
            }
          ],
          "prompt": "Listen to the customer and choose what to do."
        },
        "zh-Hans": {
          "after_feedback": "顾客想寄包裹。这家店提供宅配服务；按店内程序协助寄件。回应：かしこまりました。此为示意，没有真的寄件。",
          "before": "你是便利店店员，站在收银台，顾客开口。",
          "choices": [
            {
              "id": "a",
              "text": "协助寄件"
            },
            {
              "id": "b",
              "text": "帮忙加热"
            },
            {
              "id": "c",
              "text": "办理退票"
            }
          ],
          "prompt": "听顾客的话，选择要做的事。"
        },
        "zh-Hant": {
          "after_feedback": "顧客想寄包裹。這家店提供宅配服務；依店內程序協助寄件。回應：かしこまりました。此為示意，沒有真的寄件。",
          "before": "你是便利商店店員，站在收銀台，顧客開口。",
          "choices": [
            {
              "id": "a",
              "text": "協助寄件"
            },
            {
              "id": "b",
              "text": "幫忙加熱"
            },
            {
              "id": "c",
              "text": "辦理退票"
            }
          ],
          "prompt": "聽顧客的話，選擇要做的事。"
        }
      },
      "decision_images": [],
      "group": "日本便利商店店員",
      "id": "konbini-cashier-shift.konbini-04",
      "images": [
        {
          "alt": "你是店員・顧客說話; 題前情境; 你是便利商店店員，站在收銀台，顧客開口。",
          "label": "題前 zh-Hant",
          "sha256": "99a22ea0232c9ec3069e82ecf28e84faf5228ddffbaab66b56230297ed706224",
          "url": "/media/99a22ea0232c9ec3069e82ecf28e84faf5228ddffbaab66b56230297ed706224"
        },
        {
          "alt": "你是店员・顾客说话; 题前情境; 你是便利店店员，站在收银台，顾客开口。",
          "label": "題前 zh-Hans",
          "sha256": "a9c307ad8ee7fb6fc2a94d08b7ce7b9aeb1179bd1eb8b4180c7769ecfa99e677",
          "url": "/media/a9c307ad8ee7fb6fc2a94d08b7ce7b9aeb1179bd1eb8b4180c7769ecfa99e677"
        },
        {
          "alt": "You: clerk  |  Speaker: customer; Before answering; You are a convenience store clerk at the register. A customer speaks.",
          "label": "題前 en",
          "sha256": "246a342eee68cb9c2cbcbab49aa7cb61286f6a192aaa1207242965e40f88df53",
          "url": "/media/246a342eee68cb9c2cbcbab49aa7cb61286f6a192aaa1207242965e40f88df53"
        },
        {
          "alt": "你是店員・顧客說話; 答後回饋示例; 顧客想寄包裹。這家店提供宅配服務；依店內程序協助寄件。回應：かしこまりました。此為示意，沒有真的寄件。",
          "label": "答後示範 zh-Hant",
          "sha256": "7875aa6026c4a9e76f450cf8059e34951727023b73a3e041b8870ef895684356",
          "url": "/media/7875aa6026c4a9e76f450cf8059e34951727023b73a3e041b8870ef895684356"
        },
        {
          "alt": "你是店员・顾客说话; 答后反馈示例; 顾客想寄包裹。这家店提供宅配服务；按店内程序协助寄件。回应：かしこまりました。此为示意，没有真的寄件。",
          "label": "答後示範 zh-Hans",
          "sha256": "98452ac99a8b25074d5b9817d9117e77717b7b54476ced5993bfa6c02e3c7e70",
          "url": "/media/98452ac99a8b25074d5b9817d9117e77717b7b54476ced5993bfa6c02e3c7e70"
        },
        {
          "alt": "You: clerk  |  Speaker: customer; Example after feedback; The customer wants to send a parcel. This store offers delivery service; help according to store procedure. Response: かしこまりました。 This is a simulation; nothing is sent.",
          "label": "答後示範 en",
          "sha256": "e27e7fec2bc86d3ff0814b4c7c0c2be9c5e7491a8f933d6867adb1303b7bd02a",
          "url": "/media/e27e7fec2bc86d3ff0814b4c7c0c2be9c5e7491a8f933d6867adb1303b7bd02a"
        }
      ],
      "phrases": [
        "荷物を送りたいです。",
        "宅配便を送りたいんですが。",
        "この荷物、発送をお願いします。"
      ],
      "response": "かしこまりました。",
      "source_version": "482766b7ee7c2e8bb61f6b4112c06aa2e9b7f5f34a7defd7cfaff47eac0d9200",
      "version_sha256": "68896e3c6ebcee9bf6830c7ad710ffa61c4ba84239ecc4b20abdd2b141fc164b"
    },
    "data_sha256": "9104cb9fe0e7aa30e687540405fe4d535eb2696fa9a7d11b30b9198b6e7270ee",
    "original_sha256": "831b8f1c50341441b8a741e626aa73d7e7aa5608b77f422c8f4ddfb0c6aa8408"
  },
  {
    "receipt": {
      "tool": "konbini",
      "question_id": "konbini-cashier-shift.konbini-05",
      "current_version_sha256": "863a82a74508af053a30cfd8f08a2f9133b11e4ab9b4430c6d4e0eea0ab1c804",
      "current_source_version": "5a35edef1745a1a4cd83eb04d5ba428d98540b4e25919f364012843a1dd06693",
      "version_match": true,
      "status": "可採用",
      "record": {
        "question_id": "konbini-cashier-shift.konbini-05",
        "version_sha256": "863a82a74508af053a30cfd8f08a2f9133b11e4ab9b4430c6d4e0eea0ab1c804",
        "source_version": "5a35edef1745a1a4cd83eb04d5ba428d98540b4e25919f364012843a1dd06693",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:57:29.496Z"
      }
    },
    "reviewed_question": {
      "audio": [
        {
          "alt": "",
          "label": "問法 1：お箸、二膳ください。",
          "sha256": "1b1fa48067f25bc92cf0511642585c0eadd9a6bd03a1c45c7049b8b9d699b727",
          "url": "/media/1b1fa48067f25bc92cf0511642585c0eadd9a6bd03a1c45c7049b8b9d699b727"
        },
        {
          "alt": "",
          "label": "問法 2：お箸を二膳お願いします。",
          "sha256": "ed7ad6f352863b93dad4ce60405eb693af636024281351a8b25840b12d606bd3",
          "url": "/media/ed7ad6f352863b93dad4ce60405eb693af636024281351a8b25840b12d606bd3"
        },
        {
          "alt": "",
          "label": "問法 3：お箸を二膳もらえますか。",
          "sha256": "8f57d5e2224db0c742baedbb7507a92e4c6cf7a60579ec3de4a08b6e7804f97c",
          "url": "/media/8f57d5e2224db0c742baedbb7507a92e4c6cf7a60579ec3de4a08b6e7804f97c"
        },
        {
          "alt": "",
          "label": "回應：二膳ですね。",
          "sha256": "30f7a6a4d53813776dfeb825daad92a0e4a2e27b2acd6a5b91084c9f60dda874",
          "url": "/media/30f7a6a4d53813776dfeb825daad92a0e4a2e27b2acd6a5b91084c9f60dda874"
        }
      ],
      "context": {
        "en": {
          "after_feedback": "Prepare two pairs. Response: 二膳ですね。",
          "before": "There are enough chopsticks in stock.",
          "choices": [
            {
              "id": "a",
              "text": "Prepare two pairs of chopsticks"
            },
            {
              "id": "b",
              "text": "One pair"
            },
            {
              "id": "c",
              "text": "Two spoons"
            }
          ],
          "prompt": "Listen for the number of pairs."
        },
        "zh-Hans": {
          "after_feedback": "准备两双筷子。回应：二膳ですね。",
          "before": "店里有足够的筷子。",
          "choices": [
            {
              "id": "a",
              "text": "准备两双筷子"
            },
            {
              "id": "b",
              "text": "准备一双"
            },
            {
              "id": "c",
              "text": "准备两支汤匙"
            }
          ],
          "prompt": "听清需要多少双。"
        },
        "zh-Hant": {
          "after_feedback": "客人要兩雙筷子。回應：二膳ですね。",
          "before": "筷子有足夠庫存",
          "choices": [
            {
              "id": "a",
              "text": "準備兩雙筷子"
            },
            {
              "id": "b",
              "text": "準備一雙"
            },
            {
              "id": "c",
              "text": "準備兩支湯匙"
            }
          ]
        }
      },
      "decision_images": [],
      "group": "日本便利商店店員",
      "id": "konbini-cashier-shift.konbini-05",
      "images": [
        {
          "alt": "你是店員・顧客說話; 題前情境; 你是便利商店店員。筷子有足夠庫存",
          "label": "題前 zh-Hant",
          "sha256": "17cbad7266684006215da71263ca8778fc6773eb2e161ff158c25c7673c56c4d",
          "url": "/media/17cbad7266684006215da71263ca8778fc6773eb2e161ff158c25c7673c56c4d"
        },
        {
          "alt": "你是店员・顾客说话; 题前情境; 你是便利店店员。店里有足够的筷子。",
          "label": "題前 zh-Hans",
          "sha256": "6c9f602cb0892dc80f4ce280b788965ce68d692320d14724c56813d79cc7f146",
          "url": "/media/6c9f602cb0892dc80f4ce280b788965ce68d692320d14724c56813d79cc7f146"
        },
        {
          "alt": "You: clerk  |  Speaker: customer; Before answering; You are a convenience store clerk. There are enough chopsticks in stock.",
          "label": "題前 en",
          "sha256": "9052989053e10d000ab7db4ea90199f53ccebce643306220f9844bdf98d09246",
          "url": "/media/9052989053e10d000ab7db4ea90199f53ccebce643306220f9844bdf98d09246"
        },
        {
          "alt": "你是店員・顧客說話; 答後回饋示例; 客人要兩雙筷子。回應：二膳ですね。",
          "label": "答後示範 zh-Hant",
          "sha256": "57ad6a9263bcd520e16fa3159459739fba54787c752a7c7307a40ee7a1c24399",
          "url": "/media/57ad6a9263bcd520e16fa3159459739fba54787c752a7c7307a40ee7a1c24399"
        },
        {
          "alt": "你是店员・顾客说话; 答后反馈示例; 准备两双筷子。回应：二膳ですね。",
          "label": "答後示範 zh-Hans",
          "sha256": "20ceae5723fc6d56d50cf9043259ec1ef68ca91aec79bf002c00a808ee0ad100",
          "url": "/media/20ceae5723fc6d56d50cf9043259ec1ef68ca91aec79bf002c00a808ee0ad100"
        },
        {
          "alt": "You: clerk  |  Speaker: customer; Example after feedback; Prepare two pairs. Response: 二膳ですね。",
          "label": "答後示範 en",
          "sha256": "b7a6b5c4129fae1d367478449f85cd8b7808b84b5417347df57575a5630e90c9",
          "url": "/media/b7a6b5c4129fae1d367478449f85cd8b7808b84b5417347df57575a5630e90c9"
        }
      ],
      "phrases": [
        "お箸、二膳ください。",
        "お箸を二膳お願いします。",
        "お箸を二膳もらえますか。"
      ],
      "response": "二膳ですね。",
      "source_version": "5a35edef1745a1a4cd83eb04d5ba428d98540b4e25919f364012843a1dd06693",
      "version_sha256": "863a82a74508af053a30cfd8f08a2f9133b11e4ab9b4430c6d4e0eea0ab1c804"
    },
    "data_sha256": "9104cb9fe0e7aa30e687540405fe4d535eb2696fa9a7d11b30b9198b6e7270ee",
    "original_sha256": "831b8f1c50341441b8a741e626aa73d7e7aa5608b77f422c8f4ddfb0c6aa8408"
  },
  {
    "receipt": {
      "tool": "konbini",
      "question_id": "konbini-cashier-shift.konbini-06",
      "current_version_sha256": "9dbac59416ef711db2cae3532e814729e07a4afa80a6c569f8c9179bc66eef9e",
      "current_source_version": "bdb8c4996ed219fcc4ab797a08e888db1e2e3ef759f1a5663b235fdb1723482a",
      "version_match": true,
      "status": "可採用",
      "record": {
        "question_id": "konbini-cashier-shift.konbini-06",
        "version_sha256": "9dbac59416ef711db2cae3532e814729e07a4afa80a6c569f8c9179bc66eef9e",
        "source_version": "bdb8c4996ed219fcc4ab797a08e888db1e2e3ef759f1a5663b235fdb1723482a",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:57:53.780Z"
      }
    },
    "reviewed_question": {
      "audio": [
        {
          "alt": "",
          "label": "問法 1：カードで払います。",
          "sha256": "ebe67e2b9085e8334aef5147c66b070ef7427a2c10934f8177eaf1ff109c4fbc",
          "url": "/media/ebe67e2b9085e8334aef5147c66b070ef7427a2c10934f8177eaf1ff109c4fbc"
        },
        {
          "alt": "",
          "label": "問法 2：カード払いでお願いします。",
          "sha256": "13a34431071b46cb359d14d560de9528ed6f54e8e554c2c1b452de5b32c0d785",
          "url": "/media/13a34431071b46cb359d14d560de9528ed6f54e8e554c2c1b452de5b32c0d785"
        },
        {
          "alt": "",
          "label": "問法 3：支払いはカードで。",
          "sha256": "c25218bf54738f374ce1f0c7ff414e9eefe83dd549c487c41097dbc47da21212",
          "url": "/media/c25218bf54738f374ce1f0c7ff414e9eefe83dd549c487c41097dbc47da21212"
        },
        {
          "alt": "",
          "label": "回應：かしこまりました。",
          "sha256": "fec27dd31a253295ce6a4135c18432bc03b6e7941ec26661f0c0e0370ba12c76",
          "url": "/media/fec27dd31a253295ce6a4135c18432bc03b6e7941ec26661f0c0e0370ba12c76"
        }
      ],
      "context": {
        "en": {
          "after_feedback": "The customer chooses to pay by card. The store terminal accepts this card; guide the customer using its prompts. Response: かしこまりました。 This is a simulation; payment is not completed.",
          "before": "You are a convenience store clerk at the register. A customer speaks.",
          "choices": [
            {
              "id": "a",
              "text": "Direct the customer to pay by card"
            },
            {
              "id": "b",
              "text": "Take cash"
            },
            {
              "id": "c",
              "text": "Top up a transport card"
            }
          ],
          "prompt": "Listen to the customer and choose what to do."
        },
        "zh-Hans": {
          "after_feedback": "顾客选择用卡付款。该店终端接受这张卡；引导顾客按终端提示操作。回应：かしこまりました。此为示意，尚未完成付款。",
          "before": "你是便利店店员，站在收银台，顾客开口。",
          "choices": [
            {
              "id": "a",
              "text": "引导刷卡"
            },
            {
              "id": "b",
              "text": "收现金"
            },
            {
              "id": "c",
              "text": "给交通卡充值"
            }
          ],
          "prompt": "听顾客的话，选择要做的事。"
        },
        "zh-Hant": {
          "after_feedback": "顧客選擇用卡付款。此店終端接受這張卡；引導顧客依終端提示操作。回應：かしこまりました。此為示意，尚未完成付款。",
          "before": "你是便利商店店員，站在收銀台，顧客開口。",
          "choices": [
            {
              "id": "a",
              "text": "引導刷卡"
            },
            {
              "id": "b",
              "text": "收現金"
            },
            {
              "id": "c",
              "text": "使用交通卡加值"
            }
          ],
          "prompt": "聽顧客的話，選擇要做的事。"
        }
      },
      "decision_images": [],
      "group": "日本便利商店店員",
      "id": "konbini-cashier-shift.konbini-06",
      "images": [
        {
          "alt": "你是店員・顧客說話; 題前情境; 你是便利商店店員，站在收銀台，顧客開口。",
          "label": "題前 zh-Hant",
          "sha256": "99a22ea0232c9ec3069e82ecf28e84faf5228ddffbaab66b56230297ed706224",
          "url": "/media/99a22ea0232c9ec3069e82ecf28e84faf5228ddffbaab66b56230297ed706224"
        },
        {
          "alt": "你是店员・顾客说话; 题前情境; 你是便利店店员，站在收银台，顾客开口。",
          "label": "題前 zh-Hans",
          "sha256": "a9c307ad8ee7fb6fc2a94d08b7ce7b9aeb1179bd1eb8b4180c7769ecfa99e677",
          "url": "/media/a9c307ad8ee7fb6fc2a94d08b7ce7b9aeb1179bd1eb8b4180c7769ecfa99e677"
        },
        {
          "alt": "You: clerk  |  Speaker: customer; Before answering; You are a convenience store clerk at the register. A customer speaks.",
          "label": "題前 en",
          "sha256": "246a342eee68cb9c2cbcbab49aa7cb61286f6a192aaa1207242965e40f88df53",
          "url": "/media/246a342eee68cb9c2cbcbab49aa7cb61286f6a192aaa1207242965e40f88df53"
        },
        {
          "alt": "你是店員・顧客說話; 答後回饋示例; 顧客選擇用卡付款。此店終端接受這張卡；引導顧客依終端提示操作。回應：かしこまりました。此為示意，尚未完成付款。",
          "label": "答後示範 zh-Hant",
          "sha256": "c8f1c929531557b73c761e92f478bba1ea075de1af2e8be6756f1933d9c2566e",
          "url": "/media/c8f1c929531557b73c761e92f478bba1ea075de1af2e8be6756f1933d9c2566e"
        },
        {
          "alt": "你是店员・顾客说话; 答后反馈示例; 顾客选择用卡付款。该店终端接受这张卡；引导顾客按终端提示操作。回应：かしこまりました。此为示意，尚未完成付款。",
          "label": "答後示範 zh-Hans",
          "sha256": "7a896f06b3e2e283cd780a0d366fefaa215e5b01308c60aef33b81c9387f1d23",
          "url": "/media/7a896f06b3e2e283cd780a0d366fefaa215e5b01308c60aef33b81c9387f1d23"
        },
        {
          "alt": "You: clerk  |  Speaker: customer; Example after feedback; The customer chooses to pay by card. The store terminal accepts this card; guide the customer using its prompts. Response: かしこまりました。 This is a simulation; payment is not completed.",
          "label": "答後示範 en",
          "sha256": "d2eceb921720fa9c36af38653701c51fdc540023167ddeb4fe7a4f7c9eef471f",
          "url": "/media/d2eceb921720fa9c36af38653701c51fdc540023167ddeb4fe7a4f7c9eef471f"
        }
      ],
      "phrases": [
        "カードで払います。",
        "カード払いでお願いします。",
        "支払いはカードで。"
      ],
      "response": "かしこまりました。",
      "source_version": "bdb8c4996ed219fcc4ab797a08e888db1e2e3ef759f1a5663b235fdb1723482a",
      "version_sha256": "9dbac59416ef711db2cae3532e814729e07a4afa80a6c569f8c9179bc66eef9e"
    },
    "data_sha256": "9104cb9fe0e7aa30e687540405fe4d535eb2696fa9a7d11b30b9198b6e7270ee",
    "original_sha256": "831b8f1c50341441b8a741e626aa73d7e7aa5608b77f422c8f4ddfb0c6aa8408"
  }
]
```
