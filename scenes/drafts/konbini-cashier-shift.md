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
