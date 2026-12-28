# 區役所轉入登記 — ward-office-move-in

**校準整合基底，非執行資料。** 來源 `DO-NOT-SHIP-calibration-integrated-v2.json` SHA `b82c894368c07834cfcc3f2aeccefeb2660bed8579405c1a3b1b7cd1f4666c6a`；舊題前、較新視覺及使用者決定須逐題比對，不能由此反向覆蓋。包含內部前提和答案，時序、音畫、權利、圖鑑及原生 App 待核；既有免重聽保留原範圍。

```json
{
  "scene_id": "ward-office-move-in",
  "title": "區役所轉入登記",
  "destination": "日本",
  "location": "東京新宿區",
  "learning_language": "ja-JP",
  "explanation_languages": [
    "zh-Hant",
    "zh-Hans",
    "en"
  ],
  "primary_audience": "留學生",
  "additional_audiences": [
    "打工度假"
  ],
  "access": "free",
  "user_role": "辦手續者",
  "speaker_or_device": "區役所窗口",
  "premise_internal": "免費，加標打工度假。東京新宿區，新入國中長期在留者本人獨居、已拿到在留卡、帶有旅券、已確定新住址；虛構姓名及住址，無雇主保險。共同題前不得顯示其剛遷入或辦理登記的目的，以免洩漏 move-01 答案；到 move-04 顯示本人獨居及為戶長的必要條件。目標：聽懂窗口轉入流程。新宿區及個別狀況可能不同；境外轉入赴區役所指定窗口。窗口是虛構對話，國保與個人編號卡須由適用窗口確認，不能表示加入國保是自由選擇或卡必須已持有。"
}
```
## ward-office-move-in.move-01

```json
{
  "question_id_candidate": "ward-office-move-in.move-01",
  "legacy_short_id": "move-01",
  "speaker": "區役所窗口",
  "situation_internal": "確認來辦轉入",
  "understanding_and_response_internal_zh_hant": "転入の届け出です。｜來辦轉入登記。",
  "explanation_after_zh_hans": "来办理迁入登记。",
  "explanation_after_en_for_ja": "You are here to register your move into the ward.",
  "learner_facing": {
    "zh-Hant": {
      "before": "你在區役所窗口。聽窗口人員說話，選擇要辦理的事。",
      "choices": [
        {
          "id": "a",
          "text": "辦轉入登記"
        },
        {
          "id": "b",
          "text": "辦護照"
        },
        {
          "id": "c",
          "text": "買車票"
        }
      ],
      "after_feedback": "你要辦理轉入登記。回應：転入の届け出です。"
    },
    "zh-Hans": {
      "before": "你在区政府窗口。听窗口人员说话，选择要办理的事。",
      "prompt": "听窗口人员说话，选择你要办理的事。",
      "choices": [
        {
          "id": "a",
          "text": "办理迁入登记"
        },
        {
          "id": "b",
          "text": "办护照"
        },
        {
          "id": "c",
          "text": "买车票"
        }
      ],
      "after_feedback": "办理迁入登记。回应：転入の届け出です。"
    },
    "en": {
      "before": "You are at the ward office counter. Listen to the clerk and choose the procedure.",
      "prompt": "Listen and choose the procedure.",
      "choices": [
        {
          "id": "a",
          "text": "Register your move"
        },
        {
          "id": "b",
          "text": "Apply for a passport"
        },
        {
          "id": "c",
          "text": "Buy a train ticket"
        }
      ],
      "after_feedback": "You are registering your move. Response: 転入の届け出です。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "顯示「転入の届け出です。」",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "ward-office-move-in.move-01.p1",
      "mode": "audio",
      "text": "転入のお手続きですか。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/move-01-p1.mp3",
        "sha256": "2c9fa4b5458cfbe8fa575e565185afd8e5e428fcb68e6d93888db3b79f2d1e2a"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "ward-office-move-in.move-01.p2",
      "mode": "audio",
      "text": "新宿区への転入届ですか。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/move-01-p2.mp3",
        "sha256": "104b5d579d7291223c44bf918b2fc69ba8a9a54f8bd27384a09591dbfceb4763"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "ward-office-move-in.move-01.p3",
      "mode": "audio",
      "text": "転入の届け出でよろしいですか。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "final-mix-v1/mix/move-01-p3.mp3",
        "sha256": "66bcff8fd3442bd48529286fa43e70481ec540e2b8cfbf68a35ad26098131d84"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "転入の届け出です。",
    "audio": {
      "path": "assets/audio-v3/move-01-reply.mp3",
      "sha256": "cad75c42d2e2c37d01777fc7bcb209e9c812c44ab5614b9bfbff3f2e066b581d"
    },
    "voice": "ja-JP-Chirp3-HD-Orus",
    "language": "ja-JP"
  },
  "screen_feedback": [],
  "atlas": {
    "direction": "zh-ja",
    "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
    "status": "no_suitable_confirmed_id_dependency_or_empty_decision_required",
    "recommended": [],
    "conditional": [],
    "not_equivalent": [
      "residence-certificate"
    ],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [
      "転入届"
    ],
    "condition": "",
    "reviewed_judgement": "**確切詞頭缺口（限快照）／需確認**：`転入届`",
    "reviewed_rationale": "日文快照無主詞完全等於 `転入届`；`residence-certificate`（住民票の写し）是住民票謄本，不是轉入申報，不可替代。是否作圖鑑相依由主圖鑑查重決定。",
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
## ward-office-move-in.move-02

```json
{
  "question_id_candidate": "ward-office-move-in.move-02",
  "legacy_short_id": "move-02",
  "speaker": "區役所窗口",
  "situation_internal": "出示在留卡",
  "understanding_and_response_internal_zh_hant": "こちらです。並遞卡｜提示在留卡。",
  "explanation_after_zh_hans": "出示在留卡。",
  "explanation_after_en_for_ja": "Show your residence card.",
  "learner_facing": {
    "zh-Hant": {
      "before": "在留卡及旅券放在桌上",
      "choices": [
        {
          "id": "a",
          "text": "出示在留卡"
        },
        {
          "id": "b",
          "text": "交學生證"
        },
        {
          "id": "c",
          "text": "出示車票"
        }
      ],
      "after_feedback": "請出示在留卡。回應：こちらです。"
    },
    "zh-Hans": {
      "before": "在留卡和护照放在桌上。",
      "prompt": "听对方要求，选择要出示的证件。",
      "choices": [
        {
          "id": "a",
          "text": "出示在留卡"
        },
        {
          "id": "b",
          "text": "交学生证"
        },
        {
          "id": "c",
          "text": "出示车票"
        }
      ],
      "after_feedback": "出示在留卡。回应：こちらです。"
    },
    "en": {
      "before": "Your residence card and passport are on the desk.",
      "prompt": "Listen and choose which document to show.",
      "choices": [
        {
          "id": "a",
          "text": "Show your residence card"
        },
        {
          "id": "b",
          "text": "Hand over your student card"
        },
        {
          "id": "c",
          "text": "Show a train ticket"
        }
      ],
      "after_feedback": "Show your residence card. Response: こちらです。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "卡片示意遞出；「こちらです。」",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "ward-office-move-in.move-02.p1",
      "mode": "audio",
      "text": "在留カードを見せてください。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "move-02-reading-revision/move-02-p1-kana-dry.mp3",
        "sha256": "40683311305ae738789761f7b2c023b12b0563b54ed7e215f9c7be6faca65abf"
      },
      "audio_status": "user_accepted_move02_reading"
    },
    {
      "id": "ward-office-move-in.move-02.p2",
      "mode": "audio",
      "text": "在留カードをお願いします。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "move-02-reading-revision/move-02-p2-kana-dry.mp3",
        "sha256": "4e43dae38311115e94ab288189f48ec6e6ef828c350d1dbb32d277b05952d0b8"
      },
      "audio_status": "user_accepted_move02_reading"
    },
    {
      "id": "ward-office-move-in.move-02.p3",
      "mode": "audio",
      "text": "在留カードをお預かりできますか。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "final-mix-v1/mix/move-02-p3.mp3",
        "sha256": "83df02e3485ebfb8316b0bf53988ed1590f96c31e347cfd74a2ca68b1a3a381c"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "こちらです。",
    "audio": {
      "path": "assets/audio-v3/move-02-reply.mp3",
      "sha256": "e97e3183ad3313f8d1db0f104f807af3ed14f3b2aeda61448ab8aa3984aecfa7"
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
        "id": "residence-card",
        "target_word": "在留カード",
        "kind_or_condition": "direct"
      }
    ],
    "conditional": [],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [],
    "condition": "",
    "reviewed_judgement": "**可建議連結**：`residence-card`",
    "reviewed_rationale": "`在留カード` 與題目所請出示的證件直接一致；本次只核詞頭及方向，未查遠端卡圖或產品權益。",
    "previous_v5_candidate_ids": [
      "residence-card"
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
## ward-office-move-in.move-03

```json
{
  "question_id_candidate": "ward-office-move-in.move-03",
  "legacy_short_id": "move-03",
  "speaker": "區役所窗口",
  "situation_internal": "新住址填表",
  "understanding_and_response_internal_zh_hant": "記入虛構住址｜填新住址。",
  "explanation_after_zh_hans": "在表格填写新住址。",
  "explanation_after_en_for_ja": "Write your new address on the form.",
  "learner_facing": {
    "zh-Hant": {
      "before": "桌上空白住址欄、虛構地址提示",
      "choices": [
        {
          "id": "a",
          "text": "填寫新住址"
        },
        {
          "id": "b",
          "text": "填學校成績"
        },
        {
          "id": "c",
          "text": "選付款方式"
        }
      ],
      "after_feedback": "請填寫新住址。"
    },
    "zh-Hans": {
      "before": "表格上有空白住址栏，画面显示虚构地址。",
      "prompt": "听指示，选择要填写的内容。",
      "choices": [
        {
          "id": "a",
          "text": "填写新住址"
        },
        {
          "id": "b",
          "text": "填写学校成绩"
        },
        {
          "id": "c",
          "text": "选择付款方式"
        }
      ],
      "after_feedback": "在示意表格填写新住址，不会提交资料。"
    },
    "en": {
      "before": "An address field and a fictional address are shown.",
      "prompt": "Listen and choose what to enter.",
      "choices": [
        {
          "id": "a",
          "text": "Write your new address"
        },
        {
          "id": "b",
          "text": "Enter your grades"
        },
        {
          "id": "c",
          "text": "Choose a payment method"
        }
      ],
      "after_feedback": "Fill in the fictional address; no information is submitted."
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "模擬填入虛構地址；無資料提交",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "ward-office-move-in.move-03.p1",
      "mode": "audio",
      "text": "新しい住所をこちらに書いてください。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/move-03-p1.mp3",
        "sha256": "83b99ca58da05b0cb9a551764d3fe4d9ef528d2865d3ed22cf884cc192075465"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "ward-office-move-in.move-03.p2",
      "mode": "audio",
      "text": "こちらに新住所をご記入ください。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/move-03-p2.mp3",
        "sha256": "332794798a7cf2e97a35827ad14e779d5c219cdb3da405a57c1da8b2c45ccef1"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "ward-office-move-in.move-03.p3",
      "mode": "audio",
      "text": "新しいご住所をここにお願いします。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "final-mix-v1/mix/move-03-p3.mp3",
        "sha256": "65f7c0a9f00ad83841954f837c321dd35a3617be1aac9369a7465cea430e08bd"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": null,
  "screen_feedback": [],
  "atlas": {
    "direction": "zh-ja",
    "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
    "status": "no_suitable_confirmed_id_dependency_or_empty_decision_required",
    "recommended": [],
    "conditional": [],
    "not_equivalent": [
      "residence-certificate",
      "bank-transfer-form"
    ],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [
      "住所"
    ],
    "condition": "",
    "reviewed_judgement": "**確切詞頭缺口（限快照）／需確認**：`住所`",
    "reviewed_rationale": "快照無完全相等的 `住所` 主詞；`residence-certificate`、`bank-transfer-form` 不是所填新住址或本題表單。",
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
## ward-office-move-in.move-04

```json
{
  "question_id_candidate": "ward-office-move-in.move-04",
  "legacy_short_id": "move-04",
  "speaker": "區役所窗口",
  "situation_internal": "此例獨居且為戶長，畫面明示，確認戶長",
  "understanding_and_response_internal_zh_hant": "私が世帯主です。｜確認戶長，不假設所有獨居者情況都相同。",
  "explanation_after_zh_hans": "确认本人是否为户主。",
  "explanation_after_en_for_ja": "Confirm whether you are the head of the household.",
  "learner_facing": {
    "zh-Hant": {
      "before": "你獨居，已知自己是戶長",
      "choices": [
        {
          "id": "a",
          "text": "回答自己是戶長"
        },
        {
          "id": "b",
          "text": "說戶長是同住室友"
        },
        {
          "id": "c",
          "text": "說不知道"
        }
      ],
      "after_feedback": "此例中，你是戶長。回應：私が世帯主です。"
    },
    "zh-Hans": {
      "before": "你独居，且已知自己是户主。",
      "prompt": "听问题，选择符合情境的回答。",
      "choices": [
        {
          "id": "a",
          "text": "回答自己是户主"
        },
        {
          "id": "b",
          "text": "说户主是同住室友"
        },
        {
          "id": "c",
          "text": "说不知道"
        }
      ],
      "after_feedback": "回答自己是户主：私が世帯主です。"
    },
    "en": {
      "before": "You live alone and know you are the head of household.",
      "prompt": "Listen and choose the answer that matches the situation.",
      "choices": [
        {
          "id": "a",
          "text": "Say you are the head of household"
        },
        {
          "id": "b",
          "text": "Say your housemate is"
        },
        {
          "id": "c",
          "text": "Say you don't know"
        }
      ],
      "after_feedback": "Say you are the head of household: 私が世帯主です。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "「私が世帯主です。」",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "ward-office-move-in.move-04.p1",
      "mode": "audio",
      "text": "世帯主はご本人ですか。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/move-04-p1.mp3",
        "sha256": "3b293dde61ebb0f5cf0d09953c5c20e166f5497a90757648a5ba6a116d1766e3"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "ward-office-move-in.move-04.p2",
      "mode": "audio",
      "text": "世帯主はあなたご自身ですか。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/move-04-p2.mp3",
        "sha256": "2f9fc9ef2ed9ba28e0b3f9a210859c2656a885d953517c4de192d3767b19e47c"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "ward-office-move-in.move-04.p3",
      "mode": "audio",
      "text": "ご本人が世帯主でよろしいですか。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "final-mix-v1/mix/move-04-p3.mp3",
        "sha256": "5fa7068a49c72c0f6f25cd12ef85f02a876c4fb7cd8a51ddb6312abeac79762f"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "私が世帯主です。",
    "audio": {
      "path": "assets/audio-v3/move-04-reply.mp3",
      "sha256": "d845f306358af771e76b1ed308695e684cf8598e2169429263e79cc7d6f1c4f2"
    },
    "voice": "ja-JP-Chirp3-HD-Orus",
    "language": "ja-JP"
  },
  "screen_feedback": [],
  "atlas": {
    "direction": "zh-ja",
    "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
    "status": "no_suitable_confirmed_id_dependency_or_empty_decision_required",
    "recommended": [],
    "conditional": [],
    "not_equivalent": [
      "residence-certificate"
    ],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [
      "世帯主"
    ],
    "condition": "",
    "reviewed_judgement": "**確切詞頭缺口（限快照）／需確認**：`世帯主`",
    "reviewed_rationale": "無完全相等主詞；人是否為戶長是設定中的身分，不能拿 `residence-certificate` 冒充。",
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
## ward-office-move-in.move-05

```json
{
  "question_id_candidate": "ward-office-move-in.move-05",
  "legacy_short_id": "move-05",
  "speaker": "區役所窗口",
  "situation_internal": "無雇主保險，轉介國保窗口",
  "understanding_and_response_internal_zh_hant": "あちらですね。｜到指定窗口辦國保；此例國保資格由窗口確認，不代表已加入。新宿本廳舍現列 4 樓 8 號，當天安排請確認。",
  "explanation_after_zh_hans": "窗口人员请你到指定窗口办理国民健康保险手续；这不表示你已加入，资格由窗口确认。新宿区本厅舍公开资料列国保资格係在 4 楼 8 号；位置与办理方式请当天确认。",
  "explanation_after_en_for_ja": "The clerk directs you to the indicated National Health Insurance counter. This does not mean you have enrolled; the counter checks eligibility. Shinjuku’s published information lists its main-office NHI eligibility section at counter 8 on the fourth floor; confirm the location and procedure on the day.",
  "learner_facing": {
    "zh-Hant": {
      "before": "無雇主保險；窗口人員準備說明下一步。",
      "choices": [
        {
          "id": "a",
          "text": "前往指定的國保窗口"
        },
        {
          "id": "b",
          "text": "到售票機"
        },
        {
          "id": "c",
          "text": "離開不理會"
        }
      ],
      "after_feedback": "請到指定窗口辦理國民健康保險；資格由窗口確認。回應：あちらですね。"
    },
    "zh-Hans": {
      "before": "你没有雇主保险；窗口人员准备说明下一步。",
      "prompt": "听指示，选择下一步。",
      "choices": [
        {
          "id": "a",
          "text": "前往指定的国保窗口"
        },
        {
          "id": "b",
          "text": "到售票机"
        },
        {
          "id": "c",
          "text": "离开不理会"
        }
      ],
      "after_feedback": "前往指定窗口询问国保；这不表示已经加入。回应：あちらですね。"
    },
    "en": {
      "before": "You have no employer-provided insurance; the clerk is about to explain the next step.",
      "prompt": "Listen and choose what to do next.",
      "choices": [
        {
          "id": "a",
          "text": "Go to the indicated National Health Insurance counter"
        },
        {
          "id": "b",
          "text": "Go to a ticket machine"
        },
        {
          "id": "c",
          "text": "Leave without responding"
        }
      ],
      "after_feedback": "Go to the indicated counter about National Health Insurance; this does not enrol you. Response: あちらですね。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "顯示「あちらですね。」並標示指定窗口；不表示已加入",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "ward-office-move-in.move-05.p1",
      "mode": "audio",
      "text": "国民健康保険のお手続きは、あちらの窓口でお願いします。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/move-05-p1.mp3",
        "sha256": "07ece92a773a0fcfa62cd932e1da9b3d712a5982779f17d13c323c49a2bd56e0"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "ward-office-move-in.move-05.p2",
      "mode": "audio",
      "text": "国保の手続きは、あちらの窓口へどうぞ。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/move-05-p2.mp3",
        "sha256": "7830f328e0c32c4c34e4702d3563aafca51165ee3bfcc9a9bc04d7dc3389c66d"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "ward-office-move-in.move-05.p3",
      "mode": "audio",
      "text": "国民健康保険については、あちらでお手続きください。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "final-mix-v1/mix/move-05-p3.mp3",
        "sha256": "5407950c2bb62a77cefcb244f480f8385ba806d6c6c09f5f70378d453b6b618f"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "あちらですね。",
    "audio": {
      "path": "assets/audio-v3/move-05-reply.mp3",
      "sha256": "310f137b100097e45afbbff0a0a3112b3467fd813cbf43df3ab478c9d9160c88"
    },
    "voice": "ja-JP-Chirp3-HD-Orus",
    "language": "ja-JP"
  },
  "screen_feedback": [],
  "atlas": {
    "direction": "zh-ja",
    "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
    "status": "no_suitable_confirmed_id_dependency_or_empty_decision_required",
    "recommended": [],
    "conditional": [],
    "not_equivalent": [
      "health-insurance-eligibility-certificate"
    ],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [
      "国民健康保険"
    ],
    "condition": "",
    "reviewed_judgement": "**確切詞頭缺口（限快照）／不宜連結**：`国民健康保険`",
    "reviewed_rationale": "此精確主詞不在快照；`health-insurance-eligibility-certificate` 是資格確認書，不等於國保或加入程序。",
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
## ward-office-move-in.move-06

```json
{
  "question_id_candidate": "ward-office-move-in.move-06",
  "legacy_short_id": "move-06",
  "speaker": "區役所窗口",
  "situation_internal": "個人編號卡尚未申請，詢問意向",
  "understanding_and_response_internal_zh_hant": "お願いします。｜要聽申請說明，並非直接領卡；新宿區可向戶籍住民課或特別出張所取得手寫申請書。",
  "explanation_after_zh_hans": "你请对方说明如何申请，并非要求当场领卡。以新宿区为例，可向户籍住民课或特别出张所取得手写用申请书；具体文件及服务时间请向区政府确认。",
  "explanation_after_en_for_ja": "You ask for application information, not the card immediately. In Shinjuku, a handwritten application form can be obtained from the Resident Registration Division or a special branch office; check required documents and support hours with the ward office.",
  "learner_facing": {
    "zh-Hant": {
      "before": "本例尚未申請卡，想了解申請",
      "choices": [
        {
          "id": "a",
          "text": "請對方說明申請"
        },
        {
          "id": "b",
          "text": "要求立即領卡"
        },
        {
          "id": "c",
          "text": "取消轉入"
        }
      ],
      "after_feedback": "你要聽個人編號卡申請說明。回應：お願いします。"
    },
    "zh-Hans": {
      "before": "本例尚未申请个人编号卡，你想了解申请。",
      "prompt": "听问题，选择你的回应。",
      "choices": [
        {
          "id": "a",
          "text": "请对方说明申请"
        },
        {
          "id": "b",
          "text": "要求立即领卡"
        },
        {
          "id": "c",
          "text": "取消迁入登记"
        }
      ],
      "after_feedback": "请对方说明申请，并非要求当场领卡。回应：お願いします。"
    },
    "en": {
      "before": "You have not applied for a My Number card and want to learn how.",
      "prompt": "Listen and choose your response.",
      "choices": [
        {
          "id": "a",
          "text": "Ask for application information"
        },
        {
          "id": "b",
          "text": "Demand the card immediately"
        },
        {
          "id": "c",
          "text": "Cancel the move registration"
        }
      ],
      "after_feedback": "Ask for application information; you are not asking to receive a card immediately. Response: お願いします。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "「お願いします。」",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "ward-office-move-in.move-06.p1",
      "mode": "audio",
      "text": "マイナンバーカードの申請について説明をお聞きになりますか。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/move-06-p1.mp3",
        "sha256": "a5b1f94cced2cbcf53b37dd722727a9f1ce7ccfc798412f9c281303b97a9a8fd"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "ward-office-move-in.move-06.p2",
      "mode": "audio",
      "text": "マイナンバーカードの申請方法をご案内しましょうか。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/move-06-p2.mp3",
        "sha256": "779ad9fcd60f53e44a7a6bfc38f52d95e61e989dcab51d772e3a21ba6529bf00"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "ward-office-move-in.move-06.p3",
      "mode": "audio",
      "text": "マイナンバーカードの申請の説明は必要ですか。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "final-mix-v1/mix/move-06-p3.mp3",
        "sha256": "eee049e7385ab74e2c854b57231947cf18269f06f9513c747076da6333fd921b"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "お願いします。",
    "audio": {
      "path": "assets/audio-v3/move-06-reply.mp3",
      "sha256": "2becfc8542e66d80edcb587710633f98982c673001db9a490bebf52cccc14ca1"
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
        "id": "my-number-card",
        "target_word": "マイナンバーカード",
        "kind_or_condition": "direct"
      }
    ],
    "conditional": [],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [],
    "condition": "卡片不是申請書；不得暗示當場領卡。",
    "reviewed_judgement": "**可建議連結**：`my-number-card`",
    "reviewed_rationale": "`マイナンバーカード` 是題目討論的申請對象；卡片不等於申請書，答後仍須保留「非當場領卡」的制度前提。",
    "previous_v5_candidate_ids": [
      "my-number-card"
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

## 日本實景：同版題級使用者收件

下列依原始使用者匯出、固定來源頁 data 與 manifest 對齊題目 ID、版本及 source_version，逐筆保留原文字、媒體引用及資產 SHA；收件 SHA `d759898e308be41baaa252de76a6791063d60acc6cb76dd400c6d004c0742083`。此為當時題級可採用，不推定每種語言或音段逐一審查、已複製圖片、UI 或正式整合。答後材料不得提前顯示；如上方另有較新已採用版本，以較新具體決定為準，不能用此歷史實景覆蓋。各場後續候選／決定仍需逐一核對。

```json
[
  {
    "decision": {
      "review_file": "tuji-jp-ward-realistic-v3-review.json",
      "review_sha256": "1295bbd3bafc52f40efa287b2f19369e398ec6fda2d72b2e422ff3c6d17331f6",
      "manifest": "docs/content/scenes-three-audiences/jp-ward-realistic-v3-2026-12-04/manifest.json",
      "manifest_sha256": "242989dd89d84df04da03b57a70eda021dfa7e54b96edd9d9823873e47e1e46e",
      "question_id": "ward-office-move-in.move-01",
      "version_sha256": "e161fb3e62502a281b1bd4b586e580c2bf4982cb38d2aadcad8f4a1ca4faee12",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "ward-office-move-in.move-01",
      "short_id": "move-01",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "languages": {
        "zh-Hant": {
          "before": "你在區役所窗口。聽窗口人員說話，選擇要辦理的事。",
          "choices": [
            {
              "id": "a",
              "text": "辦轉入登記"
            },
            {
              "id": "b",
              "text": "辦護照"
            },
            {
              "id": "c",
              "text": "買車票"
            }
          ],
          "after_feedback": "你要辦理轉入登記。回應：転入の届け出です。"
        },
        "zh-Hans": {
          "before": "你在区政府窗口。听窗口人员说话，选择要办理的事。",
          "prompt": "听窗口人员说话，选择你要办理的事。",
          "choices": [
            {
              "id": "a",
              "text": "办理迁入登记"
            },
            {
              "id": "b",
              "text": "办护照"
            },
            {
              "id": "c",
              "text": "买车票"
            }
          ],
          "after_feedback": "办理迁入登记。回应：転入の届け出です。"
        },
        "en": {
          "before": "You are at the ward office counter. Listen to the clerk and choose the procedure.",
          "prompt": "Listen and choose the procedure.",
          "choices": [
            {
              "id": "a",
              "text": "Register your move"
            },
            {
              "id": "b",
              "text": "Apply for a passport"
            },
            {
              "id": "c",
              "text": "Buy a train ticket"
            }
          ],
          "after_feedback": "You are registering your move. Response: 転入の届け出です。"
        }
      },
      "audio": [
        {
          "text": "転入のお手続きですか。",
          "path": "assets/audio-v3/move-01-p1.mp3",
          "sha256": "2c9fa4b5458cfbe8fa575e565185afd8e5e428fcb68e6d93888db3b79f2d1e2a",
          "status": "reviewed_draft_candidate"
        },
        {
          "text": "新宿区への転入届ですか。",
          "path": "assets/audio-v3/move-01-p2.mp3",
          "sha256": "104b5d579d7291223c44bf918b2fc69ba8a9a54f8bd27384a09591dbfceb4763",
          "status": "reviewed_draft_candidate"
        },
        {
          "text": "転入の届け出でよろしいですか。",
          "path": "final-mix-v1/mix/move-01-p3.mp3",
          "sha256": "66bcff8fd3442bd48529286fa43e70481ec540e2b8cfbf68a35ad26098131d84",
          "status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
        },
        {
          "text": "転入の届け出です。",
          "path": "assets/audio-v3/move-01-reply.mp3",
          "sha256": "cad75c42d2e2c37d01777fc7bcb209e9c812c44ab5614b9bfbff3f2e066b581d",
          "status": "response"
        }
      ],
      "version_sha256": "e161fb3e62502a281b1bd4b586e580c2bf4982cb38d2aadcad8f4a1ca4faee12"
    },
    "data_sha256": "9f7ed3338951a0bb50ac4b67657c0a2d4dc732428491228477c3c6498aee5f09",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "077ad3019dc8bb9479f8bb55b448f625af124efc2e5345fbb735864281dd0ca5",
      "index.html": "5fe4ad9defd28192db7af6e8f17d496429138a276dcca62eb00d52817df97e5a",
      "app.js": "d411572eab5f91cc155d3132f8f6d95a07e6a7e8131aa7f1888ee0ab4bd7894e",
      "data.json": "9f7ed3338951a0bb50ac4b67657c0a2d4dc732428491228477c3c6498aee5f09"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-ward-realistic-v3-review.json",
      "review_sha256": "1295bbd3bafc52f40efa287b2f19369e398ec6fda2d72b2e422ff3c6d17331f6",
      "manifest": "docs/content/scenes-three-audiences/jp-ward-realistic-v3-2026-12-04/manifest.json",
      "manifest_sha256": "242989dd89d84df04da03b57a70eda021dfa7e54b96edd9d9823873e47e1e46e",
      "question_id": "ward-office-move-in.move-02",
      "version_sha256": "5700164bc88a806eab11241609ff9c6c29093e89057c5229878ae336d1883328",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "ward-office-move-in.move-02",
      "short_id": "move-02",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "languages": {
        "zh-Hant": {
          "before": "你在區役所窗口，桌上有文件。",
          "choices": [
            {
              "id": "a",
              "text": "出示在留卡"
            },
            {
              "id": "b",
              "text": "交學生證"
            },
            {
              "id": "c",
              "text": "出示車票"
            }
          ],
          "after_feedback": "請出示在留卡。回應：こちらです。",
          "after_example": "在留卡及旅券放在桌上"
        },
        "zh-Hans": {
          "before": "你在区政府窗口，桌上有文件。",
          "prompt": "听对方要求，选择要出示的证件。",
          "choices": [
            {
              "id": "a",
              "text": "出示在留卡"
            },
            {
              "id": "b",
              "text": "交学生证"
            },
            {
              "id": "c",
              "text": "出示车票"
            }
          ],
          "after_feedback": "出示在留卡。回应：こちらです。",
          "after_example": "在留卡和护照放在桌上。"
        },
        "en": {
          "before": "You are at a ward office counter with documents on the desk.",
          "prompt": "Listen and choose which document to show.",
          "choices": [
            {
              "id": "a",
              "text": "Show your residence card"
            },
            {
              "id": "b",
              "text": "Hand over your student card"
            },
            {
              "id": "c",
              "text": "Show a train ticket"
            }
          ],
          "after_feedback": "Show your residence card. Response: こちらです。",
          "after_example": "Your residence card and passport are on the desk."
        }
      },
      "audio": [
        {
          "text": "在留カードを見せてください。",
          "path": "move-02-reading-revision/move-02-p1-kana-dry.mp3",
          "sha256": "40683311305ae738789761f7b2c023b12b0563b54ed7e215f9c7be6faca65abf",
          "status": "user_accepted_move02_reading"
        },
        {
          "text": "在留カードをお願いします。",
          "path": "move-02-reading-revision/move-02-p2-kana-dry.mp3",
          "sha256": "4e43dae38311115e94ab288189f48ec6e6ef828c350d1dbb32d277b05952d0b8",
          "status": "user_accepted_move02_reading"
        },
        {
          "text": "在留カードをお預かりできますか。",
          "path": "final-mix-v1/mix/move-02-p3.mp3",
          "sha256": "83df02e3485ebfb8316b0bf53988ed1590f96c31e347cfd74a2ca68b1a3a381c",
          "status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
        },
        {
          "text": "こちらです。",
          "path": "assets/audio-v3/move-02-reply.mp3",
          "sha256": "e97e3183ad3313f8d1db0f104f807af3ed14f3b2aeda61448ab8aa3984aecfa7",
          "status": "response"
        }
      ],
      "version_sha256": "5700164bc88a806eab11241609ff9c6c29093e89057c5229878ae336d1883328"
    },
    "data_sha256": "9f7ed3338951a0bb50ac4b67657c0a2d4dc732428491228477c3c6498aee5f09",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "077ad3019dc8bb9479f8bb55b448f625af124efc2e5345fbb735864281dd0ca5",
      "index.html": "5fe4ad9defd28192db7af6e8f17d496429138a276dcca62eb00d52817df97e5a",
      "app.js": "d411572eab5f91cc155d3132f8f6d95a07e6a7e8131aa7f1888ee0ab4bd7894e",
      "data.json": "9f7ed3338951a0bb50ac4b67657c0a2d4dc732428491228477c3c6498aee5f09"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-ward-realistic-v3-review.json",
      "review_sha256": "1295bbd3bafc52f40efa287b2f19369e398ec6fda2d72b2e422ff3c6d17331f6",
      "manifest": "docs/content/scenes-three-audiences/jp-ward-realistic-v3-2026-12-04/manifest.json",
      "manifest_sha256": "242989dd89d84df04da03b57a70eda021dfa7e54b96edd9d9823873e47e1e46e",
      "question_id": "ward-office-move-in.move-03",
      "version_sha256": "bea2048638b9dac26d2a1f2ea9702ca134a5c091e1f04d0062de18eb459ff795",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "ward-office-move-in.move-03",
      "short_id": "move-03",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "languages": {
        "zh-Hant": {
          "before": "窗口檯面有虛構空白表單與筆。",
          "choices": [
            {
              "id": "a",
              "text": "填寫新住址"
            },
            {
              "id": "b",
              "text": "填學校成績"
            },
            {
              "id": "c",
              "text": "選付款方式"
            }
          ],
          "after_feedback": "請填寫新住址。",
          "after_example": "桌上空白住址欄、虛構地址提示虛構地址例：東京都新宿區架空町 1-2-3。"
        },
        "zh-Hans": {
          "before": "窗口台面有虚构空白表单和笔。",
          "prompt": "听指示，选择要填写的内容。",
          "choices": [
            {
              "id": "a",
              "text": "填写新住址"
            },
            {
              "id": "b",
              "text": "填写学校成绩"
            },
            {
              "id": "c",
              "text": "选择付款方式"
            }
          ],
          "after_feedback": "在示意表格填写新住址，不会提交资料。",
          "after_example": "表格上有空白住址栏，画面显示虚构地址。虚构地址例：东京都新宿区架空町 1-2-3。"
        },
        "en": {
          "before": "A fictional blank form and pen are on the counter.",
          "prompt": "Listen and choose what to enter.",
          "choices": [
            {
              "id": "a",
              "text": "Write your new address"
            },
            {
              "id": "b",
              "text": "Enter your grades"
            },
            {
              "id": "c",
              "text": "Choose a payment method"
            }
          ],
          "after_feedback": "Fill in the fictional address; no information is submitted.",
          "after_example": "An address field and a fictional address are shown.Fictional address example: Kakucho 1-2-3, Shinjuku, Tokyo."
        }
      },
      "audio": [
        {
          "text": "新しい住所をこちらに書いてください。",
          "path": "assets/audio-v3/move-03-p1.mp3",
          "sha256": "83b99ca58da05b0cb9a551764d3fe4d9ef528d2865d3ed22cf884cc192075465",
          "status": "reviewed_draft_candidate"
        },
        {
          "text": "こちらに新住所をご記入ください。",
          "path": "assets/audio-v3/move-03-p2.mp3",
          "sha256": "332794798a7cf2e97a35827ad14e779d5c219cdb3da405a57c1da8b2c45ccef1",
          "status": "reviewed_draft_candidate"
        },
        {
          "text": "新しいご住所をここにお願いします。",
          "path": "final-mix-v1/mix/move-03-p3.mp3",
          "sha256": "65f7c0a9f00ad83841954f837c321dd35a3617be1aac9369a7465cea430e08bd",
          "status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
        }
      ],
      "version_sha256": "bea2048638b9dac26d2a1f2ea9702ca134a5c091e1f04d0062de18eb459ff795"
    },
    "data_sha256": "9f7ed3338951a0bb50ac4b67657c0a2d4dc732428491228477c3c6498aee5f09",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "077ad3019dc8bb9479f8bb55b448f625af124efc2e5345fbb735864281dd0ca5",
      "index.html": "5fe4ad9defd28192db7af6e8f17d496429138a276dcca62eb00d52817df97e5a",
      "app.js": "d411572eab5f91cc155d3132f8f6d95a07e6a7e8131aa7f1888ee0ab4bd7894e",
      "data.json": "9f7ed3338951a0bb50ac4b67657c0a2d4dc732428491228477c3c6498aee5f09"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-ward-realistic-v3-review.json",
      "review_sha256": "1295bbd3bafc52f40efa287b2f19369e398ec6fda2d72b2e422ff3c6d17331f6",
      "manifest": "docs/content/scenes-three-audiences/jp-ward-realistic-v3-2026-12-04/manifest.json",
      "manifest_sha256": "242989dd89d84df04da03b57a70eda021dfa7e54b96edd9d9823873e47e1e46e",
      "question_id": "ward-office-move-in.move-04",
      "version_sha256": "4e06e12e709cd8f11a6aba76a39bcbdc6c48cf2b36a87f304886ebabff92d693",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "ward-office-move-in.move-04",
      "short_id": "move-04",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "languages": {
        "zh-Hant": {
          "before": "你獨居，已知自己是戶長",
          "choices": [
            {
              "id": "a",
              "text": "回答自己是戶長"
            },
            {
              "id": "b",
              "text": "說戶長是同住室友"
            },
            {
              "id": "c",
              "text": "說不知道"
            }
          ],
          "after_feedback": "此例中，你是戶長。回應：私が世帯主です。"
        },
        "zh-Hans": {
          "before": "你独居，且已知自己是户主。",
          "prompt": "听问题，选择符合情境的回答。",
          "choices": [
            {
              "id": "a",
              "text": "回答自己是户主"
            },
            {
              "id": "b",
              "text": "说户主是同住室友"
            },
            {
              "id": "c",
              "text": "说不知道"
            }
          ],
          "after_feedback": "回答自己是户主：私が世帯主です。"
        },
        "en": {
          "before": "You live alone and know you are the head of household.",
          "prompt": "Listen and choose the answer that matches the situation.",
          "choices": [
            {
              "id": "a",
              "text": "Say you are the head of household"
            },
            {
              "id": "b",
              "text": "Say your housemate is"
            },
            {
              "id": "c",
              "text": "Say you don't know"
            }
          ],
          "after_feedback": "Say you are the head of household: 私が世帯主です。"
        }
      },
      "audio": [
        {
          "text": "世帯主はご本人ですか。",
          "path": "assets/audio-v3/move-04-p1.mp3",
          "sha256": "3b293dde61ebb0f5cf0d09953c5c20e166f5497a90757648a5ba6a116d1766e3",
          "status": "reviewed_draft_candidate"
        },
        {
          "text": "世帯主はあなたご自身ですか。",
          "path": "assets/audio-v3/move-04-p2.mp3",
          "sha256": "2f9fc9ef2ed9ba28e0b3f9a210859c2656a885d953517c4de192d3767b19e47c",
          "status": "reviewed_draft_candidate"
        },
        {
          "text": "ご本人が世帯主でよろしいですか。",
          "path": "final-mix-v1/mix/move-04-p3.mp3",
          "sha256": "5fa7068a49c72c0f6f25cd12ef85f02a876c4fb7cd8a51ddb6312abeac79762f",
          "status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
        },
        {
          "text": "私が世帯主です。",
          "path": "assets/audio-v3/move-04-reply.mp3",
          "sha256": "d845f306358af771e76b1ed308695e684cf8598e2169429263e79cc7d6f1c4f2",
          "status": "response"
        }
      ],
      "version_sha256": "4e06e12e709cd8f11a6aba76a39bcbdc6c48cf2b36a87f304886ebabff92d693"
    },
    "data_sha256": "9f7ed3338951a0bb50ac4b67657c0a2d4dc732428491228477c3c6498aee5f09",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "077ad3019dc8bb9479f8bb55b448f625af124efc2e5345fbb735864281dd0ca5",
      "index.html": "5fe4ad9defd28192db7af6e8f17d496429138a276dcca62eb00d52817df97e5a",
      "app.js": "d411572eab5f91cc155d3132f8f6d95a07e6a7e8131aa7f1888ee0ab4bd7894e",
      "data.json": "9f7ed3338951a0bb50ac4b67657c0a2d4dc732428491228477c3c6498aee5f09"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-ward-realistic-v3-review.json",
      "review_sha256": "1295bbd3bafc52f40efa287b2f19369e398ec6fda2d72b2e422ff3c6d17331f6",
      "manifest": "docs/content/scenes-three-audiences/jp-ward-realistic-v3-2026-12-04/manifest.json",
      "manifest_sha256": "242989dd89d84df04da03b57a70eda021dfa7e54b96edd9d9823873e47e1e46e",
      "question_id": "ward-office-move-in.move-05",
      "version_sha256": "9b2ff70ee64543643a9022caa6574bb7b44b9536c5be6162c72a1d8c7a53e570",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "ward-office-move-in.move-05",
      "short_id": "move-05",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "languages": {
        "zh-Hant": {
          "before": "無雇主保險；窗口人員準備說明下一步。",
          "choices": [
            {
              "id": "a",
              "text": "前往指定的國保窗口"
            },
            {
              "id": "b",
              "text": "到售票機"
            },
            {
              "id": "c",
              "text": "離開不理會"
            }
          ],
          "after_feedback": "請到指定窗口辦理國民健康保險；資格由窗口確認。回應：あちらですね。"
        },
        "zh-Hans": {
          "before": "你没有雇主保险；窗口人员准备说明下一步。",
          "prompt": "听指示，选择下一步。",
          "choices": [
            {
              "id": "a",
              "text": "前往指定的国保窗口"
            },
            {
              "id": "b",
              "text": "到售票机"
            },
            {
              "id": "c",
              "text": "离开不理会"
            }
          ],
          "after_feedback": "前往指定窗口询问国保；这不表示已经加入。回应：あちらですね。"
        },
        "en": {
          "before": "You have no employer-provided insurance; the clerk is about to explain the next step.",
          "prompt": "Listen and choose what to do next.",
          "choices": [
            {
              "id": "a",
              "text": "Go to the indicated National Health Insurance counter"
            },
            {
              "id": "b",
              "text": "Go to a ticket machine"
            },
            {
              "id": "c",
              "text": "Leave without responding"
            }
          ],
          "after_feedback": "Go to the indicated counter about National Health Insurance; this does not enrol you. Response: あちらですね。"
        }
      },
      "audio": [
        {
          "text": "国民健康保険のお手続きは、あちらの窓口でお願いします。",
          "path": "assets/audio-v3/move-05-p1.mp3",
          "sha256": "07ece92a773a0fcfa62cd932e1da9b3d712a5982779f17d13c323c49a2bd56e0",
          "status": "reviewed_draft_candidate"
        },
        {
          "text": "国保の手続きは、あちらの窓口へどうぞ。",
          "path": "assets/audio-v3/move-05-p2.mp3",
          "sha256": "7830f328e0c32c4c34e4702d3563aafca51165ee3bfcc9a9bc04d7dc3389c66d",
          "status": "reviewed_draft_candidate"
        },
        {
          "text": "国民健康保険については、あちらでお手続きください。",
          "path": "final-mix-v1/mix/move-05-p3.mp3",
          "sha256": "5407950c2bb62a77cefcb244f480f8385ba806d6c6c09f5f70378d453b6b618f",
          "status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
        },
        {
          "text": "あちらですね。",
          "path": "assets/audio-v3/move-05-reply.mp3",
          "sha256": "310f137b100097e45afbbff0a0a3112b3467fd813cbf43df3ab478c9d9160c88",
          "status": "response"
        }
      ],
      "version_sha256": "9b2ff70ee64543643a9022caa6574bb7b44b9536c5be6162c72a1d8c7a53e570"
    },
    "data_sha256": "9f7ed3338951a0bb50ac4b67657c0a2d4dc732428491228477c3c6498aee5f09",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "077ad3019dc8bb9479f8bb55b448f625af124efc2e5345fbb735864281dd0ca5",
      "index.html": "5fe4ad9defd28192db7af6e8f17d496429138a276dcca62eb00d52817df97e5a",
      "app.js": "d411572eab5f91cc155d3132f8f6d95a07e6a7e8131aa7f1888ee0ab4bd7894e",
      "data.json": "9f7ed3338951a0bb50ac4b67657c0a2d4dc732428491228477c3c6498aee5f09"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-ward-realistic-v3-review.json",
      "review_sha256": "1295bbd3bafc52f40efa287b2f19369e398ec6fda2d72b2e422ff3c6d17331f6",
      "manifest": "docs/content/scenes-three-audiences/jp-ward-realistic-v3-2026-12-04/manifest.json",
      "manifest_sha256": "242989dd89d84df04da03b57a70eda021dfa7e54b96edd9d9823873e47e1e46e",
      "question_id": "ward-office-move-in.move-06",
      "version_sha256": "0bbf77636b62d66672e106f812007b3ca9e732774980191c6bbc967db7610a3e",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "ward-office-move-in.move-06",
      "short_id": "move-06",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "languages": {
        "zh-Hant": {
          "before": "本例尚未申請卡，想了解申請",
          "choices": [
            {
              "id": "a",
              "text": "請對方說明申請"
            },
            {
              "id": "b",
              "text": "要求立即領卡"
            },
            {
              "id": "c",
              "text": "取消轉入"
            }
          ],
          "after_feedback": "你要聽個人編號卡申請說明。回應：お願いします。"
        },
        "zh-Hans": {
          "before": "本例尚未申请个人编号卡，你想了解申请。",
          "prompt": "听问题，选择你的回应。",
          "choices": [
            {
              "id": "a",
              "text": "请对方说明申请"
            },
            {
              "id": "b",
              "text": "要求立即领卡"
            },
            {
              "id": "c",
              "text": "取消迁入登记"
            }
          ],
          "after_feedback": "请对方说明申请，并非要求当场领卡。回应：お願いします。"
        },
        "en": {
          "before": "You have not applied for a My Number card and want to learn how.",
          "prompt": "Listen and choose your response.",
          "choices": [
            {
              "id": "a",
              "text": "Ask for application information"
            },
            {
              "id": "b",
              "text": "Demand the card immediately"
            },
            {
              "id": "c",
              "text": "Cancel the move registration"
            }
          ],
          "after_feedback": "Ask for application information; you are not asking to receive a card immediately. Response: お願いします。"
        }
      },
      "audio": [
        {
          "text": "マイナンバーカードの申請について説明をお聞きになりますか。",
          "path": "assets/audio-v3/move-06-p1.mp3",
          "sha256": "a5b1f94cced2cbcf53b37dd722727a9f1ce7ccfc798412f9c281303b97a9a8fd",
          "status": "reviewed_draft_candidate"
        },
        {
          "text": "マイナンバーカードの申請方法をご案内しましょうか。",
          "path": "assets/audio-v3/move-06-p2.mp3",
          "sha256": "779ad9fcd60f53e44a7a6bfc38f52d95e61e989dcab51d772e3a21ba6529bf00",
          "status": "reviewed_draft_candidate"
        },
        {
          "text": "マイナンバーカードの申請の説明は必要ですか。",
          "path": "final-mix-v1/mix/move-06-p3.mp3",
          "sha256": "eee049e7385ab74e2c854b57231947cf18269f06f9513c747076da6333fd921b",
          "status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
        },
        {
          "text": "お願いします。",
          "path": "assets/audio-v3/move-06-reply.mp3",
          "sha256": "2becfc8542e66d80edcb587710633f98982c673001db9a490bebf52cccc14ca1",
          "status": "response"
        }
      ],
      "version_sha256": "0bbf77636b62d66672e106f812007b3ca9e732774980191c6bbc967db7610a3e"
    },
    "data_sha256": "9f7ed3338951a0bb50ac4b67657c0a2d4dc732428491228477c3c6498aee5f09",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "077ad3019dc8bb9479f8bb55b448f625af124efc2e5345fbb735864281dd0ca5",
      "index.html": "5fe4ad9defd28192db7af6e8f17d496429138a276dcca62eb00d52817df97e5a",
      "app.js": "d411572eab5f91cc155d3132f8f6d95a07e6a7e8131aa7f1888ee0ab4bd7894e",
      "data.json": "9f7ed3338951a0bb50ac4b67657c0a2d4dc732428491228477c3c6498aee5f09"
    }
  }
]
```
