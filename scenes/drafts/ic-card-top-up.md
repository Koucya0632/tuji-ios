# IC 卡加值 — ic-card-top-up

**校準整合基底，非執行資料。** 來源 `DO-NOT-SHIP-calibration-integrated-v2.json` SHA `b82c894368c07834cfcc3f2aeccefeb2660bed8579405c1a3b1b7cd1f4666c6a`；舊題前、較新視覺及使用者決定須逐題比對，不能由此反向覆蓋。包含內部前提和答案，時序、音畫、權利、圖鑑及原生 App 待核；既有免重聽保留原範圍。

```json
{
  "scene_id": "ic-card-top-up",
  "title": "IC 卡加值",
  "destination": "日本",
  "location": "JR東日本 Suica 現金加值啟發之虛構機台",
  "learning_language": "ja-JP",
  "explanation_languages": [
    "zh-Hant",
    "zh-Hans",
    "en"
  ],
  "primary_audience": "旅遊",
  "additional_audiences": [
    "留學生",
    "打工度假"
  ],
  "access": "lifetime",
  "user_role": "乘客",
  "speaker_or_device": "螢幕或站務員",
  "premise_internal": "永久會員，加標留學生、打工度假。JR 東日本卡片型 Suica 現金加值啟發的虛構機台；初始餘額 500 円，已插卡，接下來選擇 1,000 円並投入 1,000 円紙鈔；加值後餘額為 1,500 円；無找零。示意畫面不是實際機器介面。每列三版須自行繪製，顯示等義標籤與相同狀態，且只有一個正確動作；畫面題不配朗讀，站務員配三段 TTS。來源 [JR 東日本卡片加值流程](https://www.jreast.co.jp/id/suica/use/chrg/index.html)，2026-11-28 查閱。現實機器先插卡，切勿把本示意當成所有機器的流程。"
}
```
## ic-card-top-up.topup-01

```json
{
  "question_id_candidate": "ic-card-top-up.topup-01",
  "legacy_short_id": "topup-01",
  "speaker": "screen",
  "situation_internal": "卡已插入、選加值",
  "understanding_and_response_internal_zh_hant": "點加值｜開始加值。",
  "explanation_after_zh_hans": "插卡后选择充值。",
  "explanation_after_en_for_ja": "Select top-up after inserting the card.",
  "learner_facing": {
    "zh-Hant": {
      "before": "你想為交通卡加值，卡片已插入機台。請閱讀畫面並選擇操作。",
      "choices": [
        {
          "id": "a",
          "text": "選畫面中的加值鍵"
        },
        {
          "id": "b",
          "text": "選取消"
        },
        {
          "id": "c",
          "text": "選列印履歷"
        }
      ],
      "after_feedback": "請選擇加值。"
    },
    "zh-Hans": {
      "before": "你想为交通卡充值，卡片已插入机器。请阅读屏幕并选择操作。",
      "prompt": "看日文提示并选择下一步。",
      "choices": [
        {
          "id": "a",
          "text": "选择画面中的充值键"
        },
        {
          "id": "b",
          "text": "选择取消"
        },
        {
          "id": "c",
          "text": "选择打印记录"
        }
      ],
      "after_feedback": "已进入金额选择，尚未扣款。"
    },
    "en": {
      "before": "You want to top up your travel card, which is already inserted. Read the screen and choose an action.",
      "prompt": "Read the Japanese prompt and choose the next step.",
      "choices": [
        {
          "id": "a",
          "text": "Select top-up"
        },
        {
          "id": "b",
          "text": "Select cancel"
        },
        {
          "id": "c",
          "text": "Select print history"
        }
      ],
      "after_feedback": "The amount selection opens; nothing has been charged."
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "進入金額選擇；未扣款",
    "rendering_rule": "Screen mockups are static review illustrations, not interactive; build accessible native controls using stable IDs and each variant position mapping; do not duplicate options."
  },
  "variants": [
    {
      "id": "ic-card-top-up.topup-01.p1",
      "mode": "screen",
      "text": "チャージ",
      "image": {
        "path": "screen-assets-v3/topup-01.screen1.svg",
        "sha256": "a0ecc93f56505afaa921a15cc4b4b82dd62bb0edb90af71cdd26a6b9be02993f"
      },
      "screen_position_to_choice_id": {
        "A": "b",
        "B": "a",
        "C": "c"
      },
      "screen_choice_text_by_position": {
        "A": "選取消",
        "B": "選畫面中的加值鍵",
        "C": "選列印履歷"
      },
      "display_correct_position_internal": "B",
      "illustration_language": "zh-Hant UI with target language prompt",
      "screen_interactivity": "static_review_mockup_not_interactive; build accessible native controls and map their stable IDs",
      "screen_text_note": null
    },
    {
      "id": "ic-card-top-up.topup-01.p2",
      "mode": "screen",
      "text": "入金（チャージ）",
      "image": {
        "path": "screen-assets-v3/topup-01.screen2.svg",
        "sha256": "8a46857492ae0bab94023e85d4e2f73aa8284e879ceb53d34593dda13f49c4fd"
      },
      "screen_position_to_choice_id": {
        "A": "c",
        "B": "b",
        "C": "a"
      },
      "screen_choice_text_by_position": {
        "A": "選列印履歷",
        "B": "選取消",
        "C": "選畫面中的加值鍵"
      },
      "display_correct_position_internal": "C",
      "illustration_language": "zh-Hant UI with target language prompt",
      "screen_interactivity": "static_review_mockup_not_interactive; build accessible native controls and map their stable IDs",
      "screen_text_note": null
    },
    {
      "id": "ic-card-top-up.topup-01.p3",
      "mode": "screen",
      "text": "チャージする",
      "image": {
        "path": "screen-assets-v3/topup-01.screen3.svg",
        "sha256": "6b02ba3e91a013812bb12bd6d9df1c470b0bdd515490105dd9fb55da47ce8bb5"
      },
      "screen_position_to_choice_id": {
        "A": "a",
        "B": "b",
        "C": "c"
      },
      "screen_choice_text_by_position": {
        "A": "選畫面中的加值鍵",
        "B": "選取消",
        "C": "選列印履歷"
      },
      "display_correct_position_internal": "A",
      "illustration_language": "zh-Hant UI with target language prompt",
      "screen_interactivity": "static_review_mockup_not_interactive; build accessible native controls and map their stable IDs",
      "screen_text_note": null
    }
  ],
  "spoken_response": null,
  "screen_feedback": [
    {
      "phase": "correct",
      "image": {
        "path": "screen-assets-v3/topup-01.correct.svg",
        "sha256": "06cd3b0a6460aeeb61a6ec92f95ad7d460d181e5e3b4a7118fe17f9efc9d0d7f"
      }
    },
    {
      "phase": "incorrect",
      "image": {
        "path": "screen-assets-v3/topup-01.incorrect.svg",
        "sha256": "03ae678fe06031c9ef3f0b3677784b8fe8d0f6b43ebef414b56d2dbe53f6b11e"
      }
    }
  ],
  "atlas": {
    "direction": "zh-ja",
    "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
    "status": "reviewed_recommendation_not_formal_binding",
    "recommended": [
      {
        "id": "transit-ic-card",
        "target_word": "交通系ICカード",
        "kind_or_condition": "context"
      }
    ],
    "conditional": [],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [],
    "condition": "卡詞不解釋加值操作。",
    "reviewed_judgement": "**可建議連結**：`transit-ic-card`",
    "reviewed_rationale": "日文主詞 `交通系ICカード` 與已插入的卡相符；連的是卡，不是「加值」操作。",
    "previous_v5_candidate_ids": [
      "transit-ic-card"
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
## ic-card-top-up.topup-02

```json
{
  "question_id_candidate": "ic-card-top-up.topup-02",
  "legacy_short_id": "topup-02",
  "speaker": "screen",
  "situation_internal": "選 1,000 円",
  "understanding_and_response_internal_zh_hant": "點 1,000 円｜金額以日圓顯示。",
  "explanation_after_zh_hans": "选择充值一千日元。",
  "explanation_after_en_for_ja": "Select a ¥1,000 top-up.",
  "learner_facing": {
    "zh-Hant": {
      "before": "請為交通卡加值 1,000 円，閱讀畫面並選擇金額。",
      "choices": [
        {
          "id": "a",
          "text": "選 1,000 円"
        },
        {
          "id": "b",
          "text": "選 500 円"
        },
        {
          "id": "c",
          "text": "選 2,000 円"
        }
      ],
      "after_feedback": "請選擇 1,000 円。"
    },
    "zh-Hans": {
      "before": "请为交通卡充值 1,000 日元，阅读屏幕并选择金额。",
      "prompt": "选择 1,000 日元。",
      "choices": [
        {
          "id": "a",
          "text": "选择 1,000 日元"
        },
        {
          "id": "b",
          "text": "选择 500 日元"
        },
        {
          "id": "c",
          "text": "选择 2,000 日元"
        }
      ],
      "after_feedback": "画面提示投入 1,000 日元。"
    },
    "en": {
      "before": "Top up the travel card by ¥1,000. Read the screen and choose an amount.",
      "prompt": "Select ¥1,000.",
      "choices": [
        {
          "id": "a",
          "text": "Select ¥1,000"
        },
        {
          "id": "b",
          "text": "Select ¥500"
        },
        {
          "id": "c",
          "text": "Select ¥2,000"
        }
      ],
      "after_feedback": "The screen asks for ¥1,000."
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "顯示應投入 1,000 円",
    "rendering_rule": "Screen mockups are static review illustrations, not interactive; build accessible native controls using stable IDs and each variant position mapping; do not duplicate options."
  },
  "variants": [
    {
      "id": "ic-card-top-up.topup-02.p1",
      "mode": "screen",
      "text": "1,000円",
      "image": {
        "path": "screen-assets-v3/topup-02.screen1.svg",
        "sha256": "37be2b2f9ed7c85ce3ba2fc0a52ebbb26743163f49dfb9b4c7f497e86fe9b190"
      },
      "screen_position_to_choice_id": {
        "A": "c",
        "B": "b",
        "C": "a"
      },
      "screen_choice_text_by_position": {
        "A": "選 2,000 円",
        "B": "選 500 円",
        "C": "選 1,000 円"
      },
      "display_correct_position_internal": "C",
      "illustration_language": "zh-Hant UI with target language prompt",
      "screen_interactivity": "static_review_mockup_not_interactive; build accessible native controls and map their stable IDs",
      "screen_text_note": null
    },
    {
      "id": "ic-card-top-up.topup-02.p2",
      "mode": "screen",
      "text": "￥1,000",
      "image": {
        "path": "screen-assets-v3/topup-02.screen2.svg",
        "sha256": "2c926b3052e5a2753d26dd7114974aeb3db5505d6f2901f5d99770281f1a626f"
      },
      "screen_position_to_choice_id": {
        "A": "a",
        "B": "b",
        "C": "c"
      },
      "screen_choice_text_by_position": {
        "A": "選 1,000 円",
        "B": "選 500 円",
        "C": "選 2,000 円"
      },
      "display_correct_position_internal": "A",
      "illustration_language": "zh-Hant UI with target language prompt",
      "screen_interactivity": "static_review_mockup_not_interactive; build accessible native controls and map their stable IDs",
      "screen_text_note": null
    },
    {
      "id": "ic-card-top-up.topup-02.p3",
      "mode": "screen",
      "text": "1,000 円をチャージ",
      "image": {
        "path": "screen-assets-v3/topup-02.screen3.svg",
        "sha256": "dc842a5ca9ea352e47df3e2182669a60fd7706203e2a82c7f85956c2f13f13c3"
      },
      "screen_position_to_choice_id": {
        "A": "c",
        "B": "a",
        "C": "b"
      },
      "screen_choice_text_by_position": {
        "A": "選 2,000 円",
        "B": "選 1,000 円",
        "C": "選 500 円"
      },
      "display_correct_position_internal": "B",
      "illustration_language": "zh-Hant UI with target language prompt",
      "screen_interactivity": "static_review_mockup_not_interactive; build accessible native controls and map their stable IDs",
      "screen_text_note": null
    }
  ],
  "spoken_response": null,
  "screen_feedback": [
    {
      "phase": "correct",
      "image": {
        "path": "screen-assets-v3/topup-02.correct.svg",
        "sha256": "e309738d28908b628fdc5333aba4440e1e7fc14223a2799bd087a7ce823d406c"
      }
    },
    {
      "phase": "incorrect",
      "image": {
        "path": "screen-assets-v3/topup-02.incorrect.svg",
        "sha256": "14acb96f9a9baf34034e79fe230dc7456d5e95aa085fa235bc894efa8264588b"
      }
    }
  ],
  "atlas": {
    "direction": "zh-ja",
    "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
    "status": "reviewed_recommendation_not_formal_binding",
    "recommended": [
      {
        "id": "transit-ic-card",
        "target_word": "交通系ICカード",
        "kind_or_condition": "context"
      }
    ],
    "conditional": [],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [],
    "condition": "卡詞不解釋金額或充值按鈕。",
    "reviewed_judgement": "**可建議連結**：`transit-ic-card`",
    "reviewed_rationale": "本題是該卡的 1,000 円加值情境；詞條不能單獨解釋金額或充值按鈕。",
    "previous_v5_candidate_ids": [
      "transit-ic-card"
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
## ic-card-top-up.topup-03

```json
{
  "question_id_candidate": "ic-card-top-up.topup-03",
  "legacy_short_id": "topup-03",
  "speaker": "screen",
  "situation_internal": "已選金額、投紙鈔",
  "understanding_and_response_internal_zh_hant": "投入 1,000 円｜須顯示投入前狀態及可用紙鈔口。",
  "explanation_after_zh_hans": "投入一千日元纸币。",
  "explanation_after_en_for_ja": "Insert a ¥1,000 note.",
  "learner_facing": {
    "zh-Hant": {
      "before": "已選擇 1,000 円，現金尚未投入。請閱讀畫面並選擇下一步。",
      "choices": [
        {
          "id": "a",
          "text": "放入 1,000 円紙鈔"
        },
        {
          "id": "b",
          "text": "放入卡片"
        },
        {
          "id": "c",
          "text": "取回卡片"
        }
      ],
      "after_feedback": "請投入 1,000 円紙鈔。"
    },
    "zh-Hans": {
      "before": "已选择 1,000 日元，现金尚未投入。请阅读屏幕并选择下一步。",
      "prompt": "看提示并选择模拟动作。",
      "choices": [
        {
          "id": "a",
          "text": "放入 1,000 日元纸币"
        },
        {
          "id": "b",
          "text": "放入卡片"
        },
        {
          "id": "c",
          "text": "取回卡片"
        }
      ],
      "after_feedback": "模拟充值完成，余额为 1,500 日元，卡片退出。"
    },
    "en": {
      "before": "¥1,000 is selected and no cash has been inserted. Read the screen and choose the next step.",
      "prompt": "Read the prompt and choose the simulated action.",
      "choices": [
        {
          "id": "a",
          "text": "Insert a ¥1,000 note"
        },
        {
          "id": "b",
          "text": "Insert the card"
        },
        {
          "id": "c",
          "text": "Take the card"
        }
      ],
      "after_feedback": "The simulated top-up completes: balance ¥1,500 and card returned."
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "成功示意，顯示餘額 1,500 円；卡退出",
    "rendering_rule": "Screen mockups are static review illustrations, not interactive; build accessible native controls using stable IDs and each variant position mapping; do not duplicate options."
  },
  "variants": [
    {
      "id": "ic-card-top-up.topup-03.p1",
      "mode": "screen",
      "text": "紙幣を入れてください",
      "image": {
        "path": "screen-assets-v3/topup-03.screen1.svg",
        "sha256": "92dcf1f56e0954060ea93050dde88cc3621581eef47bd3cec7a8431cd072d84b"
      },
      "screen_position_to_choice_id": {
        "A": "a",
        "B": "b",
        "C": "c"
      },
      "screen_choice_text_by_position": {
        "A": "放入 1,000 円紙鈔",
        "B": "放入卡片",
        "C": "取回卡片"
      },
      "display_correct_position_internal": "A",
      "illustration_language": "zh-Hant UI with target language prompt",
      "screen_interactivity": "static_review_mockup_not_interactive; build accessible native controls and map their stable IDs",
      "screen_text_note": null
    },
    {
      "id": "ic-card-top-up.topup-03.p2",
      "mode": "screen",
      "text": "お札を入れてください",
      "image": {
        "path": "screen-assets-v3/topup-03.screen2.svg",
        "sha256": "e70c2f2220fe595a603d2bb04e86bfeefca8637de1bc60ad4296edaab9497e62"
      },
      "screen_position_to_choice_id": {
        "A": "c",
        "B": "a",
        "C": "b"
      },
      "screen_choice_text_by_position": {
        "A": "取回卡片",
        "B": "放入 1,000 円紙鈔",
        "C": "放入卡片"
      },
      "display_correct_position_internal": "B",
      "illustration_language": "zh-Hant UI with target language prompt",
      "screen_interactivity": "static_review_mockup_not_interactive; build accessible native controls and map their stable IDs",
      "screen_text_note": null
    },
    {
      "id": "ic-card-top-up.topup-03.p3",
      "mode": "screen",
      "text": "紙幣を投入してください",
      "image": {
        "path": "screen-assets-v3/topup-03.screen3.svg",
        "sha256": "262d165f2e0cd941defd36ecd715b16cbc7c36f8ae78718a5056d5609b681691"
      },
      "screen_position_to_choice_id": {
        "A": "b",
        "B": "c",
        "C": "a"
      },
      "screen_choice_text_by_position": {
        "A": "放入卡片",
        "B": "取回卡片",
        "C": "放入 1,000 円紙鈔"
      },
      "display_correct_position_internal": "C",
      "illustration_language": "zh-Hant UI with target language prompt",
      "screen_interactivity": "static_review_mockup_not_interactive; build accessible native controls and map their stable IDs",
      "screen_text_note": null
    }
  ],
  "spoken_response": null,
  "screen_feedback": [
    {
      "phase": "correct",
      "image": {
        "path": "screen-assets-v3/topup-03.correct.svg",
        "sha256": "a170f9ca14b779de564b63c3196d83db052d4a081f3eb7a4583a77a11dd7714f"
      }
    },
    {
      "phase": "incorrect",
      "image": {
        "path": "screen-assets-v3/topup-03.incorrect.svg",
        "sha256": "92d685f66463873abb4ccbf1ac11e00115efbb9f474a9fc5a907be479e204320"
      }
    }
  ],
  "atlas": {
    "direction": "zh-ja",
    "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
    "status": "reviewed_recommendation_not_formal_binding",
    "recommended": [
      {
        "id": "transit-ic-card",
        "target_word": "交通系ICカード",
        "kind_or_condition": "context"
      }
    ],
    "conditional": [],
    "not_equivalent": [
      "banknote-counter"
    ],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [
      "紙幣"
    ],
    "condition": "卡只作語境，紙幣需另查重；點鈔機不是紙幣。",
    "reviewed_judgement": "**可建議語境連結**：`transit-ic-card`；`紙幣` 有確切詞頭缺口",
    "reviewed_rationale": "卡仍在機內；動作的目標是投紙鈔，快照無完全相等 `紙幣` 主詞；`banknote-counter` 是點鈔機，不是紙鈔。保留紙鈔概念作主圖鑑候選相依，不能用卡詞宣稱紙鈔已有。",
    "previous_v5_candidate_ids": [
      "transit-ic-card"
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
## ic-card-top-up.topup-04

```json
{
  "question_id_candidate": "ic-card-top-up.topup-04",
  "legacy_short_id": "topup-04",
  "speaker": "screen",
  "situation_internal": "加值完成、卡退出",
  "understanding_and_response_internal_zh_hant": "取卡｜取回卡片，不顯示有找零。",
  "explanation_after_zh_hans": "完成后取回卡片。",
  "explanation_after_en_for_ja": "Take the card after the top-up completes.",
  "learner_facing": {
    "zh-Hant": {
      "before": "加值程序完成，卡片在出口且沒有找零。請閱讀畫面並選擇下一步。",
      "choices": [
        {
          "id": "a",
          "text": "取卡"
        },
        {
          "id": "b",
          "text": "再投紙鈔"
        },
        {
          "id": "c",
          "text": "選 500 円"
        }
      ],
      "after_feedback": "請取回卡片。"
    },
    "zh-Hans": {
      "before": "充值完成，卡片在出口，没有找零。请阅读屏幕并选择下一步。",
      "prompt": "选择下一步。",
      "choices": [
        {
          "id": "a",
          "text": "取卡"
        },
        {
          "id": "b",
          "text": "再投纸币"
        },
        {
          "id": "c",
          "text": "选择 500 日元"
        }
      ],
      "after_feedback": "取回卡片；画面保留完成摘要。"
    },
    "en": {
      "before": "The top-up is complete, the card is at the outlet, and there is no change. Read the screen and choose the next step.",
      "prompt": "Choose the next step.",
      "choices": [
        {
          "id": "a",
          "text": "Take the card"
        },
        {
          "id": "b",
          "text": "Insert another note"
        },
        {
          "id": "c",
          "text": "Select ¥500"
        }
      ],
      "after_feedback": "Take the card; the completion summary remains visible."
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "卡片取走，保留完成摘要",
    "rendering_rule": "Screen mockups are static review illustrations, not interactive; build accessible native controls using stable IDs and each variant position mapping; do not duplicate options."
  },
  "variants": [
    {
      "id": "ic-card-top-up.topup-04.p1",
      "mode": "screen",
      "text": "カードをお取りください",
      "image": {
        "path": "screen-assets-v3/topup-04.screen1.svg",
        "sha256": "215a3035d11776885825a6fdf3a24ff05b4a94ecb8053444c507a2e3b76eed79"
      },
      "screen_position_to_choice_id": {
        "A": "c",
        "B": "a",
        "C": "b"
      },
      "screen_choice_text_by_position": {
        "A": "選 500 円",
        "B": "取回卡片",
        "C": "再投紙鈔"
      },
      "display_correct_position_internal": "B",
      "illustration_language": "zh-Hant UI with target language prompt",
      "screen_interactivity": "static_review_mockup_not_interactive; build accessible native controls and map their stable IDs",
      "screen_text_note": "topup-04 stable a: mockup 取回卡片 and native copy 取卡 are semantically equivalent"
    },
    {
      "id": "ic-card-top-up.topup-04.p2",
      "mode": "screen",
      "text": "カードをお受け取りください",
      "image": {
        "path": "screen-assets-v3/topup-04.screen2.svg",
        "sha256": "505af5c6484fc0448aee2a46a0f19a07347d4ae0233aca93316aa65074371cf4"
      },
      "screen_position_to_choice_id": {
        "A": "b",
        "B": "c",
        "C": "a"
      },
      "screen_choice_text_by_position": {
        "A": "再投紙鈔",
        "B": "選 500 円",
        "C": "取回卡片"
      },
      "display_correct_position_internal": "C",
      "illustration_language": "zh-Hant UI with target language prompt",
      "screen_interactivity": "static_review_mockup_not_interactive; build accessible native controls and map their stable IDs",
      "screen_text_note": "topup-04 stable a: mockup 取回卡片 and native copy 取卡 are semantically equivalent"
    },
    {
      "id": "ic-card-top-up.topup-04.p3",
      "mode": "screen",
      "text": "カードを取ってください",
      "image": {
        "path": "screen-assets-v3/topup-04.screen3.svg",
        "sha256": "060b333716ba1ca3591517c5b94ea206b350ad2c1cde0ff5d197ff9d006959fe"
      },
      "screen_position_to_choice_id": {
        "A": "a",
        "B": "c",
        "C": "b"
      },
      "screen_choice_text_by_position": {
        "A": "取回卡片",
        "B": "選 500 円",
        "C": "再投紙鈔"
      },
      "display_correct_position_internal": "A",
      "illustration_language": "zh-Hant UI with target language prompt",
      "screen_interactivity": "static_review_mockup_not_interactive; build accessible native controls and map their stable IDs",
      "screen_text_note": "topup-04 stable a: mockup 取回卡片 and native copy 取卡 are semantically equivalent"
    }
  ],
  "spoken_response": null,
  "screen_feedback": [
    {
      "phase": "correct",
      "image": {
        "path": "screen-assets-v3/topup-04.correct.svg",
        "sha256": "83ace19bd2b531fc40560748ed077a1ce419c0f2c40291055bb6dd73817cb7f3"
      }
    },
    {
      "phase": "incorrect",
      "image": {
        "path": "screen-assets-v3/topup-04.incorrect.svg",
        "sha256": "924d503c5cb42ad0a9b3c2f67b4890be03770ff1dda0a58c1f07389f0d3a8b72"
      }
    }
  ],
  "atlas": {
    "direction": "zh-ja",
    "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
    "status": "reviewed_recommendation_not_formal_binding",
    "recommended": [
      {
        "id": "transit-ic-card",
        "target_word": "交通系ICカード",
        "kind_or_condition": "direct"
      }
    ],
    "conditional": [],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [],
    "condition": "詞條為卡片而非取回動作。",
    "reviewed_judgement": "**可建議連結**：`transit-ic-card`",
    "reviewed_rationale": "被取回的正是交通 IC 卡；卡片與「取回」動作分開。",
    "previous_v5_candidate_ids": [
      "transit-ic-card"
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
## ic-card-top-up.topup-05

```json
{
  "question_id_candidate": "ic-card-top-up.topup-05",
  "legacy_short_id": "topup-05",
  "speaker": "screen",
  "situation_internal": "已完成，餘額 1,500 円",
  "understanding_and_response_internal_zh_hant": "指認 1,500 円｜500 + 1,000 = 1,500。",
  "explanation_after_zh_hans": "充值后的余额是 1,500 日元。",
  "explanation_after_en_for_ja": "The balance after top-up is ¥1,500.",
  "learner_facing": {
    "zh-Hant": {
      "before": "加值程序完成，請閱讀畫面並選出卡片餘額。",
      "choices": [
        {
          "id": "a",
          "text": "1,500 円"
        },
        {
          "id": "b",
          "text": "500 円"
        },
        {
          "id": "c",
          "text": "1,000 円"
        }
      ],
      "after_feedback": "加值後餘額是 1,500 円。"
    },
    "zh-Hans": {
      "before": "充值完成，请阅读屏幕并选择卡片余额。",
      "prompt": "选择现余额。",
      "choices": [
        {
          "id": "a",
          "text": "1,500 日元"
        },
        {
          "id": "b",
          "text": "500 日元"
        },
        {
          "id": "c",
          "text": "1,000 日元"
        }
      ],
      "after_feedback": "充值后的余额是 1,500 日元。"
    },
    "en": {
      "before": "The top-up is complete. Read the screen and choose the card balance.",
      "prompt": "Select the current balance.",
      "choices": [
        {
          "id": "a",
          "text": "¥1,500"
        },
        {
          "id": "b",
          "text": "¥500"
        },
        {
          "id": "c",
          "text": "¥1,000"
        }
      ],
      "after_feedback": "The balance after top-up is ¥1,500."
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "標出餘額 1,500 円；文字應與數值一致",
    "rendering_rule": "Screen mockups are static review illustrations, not interactive; build accessible native controls using stable IDs and each variant position mapping; do not duplicate options."
  },
  "variants": [
    {
      "id": "ic-card-top-up.topup-05.p1",
      "mode": "screen",
      "text": "残額 1,500円",
      "image": {
        "path": "screen-assets-v3/topup-05.screen1.svg",
        "sha256": "f41a7d0dc918509e1d048c6a8c9e2f9c63083973689dbb3f862d7abd36e000dc"
      },
      "screen_position_to_choice_id": {
        "A": "b",
        "B": "c",
        "C": "a"
      },
      "screen_choice_text_by_position": {
        "A": "500 円",
        "B": "1,000 円",
        "C": "1,500 円"
      },
      "display_correct_position_internal": "C",
      "illustration_language": "zh-Hant UI with target language prompt",
      "screen_interactivity": "static_review_mockup_not_interactive; build accessible native controls and map their stable IDs",
      "screen_text_note": null
    },
    {
      "id": "ic-card-top-up.topup-05.p2",
      "mode": "screen",
      "text": "残高 ¥1,500",
      "image": {
        "path": "screen-assets-v3/topup-05.screen2.svg",
        "sha256": "2ec7b38777aa27c24b16f962d6717a1bec996bbfe7660b12395cf8134b541b0c"
      },
      "screen_position_to_choice_id": {
        "A": "a",
        "B": "c",
        "C": "b"
      },
      "screen_choice_text_by_position": {
        "A": "1,500 円",
        "B": "1,000 円",
        "C": "500 円"
      },
      "display_correct_position_internal": "A",
      "illustration_language": "zh-Hant UI with target language prompt",
      "screen_interactivity": "static_review_mockup_not_interactive; build accessible native controls and map their stable IDs",
      "screen_text_note": null
    },
    {
      "id": "ic-card-top-up.topup-05.p3",
      "mode": "screen",
      "text": "チャージ後残高 1,500円",
      "image": {
        "path": "screen-assets-v3/topup-05.screen3.svg",
        "sha256": "25647aa311bf8808eac82e4fa193e0f2a80ba5d83a4487899f3c96c7c85fc3f8"
      },
      "screen_position_to_choice_id": {
        "A": "b",
        "B": "a",
        "C": "c"
      },
      "screen_choice_text_by_position": {
        "A": "500 円",
        "B": "1,500 円",
        "C": "1,000 円"
      },
      "display_correct_position_internal": "B",
      "illustration_language": "zh-Hant UI with target language prompt",
      "screen_interactivity": "static_review_mockup_not_interactive; build accessible native controls and map their stable IDs",
      "screen_text_note": null
    }
  ],
  "spoken_response": null,
  "screen_feedback": [
    {
      "phase": "correct",
      "image": {
        "path": "screen-assets-v3/topup-05.correct.svg",
        "sha256": "9a90f22acac154bac702a8ea445a81b29c7d0b225144b83fdfd1c5ed37317283"
      }
    },
    {
      "phase": "incorrect",
      "image": {
        "path": "screen-assets-v3/topup-05.incorrect.svg",
        "sha256": "8778cbc9f36c0fa4aa00efdce9768f4227d0a3eaa9313652f5f5e9b1d9908e4c"
      }
    }
  ],
  "atlas": {
    "direction": "zh-ja",
    "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
    "status": "reviewed_recommendation_not_formal_binding",
    "recommended": [
      {
        "id": "transit-ic-card",
        "target_word": "交通系ICカード",
        "kind_or_condition": "context"
      }
    ],
    "conditional": [],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [],
    "condition": "卡片不等於餘額。",
    "reviewed_judgement": "**可建議語境連結**：`transit-ic-card`",
    "reviewed_rationale": "查的是該卡餘額；卡詞不等於 `残高`（餘額），不應把它當動作／數額的釋義。",
    "previous_v5_candidate_ids": [
      "transit-ic-card"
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
## ic-card-top-up.topup-06

```json
{
  "question_id_candidate": "ic-card-top-up.topup-06",
  "legacy_short_id": "topup-06",
  "speaker": "station_attendant",
  "situation_internal": "站務員指旁邊機器",
  "understanding_and_response_internal_zh_hant": "隣の機械ですね。｜到旁邊機器加值。",
  "explanation_after_zh_hans": "站务员指示使用旁边的机器充值。",
  "explanation_after_en_for_ja": "The staff member directs you to the machine next to you.",
  "learner_facing": {
    "zh-Hant": {
      "before": "站務員在畫面指著旁邊的機器",
      "choices": [
        {
          "id": "a",
          "text": "使用旁邊機器加值"
        },
        {
          "id": "b",
          "text": "從此窗口購卡"
        },
        {
          "id": "c",
          "text": "直接出站"
        }
      ],
      "after_feedback": "請使用旁邊的機器加值。回應：隣の機械ですね。"
    },
    "zh-Hans": {
      "before": "站务员指向旁边的机器。",
      "prompt": "听指示，选择下一步。",
      "choices": [
        {
          "id": "a",
          "text": "使用旁边机器充值"
        },
        {
          "id": "b",
          "text": "在此窗口购卡"
        },
        {
          "id": "c",
          "text": "直接出站"
        }
      ],
      "after_feedback": "使用旁边机器充值。回应：隣の機械ですね。"
    },
    "en": {
      "before": "A staff member points to the machine next to you.",
      "prompt": "Listen and choose the next step.",
      "choices": [
        {
          "id": "a",
          "text": "Use the machine next to you"
        },
        {
          "id": "b",
          "text": "Buy a card at this counter"
        },
        {
          "id": "c",
          "text": "Leave the station"
        }
      ],
      "after_feedback": "Use that machine to top up. Response: 隣の機械ですね。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "顯示「隣の機械ですね。」",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "ic-card-top-up.topup-06.p1",
      "mode": "audio",
      "text": "チャージは隣の機械でお願いします。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/topup-06-p1.mp3",
        "sha256": "c45621b7b8d320ce2efd09637b4dd63317fb95085357a13c61ef15bdc0bf1173"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "ic-card-top-up.topup-06.p2",
      "mode": "audio",
      "text": "入金は隣の機械をご利用ください。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "assets/audio-v3/topup-06-p2.mp3",
        "sha256": "3d00f2c51ee85bee763fdc5608f524e3c0385bea86594385754407c7708e63d6"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "ic-card-top-up.topup-06.p3",
      "mode": "audio",
      "text": "チャージでしたら隣の機械をご利用ください。",
      "voice": "ja-JP-Chirp3-HD-Aoede",
      "language": "ja-JP",
      "audio": {
        "path": "final-mix-v1/mix/topup-06-p3.mp3",
        "sha256": "0c69afe522eadec90b7e4de60d90bbca0d4a784ad211c3ebcb045910f5066c42"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "隣の機械ですね。",
    "audio": {
      "path": "assets/audio-v3/topup-06-reply.mp3",
      "sha256": "2db6c297366499c136da9a7424921565750a104e25cb9b33cfbba336215c6b7c"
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
        "id": "station-attendant",
        "target_word": "駅員",
        "kind_or_condition": "context"
      }
    ],
    "conditional": [],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [
      "ticket-machine"
    ],
    "missing_exact_headwords_in_snapshot_only": [],
    "condition": "駅員對應說話者；加值機未確認為券売機。",
    "reviewed_judgement": "**可建議語境連結**：`station-attendant`",
    "reviewed_rationale": "`駅員` 對應說話的站務員，不等於所指加值機。`ticket-machine` 是 `券売機`，虛構的加值機未經辨識前不能只憑附近機器推定相同。",
    "previous_v5_candidate_ids": [
      "station-attendant"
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
