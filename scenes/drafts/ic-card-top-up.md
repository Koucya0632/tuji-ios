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

## 日本實景：同版題級使用者收件

下列依原始使用者匯出、固定來源頁 data 與 manifest 對齊題目 ID、版本及 source_version，逐筆保留原文字、媒體引用及資產 SHA；收件 SHA `d759898e308be41baaa252de76a6791063d60acc6cb76dd400c6d004c0742083`。此為當時題級可採用，不推定每種語言或音段逐一審查、已複製圖片、UI 或正式整合。答後材料不得提前顯示；如上方另有較新已採用版本，以較新具體決定為準，不能用此歷史實景覆蓋。各場後續候選／決定仍需逐一核對。

```json
[
  {
    "decision": {
      "review_file": "tuji-jp-ic-topup-realistic-v1-review.json",
      "review_sha256": "0b58a6be95f7c6403f2352f4dcda1a78db0dac11cc248730f1d4aae288fe1522",
      "manifest": "docs/content/scenes-three-audiences/jp-ic-topup-realistic-2026-12-04/manifest.json",
      "manifest_sha256": "b914eae0ba7b713c49c3412e012f504ac4fd4a8366998ee07c2029e46985b3dd",
      "question_id": "ic-card-top-up.topup-01",
      "version_sha256": "3de501b2a8d58de01a23cd0b257d70e09b93354b0a8ec0d831ab1edecfa51b00",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "ic-card-top-up.topup-01",
      "short_id": "topup-01",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "languages": {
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
      "audio": [],
      "screens": [
        {
          "path": "topup-01-p1.svg",
          "source_sha256": "a0ecc93f56505afaa921a15cc4b4b82dd62bb0edb90af71cdd26a6b9be02993f",
          "sha256": "3b8f1ac186003fa2cd404f537a220c6a92460629a46ab716b5560c502b4c6ae2",
          "map": {
            "A": "b",
            "B": "a",
            "C": "c"
          },
          "prompt": "チャージ"
        },
        {
          "path": "topup-01-p2.svg",
          "source_sha256": "8a46857492ae0bab94023e85d4e2f73aa8284e879ceb53d34593dda13f49c4fd",
          "sha256": "ced6750466f5e43ed4103ef12c1a65b196a282275a20271c427110459a017717",
          "map": {
            "A": "c",
            "B": "b",
            "C": "a"
          },
          "prompt": "入金（チャージ）"
        },
        {
          "path": "topup-01-p3.svg",
          "source_sha256": "6b02ba3e91a013812bb12bd6d9df1c470b0bdd515490105dd9fb55da47ce8bb5",
          "sha256": "1e4a58acbacfd489841476c5282bb528d81d1ed0b420c62549ab3f1a9080a7c0",
          "map": {
            "A": "a",
            "B": "b",
            "C": "c"
          },
          "prompt": "チャージする"
        }
      ],
      "feedback": [
        {
          "phase": "correct",
          "path": "topup-01-correct.svg",
          "sha256": "06cd3b0a6460aeeb61a6ec92f95ad7d460d181e5e3b4a7118fe17f9efc9d0d7f"
        },
        {
          "phase": "incorrect",
          "path": "topup-01-incorrect.svg",
          "sha256": "03ae678fe06031c9ef3f0b3677784b8fe8d0f6b43ebef414b56d2dbe53f6b11e"
        }
      ],
      "version_sha256": "3de501b2a8d58de01a23cd0b257d70e09b93354b0a8ec0d831ab1edecfa51b00"
    },
    "data_sha256": "1df6298903acc57c7a2855542098483a7c00271ff4ddfb2531c696d9ff6d1fbb",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "21096cb3c3f14df9c422673c2c84479723fa49142790e9c57008500e3151d11d",
      "attendant.png": "a70200bdbdf11017ba2d2f1e07a8bb08145a147a661c5ebdba83e4b74e82072a",
      "index.html": "f400a2f5f1e43896b8ef24696b59eadc7d1ffcb086718ba123ab4155ca8cc12f",
      "app.js": "e0ab4945998c58c808b976a31af18406a1cd154abb621b270c940dd0446daccc",
      "topup-01-p1.svg": "3b8f1ac186003fa2cd404f537a220c6a92460629a46ab716b5560c502b4c6ae2",
      "topup-01-p2.svg": "ced6750466f5e43ed4103ef12c1a65b196a282275a20271c427110459a017717",
      "topup-01-p3.svg": "1e4a58acbacfd489841476c5282bb528d81d1ed0b420c62549ab3f1a9080a7c0",
      "topup-01-correct.svg": "06cd3b0a6460aeeb61a6ec92f95ad7d460d181e5e3b4a7118fe17f9efc9d0d7f",
      "topup-01-incorrect.svg": "03ae678fe06031c9ef3f0b3677784b8fe8d0f6b43ebef414b56d2dbe53f6b11e",
      "topup-02-p1.svg": "702c3ad6187a24e6fd2bc42b8374e9c295cd42703f672812a73e446723c044f1",
      "topup-02-p2.svg": "62e6d2881a4d276bc8fbe7333986a394e090f037f6629cce8728447a72aeb452",
      "topup-02-p3.svg": "55caad9d89bfc3ff42f42d03071aabe2b733a8ac731ce1c4afff7aa46adc880f",
      "topup-02-correct.svg": "e309738d28908b628fdc5333aba4440e1e7fc14223a2799bd087a7ce823d406c",
      "topup-02-incorrect.svg": "14acb96f9a9baf34034e79fe230dc7456d5e95aa085fa235bc894efa8264588b",
      "topup-03-p1.svg": "57331d18ffea4bacb911d9bd6cce125cc4179b176f454dd9b15aadcd82a1c564",
      "topup-03-p2.svg": "2c32f5282bf7d4648d8e7a40b85f17d4079d9fc810a2be2e1195a8dbedf9ebf1",
      "topup-03-p3.svg": "50a7e151a816595de173aafa4dd9539847e7f0f82c56dda5343d37fe59582dac",
      "topup-03-correct.svg": "a170f9ca14b779de564b63c3196d83db052d4a081f3eb7a4583a77a11dd7714f",
      "topup-03-incorrect.svg": "92d685f66463873abb4ccbf1ac11e00115efbb9f474a9fc5a907be479e204320",
      "topup-04-p1.svg": "16ea131fb49128ae82937eefb61b08b440e5574ce2f25d4e8dea7a7db9b64cb9",
      "topup-04-p2.svg": "c4233f0333b081a1f412689f65f441eb9419df4cdce71b590c5766b59634b4ff",
      "topup-04-p3.svg": "48db827989b785f7dfe2939ac52e0ed099c7eb13b6b07ddfb6371a1dee4ecd40",
      "topup-04-correct.svg": "83ace19bd2b531fc40560748ed077a1ce419c0f2c40291055bb6dd73817cb7f3",
      "topup-04-incorrect.svg": "924d503c5cb42ad0a9b3c2f67b4890be03770ff1dda0a58c1f07389f0d3a8b72",
      "topup-05-p1.svg": "4d6c50d9ea3df2dec2181af9c0ab4bac43185ee3831284bdd262867acc98865c",
      "topup-05-p2.svg": "476d830d82acdfae2acb2e55093c3f9151f7753cc40fccb6cd2f2103443b167d",
      "topup-05-p3.svg": "a495f7fc4d6f46084cefd43ef3232373849069953a8bab59797e1ff798fbaa59",
      "topup-05-correct.svg": "9a90f22acac154bac702a8ea445a81b29c7d0b225144b83fdfd1c5ed37317283",
      "topup-05-incorrect.svg": "8778cbc9f36c0fa4aa00efdce9768f4227d0a3eaa9313652f5f5e9b1d9908e4c",
      "data.json": "1df6298903acc57c7a2855542098483a7c00271ff4ddfb2531c696d9ff6d1fbb"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-ic-topup-realistic-v1-review.json",
      "review_sha256": "0b58a6be95f7c6403f2352f4dcda1a78db0dac11cc248730f1d4aae288fe1522",
      "manifest": "docs/content/scenes-three-audiences/jp-ic-topup-realistic-2026-12-04/manifest.json",
      "manifest_sha256": "b914eae0ba7b713c49c3412e012f504ac4fd4a8366998ee07c2029e46985b3dd",
      "question_id": "ic-card-top-up.topup-02",
      "version_sha256": "831098604c832eec2658844794b28cacc5b20cddd9b51d502edc34e518f10d31",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "ic-card-top-up.topup-02",
      "short_id": "topup-02",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "languages": {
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
      "audio": [],
      "screens": [
        {
          "path": "topup-02-p1.svg",
          "source_sha256": "37be2b2f9ed7c85ce3ba2fc0a52ebbb26743163f49dfb9b4c7f497e86fe9b190",
          "sha256": "702c3ad6187a24e6fd2bc42b8374e9c295cd42703f672812a73e446723c044f1",
          "map": {
            "A": "c",
            "B": "b",
            "C": "a"
          },
          "prompt": "1,000円"
        },
        {
          "path": "topup-02-p2.svg",
          "source_sha256": "2c926b3052e5a2753d26dd7114974aeb3db5505d6f2901f5d99770281f1a626f",
          "sha256": "62e6d2881a4d276bc8fbe7333986a394e090f037f6629cce8728447a72aeb452",
          "map": {
            "A": "a",
            "B": "b",
            "C": "c"
          },
          "prompt": "￥1,000"
        },
        {
          "path": "topup-02-p3.svg",
          "source_sha256": "dc842a5ca9ea352e47df3e2182669a60fd7706203e2a82c7f85956c2f13f13c3",
          "sha256": "55caad9d89bfc3ff42f42d03071aabe2b733a8ac731ce1c4afff7aa46adc880f",
          "map": {
            "A": "c",
            "B": "a",
            "C": "b"
          },
          "prompt": "1,000 円をチャージ"
        }
      ],
      "feedback": [
        {
          "phase": "correct",
          "path": "topup-02-correct.svg",
          "sha256": "e309738d28908b628fdc5333aba4440e1e7fc14223a2799bd087a7ce823d406c"
        },
        {
          "phase": "incorrect",
          "path": "topup-02-incorrect.svg",
          "sha256": "14acb96f9a9baf34034e79fe230dc7456d5e95aa085fa235bc894efa8264588b"
        }
      ],
      "version_sha256": "831098604c832eec2658844794b28cacc5b20cddd9b51d502edc34e518f10d31"
    },
    "data_sha256": "1df6298903acc57c7a2855542098483a7c00271ff4ddfb2531c696d9ff6d1fbb",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "21096cb3c3f14df9c422673c2c84479723fa49142790e9c57008500e3151d11d",
      "attendant.png": "a70200bdbdf11017ba2d2f1e07a8bb08145a147a661c5ebdba83e4b74e82072a",
      "index.html": "f400a2f5f1e43896b8ef24696b59eadc7d1ffcb086718ba123ab4155ca8cc12f",
      "app.js": "e0ab4945998c58c808b976a31af18406a1cd154abb621b270c940dd0446daccc",
      "topup-01-p1.svg": "3b8f1ac186003fa2cd404f537a220c6a92460629a46ab716b5560c502b4c6ae2",
      "topup-01-p2.svg": "ced6750466f5e43ed4103ef12c1a65b196a282275a20271c427110459a017717",
      "topup-01-p3.svg": "1e4a58acbacfd489841476c5282bb528d81d1ed0b420c62549ab3f1a9080a7c0",
      "topup-01-correct.svg": "06cd3b0a6460aeeb61a6ec92f95ad7d460d181e5e3b4a7118fe17f9efc9d0d7f",
      "topup-01-incorrect.svg": "03ae678fe06031c9ef3f0b3677784b8fe8d0f6b43ebef414b56d2dbe53f6b11e",
      "topup-02-p1.svg": "702c3ad6187a24e6fd2bc42b8374e9c295cd42703f672812a73e446723c044f1",
      "topup-02-p2.svg": "62e6d2881a4d276bc8fbe7333986a394e090f037f6629cce8728447a72aeb452",
      "topup-02-p3.svg": "55caad9d89bfc3ff42f42d03071aabe2b733a8ac731ce1c4afff7aa46adc880f",
      "topup-02-correct.svg": "e309738d28908b628fdc5333aba4440e1e7fc14223a2799bd087a7ce823d406c",
      "topup-02-incorrect.svg": "14acb96f9a9baf34034e79fe230dc7456d5e95aa085fa235bc894efa8264588b",
      "topup-03-p1.svg": "57331d18ffea4bacb911d9bd6cce125cc4179b176f454dd9b15aadcd82a1c564",
      "topup-03-p2.svg": "2c32f5282bf7d4648d8e7a40b85f17d4079d9fc810a2be2e1195a8dbedf9ebf1",
      "topup-03-p3.svg": "50a7e151a816595de173aafa4dd9539847e7f0f82c56dda5343d37fe59582dac",
      "topup-03-correct.svg": "a170f9ca14b779de564b63c3196d83db052d4a081f3eb7a4583a77a11dd7714f",
      "topup-03-incorrect.svg": "92d685f66463873abb4ccbf1ac11e00115efbb9f474a9fc5a907be479e204320",
      "topup-04-p1.svg": "16ea131fb49128ae82937eefb61b08b440e5574ce2f25d4e8dea7a7db9b64cb9",
      "topup-04-p2.svg": "c4233f0333b081a1f412689f65f441eb9419df4cdce71b590c5766b59634b4ff",
      "topup-04-p3.svg": "48db827989b785f7dfe2939ac52e0ed099c7eb13b6b07ddfb6371a1dee4ecd40",
      "topup-04-correct.svg": "83ace19bd2b531fc40560748ed077a1ce419c0f2c40291055bb6dd73817cb7f3",
      "topup-04-incorrect.svg": "924d503c5cb42ad0a9b3c2f67b4890be03770ff1dda0a58c1f07389f0d3a8b72",
      "topup-05-p1.svg": "4d6c50d9ea3df2dec2181af9c0ab4bac43185ee3831284bdd262867acc98865c",
      "topup-05-p2.svg": "476d830d82acdfae2acb2e55093c3f9151f7753cc40fccb6cd2f2103443b167d",
      "topup-05-p3.svg": "a495f7fc4d6f46084cefd43ef3232373849069953a8bab59797e1ff798fbaa59",
      "topup-05-correct.svg": "9a90f22acac154bac702a8ea445a81b29c7d0b225144b83fdfd1c5ed37317283",
      "topup-05-incorrect.svg": "8778cbc9f36c0fa4aa00efdce9768f4227d0a3eaa9313652f5f5e9b1d9908e4c",
      "data.json": "1df6298903acc57c7a2855542098483a7c00271ff4ddfb2531c696d9ff6d1fbb"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-ic-topup-realistic-v1-review.json",
      "review_sha256": "0b58a6be95f7c6403f2352f4dcda1a78db0dac11cc248730f1d4aae288fe1522",
      "manifest": "docs/content/scenes-three-audiences/jp-ic-topup-realistic-2026-12-04/manifest.json",
      "manifest_sha256": "b914eae0ba7b713c49c3412e012f504ac4fd4a8366998ee07c2029e46985b3dd",
      "question_id": "ic-card-top-up.topup-03",
      "version_sha256": "00240ab8fe35084665a46d87a3041fcfa414099c06dacc6fe79c422e81c35cac",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "ic-card-top-up.topup-03",
      "short_id": "topup-03",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "languages": {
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
      "audio": [],
      "screens": [
        {
          "path": "topup-03-p1.svg",
          "source_sha256": "92dcf1f56e0954060ea93050dde88cc3621581eef47bd3cec7a8431cd072d84b",
          "sha256": "57331d18ffea4bacb911d9bd6cce125cc4179b176f454dd9b15aadcd82a1c564",
          "map": {
            "A": "a",
            "B": "b",
            "C": "c"
          },
          "prompt": "紙幣を入れてください"
        },
        {
          "path": "topup-03-p2.svg",
          "source_sha256": "e70c2f2220fe595a603d2bb04e86bfeefca8637de1bc60ad4296edaab9497e62",
          "sha256": "2c32f5282bf7d4648d8e7a40b85f17d4079d9fc810a2be2e1195a8dbedf9ebf1",
          "map": {
            "A": "c",
            "B": "a",
            "C": "b"
          },
          "prompt": "お札を入れてください"
        },
        {
          "path": "topup-03-p3.svg",
          "source_sha256": "262d165f2e0cd941defd36ecd715b16cbc7c36f8ae78718a5056d5609b681691",
          "sha256": "50a7e151a816595de173aafa4dd9539847e7f0f82c56dda5343d37fe59582dac",
          "map": {
            "A": "b",
            "B": "c",
            "C": "a"
          },
          "prompt": "紙幣を投入してください"
        }
      ],
      "feedback": [
        {
          "phase": "correct",
          "path": "topup-03-correct.svg",
          "sha256": "a170f9ca14b779de564b63c3196d83db052d4a081f3eb7a4583a77a11dd7714f"
        },
        {
          "phase": "incorrect",
          "path": "topup-03-incorrect.svg",
          "sha256": "92d685f66463873abb4ccbf1ac11e00115efbb9f474a9fc5a907be479e204320"
        }
      ],
      "version_sha256": "00240ab8fe35084665a46d87a3041fcfa414099c06dacc6fe79c422e81c35cac"
    },
    "data_sha256": "1df6298903acc57c7a2855542098483a7c00271ff4ddfb2531c696d9ff6d1fbb",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "21096cb3c3f14df9c422673c2c84479723fa49142790e9c57008500e3151d11d",
      "attendant.png": "a70200bdbdf11017ba2d2f1e07a8bb08145a147a661c5ebdba83e4b74e82072a",
      "index.html": "f400a2f5f1e43896b8ef24696b59eadc7d1ffcb086718ba123ab4155ca8cc12f",
      "app.js": "e0ab4945998c58c808b976a31af18406a1cd154abb621b270c940dd0446daccc",
      "topup-01-p1.svg": "3b8f1ac186003fa2cd404f537a220c6a92460629a46ab716b5560c502b4c6ae2",
      "topup-01-p2.svg": "ced6750466f5e43ed4103ef12c1a65b196a282275a20271c427110459a017717",
      "topup-01-p3.svg": "1e4a58acbacfd489841476c5282bb528d81d1ed0b420c62549ab3f1a9080a7c0",
      "topup-01-correct.svg": "06cd3b0a6460aeeb61a6ec92f95ad7d460d181e5e3b4a7118fe17f9efc9d0d7f",
      "topup-01-incorrect.svg": "03ae678fe06031c9ef3f0b3677784b8fe8d0f6b43ebef414b56d2dbe53f6b11e",
      "topup-02-p1.svg": "702c3ad6187a24e6fd2bc42b8374e9c295cd42703f672812a73e446723c044f1",
      "topup-02-p2.svg": "62e6d2881a4d276bc8fbe7333986a394e090f037f6629cce8728447a72aeb452",
      "topup-02-p3.svg": "55caad9d89bfc3ff42f42d03071aabe2b733a8ac731ce1c4afff7aa46adc880f",
      "topup-02-correct.svg": "e309738d28908b628fdc5333aba4440e1e7fc14223a2799bd087a7ce823d406c",
      "topup-02-incorrect.svg": "14acb96f9a9baf34034e79fe230dc7456d5e95aa085fa235bc894efa8264588b",
      "topup-03-p1.svg": "57331d18ffea4bacb911d9bd6cce125cc4179b176f454dd9b15aadcd82a1c564",
      "topup-03-p2.svg": "2c32f5282bf7d4648d8e7a40b85f17d4079d9fc810a2be2e1195a8dbedf9ebf1",
      "topup-03-p3.svg": "50a7e151a816595de173aafa4dd9539847e7f0f82c56dda5343d37fe59582dac",
      "topup-03-correct.svg": "a170f9ca14b779de564b63c3196d83db052d4a081f3eb7a4583a77a11dd7714f",
      "topup-03-incorrect.svg": "92d685f66463873abb4ccbf1ac11e00115efbb9f474a9fc5a907be479e204320",
      "topup-04-p1.svg": "16ea131fb49128ae82937eefb61b08b440e5574ce2f25d4e8dea7a7db9b64cb9",
      "topup-04-p2.svg": "c4233f0333b081a1f412689f65f441eb9419df4cdce71b590c5766b59634b4ff",
      "topup-04-p3.svg": "48db827989b785f7dfe2939ac52e0ed099c7eb13b6b07ddfb6371a1dee4ecd40",
      "topup-04-correct.svg": "83ace19bd2b531fc40560748ed077a1ce419c0f2c40291055bb6dd73817cb7f3",
      "topup-04-incorrect.svg": "924d503c5cb42ad0a9b3c2f67b4890be03770ff1dda0a58c1f07389f0d3a8b72",
      "topup-05-p1.svg": "4d6c50d9ea3df2dec2181af9c0ab4bac43185ee3831284bdd262867acc98865c",
      "topup-05-p2.svg": "476d830d82acdfae2acb2e55093c3f9151f7753cc40fccb6cd2f2103443b167d",
      "topup-05-p3.svg": "a495f7fc4d6f46084cefd43ef3232373849069953a8bab59797e1ff798fbaa59",
      "topup-05-correct.svg": "9a90f22acac154bac702a8ea445a81b29c7d0b225144b83fdfd1c5ed37317283",
      "topup-05-incorrect.svg": "8778cbc9f36c0fa4aa00efdce9768f4227d0a3eaa9313652f5f5e9b1d9908e4c",
      "data.json": "1df6298903acc57c7a2855542098483a7c00271ff4ddfb2531c696d9ff6d1fbb"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-ic-topup-realistic-v1-review.json",
      "review_sha256": "0b58a6be95f7c6403f2352f4dcda1a78db0dac11cc248730f1d4aae288fe1522",
      "manifest": "docs/content/scenes-three-audiences/jp-ic-topup-realistic-2026-12-04/manifest.json",
      "manifest_sha256": "b914eae0ba7b713c49c3412e012f504ac4fd4a8366998ee07c2029e46985b3dd",
      "question_id": "ic-card-top-up.topup-04",
      "version_sha256": "41954bf40e816a34641fbcee4ee713d8dd85f07379eba4175d4b8f614308daf9",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "ic-card-top-up.topup-04",
      "short_id": "topup-04",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "languages": {
        "zh-Hant": {
          "before": "你正在使用交通卡加值機，請閱讀畫面並選擇下一步。",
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
          "after_feedback": "示例中卡片已到出口且沒有找零；請取回卡片。"
        },
        "zh-Hans": {
          "before": "你正在使用交通卡充值机，请阅读屏幕并选择下一步。",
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
          "after_feedback": "示例中卡片已到出口且没有找零；取回卡片，画面保留完成摘要。"
        },
        "en": {
          "before": "You are using a travel-card top-up machine. Read the screen and choose the next step.",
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
          "after_feedback": "In this example, the card is at the outlet and there is no change. Take the card; the completion summary remains visible."
        }
      },
      "audio": [],
      "screens": [
        {
          "path": "topup-04-p1.svg",
          "source_sha256": "215a3035d11776885825a6fdf3a24ff05b4a94ecb8053444c507a2e3b76eed79",
          "sha256": "16ea131fb49128ae82937eefb61b08b440e5574ce2f25d4e8dea7a7db9b64cb9",
          "map": {
            "A": "c",
            "B": "a",
            "C": "b"
          },
          "prompt": "カードをお取りください"
        },
        {
          "path": "topup-04-p2.svg",
          "source_sha256": "505af5c6484fc0448aee2a46a0f19a07347d4ae0233aca93316aa65074371cf4",
          "sha256": "c4233f0333b081a1f412689f65f441eb9419df4cdce71b590c5766b59634b4ff",
          "map": {
            "A": "b",
            "B": "c",
            "C": "a"
          },
          "prompt": "カードをお受け取りください"
        },
        {
          "path": "topup-04-p3.svg",
          "source_sha256": "060b333716ba1ca3591517c5b94ea206b350ad2c1cde0ff5d197ff9d006959fe",
          "sha256": "48db827989b785f7dfe2939ac52e0ed099c7eb13b6b07ddfb6371a1dee4ecd40",
          "map": {
            "A": "a",
            "B": "c",
            "C": "b"
          },
          "prompt": "カードを取ってください"
        }
      ],
      "feedback": [
        {
          "phase": "correct",
          "path": "topup-04-correct.svg",
          "sha256": "83ace19bd2b531fc40560748ed077a1ce419c0f2c40291055bb6dd73817cb7f3"
        },
        {
          "phase": "incorrect",
          "path": "topup-04-incorrect.svg",
          "sha256": "924d503c5cb42ad0a9b3c2f67b4890be03770ff1dda0a58c1f07389f0d3a8b72"
        }
      ],
      "version_sha256": "41954bf40e816a34641fbcee4ee713d8dd85f07379eba4175d4b8f614308daf9"
    },
    "data_sha256": "1df6298903acc57c7a2855542098483a7c00271ff4ddfb2531c696d9ff6d1fbb",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "21096cb3c3f14df9c422673c2c84479723fa49142790e9c57008500e3151d11d",
      "attendant.png": "a70200bdbdf11017ba2d2f1e07a8bb08145a147a661c5ebdba83e4b74e82072a",
      "index.html": "f400a2f5f1e43896b8ef24696b59eadc7d1ffcb086718ba123ab4155ca8cc12f",
      "app.js": "e0ab4945998c58c808b976a31af18406a1cd154abb621b270c940dd0446daccc",
      "topup-01-p1.svg": "3b8f1ac186003fa2cd404f537a220c6a92460629a46ab716b5560c502b4c6ae2",
      "topup-01-p2.svg": "ced6750466f5e43ed4103ef12c1a65b196a282275a20271c427110459a017717",
      "topup-01-p3.svg": "1e4a58acbacfd489841476c5282bb528d81d1ed0b420c62549ab3f1a9080a7c0",
      "topup-01-correct.svg": "06cd3b0a6460aeeb61a6ec92f95ad7d460d181e5e3b4a7118fe17f9efc9d0d7f",
      "topup-01-incorrect.svg": "03ae678fe06031c9ef3f0b3677784b8fe8d0f6b43ebef414b56d2dbe53f6b11e",
      "topup-02-p1.svg": "702c3ad6187a24e6fd2bc42b8374e9c295cd42703f672812a73e446723c044f1",
      "topup-02-p2.svg": "62e6d2881a4d276bc8fbe7333986a394e090f037f6629cce8728447a72aeb452",
      "topup-02-p3.svg": "55caad9d89bfc3ff42f42d03071aabe2b733a8ac731ce1c4afff7aa46adc880f",
      "topup-02-correct.svg": "e309738d28908b628fdc5333aba4440e1e7fc14223a2799bd087a7ce823d406c",
      "topup-02-incorrect.svg": "14acb96f9a9baf34034e79fe230dc7456d5e95aa085fa235bc894efa8264588b",
      "topup-03-p1.svg": "57331d18ffea4bacb911d9bd6cce125cc4179b176f454dd9b15aadcd82a1c564",
      "topup-03-p2.svg": "2c32f5282bf7d4648d8e7a40b85f17d4079d9fc810a2be2e1195a8dbedf9ebf1",
      "topup-03-p3.svg": "50a7e151a816595de173aafa4dd9539847e7f0f82c56dda5343d37fe59582dac",
      "topup-03-correct.svg": "a170f9ca14b779de564b63c3196d83db052d4a081f3eb7a4583a77a11dd7714f",
      "topup-03-incorrect.svg": "92d685f66463873abb4ccbf1ac11e00115efbb9f474a9fc5a907be479e204320",
      "topup-04-p1.svg": "16ea131fb49128ae82937eefb61b08b440e5574ce2f25d4e8dea7a7db9b64cb9",
      "topup-04-p2.svg": "c4233f0333b081a1f412689f65f441eb9419df4cdce71b590c5766b59634b4ff",
      "topup-04-p3.svg": "48db827989b785f7dfe2939ac52e0ed099c7eb13b6b07ddfb6371a1dee4ecd40",
      "topup-04-correct.svg": "83ace19bd2b531fc40560748ed077a1ce419c0f2c40291055bb6dd73817cb7f3",
      "topup-04-incorrect.svg": "924d503c5cb42ad0a9b3c2f67b4890be03770ff1dda0a58c1f07389f0d3a8b72",
      "topup-05-p1.svg": "4d6c50d9ea3df2dec2181af9c0ab4bac43185ee3831284bdd262867acc98865c",
      "topup-05-p2.svg": "476d830d82acdfae2acb2e55093c3f9151f7753cc40fccb6cd2f2103443b167d",
      "topup-05-p3.svg": "a495f7fc4d6f46084cefd43ef3232373849069953a8bab59797e1ff798fbaa59",
      "topup-05-correct.svg": "9a90f22acac154bac702a8ea445a81b29c7d0b225144b83fdfd1c5ed37317283",
      "topup-05-incorrect.svg": "8778cbc9f36c0fa4aa00efdce9768f4227d0a3eaa9313652f5f5e9b1d9908e4c",
      "data.json": "1df6298903acc57c7a2855542098483a7c00271ff4ddfb2531c696d9ff6d1fbb"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-ic-topup-realistic-v1-review.json",
      "review_sha256": "0b58a6be95f7c6403f2352f4dcda1a78db0dac11cc248730f1d4aae288fe1522",
      "manifest": "docs/content/scenes-three-audiences/jp-ic-topup-realistic-2026-12-04/manifest.json",
      "manifest_sha256": "b914eae0ba7b713c49c3412e012f504ac4fd4a8366998ee07c2029e46985b3dd",
      "question_id": "ic-card-top-up.topup-05",
      "version_sha256": "ae560a673e5843b0bc72706dc54ef7d1e6aa5ebf19e29db0ea1017d2b27647c4",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "ic-card-top-up.topup-05",
      "short_id": "topup-05",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "languages": {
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
      "audio": [],
      "screens": [
        {
          "path": "topup-05-p1.svg",
          "source_sha256": "f41a7d0dc918509e1d048c6a8c9e2f9c63083973689dbb3f862d7abd36e000dc",
          "sha256": "4d6c50d9ea3df2dec2181af9c0ab4bac43185ee3831284bdd262867acc98865c",
          "map": {
            "A": "b",
            "B": "c",
            "C": "a"
          },
          "prompt": "残額 1,500円"
        },
        {
          "path": "topup-05-p2.svg",
          "source_sha256": "2ec7b38777aa27c24b16f962d6717a1bec996bbfe7660b12395cf8134b541b0c",
          "sha256": "476d830d82acdfae2acb2e55093c3f9151f7753cc40fccb6cd2f2103443b167d",
          "map": {
            "A": "a",
            "B": "c",
            "C": "b"
          },
          "prompt": "残高 ¥1,500"
        },
        {
          "path": "topup-05-p3.svg",
          "source_sha256": "25647aa311bf8808eac82e4fa193e0f2a80ba5d83a4487899f3c96c7c85fc3f8",
          "sha256": "a495f7fc4d6f46084cefd43ef3232373849069953a8bab59797e1ff798fbaa59",
          "map": {
            "A": "b",
            "B": "a",
            "C": "c"
          },
          "prompt": "チャージ後残高 1,500円"
        }
      ],
      "feedback": [
        {
          "phase": "correct",
          "path": "topup-05-correct.svg",
          "sha256": "9a90f22acac154bac702a8ea445a81b29c7d0b225144b83fdfd1c5ed37317283"
        },
        {
          "phase": "incorrect",
          "path": "topup-05-incorrect.svg",
          "sha256": "8778cbc9f36c0fa4aa00efdce9768f4227d0a3eaa9313652f5f5e9b1d9908e4c"
        }
      ],
      "version_sha256": "ae560a673e5843b0bc72706dc54ef7d1e6aa5ebf19e29db0ea1017d2b27647c4"
    },
    "data_sha256": "1df6298903acc57c7a2855542098483a7c00271ff4ddfb2531c696d9ff6d1fbb",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "21096cb3c3f14df9c422673c2c84479723fa49142790e9c57008500e3151d11d",
      "attendant.png": "a70200bdbdf11017ba2d2f1e07a8bb08145a147a661c5ebdba83e4b74e82072a",
      "index.html": "f400a2f5f1e43896b8ef24696b59eadc7d1ffcb086718ba123ab4155ca8cc12f",
      "app.js": "e0ab4945998c58c808b976a31af18406a1cd154abb621b270c940dd0446daccc",
      "topup-01-p1.svg": "3b8f1ac186003fa2cd404f537a220c6a92460629a46ab716b5560c502b4c6ae2",
      "topup-01-p2.svg": "ced6750466f5e43ed4103ef12c1a65b196a282275a20271c427110459a017717",
      "topup-01-p3.svg": "1e4a58acbacfd489841476c5282bb528d81d1ed0b420c62549ab3f1a9080a7c0",
      "topup-01-correct.svg": "06cd3b0a6460aeeb61a6ec92f95ad7d460d181e5e3b4a7118fe17f9efc9d0d7f",
      "topup-01-incorrect.svg": "03ae678fe06031c9ef3f0b3677784b8fe8d0f6b43ebef414b56d2dbe53f6b11e",
      "topup-02-p1.svg": "702c3ad6187a24e6fd2bc42b8374e9c295cd42703f672812a73e446723c044f1",
      "topup-02-p2.svg": "62e6d2881a4d276bc8fbe7333986a394e090f037f6629cce8728447a72aeb452",
      "topup-02-p3.svg": "55caad9d89bfc3ff42f42d03071aabe2b733a8ac731ce1c4afff7aa46adc880f",
      "topup-02-correct.svg": "e309738d28908b628fdc5333aba4440e1e7fc14223a2799bd087a7ce823d406c",
      "topup-02-incorrect.svg": "14acb96f9a9baf34034e79fe230dc7456d5e95aa085fa235bc894efa8264588b",
      "topup-03-p1.svg": "57331d18ffea4bacb911d9bd6cce125cc4179b176f454dd9b15aadcd82a1c564",
      "topup-03-p2.svg": "2c32f5282bf7d4648d8e7a40b85f17d4079d9fc810a2be2e1195a8dbedf9ebf1",
      "topup-03-p3.svg": "50a7e151a816595de173aafa4dd9539847e7f0f82c56dda5343d37fe59582dac",
      "topup-03-correct.svg": "a170f9ca14b779de564b63c3196d83db052d4a081f3eb7a4583a77a11dd7714f",
      "topup-03-incorrect.svg": "92d685f66463873abb4ccbf1ac11e00115efbb9f474a9fc5a907be479e204320",
      "topup-04-p1.svg": "16ea131fb49128ae82937eefb61b08b440e5574ce2f25d4e8dea7a7db9b64cb9",
      "topup-04-p2.svg": "c4233f0333b081a1f412689f65f441eb9419df4cdce71b590c5766b59634b4ff",
      "topup-04-p3.svg": "48db827989b785f7dfe2939ac52e0ed099c7eb13b6b07ddfb6371a1dee4ecd40",
      "topup-04-correct.svg": "83ace19bd2b531fc40560748ed077a1ce419c0f2c40291055bb6dd73817cb7f3",
      "topup-04-incorrect.svg": "924d503c5cb42ad0a9b3c2f67b4890be03770ff1dda0a58c1f07389f0d3a8b72",
      "topup-05-p1.svg": "4d6c50d9ea3df2dec2181af9c0ab4bac43185ee3831284bdd262867acc98865c",
      "topup-05-p2.svg": "476d830d82acdfae2acb2e55093c3f9151f7753cc40fccb6cd2f2103443b167d",
      "topup-05-p3.svg": "a495f7fc4d6f46084cefd43ef3232373849069953a8bab59797e1ff798fbaa59",
      "topup-05-correct.svg": "9a90f22acac154bac702a8ea445a81b29c7d0b225144b83fdfd1c5ed37317283",
      "topup-05-incorrect.svg": "8778cbc9f36c0fa4aa00efdce9768f4227d0a3eaa9313652f5f5e9b1d9908e4c",
      "data.json": "1df6298903acc57c7a2855542098483a7c00271ff4ddfb2531c696d9ff6d1fbb"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-ic-topup-realistic-v1-review.json",
      "review_sha256": "0b58a6be95f7c6403f2352f4dcda1a78db0dac11cc248730f1d4aae288fe1522",
      "manifest": "docs/content/scenes-three-audiences/jp-ic-topup-realistic-2026-12-04/manifest.json",
      "manifest_sha256": "b914eae0ba7b713c49c3412e012f504ac4fd4a8366998ee07c2029e46985b3dd",
      "question_id": "ic-card-top-up.topup-06",
      "version_sha256": "2dfa0b4cd645c4bfeb85ec8ce812acf8f9887ab39e28639162b670123daf5976",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "ic-card-top-up.topup-06",
      "short_id": "topup-06",
      "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
      "languages": {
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
      "audio": [
        {
          "text": "チャージは隣の機械でお願いします。",
          "path": "assets/audio-v3/topup-06-p1.mp3",
          "sha256": "c45621b7b8d320ce2efd09637b4dd63317fb95085357a13c61ef15bdc0bf1173"
        },
        {
          "text": "入金は隣の機械をご利用ください。",
          "path": "assets/audio-v3/topup-06-p2.mp3",
          "sha256": "3d00f2c51ee85bee763fdc5608f524e3c0385bea86594385754407c7708e63d6"
        },
        {
          "text": "チャージでしたら隣の機械をご利用ください。",
          "path": "final-mix-v1/mix/topup-06-p3.mp3",
          "sha256": "0c69afe522eadec90b7e4de60d90bbca0d4a784ad211c3ebcb045910f5066c42"
        },
        {
          "text": "隣の機械ですね。",
          "path": "assets/audio-v3/topup-06-reply.mp3",
          "sha256": "2db6c297366499c136da9a7424921565750a104e25cb9b33cfbba336215c6b7c"
        }
      ],
      "screens": [],
      "feedback": [],
      "version_sha256": "2dfa0b4cd645c4bfeb85ec8ce812acf8f9887ab39e28639162b670123daf5976"
    },
    "data_sha256": "1df6298903acc57c7a2855542098483a7c00271ff4ddfb2531c696d9ff6d1fbb",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "21096cb3c3f14df9c422673c2c84479723fa49142790e9c57008500e3151d11d",
      "attendant.png": "a70200bdbdf11017ba2d2f1e07a8bb08145a147a661c5ebdba83e4b74e82072a",
      "index.html": "f400a2f5f1e43896b8ef24696b59eadc7d1ffcb086718ba123ab4155ca8cc12f",
      "app.js": "e0ab4945998c58c808b976a31af18406a1cd154abb621b270c940dd0446daccc",
      "topup-01-p1.svg": "3b8f1ac186003fa2cd404f537a220c6a92460629a46ab716b5560c502b4c6ae2",
      "topup-01-p2.svg": "ced6750466f5e43ed4103ef12c1a65b196a282275a20271c427110459a017717",
      "topup-01-p3.svg": "1e4a58acbacfd489841476c5282bb528d81d1ed0b420c62549ab3f1a9080a7c0",
      "topup-01-correct.svg": "06cd3b0a6460aeeb61a6ec92f95ad7d460d181e5e3b4a7118fe17f9efc9d0d7f",
      "topup-01-incorrect.svg": "03ae678fe06031c9ef3f0b3677784b8fe8d0f6b43ebef414b56d2dbe53f6b11e",
      "topup-02-p1.svg": "702c3ad6187a24e6fd2bc42b8374e9c295cd42703f672812a73e446723c044f1",
      "topup-02-p2.svg": "62e6d2881a4d276bc8fbe7333986a394e090f037f6629cce8728447a72aeb452",
      "topup-02-p3.svg": "55caad9d89bfc3ff42f42d03071aabe2b733a8ac731ce1c4afff7aa46adc880f",
      "topup-02-correct.svg": "e309738d28908b628fdc5333aba4440e1e7fc14223a2799bd087a7ce823d406c",
      "topup-02-incorrect.svg": "14acb96f9a9baf34034e79fe230dc7456d5e95aa085fa235bc894efa8264588b",
      "topup-03-p1.svg": "57331d18ffea4bacb911d9bd6cce125cc4179b176f454dd9b15aadcd82a1c564",
      "topup-03-p2.svg": "2c32f5282bf7d4648d8e7a40b85f17d4079d9fc810a2be2e1195a8dbedf9ebf1",
      "topup-03-p3.svg": "50a7e151a816595de173aafa4dd9539847e7f0f82c56dda5343d37fe59582dac",
      "topup-03-correct.svg": "a170f9ca14b779de564b63c3196d83db052d4a081f3eb7a4583a77a11dd7714f",
      "topup-03-incorrect.svg": "92d685f66463873abb4ccbf1ac11e00115efbb9f474a9fc5a907be479e204320",
      "topup-04-p1.svg": "16ea131fb49128ae82937eefb61b08b440e5574ce2f25d4e8dea7a7db9b64cb9",
      "topup-04-p2.svg": "c4233f0333b081a1f412689f65f441eb9419df4cdce71b590c5766b59634b4ff",
      "topup-04-p3.svg": "48db827989b785f7dfe2939ac52e0ed099c7eb13b6b07ddfb6371a1dee4ecd40",
      "topup-04-correct.svg": "83ace19bd2b531fc40560748ed077a1ce419c0f2c40291055bb6dd73817cb7f3",
      "topup-04-incorrect.svg": "924d503c5cb42ad0a9b3c2f67b4890be03770ff1dda0a58c1f07389f0d3a8b72",
      "topup-05-p1.svg": "4d6c50d9ea3df2dec2181af9c0ab4bac43185ee3831284bdd262867acc98865c",
      "topup-05-p2.svg": "476d830d82acdfae2acb2e55093c3f9151f7753cc40fccb6cd2f2103443b167d",
      "topup-05-p3.svg": "a495f7fc4d6f46084cefd43ef3232373849069953a8bab59797e1ff798fbaa59",
      "topup-05-correct.svg": "9a90f22acac154bac702a8ea445a81b29c7d0b225144b83fdfd1c5ed37317283",
      "topup-05-incorrect.svg": "8778cbc9f36c0fa4aa00efdce9768f4227d0a3eaa9313652f5f5e9b1d9908e4c",
      "data.json": "1df6298903acc57c7a2855542098483a7c00271ff4ddfb2531c696d9ff6d1fbb"
    }
  }
]
```

## 12/03 校準及畫面原始收件

下列為指定題版的原始使用者收件及固定資料對照，收件清冊 SHA `95b7a7a52d07b4361b7a52c21048c0b1ee59acb8fa5a41624b702bcac719d3f8`。畫面決定僅所列版次與語言，不推及空白或未提供的畫面；題級記錄未記逐語檢視。既有較新決定優先；IC 04 原圖存在題前線索疑慮，後續中性畫面候選未採用，不因歷史收件解除風險。答後不得提前。

```json
[
  {
    "screen_receipt": {
      "tool": "cal-screen",
      "question_id": "ic-card-top-up.topup-01",
      "version_sha256": "c19ad6dd8667c5457564d37a72474500f602519e0b0a58c189c42b232157d3a9",
      "variant": 1,
      "locale": "zh-Hant",
      "status": "可採用",
      "claims": [
        {
          "record": {
            "version_sha256": "c19ad6dd8667c5457564d37a72474500f602519e0b0a58c189c42b232157d3a9",
            "question_id": "ic-card-top-up.topup-01",
            "variant": 1,
            "locale": "zh-Hant",
            "status": "accept",
            "notes": "",
            "updated_at": "2026-12-03T12:55:34.264Z"
          },
          "sources": [
            "tuji-cal-screen-state-review.json"
          ]
        }
      ]
    },
    "reviewed_screen_source": {
      "id": "ic-card-top-up.topup-01",
      "short": "topup-01",
      "locales": {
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
      "correct": "a",
      "variants": [
        {
          "id": "ic-card-top-up.topup-01.p1",
          "prompt": "チャージ",
          "image": "assets/ic-card-top-up-topup-01-p1.svg",
          "source": "screen-assets-v3/topup-01.screen1.svg",
          "source_sha256": "a0ecc93f56505afaa921a15cc4b4b82dd62bb0edb90af71cdd26a6b9be02993f",
          "image_sha256": "3b8f1ac186003fa2cd404f537a220c6a92460629a46ab716b5560c502b4c6ae2",
          "map": {
            "A": "b",
            "B": "a",
            "C": "c"
          }
        },
        {
          "id": "ic-card-top-up.topup-01.p2",
          "prompt": "入金（チャージ）",
          "image": "assets/ic-card-top-up-topup-01-p2.svg",
          "source": "screen-assets-v3/topup-01.screen2.svg",
          "source_sha256": "8a46857492ae0bab94023e85d4e2f73aa8284e879ceb53d34593dda13f49c4fd",
          "image_sha256": "ced6750466f5e43ed4103ef12c1a65b196a282275a20271c427110459a017717",
          "map": {
            "A": "c",
            "B": "b",
            "C": "a"
          }
        },
        {
          "id": "ic-card-top-up.topup-01.p3",
          "prompt": "チャージする",
          "image": "assets/ic-card-top-up-topup-01-p3.svg",
          "source": "screen-assets-v3/topup-01.screen3.svg",
          "source_sha256": "6b02ba3e91a013812bb12bd6d9df1c470b0bdd515490105dd9fb55da47ce8bb5",
          "image_sha256": "1e4a58acbacfd489841476c5282bb528d81d1ed0b420c62549ab3f1a9080a7c0",
          "map": {
            "A": "a",
            "B": "b",
            "C": "c"
          }
        }
      ],
      "transition": "進入金額選擇；未扣款"
    },
    "data_sha256": "98801a33ae16d5ce64def7ffe14628f8954a1d3eecf4d1f65f61dfefa5445414",
    "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "original_export_sha256": {
      "tuji-cal-screen-state-review.json": "e12e129a61f31b9a6b69d1173f8207f2fba317f67fc77928aa4283b4e5817b9e"
    }
  },
  {
    "screen_receipt": {
      "tool": "cal-screen",
      "question_id": "ic-card-top-up.topup-02",
      "version_sha256": "c19ad6dd8667c5457564d37a72474500f602519e0b0a58c189c42b232157d3a9",
      "variant": 1,
      "locale": "zh-Hant",
      "status": "可採用",
      "claims": [
        {
          "record": {
            "version_sha256": "c19ad6dd8667c5457564d37a72474500f602519e0b0a58c189c42b232157d3a9",
            "question_id": "ic-card-top-up.topup-02",
            "variant": 1,
            "locale": "zh-Hant",
            "status": "accept",
            "notes": "",
            "updated_at": "2026-12-03T12:50:16.765Z"
          },
          "sources": [
            "tuji-cal-screen-state-review.json"
          ]
        }
      ]
    },
    "reviewed_screen_source": {
      "id": "ic-card-top-up.topup-02",
      "short": "topup-02",
      "locales": {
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
      "correct": "a",
      "variants": [
        {
          "id": "ic-card-top-up.topup-02.p1",
          "prompt": "1,000円",
          "image": "assets/ic-card-top-up-topup-02-p1.svg",
          "source": "screen-assets-v3/topup-02.screen1.svg",
          "source_sha256": "37be2b2f9ed7c85ce3ba2fc0a52ebbb26743163f49dfb9b4c7f497e86fe9b190",
          "image_sha256": "702c3ad6187a24e6fd2bc42b8374e9c295cd42703f672812a73e446723c044f1",
          "map": {
            "A": "c",
            "B": "b",
            "C": "a"
          }
        },
        {
          "id": "ic-card-top-up.topup-02.p2",
          "prompt": "￥1,000",
          "image": "assets/ic-card-top-up-topup-02-p2.svg",
          "source": "screen-assets-v3/topup-02.screen2.svg",
          "source_sha256": "2c926b3052e5a2753d26dd7114974aeb3db5505d6f2901f5d99770281f1a626f",
          "image_sha256": "62e6d2881a4d276bc8fbe7333986a394e090f037f6629cce8728447a72aeb452",
          "map": {
            "A": "a",
            "B": "b",
            "C": "c"
          }
        },
        {
          "id": "ic-card-top-up.topup-02.p3",
          "prompt": "1,000 円をチャージ",
          "image": "assets/ic-card-top-up-topup-02-p3.svg",
          "source": "screen-assets-v3/topup-02.screen3.svg",
          "source_sha256": "dc842a5ca9ea352e47df3e2182669a60fd7706203e2a82c7f85956c2f13f13c3",
          "image_sha256": "55caad9d89bfc3ff42f42d03071aabe2b733a8ac731ce1c4afff7aa46adc880f",
          "map": {
            "A": "c",
            "B": "a",
            "C": "b"
          }
        }
      ],
      "transition": "顯示應投入 1,000 円"
    },
    "data_sha256": "98801a33ae16d5ce64def7ffe14628f8954a1d3eecf4d1f65f61dfefa5445414",
    "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "original_export_sha256": {
      "tuji-cal-screen-state-review.json": "e12e129a61f31b9a6b69d1173f8207f2fba317f67fc77928aa4283b4e5817b9e"
    }
  },
  {
    "screen_receipt": {
      "tool": "cal-screen",
      "question_id": "ic-card-top-up.topup-04",
      "version_sha256": "c19ad6dd8667c5457564d37a72474500f602519e0b0a58c189c42b232157d3a9",
      "variant": 1,
      "locale": "zh-Hant",
      "status": "可採用",
      "claims": [
        {
          "record": {
            "version_sha256": "c19ad6dd8667c5457564d37a72474500f602519e0b0a58c189c42b232157d3a9",
            "question_id": "ic-card-top-up.topup-04",
            "variant": 1,
            "locale": "zh-Hant",
            "status": "accept",
            "notes": "",
            "updated_at": "2026-12-03T12:50:13.999Z"
          },
          "sources": [
            "tuji-cal-screen-state-review.json"
          ]
        }
      ]
    },
    "reviewed_screen_source": {
      "id": "ic-card-top-up.topup-04",
      "short": "topup-04",
      "locales": {
        "zh-Hant": {
          "before": "你正在使用交通卡加值機，請閱讀畫面並選擇下一步。",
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
          "after_feedback": "示例中卡片已到出口且沒有找零；請取回卡片。"
        },
        "zh-Hans": {
          "before": "你正在使用交通卡充值机，请阅读屏幕并选择下一步。",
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
          "after_feedback": "示例中卡片已到出口且没有找零；取回卡片，画面保留完成摘要。"
        },
        "en": {
          "before": "You are using a travel-card top-up machine. Read the screen and choose the next step.",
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
          "after_feedback": "In this example, the card is at the outlet and there is no change. Take the card; the completion summary remains visible."
        }
      },
      "correct": "a",
      "variants": [
        {
          "id": "ic-card-top-up.topup-04.p1",
          "prompt": "カードをお取りください",
          "image": "assets/ic-card-top-up-topup-04-p1.svg",
          "source": "screen-assets-v3/topup-04.screen1.svg",
          "source_sha256": "215a3035d11776885825a6fdf3a24ff05b4a94ecb8053444c507a2e3b76eed79",
          "image_sha256": "16ea131fb49128ae82937eefb61b08b440e5574ce2f25d4e8dea7a7db9b64cb9",
          "map": {
            "A": "c",
            "B": "a",
            "C": "b"
          }
        },
        {
          "id": "ic-card-top-up.topup-04.p2",
          "prompt": "カードをお受け取りください",
          "image": "assets/ic-card-top-up-topup-04-p2.svg",
          "source": "screen-assets-v3/topup-04.screen2.svg",
          "source_sha256": "505af5c6484fc0448aee2a46a0f19a07347d4ae0233aca93316aa65074371cf4",
          "image_sha256": "c4233f0333b081a1f412689f65f441eb9419df4cdce71b590c5766b59634b4ff",
          "map": {
            "A": "b",
            "B": "c",
            "C": "a"
          }
        },
        {
          "id": "ic-card-top-up.topup-04.p3",
          "prompt": "カードを取ってください",
          "image": "assets/ic-card-top-up-topup-04-p3.svg",
          "source": "screen-assets-v3/topup-04.screen3.svg",
          "source_sha256": "060b333716ba1ca3591517c5b94ea206b350ad2c1cde0ff5d197ff9d006959fe",
          "image_sha256": "48db827989b785f7dfe2939ac52e0ed099c7eb13b6b07ddfb6371a1dee4ecd40",
          "map": {
            "A": "a",
            "B": "c",
            "C": "b"
          }
        }
      ],
      "transition": "卡片取走，保留完成摘要"
    },
    "data_sha256": "98801a33ae16d5ce64def7ffe14628f8954a1d3eecf4d1f65f61dfefa5445414",
    "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "original_export_sha256": {
      "tuji-cal-screen-state-review.json": "e12e129a61f31b9a6b69d1173f8207f2fba317f67fc77928aa4283b4e5817b9e"
    }
  },
  {
    "screen_receipt": {
      "tool": "cal-screen",
      "question_id": "ic-card-top-up.topup-05",
      "version_sha256": "c19ad6dd8667c5457564d37a72474500f602519e0b0a58c189c42b232157d3a9",
      "variant": 1,
      "locale": "zh-Hant",
      "status": "可採用",
      "claims": [
        {
          "record": {
            "version_sha256": "c19ad6dd8667c5457564d37a72474500f602519e0b0a58c189c42b232157d3a9",
            "question_id": "ic-card-top-up.topup-05",
            "variant": 1,
            "locale": "zh-Hant",
            "status": "accept",
            "notes": "",
            "updated_at": "2026-12-03T12:50:26.349Z"
          },
          "sources": [
            "tuji-cal-screen-state-review.json"
          ]
        }
      ]
    },
    "reviewed_screen_source": {
      "id": "ic-card-top-up.topup-05",
      "short": "topup-05",
      "locales": {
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
      "correct": "a",
      "variants": [
        {
          "id": "ic-card-top-up.topup-05.p1",
          "prompt": "残額 1,500円",
          "image": "assets/ic-card-top-up-topup-05-p1.svg",
          "source": "screen-assets-v3/topup-05.screen1.svg",
          "source_sha256": "f41a7d0dc918509e1d048c6a8c9e2f9c63083973689dbb3f862d7abd36e000dc",
          "image_sha256": "4d6c50d9ea3df2dec2181af9c0ab4bac43185ee3831284bdd262867acc98865c",
          "map": {
            "A": "b",
            "B": "c",
            "C": "a"
          }
        },
        {
          "id": "ic-card-top-up.topup-05.p2",
          "prompt": "残高 ¥1,500",
          "image": "assets/ic-card-top-up-topup-05-p2.svg",
          "source": "screen-assets-v3/topup-05.screen2.svg",
          "source_sha256": "2ec7b38777aa27c24b16f962d6717a1bec996bbfe7660b12395cf8134b541b0c",
          "image_sha256": "476d830d82acdfae2acb2e55093c3f9151f7753cc40fccb6cd2f2103443b167d",
          "map": {
            "A": "a",
            "B": "c",
            "C": "b"
          }
        },
        {
          "id": "ic-card-top-up.topup-05.p3",
          "prompt": "チャージ後残高 1,500円",
          "image": "assets/ic-card-top-up-topup-05-p3.svg",
          "source": "screen-assets-v3/topup-05.screen3.svg",
          "source_sha256": "25647aa311bf8808eac82e4fa193e0f2a80ba5d83a4487899f3c96c7c85fc3f8",
          "image_sha256": "a495f7fc4d6f46084cefd43ef3232373849069953a8bab59797e1ff798fbaa59",
          "map": {
            "A": "b",
            "B": "a",
            "C": "c"
          }
        }
      ],
      "transition": "標出餘額 1,500 円；文字應與數值一致"
    },
    "data_sha256": "98801a33ae16d5ce64def7ffe14628f8954a1d3eecf4d1f65f61dfefa5445414",
    "source_sha256": "c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0",
    "original_export_sha256": {
      "tuji-cal-screen-state-review.json": "e12e129a61f31b9a6b69d1173f8207f2fba317f67fc77928aa4283b4e5817b9e"
    }
  }
]
```
