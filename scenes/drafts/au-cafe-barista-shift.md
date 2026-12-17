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
