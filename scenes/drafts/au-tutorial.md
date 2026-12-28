# 大學 tutorial — au-tutorial

**校準整合基底，非執行資料。** 來源 `DO-NOT-SHIP-calibration-integrated-v2.json` SHA `b82c894368c07834cfcc3f2aeccefeb2660bed8579405c1a3b1b7cd1f4666c6a`；舊題前、較新視覺及使用者決定須逐題比對，不能由此反向覆蓋。包含內部前提和答案，時序、音畫、權利、圖鑑及原生 App 待核；既有免重聽保留原範圍。

```json
{
  "scene_id": "au-tutorial",
  "title": "大學 tutorial",
  "destination": "澳洲",
  "location": "雪梨／新南威爾斯州，虛構大學",
  "learning_language": "en-AU",
  "explanation_languages": [
    "zh-Hant",
    "zh-Hans"
  ],
  "primary_audience": "留學生",
  "additional_audiences": [],
  "access": "free",
  "user_role": "大學生",
  "speaker_or_device": "tutor",
  "premise_internal": "免費，無加標。虛構 Harbour Valley University 的 tutorial，tutor 指示學生完成活動；01 的三人含本人，04 的虛構截止時間是 星期五下午 5 時（雪梨當地時間），06 的使用者名為 Lin；portal、課程、日期均虛構。en-AU；試聽聲音與產製狀態見 [素材核對](assets/README.md)；母語審聽待完成。每題人物為 tutor，第三版本疊教室背景。圖鑑 C 批 student portal 為候選依賴，詞條 ID 與澳洲圖片判定待查。"
}
```
## au-tutorial.tutorial-01

```json
{
  "question_id_candidate": "au-tutorial.tutorial-01",
  "legacy_short_id": "tutorial-01",
  "speaker": "tutor",
  "situation_internal": "分三人一組",
  "understanding_and_response_internal_zh_hant": "與兩人組隊｜每組三人。",
  "explanation_after_zh_hans": "包括自己在内，三人一组。",
  "explanation_after_en_for_ja": null,
  "learner_facing": {
    "zh-Hant": {
      "before": "你在教室、未分組",
      "choices": [
        {
          "id": "a",
          "text": "與另外兩人組隊"
        },
        {
          "id": "b",
          "text": "與另外三人組隊"
        },
        {
          "id": "c",
          "text": "一個人做"
        }
      ],
      "after_feedback": "請與另外兩人組成三人一組。"
    },
    "zh-Hans": {
      "before": "你在教室，还没有分组。",
      "prompt": "听 tutor 的指示，选择行动。",
      "choices": [
        {
          "id": "a",
          "text": "与另外两人组队"
        },
        {
          "id": "b",
          "text": "与另外三人组队"
        },
        {
          "id": "c",
          "text": "一个人做"
        }
      ],
      "after_feedback": "与另外两人组成三人一组。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "三人示意組成一組",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "au-tutorial.tutorial-01.p1",
      "mode": "audio",
      "text": "Get into groups of three.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/tutorial-01-p1.mp3",
        "sha256": "147d2b3da2bced692c63919e4a3e2c00a7469792af22d8498c0668433304fcfc"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-tutorial.tutorial-01.p2",
      "mode": "audio",
      "text": "Please form groups of three.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/tutorial-01-p2.mp3",
        "sha256": "9e874e90f9e86f10c86a1196e06abf5e68596b8c335205787f0f90981a784878"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-tutorial.tutorial-01.p3",
      "mode": "audio",
      "text": "Work in groups of three, please.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "final-mix-v1/mix/tutorial-01-p3.mp3",
        "sha256": "98e05eccc2f27b697268bd13bcbc2757d9b438d38a0e97a44b932223329e5f59"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": null,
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
    "condition": "組隊指令無合理直接具象詞條，是否空列由產品／圖鑑流程確認。",
    "reviewed_judgement": "**需確認**",
    "reviewed_rationale": "`groups of three` 是組隊指令；快照未找到精確主詞 `group` 或 `group of three`，也沒有合理具象物可以直接替代。是否可空列需決定，不代表必須新增抽象主詞。",
    "previous_v5_candidate_ids": [],
    "formal_db_binding": "not_performed",
    "empty_id_policy": "no suitable confirmed ID: atlas dedup / product decision needed; not completed",
    "regional_image_review": "CDN returned 403; local/historical evidence and unresolved regional/rights conditions: australia-image-access/independent-review.md; not proof of current remote bytes"
  },
  "work_minutes": {
    "writing": "not_recorded",
    "review": "not_recorded_per_question",
    "rework": "not_recorded"
  },
  "action_instruction_review_candidate": {
    "ja": "他の2人とグループを作る｜3人1組。",
    "zh-Hans": "与两人组队｜每组三人。",
    "zh-Hant": "與兩人組隊｜每組三人。"
  }
}
```
## au-tutorial.tutorial-02

```json
{
  "question_id_candidate": "au-tutorial.tutorial-02",
  "legacy_short_id": "tutorial-02",
  "speaker": "tutor",
  "situation_internal": "看第 4 張投影片",
  "understanding_and_response_internal_zh_hant": "打開第 4 張｜先看第 4 張。",
  "explanation_after_zh_hans": "先看第四张幻灯片。",
  "explanation_after_en_for_ja": null,
  "learner_facing": {
    "zh-Hant": {
      "before": "畫面有投影片 3、4、5",
      "choices": [
        {
          "id": "a",
          "text": "看第 4 張"
        },
        {
          "id": "b",
          "text": "看第 3 張"
        },
        {
          "id": "c",
          "text": "看第 5 張"
        }
      ],
      "after_feedback": "請先看第 4 張投影片。"
    },
    "zh-Hans": {
      "before": "画面有第 3、4、5 张幻灯片。",
      "prompt": "听指示，选择先看的页面。",
      "choices": [
        {
          "id": "a",
          "text": "看第 4 张"
        },
        {
          "id": "b",
          "text": "看第 3 张"
        },
        {
          "id": "c",
          "text": "看第 5 张"
        }
      ],
      "after_feedback": "请先看第 4 张幻灯片。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "高亮第 4 張",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "au-tutorial.tutorial-02.p1",
      "mode": "audio",
      "text": "Look at slide four first.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/tutorial-02-p1.mp3",
        "sha256": "6e93b61bc01f072830bc97b2a5797369e792fd3eda1a83c777570a691cbaac85"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-tutorial.tutorial-02.p2",
      "mode": "audio",
      "text": "Start with slide four.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/tutorial-02-p2.mp3",
        "sha256": "7a0c52dd45be93677d6d03f5b2781861a2f4cfc17e135b6be7d3cd5040115b1d"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-tutorial.tutorial-02.p3",
      "mode": "audio",
      "text": "Please begin by looking at slide four.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "final-mix-v1/mix/tutorial-02-p3.mp3",
        "sha256": "e24ed2c45cd97a95389f34ba363b5f788c3467e38ca83a838239e383522235af"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": null,
  "screen_feedback": [],
  "atlas": {
    "direction": "zh-en",
    "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
    "status": "no_suitable_confirmed_id_dependency_or_empty_decision_required",
    "recommended": [],
    "conditional": [],
    "not_equivalent": [
      "projector-screen"
    ],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [
      "slide"
    ],
    "condition": "投影幕不是投影片。",
    "reviewed_judgement": "**確切詞頭缺口（限快照）／需確認**：`slide`",
    "reviewed_rationale": "未見完全相等 `slide`；`projector-screen` 是投影幕，不是第四張投影片，不宜冒充。",
    "previous_v5_candidate_ids": [],
    "formal_db_binding": "not_performed",
    "empty_id_policy": "no suitable confirmed ID: atlas dedup / product decision needed; not completed",
    "regional_image_review": "CDN returned 403; local/historical evidence and unresolved regional/rights conditions: australia-image-access/independent-review.md; not proof of current remote bytes"
  },
  "work_minutes": {
    "writing": "not_recorded",
    "review": "not_recorded_per_question",
    "rework": "not_recorded"
  },
  "action_instruction_review_candidate": {
    "ja": "4枚目を開く｜まず4枚目を見る。",
    "zh-Hans": "打开第 4 张｜先看第 4 张。",
    "zh-Hant": "打開第 4 張｜先看第 4 張。"
  }
}
```
## au-tutorial.tutorial-03

```json
{
  "question_id_candidate": "au-tutorial.tutorial-03",
  "legacy_short_id": "tutorial-03",
  "speaker": "tutor",
  "situation_internal": "交作業至課程 portal",
  "understanding_and_response_internal_zh_hant": "在 portal 上傳｜本虛構課程指定 portal，並不推論其他課程禁止 email。",
  "explanation_after_zh_hans": "本虚构课程指定通过学生门户交作业。",
  "explanation_after_en_for_ja": null,
  "learner_facing": {
    "zh-Hant": {
      "before": "作業已備妥，等待 tutor 說明交件方式。",
      "choices": [
        {
          "id": "a",
          "text": "上傳至 student portal"
        },
        {
          "id": "b",
          "text": "印出放桌上"
        },
        {
          "id": "c",
          "text": "寄至任意 email"
        }
      ],
      "after_feedback": "此例請透過 student portal 上傳作業。"
    },
    "zh-Hans": {
      "before": "作业已准备好，等待 tutor 说明提交方式。",
      "prompt": "听指示，选择提交方式。",
      "choices": [
        {
          "id": "a",
          "text": "上传至 student portal"
        },
        {
          "id": "b",
          "text": "印出放桌上"
        },
        {
          "id": "c",
          "text": "寄至任意邮箱"
        }
      ],
      "after_feedback": "此例请通过 student portal 上传作业。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "只顯示模擬上傳狀態，不上傳真檔",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "au-tutorial.tutorial-03.p1",
      "mode": "audio",
      "text": "Submit your assignment through the student portal.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/tutorial-03-p1.mp3",
        "sha256": "ca885b2168f2039a67e2967930f5ae0b8ec093376c3e24201de0bd2df16fdf7c"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-tutorial.tutorial-03.p2",
      "mode": "audio",
      "text": "Upload your assignment to the student portal.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/tutorial-03-p2.mp3",
        "sha256": "7ae671eed7a009af30ff584f35ac87418f981962810bdb18c04a770b4f6bc9a6"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-tutorial.tutorial-03.p3",
      "mode": "audio",
      "text": "Please hand in your assignment via the student portal.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "final-mix-v1/mix/tutorial-03-p3.mp3",
        "sha256": "41c116a498ef452417377afda3e0764797095dd4e14cdf25619d4c885811953d"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": null,
  "screen_feedback": [],
  "atlas": {
    "direction": "zh-en",
    "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
    "status": "reviewed_recommendation_not_formal_binding",
    "recommended": [
      {
        "id": "student-portal",
        "target_word": "student portal",
        "kind_or_condition": "direct"
      }
    ],
    "conditional": [],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [],
    "condition": "入口不是作業本身；澳洲圖遠端未驗。",
    "reviewed_judgement": "**可建議連結**：`student-portal`",
    "reviewed_rationale": "`student portal` 是明示的交件入口；不是作業本身。澳洲本機圖 hash 對應及遠端未驗限制見下。",
    "previous_v5_candidate_ids": [
      "student-portal"
    ],
    "formal_db_binding": "not_performed",
    "empty_id_policy": "recommendation only; final binding pending",
    "regional_image_review": "CDN returned 403; local/historical evidence and unresolved regional/rights conditions: australia-image-access/independent-review.md; not proof of current remote bytes"
  },
  "work_minutes": {
    "writing": "not_recorded",
    "review": "not_recorded_per_question",
    "rework": "not_recorded"
  },
  "action_instruction_review_candidate": {
    "ja": "portal にアップロード｜この架空の授業では portal を指定しています。ほかの授業でメールが禁止されているとは限りません。",
    "zh-Hans": "在 portal 上传｜本虚构课程指定 portal，并不推论其他课程禁止 email。",
    "zh-Hant": "在 portal 上傳｜本虛構課程指定 portal，並不推論其他課程禁止 email。"
  }
}
```
## au-tutorial.tutorial-04

```json
{
  "question_id_candidate": "au-tutorial.tutorial-04",
  "legacy_short_id": "tutorial-04",
  "speaker": "tutor",
  "situation_internal": "截止週五下午五時，虛構班級規定",
  "understanding_and_response_internal_zh_hant": "Friday, five p.m.｜記錄星期五下午五時（雪梨當地時間）。",
  "explanation_after_zh_hans": "记录周五下午 5 点（悉尼当地时间）。",
  "explanation_after_en_for_ja": null,
  "learner_facing": {
    "zh-Hant": {
      "before": "老師將說明這份作業的截止時間，時間以雪梨當地時間為準。",
      "choices": [
        {
          "id": "a",
          "text": "週五下午 5 點"
        },
        {
          "id": "b",
          "text": "週五早上 5 點"
        },
        {
          "id": "c",
          "text": "週六下午 5 點"
        }
      ],
      "after_feedback": "截止時間是星期五下午 5 點，雪梨當地時間。"
    },
    "zh-Hans": {
      "before": "老师将说明这份作业的截止时间，时间以悉尼当地时间为准。",
      "prompt": "听清截止时间。",
      "choices": [
        {
          "id": "a",
          "text": "周五下午 5 点"
        },
        {
          "id": "b",
          "text": "周五早上 5 点"
        },
        {
          "id": "c",
          "text": "周六下午 5 点"
        }
      ],
      "after_feedback": "截止时间是周五下午 5 点，悉尼当地时间。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "顯示 Friday, 5 pm Sydney time",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "au-tutorial.tutorial-04.p1",
      "mode": "audio",
      "text": "It's due Friday at five p.m.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/tutorial-04-p1.mp3",
        "sha256": "0f2c159071f8f175200ba26d7c138d18ad3b2c3d33b2b8b306b0f930ae738341"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-tutorial.tutorial-04.p2",
      "mode": "audio",
      "text": "The deadline is five p.m. on Friday.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/tutorial-04-p2.mp3",
        "sha256": "8be8b059e164133e7c3a391b1c93678fcf234637ab18986ca0abf7d0ea3f3aed"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-tutorial.tutorial-04.p3",
      "mode": "audio",
      "text": "Please submit it by five on Friday afternoon.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "final-mix-v1/mix/tutorial-04-p3.mp3",
        "sha256": "14aee92f3147623c0ba25f6deea0156a3361d96c179f4d20343e4f861649d98c"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "Friday, five p.m.",
    "audio": {
      "path": "assets/audio-v3/tutorial-04-reply.mp3",
      "sha256": "5c321bbeff0de7857b30029cde0fbf23348885e7c67a123c150eb89aeb49068c"
    },
    "voice": "en-AU-Chirp3-HD-Orus",
    "language": "en-AU",
    "translation_review_candidate": {
      "ja": "金曜日の午後5時です。",
      "zh-Hans": "周五下午五点。",
      "zh-Hant": "星期五下午五點。"
    }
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
    "condition": "截止時間不能以通用時鐘／日曆冒充；是否空列需確認。",
    "reviewed_judgement": "**需確認**",
    "reviewed_rationale": "題目教聽懂截止時間，`deadline` 精確主詞未見；通用 `clock`、`calendar` 不能代替特定截止日期／時間，是否空列或記需求由內容與產品決定。",
    "previous_v5_candidate_ids": [],
    "formal_db_binding": "not_performed",
    "empty_id_policy": "no suitable confirmed ID: atlas dedup / product decision needed; not completed",
    "regional_image_review": "CDN returned 403; local/historical evidence and unresolved regional/rights conditions: australia-image-access/independent-review.md; not proof of current remote bytes"
  },
  "work_minutes": {
    "writing": "not_recorded",
    "review": "not_recorded_per_question",
    "rework": "not_recorded"
  },
  "localized_ja_after_feedback_review_candidate": "締切はシドニー現地時間の金曜日午後5時です。"
}
```
## au-tutorial.tutorial-05

```json
{
  "question_id_candidate": "au-tutorial.tutorial-05",
  "legacy_short_id": "tutorial-05",
  "speaker": "tutor",
  "situation_internal": "要延期須走校內申請",
  "understanding_and_response_internal_zh_hant": "使用 portal 的延期申請｜此為虛構課程，不保證獲准。",
  "explanation_after_zh_hans": "按虚构课程流程在门户申请延期，不代表一定获准。",
  "explanation_after_en_for_ja": null,
  "learner_facing": {
    "zh-Hant": {
      "before": "你想申請延期，等待 tutor 說明怎麼申請。",
      "choices": [
        {
          "id": "a",
          "text": "透過 portal 申請延期"
        },
        {
          "id": "b",
          "text": "自動延後一週"
        },
        {
          "id": "c",
          "text": "不需要申請"
        }
      ],
      "after_feedback": "此例請透過 portal 申請延期，不保證核准。"
    },
    "zh-Hans": {
      "before": "你想申请延期，等待 tutor 说明怎么申请。",
      "prompt": "听指示，选择下一步。",
      "choices": [
        {
          "id": "a",
          "text": "通过 portal 申请延期"
        },
        {
          "id": "b",
          "text": "自动延后一周"
        },
        {
          "id": "c",
          "text": "不需要申请"
        }
      ],
      "after_feedback": "通过 portal 申请延期；不保证获准。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "標示申請入口，顯示不保證核准",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "au-tutorial.tutorial-05.p1",
      "mode": "audio",
      "text": "If you need an extension, use the extension application in the portal.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/tutorial-05-p1.mp3",
        "sha256": "6ead3cae82c218eb1ef151dd90ee9fe6e038d441f15277231ef2fc16a158e27c"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-tutorial.tutorial-05.p2",
      "mode": "audio",
      "text": "Apply for an extension through the portal if you need one.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/tutorial-05-p2.mp3",
        "sha256": "63397613c72f755e921475567ea05a943365445df9742e9f8311bd0cccae8099"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-tutorial.tutorial-05.p3",
      "mode": "audio",
      "text": "Need an extension? Submit an extension application in the portal.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "final-mix-v1/mix/tutorial-05-p3.mp3",
        "sha256": "2d1e57f30ffa71aa043fe1612ea1ddcde2285b910206fec66779c4114430ed73"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": null,
  "screen_feedback": [],
  "atlas": {
    "direction": "zh-en",
    "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
    "status": "reviewed_recommendation_not_formal_binding",
    "recommended": [
      {
        "id": "student-portal",
        "target_word": "student portal",
        "kind_or_condition": "context"
      }
    ],
    "conditional": [],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [],
    "condition": "虛構 portal 內申請；不保證核准；澳洲圖遠端未驗。",
    "reviewed_judgement": "**可建議連結**：`student-portal`",
    "reviewed_rationale": "延期申請在該虛構 portal 中操作；詞條代表入口，不表示延期申請一定獲准或本身已有專詞。",
    "previous_v5_candidate_ids": [
      "student-portal"
    ],
    "formal_db_binding": "not_performed",
    "empty_id_policy": "recommendation only; final binding pending",
    "regional_image_review": "CDN returned 403; local/historical evidence and unresolved regional/rights conditions: australia-image-access/independent-review.md; not proof of current remote bytes"
  },
  "work_minutes": {
    "writing": "not_recorded",
    "review": "not_recorded_per_question",
    "rework": "not_recorded"
  },
  "action_instruction_review_candidate": {
    "ja": "portal から期限延長を申請｜架空の授業での例であり、承認されるとは限りません。",
    "zh-Hans": "使用 portal 的延期申请｜此为虚构课程，不保证获准。",
    "zh-Hant": "使用 portal 的延期申請｜此為虛構課程，不保證獲准。"
  }
}
```
## au-tutorial.tutorial-06

```json
{
  "question_id_candidate": "au-tutorial.tutorial-06",
  "legacy_short_id": "tutorial-06",
  "speaker": "tutor",
  "situation_internal": "tutor 叫虛構姓名 Lin",
  "understanding_and_response_internal_zh_hant": "Here.｜點名回應。",
  "explanation_after_zh_hans": "听到虚构名字 Lin 时回应到场。",
  "explanation_after_en_for_ja": null,
  "learner_facing": {
    "zh-Hant": {
      "before": "你的虛構名字為 Lin",
      "choices": [
        {
          "id": "a",
          "text": "Here."
        },
        {
          "id": "b",
          "text": "I'm absent."
        },
        {
          "id": "c",
          "text": "Later."
        }
      ],
      "after_feedback": "老師正在叫 Lin 的名字。回應：Here."
    },
    "zh-Hans": {
      "before": "你的虚构名字是 Lin。",
      "prompt": "听点名，选择回应。",
      "choices": [
        {
          "id": "a",
          "text": "Here."
        },
        {
          "id": "b",
          "text": "I'm absent."
        },
        {
          "id": "c",
          "text": "Later."
        }
      ],
      "after_feedback": "回应 Here. 表示到场。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "顯示 Here.；此為點名示意",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "au-tutorial.tutorial-06.p1",
      "mode": "audio",
      "text": "Is Lin here?",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/tutorial-06-p1.mp3",
        "sha256": "2044631438a1910dd8ab477566769ec326bfde01e7983c51c75f459e51fee03b"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-tutorial.tutorial-06.p2",
      "mode": "audio",
      "text": "Lin, are you here?",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/tutorial-06-p2.mp3",
        "sha256": "9bd5335c8cc00f74ef9b6b64a17575131a9e7f49c6c41f29765dc98c3722c265"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-tutorial.tutorial-06.p3",
      "mode": "audio",
      "text": "Is Lin present today?",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "final-mix-v1/mix/tutorial-06-p3.mp3",
        "sha256": "d0519c2f326f5438d95622b03c729b0d3718b3acae414a736129183c4736cd40"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "Here.",
    "audio": {
      "path": "assets/audio-v3/tutorial-06-reply.mp3",
      "sha256": "e696f086e573c6c652de6dc8ebf9e9f77e7171f0ba455a07b3f28845952a9b13"
    },
    "voice": "en-AU-Chirp3-HD-Orus",
    "language": "en-AU",
    "translation_review_candidate": {
      "ja": "はい、います。",
      "zh-Hans": "到。",
      "zh-Hant": "到。"
    }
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
    "condition": "Lin 為虛構姓名；點名不能以人物或學生證代替，是否空列需確認。",
    "reviewed_judgement": "**無適合主詞／需確認是否空列**",
    "reviewed_rationale": "虛構姓名 Lin 的點名與回答是語用，不是應新增的卡片人物；快照無精確 `roll call`，不可把 `teacher`、`student-id-card` 當作點名等義詞。",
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

## 後續已採用：六題欄位交接

來源 mapping SHA `20017fbdd526c2da87d00e3b84ea75cb0172d9c8075de311b2e0f46e47137b90`；包含繁簡題前／答後、動作與 04 日文修訂，04 無固定日期。口語譯文尚未綁正式欄位，答後不得提前；不是 App schema 或已整合。

```json
{
  "type": "content-handoff-only-not-native-schema",
  "releaseable": false,
  "may_render": false,
  "accepted_source": {
    "path": "accepted-review-integration-2026-12-15/DO-NOT-SHIP-calibration-integrated-v2.json",
    "sha256": "b82c894368c07834cfcc3f2aeccefeb2660bed8579405c1a3b1b7cd1f4666c6a"
  },
  "native_baseline": {
    "path": "native-au-tutorial-full-candidate-v2-2026-12-11/DO-NOT-SHIP-candidate/scene.json",
    "sha256": "c3bc3fb2cd6850012aa6dab9a51b4c2fabf0d32596b821b7e0c0f049463b5c64",
    "evidence_sha256": "28e7ee198946aef8501df80ceeb49b6509d44c5252f88805661fbcba679b42c1"
  },
  "scene_id": "au-tutorial",
  "source_scene_premise_internal": "免費，無加標。虛構 Harbour Valley University 的 tutorial，tutor 指示學生完成活動；01 的三人含本人，04 的虛構截止時間是 星期五下午 5 時（雪梨當地時間），06 的使用者名為 Lin；portal、課程、日期均虛構。en-AU；試聽聲音與產製狀態見 [素材核對](assets/README.md)；母語審聽待完成。每題人物為 tutor，第三版本疊教室背景。圖鑑 C 批 student portal 為候選依賴，詞條 ID 與澳洲圖片判定待查。",
  "questions": [
    {
      "question_id": "au-tutorial.tutorial-01",
      "speaker_source": "tutor",
      "speaker_runtime_mapping": "未決：不得推定正式角色 enum 或介面文案",
      "candidate_choice_ids": [
        "a",
        "b",
        "c"
      ],
      "candidate_correct_choice_id": "a",
      "choice_zh_hant": [
        {
          "id": "a",
          "text": "與另外兩人組隊"
        },
        {
          "id": "b",
          "text": "與另外三人組隊"
        },
        {
          "id": "c",
          "text": "一個人做"
        }
      ],
      "choice_zh_hans": [
        {
          "id": "a",
          "text": "与另外两人组队"
        },
        {
          "id": "b",
          "text": "与另外三人组队"
        },
        {
          "id": "c",
          "text": "一个人做"
        }
      ],
      "choice_native_ja_retained_unverified": [
        {
          "id": "a",
          "text": "他の2人とグループを作る"
        },
        {
          "id": "b",
          "text": "他の3人とグループを作る"
        },
        {
          "id": "c",
          "text": "1人で取り組む"
        }
      ],
      "field_map": [
        {
          "native_candidate_field_for_comparison": "goal.zh-Hant",
          "accepted_value": "你在教室、未分組",
          "accepted_source_json_pointer": "learner_facing.zh-Hant.before",
          "old_candidate_value": "你在教室、未分組",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "explanation.zh-Hant",
          "accepted_value": "請與另外兩人組成三人一組。",
          "accepted_source_json_pointer": "learner_facing.zh-Hant.after_feedback",
          "old_candidate_value": "請與另外兩人組成三人一組。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "goal.zh-Hans",
          "accepted_value": "你在教室，还没有分组。",
          "accepted_source_json_pointer": "learner_facing.zh-Hans.before",
          "old_candidate_value": "你在教室，还没有分组。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "explanation.zh-Hans",
          "accepted_value": "与另外两人组成三人一组。",
          "accepted_source_json_pointer": "learner_facing.zh-Hans.after_feedback",
          "old_candidate_value": "与另外两人组成三人一组。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "response.actionInstruction.ja",
          "accepted_value": "他の2人とグループを作る｜3人1組。",
          "accepted_source_json_pointer": "action_instruction_review_candidate.ja",
          "old_candidate_value": null,
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "response.actionInstruction.zh-Hans",
          "accepted_value": "与两人组队｜每组三人。",
          "accepted_source_json_pointer": "action_instruction_review_candidate.zh-Hans",
          "old_candidate_value": "與兩人組隊｜每組三人。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "response.actionInstruction.zh-Hant",
          "accepted_value": "與兩人組隊｜每組三人。",
          "accepted_source_json_pointer": "action_instruction_review_candidate.zh-Hant",
          "old_candidate_value": "與兩人組隊｜每組三人。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        }
      ],
      "after_state_transition": "三人示意組成一組",
      "after_state_source": "evaluation_internal.after_state_transition",
      "after_state_runtime_mapping": "UNBOUND: 動作／結果視覺與顯示時序須工程驗證",
      "audio_variants": [
        {
          "variant_id": "au-tutorial.tutorial-01.p1",
          "text": "Get into groups of three.",
          "accepted_audio_path": "assets/audio-v3/tutorial-01-p1.mp3",
          "sha256": "147d2b3da2bced692c63919e4a3e2c00a7469792af22d8498c0668433304fcfc",
          "native_candidate_local_audio": "native-au-tutorial-full-candidate-v2-2026-12-11/DO-NOT-SHIP-candidate/audio/147d2b3da2bced692c63919e4a3e2c00a7469792af22d8498c0668433304fcfc.mp3",
          "file_verified": true,
          "audio_status": "reviewed_draft_candidate"
        },
        {
          "variant_id": "au-tutorial.tutorial-01.p2",
          "text": "Please form groups of three.",
          "accepted_audio_path": "assets/audio-v3/tutorial-01-p2.mp3",
          "sha256": "9e874e90f9e86f10c86a1196e06abf5e68596b8c335205787f0f90981a784878",
          "native_candidate_local_audio": "native-au-tutorial-full-candidate-v2-2026-12-11/DO-NOT-SHIP-candidate/audio/9e874e90f9e86f10c86a1196e06abf5e68596b8c335205787f0f90981a784878.mp3",
          "file_verified": true,
          "audio_status": "reviewed_draft_candidate"
        },
        {
          "variant_id": "au-tutorial.tutorial-01.p3",
          "text": "Work in groups of three, please.",
          "accepted_audio_path": "final-mix-v1/mix/tutorial-01-p3.mp3",
          "sha256": "98e05eccc2f27b697268bd13bcbc2757d9b438d38a0e97a44b932223329e5f59",
          "native_candidate_local_audio": "native-au-tutorial-full-candidate-v2-2026-12-11/DO-NOT-SHIP-candidate/audio/98e05eccc2f27b697268bd13bcbc2757d9b438d38a0e97a44b932223329e5f59.mp3",
          "file_verified": true,
          "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
        }
      ],
      "response_handoff": {
        "spoken_response": null,
        "source": "spoken_response",
        "action_instructions_are_proposed_in_field_map": true
      },
      "native_wordIds_preserved_for_reference_only": []
    },
    {
      "question_id": "au-tutorial.tutorial-02",
      "speaker_source": "tutor",
      "speaker_runtime_mapping": "未決：不得推定正式角色 enum 或介面文案",
      "candidate_choice_ids": [
        "a",
        "b",
        "c"
      ],
      "candidate_correct_choice_id": "a",
      "choice_zh_hant": [
        {
          "id": "a",
          "text": "看第 4 張"
        },
        {
          "id": "b",
          "text": "看第 3 張"
        },
        {
          "id": "c",
          "text": "看第 5 張"
        }
      ],
      "choice_zh_hans": [
        {
          "id": "a",
          "text": "看第 4 张"
        },
        {
          "id": "b",
          "text": "看第 3 张"
        },
        {
          "id": "c",
          "text": "看第 5 张"
        }
      ],
      "choice_native_ja_retained_unverified": [
        {
          "id": "a",
          "text": "4枚目を見る"
        },
        {
          "id": "b",
          "text": "3枚目を見る"
        },
        {
          "id": "c",
          "text": "5枚目を見る"
        }
      ],
      "field_map": [
        {
          "native_candidate_field_for_comparison": "goal.zh-Hant",
          "accepted_value": "畫面有投影片 3、4、5",
          "accepted_source_json_pointer": "learner_facing.zh-Hant.before",
          "old_candidate_value": "畫面有投影片 3、4、5",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "explanation.zh-Hant",
          "accepted_value": "請先看第 4 張投影片。",
          "accepted_source_json_pointer": "learner_facing.zh-Hant.after_feedback",
          "old_candidate_value": "請先看第 4 張投影片。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "goal.zh-Hans",
          "accepted_value": "画面有第 3、4、5 张幻灯片。",
          "accepted_source_json_pointer": "learner_facing.zh-Hans.before",
          "old_candidate_value": "画面有第 3、4、5 张幻灯片。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "explanation.zh-Hans",
          "accepted_value": "请先看第 4 张幻灯片。",
          "accepted_source_json_pointer": "learner_facing.zh-Hans.after_feedback",
          "old_candidate_value": "第 4 张被标出。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "response.actionInstruction.ja",
          "accepted_value": "4枚目を開く｜まず4枚目を見る。",
          "accepted_source_json_pointer": "action_instruction_review_candidate.ja",
          "old_candidate_value": null,
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "response.actionInstruction.zh-Hans",
          "accepted_value": "打开第 4 张｜先看第 4 张。",
          "accepted_source_json_pointer": "action_instruction_review_candidate.zh-Hans",
          "old_candidate_value": "打開第 4 張｜先看第 4 張。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "response.actionInstruction.zh-Hant",
          "accepted_value": "打開第 4 張｜先看第 4 張。",
          "accepted_source_json_pointer": "action_instruction_review_candidate.zh-Hant",
          "old_candidate_value": "打開第 4 張｜先看第 4 張。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        }
      ],
      "after_state_transition": "高亮第 4 張",
      "after_state_source": "evaluation_internal.after_state_transition",
      "after_state_runtime_mapping": "UNBOUND: 動作／結果視覺與顯示時序須工程驗證",
      "audio_variants": [
        {
          "variant_id": "au-tutorial.tutorial-02.p1",
          "text": "Look at slide four first.",
          "accepted_audio_path": "assets/audio-v3/tutorial-02-p1.mp3",
          "sha256": "6e93b61bc01f072830bc97b2a5797369e792fd3eda1a83c777570a691cbaac85",
          "native_candidate_local_audio": "native-au-tutorial-full-candidate-v2-2026-12-11/DO-NOT-SHIP-candidate/audio/6e93b61bc01f072830bc97b2a5797369e792fd3eda1a83c777570a691cbaac85.mp3",
          "file_verified": true,
          "audio_status": "reviewed_draft_candidate"
        },
        {
          "variant_id": "au-tutorial.tutorial-02.p2",
          "text": "Start with slide four.",
          "accepted_audio_path": "assets/audio-v3/tutorial-02-p2.mp3",
          "sha256": "7a0c52dd45be93677d6d03f5b2781861a2f4cfc17e135b6be7d3cd5040115b1d",
          "native_candidate_local_audio": "native-au-tutorial-full-candidate-v2-2026-12-11/DO-NOT-SHIP-candidate/audio/7a0c52dd45be93677d6d03f5b2781861a2f4cfc17e135b6be7d3cd5040115b1d.mp3",
          "file_verified": true,
          "audio_status": "reviewed_draft_candidate"
        },
        {
          "variant_id": "au-tutorial.tutorial-02.p3",
          "text": "Please begin by looking at slide four.",
          "accepted_audio_path": "final-mix-v1/mix/tutorial-02-p3.mp3",
          "sha256": "e24ed2c45cd97a95389f34ba363b5f788c3467e38ca83a838239e383522235af",
          "native_candidate_local_audio": "native-au-tutorial-full-candidate-v2-2026-12-11/DO-NOT-SHIP-candidate/audio/e24ed2c45cd97a95389f34ba363b5f788c3467e38ca83a838239e383522235af.mp3",
          "file_verified": true,
          "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
        }
      ],
      "response_handoff": {
        "spoken_response": null,
        "source": "spoken_response",
        "action_instructions_are_proposed_in_field_map": true
      },
      "native_wordIds_preserved_for_reference_only": []
    },
    {
      "question_id": "au-tutorial.tutorial-03",
      "speaker_source": "tutor",
      "speaker_runtime_mapping": "未決：不得推定正式角色 enum 或介面文案",
      "candidate_choice_ids": [
        "a",
        "b",
        "c"
      ],
      "candidate_correct_choice_id": "a",
      "choice_zh_hant": [
        {
          "id": "a",
          "text": "上傳至 student portal"
        },
        {
          "id": "b",
          "text": "印出放桌上"
        },
        {
          "id": "c",
          "text": "寄至任意 email"
        }
      ],
      "choice_zh_hans": [
        {
          "id": "a",
          "text": "上传至 student portal"
        },
        {
          "id": "b",
          "text": "印出放桌上"
        },
        {
          "id": "c",
          "text": "寄至任意邮箱"
        }
      ],
      "choice_native_ja_retained_unverified": [
        {
          "id": "a",
          "text": "student portal にアップロードする"
        },
        {
          "id": "b",
          "text": "印刷して机に置く"
        },
        {
          "id": "c",
          "text": "任意のメールに送る"
        }
      ],
      "field_map": [
        {
          "native_candidate_field_for_comparison": "goal.zh-Hant",
          "accepted_value": "作業已備妥，等待 tutor 說明交件方式。",
          "accepted_source_json_pointer": "learner_facing.zh-Hant.before",
          "old_candidate_value": "作業已備妥，等待 tutor 說明交件方式。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "explanation.zh-Hant",
          "accepted_value": "此例請透過 student portal 上傳作業。",
          "accepted_source_json_pointer": "learner_facing.zh-Hant.after_feedback",
          "old_candidate_value": "此例請透過 student portal 上傳作業。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "goal.zh-Hans",
          "accepted_value": "作业已准备好，等待 tutor 说明提交方式。",
          "accepted_source_json_pointer": "learner_facing.zh-Hans.before",
          "old_candidate_value": "作业已准备好，等待 tutor 说明提交方式。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "explanation.zh-Hans",
          "accepted_value": "此例请通过 student portal 上传作业。",
          "accepted_source_json_pointer": "learner_facing.zh-Hans.after_feedback",
          "old_candidate_value": "示意上传至 student portal，不会上传真实文件。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "response.actionInstruction.ja",
          "accepted_value": "portal にアップロード｜この架空の授業では portal を指定しています。ほかの授業でメールが禁止されているとは限りません。",
          "accepted_source_json_pointer": "action_instruction_review_candidate.ja",
          "old_candidate_value": null,
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "response.actionInstruction.zh-Hans",
          "accepted_value": "在 portal 上传｜本虚构课程指定 portal，并不推论其他课程禁止 email。",
          "accepted_source_json_pointer": "action_instruction_review_candidate.zh-Hans",
          "old_candidate_value": "在 portal 上傳｜本虛構課程指定 portal，並不推論其他課程禁止 email。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "response.actionInstruction.zh-Hant",
          "accepted_value": "在 portal 上傳｜本虛構課程指定 portal，並不推論其他課程禁止 email。",
          "accepted_source_json_pointer": "action_instruction_review_candidate.zh-Hant",
          "old_candidate_value": "在 portal 上傳｜本虛構課程指定 portal，並不推論其他課程禁止 email。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        }
      ],
      "after_state_transition": "只顯示模擬上傳狀態，不上傳真檔",
      "after_state_source": "evaluation_internal.after_state_transition",
      "after_state_runtime_mapping": "UNBOUND: 動作／結果視覺與顯示時序須工程驗證",
      "audio_variants": [
        {
          "variant_id": "au-tutorial.tutorial-03.p1",
          "text": "Submit your assignment through the student portal.",
          "accepted_audio_path": "assets/audio-v3/tutorial-03-p1.mp3",
          "sha256": "ca885b2168f2039a67e2967930f5ae0b8ec093376c3e24201de0bd2df16fdf7c",
          "native_candidate_local_audio": "native-au-tutorial-full-candidate-v2-2026-12-11/DO-NOT-SHIP-candidate/audio/ca885b2168f2039a67e2967930f5ae0b8ec093376c3e24201de0bd2df16fdf7c.mp3",
          "file_verified": true,
          "audio_status": "reviewed_draft_candidate"
        },
        {
          "variant_id": "au-tutorial.tutorial-03.p2",
          "text": "Upload your assignment to the student portal.",
          "accepted_audio_path": "assets/audio-v3/tutorial-03-p2.mp3",
          "sha256": "7ae671eed7a009af30ff584f35ac87418f981962810bdb18c04a770b4f6bc9a6",
          "native_candidate_local_audio": "native-au-tutorial-full-candidate-v2-2026-12-11/DO-NOT-SHIP-candidate/audio/7ae671eed7a009af30ff584f35ac87418f981962810bdb18c04a770b4f6bc9a6.mp3",
          "file_verified": true,
          "audio_status": "reviewed_draft_candidate"
        },
        {
          "variant_id": "au-tutorial.tutorial-03.p3",
          "text": "Please hand in your assignment via the student portal.",
          "accepted_audio_path": "final-mix-v1/mix/tutorial-03-p3.mp3",
          "sha256": "41c116a498ef452417377afda3e0764797095dd4e14cdf25619d4c885811953d",
          "native_candidate_local_audio": "native-au-tutorial-full-candidate-v2-2026-12-11/DO-NOT-SHIP-candidate/audio/41c116a498ef452417377afda3e0764797095dd4e14cdf25619d4c885811953d.mp3",
          "file_verified": true,
          "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
        }
      ],
      "response_handoff": {
        "spoken_response": null,
        "source": "spoken_response",
        "action_instructions_are_proposed_in_field_map": true
      },
      "native_wordIds_preserved_for_reference_only": []
    },
    {
      "question_id": "au-tutorial.tutorial-04",
      "speaker_source": "tutor",
      "speaker_runtime_mapping": "未決：不得推定正式角色 enum 或介面文案",
      "candidate_choice_ids": [
        "a",
        "b",
        "c"
      ],
      "candidate_correct_choice_id": "a",
      "choice_zh_hant": [
        {
          "id": "a",
          "text": "週五下午 5 點"
        },
        {
          "id": "b",
          "text": "週五早上 5 點"
        },
        {
          "id": "c",
          "text": "週六下午 5 點"
        }
      ],
      "choice_zh_hans": [
        {
          "id": "a",
          "text": "周五下午 5 点"
        },
        {
          "id": "b",
          "text": "周五早上 5 点"
        },
        {
          "id": "c",
          "text": "周六下午 5 点"
        }
      ],
      "choice_native_ja_retained_unverified": [
        {
          "id": "a",
          "text": "金曜午後5時"
        },
        {
          "id": "b",
          "text": "金曜午前5時"
        },
        {
          "id": "c",
          "text": "土曜午後5時"
        }
      ],
      "field_map": [
        {
          "native_candidate_field_for_comparison": "goal.zh-Hant",
          "accepted_value": "老師將說明這份作業的截止時間，時間以雪梨當地時間為準。",
          "accepted_source_json_pointer": "learner_facing.zh-Hant.before",
          "old_candidate_value": "老師將說明這份作業的截止時間，時間以雪梨當地時間為準。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "explanation.zh-Hant",
          "accepted_value": "截止時間是星期五下午 5 點，雪梨當地時間。",
          "accepted_source_json_pointer": "learner_facing.zh-Hant.after_feedback",
          "old_candidate_value": "歷史固定日期已隔離：僅保留雜湊，勿載入內容",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime",
          "old_candidate_value_sha256": "f5762ac25de676badda378cfff0a0eb9545b3f96a26e34afd77a5d94e5fddedc"
        },
        {
          "native_candidate_field_for_comparison": "goal.zh-Hans",
          "accepted_value": "老师将说明这份作业的截止时间，时间以悉尼当地时间为准。",
          "accepted_source_json_pointer": "learner_facing.zh-Hans.before",
          "old_candidate_value": "老师将说明这份作业的截止时间，时间以悉尼当地时间为准。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "explanation.zh-Hans",
          "accepted_value": "截止时间是周五下午 5 点，悉尼当地时间。",
          "accepted_source_json_pointer": "learner_facing.zh-Hans.after_feedback",
          "old_candidate_value": "歷史固定日期已隔離：僅保留雜湊，勿載入內容",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime",
          "old_candidate_value_sha256": "8dac0f7a53eb000fa845ce7f51c16b173cfd32089ba0ccc6e7d951810efb324a"
        },
        {
          "native_candidate_field_for_comparison": "explanation.ja",
          "accepted_value": "締切はシドニー現地時間の金曜日午後5時です。",
          "accepted_source_json_pointer": "localized_ja_after_feedback_review_candidate",
          "old_candidate_value": "歷史固定日期已隔離：僅保留雜湊，勿載入內容",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime",
          "old_candidate_value_sha256": "000070ab656f5ae6e460e0185021e0ff2d2488b900ad88ec957a196feabb1412"
        }
      ],
      "after_state_transition": "顯示 Friday, 5 pm Sydney time",
      "after_state_source": "evaluation_internal.after_state_transition",
      "after_state_runtime_mapping": "UNBOUND: 動作／結果視覺與顯示時序須工程驗證",
      "audio_variants": [
        {
          "variant_id": "au-tutorial.tutorial-04.p1",
          "text": "It's due Friday at five p.m.",
          "accepted_audio_path": "assets/audio-v3/tutorial-04-p1.mp3",
          "sha256": "0f2c159071f8f175200ba26d7c138d18ad3b2c3d33b2b8b306b0f930ae738341",
          "native_candidate_local_audio": "native-au-tutorial-full-candidate-v2-2026-12-11/DO-NOT-SHIP-candidate/audio/0f2c159071f8f175200ba26d7c138d18ad3b2c3d33b2b8b306b0f930ae738341.mp3",
          "file_verified": true,
          "audio_status": "reviewed_draft_candidate"
        },
        {
          "variant_id": "au-tutorial.tutorial-04.p2",
          "text": "The deadline is five p.m. on Friday.",
          "accepted_audio_path": "assets/audio-v3/tutorial-04-p2.mp3",
          "sha256": "8be8b059e164133e7c3a391b1c93678fcf234637ab18986ca0abf7d0ea3f3aed",
          "native_candidate_local_audio": "native-au-tutorial-full-candidate-v2-2026-12-11/DO-NOT-SHIP-candidate/audio/8be8b059e164133e7c3a391b1c93678fcf234637ab18986ca0abf7d0ea3f3aed.mp3",
          "file_verified": true,
          "audio_status": "reviewed_draft_candidate"
        },
        {
          "variant_id": "au-tutorial.tutorial-04.p3",
          "text": "Please submit it by five on Friday afternoon.",
          "accepted_audio_path": "final-mix-v1/mix/tutorial-04-p3.mp3",
          "sha256": "14aee92f3147623c0ba25f6deea0156a3361d96c179f4d20343e4f861649d98c",
          "native_candidate_local_audio": "native-au-tutorial-full-candidate-v2-2026-12-11/DO-NOT-SHIP-candidate/audio/14aee92f3147623c0ba25f6deea0156a3361d96c179f4d20343e4f861649d98c.mp3",
          "file_verified": true,
          "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
        }
      ],
      "response_handoff": {
        "spoken_text": "Friday, five p.m.",
        "spoken_audio_sha256": "5c321bbeff0de7857b30029cde0fbf23348885e7c67a123c150eb89aeb49068c",
        "accepted_response_path": "assets/audio-v3/tutorial-04-reply.mp3",
        "native_candidate_local_audio": "native-au-tutorial-full-candidate-v2-2026-12-11/DO-NOT-SHIP-candidate/audio/5c321bbeff0de7857b30029cde0fbf23348885e7c67a123c150eb89aeb49068c.mp3",
        "translation_review_candidate": {
          "ja": "金曜日の午後5時です。",
          "zh-Hans": "周五下午五点。",
          "zh-Hant": "星期五下午五點。"
        },
        "translation_source": "spoken_response.translation_review_candidate",
        "translation_native_field": "UNBOUND: 正式欄位及揭示時序未驗",
        "preserve": true
      },
      "native_wordIds_preserved_for_reference_only": []
    },
    {
      "question_id": "au-tutorial.tutorial-05",
      "speaker_source": "tutor",
      "speaker_runtime_mapping": "未決：不得推定正式角色 enum 或介面文案",
      "candidate_choice_ids": [
        "a",
        "b",
        "c"
      ],
      "candidate_correct_choice_id": "a",
      "choice_zh_hant": [
        {
          "id": "a",
          "text": "透過 portal 申請延期"
        },
        {
          "id": "b",
          "text": "自動延後一週"
        },
        {
          "id": "c",
          "text": "不需要申請"
        }
      ],
      "choice_zh_hans": [
        {
          "id": "a",
          "text": "通过 portal 申请延期"
        },
        {
          "id": "b",
          "text": "自动延后一周"
        },
        {
          "id": "c",
          "text": "不需要申请"
        }
      ],
      "choice_native_ja_retained_unverified": [
        {
          "id": "a",
          "text": "portal から期限延長を申請する"
        },
        {
          "id": "b",
          "text": "自動的に1週間延長される"
        },
        {
          "id": "c",
          "text": "申請は不要"
        }
      ],
      "field_map": [
        {
          "native_candidate_field_for_comparison": "goal.zh-Hant",
          "accepted_value": "你想申請延期，等待 tutor 說明怎麼申請。",
          "accepted_source_json_pointer": "learner_facing.zh-Hant.before",
          "old_candidate_value": "你想申請延期，等待 tutor 說明怎麼申請。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "explanation.zh-Hant",
          "accepted_value": "此例請透過 portal 申請延期，不保證核准。",
          "accepted_source_json_pointer": "learner_facing.zh-Hant.after_feedback",
          "old_candidate_value": "此例請透過 portal 申請延期，不保證核准。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "goal.zh-Hans",
          "accepted_value": "你想申请延期，等待 tutor 说明怎么申请。",
          "accepted_source_json_pointer": "learner_facing.zh-Hans.before",
          "old_candidate_value": "你想申请延期，等待 tutor 说明怎么申请。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "explanation.zh-Hans",
          "accepted_value": "通过 portal 申请延期；不保证获准。",
          "accepted_source_json_pointer": "learner_facing.zh-Hans.after_feedback",
          "old_candidate_value": "通过 portal 申请延期；不保证获准。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "response.actionInstruction.ja",
          "accepted_value": "portal から期限延長を申請｜架空の授業での例であり、承認されるとは限りません。",
          "accepted_source_json_pointer": "action_instruction_review_candidate.ja",
          "old_candidate_value": null,
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "response.actionInstruction.zh-Hans",
          "accepted_value": "使用 portal 的延期申请｜此为虚构课程，不保证获准。",
          "accepted_source_json_pointer": "action_instruction_review_candidate.zh-Hans",
          "old_candidate_value": "使用 portal 的延期申請｜此為虛構課程，不保證獲准。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "response.actionInstruction.zh-Hant",
          "accepted_value": "使用 portal 的延期申請｜此為虛構課程，不保證獲准。",
          "accepted_source_json_pointer": "action_instruction_review_candidate.zh-Hant",
          "old_candidate_value": "使用 portal 的延期申請｜此為虛構課程，不保證獲准。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        }
      ],
      "after_state_transition": "標示申請入口，顯示不保證核准",
      "after_state_source": "evaluation_internal.after_state_transition",
      "after_state_runtime_mapping": "UNBOUND: 動作／結果視覺與顯示時序須工程驗證",
      "audio_variants": [
        {
          "variant_id": "au-tutorial.tutorial-05.p1",
          "text": "If you need an extension, use the extension application in the portal.",
          "accepted_audio_path": "assets/audio-v3/tutorial-05-p1.mp3",
          "sha256": "6ead3cae82c218eb1ef151dd90ee9fe6e038d441f15277231ef2fc16a158e27c",
          "native_candidate_local_audio": "native-au-tutorial-full-candidate-v2-2026-12-11/DO-NOT-SHIP-candidate/audio/6ead3cae82c218eb1ef151dd90ee9fe6e038d441f15277231ef2fc16a158e27c.mp3",
          "file_verified": true,
          "audio_status": "reviewed_draft_candidate"
        },
        {
          "variant_id": "au-tutorial.tutorial-05.p2",
          "text": "Apply for an extension through the portal if you need one.",
          "accepted_audio_path": "assets/audio-v3/tutorial-05-p2.mp3",
          "sha256": "63397613c72f755e921475567ea05a943365445df9742e9f8311bd0cccae8099",
          "native_candidate_local_audio": "native-au-tutorial-full-candidate-v2-2026-12-11/DO-NOT-SHIP-candidate/audio/63397613c72f755e921475567ea05a943365445df9742e9f8311bd0cccae8099.mp3",
          "file_verified": true,
          "audio_status": "reviewed_draft_candidate"
        },
        {
          "variant_id": "au-tutorial.tutorial-05.p3",
          "text": "Need an extension? Submit an extension application in the portal.",
          "accepted_audio_path": "final-mix-v1/mix/tutorial-05-p3.mp3",
          "sha256": "2d1e57f30ffa71aa043fe1612ea1ddcde2285b910206fec66779c4114430ed73",
          "native_candidate_local_audio": "native-au-tutorial-full-candidate-v2-2026-12-11/DO-NOT-SHIP-candidate/audio/2d1e57f30ffa71aa043fe1612ea1ddcde2285b910206fec66779c4114430ed73.mp3",
          "file_verified": true,
          "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
        }
      ],
      "response_handoff": {
        "spoken_response": null,
        "source": "spoken_response",
        "action_instructions_are_proposed_in_field_map": true
      },
      "native_wordIds_preserved_for_reference_only": []
    },
    {
      "question_id": "au-tutorial.tutorial-06",
      "speaker_source": "tutor",
      "speaker_runtime_mapping": "未決：不得推定正式角色 enum 或介面文案",
      "candidate_choice_ids": [
        "a",
        "b",
        "c"
      ],
      "candidate_correct_choice_id": "a",
      "choice_zh_hant": [
        {
          "id": "a",
          "text": "Here."
        },
        {
          "id": "b",
          "text": "I'm absent."
        },
        {
          "id": "c",
          "text": "Later."
        }
      ],
      "choice_zh_hans": [
        {
          "id": "a",
          "text": "Here."
        },
        {
          "id": "b",
          "text": "I'm absent."
        },
        {
          "id": "c",
          "text": "Later."
        }
      ],
      "choice_native_ja_retained_unverified": [
        {
          "id": "a",
          "text": "Here.（はい、います）"
        },
        {
          "id": "b",
          "text": "I'm absent.（欠席です）"
        },
        {
          "id": "c",
          "text": "Later.（後で）"
        }
      ],
      "field_map": [
        {
          "native_candidate_field_for_comparison": "goal.zh-Hant",
          "accepted_value": "你的虛構名字為 Lin",
          "accepted_source_json_pointer": "learner_facing.zh-Hant.before",
          "old_candidate_value": "你的虛構名字為 Lin",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "explanation.zh-Hant",
          "accepted_value": "老師正在叫 Lin 的名字。回應：Here.",
          "accepted_source_json_pointer": "learner_facing.zh-Hant.after_feedback",
          "old_candidate_value": "老師正在叫 Lin 的名字。回應：Here.",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "goal.zh-Hans",
          "accepted_value": "你的虚构名字是 Lin。",
          "accepted_source_json_pointer": "learner_facing.zh-Hans.before",
          "old_candidate_value": "你的虚构名字是 Lin。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        },
        {
          "native_candidate_field_for_comparison": "explanation.zh-Hans",
          "accepted_value": "回应 Here. 表示到场。",
          "accepted_source_json_pointer": "learner_facing.zh-Hans.after_feedback",
          "old_candidate_value": "回应 Here. 表示到场。",
          "provenance": "accepted-integration-v2",
          "mapping_status": "proposed_not_runtime"
        }
      ],
      "after_state_transition": "顯示 Here.；此為點名示意",
      "after_state_source": "evaluation_internal.after_state_transition",
      "after_state_runtime_mapping": "UNBOUND: 動作／結果視覺與顯示時序須工程驗證",
      "audio_variants": [
        {
          "variant_id": "au-tutorial.tutorial-06.p1",
          "text": "Is Lin here?",
          "accepted_audio_path": "assets/audio-v3/tutorial-06-p1.mp3",
          "sha256": "2044631438a1910dd8ab477566769ec326bfde01e7983c51c75f459e51fee03b",
          "native_candidate_local_audio": "native-au-tutorial-full-candidate-v2-2026-12-11/DO-NOT-SHIP-candidate/audio/2044631438a1910dd8ab477566769ec326bfde01e7983c51c75f459e51fee03b.mp3",
          "file_verified": true,
          "audio_status": "reviewed_draft_candidate"
        },
        {
          "variant_id": "au-tutorial.tutorial-06.p2",
          "text": "Lin, are you here?",
          "accepted_audio_path": "assets/audio-v3/tutorial-06-p2.mp3",
          "sha256": "9bd5335c8cc00f74ef9b6b64a17575131a9e7f49c6c41f29765dc98c3722c265",
          "native_candidate_local_audio": "native-au-tutorial-full-candidate-v2-2026-12-11/DO-NOT-SHIP-candidate/audio/9bd5335c8cc00f74ef9b6b64a17575131a9e7f49c6c41f29765dc98c3722c265.mp3",
          "file_verified": true,
          "audio_status": "reviewed_draft_candidate"
        },
        {
          "variant_id": "au-tutorial.tutorial-06.p3",
          "text": "Is Lin present today?",
          "accepted_audio_path": "final-mix-v1/mix/tutorial-06-p3.mp3",
          "sha256": "d0519c2f326f5438d95622b03c729b0d3718b3acae414a736129183c4736cd40",
          "native_candidate_local_audio": "native-au-tutorial-full-candidate-v2-2026-12-11/DO-NOT-SHIP-candidate/audio/d0519c2f326f5438d95622b03c729b0d3718b3acae414a736129183c4736cd40.mp3",
          "file_verified": true,
          "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
        }
      ],
      "response_handoff": {
        "spoken_text": "Here.",
        "spoken_audio_sha256": "e696f086e573c6c652de6dc8ebf9e9f77e7171f0ba455a07b3f28845952a9b13",
        "accepted_response_path": "assets/audio-v3/tutorial-06-reply.mp3",
        "native_candidate_local_audio": "native-au-tutorial-full-candidate-v2-2026-12-11/DO-NOT-SHIP-candidate/audio/e696f086e573c6c652de6dc8ebf9e9f77e7171f0ba455a07b3f28845952a9b13.mp3",
        "translation_review_candidate": {
          "ja": "はい、います。",
          "zh-Hans": "到。",
          "zh-Hant": "到。"
        },
        "translation_source": "spoken_response.translation_review_candidate",
        "translation_native_field": "UNBOUND: 正式欄位及揭示時序未驗",
        "preserve": true
      },
      "native_wordIds_preserved_for_reference_only": []
    }
  ],
  "blockers": [
    "非正式 App schema；本欄位僅為對照建議。",
    "response 口語翻譯與答後狀態的正式欄位、顯示時序、動作效果及 error／skip 行為未驗，不推定。",
    "角色 tutor 的 enum／呈現與用戶角色介面待核；既有 ja、speed、atlas wordIds 等模型欄位非本次採用證據。",
    "母語、音訊聽審範圍、素材權利、App 與裝置尚未通過；保留最終混音免複聽。"
  ]
}
```

## 澳洲日文字幕：已採用版本限定

使用者原始匯出之日文文字 accept，僅限下列題 ID、來源版本、音軌索引或畫面版；收件 SHA `81e2b37945974570040793cc14b6729e97b0aa06df9963daeb763bde0debe4ba`。不得自動移轉到其他題版或較新實景；原候選的待審標籤由此同版收件覆蓋，其餘權利、母語、時序與 App 不因此通過。畫面文字先維持答後及時序封鎖；未核對音訊播放，既有免重聽保持原範圍。

```json
[
  {
    "question_id": "au-tutorial.tutorial-01",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Get into groups of three.",
    "ja_accepted": "3人組になってください。",
    "source_pointer": "/scenes/3/questions/0/variants/0",
    "audio_sha256": "147d2b3da2bced692c63919e4a3e2c00a7469792af22d8498c0668433304fcfc",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-tutorial-subtitle-review-v1.json",
    "review_sha256": "a3360eb48faf4ccb7f6a4d93a9a2d3c1c83c442cdff902a990eec188bf481f08",
    "candidate_sha256": "48b0c8d194e821b8e35028d866dea47b9fb01edb56d176f2ec6afb6848927063",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-tutorial.tutorial-01",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Please form groups of three.",
    "ja_accepted": "3人組を作ってください。",
    "source_pointer": "/scenes/3/questions/0/variants/1",
    "audio_sha256": "9e874e90f9e86f10c86a1196e06abf5e68596b8c335205787f0f90981a784878",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-tutorial-subtitle-review-v1.json",
    "review_sha256": "a3360eb48faf4ccb7f6a4d93a9a2d3c1c83c442cdff902a990eec188bf481f08",
    "candidate_sha256": "48b0c8d194e821b8e35028d866dea47b9fb01edb56d176f2ec6afb6848927063",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-tutorial.tutorial-01",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Work in groups of three, please.",
    "ja_accepted": "3人組で取り組んでください。",
    "source_pointer": "/scenes/3/questions/0/variants/2",
    "audio_sha256": "98e05eccc2f27b697268bd13bcbc2757d9b438d38a0e97a44b932223329e5f59",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-tutorial-subtitle-review-v1.json",
    "review_sha256": "a3360eb48faf4ccb7f6a4d93a9a2d3c1c83c442cdff902a990eec188bf481f08",
    "candidate_sha256": "48b0c8d194e821b8e35028d866dea47b9fb01edb56d176f2ec6afb6848927063",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-tutorial.tutorial-02",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Look at slide four first.",
    "ja_accepted": "まずスライド4を見てください。",
    "source_pointer": "/scenes/3/questions/1/variants/0",
    "audio_sha256": "6e93b61bc01f072830bc97b2a5797369e792fd3eda1a83c777570a691cbaac85",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-tutorial-subtitle-review-v1.json",
    "review_sha256": "a3360eb48faf4ccb7f6a4d93a9a2d3c1c83c442cdff902a990eec188bf481f08",
    "candidate_sha256": "48b0c8d194e821b8e35028d866dea47b9fb01edb56d176f2ec6afb6848927063",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-tutorial.tutorial-02",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Start with slide four.",
    "ja_accepted": "スライド4から始めてください。",
    "source_pointer": "/scenes/3/questions/1/variants/1",
    "audio_sha256": "7a0c52dd45be93677d6d03f5b2781861a2f4cfc17e135b6be7d3cd5040115b1d",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-tutorial-subtitle-review-v1.json",
    "review_sha256": "a3360eb48faf4ccb7f6a4d93a9a2d3c1c83c442cdff902a990eec188bf481f08",
    "candidate_sha256": "48b0c8d194e821b8e35028d866dea47b9fb01edb56d176f2ec6afb6848927063",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-tutorial.tutorial-02",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Please begin by looking at slide four.",
    "ja_accepted": "まずスライド4を見るところから始めてください。",
    "source_pointer": "/scenes/3/questions/1/variants/2",
    "audio_sha256": "e24ed2c45cd97a95389f34ba363b5f788c3467e38ca83a838239e383522235af",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-tutorial-subtitle-review-v1.json",
    "review_sha256": "a3360eb48faf4ccb7f6a4d93a9a2d3c1c83c442cdff902a990eec188bf481f08",
    "candidate_sha256": "48b0c8d194e821b8e35028d866dea47b9fb01edb56d176f2ec6afb6848927063",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-tutorial.tutorial-03",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Submit your assignment through the student portal.",
    "ja_accepted": "課題は学生ポータルから提出してください。",
    "source_pointer": "/scenes/3/questions/2/variants/0",
    "audio_sha256": "ca885b2168f2039a67e2967930f5ae0b8ec093376c3e24201de0bd2df16fdf7c",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-tutorial-subtitle-review-v1.json",
    "review_sha256": "a3360eb48faf4ccb7f6a4d93a9a2d3c1c83c442cdff902a990eec188bf481f08",
    "candidate_sha256": "48b0c8d194e821b8e35028d866dea47b9fb01edb56d176f2ec6afb6848927063",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-tutorial.tutorial-03",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Upload your assignment to the student portal.",
    "ja_accepted": "課題を学生ポータルにアップロードしてください。",
    "source_pointer": "/scenes/3/questions/2/variants/1",
    "audio_sha256": "7ae671eed7a009af30ff584f35ac87418f981962810bdb18c04a770b4f6bc9a6",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-tutorial-subtitle-review-v1.json",
    "review_sha256": "a3360eb48faf4ccb7f6a4d93a9a2d3c1c83c442cdff902a990eec188bf481f08",
    "candidate_sha256": "48b0c8d194e821b8e35028d866dea47b9fb01edb56d176f2ec6afb6848927063",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-tutorial.tutorial-03",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Please hand in your assignment via the student portal.",
    "ja_accepted": "学生ポータルから課題を提出してください。",
    "source_pointer": "/scenes/3/questions/2/variants/2",
    "audio_sha256": "41c116a498ef452417377afda3e0764797095dd4e14cdf25619d4c885811953d",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-tutorial-subtitle-review-v1.json",
    "review_sha256": "a3360eb48faf4ccb7f6a4d93a9a2d3c1c83c442cdff902a990eec188bf481f08",
    "candidate_sha256": "48b0c8d194e821b8e35028d866dea47b9fb01edb56d176f2ec6afb6848927063",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-tutorial.tutorial-04",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "It's due Friday at five p.m.",
    "ja_accepted": "締め切りは金曜日の午後5時です。",
    "source_pointer": "/scenes/3/questions/3/variants/0",
    "audio_sha256": "0f2c159071f8f175200ba26d7c138d18ad3b2c3d33b2b8b306b0f930ae738341",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-tutorial-subtitle-review-v1.json",
    "review_sha256": "a3360eb48faf4ccb7f6a4d93a9a2d3c1c83c442cdff902a990eec188bf481f08",
    "candidate_sha256": "48b0c8d194e821b8e35028d866dea47b9fb01edb56d176f2ec6afb6848927063",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-tutorial.tutorial-04",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "The deadline is five p.m. on Friday.",
    "ja_accepted": "締め切りは金曜日の午後5時です。",
    "source_pointer": "/scenes/3/questions/3/variants/1",
    "audio_sha256": "8be8b059e164133e7c3a391b1c93678fcf234637ab18986ca0abf7d0ea3f3aed",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-tutorial-subtitle-review-v1.json",
    "review_sha256": "a3360eb48faf4ccb7f6a4d93a9a2d3c1c83c442cdff902a990eec188bf481f08",
    "candidate_sha256": "48b0c8d194e821b8e35028d866dea47b9fb01edb56d176f2ec6afb6848927063",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-tutorial.tutorial-04",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Please submit it by five on Friday afternoon.",
    "ja_accepted": "金曜日の午後5時までに提出してください。",
    "source_pointer": "/scenes/3/questions/3/variants/2",
    "audio_sha256": "14aee92f3147623c0ba25f6deea0156a3361d96c179f4d20343e4f861649d98c",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-tutorial-subtitle-review-v1.json",
    "review_sha256": "a3360eb48faf4ccb7f6a4d93a9a2d3c1c83c442cdff902a990eec188bf481f08",
    "candidate_sha256": "48b0c8d194e821b8e35028d866dea47b9fb01edb56d176f2ec6afb6848927063",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-tutorial.tutorial-04",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Friday, five p.m.",
    "ja_accepted": "金曜日の午後5時ですね。",
    "source_pointer": "/scenes/3/questions/3/spoken_response/text",
    "audio_sha256": "5c321bbeff0de7857b30029cde0fbf23348885e7c67a123c150eb89aeb49068c",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-tutorial-subtitle-review-v1.json",
    "review_sha256": "a3360eb48faf4ccb7f6a4d93a9a2d3c1c83c442cdff902a990eec188bf481f08",
    "candidate_sha256": "48b0c8d194e821b8e35028d866dea47b9fb01edb56d176f2ec6afb6848927063",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-tutorial.tutorial-05",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "If you need an extension, use the extension application in the portal.",
    "ja_accepted": "延長が必要な場合は、ポータルの延長申請を使ってください。",
    "source_pointer": "/scenes/3/questions/4/variants/0",
    "audio_sha256": "6ead3cae82c218eb1ef151dd90ee9fe6e038d441f15277231ef2fc16a158e27c",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-tutorial-subtitle-review-v1.json",
    "review_sha256": "a3360eb48faf4ccb7f6a4d93a9a2d3c1c83c442cdff902a990eec188bf481f08",
    "candidate_sha256": "48b0c8d194e821b8e35028d866dea47b9fb01edb56d176f2ec6afb6848927063",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-tutorial.tutorial-05",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Apply for an extension through the portal if you need one.",
    "ja_accepted": "延長が必要な場合は、ポータルから申請してください。",
    "source_pointer": "/scenes/3/questions/4/variants/1",
    "audio_sha256": "63397613c72f755e921475567ea05a943365445df9742e9f8311bd0cccae8099",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-tutorial-subtitle-review-v1.json",
    "review_sha256": "a3360eb48faf4ccb7f6a4d93a9a2d3c1c83c442cdff902a990eec188bf481f08",
    "candidate_sha256": "48b0c8d194e821b8e35028d866dea47b9fb01edb56d176f2ec6afb6848927063",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-tutorial.tutorial-05",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Need an extension? Submit an extension application in the portal.",
    "ja_accepted": "延長が必要ですか。ポータルから延長申請を提出してください。",
    "source_pointer": "/scenes/3/questions/4/variants/2",
    "audio_sha256": "2d1e57f30ffa71aa043fe1612ea1ddcde2285b910206fec66779c4114430ed73",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-tutorial-subtitle-review-v1.json",
    "review_sha256": "a3360eb48faf4ccb7f6a4d93a9a2d3c1c83c442cdff902a990eec188bf481f08",
    "candidate_sha256": "48b0c8d194e821b8e35028d866dea47b9fb01edb56d176f2ec6afb6848927063",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-tutorial.tutorial-06",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Is Lin here?",
    "ja_accepted": "リンさんはいますか。",
    "source_pointer": "/scenes/3/questions/5/variants/0",
    "audio_sha256": "2044631438a1910dd8ab477566769ec326bfde01e7983c51c75f459e51fee03b",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-tutorial-subtitle-review-v1.json",
    "review_sha256": "a3360eb48faf4ccb7f6a4d93a9a2d3c1c83c442cdff902a990eec188bf481f08",
    "candidate_sha256": "48b0c8d194e821b8e35028d866dea47b9fb01edb56d176f2ec6afb6848927063",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-tutorial.tutorial-06",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Lin, are you here?",
    "ja_accepted": "リンさん、いますか。",
    "source_pointer": "/scenes/3/questions/5/variants/1",
    "audio_sha256": "9bd5335c8cc00f74ef9b6b64a17575131a9e7f49c6c41f29765dc98c3722c265",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-tutorial-subtitle-review-v1.json",
    "review_sha256": "a3360eb48faf4ccb7f6a4d93a9a2d3c1c83c442cdff902a990eec188bf481f08",
    "candidate_sha256": "48b0c8d194e821b8e35028d866dea47b9fb01edb56d176f2ec6afb6848927063",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-tutorial.tutorial-06",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Is Lin present today?",
    "ja_accepted": "リンさんは今日いますか。",
    "source_pointer": "/scenes/3/questions/5/variants/2",
    "audio_sha256": "d0519c2f326f5438d95622b03c729b0d3718b3acae414a736129183c4736cd40",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-tutorial-subtitle-review-v1.json",
    "review_sha256": "a3360eb48faf4ccb7f6a4d93a9a2d3c1c83c442cdff902a990eec188bf481f08",
    "candidate_sha256": "48b0c8d194e821b8e35028d866dea47b9fb01edb56d176f2ec6afb6848927063",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-tutorial.tutorial-06",
    "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Here.",
    "ja_accepted": "はい、います。",
    "source_pointer": "/scenes/3/questions/5/spoken_response/text",
    "audio_sha256": "e696f086e573c6c652de6dc8ebf9e9f77e7171f0ba455a07b3f28845952a9b13",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-tutorial-subtitle-review-v1.json",
    "review_sha256": "a3360eb48faf4ccb7f6a4d93a9a2d3c1c83c442cdff902a990eec188bf481f08",
    "candidate_sha256": "48b0c8d194e821b8e35028d866dea47b9fb01edb56d176f2ec6afb6848927063",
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
    "question_id": "au-tutorial.tutorial-01",
    "source_version": null,
    "review_version_sha256": "c7fc1c34784fd34d370191cde867b37156549161f93f1269c30ca6c3c5aa4eaa",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-tutorial-realistic-v1-review.json",
    "original_sha256": "40e57e89305d204bedc8c8fb1f86f730e2fc67fb3697f3b945dd2e9cba7a9f21",
    "page": "au-tutorial-realistic-2026-12-04",
    "page_data_sha256": "9a69549d36ef4f36d8d62bed3563ef939c6f4b846d5e78b09d3ac2c6230e67c4",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-tutorial.tutorial-02",
    "source_version": null,
    "review_version_sha256": "c43a1866e6f0637e5f24ce25dadbb4a295cd13ff54e578fec47904f3329e6fa1",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-tutorial-realistic-v1-review.json",
    "original_sha256": "40e57e89305d204bedc8c8fb1f86f730e2fc67fb3697f3b945dd2e9cba7a9f21",
    "page": "au-tutorial-realistic-2026-12-04",
    "page_data_sha256": "9a69549d36ef4f36d8d62bed3563ef939c6f4b846d5e78b09d3ac2c6230e67c4",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-tutorial.tutorial-03",
    "source_version": null,
    "review_version_sha256": "76b9b9c4e4a8b4c40699158440c9cd0acb9c1f4400cf9974d98495fc417f8502",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-tutorial-realistic-v1-review.json",
    "original_sha256": "40e57e89305d204bedc8c8fb1f86f730e2fc67fb3697f3b945dd2e9cba7a9f21",
    "page": "au-tutorial-realistic-2026-12-04",
    "page_data_sha256": "9a69549d36ef4f36d8d62bed3563ef939c6f4b846d5e78b09d3ac2c6230e67c4",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-tutorial.tutorial-04",
    "source_version": null,
    "review_version_sha256": "590d285916928d8c6b8876482aefb046e9962ca4b7f81abb4d1d8115cae3330c",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-tutorial-realistic-v1-review.json",
    "original_sha256": "40e57e89305d204bedc8c8fb1f86f730e2fc67fb3697f3b945dd2e9cba7a9f21",
    "page": "au-tutorial-realistic-2026-12-04",
    "page_data_sha256": "9a69549d36ef4f36d8d62bed3563ef939c6f4b846d5e78b09d3ac2c6230e67c4",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-tutorial.tutorial-05",
    "source_version": null,
    "review_version_sha256": "e62bd194e5828979db670db1702bdc0163d63625c7b4de5bd7a5d47133015a27",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-tutorial-realistic-v1-review.json",
    "original_sha256": "40e57e89305d204bedc8c8fb1f86f730e2fc67fb3697f3b945dd2e9cba7a9f21",
    "page": "au-tutorial-realistic-2026-12-04",
    "page_data_sha256": "9a69549d36ef4f36d8d62bed3563ef939c6f4b846d5e78b09d3ac2c6230e67c4",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-tutorial.tutorial-06",
    "source_version": null,
    "review_version_sha256": "7c7630a84e129abe7e05eb3bb6becb18d4c792027a59f15ef08f05478cfa5940",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-tutorial-realistic-v1-review.json",
    "original_sha256": "40e57e89305d204bedc8c8fb1f86f730e2fc67fb3697f3b945dd2e9cba7a9f21",
    "page": "au-tutorial-realistic-2026-12-04",
    "page_data_sha256": "9a69549d36ef4f36d8d62bed3563ef939c6f4b846d5e78b09d3ac2c6230e67c4",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  }
]
```
