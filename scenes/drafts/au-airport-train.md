# 機場進城搭火車 — au-airport-train

**校準整合基底，非執行資料。** 來源 `DO-NOT-SHIP-calibration-integrated-v2.json` SHA `b82c894368c07834cfcc3f2aeccefeb2660bed8579405c1a3b1b7cd1f4666c6a`；舊題前、較新視覺及使用者決定須逐題比對，不能由此反向覆蓋。包含內部前提和答案，時序、音畫、權利、圖鑑及原生 App 待核；既有免重聽保留原範圍。

```json
{
  "scene_id": "au-airport-train",
  "title": "機場進城搭火車",
  "destination": "澳洲",
  "location": "雪梨機場及 Opal 網絡示意",
  "learning_language": "en-AU",
  "explanation_languages": [
    "zh-Hant",
    "zh-Hans"
  ],
  "primary_audience": "旅遊",
  "additional_audiences": [
    "留學生",
    "打工度假"
  ],
  "access": "lifetime",
  "user_role": "乘客",
  "speaker_or_device": "站務員或閘門",
  "premise_internal": "永久會員，加標留學生及打工度假。從 Sydney International Airport 站進站，持同一張可用的成人非接觸式卡，虛構目的地為 Parramatta；04 題以站務員指示 Central 換車為示例，不宣稱固定班次或免過閘動線。Sydney Metro、Sydney Trains、NSW TrainLink Intercity 相互轉乘如須通過閘線，則依現場指示使用同一卡或裝置感應；最終出站也須感應。列車路線及班次出發前須查官方行程；閘門文案為示意而非真實複製。站務員／顯示器角色分別標示；en-AU 試聽聲音見 [素材核對](assets/README.md)，母語審聽待完成。資料來源 [Transport for NSW 機場交通](https://transportnsw.info/travel-info/airport-travel/getting-to-from-sydney-airport)、[轉乘感應](https://transportnsw.info/tickets-fares/fares/tapping-on-tapping-off)、[Opal benefits](https://transportnsw.info/tickets-fares/fares/opal-benefits)（2026-11-28 查閱）。A 批交通卡澳洲圖片與英文詞條 ID 均待核。畫面均需三個等義示意版面。"
}
```
## au-airport-train.airport-01

```json
{
  "question_id_candidate": "au-airport-train.airport-01",
  "legacy_short_id": "airport-01",
  "speaker": "station_attendant",
  "situation_internal": "站務員說入站感應",
  "understanding_and_response_internal_zh_hant": "在讀卡機感應卡｜進站 tap on。",
  "explanation_after_zh_hans": "用卡在读卡器感应进站。",
  "explanation_after_en_for_ja": null,
  "learner_facing": {
    "zh-Hant": {
      "before": "持可用卡在進站閘門前",
      "choices": [
        {
          "id": "a",
          "text": "卡碰讀卡機進站"
        },
        {
          "id": "b",
          "text": "投現金入閘門"
        },
        {
          "id": "c",
          "text": "在售票機取回護照"
        }
      ],
      "after_feedback": "請用卡在讀卡機感應進站。"
    },
    "zh-Hans": {
      "before": "你持卡站在进站闸机前。",
      "prompt": "听站务员指示。",
      "choices": [
        {
          "id": "a",
          "text": "卡碰读卡器进站"
        },
        {
          "id": "b",
          "text": "投现金入闸机"
        },
        {
          "id": "c",
          "text": "在售票机取回护照"
        }
      ],
      "after_feedback": "用卡碰读卡器进站；仅为示意，不会扣款。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "示意 tap on，不扣款",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "au-airport-train.airport-01.p1",
      "mode": "audio",
      "text": "Tap your card to enter.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/airport-01-p1.mp3",
        "sha256": "feeb6266ff3d7d267bbffd0f4a645b1e8ce62a64aed788a9a3c50696230196eb"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-airport-train.airport-01.p2",
      "mode": "audio",
      "text": "Please tap on at the gate.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/airport-01-p2.mp3",
        "sha256": "a5c9632c8327f253e92b29b4664eb031987225422a26e4842aa412cd867543f9"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-airport-train.airport-01.p3",
      "mode": "audio",
      "text": "Tap your card at the reader to go in.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "final-mix-v1/mix/airport-01-p3.mp3",
        "sha256": "30d7d7e89197be5cb2a52e15c3b6e469d1a9d23acee00917fee9dc2071bf07f0"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": null,
  "screen_feedback": [],
  "atlas": {
    "direction": "zh-en",
    "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
    "status": "conditional_only_not_formal_binding",
    "recommended": [],
    "conditional": [
      {
        "id": "transit-ic-card",
        "target_word": "Opal card",
        "kind_or_condition": "僅畫面／文字明確另示 Opal 是一個可用例子時"
      }
    ],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [],
    "condition": "英文詞條為 Opal card，本題也允許銀行卡或裝置，不可無條件連結。",
    "reviewed_judgement": "**不宜無條件連結原候選；需確認語境**",
    "reviewed_rationale": "英文方向 `transit-ic-card` 的實際主詞是 `Opal card`，但本題允許可用的非接觸式銀行卡／裝置，不能說所有卡都是 Opal。若畫面／文字明確另示 Opal 作一個可用例子才可討論連結。`ticket-gate` 是閘門不是卡，且其雪梨圖待核。",
    "previous_v5_candidate_ids": [
      "transit-ic-card"
    ],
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
## au-airport-train.airport-02

```json
{
  "question_id_candidate": "au-airport-train.airport-02",
  "legacy_short_id": "airport-02",
  "speaker": "station_attendant",
  "situation_internal": "本例同一張成人非接觸卡本週首次在機場站進出閘；內部計費前提為本趟須付站費，答題前不得直接顯示此結果",
  "understanding_and_response_internal_zh_hant": "I understand.｜此例站費加於車資；實際扣款受站費每週上限及其他條件影響。",
  "explanation_after_zh_hans": "在这个例子中，机场车站使用费另加于车费。机场站通常另收使用费，但实际扣款会受适用的车站费每周上限及其他条件影响；请查询出发当天的官方信息。",
  "explanation_after_en_for_ja": null,
  "learner_facing": {
    "zh-Hant": {
      "before": "本例使用成人非接觸式卡，這張卡本週首次在機場站進出閘。聽站務員說明費用，選擇意思。",
      "choices": [
        {
          "id": "a",
          "text": "這趟的機場站費另加於車資"
        },
        {
          "id": "b",
          "text": "這趟的站費已包含於車資"
        },
        {
          "id": "c",
          "text": "這趟完全不收車資"
        }
      ],
      "after_feedback": "此例機場站費另加於車資；實際扣款受每週上限等條件影響。"
    },
    "zh-Hans": {
      "before": "本例使用成人非接触式卡，这张卡本周首次在机场站进出闸。",
      "prompt": "听站务员说明费用。",
      "choices": [
        {
          "id": "a",
          "text": "这趟的机场站费另加于车费"
        },
        {
          "id": "b",
          "text": "这趟的车站费已包含于车费"
        },
        {
          "id": "c",
          "text": "这趟完全不收车费"
        }
      ],
      "after_feedback": "此例站费另加于车费；实际扣款受每周上限及其他条件影响。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "顯示額外 station access fee；不指定金額",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "au-airport-train.airport-02.p1",
      "mode": "audio",
      "text": "For this trip, there's a station access fee on top of the train fare.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "ambient-candidates/airport02-facts-v3/airport-02-p1-facts-v3-voice.mp3",
        "sha256": "37e9e432bb896d56d7abbaa5ca827ee8c293103151c636eff80585524ba19b70"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-airport-train.airport-02.p2",
      "mode": "audio",
      "text": "For your trip, the airport station fee is extra to the train fare.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "ambient-candidates/airport02-facts-v3/airport-02-p2-facts-v3-voice.mp3",
        "sha256": "a1ac14821efc4d429d4fd2f696e15734a96b813aff93af0093e476f12add1eae"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-airport-train.airport-02.p3",
      "mode": "audio",
      "text": "This trip also has an airport station access fee on top of the fare.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "final-mix-v1/mix/airport-02-p3.mp3",
        "sha256": "0445775745823677298f4702e1ad241847d37f7b8910126b5e34689a00d27621"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "I understand.",
    "audio": {
      "path": "assets/audio-v3/airport-02-reply.mp3",
      "sha256": "0e6e41db5bfd7de8ca720df0b90bab6790f107d166eb5dfaa5eb989fb5c3dbf4"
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
      "station access fee",
      "airport station fee"
    ],
    "condition": "機場站附加費不是一般票價，保留每週上限與本題適用前提。",
    "reviewed_judgement": "**確切詞頭缺口（限快照）／需確認**：`station access fee`、`airport station fee`",
    "reviewed_rationale": "兩個精確英文主詞未見；它是特定機場站附加費，不等於一般車票或票價。每週上限及本題應付條件仍須依 v5 說明。",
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
  "localized_ja_before_review_candidate": "この成人用の非接触カードを使い、今週初めて空港駅の改札を通ります。駅員の料金説明を聞き、意味を選んでください。"
}
```
## au-airport-train.airport-03

```json
{
  "question_id_candidate": "au-airport-train.airport-03",
  "legacy_short_id": "airport-03",
  "speaker": "station_attendant",
  "situation_internal": "站務員問目的地；虛構目的地 Parramatta",
  "understanding_and_response_internal_zh_hant": "Parramatta.｜回答目的站。",
  "explanation_after_zh_hans": "回答虚构行程的目的站 Parramatta。",
  "explanation_after_en_for_ja": null,
  "learner_facing": {
    "zh-Hant": {
      "before": "目標目的地已顯示 Parramatta",
      "choices": [
        {
          "id": "a",
          "text": "Parramatta"
        },
        {
          "id": "b",
          "text": "Central"
        },
        {
          "id": "c",
          "text": "Airport"
        }
      ],
      "after_feedback": "此例目的地是 Parramatta。"
    },
    "zh-Hans": {
      "before": "画面显示目的地 Parramatta。",
      "prompt": "听问题，选择目的地。",
      "choices": [
        {
          "id": "a",
          "text": "Parramatta"
        },
        {
          "id": "b",
          "text": "Central"
        },
        {
          "id": "c",
          "text": "Airport"
        }
      ],
      "after_feedback": "回答 Parramatta。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "顯示 Parramatta 回答",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "au-airport-train.airport-03.p1",
      "mode": "audio",
      "text": "Where are you travelling to?",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/airport-03-p1.mp3",
        "sha256": "d07d6ffaca7f24e1ed62ee4d3706e0ad69ec558cc9fe5566ea18b2ec94518fea"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-airport-train.airport-03.p2",
      "mode": "audio",
      "text": "Which station are you going to?",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/airport-03-p2.mp3",
        "sha256": "684a3a186cbf3dd79c1eb4e7f97424d5ac8e6e52eb966f61999176e1970a0421"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-airport-train.airport-03.p3",
      "mode": "audio",
      "text": "Where would you like to go?",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "final-mix-v1/mix/airport-03-p3.mp3",
        "sha256": "039cc1ee517040eb4139609af992373efa244c2209aec6d0fe9945c6f14b653d"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "Parramatta.",
    "audio": {
      "path": "assets/audio-v3/airport-03-reply.mp3",
      "sha256": "f7129f521b9af02aa1bfd52cdb88419d22d230133a966295a2d7830514bb8a4b"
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
        "id": "station",
        "target_word": "station",
        "kind_or_condition": "direct"
      }
    ],
    "conditional": [],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [],
    "condition": "歷史圖片非內容定址，目前遠端位元及雪梨外觀未確認。",
    "reviewed_judgement": "**可建議連結，圖片待確認**：`station`",
    "reviewed_rationale": "p2 問 `Which station`，詞頭 `station` 語義相符；來源圖只有非內容定址歷史版本，不能宣稱已核實現行或雪梨機場站外觀。",
    "previous_v5_candidate_ids": [
      "station"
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
## au-airport-train.airport-04

```json
{
  "question_id_candidate": "au-airport-train.airport-04",
  "legacy_short_id": "airport-04",
  "speaker": "station_attendant",
  "situation_internal": "虛構行程安排在 Central 換車，具體班次及動線待查；站務員指 Central 換車",
  "understanding_and_response_internal_zh_hant": "Change at Central.｜依此例站務員指示在 Central 轉車；實際班次與路線請查當日官方資訊。",
  "explanation_after_zh_hans": "这个练习的站务员指示在 Central 换车；实际班次与路线可能不同，出发前请查询官方行程。",
  "explanation_after_en_for_ja": null,
  "learner_facing": {
    "zh-Hant": {
      "before": "目的地是 Parramatta；你向站務員詢問轉乘。聽指示，選擇換車地點。",
      "choices": [
        {
          "id": "a",
          "text": "在 Central 換車"
        },
        {
          "id": "b",
          "text": "在 Central 出站結束行程"
        },
        {
          "id": "c",
          "text": "在機場原地等候"
        }
      ],
      "after_feedback": "此例請在 Central 換車；實際行程請查官方資訊。"
    },
    "zh-Hans": {
      "before": "目的地是 Parramatta；你向站务员询问换乘。听指示，选择换车地点。",
      "prompt": "听指示，选择换车地点。",
      "choices": [
        {
          "id": "a",
          "text": "在 Central 换车"
        },
        {
          "id": "b",
          "text": "在 Central 出站结束行程"
        },
        {
          "id": "c",
          "text": "在机场原地等候"
        }
      ],
      "after_feedback": "本例在 Central 换车；出发前须查看实际行程。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "顯示 Change at Central；須查即時行程",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "au-airport-train.airport-04.p1",
      "mode": "audio",
      "text": "Change trains at Central.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/airport-04-p1.mp3",
        "sha256": "3c669cabb52c5044f9001777561a17e328eb3ae29effa06e5d2c2952ae750480"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-airport-train.airport-04.p2",
      "mode": "audio",
      "text": "You'll need to change at Central.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/airport-04-p2.mp3",
        "sha256": "0f5f3b16e57f55ca2d788e19dae5446281c1bb4b4d8d577a22353a1c106108ee"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-airport-train.airport-04.p3",
      "mode": "audio",
      "text": "At Central, transfer to the other train.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "final-mix-v1/mix/airport-04-p3.mp3",
        "sha256": "876ead92348ea23efb95c77acbb491e28e151580c11740cc4106c616f6b77e86"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": {
    "text": "Change at Central.",
    "audio": {
      "path": "assets/audio-v3/airport-04-reply.mp3",
      "sha256": "32255efb2f3baac5dcac687fdd64d5b50acde6513114d49643ebbf5fb8c67f47"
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
        "id": "train",
        "target_word": "train",
        "kind_or_condition": "context"
      }
    ],
    "conditional": [],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [],
    "condition": "一般火車不等於轉乘；歷史圖片未確認 Sydney T8，列在地相依。",
    "reviewed_judgement": "**可建議語境連結，圖片待確認**：`train`",
    "reviewed_rationale": "換車發話明說 trains；詞頭為一般火車，不表示它解釋轉乘。歷史圖片未證明對應 Sydney T8，須先解決在地圖相依，不能直接當已確認的機場線車型。",
    "previous_v5_candidate_ids": [
      "train"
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
## au-airport-train.airport-05

```json
{
  "question_id_candidate": "au-airport-train.airport-05",
  "legacy_short_id": "airport-05",
  "speaker": "station_attendant",
  "situation_internal": "到達最終目的站，站務員提醒",
  "understanding_and_response_internal_zh_hant": "用入站同一張卡感應出站｜離開目的站時用同一卡或裝置感應；在 Sydney Metro、Sydney Trains、NSW TrainLink Intercity 之間轉乘，如需通過閘線也依現場指示感應。",
  "explanation_after_zh_hans": "离开目的站时使用进站相同的卡或设备感应；在 Sydney Metro、Sydney Trains、NSW TrainLink Intercity 之间换乘时，如需通过闸线，也应依现场指示感应。",
  "explanation_after_en_for_ja": null,
  "learner_facing": {
    "zh-Hant": {
      "before": "到最終目的地閘門；卡與進站相同",
      "choices": [
        {
          "id": "a",
          "text": "用同一卡感應出站"
        },
        {
          "id": "b",
          "text": "換另一張卡"
        },
        {
          "id": "c",
          "text": "不感應直接離站"
        }
      ],
      "after_feedback": "出站時請使用與進站相同的卡或裝置感應。"
    },
    "zh-Hans": {
      "before": "你已到最终目的地的闸机，手上是进站使用的同一张卡。",
      "prompt": "听提醒，选择出站方式。",
      "choices": [
        {
          "id": "a",
          "text": "用同一卡感应出站"
        },
        {
          "id": "b",
          "text": "换另一张卡"
        },
        {
          "id": "c",
          "text": "不感应直接离站"
        }
      ],
      "after_feedback": "用同一卡感应出站；需要通过其他闸线时也应依指示感应。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "示意 tap off；不聲稱所有轉乘都不用感應",
    "rendering_rule": "Choices use stable IDs; shuffle independently of correctness."
  },
  "variants": [
    {
      "id": "au-airport-train.airport-05.p1",
      "mode": "audio",
      "text": "Remember to tap off when you leave the station.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/airport-05-p1.mp3",
        "sha256": "9ba2571d65165a0603224f92afd5e36867bee46d8aa631fc6b3bc618c3d99bc9"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-airport-train.airport-05.p2",
      "mode": "audio",
      "text": "Tap off at the exit gate.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "assets/audio-v3/airport-05-p2.mp3",
        "sha256": "3276586bdceeb9181828f8c9ab7091c0759f64946cadec9b5fd0434c70fa04f3"
      },
      "audio_status": "reviewed_draft_candidate"
    },
    {
      "id": "au-airport-train.airport-05.p3",
      "mode": "audio",
      "text": "Don't forget to tap off as you exit.",
      "voice": "en-AU-Chirp3-HD-Aoede",
      "language": "en-AU",
      "audio": {
        "path": "final-mix-v1/mix/airport-05-p3.mp3",
        "sha256": "8e69814db5fbc160511acdc8e84db438b84844498f5481347749ffa3dfe5f4a2"
      },
      "audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
    }
  ],
  "spoken_response": null,
  "screen_feedback": [],
  "atlas": {
    "direction": "zh-en",
    "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
    "status": "conditional_only_not_formal_binding",
    "recommended": [],
    "conditional": [
      {
        "id": "transit-ic-card",
        "target_word": "Opal card",
        "kind_or_condition": "僅畫面／文字明確另示 Opal 是一個可用例子時"
      }
    ],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [],
    "condition": "Opal 不等於所有銀行卡或裝置；同一卡或裝置感應。",
    "reviewed_judgement": "**不宜無條件連結原候選；需確認語境**",
    "reviewed_rationale": "同 airport-01：英文卡詞是 Opal，本題可用銀行卡或裝置且須同卡／裝置，不可只用 Opal 圖暗示唯一選項。",
    "previous_v5_candidate_ids": [
      "transit-ic-card"
    ],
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
## au-airport-train.airport-06

```json
{
  "question_id_candidate": "au-airport-train.airport-06",
  "legacy_short_id": "airport-06",
  "speaker": "screen",
  "situation_internal": "虛構進站閘門顯示需感應",
  "understanding_and_response_internal_zh_hant": "卡片碰讀卡機｜三版均是進站待感應畫面，非真實閘門文案。",
  "explanation_after_zh_hans": "示意闸机提示用卡感应进站。",
  "explanation_after_en_for_ja": null,
  "learner_facing": {
    "zh-Hant": {
      "before": "你持卡站在虛構的進站閘門前。請閱讀畫面並選擇下一步。",
      "choices": [
        {
          "id": "a",
          "text": "用卡感應進站"
        },
        {
          "id": "b",
          "text": "放入現金"
        },
        {
          "id": "c",
          "text": "按取消不進站"
        }
      ],
      "after_feedback": "請用卡感應進站。"
    },
    "zh-Hans": {
      "before": "你持卡站在虚构的进站闸机前。请阅读屏幕并选择下一步。",
      "prompt": "看提示，选择下一步。",
      "choices": [
        {
          "id": "a",
          "text": "用卡感应进站"
        },
        {
          "id": "b",
          "text": "放入现金"
        },
        {
          "id": "c",
          "text": "按取消不进站"
        }
      ],
      "after_feedback": "用卡感应进站；仅为示意，不会扣款。"
    }
  },
  "evaluation_internal": {
    "correct_choice_id": "a",
    "after_state_transition": "示意 tap on，不扣款",
    "rendering_rule": "Screen mockups are static review illustrations, not interactive; build accessible native controls using stable IDs and each variant position mapping; do not duplicate options."
  },
  "variants": [
    {
      "id": "au-airport-train.airport-06.p1",
      "mode": "screen",
      "text": "Tap on",
      "image": {
        "path": "screen-assets-v3/airport-06.screen1.svg",
        "sha256": "107146c7dfed624bdee05b04b2bbdd64b402d4cf5dfc8e3a3eca7f1fabcd5313"
      },
      "screen_position_to_choice_id": {
        "A": "a",
        "B": "c",
        "C": "b"
      },
      "screen_choice_text_by_position": {
        "A": "用卡感應進站",
        "B": "按取消不進站",
        "C": "放入現金"
      },
      "display_correct_position_internal": "A",
      "illustration_language": "zh-Hant UI with target language prompt",
      "screen_interactivity": "static_review_mockup_not_interactive; build accessible native controls and map their stable IDs",
      "screen_text_note": null
    },
    {
      "id": "au-airport-train.airport-06.p2",
      "mode": "screen",
      "text": "Tap card to enter",
      "image": {
        "path": "screen-assets-v3/airport-06.screen2.svg",
        "sha256": "d302d1de5bb020ebc4471b3452cd61bbc43145a79a02a269353c77492b1e7177"
      },
      "screen_position_to_choice_id": {
        "A": "b",
        "B": "a",
        "C": "c"
      },
      "screen_choice_text_by_position": {
        "A": "放入現金",
        "B": "用卡感應進站",
        "C": "按取消不進站"
      },
      "display_correct_position_internal": "B",
      "illustration_language": "zh-Hant UI with target language prompt",
      "screen_interactivity": "static_review_mockup_not_interactive; build accessible native controls and map their stable IDs",
      "screen_text_note": null
    },
    {
      "id": "au-airport-train.airport-06.p3",
      "mode": "screen",
      "text": "Please tap your card to enter",
      "image": {
        "path": "screen-assets-v3/airport-06.screen3.svg",
        "sha256": "a794f7c6f3a8e93aea0674cb89e31bb09039f8c5d852285e7f63232db1a2fbb4"
      },
      "screen_position_to_choice_id": {
        "A": "c",
        "B": "b",
        "C": "a"
      },
      "screen_choice_text_by_position": {
        "A": "按取消不進站",
        "B": "放入現金",
        "C": "用卡感應進站"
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
        "path": "screen-assets-v3/airport-06.correct.svg",
        "sha256": "3c971d731eda1affa237af4a60da5eaadef3e8bf70a332d33a71565e331a81ea"
      }
    },
    {
      "phase": "incorrect",
      "image": {
        "path": "screen-assets-v3/airport-06.incorrect.svg",
        "sha256": "0f28182577dd468187519e04e30e69ced889663f6c1d723234991a7f346e0144"
      }
    }
  ],
  "atlas": {
    "direction": "zh-en",
    "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
    "status": "reviewed_recommendation_not_formal_binding",
    "recommended": [
      {
        "id": "ticket-gate",
        "target_word": "ticket gate",
        "kind_or_condition": "context"
      }
    ],
    "conditional": [],
    "not_equivalent": [],
    "not_confirmed_for_purpose": [],
    "missing_exact_headwords_in_snapshot_only": [],
    "condition": "閘門詞條不翻譯感應動作；目前圖片位元與雪梨外觀未核。",
    "reviewed_judgement": "**可建議連結，圖片待確認**：`ticket-gate`",
    "reviewed_rationale": "題目前提及自繪螢幕即進站閘門；英文詞頭是 `ticket gate`，可表閘門而不是感應動作。當前圖的實際位元及雪梨外觀仍未確認。",
    "previous_v5_candidate_ids": [
      "ticket-gate"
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

## 機場站後續前提與阻擋

既有採用內容限定「同一卡本週首次進出機場站」及成人一週例子；不得把此例推為所有費率或流程。逐字最新接線未在此核實，保留上方原文並阻擋正式整合，須與 native-au-airport-accepted-content-handoff-2026-12-15 的固定版本逐欄對照。

## 後續已採用內容欄位映射（限定來源）

以下交接保留已採用繁簡前提及其他欄位；日文題前若標為候選仍待審，不把例子變為通則或真 App 功能。來源 field-mapping SHA `90236cdaab2a72c0fd11fb427c198214a5efc9b05b4d656064211a98639df95e`。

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
    "path": "native-au-airport-full-candidate-v2-2026-12-13/DO-NOT-SHIP-candidate/scene.json",
    "sha256": "fa1017ee3dc3b2e75fb4508b4fcc8b4b730d16427ab09317f7893b51ab904a7e",
    "evidence_sha256": "950287f2496b34e7375d46942f499e74c046793b290c5f854fb20e0e55d8ffff"
  },
  "scene_id": "au-airport-train",
  "questions": [
    {
      "question_id": "au-airport-train.airport-01",
      "speaker_source": "station_attendant",
      "speaker_mapping": "UNBOUND: do not assume runtime enum",
      "internal_case_not_preanswer": {
        "value": "站務員說入站感應",
        "source_pointer": "questions[0].situation_internal",
        "status": "internal only; do not render as before without independent mapping"
      },
      "accepted_field_maps": [
        {
          "candidate_target_for_comparison": "goal.zh-Hant",
          "value": "持可用卡在進站閘門前",
          "accepted_source_pointer": "scenes[au-airport-train].questions[0].learner_facing.zh-Hant.before",
          "baseline_value": "持可用卡在進站閘門前",
          "status": "content_mapping_only_not_runtime"
        },
        {
          "candidate_target_for_comparison": "explanation.zh-Hant",
          "value": "請用卡在讀卡機感應進站。",
          "accepted_source_pointer": "scenes[au-airport-train].questions[0].learner_facing.zh-Hant.after_feedback",
          "baseline_value": "請用卡在讀卡機感應進站。",
          "status": "content_mapping_only_not_runtime"
        },
        {
          "candidate_target_for_comparison": "goal.zh-Hans",
          "value": "你持卡站在进站闸机前。",
          "accepted_source_pointer": "scenes[au-airport-train].questions[0].learner_facing.zh-Hans.before",
          "baseline_value": "你持卡站在进站闸机前。",
          "status": "content_mapping_only_not_runtime"
        },
        {
          "candidate_target_for_comparison": "explanation.zh-Hans",
          "value": "用卡碰读卡器进站；仅为示意，不会扣款。",
          "accepted_source_pointer": "scenes[au-airport-train].questions[0].learner_facing.zh-Hans.after_feedback",
          "baseline_value": "用卡碰读卡器进站；仅为示意，不会扣款。",
          "status": "content_mapping_only_not_runtime"
        }
      ],
      "choice_ids": [
        "a",
        "b",
        "c"
      ],
      "correct_id": "a",
      "choices_zh_hant": [
        {
          "id": "a",
          "text": "卡碰讀卡機進站"
        },
        {
          "id": "b",
          "text": "投現金入閘門"
        },
        {
          "id": "c",
          "text": "在售票機取回護照"
        }
      ],
      "choices_zh_hans": [
        {
          "id": "a",
          "text": "卡碰读卡器进站"
        },
        {
          "id": "b",
          "text": "投现金入闸机"
        },
        {
          "id": "c",
          "text": "在售票机取回护照"
        }
      ],
      "after_state_internal": {
        "value": "示意 tap on，不扣款",
        "source_pointer": "questions[0].evaluation_internal.after_state_transition",
        "runtime_mapping": "UNBOUND"
      },
      "variants": [
        {
          "id": "au-airport-train.airport-01.p1",
          "mode": "audio",
          "text": "Tap your card to enter.",
          "source_pointer": "questions[0].variants[0]",
          "source_path": "assets/audio-v3/airport-01-p1.mp3",
          "sha256": "feeb6266ff3d7d267bbffd0f4a645b1e8ce62a64aed788a9a3c50696230196eb",
          "baseline_audio_path": "native-au-airport-full-candidate-v2-2026-12-13/DO-NOT-SHIP-candidate/audio/feeb6266ff3d7d267bbffd0f4a645b1e8ce62a64aed788a9a3c50696230196eb.mp3",
          "bytes_match": true,
          "source_audio_status": "reviewed_draft_candidate"
        },
        {
          "id": "au-airport-train.airport-01.p2",
          "mode": "audio",
          "text": "Please tap on at the gate.",
          "source_pointer": "questions[0].variants[1]",
          "source_path": "assets/audio-v3/airport-01-p2.mp3",
          "sha256": "a5c9632c8327f253e92b29b4664eb031987225422a26e4842aa412cd867543f9",
          "baseline_audio_path": "native-au-airport-full-candidate-v2-2026-12-13/DO-NOT-SHIP-candidate/audio/a5c9632c8327f253e92b29b4664eb031987225422a26e4842aa412cd867543f9.mp3",
          "bytes_match": true,
          "source_audio_status": "reviewed_draft_candidate"
        },
        {
          "id": "au-airport-train.airport-01.p3",
          "mode": "audio",
          "text": "Tap your card at the reader to go in.",
          "source_pointer": "questions[0].variants[2]",
          "source_path": "final-mix-v1/mix/airport-01-p3.mp3",
          "sha256": "30d7d7e89197be5cb2a52e15c3b6e469d1a9d23acee00917fee9dc2071bf07f0",
          "baseline_audio_path": "native-au-airport-full-candidate-v2-2026-12-13/DO-NOT-SHIP-candidate/audio/30d7d7e89197be5cb2a52e15c3b6e469d1a9d23acee00917fee9dc2071bf07f0.mp3",
          "bytes_match": true,
          "source_audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
        }
      ],
      "response": {
        "spoken_response": null,
        "baseline_action": {
          "zh-Hans": "在讀卡機感應卡｜進站 tap on。",
          "zh-Hant": "在讀卡機感應卡｜進站 tap on。"
        },
        "status": "old zh-Hans is source-copy placeholder; no accepted mapping inferred; UI timing unverified"
      },
      "native_wordIds_only_unverified": []
    },
    {
      "question_id": "au-airport-train.airport-02",
      "speaker_source": "station_attendant",
      "speaker_mapping": "UNBOUND: do not assume runtime enum",
      "internal_case_not_preanswer": {
        "value": "本例同一張成人非接觸卡本週首次在機場站進出閘；內部計費前提為本趟須付站費，答題前不得直接顯示此結果",
        "source_pointer": "questions[1].situation_internal",
        "status": "internal only; do not render as before without independent mapping"
      },
      "accepted_field_maps": [
        {
          "candidate_target_for_comparison": "goal.zh-Hant",
          "value": "本例使用成人非接觸式卡，這張卡本週首次在機場站進出閘。聽站務員說明費用，選擇意思。",
          "accepted_source_pointer": "scenes[au-airport-train].questions[1].learner_facing.zh-Hant.before",
          "baseline_value": "本例使用成人非接觸式卡，這週第一次由機場站搭乘。聽站務員說明費用，選擇意思。",
          "status": "content_mapping_only_not_runtime"
        },
        {
          "candidate_target_for_comparison": "explanation.zh-Hant",
          "value": "此例機場站費另加於車資；實際扣款受每週上限等條件影響。",
          "accepted_source_pointer": "scenes[au-airport-train].questions[1].learner_facing.zh-Hant.after_feedback",
          "baseline_value": "此例機場站費另加於車資；實際扣款受每週上限等條件影響。",
          "status": "content_mapping_only_not_runtime"
        },
        {
          "candidate_target_for_comparison": "goal.zh-Hans",
          "value": "本例使用成人非接触式卡，这张卡本周首次在机场站进出闸。",
          "accepted_source_pointer": "scenes[au-airport-train].questions[1].learner_facing.zh-Hans.before",
          "baseline_value": "本例使用成人非接触式卡，这周第一次从机场站乘车。",
          "status": "content_mapping_only_not_runtime"
        },
        {
          "candidate_target_for_comparison": "explanation.zh-Hans",
          "value": "此例站费另加于车费；实际扣款受每周上限及其他条件影响。",
          "accepted_source_pointer": "scenes[au-airport-train].questions[1].learner_facing.zh-Hans.after_feedback",
          "baseline_value": "此例站费另加于车费；实际扣款受每周上限及其他条件影响。",
          "status": "content_mapping_only_not_runtime"
        },
        {
          "candidate_target_for_comparison": "goal.ja",
          "value": "この成人用の非接触カードを使い、今週初めて空港駅の改札を通ります。駅員の料金説明を聞き、意味を選んでください。",
          "accepted_source_pointer": "scenes[au-airport-train].questions[1].localized_ja_before_review_candidate",
          "baseline_value": "成人用の非接触カードで、今週初めて空港駅から乗ります。駅員の料金説明を聞き、意味を選んでください。",
          "status": "review_candidate_only_not_final_ja_or_runtime"
        }
      ],
      "choice_ids": [
        "a",
        "b",
        "c"
      ],
      "correct_id": "a",
      "choices_zh_hant": [
        {
          "id": "a",
          "text": "這趟的機場站費另加於車資"
        },
        {
          "id": "b",
          "text": "這趟的站費已包含於車資"
        },
        {
          "id": "c",
          "text": "這趟完全不收車資"
        }
      ],
      "choices_zh_hans": [
        {
          "id": "a",
          "text": "这趟的机场站费另加于车费"
        },
        {
          "id": "b",
          "text": "这趟的车站费已包含于车费"
        },
        {
          "id": "c",
          "text": "这趟完全不收车费"
        }
      ],
      "after_state_internal": {
        "value": "顯示額外 station access fee；不指定金額",
        "source_pointer": "questions[1].evaluation_internal.after_state_transition",
        "runtime_mapping": "UNBOUND"
      },
      "variants": [
        {
          "id": "au-airport-train.airport-02.p1",
          "mode": "audio",
          "text": "For this trip, there's a station access fee on top of the train fare.",
          "source_pointer": "questions[1].variants[0]",
          "source_path": "ambient-candidates/airport02-facts-v3/airport-02-p1-facts-v3-voice.mp3",
          "sha256": "37e9e432bb896d56d7abbaa5ca827ee8c293103151c636eff80585524ba19b70",
          "baseline_audio_path": "native-au-airport-full-candidate-v2-2026-12-13/DO-NOT-SHIP-candidate/audio/37e9e432bb896d56d7abbaa5ca827ee8c293103151c636eff80585524ba19b70.mp3",
          "bytes_match": true,
          "source_audio_status": "reviewed_draft_candidate"
        },
        {
          "id": "au-airport-train.airport-02.p2",
          "mode": "audio",
          "text": "For your trip, the airport station fee is extra to the train fare.",
          "source_pointer": "questions[1].variants[1]",
          "source_path": "ambient-candidates/airport02-facts-v3/airport-02-p2-facts-v3-voice.mp3",
          "sha256": "a1ac14821efc4d429d4fd2f696e15734a96b813aff93af0093e476f12add1eae",
          "baseline_audio_path": "native-au-airport-full-candidate-v2-2026-12-13/DO-NOT-SHIP-candidate/audio/a1ac14821efc4d429d4fd2f696e15734a96b813aff93af0093e476f12add1eae.mp3",
          "bytes_match": true,
          "source_audio_status": "reviewed_draft_candidate"
        },
        {
          "id": "au-airport-train.airport-02.p3",
          "mode": "audio",
          "text": "This trip also has an airport station access fee on top of the fare.",
          "source_pointer": "questions[1].variants[2]",
          "source_path": "final-mix-v1/mix/airport-02-p3.mp3",
          "sha256": "0445775745823677298f4702e1ad241847d37f7b8910126b5e34689a00d27621",
          "baseline_audio_path": "native-au-airport-full-candidate-v2-2026-12-13/DO-NOT-SHIP-candidate/audio/0445775745823677298f4702e1ad241847d37f7b8910126b5e34689a00d27621.mp3",
          "bytes_match": true,
          "source_audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
        }
      ],
      "response": {
        "text": "I understand.",
        "source_pointer": "questions[1].spoken_response",
        "source_audio_path": "assets/audio-v3/airport-02-reply.mp3",
        "audio_sha256": "0e6e41db5bfd7de8ca720df0b90bab6790f107d166eb5dfaa5eb989fb5c3dbf4",
        "baseline_audio_path": "native-au-airport-full-candidate-v2-2026-12-13/DO-NOT-SHIP-candidate/audio/0e6e41db5bfd7de8ca720df0b90bab6790f107d166eb5dfaa5eb989fb5c3dbf4.mp3",
        "bytes_match": true,
        "ui_translation_and_timing": "UNBOUND"
      },
      "native_wordIds_only_unverified": []
    },
    {
      "question_id": "au-airport-train.airport-03",
      "speaker_source": "station_attendant",
      "speaker_mapping": "UNBOUND: do not assume runtime enum",
      "internal_case_not_preanswer": {
        "value": "站務員問目的地；虛構目的地 Parramatta",
        "source_pointer": "questions[2].situation_internal",
        "status": "internal only; do not render as before without independent mapping"
      },
      "accepted_field_maps": [
        {
          "candidate_target_for_comparison": "goal.zh-Hant",
          "value": "目標目的地已顯示 Parramatta",
          "accepted_source_pointer": "scenes[au-airport-train].questions[2].learner_facing.zh-Hant.before",
          "baseline_value": "目標目的地已顯示 Parramatta",
          "status": "content_mapping_only_not_runtime"
        },
        {
          "candidate_target_for_comparison": "explanation.zh-Hant",
          "value": "此例目的地是 Parramatta。",
          "accepted_source_pointer": "scenes[au-airport-train].questions[2].learner_facing.zh-Hant.after_feedback",
          "baseline_value": "此例目的地是 Parramatta。",
          "status": "content_mapping_only_not_runtime"
        },
        {
          "candidate_target_for_comparison": "goal.zh-Hans",
          "value": "画面显示目的地 Parramatta。",
          "accepted_source_pointer": "scenes[au-airport-train].questions[2].learner_facing.zh-Hans.before",
          "baseline_value": "画面显示目的地 Parramatta。",
          "status": "content_mapping_only_not_runtime"
        },
        {
          "candidate_target_for_comparison": "explanation.zh-Hans",
          "value": "回答 Parramatta。",
          "accepted_source_pointer": "scenes[au-airport-train].questions[2].learner_facing.zh-Hans.after_feedback",
          "baseline_value": "回答 Parramatta。",
          "status": "content_mapping_only_not_runtime"
        }
      ],
      "choice_ids": [
        "a",
        "b",
        "c"
      ],
      "correct_id": "a",
      "choices_zh_hant": [
        {
          "id": "a",
          "text": "Parramatta"
        },
        {
          "id": "b",
          "text": "Central"
        },
        {
          "id": "c",
          "text": "Airport"
        }
      ],
      "choices_zh_hans": [
        {
          "id": "a",
          "text": "Parramatta"
        },
        {
          "id": "b",
          "text": "Central"
        },
        {
          "id": "c",
          "text": "Airport"
        }
      ],
      "after_state_internal": {
        "value": "顯示 Parramatta 回答",
        "source_pointer": "questions[2].evaluation_internal.after_state_transition",
        "runtime_mapping": "UNBOUND"
      },
      "variants": [
        {
          "id": "au-airport-train.airport-03.p1",
          "mode": "audio",
          "text": "Where are you travelling to?",
          "source_pointer": "questions[2].variants[0]",
          "source_path": "assets/audio-v3/airport-03-p1.mp3",
          "sha256": "d07d6ffaca7f24e1ed62ee4d3706e0ad69ec558cc9fe5566ea18b2ec94518fea",
          "baseline_audio_path": "native-au-airport-full-candidate-v2-2026-12-13/DO-NOT-SHIP-candidate/audio/d07d6ffaca7f24e1ed62ee4d3706e0ad69ec558cc9fe5566ea18b2ec94518fea.mp3",
          "bytes_match": true,
          "source_audio_status": "reviewed_draft_candidate"
        },
        {
          "id": "au-airport-train.airport-03.p2",
          "mode": "audio",
          "text": "Which station are you going to?",
          "source_pointer": "questions[2].variants[1]",
          "source_path": "assets/audio-v3/airport-03-p2.mp3",
          "sha256": "684a3a186cbf3dd79c1eb4e7f97424d5ac8e6e52eb966f61999176e1970a0421",
          "baseline_audio_path": "native-au-airport-full-candidate-v2-2026-12-13/DO-NOT-SHIP-candidate/audio/684a3a186cbf3dd79c1eb4e7f97424d5ac8e6e52eb966f61999176e1970a0421.mp3",
          "bytes_match": true,
          "source_audio_status": "reviewed_draft_candidate"
        },
        {
          "id": "au-airport-train.airport-03.p3",
          "mode": "audio",
          "text": "Where would you like to go?",
          "source_pointer": "questions[2].variants[2]",
          "source_path": "final-mix-v1/mix/airport-03-p3.mp3",
          "sha256": "039cc1ee517040eb4139609af992373efa244c2209aec6d0fe9945c6f14b653d",
          "baseline_audio_path": "native-au-airport-full-candidate-v2-2026-12-13/DO-NOT-SHIP-candidate/audio/039cc1ee517040eb4139609af992373efa244c2209aec6d0fe9945c6f14b653d.mp3",
          "bytes_match": true,
          "source_audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
        }
      ],
      "response": {
        "text": "Parramatta.",
        "source_pointer": "questions[2].spoken_response",
        "source_audio_path": "assets/audio-v3/airport-03-reply.mp3",
        "audio_sha256": "f7129f521b9af02aa1bfd52cdb88419d22d230133a966295a2d7830514bb8a4b",
        "baseline_audio_path": "native-au-airport-full-candidate-v2-2026-12-13/DO-NOT-SHIP-candidate/audio/f7129f521b9af02aa1bfd52cdb88419d22d230133a966295a2d7830514bb8a4b.mp3",
        "bytes_match": true,
        "ui_translation_and_timing": "UNBOUND"
      },
      "native_wordIds_only_unverified": []
    },
    {
      "question_id": "au-airport-train.airport-04",
      "speaker_source": "station_attendant",
      "speaker_mapping": "UNBOUND: do not assume runtime enum",
      "internal_case_not_preanswer": {
        "value": "虛構行程安排在 Central 換車，具體班次及動線待查；站務員指 Central 換車",
        "source_pointer": "questions[3].situation_internal",
        "status": "internal only; do not render as before without independent mapping"
      },
      "accepted_field_maps": [
        {
          "candidate_target_for_comparison": "goal.zh-Hant",
          "value": "目的地是 Parramatta；你向站務員詢問轉乘。聽指示，選擇換車地點。",
          "accepted_source_pointer": "scenes[au-airport-train].questions[3].learner_facing.zh-Hant.before",
          "baseline_value": "目的地是 Parramatta；你向站務員詢問轉乘。聽指示，選擇換車地點。",
          "status": "content_mapping_only_not_runtime"
        },
        {
          "candidate_target_for_comparison": "explanation.zh-Hant",
          "value": "此例請在 Central 換車；實際行程請查官方資訊。",
          "accepted_source_pointer": "scenes[au-airport-train].questions[3].learner_facing.zh-Hant.after_feedback",
          "baseline_value": "此例請在 Central 換車；實際行程請查官方資訊。",
          "status": "content_mapping_only_not_runtime"
        },
        {
          "candidate_target_for_comparison": "goal.zh-Hans",
          "value": "目的地是 Parramatta；你向站务员询问换乘。听指示，选择换车地点。",
          "accepted_source_pointer": "scenes[au-airport-train].questions[3].learner_facing.zh-Hans.before",
          "baseline_value": "目的地是 Parramatta；你向站务员询问换乘。听指示，选择换车地点。",
          "status": "content_mapping_only_not_runtime"
        },
        {
          "candidate_target_for_comparison": "explanation.zh-Hans",
          "value": "本例在 Central 换车；出发前须查看实际行程。",
          "accepted_source_pointer": "scenes[au-airport-train].questions[3].learner_facing.zh-Hans.after_feedback",
          "baseline_value": "本例在 Central 换车；出发前须查看实际行程。",
          "status": "content_mapping_only_not_runtime"
        }
      ],
      "choice_ids": [
        "a",
        "b",
        "c"
      ],
      "correct_id": "a",
      "choices_zh_hant": [
        {
          "id": "a",
          "text": "在 Central 換車"
        },
        {
          "id": "b",
          "text": "在 Central 出站結束行程"
        },
        {
          "id": "c",
          "text": "在機場原地等候"
        }
      ],
      "choices_zh_hans": [
        {
          "id": "a",
          "text": "在 Central 换车"
        },
        {
          "id": "b",
          "text": "在 Central 出站结束行程"
        },
        {
          "id": "c",
          "text": "在机场原地等候"
        }
      ],
      "after_state_internal": {
        "value": "顯示 Change at Central；須查即時行程",
        "source_pointer": "questions[3].evaluation_internal.after_state_transition",
        "runtime_mapping": "UNBOUND"
      },
      "variants": [
        {
          "id": "au-airport-train.airport-04.p1",
          "mode": "audio",
          "text": "Change trains at Central.",
          "source_pointer": "questions[3].variants[0]",
          "source_path": "assets/audio-v3/airport-04-p1.mp3",
          "sha256": "3c669cabb52c5044f9001777561a17e328eb3ae29effa06e5d2c2952ae750480",
          "baseline_audio_path": "native-au-airport-full-candidate-v2-2026-12-13/DO-NOT-SHIP-candidate/audio/3c669cabb52c5044f9001777561a17e328eb3ae29effa06e5d2c2952ae750480.mp3",
          "bytes_match": true,
          "source_audio_status": "reviewed_draft_candidate"
        },
        {
          "id": "au-airport-train.airport-04.p2",
          "mode": "audio",
          "text": "You'll need to change at Central.",
          "source_pointer": "questions[3].variants[1]",
          "source_path": "assets/audio-v3/airport-04-p2.mp3",
          "sha256": "0f5f3b16e57f55ca2d788e19dae5446281c1bb4b4d8d577a22353a1c106108ee",
          "baseline_audio_path": "native-au-airport-full-candidate-v2-2026-12-13/DO-NOT-SHIP-candidate/audio/0f5f3b16e57f55ca2d788e19dae5446281c1bb4b4d8d577a22353a1c106108ee.mp3",
          "bytes_match": true,
          "source_audio_status": "reviewed_draft_candidate"
        },
        {
          "id": "au-airport-train.airport-04.p3",
          "mode": "audio",
          "text": "At Central, transfer to the other train.",
          "source_pointer": "questions[3].variants[2]",
          "source_path": "final-mix-v1/mix/airport-04-p3.mp3",
          "sha256": "876ead92348ea23efb95c77acbb491e28e151580c11740cc4106c616f6b77e86",
          "baseline_audio_path": "native-au-airport-full-candidate-v2-2026-12-13/DO-NOT-SHIP-candidate/audio/876ead92348ea23efb95c77acbb491e28e151580c11740cc4106c616f6b77e86.mp3",
          "bytes_match": true,
          "source_audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
        }
      ],
      "response": {
        "text": "Change at Central.",
        "source_pointer": "questions[3].spoken_response",
        "source_audio_path": "assets/audio-v3/airport-04-reply.mp3",
        "audio_sha256": "32255efb2f3baac5dcac687fdd64d5b50acde6513114d49643ebbf5fb8c67f47",
        "baseline_audio_path": "native-au-airport-full-candidate-v2-2026-12-13/DO-NOT-SHIP-candidate/audio/32255efb2f3baac5dcac687fdd64d5b50acde6513114d49643ebbf5fb8c67f47.mp3",
        "bytes_match": true,
        "ui_translation_and_timing": "UNBOUND"
      },
      "native_wordIds_only_unverified": []
    },
    {
      "question_id": "au-airport-train.airport-05",
      "speaker_source": "station_attendant",
      "speaker_mapping": "UNBOUND: do not assume runtime enum",
      "internal_case_not_preanswer": {
        "value": "到達最終目的站，站務員提醒",
        "source_pointer": "questions[4].situation_internal",
        "status": "internal only; do not render as before without independent mapping"
      },
      "accepted_field_maps": [
        {
          "candidate_target_for_comparison": "goal.zh-Hant",
          "value": "到最終目的地閘門；卡與進站相同",
          "accepted_source_pointer": "scenes[au-airport-train].questions[4].learner_facing.zh-Hant.before",
          "baseline_value": "到最終目的地閘門；卡與進站相同",
          "status": "content_mapping_only_not_runtime"
        },
        {
          "candidate_target_for_comparison": "explanation.zh-Hant",
          "value": "出站時請使用與進站相同的卡或裝置感應。",
          "accepted_source_pointer": "scenes[au-airport-train].questions[4].learner_facing.zh-Hant.after_feedback",
          "baseline_value": "出站時請使用與進站相同的卡或裝置感應。",
          "status": "content_mapping_only_not_runtime"
        },
        {
          "candidate_target_for_comparison": "goal.zh-Hans",
          "value": "你已到最终目的地的闸机，手上是进站使用的同一张卡。",
          "accepted_source_pointer": "scenes[au-airport-train].questions[4].learner_facing.zh-Hans.before",
          "baseline_value": "你已到最终目的地的闸机，手上是进站使用的同一张卡。",
          "status": "content_mapping_only_not_runtime"
        },
        {
          "candidate_target_for_comparison": "explanation.zh-Hans",
          "value": "用同一卡感应出站；需要通过其他闸线时也应依指示感应。",
          "accepted_source_pointer": "scenes[au-airport-train].questions[4].learner_facing.zh-Hans.after_feedback",
          "baseline_value": "用同一卡感应出站；需要通过其他闸线时也应依指示感应。",
          "status": "content_mapping_only_not_runtime"
        }
      ],
      "choice_ids": [
        "a",
        "b",
        "c"
      ],
      "correct_id": "a",
      "choices_zh_hant": [
        {
          "id": "a",
          "text": "用同一卡感應出站"
        },
        {
          "id": "b",
          "text": "換另一張卡"
        },
        {
          "id": "c",
          "text": "不感應直接離站"
        }
      ],
      "choices_zh_hans": [
        {
          "id": "a",
          "text": "用同一卡感应出站"
        },
        {
          "id": "b",
          "text": "换另一张卡"
        },
        {
          "id": "c",
          "text": "不感应直接离站"
        }
      ],
      "after_state_internal": {
        "value": "示意 tap off；不聲稱所有轉乘都不用感應",
        "source_pointer": "questions[4].evaluation_internal.after_state_transition",
        "runtime_mapping": "UNBOUND"
      },
      "variants": [
        {
          "id": "au-airport-train.airport-05.p1",
          "mode": "audio",
          "text": "Remember to tap off when you leave the station.",
          "source_pointer": "questions[4].variants[0]",
          "source_path": "assets/audio-v3/airport-05-p1.mp3",
          "sha256": "9ba2571d65165a0603224f92afd5e36867bee46d8aa631fc6b3bc618c3d99bc9",
          "baseline_audio_path": "native-au-airport-full-candidate-v2-2026-12-13/DO-NOT-SHIP-candidate/audio/9ba2571d65165a0603224f92afd5e36867bee46d8aa631fc6b3bc618c3d99bc9.mp3",
          "bytes_match": true,
          "source_audio_status": "reviewed_draft_candidate"
        },
        {
          "id": "au-airport-train.airport-05.p2",
          "mode": "audio",
          "text": "Tap off at the exit gate.",
          "source_pointer": "questions[4].variants[1]",
          "source_path": "assets/audio-v3/airport-05-p2.mp3",
          "sha256": "3276586bdceeb9181828f8c9ab7091c0759f64946cadec9b5fd0434c70fa04f3",
          "baseline_audio_path": "native-au-airport-full-candidate-v2-2026-12-13/DO-NOT-SHIP-candidate/audio/3276586bdceeb9181828f8c9ab7091c0759f64946cadec9b5fd0434c70fa04f3.mp3",
          "bytes_match": true,
          "source_audio_status": "reviewed_draft_candidate"
        },
        {
          "id": "au-airport-train.airport-05.p3",
          "mode": "audio",
          "text": "Don't forget to tap off as you exit.",
          "source_pointer": "questions[4].variants[2]",
          "source_path": "final-mix-v1/mix/airport-05-p3.mp3",
          "sha256": "8e69814db5fbc160511acdc8e84db438b84844498f5481347749ffa3dfe5f4a2",
          "baseline_audio_path": "native-au-airport-full-candidate-v2-2026-12-13/DO-NOT-SHIP-candidate/audio/8e69814db5fbc160511acdc8e84db438b84844498f5481347749ffa3dfe5f4a2.mp3",
          "bytes_match": true,
          "source_audio_status": "user_accepted_fast_dry_with_synthetic_bed_no_further_listening_per_user"
        }
      ],
      "response": {
        "spoken_response": null,
        "baseline_action": {
          "zh-Hans": "用入站同一張卡感應出站｜離開目的站時用同一卡或裝置感應；在 Sydney Metro、Sydney Trains、NSW TrainLink Intercity 之間轉乘，如需通過閘線也依現場指示感應。",
          "zh-Hant": "用入站同一張卡感應出站｜離開目的站時用同一卡或裝置感應；在 Sydney Metro、Sydney Trains、NSW TrainLink Intercity 之間轉乘，如需通過閘線也依現場指示感應。"
        },
        "status": "old zh-Hans is source-copy placeholder; no accepted mapping inferred; UI timing unverified"
      },
      "native_wordIds_only_unverified": []
    },
    {
      "question_id": "au-airport-train.airport-06",
      "speaker_source": "screen",
      "speaker_mapping": "UNBOUND: do not assume runtime enum",
      "internal_case_not_preanswer": {
        "value": "虛構進站閘門顯示需感應",
        "source_pointer": "questions[5].situation_internal",
        "status": "internal only; do not render as before without independent mapping"
      },
      "accepted_field_maps": [
        {
          "candidate_target_for_comparison": "goal.zh-Hant",
          "value": "你持卡站在虛構的進站閘門前。請閱讀畫面並選擇下一步。",
          "accepted_source_pointer": "scenes[au-airport-train].questions[5].learner_facing.zh-Hant.before",
          "baseline_value": "你持卡站在虛構的進站閘門前。請閱讀畫面並選擇下一步。",
          "status": "content_mapping_only_not_runtime"
        },
        {
          "candidate_target_for_comparison": "explanation.zh-Hant",
          "value": "請用卡感應進站。",
          "accepted_source_pointer": "scenes[au-airport-train].questions[5].learner_facing.zh-Hant.after_feedback",
          "baseline_value": "請用卡感應進站。",
          "status": "content_mapping_only_not_runtime"
        },
        {
          "candidate_target_for_comparison": "goal.zh-Hans",
          "value": "你持卡站在虚构的进站闸机前。请阅读屏幕并选择下一步。",
          "accepted_source_pointer": "scenes[au-airport-train].questions[5].learner_facing.zh-Hans.before",
          "baseline_value": "你持卡站在虚构的进站闸机前。请阅读屏幕并选择下一步。",
          "status": "content_mapping_only_not_runtime"
        },
        {
          "candidate_target_for_comparison": "explanation.zh-Hans",
          "value": "用卡感应进站；仅为示意，不会扣款。",
          "accepted_source_pointer": "scenes[au-airport-train].questions[5].learner_facing.zh-Hans.after_feedback",
          "baseline_value": "用卡感应进站；仅为示意，不会扣款。",
          "status": "content_mapping_only_not_runtime"
        }
      ],
      "choice_ids": [
        "a",
        "b",
        "c"
      ],
      "correct_id": "a",
      "choices_zh_hant": [
        {
          "id": "a",
          "text": "用卡感應進站"
        },
        {
          "id": "b",
          "text": "放入現金"
        },
        {
          "id": "c",
          "text": "按取消不進站"
        }
      ],
      "choices_zh_hans": [
        {
          "id": "a",
          "text": "用卡感应进站"
        },
        {
          "id": "b",
          "text": "放入现金"
        },
        {
          "id": "c",
          "text": "按取消不进站"
        }
      ],
      "after_state_internal": {
        "value": "示意 tap on，不扣款",
        "source_pointer": "questions[5].evaluation_internal.after_state_transition",
        "runtime_mapping": "UNBOUND"
      },
      "variants": [
        {
          "id": "au-airport-train.airport-06.p1",
          "mode": "screen",
          "text": "Tap on",
          "source_pointer": "questions[5].variants[0]",
          "source_image": {
            "path": "screen-assets-v3/airport-06.screen1.svg",
            "sha256": "107146c7dfed624bdee05b04b2bbdd64b402d4cf5dfc8e3a3eca7f1fabcd5313"
          },
          "source_image_bytes_match": true,
          "screen_position_to_choice_id": {
            "A": "a",
            "B": "c",
            "C": "b"
          },
          "screen_choice_text_by_position": {
            "A": "用卡感應進站",
            "B": "按取消不進站",
            "C": "放入現金"
          },
          "correct_position_internal": "A",
          "baseline_screen_model": {
            "buttons": [],
            "detail": null,
            "heading": "Tap on",
            "interaction": "read-only"
          },
          "status": "static_review_contains_answers_not_interactive; per-variant approval and App binding remain blocked"
        },
        {
          "id": "au-airport-train.airport-06.p2",
          "mode": "screen",
          "text": "Tap card to enter",
          "source_pointer": "questions[5].variants[1]",
          "source_image": {
            "path": "screen-assets-v3/airport-06.screen2.svg",
            "sha256": "d302d1de5bb020ebc4471b3452cd61bbc43145a79a02a269353c77492b1e7177"
          },
          "source_image_bytes_match": true,
          "screen_position_to_choice_id": {
            "A": "b",
            "B": "a",
            "C": "c"
          },
          "screen_choice_text_by_position": {
            "A": "放入現金",
            "B": "用卡感應進站",
            "C": "按取消不進站"
          },
          "correct_position_internal": "B",
          "baseline_screen_model": {
            "buttons": [],
            "detail": null,
            "heading": "Tap card to enter",
            "interaction": "read-only"
          },
          "status": "static_review_contains_answers_not_interactive; per-variant approval and App binding remain blocked"
        },
        {
          "id": "au-airport-train.airport-06.p3",
          "mode": "screen",
          "text": "Please tap your card to enter",
          "source_pointer": "questions[5].variants[2]",
          "source_image": {
            "path": "screen-assets-v3/airport-06.screen3.svg",
            "sha256": "a794f7c6f3a8e93aea0674cb89e31bb09039f8c5d852285e7f63232db1a2fbb4"
          },
          "source_image_bytes_match": true,
          "screen_position_to_choice_id": {
            "A": "c",
            "B": "b",
            "C": "a"
          },
          "screen_choice_text_by_position": {
            "A": "按取消不進站",
            "B": "放入現金",
            "C": "用卡感應進站"
          },
          "correct_position_internal": "C",
          "baseline_screen_model": {
            "buttons": [],
            "detail": null,
            "heading": "Please tap your card to enter",
            "interaction": "read-only"
          },
          "status": "static_review_contains_answers_not_interactive; per-variant approval and App binding remain blocked"
        }
      ],
      "response": {
        "spoken_response": null,
        "baseline_action": {
          "zh-Hans": "卡片碰讀卡機｜三版均是進站待感應畫面，非真實閘門文案。",
          "zh-Hant": "卡片碰讀卡機｜三版均是進站待感應畫面，非真實閘門文案。"
        },
        "status": "old zh-Hans is source-copy placeholder; no accepted mapping inferred; UI timing unverified"
      },
      "native_wordIds_only_unverified": [],
      "baseline_visual_evidence": [
        {
          "variant_id": "au-airport-train.airport-06.p1",
          "kind": "source_screen",
          "path": "native-au-airport-source-package-2026-12-11/DO-NOT-SHIP-source-package/screen/107146c7dfed624bdee05b04b2bbdd64b402d4cf5dfc8e3a3eca7f1fabcd5313.svg",
          "sha256": "107146c7dfed624bdee05b04b2bbdd64b402d4cf5dfc8e3a3eca7f1fabcd5313",
          "bytes_match": true,
          "source_pointer": "evidence.questions[airport-06].silent_screen_variants.source_screen"
        },
        {
          "variant_id": "au-airport-train.airport-06.p1",
          "kind": "review_screen",
          "path": "native-au-airport-source-package-2026-12-11/DO-NOT-SHIP-source-package/review-screen/ff4713a4f7752616fc5538c9d5e51f65b0a80990d743775e151702b1a08ba22e.svg",
          "sha256": "ff4713a4f7752616fc5538c9d5e51f65b0a80990d743775e151702b1a08ba22e",
          "bytes_match": true,
          "source_pointer": "evidence.questions[airport-06].silent_screen_variants.review_screen"
        },
        {
          "variant_id": "au-airport-train.airport-06.p2",
          "kind": "source_screen",
          "path": "native-au-airport-source-package-2026-12-11/DO-NOT-SHIP-source-package/screen/d302d1de5bb020ebc4471b3452cd61bbc43145a79a02a269353c77492b1e7177.svg",
          "sha256": "d302d1de5bb020ebc4471b3452cd61bbc43145a79a02a269353c77492b1e7177",
          "bytes_match": true,
          "source_pointer": "evidence.questions[airport-06].silent_screen_variants.source_screen"
        },
        {
          "variant_id": "au-airport-train.airport-06.p2",
          "kind": "review_screen",
          "path": "native-au-airport-source-package-2026-12-11/DO-NOT-SHIP-source-package/review-screen/3c1715d33b742f7eda5f825ec80a5111bd72515b9d88bb22cc2bf4196299896e.svg",
          "sha256": "3c1715d33b742f7eda5f825ec80a5111bd72515b9d88bb22cc2bf4196299896e",
          "bytes_match": true,
          "source_pointer": "evidence.questions[airport-06].silent_screen_variants.review_screen"
        },
        {
          "variant_id": "au-airport-train.airport-06.p3",
          "kind": "source_screen",
          "path": "native-au-airport-source-package-2026-12-11/DO-NOT-SHIP-source-package/screen/a794f7c6f3a8e93aea0674cb89e31bb09039f8c5d852285e7f63232db1a2fbb4.svg",
          "sha256": "a794f7c6f3a8e93aea0674cb89e31bb09039f8c5d852285e7f63232db1a2fbb4",
          "bytes_match": true,
          "source_pointer": "evidence.questions[airport-06].silent_screen_variants.source_screen"
        },
        {
          "variant_id": "au-airport-train.airport-06.p3",
          "kind": "review_screen",
          "path": "native-au-airport-source-package-2026-12-11/DO-NOT-SHIP-source-package/review-screen/ece7ba768b33c8c0247c7dbb80a95e3b87aba8258361333e6a0e9b6507d2e5bc.svg",
          "sha256": "ece7ba768b33c8c0247c7dbb80a95e3b87aba8258361333e6a0e9b6507d2e5bc",
          "bytes_match": true,
          "source_pointer": "evidence.questions[airport-06].silent_screen_variants.review_screen"
        },
        {
          "phase": "correct",
          "kind": "screen_feedback",
          "path": "native-au-airport-source-package-2026-12-11/DO-NOT-SHIP-source-package/screen/3c971d731eda1affa237af4a60da5eaadef3e8bf70a332d33a71565e331a81ea.svg",
          "sha256": "3c971d731eda1affa237af4a60da5eaadef3e8bf70a332d33a71565e331a81ea",
          "bytes_match": true,
          "timing": "blocked",
          "source_pointer": "evidence.questions[airport-06].screen_feedback"
        },
        {
          "phase": "incorrect",
          "kind": "screen_feedback",
          "path": "native-au-airport-source-package-2026-12-11/DO-NOT-SHIP-source-package/screen/0f28182577dd468187519e04e30e69ced889663f6c1d723234991a7f346e0144.svg",
          "sha256": "0f28182577dd468187519e04e30e69ced889663f6c1d723234991a7f346e0144",
          "bytes_match": true,
          "timing": "blocked",
          "source_pointer": "evidence.questions[airport-06].screen_feedback"
        }
      ]
    }
  ],
  "blockers": [
    "本檔非 runtime schema；不得直接載入、發布或覆寫 guard。",
    "airport-02 繁簡題前為採用後來源，日文題前僅 review candidate；內部付費前提不得題前揭示，假設與當前費率另核。",
    "螢幕為含答案靜態稿，三版位置與 SHA 僅資料映射；版本、語系逐版收據有限，實際操作與無障礙未驗。",
    "簡體動作、speed、speaker enum、口語回應 UI、圖鑑、權益與進度未綁或未審；不得猜測。",
    "素材權利、真人母語、裝置及實際時序待審；已確認音檔與校準最終混音免再聽決定不變。"
  ]
}
```
