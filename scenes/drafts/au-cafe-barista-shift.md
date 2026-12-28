# 咖啡店吧台（店員） — au-cafe-barista-shift

**校準整合基底，非執行資料。** 來源 `DO-NOT-SHIP-calibration-integrated-v2.json` SHA `b82c894368c07834cfcc3f2aeccefeb2660bed8579405c1a3b1b7cd1f4666c6a`；舊題前、較新視覺及使用者決定須逐題比對，不能由此反向覆蓋。包含內部前提和答案，時序、音畫、權利、圖鑑及原生 App 待核；既有免重聽保留原範圍。

```json
{
  "scene_id": "au-cafe-barista-shift",
  "title": "咖啡店吧台（店員）",
  "destination": "澳洲",
  "location": "雪梨，虛構咖啡店",
  "learning_language": "en-AU",
  "explanation_languages": [
    "zh-Hant",
    "zh-Hans"
  ],
  "primary_audience": "打工度假",
  "additional_audiences": [
    "留學生"
  ],
  "access": "lifetime",
  "user_role": "店員",
  "speaker_or_device": "客人",
  "premise_internal": "永久會員，加標留學生。虛構雪梨咖啡店，使用者為店員；客人每題在已問完對應問題後給出選擇；畫面各自標示杯量、奶類、溫度、外帶、姓名與付款的訂單狀態，05 已先詢問名字。與未來 au-cafe-order 共用虛構菜單、杯量與背景。en-AU 試聽聲音與詞條候選見 [素材核對](assets/README.md)，圖片與母語審聽待核；第三版疊咖啡機背景。"
}
```
## au-cafe-barista-shift.cafe-01

```json
{
  "question_id_candidate": "au-cafe-barista-shift.cafe-01",
  "legacy_short_id": "cafe-01",
  "speaker": "客人",
  "situation_internal": "選 large flat white",
  "understanding_and_response_internal_zh_hant": "A large flat white.｜記錄大杯 flat white。",
  "explanation_after_zh_hans": "客人点大杯 flat white。",
  "explanation_after_en_for_ja": null,
  "learner_facing": {
    "zh-Hant": {
      "before": "空白訂單，菜單顯示所有杯量及飲品。",
      "choices": [
        {
          "id": "a",
          "text": "large flat white"
        },
        {
          "id": "b",
          "text": "small flat white"
        },
        {
          "id": "c",
          "text": "large tea"
        }
      ],
      "after_feedback": "客人點了一杯大杯 flat white。"
    },
    "zh-Hans": {
      "before": "订单为空，菜单上有杯量和饮品。",
      "prompt": "听客人点单。",
      "choices": [
        {
          "id": "a",
          "text": "large flat white"
        },
        {
          "id": "b",
          "text": "small flat white"
        },
        {
          "id": "c",
          "text": "large tea"
        }
      ],
      "after_feedback": "订单加入 large flat white。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "訂單顯示 large flat white",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "au-cafe-barista-shift.cafe-01.p1",
      "mode": "audio",
      "text": "Can I get a large flat white?",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/cafe-01-p1.mp3",
        "sha256": "f678cf4bd80cc3e2a1c557a074b173dde6486b1e68a210ea069d80f06181f13e"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-cafe-barista-shift.cafe-01.p2",
      "mode": "audio",
      "text": "A large flat white, please.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/cafe-01-p2.mp3",
        "sha256": "765f4f1d66835e3784a77292bccad5a659eb2af6bff3a8a7191ae7e258c28a5c"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-cafe-barista-shift.cafe-01.p3",
      "mode": "audio",
      "text": "Could I have a large flat white?",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "final-mix-v1/mix/cafe-01-p3.mp3",
        "sha256": "b0362bb94c2a4f6a42a0f08093f5beddeffa44d44ef4722f47ec26758a96c454"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "A large flat white.",
    "audio": {
      "path": "assets/audio-v3/cafe-01-reply.mp3",
      "sha256": "71318209660c9494ab844889300a01e8aed9c350cb9cae5e2f22696ab2f0ec15"
    },
    "voice": "en-AU-Chirp3-HD-Orus",
    "language": "en-AU"
  },
  "screen_feedback": [],
  "atlas": {
    "direction": "zh-en",
    "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
    "status": "no_suitable_confirmed_id_dependency_or_empty_decision_required",
    "recommended": [],
    "conditional": [],
    "not_equivalent": [
      "coffee-machine",
      "coffee-maker",
      "cafe"
    ],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [
      "flat white"
    ],
    "condition": "",
    "reviewed_judgement": "**確切詞頭缺口（限快照）／需確認**：`flat white`",
    "reviewed_rationale": "無完全相等主詞；`coffee-machine`、`coffee-maker` 是設備，`cafe` 是地點，均不是這種飲品，也不能說明 large。",
    "previous_v5_candidate_ids": [],
    "formal_db_binding": "not_performed",
    "empty_id_policy": "no suitable confirmed ID: atlas dedup / product decision needed; not completed",
    "regional_image_review": "CDN returned 403; local/historical evidence and unresolved regional/rights conditions: australia-image-access/independent-review.md; not proof of current remote bytes"
  },
  "work_minutes": {
    "writing": "not_recorded",
    "review": "not_recorded_per_question",
    "rework": "not_recorded"
  }
}
```
## au-cafe-barista-shift.cafe-02

```json
{
  "question_id_candidate": "au-cafe-barista-shift.cafe-02",
  "legacy_short_id": "cafe-02",
  "speaker": "客人",
  "situation_internal": "牛奶選燕麥奶",
  "understanding_and_response_internal_zh_hant": "With oat milk.｜記錄燕麥奶。",
  "explanation_after_zh_hans": "客人要燕麦奶。",
  "explanation_after_en_for_ja": null,
  "learner_facing": {
    "zh-Hant": {
      "before": "已點 large flat white，尚未選奶類。",
      "choices": [
        {
          "id": "a",
          "text": "oat milk"
        },
        {
          "id": "b",
          "text": "dairy milk"
        },
        {
          "id": "c",
          "text": "soy milk"
        }
      ],
      "after_feedback": "客人要燕麥奶。"
    },
    "zh-Hans": {
      "before": "订单已有 large flat white，还没选奶。",
      "prompt": "听客人选择奶类。",
      "choices": [
        {
          "id": "a",
          "text": "燕麦奶"
        },
        {
          "id": "b",
          "text": "普通牛奶"
        },
        {
          "id": "c",
          "text": "豆奶"
        }
      ],
      "after_feedback": "订单加入燕麦奶。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "加入 oat milk",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "au-cafe-barista-shift.cafe-02.p1",
      "mode": "audio",
      "text": "Oat milk, please.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/cafe-02-p1.mp3",
        "sha256": "e9ba0d85c3d4e91f7183a5668a66ee2a5e5f3a220edb4120b62d99286b988feb"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-cafe-barista-shift.cafe-02.p2",
      "mode": "audio",
      "text": "Could I have that with oat milk?",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/cafe-02-p2.mp3",
        "sha256": "a465e1063cec18b469e6ee453f523880902a0555a8d45f90195197566a75b9c5"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-cafe-barista-shift.cafe-02.p3",
      "mode": "audio",
      "text": "Make that with oat milk, please.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "final-mix-v1/mix/cafe-02-p3.mp3",
        "sha256": "ea260a501fbd445d3604993def206c21f7cf70375788e26d844679bddaeed7ed"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "With oat milk.",
    "audio": {
      "path": "assets/audio-v3/cafe-02-reply.mp3",
      "sha256": "727421445591c76d10148b5b0348a3c3ce3eed601d0d84b4b0cd1a273e6effd1"
    },
    "voice": "en-AU-Chirp3-HD-Orus",
    "language": "en-AU"
  },
  "screen_feedback": [],
  "atlas": {
    "direction": "zh-en",
    "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
    "status": "no_suitable_confirmed_id_dependency_or_empty_decision_required",
    "recommended": [],
    "conditional": [],
    "not_equivalent": [
      "coffee-machine"
    ],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [
      "oat milk"
    ],
    "condition": "",
    "reviewed_judgement": "**確切詞頭缺口（限快照）／需確認**：`oat milk`",
    "reviewed_rationale": "無完全相等主詞；燕麥奶是客製奶種，不可用 `coffee-machine` 或其他不相符品項代替。",
    "previous_v5_candidate_ids": [],
    "formal_db_binding": "not_performed",
    "empty_id_policy": "no suitable confirmed ID: atlas dedup / product decision needed; not completed",
    "regional_image_review": "CDN returned 403; local/historical evidence and unresolved regional/rights conditions: australia-image-access/independent-review.md; not proof of current remote bytes"
  },
  "work_minutes": {
    "writing": "not_recorded",
    "review": "not_recorded_per_question",
    "rework": "not_recorded"
  }
}
```
## au-cafe-barista-shift.cafe-03

```json
{
  "question_id_candidate": "au-cafe-barista-shift.cafe-03",
  "legacy_short_id": "cafe-03",
  "speaker": "客人",
  "situation_internal": "溫度 extra hot",
  "understanding_and_response_internal_zh_hant": "Extra hot.｜記錄較熱。",
  "explanation_after_zh_hans": "客人要饮品加热至 extra hot。",
  "explanation_after_en_for_ja": null,
  "learner_facing": {
    "zh-Hant": {
      "before": "已點 large flat white 和 oat milk，尚未指定溫度。",
      "choices": [
        {
          "id": "a",
          "text": "extra hot"
        },
        {
          "id": "b",
          "text": "iced"
        },
        {
          "id": "c",
          "text": "regular temperature"
        }
      ],
      "after_feedback": "客人要求 extra hot。"
    },
    "zh-Hans": {
      "before": "订单已有 large flat white 和燕麦奶。",
      "prompt": "听客人选择温度。",
      "choices": [
        {
          "id": "a",
          "text": "extra hot"
        },
        {
          "id": "b",
          "text": "冰的"
        },
        {
          "id": "c",
          "text": "正常温度"
        }
      ],
      "after_feedback": "记录 extra hot。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "加入 extra hot",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "au-cafe-barista-shift.cafe-03.p1",
      "mode": "audio",
      "text": "Extra hot, please.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/cafe-03-p1.mp3",
        "sha256": "1ebbde3fd7b9080c8a581e21c57f1c6c025f9c69dadf8a6779a247ee3a4118cd"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-cafe-barista-shift.cafe-03.p2",
      "mode": "audio",
      "text": "Could you make it extra hot?",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/cafe-03-p2.mp3",
        "sha256": "ae41be0b79f5719adc726ee0011adbcdc202ce3a1a5ea4dc1a8190e5225b09d8"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-cafe-barista-shift.cafe-03.p3",
      "mode": "audio",
      "text": "Can I have that extra hot?",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "final-mix-v1/mix/cafe-03-p3.mp3",
        "sha256": "0d030b1cd456d4f1a363eed9d36aaa83724742398f0317459e274e85786f10a9"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "Extra hot.",
    "audio": {
      "path": "assets/audio-v3/cafe-03-reply.mp3",
      "sha256": "417191db036bceeed325406a0c36aee0fb4e38c0adc158e31d62ef16f760937b"
    },
    "voice": "en-AU-Chirp3-HD-Orus",
    "language": "en-AU"
  },
  "screen_feedback": [],
  "atlas": {
    "direction": "zh-en",
    "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
    "status": "no_suitable_confirmed_id_dependency_or_empty_decision_required",
    "recommended": [],
    "conditional": [],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [],
    "condition": "extra hot 是溫度要求，不能以設備替代，也不暗示絕對溫度；空列方案需確認。",
    "reviewed_judgement": "**需確認**",
    "reviewed_rationale": "`extra hot` 是溫度要求；快照無完全相等主詞，不以「加熱區」代替客人要求，也不暗示指定絕對溫度。是否建立圖鑑詞條或允許空列須按詞庫範圍決定。",
    "previous_v5_candidate_ids": [],
    "formal_db_binding": "not_performed",
    "empty_id_policy": "no suitable confirmed ID: atlas dedup / product decision needed; not completed",
    "regional_image_review": "CDN returned 403; local/historical evidence and unresolved regional/rights conditions: australia-image-access/independent-review.md; not proof of current remote bytes"
  },
  "work_minutes": {
    "writing": "not_recorded",
    "review": "not_recorded_per_question",
    "rework": "not_recorded"
  }
}
```
## au-cafe-barista-shift.cafe-04

```json
{
  "question_id_candidate": "au-cafe-barista-shift.cafe-04",
  "legacy_short_id": "cafe-04",
  "speaker": "客人",
  "situation_internal": "外帶",
  "understanding_and_response_internal_zh_hant": "Takeaway.｜外帶。",
  "explanation_after_zh_hans": "客人要外带。",
  "explanation_after_en_for_ja": null,
  "learner_facing": {
    "zh-Hant": {
      "before": "已記飲品、奶類及溫度，尚未選內用或外帶。",
      "choices": [
        {
          "id": "a",
          "text": "takeaway"
        },
        {
          "id": "b",
          "text": "eat in"
        },
        {
          "id": "c",
          "text": "cancel order"
        }
      ],
      "after_feedback": "客人要外帶。"
    },
    "zh-Hans": {
      "before": "已记录饮品、奶类与温度。",
      "prompt": "听客人选择堂食还是外带。",
      "choices": [
        {
          "id": "a",
          "text": "外带"
        },
        {
          "id": "b",
          "text": "堂食"
        },
        {
          "id": "c",
          "text": "取消订单"
        }
      ],
      "after_feedback": "记录外带。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "加入 takeaway",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "au-cafe-barista-shift.cafe-04.p1",
      "mode": "audio",
      "text": "Takeaway, please.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/cafe-04-p1.mp3",
        "sha256": "49b6244e5d96802a70629f8378df959f660260a73fba9eda45ebb6876a7ca8cd"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-cafe-barista-shift.cafe-04.p2",
      "mode": "audio",
      "text": "I'll take it away.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/cafe-04-p2.mp3",
        "sha256": "8ba6237a4a817a95421275e5404fbeed4fb680fc940d59d0b4affc8cdd583657"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-cafe-barista-shift.cafe-04.p3",
      "mode": "audio",
      "text": "Can I get that to take away?",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "final-mix-v1/mix/cafe-04-p3.mp3",
        "sha256": "f4751c40f32bc30a8d70c1dfffb00d74f989853913adaff8a3e2e8ca7d89f48f"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "Takeaway.",
    "audio": {
      "path": "assets/audio-v3/cafe-04-reply.mp3",
      "sha256": "8863f4e470b5fe65c3a8c6c19cd8b92eb8a75a20d1095d28091f16f44ff1a7d2"
    },
    "voice": "en-AU-Chirp3-HD-Orus",
    "language": "en-AU"
  },
  "screen_feedback": [],
  "atlas": {
    "direction": "zh-en",
    "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
    "status": "no_suitable_confirmed_id_dependency_or_empty_decision_required",
    "recommended": [],
    "conditional": [],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [
      "takeaway"
    ],
    "condition": "不可用設備或杯子代替外帶方式；別名由主圖鑑查重。",
    "reviewed_judgement": "**確切詞頭缺口（限快照）／需確認**：`takeaway`",
    "reviewed_rationale": "無完全相等主詞；無證據顯示現有的咖啡機或杯子等於外帶方式，不能硬連。別名或其他寫法須由主圖鑑查重。",
    "previous_v5_candidate_ids": [],
    "formal_db_binding": "not_performed",
    "empty_id_policy": "no suitable confirmed ID: atlas dedup / product decision needed; not completed",
    "regional_image_review": "CDN returned 403; local/historical evidence and unresolved regional/rights conditions: australia-image-access/independent-review.md; not proof of current remote bytes"
  },
  "work_minutes": {
    "writing": "not_recorded",
    "review": "not_recorded_per_question",
    "rework": "not_recorded"
  }
}
```
## au-cafe-barista-shift.cafe-05

```json
{
  "question_id_candidate": "au-cafe-barista-shift.cafe-05",
  "legacy_short_id": "cafe-05",
  "speaker": "客人",
  "situation_internal": "名字為 Sam",
  "understanding_and_response_internal_zh_hant": "Sam, thanks.｜杯上標示 Sam。",
  "explanation_after_zh_hans": "客人名字是 Sam。",
  "explanation_after_en_for_ja": null,
  "learner_facing": {
    "zh-Hant": {
      "before": "已詢問名字，姓名欄空白。",
      "choices": [
        {
          "id": "a",
          "text": "Sam"
        },
        {
          "id": "b",
          "text": "Pam"
        },
        {
          "id": "c",
          "text": "Dan"
        }
      ],
      "after_feedback": "客人的名字是 Sam。"
    },
    "zh-Hans": {
      "before": "已询问客人的名字。",
      "prompt": "听清名字并选择。",
      "choices": [
        {
          "id": "a",
          "text": "Sam"
        },
        {
          "id": "b",
          "text": "Pam"
        },
        {
          "id": "c",
          "text": "Dan"
        }
      ],
      "after_feedback": "在订单上记录 Sam。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "姓名加入 Sam",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "au-cafe-barista-shift.cafe-05.p1",
      "mode": "audio",
      "text": "Sam.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/cafe-05-p1.mp3",
        "sha256": "725f52fb9c87a51c015b6082335d3407520c11b23a34c2dce63fba7511104e96"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-cafe-barista-shift.cafe-05.p2",
      "mode": "audio",
      "text": "It's Sam.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/cafe-05-p2.mp3",
        "sha256": "954e210a800d26ea49e23c280ed235bff1d4efe1bbe88f6fea4a1308fe463ba6"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-cafe-barista-shift.cafe-05.p3",
      "mode": "audio",
      "text": "The name's Sam.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "final-mix-v1/mix/cafe-05-p3.mp3",
        "sha256": "b0f82d450cb0b5b279309cf74b32746c196845ef2b4e65ed3c672a737ae279f4"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "Sam, thanks.",
    "audio": {
      "path": "assets/audio-v3/cafe-05-reply.mp3",
      "sha256": "4bb3dd68c7912af4f53600f0e2ba60a6e3ed5ad7ca259de2dcc08f8262e380cc"
    },
    "voice": "en-AU-Chirp3-HD-Orus",
    "language": "en-AU"
  },
  "screen_feedback": [],
  "atlas": {
    "direction": "zh-en",
    "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
    "status": "no_suitable_confirmed_id_dependency_or_empty_decision_required",
    "recommended": [],
    "conditional": [],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [],
    "condition": "Sam 為虛構姓名，不應作通用主詞；空列需確認。",
    "reviewed_judgement": "**無適合主詞／需確認是否空列**",
    "reviewed_rationale": "Sam 是本題虛構姓名；不應把人名建立為通用主詞，也不能把 café／barista 硬當顧客姓名。",
    "previous_v5_candidate_ids": [],
    "formal_db_binding": "not_performed",
    "empty_id_policy": "no suitable confirmed ID: atlas dedup / product decision needed; not completed",
    "regional_image_review": "CDN returned 403; local/historical evidence and unresolved regional/rights conditions: australia-image-access/independent-review.md; not proof of current remote bytes"
  },
  "work_minutes": {
    "writing": "not_recorded",
    "review": "not_recorded_per_question",
    "rework": "not_recorded"
  }
}
```
## au-cafe-barista-shift.cafe-06

```json
{
  "question_id_candidate": "au-cafe-barista-shift.cafe-06",
  "legacy_short_id": "cafe-06",
  "speaker": "客人",
  "situation_internal": "選刷卡",
  "understanding_and_response_internal_zh_hant": "Sure.｜引導刷卡。",
  "explanation_after_zh_hans": "客人选择刷卡；引导操作付款终端。",
  "explanation_after_en_for_ja": null,
  "learner_facing": {
    "zh-Hant": {
      "before": "已記 Sam 的訂單，付款方式尚未選。",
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
          "text": "取消訂單"
        }
      ],
      "after_feedback": "客人選擇刷卡付款。"
    },
    "zh-Hans": {
      "before": "已确认 Sam 的订单，终端接受刷卡。",
      "prompt": "听客人选择付款方式。",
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
          "text": "取消订单"
        }
      ],
      "after_feedback": "引导刷卡；示意不会完成付款。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "顯示終端，不宣稱完成付款",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "au-cafe-barista-shift.cafe-06.p1",
      "mode": "audio",
      "text": "I'll pay by card.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/cafe-06-p1.mp3",
        "sha256": "035a70e921556746c96e0715f07b4d8e11d8a1beea9cd767fe95a031c30889f1"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-cafe-barista-shift.cafe-06.p2",
      "mode": "audio",
      "text": "Card, please.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/cafe-06-p2.mp3",
        "sha256": "792fb49df5a06fcf3a9c5cd1d1ec2ce20dddc51d06ef122973c1f96d2e60de92"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-cafe-barista-shift.cafe-06.p3",
      "mode": "audio",
      "text": "Can I pay with card?",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "final-mix-v1/mix/cafe-06-p3.mp3",
        "sha256": "8cd32ac75add2b7395535f0c15e202753a3018796057c2e109c192bda777f1ec"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "Sure.",
    "audio": {
      "path": "assets/audio-v3/cafe-06-reply.mp3",
      "sha256": "d7ea6006b525e3e92d5ab1f1102ecd3c616f4637c07f90cba265365f7404ce51"
    },
    "voice": "en-AU-Chirp3-HD-Orus",
    "language": "en-AU"
  },
  "screen_feedback": [],
  "atlas": {
    "direction": "zh-en",
    "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
    "status": "reviewed_recommendation_not_formal_binding",
    "recommended": [
      {
        "id": "payment-terminal",
        "target_word": "payment terminal",
        "kind_or_condition": "context"
      }
    ],
    "conditional": [],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [],
    "condition": "終端只指設備，不等於刷卡付款；澳洲圖遠端未驗。",
    "reviewed_judgement": "**可建議語境連結**：`payment-terminal`",
    "reviewed_rationale": "顧客要求刷卡，前提有刷卡操作；付款終端詞條可表示設備，不能代替「刷卡付款」動作或特定銀行卡。圖片本機與 API 內容 hash 的限制見下。",
    "previous_v5_candidate_ids": [
      "payment-terminal"
    ],
    "formal_db_binding": "not_performed",
    "empty_id_policy": "recommendation only; final binding pending",
    "regional_image_review": "CDN returned 403; local/historical evidence and unresolved regional/rights conditions: australia-image-access/independent-review.md; not proof of current remote bytes"
  },
  "work_minutes": {
    "writing": "not_recorded",
    "review": "not_recorded_per_question",
    "rework": "not_recorded"
  }
}
```

## 澳洲日文字幕：已採用版本限定

使用者原始匯出之日文文字 accept，僅限下列題 ID、來源版本、音軌索引或畫面版；收件 SHA `81e2b37945974570040793cc14b6729e97b0aa06df9963daeb763bde0debe4ba`。不得自動移轉到其他題版或較新實景；原候選的待審標籤由此同版收件覆蓋，其餘權利、母語、時序與 App 不因此通過。畫面文字先維持答後及時序封鎖；未核對音訊播放，既有免重聽保持原範圍。

```json
[
  {
    "question_id": "au-cafe-barista-shift.cafe-01",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Can I get a large flat white?",
    "ja_accepted": "ラージのフラットホワイトをいただけますか。",
    "source_pointer": "/scenes/4/questions/0/variants/0",
    "audio_sha256": "f678cf4bd80cc3e2a1c557a074b173dde6486b1e68a210ea069d80f06181f13e",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-01",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "A large flat white, please.",
    "ja_accepted": "ラージのフラットホワイトをお願いします。",
    "source_pointer": "/scenes/4/questions/0/variants/1",
    "audio_sha256": "765f4f1d66835e3784a77292bccad5a659eb2af6bff3a8a7191ae7e258c28a5c",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-01",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Could I have a large flat white?",
    "ja_accepted": "ラージのフラットホワイトをいただけますか。",
    "source_pointer": "/scenes/4/questions/0/variants/2",
    "audio_sha256": "b0362bb94c2a4f6a42a0f08093f5beddeffa44d44ef4722f47ec26758a96c454",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-01",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "A large flat white.",
    "ja_accepted": "ラージのフラットホワイトですね。",
    "source_pointer": "/scenes/4/questions/0/spoken_response/text",
    "audio_sha256": "71318209660c9494ab844889300a01e8aed9c350cb9cae5e2f22696ab2f0ec15",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-02",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Oat milk, please.",
    "ja_accepted": "オーツミルクでお願いします。",
    "source_pointer": "/scenes/4/questions/1/variants/0",
    "audio_sha256": "e9ba0d85c3d4e91f7183a5668a66ee2a5e5f3a220edb4120b62d99286b988feb",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-02",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Could I have that with oat milk?",
    "ja_accepted": "オーツミルクにしていただけますか。",
    "source_pointer": "/scenes/4/questions/1/variants/1",
    "audio_sha256": "a465e1063cec18b469e6ee453f523880902a0555a8d45f90195197566a75b9c5",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-02",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Make that with oat milk, please.",
    "ja_accepted": "オーツミルクでお願いします。",
    "source_pointer": "/scenes/4/questions/1/variants/2",
    "audio_sha256": "ea260a501fbd445d3604993def206c21f7cf70375788e26d844679bddaeed7ed",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-02",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "With oat milk.",
    "ja_accepted": "オーツミルクですね。",
    "source_pointer": "/scenes/4/questions/1/spoken_response/text",
    "audio_sha256": "727421445591c76d10148b5b0348a3c3ce3eed601d0d84b4b0cd1a273e6effd1",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-03",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Extra hot, please.",
    "ja_accepted": "特に熱めでお願いします。",
    "source_pointer": "/scenes/4/questions/2/variants/0",
    "audio_sha256": "1ebbde3fd7b9080c8a581e21c57f1c6c025f9c69dadf8a6779a247ee3a4118cd",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-03",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Could you make it extra hot?",
    "ja_accepted": "特に熱めにしていただけますか。",
    "source_pointer": "/scenes/4/questions/2/variants/1",
    "audio_sha256": "ae41be0b79f5719adc726ee0011adbcdc202ce3a1a5ea4dc1a8190e5225b09d8",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-03",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Can I have that extra hot?",
    "ja_accepted": "特に熱めにしていただけますか。",
    "source_pointer": "/scenes/4/questions/2/variants/2",
    "audio_sha256": "0d030b1cd456d4f1a363eed9d36aaa83724742398f0317459e274e85786f10a9",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-03",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Extra hot.",
    "ja_accepted": "特に熱めですね。",
    "source_pointer": "/scenes/4/questions/2/spoken_response/text",
    "audio_sha256": "417191db036bceeed325406a0c36aee0fb4e38c0adc158e31d62ef16f760937b",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-04",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Takeaway, please.",
    "ja_accepted": "持ち帰りでお願いします。",
    "source_pointer": "/scenes/4/questions/3/variants/0",
    "audio_sha256": "49b6244e5d96802a70629f8378df959f660260a73fba9eda45ebb6876a7ca8cd",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-04",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "I'll take it away.",
    "ja_accepted": "持ち帰ります。",
    "source_pointer": "/scenes/4/questions/3/variants/1",
    "audio_sha256": "8ba6237a4a817a95421275e5404fbeed4fb680fc940d59d0b4affc8cdd583657",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-04",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Can I get that to take away?",
    "ja_accepted": "持ち帰りにできますか。",
    "source_pointer": "/scenes/4/questions/3/variants/2",
    "audio_sha256": "f4751c40f32bc30a8d70c1dfffb00d74f989853913adaff8a3e2e8ca7d89f48f",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-04",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Takeaway.",
    "ja_accepted": "持ち帰りですね。",
    "source_pointer": "/scenes/4/questions/3/spoken_response/text",
    "audio_sha256": "8863f4e470b5fe65c3a8c6c19cd8b92eb8a75a20d1095d28091f16f44ff1a7d2",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-05",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Sam.",
    "ja_accepted": "サムです。",
    "source_pointer": "/scenes/4/questions/4/variants/0",
    "audio_sha256": "725f52fb9c87a51c015b6082335d3407520c11b23a34c2dce63fba7511104e96",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-05",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "It's Sam.",
    "ja_accepted": "サムです。",
    "source_pointer": "/scenes/4/questions/4/variants/1",
    "audio_sha256": "954e210a800d26ea49e23c280ed235bff1d4efe1bbe88f6fea4a1308fe463ba6",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-05",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "The name's Sam.",
    "ja_accepted": "名前はサムです。",
    "source_pointer": "/scenes/4/questions/4/variants/2",
    "audio_sha256": "b0f82d450cb0b5b279309cf74b32746c196845ef2b4e65ed3c672a737ae279f4",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-05",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Sam, thanks.",
    "ja_accepted": "サムですね。ありがとうございます。",
    "source_pointer": "/scenes/4/questions/4/spoken_response/text",
    "audio_sha256": "4bb3dd68c7912af4f53600f0e2ba60a6e3ed5ad7ca259de2dcc08f8262e380cc",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-06",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "I'll pay by card.",
    "ja_accepted": "カードで払います。",
    "source_pointer": "/scenes/4/questions/5/variants/0",
    "audio_sha256": "035a70e921556746c96e0715f07b4d8e11d8a1beea9cd767fe95a031c30889f1",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-06",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Card, please.",
    "ja_accepted": "カードでお願いします。",
    "source_pointer": "/scenes/4/questions/5/variants/1",
    "audio_sha256": "792fb49df5a06fcf3a9c5cd1d1ec2ce20dddc51d06ef122973c1f96d2e60de92",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-06",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Can I pay with card?",
    "ja_accepted": "カードで払えますか。",
    "source_pointer": "/scenes/4/questions/5/variants/2",
    "audio_sha256": "8cd32ac75add2b7395535f0c15e202753a3018796057c2e109c192bda777f1ec",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-cafe-barista-shift.cafe-06",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Sure.",
    "ja_accepted": "はい、どうぞ。",
    "source_pointer": "/scenes/4/questions/5/spoken_response/text",
    "audio_sha256": "d7ea6006b525e3e92d5ab1f1102ecd3c616f4637c07f90cba265365f7404ce51",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-barista-subtitle-review-v2.json",
    "review_sha256": "9fd35319bd65f415f0a742c8dee441d6e640d08ff5e12129c4f904ea508dd22a",
    "candidate_sha256": "4d72e7442b1a2ec3e1a0a4578af9847691f105e427289eb78783409c629be3ad",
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
    "question_id": "au-cafe-barista-shift.cafe-01",
    "source_version": "60dfec97127cfdd941b49800d8026c8c16be80e88d9b99fc4f0b4589c2ca49c3",
    "review_version_sha256": "a44cbef3adc9a90bf09e6b09fd995e14f40ba5e16bf253b8110d84b19475dcfb",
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
    "question_id": "au-cafe-barista-shift.cafe-02",
    "source_version": "abcfece3ba0a786503456d2a64fdcd7cb35c8dd50bf4d22bf1095ce38beefd93",
    "review_version_sha256": "e3453ed2ba8a455d4c8415cee2d1390fcdac99c3863705d9366bdef680c1ffa7",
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
    "question_id": "au-cafe-barista-shift.cafe-03",
    "source_version": "19eee7d5df72282540e2f4e56f2a0e5e410eea586b8e684c3098dd68c12a87a0",
    "review_version_sha256": "7277860e28faa7827ebc501733a0bf3afe7a942ce10a121a5bbbd1951d1cc94d",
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
    "question_id": "au-cafe-barista-shift.cafe-04",
    "source_version": "af76e38f8a5dc86e1fd18fa06a6d7ba53894c657ec6ef682c5348505fff3f033",
    "review_version_sha256": "bac9303d56023a7ce3aaf07ef2e456b510200261ce8af1271c267cb667736dd6",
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
    "question_id": "au-cafe-barista-shift.cafe-05",
    "source_version": "6e2b55152559382b394b960cca0cd25926f965a83426680236916775848b530e",
    "review_version_sha256": "4aec67a177ce5dae04ddd285ffbacd8cc6dffb3ac530ca4f9a2c3ac4e0869946",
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
    "question_id": "au-cafe-barista-shift.cafe-06",
    "source_version": "bc56887fdb6f0e996b3ed9f9c2f3cd59168c41483922ebfef0e9702a30a7cddc",
    "review_version_sha256": "b3e6ca9f2d0da4e867fd0311a968310b746547d92db2954be4063bd2a2f8b111",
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
      "question_id": "au-cafe-barista-shift.cafe-01",
      "current_version_sha256": "666202dfce55607212ae98b82dc9fd1a8b29bb90e031f6b2467abc4fd1b07eee",
      "current_source_version": "60dfec97127cfdd941b49800d8026c8c16be80e88d9b99fc4f0b4589c2ca49c3",
      "version_match": true,
      "status": "可採用",
      "record": {
        "question_id": "au-cafe-barista-shift.cafe-01",
        "version_sha256": "666202dfce55607212ae98b82dc9fd1a8b29bb90e031f6b2467abc4fd1b07eee",
        "source_version": "60dfec97127cfdd941b49800d8026c8c16be80e88d9b99fc4f0b4589c2ca49c3",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:52:31.780Z"
      }
    },
    "reviewed_question": {
      "audio": [
        {
          "alt": "",
          "label": "問法 1：Can I get a large flat white?",
          "sha256": "f678cf4bd80cc3e2a1c557a074b173dde6486b1e68a210ea069d80f06181f13e",
          "url": "/media/f678cf4bd80cc3e2a1c557a074b173dde6486b1e68a210ea069d80f06181f13e"
        },
        {
          "alt": "",
          "label": "問法 2：A large flat white, please.",
          "sha256": "765f4f1d66835e3784a77292bccad5a659eb2af6bff3a8a7191ae7e258c28a5c",
          "url": "/media/765f4f1d66835e3784a77292bccad5a659eb2af6bff3a8a7191ae7e258c28a5c"
        },
        {
          "alt": "",
          "label": "問法 3：Could I have a large flat white?",
          "sha256": "b0362bb94c2a4f6a42a0f08093f5beddeffa44d44ef4722f47ec26758a96c454",
          "url": "/media/b0362bb94c2a4f6a42a0f08093f5beddeffa44d44ef4722f47ec26758a96c454"
        },
        {
          "alt": "",
          "label": "回應：A large flat white.",
          "sha256": "71318209660c9494ab844889300a01e8aed9c350cb9cae5e2f22696ab2f0ec15",
          "url": "/media/71318209660c9494ab844889300a01e8aed9c350cb9cae5e2f22696ab2f0ec15"
        }
      ],
      "context": {
        "zh-Hans": {
          "after_feedback": "订单加入 large flat white。",
          "before": "订单为空，菜单上有杯量和饮品。",
          "choices": [
            {
              "id": "a",
              "text": "large flat white"
            },
            {
              "id": "b",
              "text": "small flat white"
            },
            {
              "id": "c",
              "text": "large tea"
            }
          ],
          "prompt": "听客人点单。"
        },
        "zh-Hant": {
          "after_feedback": "客人點了一杯大杯 flat white。",
          "before": "空白訂單，菜單顯示所有杯量及飲品。",
          "choices": [
            {
              "id": "a",
              "text": "large flat white"
            },
            {
              "id": "b",
              "text": "small flat white"
            },
            {
              "id": "c",
              "text": "large tea"
            }
          ]
        }
      },
      "decision_images": [],
      "group": "校準吧台（店員）",
      "id": "au-cafe-barista-shift.cafe-01",
      "images": [
        {
          "alt": "吧台店員 · 題前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。練習情境重建；等待對方開口。",
          "label": "題前 zh-Hant",
          "sha256": "ff6354a1991ee23d34d331dd6ecc4c9b6c947e4323deb42504b359811d12c3ba",
          "url": "/media/ff6354a1991ee23d34d331dd6ecc4c9b6c947e4323deb42504b359811d12c3ba"
        },
        {
          "alt": "吧台店員 · 答後示範。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。示範記錄：large flat white這是示範，不代表已下單或付款。",
          "label": "答後示範 zh-Hant",
          "sha256": "8846acd7175fbbf56ee94b31cd18a506806630664220327b6a2ab1dd062cde23",
          "url": "/media/8846acd7175fbbf56ee94b31cd18a506806630664220327b6a2ab1dd062cde23"
        },
        {
          "alt": "吧台店员 · 题前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。练习情境重建；等待对方开口。",
          "label": "題前 zh-Hans",
          "sha256": "990385c568e7bb05ed848cc5e808d8cd8609d25bb51a78b28b7707671757e1bf",
          "url": "/media/990385c568e7bb05ed848cc5e808d8cd8609d25bb51a78b28b7707671757e1bf"
        },
        {
          "alt": "吧台店员 · 答后示范。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。示范记录：large flat white这是示范，不代表已下单或付款。",
          "label": "答後示範 zh-Hans",
          "sha256": "8331a4e18848809f30c8e12aea4b74fd03e2b9bf2567c6bd6ff32f9e4e2b5823",
          "url": "/media/8331a4e18848809f30c8e12aea4b74fd03e2b9bf2567c6bd6ff32f9e4e2b5823"
        }
      ],
      "phrases": [
        "Can I get a large flat white?",
        "A large flat white, please.",
        "Could I have a large flat white?"
      ],
      "response": "A large flat white.",
      "source_version": "60dfec97127cfdd941b49800d8026c8c16be80e88d9b99fc4f0b4589c2ca49c3",
      "version_sha256": "666202dfce55607212ae98b82dc9fd1a8b29bb90e031f6b2467abc4fd1b07eee"
    },
    "data_sha256": "0989cf9093a0f376056bcabee479a4851f5bb082c645053e0b684f0d005c08e0",
    "original_sha256": "b6587308e993f8d0d53f64a2e5fcf01ca6ef9cebe44567e3b11e5a95349dff86"
  },
  {
    "receipt": {
      "tool": "cafe",
      "question_id": "au-cafe-barista-shift.cafe-02",
      "current_version_sha256": "90abdd43e04de75f32d2ff05de110ba078ccaa94936a1aaff79bcadd5c8fe94a",
      "current_source_version": "abcfece3ba0a786503456d2a64fdcd7cb35c8dd50bf4d22bf1095ce38beefd93",
      "version_match": true,
      "status": "可採用",
      "record": {
        "question_id": "au-cafe-barista-shift.cafe-02",
        "version_sha256": "90abdd43e04de75f32d2ff05de110ba078ccaa94936a1aaff79bcadd5c8fe94a",
        "source_version": "abcfece3ba0a786503456d2a64fdcd7cb35c8dd50bf4d22bf1095ce38beefd93",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:52:44.914Z"
      }
    },
    "reviewed_question": {
      "audio": [
        {
          "alt": "",
          "label": "問法 1：Oat milk, please.",
          "sha256": "e9ba0d85c3d4e91f7183a5668a66ee2a5e5f3a220edb4120b62d99286b988feb",
          "url": "/media/e9ba0d85c3d4e91f7183a5668a66ee2a5e5f3a220edb4120b62d99286b988feb"
        },
        {
          "alt": "",
          "label": "問法 2：Could I have that with oat milk?",
          "sha256": "a465e1063cec18b469e6ee453f523880902a0555a8d45f90195197566a75b9c5",
          "url": "/media/a465e1063cec18b469e6ee453f523880902a0555a8d45f90195197566a75b9c5"
        },
        {
          "alt": "",
          "label": "問法 3：Make that with oat milk, please.",
          "sha256": "ea260a501fbd445d3604993def206c21f7cf70375788e26d844679bddaeed7ed",
          "url": "/media/ea260a501fbd445d3604993def206c21f7cf70375788e26d844679bddaeed7ed"
        },
        {
          "alt": "",
          "label": "回應：With oat milk.",
          "sha256": "727421445591c76d10148b5b0348a3c3ce3eed601d0d84b4b0cd1a273e6effd1",
          "url": "/media/727421445591c76d10148b5b0348a3c3ce3eed601d0d84b4b0cd1a273e6effd1"
        }
      ],
      "context": {
        "zh-Hans": {
          "after_feedback": "订单加入燕麦奶。",
          "before": "订单已有 large flat white，还没选奶。",
          "choices": [
            {
              "id": "a",
              "text": "燕麦奶"
            },
            {
              "id": "b",
              "text": "普通牛奶"
            },
            {
              "id": "c",
              "text": "豆奶"
            }
          ],
          "prompt": "听客人选择奶类。"
        },
        "zh-Hant": {
          "after_feedback": "客人要燕麥奶。",
          "before": "已點 large flat white，尚未選奶類。",
          "choices": [
            {
              "id": "a",
              "text": "oat milk"
            },
            {
              "id": "b",
              "text": "dairy milk"
            },
            {
              "id": "c",
              "text": "soy milk"
            }
          ]
        }
      },
      "decision_images": [],
      "group": "校準吧台（店員）",
      "id": "au-cafe-barista-shift.cafe-02",
      "images": [
        {
          "alt": "吧台店員 · 題前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。練習情境重建；等待對方開口。已知情境：large flat white",
          "label": "題前 zh-Hant",
          "sha256": "eb1a99a284e065343816356c97274d4d0a50c73664f8a826e49ba52aaa3532fc",
          "url": "/media/eb1a99a284e065343816356c97274d4d0a50c73664f8a826e49ba52aaa3532fc"
        },
        {
          "alt": "吧台店員 · 答後示範。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。示範記錄：oat milk這是示範，不代表已下單或付款。",
          "label": "答後示範 zh-Hant",
          "sha256": "de95678a90395857d44fd6463e12ffd78527ab51b5d552c6a1bc76dcc8f92726",
          "url": "/media/de95678a90395857d44fd6463e12ffd78527ab51b5d552c6a1bc76dcc8f92726"
        },
        {
          "alt": "吧台店员 · 题前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。练习情境重建；等待对方开口。已知情境：large flat white",
          "label": "題前 zh-Hans",
          "sha256": "e14208a6730b850ca60fd475fc16748748706d1b96d0b75db496d697b9443091",
          "url": "/media/e14208a6730b850ca60fd475fc16748748706d1b96d0b75db496d697b9443091"
        },
        {
          "alt": "吧台店员 · 答后示范。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。示范记录：oat milk这是示范，不代表已下单或付款。",
          "label": "答後示範 zh-Hans",
          "sha256": "a198a7030b981017ef8a98a2500e0af9acad3d65f15e7d05baa7e475b65db9a1",
          "url": "/media/a198a7030b981017ef8a98a2500e0af9acad3d65f15e7d05baa7e475b65db9a1"
        }
      ],
      "phrases": [
        "Oat milk, please.",
        "Could I have that with oat milk?",
        "Make that with oat milk, please."
      ],
      "response": "With oat milk.",
      "source_version": "abcfece3ba0a786503456d2a64fdcd7cb35c8dd50bf4d22bf1095ce38beefd93",
      "version_sha256": "90abdd43e04de75f32d2ff05de110ba078ccaa94936a1aaff79bcadd5c8fe94a"
    },
    "data_sha256": "0989cf9093a0f376056bcabee479a4851f5bb082c645053e0b684f0d005c08e0",
    "original_sha256": "b6587308e993f8d0d53f64a2e5fcf01ca6ef9cebe44567e3b11e5a95349dff86"
  },
  {
    "receipt": {
      "tool": "cafe",
      "question_id": "au-cafe-barista-shift.cafe-03",
      "current_version_sha256": "d42598e3f5d52293dc80de0787915c06df093979aedefa327696f53251a98937",
      "current_source_version": "19eee7d5df72282540e2f4e56f2a0e5e410eea586b8e684c3098dd68c12a87a0",
      "version_match": true,
      "status": "可採用",
      "record": {
        "question_id": "au-cafe-barista-shift.cafe-03",
        "version_sha256": "d42598e3f5d52293dc80de0787915c06df093979aedefa327696f53251a98937",
        "source_version": "19eee7d5df72282540e2f4e56f2a0e5e410eea586b8e684c3098dd68c12a87a0",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:52:58.531Z"
      }
    },
    "reviewed_question": {
      "audio": [
        {
          "alt": "",
          "label": "問法 1：Extra hot, please.",
          "sha256": "1ebbde3fd7b9080c8a581e21c57f1c6c025f9c69dadf8a6779a247ee3a4118cd",
          "url": "/media/1ebbde3fd7b9080c8a581e21c57f1c6c025f9c69dadf8a6779a247ee3a4118cd"
        },
        {
          "alt": "",
          "label": "問法 2：Could you make it extra hot?",
          "sha256": "ae41be0b79f5719adc726ee0011adbcdc202ce3a1a5ea4dc1a8190e5225b09d8",
          "url": "/media/ae41be0b79f5719adc726ee0011adbcdc202ce3a1a5ea4dc1a8190e5225b09d8"
        },
        {
          "alt": "",
          "label": "問法 3：Can I have that extra hot?",
          "sha256": "0d030b1cd456d4f1a363eed9d36aaa83724742398f0317459e274e85786f10a9",
          "url": "/media/0d030b1cd456d4f1a363eed9d36aaa83724742398f0317459e274e85786f10a9"
        },
        {
          "alt": "",
          "label": "回應：Extra hot.",
          "sha256": "417191db036bceeed325406a0c36aee0fb4e38c0adc158e31d62ef16f760937b",
          "url": "/media/417191db036bceeed325406a0c36aee0fb4e38c0adc158e31d62ef16f760937b"
        }
      ],
      "context": {
        "zh-Hans": {
          "after_feedback": "记录 extra hot。",
          "before": "订单已有 large flat white 和燕麦奶。",
          "choices": [
            {
              "id": "a",
              "text": "extra hot"
            },
            {
              "id": "b",
              "text": "冰的"
            },
            {
              "id": "c",
              "text": "正常温度"
            }
          ],
          "prompt": "听客人选择温度。"
        },
        "zh-Hant": {
          "after_feedback": "客人要求 extra hot。",
          "before": "已點 large flat white 和 oat milk，尚未指定溫度。",
          "choices": [
            {
              "id": "a",
              "text": "extra hot"
            },
            {
              "id": "b",
              "text": "iced"
            },
            {
              "id": "c",
              "text": "regular temperature"
            }
          ]
        }
      },
      "decision_images": [],
      "group": "校準吧台（店員）",
      "id": "au-cafe-barista-shift.cafe-03",
      "images": [
        {
          "alt": "吧台店員 · 題前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。練習情境重建；等待對方開口。已知情境：large flat white / oat milk",
          "label": "題前 zh-Hant",
          "sha256": "447ef9d29875cf92168864c2b1c36d74be02f8a154a3a6557d74062c446af1b0",
          "url": "/media/447ef9d29875cf92168864c2b1c36d74be02f8a154a3a6557d74062c446af1b0"
        },
        {
          "alt": "吧台店員 · 答後示範。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。示範記錄：extra hot這是示範，不代表已下單或付款。",
          "label": "答後示範 zh-Hant",
          "sha256": "9a1d374519f83e958359d6b58f2039bbec49edf7383ca3a8bd61952024ddeb7d",
          "url": "/media/9a1d374519f83e958359d6b58f2039bbec49edf7383ca3a8bd61952024ddeb7d"
        },
        {
          "alt": "吧台店员 · 题前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。练习情境重建；等待对方开口。已知情境：large flat white / oat milk",
          "label": "題前 zh-Hans",
          "sha256": "fcc8ab17d9caf750a3e7c5acf6fb8b09b7ee8b8bbd983d59b71bb7cb6dfa7ba4",
          "url": "/media/fcc8ab17d9caf750a3e7c5acf6fb8b09b7ee8b8bbd983d59b71bb7cb6dfa7ba4"
        },
        {
          "alt": "吧台店员 · 答后示范。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。示范记录：extra hot这是示范，不代表已下单或付款。",
          "label": "答後示範 zh-Hans",
          "sha256": "57250fde858999299955c8b8074aa4196f9d6fe747e9f75ba5cd3039e30c0378",
          "url": "/media/57250fde858999299955c8b8074aa4196f9d6fe747e9f75ba5cd3039e30c0378"
        }
      ],
      "phrases": [
        "Extra hot, please.",
        "Could you make it extra hot?",
        "Can I have that extra hot?"
      ],
      "response": "Extra hot.",
      "source_version": "19eee7d5df72282540e2f4e56f2a0e5e410eea586b8e684c3098dd68c12a87a0",
      "version_sha256": "d42598e3f5d52293dc80de0787915c06df093979aedefa327696f53251a98937"
    },
    "data_sha256": "0989cf9093a0f376056bcabee479a4851f5bb082c645053e0b684f0d005c08e0",
    "original_sha256": "b6587308e993f8d0d53f64a2e5fcf01ca6ef9cebe44567e3b11e5a95349dff86"
  },
  {
    "receipt": {
      "tool": "cafe",
      "question_id": "au-cafe-barista-shift.cafe-04",
      "current_version_sha256": "b6a252abf3a9a681a737510bab45cb1f23d183a157f35d79e54549b1e55bf5f0",
      "current_source_version": "af76e38f8a5dc86e1fd18fa06a6d7ba53894c657ec6ef682c5348505fff3f033",
      "version_match": true,
      "status": "可採用",
      "record": {
        "question_id": "au-cafe-barista-shift.cafe-04",
        "version_sha256": "b6a252abf3a9a681a737510bab45cb1f23d183a157f35d79e54549b1e55bf5f0",
        "source_version": "af76e38f8a5dc86e1fd18fa06a6d7ba53894c657ec6ef682c5348505fff3f033",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:53:11.364Z"
      }
    },
    "reviewed_question": {
      "audio": [
        {
          "alt": "",
          "label": "問法 1：Takeaway, please.",
          "sha256": "49b6244e5d96802a70629f8378df959f660260a73fba9eda45ebb6876a7ca8cd",
          "url": "/media/49b6244e5d96802a70629f8378df959f660260a73fba9eda45ebb6876a7ca8cd"
        },
        {
          "alt": "",
          "label": "問法 2：I'll take it away.",
          "sha256": "8ba6237a4a817a95421275e5404fbeed4fb680fc940d59d0b4affc8cdd583657",
          "url": "/media/8ba6237a4a817a95421275e5404fbeed4fb680fc940d59d0b4affc8cdd583657"
        },
        {
          "alt": "",
          "label": "問法 3：Can I get that to take away?",
          "sha256": "f4751c40f32bc30a8d70c1dfffb00d74f989853913adaff8a3e2e8ca7d89f48f",
          "url": "/media/f4751c40f32bc30a8d70c1dfffb00d74f989853913adaff8a3e2e8ca7d89f48f"
        },
        {
          "alt": "",
          "label": "回應：Takeaway.",
          "sha256": "8863f4e470b5fe65c3a8c6c19cd8b92eb8a75a20d1095d28091f16f44ff1a7d2",
          "url": "/media/8863f4e470b5fe65c3a8c6c19cd8b92eb8a75a20d1095d28091f16f44ff1a7d2"
        }
      ],
      "context": {
        "zh-Hans": {
          "after_feedback": "记录外带。",
          "before": "已记录饮品、奶类与温度。",
          "choices": [
            {
              "id": "a",
              "text": "外带"
            },
            {
              "id": "b",
              "text": "堂食"
            },
            {
              "id": "c",
              "text": "取消订单"
            }
          ],
          "prompt": "听客人选择堂食还是外带。"
        },
        "zh-Hant": {
          "after_feedback": "客人要外帶。",
          "before": "已記飲品、奶類及溫度，尚未選內用或外帶。",
          "choices": [
            {
              "id": "a",
              "text": "takeaway"
            },
            {
              "id": "b",
              "text": "eat in"
            },
            {
              "id": "c",
              "text": "cancel order"
            }
          ]
        }
      },
      "decision_images": [],
      "group": "校準吧台（店員）",
      "id": "au-cafe-barista-shift.cafe-04",
      "images": [
        {
          "alt": "吧台店員 · 題前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。練習情境重建；等待對方開口。已知情境：large flat white / oat milk / extra hot",
          "label": "題前 zh-Hant",
          "sha256": "77072ec96d0167091254b07dc3dcfafa7e1d23966a1ab1a5f11d17d48f085e17",
          "url": "/media/77072ec96d0167091254b07dc3dcfafa7e1d23966a1ab1a5f11d17d48f085e17"
        },
        {
          "alt": "吧台店員 · 答後示範。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。畫面並列兩個未選取的外帶杯。示範記錄：takeaway這是示範，不代表已下單或付款。",
          "label": "答後示範 zh-Hant",
          "sha256": "3fe67edec0d95ebe5e1b029a0f8986d00a95642b5ad3a72bbd3b9c07c492fab2",
          "url": "/media/3fe67edec0d95ebe5e1b029a0f8986d00a95642b5ad3a72bbd3b9c07c492fab2"
        },
        {
          "alt": "吧台店员 · 题前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。练习情境重建；等待对方开口。已知情境：large flat white / oat milk / extra hot",
          "label": "題前 zh-Hans",
          "sha256": "f64af50603a0814c572685d9342fc8063a7912ca1aaa454eb692fed93057da71",
          "url": "/media/f64af50603a0814c572685d9342fc8063a7912ca1aaa454eb692fed93057da71"
        },
        {
          "alt": "吧台店员 · 答后示范。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。画面并列两个未选取的外带杯。示范记录：takeaway这是示范，不代表已下单或付款。",
          "label": "答後示範 zh-Hans",
          "sha256": "0223b1e0dc800359d47559edb73c2686808bedd484fcb72b208ddf7e2cd65017",
          "url": "/media/0223b1e0dc800359d47559edb73c2686808bedd484fcb72b208ddf7e2cd65017"
        }
      ],
      "phrases": [
        "Takeaway, please.",
        "I'll take it away.",
        "Can I get that to take away?"
      ],
      "response": "Takeaway.",
      "source_version": "af76e38f8a5dc86e1fd18fa06a6d7ba53894c657ec6ef682c5348505fff3f033",
      "version_sha256": "b6a252abf3a9a681a737510bab45cb1f23d183a157f35d79e54549b1e55bf5f0"
    },
    "data_sha256": "0989cf9093a0f376056bcabee479a4851f5bb082c645053e0b684f0d005c08e0",
    "original_sha256": "b6587308e993f8d0d53f64a2e5fcf01ca6ef9cebe44567e3b11e5a95349dff86"
  },
  {
    "receipt": {
      "tool": "cafe",
      "question_id": "au-cafe-barista-shift.cafe-05",
      "current_version_sha256": "d54b69988c5c5f4d940941f8d10c1d727b6f95968c1068283b2e7f1e80faf39e",
      "current_source_version": "6e2b55152559382b394b960cca0cd25926f965a83426680236916775848b530e",
      "version_match": true,
      "status": "可採用",
      "record": {
        "question_id": "au-cafe-barista-shift.cafe-05",
        "version_sha256": "d54b69988c5c5f4d940941f8d10c1d727b6f95968c1068283b2e7f1e80faf39e",
        "source_version": "6e2b55152559382b394b960cca0cd25926f965a83426680236916775848b530e",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:53:22.331Z"
      }
    },
    "reviewed_question": {
      "audio": [
        {
          "alt": "",
          "label": "問法 1：Sam.",
          "sha256": "725f52fb9c87a51c015b6082335d3407520c11b23a34c2dce63fba7511104e96",
          "url": "/media/725f52fb9c87a51c015b6082335d3407520c11b23a34c2dce63fba7511104e96"
        },
        {
          "alt": "",
          "label": "問法 2：It's Sam.",
          "sha256": "954e210a800d26ea49e23c280ed235bff1d4efe1bbe88f6fea4a1308fe463ba6",
          "url": "/media/954e210a800d26ea49e23c280ed235bff1d4efe1bbe88f6fea4a1308fe463ba6"
        },
        {
          "alt": "",
          "label": "問法 3：The name's Sam.",
          "sha256": "b0f82d450cb0b5b279309cf74b32746c196845ef2b4e65ed3c672a737ae279f4",
          "url": "/media/b0f82d450cb0b5b279309cf74b32746c196845ef2b4e65ed3c672a737ae279f4"
        },
        {
          "alt": "",
          "label": "回應：Sam, thanks.",
          "sha256": "4bb3dd68c7912af4f53600f0e2ba60a6e3ed5ad7ca259de2dcc08f8262e380cc",
          "url": "/media/4bb3dd68c7912af4f53600f0e2ba60a6e3ed5ad7ca259de2dcc08f8262e380cc"
        }
      ],
      "context": {
        "zh-Hans": {
          "after_feedback": "在订单上记录 Sam。",
          "before": "已询问客人的名字。",
          "choices": [
            {
              "id": "a",
              "text": "Sam"
            },
            {
              "id": "b",
              "text": "Pam"
            },
            {
              "id": "c",
              "text": "Dan"
            }
          ],
          "prompt": "听清名字并选择。"
        },
        "zh-Hant": {
          "after_feedback": "客人的名字是 Sam。",
          "before": "已詢問名字，姓名欄空白。",
          "choices": [
            {
              "id": "a",
              "text": "Sam"
            },
            {
              "id": "b",
              "text": "Pam"
            },
            {
              "id": "c",
              "text": "Dan"
            }
          ]
        }
      },
      "decision_images": [],
      "group": "校準吧台（店員）",
      "id": "au-cafe-barista-shift.cafe-05",
      "images": [
        {
          "alt": "吧台店員 · 題前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。練習情境重建；等待對方開口。已知情境：large flat white / oat milk / extra hot / takeaway",
          "label": "題前 zh-Hant",
          "sha256": "601888fc0275bcb4fad21e6577960c1866792b6cae07c9615139bb3e5ec9b8f1",
          "url": "/media/601888fc0275bcb4fad21e6577960c1866792b6cae07c9615139bb3e5ec9b8f1"
        },
        {
          "alt": "吧台店員 · 答後示範。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。畫面並列兩個未選取的外帶杯。示範記錄：Sam這是示範，不代表已下單或付款。",
          "label": "答後示範 zh-Hant",
          "sha256": "bd531f56b0a5c809791b7ec366cb1a9f10680decbfb1a81202809d83e248e8d8",
          "url": "/media/bd531f56b0a5c809791b7ec366cb1a9f10680decbfb1a81202809d83e248e8d8"
        },
        {
          "alt": "吧台店员 · 题前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。练习情境重建；等待对方开口。已知情境：large flat white / oat milk / extra hot / takeaway",
          "label": "題前 zh-Hans",
          "sha256": "ab5ce7b07d90e446a274d3e9d8e88beb3a24cce1545a03cc99992a7219a2f708",
          "url": "/media/ab5ce7b07d90e446a274d3e9d8e88beb3a24cce1545a03cc99992a7219a2f708"
        },
        {
          "alt": "吧台店员 · 答后示范。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。画面并列两个未选取的外带杯。示范记录：Sam这是示范，不代表已下单或付款。",
          "label": "答後示範 zh-Hans",
          "sha256": "81bf55a1aa070a0c0628ec7890f6fe25d782d73640b04a084440631d684fb0f7",
          "url": "/media/81bf55a1aa070a0c0628ec7890f6fe25d782d73640b04a084440631d684fb0f7"
        }
      ],
      "phrases": [
        "Sam.",
        "It's Sam.",
        "The name's Sam."
      ],
      "response": "Sam, thanks.",
      "source_version": "6e2b55152559382b394b960cca0cd25926f965a83426680236916775848b530e",
      "version_sha256": "d54b69988c5c5f4d940941f8d10c1d727b6f95968c1068283b2e7f1e80faf39e"
    },
    "data_sha256": "0989cf9093a0f376056bcabee479a4851f5bb082c645053e0b684f0d005c08e0",
    "original_sha256": "b6587308e993f8d0d53f64a2e5fcf01ca6ef9cebe44567e3b11e5a95349dff86"
  },
  {
    "receipt": {
      "tool": "cafe",
      "question_id": "au-cafe-barista-shift.cafe-06",
      "current_version_sha256": "8edd072f2e3f75205add2622d19327df9e98c10d252bccc26dbf7e4768a7ec92",
      "current_source_version": "bc56887fdb6f0e996b3ed9f9c2f3cd59168c41483922ebfef0e9702a30a7cddc",
      "version_match": true,
      "status": "可採用",
      "record": {
        "question_id": "au-cafe-barista-shift.cafe-06",
        "version_sha256": "8edd072f2e3f75205add2622d19327df9e98c10d252bccc26dbf7e4768a7ec92",
        "source_version": "bc56887fdb6f0e996b3ed9f9c2f3cd59168c41483922ebfef0e9702a30a7cddc",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:53:32.798Z"
      }
    },
    "reviewed_question": {
      "audio": [
        {
          "alt": "",
          "label": "問法 1：I'll pay by card.",
          "sha256": "035a70e921556746c96e0715f07b4d8e11d8a1beea9cd767fe95a031c30889f1",
          "url": "/media/035a70e921556746c96e0715f07b4d8e11d8a1beea9cd767fe95a031c30889f1"
        },
        {
          "alt": "",
          "label": "問法 2：Card, please.",
          "sha256": "792fb49df5a06fcf3a9c5cd1d1ec2ce20dddc51d06ef122973c1f96d2e60de92",
          "url": "/media/792fb49df5a06fcf3a9c5cd1d1ec2ce20dddc51d06ef122973c1f96d2e60de92"
        },
        {
          "alt": "",
          "label": "問法 3：Can I pay with card?",
          "sha256": "8cd32ac75add2b7395535f0c15e202753a3018796057c2e109c192bda777f1ec",
          "url": "/media/8cd32ac75add2b7395535f0c15e202753a3018796057c2e109c192bda777f1ec"
        },
        {
          "alt": "",
          "label": "回應：Sure.",
          "sha256": "d7ea6006b525e3e92d5ab1f1102ecd3c616f4637c07f90cba265365f7404ce51",
          "url": "/media/d7ea6006b525e3e92d5ab1f1102ecd3c616f4637c07f90cba265365f7404ce51"
        }
      ],
      "context": {
        "zh-Hans": {
          "after_feedback": "引导刷卡；示意不会完成付款。",
          "before": "已确认 Sam 的订单，终端接受刷卡。",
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
              "text": "取消订单"
            }
          ],
          "prompt": "听客人选择付款方式。"
        },
        "zh-Hant": {
          "after_feedback": "客人選擇刷卡付款。",
          "before": "已記 Sam 的訂單，付款方式尚未選。",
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
              "text": "取消訂單"
            }
          ]
        }
      },
      "decision_images": [],
      "group": "校準吧台（店員）",
      "id": "au-cafe-barista-shift.cafe-06",
      "images": [
        {
          "alt": "吧台店員 · 題前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。練習情境重建；等待對方開口。已知情境：large flat white / oat milk / extra hot / takeaway / Sam",
          "label": "題前 zh-Hant",
          "sha256": "834e17fc9679210aaf80241e20de32b2512b56d73179c93b555a0ff65ebd3bfb",
          "url": "/media/834e17fc9679210aaf80241e20de32b2512b56d73179c93b555a0ff65ebd3bfb"
        },
        {
          "alt": "吧台店員 · 答後示範。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。畫面並列兩個未選取的外帶杯。示範：引導使用刷卡機這是示範，不代表已下單或付款。",
          "label": "答後示範 zh-Hant",
          "sha256": "87a1f6ca1d05338eb52bf4e879221fe2d85391c0125dd36b64b0f4c4ff511a7c",
          "url": "/media/87a1f6ca1d05338eb52bf4e879221fe2d85391c0125dd36b64b0f4c4ff511a7c"
        },
        {
          "alt": "吧台店员 · 题前。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。练习情境重建；等待对方开口。已知情境：large flat white / oat milk / extra hot / takeaway / Sam",
          "label": "題前 zh-Hans",
          "sha256": "9fbcfd821df8a5b6ff26820d1b19448c7fca7bce38fccf64924c5abcd30c7250",
          "url": "/media/9fbcfd821df8a5b6ff26820d1b19448c7fca7bce38fccf64924c5abcd30c7250"
        },
        {
          "alt": "吧台店员 · 答后示范。虛構咖啡店櫃台和完整無價菜單；週末附加費10%，與付款方式無關。画面并列两个未选取的外带杯。示范：引导使用刷卡机这是示范，不代表已下单或付款。",
          "label": "答後示範 zh-Hans",
          "sha256": "bb1d8a886698b98ac6159abdcd12509fde628ae80a33d54b0ffb36741445f937",
          "url": "/media/bb1d8a886698b98ac6159abdcd12509fde628ae80a33d54b0ffb36741445f937"
        }
      ],
      "phrases": [
        "I'll pay by card.",
        "Card, please.",
        "Can I pay with card?"
      ],
      "response": "Sure.",
      "source_version": "bc56887fdb6f0e996b3ed9f9c2f3cd59168c41483922ebfef0e9702a30a7cddc",
      "version_sha256": "8edd072f2e3f75205add2622d19327df9e98c10d252bccc26dbf7e4768a7ec92"
    },
    "data_sha256": "0989cf9093a0f376056bcabee479a4851f5bb082c645053e0b684f0d005c08e0",
    "original_sha256": "b6587308e993f8d0d53f64a2e5fcf01ca6ef9cebe44567e3b11e5a95349dff86"
  }
]
```
