# 餐廳候位 — restaurant-waitlist

**舊版固定來源，非可發布定稿。** 客群：日本旅遊；來源 `source-8766-snapshot.json` SHA-256 `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。下列原始欄位完整照錄，包含題前、問法、選項／回應及媒體引用，正選僅以來源可證資料為準；來源若未明示則不得推斷。題前和答後不可互換；視覺、語音、音床、權利、詞條及 App 時序均待核。後續決定高於本基底；逐題未對齊的新決定與待決問題必須合併後才能交付。

## 較新明確採用：estimated-wait 三語中性題前

採用限此題前，保留既有 A 音段決定；下方完整候選不是正式題版，不擴及其他欄位。來源 intake SHA `ab7e298c47a14a7b38be66249f11a30722006cffb2891eaab471be319a3a3684`。

```json
{
  "audio": [
    {
      "label": "p1 ２０分ほどお待ちいただきます。",
      "path": "scenes-three-audiences/twenty-minutes-review-2026-12-02/audio/p1-A.mp3",
      "sha256": "003679be08a62f97a5b1e20de4f8b74d19838bd963c824d2e110b2fc38f83431",
      "transcript_verified": "２０分ほどお待ちいただきます。",
      "url": "/media/003679be08a62f97a5b1e20de4f8b74d19838bd963c824d2e110b2fc38f83431"
    },
    {
      "label": "p2 お待ち時間は２０分くらいです。",
      "path": "scenes-three-audiences/twenty-minutes-review-2026-12-02/audio/p2-A.mp3",
      "sha256": "f8f698885461642cddfbc5a9a66850a5988aec17cbe1bd15af95c47a69782d60",
      "transcript_verified": "お待ち時間は２０分くらいです。",
      "url": "/media/f8f698885461642cddfbc5a9a66850a5988aec17cbe1bd15af95c47a69782d60"
    },
    {
      "label": "p3 ２０分程度お待ちください。",
      "path": "scenes-three-audiences/twenty-minutes-review-2026-12-02/audio/p3-A.mp3",
      "sha256": "52391dd7e2e48bbb3508204d01fec5ebc5d1f8c951d5289b7e9f914ba6298ef3",
      "transcript_verified": "２０分程度お待ちください。",
      "url": "/media/52391dd7e2e48bbb3508204d01fec5ebc5d1f8c951d5289b7e9f914ba6298ef3"
    },
    {
      "label": "response ２０分くらいですね。",
      "path": "scenes-three-audiences/twenty-minutes-review-2026-12-02/audio/response-A.mp3",
      "sha256": "1bcf2bf0dcaf380054738d8e138e2a24f2ff9d69230af834fdccae5061dbd530",
      "transcript_verified": "２０分くらいですね。",
      "url": "/media/1bcf2bf0dcaf380054738d8e138e2a24f2ff9d69230af834fdccae5061dbd530"
    }
  ],
  "batch": "scenes-jp-travel-01",
  "context": {
    "zh-Hant": "你在餐廳候位，店員說明等候安排。",
    "zh-Hans": "你在餐厅候位，店员说明等候安排。",
    "en": "You are waiting for a table; the staff member explains the waiting arrangements."
  },
  "disabled": false,
  "id": "restaurant-waitlist.estimated-wait",
  "images": [
    {
      "label": "題前靜態示意",
      "path": "scenes-jp-travel-01/visual-revision-v2/visuals/restaurant-neutral.svg",
      "sha256": "8ab27aab1ae2b4f04adad6286ef19e0d32737f2e5240a63a0be63fc0784a6822",
      "url": "/media/8ab27aab1ae2b4f04adad6286ef19e0d32737f2e5240a63a0be63fc0784a6822"
    }
  ],
  "pronunciation_note": "使用者已複聽同意本題四段候選 A；僅適用音檔，整題狀態請見下方。快速版已含音床，勿重疊。",
  "review_text": {
    "atlas": {
      "candidates": [],
      "empty_policy": "若無適合候選，需產品確認空列或走主圖鑑查重相依，不可任意綁定。",
      "learning": "zh-ja",
      "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
      "unmatched_id_queries": []
    },
    "choices": [
      {
        "id": "a",
        "text": {
          "en": "Wait about twenty minutes",
          "zh-Hans": "大约等二十分钟",
          "zh-Hant": "大約等二十分鐘"
        }
      },
      {
        "id": "b",
        "text": {
          "en": "Wait exactly two hours",
          "zh-Hans": "一定要等两小时",
          "zh-Hant": "一定要等兩小時"
        }
      },
      {
        "id": "c",
        "text": {
          "en": "Your table is ready now",
          "zh-Hans": "已经可以入座",
          "zh-Hant": "已經可以入座"
        }
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback": {
      "en": "ほど, くらい and 程度 indicate an approximation here.",
      "zh-Hans": "ほど、くらい、程度在这里均表示约略。",
      "zh-Hant": "ほど、くらい、程度在此都表示約略。"
    },
    "followup_action": null,
    "id": "restaurant-waitlist.estimated-wait",
    "learner_context": {
      "zh-Hant": "你在餐廳候位，店員說明等候安排。",
      "zh-Hans": "你在餐厅候位，店员说明等候安排。",
      "en": "You are waiting for a table; the staff member explains the waiting arrangements."
    },
    "learner_prompt": {
      "en": "Listen and choose the meaning.",
      "zh-Hans": "听对方说话，选出意思。",
      "zh-Hant": "聽對方說話，選出意思。"
    },
    "phrasings": [
      {
        "audio_id": "restaurant-waitlist.estimated-wait.p1.mp3",
        "audio_status": "未製作",
        "id": "restaurant-waitlist.estimated-wait.p1",
        "role": "first",
        "speaker": "店員",
        "speed": "normal",
        "text": "２０分ほどお待ちいただきます。",
        "voice_locale": "ja-JP"
      },
      {
        "audio_id": "restaurant-waitlist.estimated-wait.p2.mp3",
        "audio_status": "未製作",
        "id": "restaurant-waitlist.estimated-wait.p2",
        "role": "review",
        "speaker": "店員",
        "speed": "normal",
        "text": "お待ち時間は２０分くらいです。",
        "voice_locale": "ja-JP"
      },
      {
        "audio_id": "restaurant-waitlist.estimated-wait.p3.mp3",
        "audio_status": "未製作",
        "id": "restaurant-waitlist.estimated-wait.p3",
        "role": "review",
        "speaker": "店員",
        "speed": "fast_and_ambience_pending",
        "text": "２０分程度お待ちください。",
        "voice_locale": "ja-JP"
      }
    ],
    "response": "２０分くらいですね。",
    "response_audio": {
      "id": "restaurant-waitlist.estimated-wait.response.mp3",
      "status": "未製作"
    },
    "response_translations": {
      "en": "About twenty minutes, right?",
      "zh-Hans": "大约二十分钟，对吧。",
      "zh-Hant": "大約二十分鐘，對吧。"
    },
    "short_id": "estimated-wait",
    "speaker": "店員",
    "ui_state_transition_internal": "正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。",
    "visual_brief": {
      "brief": "顯示當題前提與說話者；不得在聽音前突出正確答案或顯示內部正確ID。",
      "pointer_note": null,
      "required_pointer": false,
      "status": "待製作或既有素材審核"
    },
    "work_time": {
      "review": "未進行",
      "rework": "未進行",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-jp-travel-01/draft-v3.json",
  "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658"
}
```
## restaurant-waitlist.party-size

```json
{
  "audio": [
    {
      "label": "p1 何名様ですか。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.party-size.p1.mp3",
      "sha256": "cfe69697d5c4e36837ec6b22370d054c5da14cbd08172cdc2e4f3bb11a4d3789",
      "transcript_verified": "何名様ですか。",
      "url": "/media/cfe69697d5c4e36837ec6b22370d054c5da14cbd08172cdc2e4f3bb11a4d3789"
    },
    {
      "label": "p2 お客様は何名様ですか。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.party-size.p2.mp3",
      "sha256": "8b6510ac573e4b86b8343ebd33a63e893e2c5703f6cd6161e3086910c11001a7",
      "transcript_verified": "お客様は何名様ですか。",
      "url": "/media/8b6510ac573e4b86b8343ebd33a63e893e2c5703f6cd6161e3086910c11001a7"
    },
    {
      "label": "p3 ご来店は何名様でしょうか。",
      "path": "scenes-jp-travel-01/media-production-v1/audio/restaurant-waitlist.party-size.p3.mix.mp3",
      "sha256": "c8e3840c4bbe7a43e8cf9e5238956b1c62fe7a5edeb7a3e1d6326d350d688f19",
      "transcript_verified": "ご来店は何名様でしょうか。",
      "url": "/media/c8e3840c4bbe7a43e8cf9e5238956b1c62fe7a5edeb7a3e1d6326d350d688f19"
    },
    {
      "label": "response 二人です。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.party-size.response.mp3",
      "sha256": "fd64a986313212e04e1cfc393534352c2a52ee263e414afae9501d7f6b5e4d57",
      "transcript_verified": "二人です。",
      "url": "/media/fd64a986313212e04e1cfc393534352c2a52ee263e414afae9501d7f6b5e4d57"
    }
  ],
  "batch": "scenes-jp-travel-01",
  "candidate_revision": {
    "independent_review_sha256": "36f8a58f1d2cef3d2d62d481f0f78b5a01967568f461c4beb738970b51c15422",
    "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/candidates.json",
    "sha256": "c0b0ee2c17bb1e35019427c6c18a090634ac13ceeee5c8980e101e94d41aba9f",
    "source_version_sha256": "286b2a38b25f1b35842671f422c5b3076eece65694981c608ac18ce473f689f2"
  },
  "context": {
    "en": "You are at a restaurant reception. A staff member speaks.",
    "zh-Hans": "你在餐厅接待处，店员开始说话。",
    "zh-Hant": "你在餐廳接待處，店員開始說話。"
  },
  "disabled": false,
  "id": "restaurant-waitlist.party-size",
  "images": [
    {
      "alt": "你在餐廳接待處，店員開始說話。",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.party-size.before.zh-Hant.svg",
      "sha256": "2d45a781320ba0a8e2c73d7aece2928c4570a3979c1acee1479666792a9669a7",
      "url": "/media/2d45a781320ba0a8e2c73d7aece2928c4570a3979c1acee1479666792a9669a7"
    },
    {
      "alt": "你和朋友到店，總共兩位。",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.party-size.after.zh-Hant.svg",
      "sha256": "348cabece4e6d84906739cb4ceb3a0e97bf60ff4b9ccdd98cdbf4233e6705630",
      "url": "/media/348cabece4e6d84906739cb4ceb3a0e97bf60ff4b9ccdd98cdbf4233e6705630"
    },
    {
      "alt": "你在餐厅接待处，店员开始说话。",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.party-size.before.zh-Hans.svg",
      "sha256": "0d905ee6021b1c318fbe79d269646910bf73b93e1c8e907d27a108d74e053a16",
      "url": "/media/0d905ee6021b1c318fbe79d269646910bf73b93e1c8e907d27a108d74e053a16"
    },
    {
      "alt": "你和朋友到店，共两位。",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.party-size.after.zh-Hans.svg",
      "sha256": "cb224b8fbf9023c0c096f0da506ec9b6a45e0d9cb4fafeaa6081388f5f2ec012",
      "url": "/media/cb224b8fbf9023c0c096f0da506ec9b6a45e0d9cb4fafeaa6081388f5f2ec012"
    },
    {
      "alt": "You are at a restaurant reception. A staff member speaks.",
      "label": "題前 en",
      "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.party-size.before.en.svg",
      "sha256": "3823011f0582c6d143a90e39b22e29f4e07737eeb6d9686e71d11b739dc4a873",
      "url": "/media/3823011f0582c6d143a90e39b22e29f4e07737eeb6d9686e71d11b739dc4a873"
    },
    {
      "alt": "You and a friend arrive: two people in total.",
      "label": "答後 en",
      "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.party-size.after.en.svg",
      "sha256": "92c2bc2e6029dc249e9806c65009f176b9335c8aa68af94d1a590897b085a35b",
      "url": "/media/92c2bc2e6029dc249e9806c65009f176b9335c8aa68af94d1a590897b085a35b"
    }
  ],
  "review_text": {
    "三種問法": [
      "何名様ですか。",
      "お客様は何名様ですか。",
      "ご来店は何名様でしょうか。"
    ],
    "原題資料": {
      "atlas": {
        "candidates": [],
        "empty_policy": "若無適合候選，需產品確認空列或走主圖鑑查重相依，不可任意綁定。",
        "learning": "zh-ja",
        "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
        "unmatched_id_queries": []
      },
      "choices": [
        {
          "id": "a",
          "text": {
            "en": "Asks how many people",
            "zh-Hans": "询问人数",
            "zh-Hant": "詢問人數"
          }
        },
        {
          "id": "b",
          "text": {
            "en": "Asks your name",
            "zh-Hans": "询问姓名",
            "zh-Hant": "詢問姓名"
          }
        },
        {
          "id": "c",
          "text": {
            "en": "Asks how you will pay",
            "zh-Hans": "询问付款方式",
            "zh-Hant": "詢問付款方式"
          }
        }
      ],
      "correct_choice_id_internal": "a",
      "feedback": {
        "en": "二人 is read ふたり.",
        "zh-Hans": "二人读作ふたり。",
        "zh-Hant": "二人讀作ふたり。"
      },
      "followup_action": null,
      "id": "restaurant-waitlist.party-size",
      "learner_context": {
        "en": "You and a friend arrive: two people in total.",
        "zh-Hans": "你和朋友到店，共两位。",
        "zh-Hant": "你和朋友到店，總共兩位。"
      },
      "learner_prompt": {
        "en": "Listen and choose the meaning.",
        "zh-Hans": "听对方说话，选出意思。",
        "zh-Hant": "聽對方說話，選出意思。"
      },
      "phrasings": [
        {
          "audio_id": "restaurant-waitlist.party-size.p1.mp3",
          "audio_status": "未製作",
          "id": "restaurant-waitlist.party-size.p1",
          "role": "first",
          "speaker": "店員",
          "speed": "normal",
          "text": "何名様ですか。",
          "voice_locale": "ja-JP"
        },
        {
          "audio_id": "restaurant-waitlist.party-size.p2.mp3",
          "audio_status": "未製作",
          "id": "restaurant-waitlist.party-size.p2",
          "role": "review",
          "speaker": "店員",
          "speed": "normal",
          "text": "お客様は何名様ですか。",
          "voice_locale": "ja-JP"
        },
        {
          "audio_id": "restaurant-waitlist.party-size.p3.mp3",
          "audio_status": "未製作",
          "id": "restaurant-waitlist.party-size.p3",
          "role": "review",
          "speaker": "店員",
          "speed": "fast_and_ambience_pending",
          "text": "ご来店は何名様でしょうか。",
          "voice_locale": "ja-JP"
        }
      ],
      "response": "二人です。",
      "response_audio": {
        "id": "restaurant-waitlist.party-size.response.mp3",
        "status": "未製作"
      },
      "response_translations": {
        "en": "Two people.",
        "zh-Hans": "两位。",
        "zh-Hant": "兩位。"
      },
      "short_id": "party-size",
      "speaker": "店員",
      "ui_state_transition_internal": "正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。",
      "visual_brief": {
        "brief": "顯示當題前提與說話者；不得在聽音前突出正確答案或顯示內部正確ID。",
        "pointer_note": null,
        "required_pointer": false,
        "status": "待製作或既有素材審核"
      },
      "work_time": {
        "review": "未進行",
        "rework": "未進行",
        "writing": "未逐題計時"
      }
    },
    "答後個案與回應": {
      "en": {
        "after_example": "You and a friend arrive: two people in total.",
        "before": "You are at a restaurant reception. A staff member speaks.",
        "correct_feedback": "二人 is read ふたり.",
        "original_context": "You and a friend arrive: two people in total.",
        "response": "二人です。",
        "response_translation": "Two people."
      },
      "zh-Hans": {
        "after_example": "你和朋友到店，共两位。",
        "before": "你在餐厅接待处，店员开始说话。",
        "correct_feedback": "二人读作ふたり。",
        "original_context": "你和朋友到店，共两位。",
        "response": "二人です。",
        "response_translation": "两位。"
      },
      "zh-Hant": {
        "after_example": "你和朋友到店，總共兩位。",
        "before": "你在餐廳接待處，店員開始說話。",
        "correct_feedback": "二人讀作ふたり。",
        "original_context": "你和朋友到店，總共兩位。",
        "response": "二人です。",
        "response_translation": "兩位。"
      }
    },
    "解說": {
      "en": "二人 is read ふたり.",
      "zh-Hans": "二人读作ふたり。",
      "zh-Hant": "二人讀作ふたり。"
    },
    "選項": [
      "詢問人數 / 詢問姓名 / 詢問付款方式",
      "询问人数 / 询问姓名 / 询问付款方式",
      "Asks how many people / Asks your name / Asks how you will pay"
    ]
  },
  "source_path": "scenes-jp-travel-01/draft-v3.json",
  "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
  "version_sha256": "4e94427593ca45e2e5238f878bdd0d42ea3ca7b9fb8637623a3f9a29cf34281e"
}
```
## restaurant-waitlist.reservation

```json
{
  "audio": [
    {
      "label": "p1 ご予約はありますか。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.reservation.p1.mp3",
      "sha256": "48859fa2f482172de115be86536d5ba43395592b846396f704dedef794453534",
      "transcript_verified": "ご予約はありますか。",
      "url": "/media/48859fa2f482172de115be86536d5ba43395592b846396f704dedef794453534"
    },
    {
      "label": "p2 ご予約されていますか。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.reservation.p2.mp3",
      "sha256": "7e3d19370433a92b04c8ee5d6c86fe1a0293017bc39e9a6fb86d378bfb9c4a11",
      "transcript_verified": "ご予約されていますか。",
      "url": "/media/7e3d19370433a92b04c8ee5d6c86fe1a0293017bc39e9a6fb86d378bfb9c4a11"
    },
    {
      "label": "p3 ご予約のお客様でしょうか。",
      "path": "scenes-jp-travel-01/media-production-v1/audio/restaurant-waitlist.reservation.p3.mix.mp3",
      "sha256": "f59531ee749f60bf5303bd9361c980bde7667635b08052a08b7f7ace48f49bed",
      "transcript_verified": "ご予約のお客様でしょうか。",
      "url": "/media/f59531ee749f60bf5303bd9361c980bde7667635b08052a08b7f7ace48f49bed"
    },
    {
      "label": "response 予約していません。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.reservation.response.mp3",
      "sha256": "d1a8b8b16d7e78c061e56cf1d4d54f34e92882ac815d4b44fdb45ddd2ab34699",
      "transcript_verified": "予約していません。",
      "url": "/media/d1a8b8b16d7e78c061e56cf1d4d54f34e92882ac815d4b44fdb45ddd2ab34699"
    }
  ],
  "batch": "scenes-jp-travel-01",
  "candidate_revision": {
    "independent_review_sha256": "36f8a58f1d2cef3d2d62d481f0f78b5a01967568f461c4beb738970b51c15422",
    "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/candidates.json",
    "sha256": "c0b0ee2c17bb1e35019427c6c18a090634ac13ceeee5c8980e101e94d41aba9f",
    "source_version_sha256": "f03b750ac004d1d362e706e90b570d3f1b327b547cd820ef8876ee5668727c19"
  },
  "context": {
    "en": "You are at a restaurant reception. A staff member speaks.",
    "zh-Hans": "你在餐厅接待处，店员开始说话。",
    "zh-Hant": "你在餐廳接待處，店員開始說話。"
  },
  "disabled": false,
  "id": "restaurant-waitlist.reservation",
  "images": [
    {
      "alt": "你在餐廳接待處，店員開始說話。",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.reservation.before.zh-Hant.svg",
      "sha256": "2d45a781320ba0a8e2c73d7aece2928c4570a3979c1acee1479666792a9669a7",
      "url": "/media/2d45a781320ba0a8e2c73d7aece2928c4570a3979c1acee1479666792a9669a7"
    },
    {
      "alt": "本例沒有事先預約。",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.reservation.after.zh-Hant.svg",
      "sha256": "c75da0a42351644a12db396c9963876b60e4e6f0a5f619df476bb6fc2046cac6",
      "url": "/media/c75da0a42351644a12db396c9963876b60e4e6f0a5f619df476bb6fc2046cac6"
    },
    {
      "alt": "你在餐厅接待处，店员开始说话。",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.reservation.before.zh-Hans.svg",
      "sha256": "0d905ee6021b1c318fbe79d269646910bf73b93e1c8e907d27a108d74e053a16",
      "url": "/media/0d905ee6021b1c318fbe79d269646910bf73b93e1c8e907d27a108d74e053a16"
    },
    {
      "alt": "本例没有事先预约。",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.reservation.after.zh-Hans.svg",
      "sha256": "ce9a11023adf892a47f2567c31b0faab684900f0046184ecff80f1fd60f82bd5",
      "url": "/media/ce9a11023adf892a47f2567c31b0faab684900f0046184ecff80f1fd60f82bd5"
    },
    {
      "alt": "You are at a restaurant reception. A staff member speaks.",
      "label": "題前 en",
      "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.reservation.before.en.svg",
      "sha256": "3823011f0582c6d143a90e39b22e29f4e07737eeb6d9686e71d11b739dc4a873",
      "url": "/media/3823011f0582c6d143a90e39b22e29f4e07737eeb6d9686e71d11b739dc4a873"
    },
    {
      "alt": "In this example you have not booked.",
      "label": "答後 en",
      "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.reservation.after.en.svg",
      "sha256": "0cd2b14381802b165479dd743a2daef8173491577cfe20e23ed185f2b418dbe0",
      "url": "/media/0cd2b14381802b165479dd743a2daef8173491577cfe20e23ed185f2b418dbe0"
    }
  ],
  "review_text": {
    "三種問法": [
      "ご予約はありますか。",
      "ご予約されていますか。",
      "ご予約のお客様でしょうか。"
    ],
    "原題資料": {
      "atlas": {
        "candidates": [],
        "empty_policy": "若無適合候選，需產品確認空列或走主圖鑑查重相依，不可任意綁定。",
        "learning": "zh-ja",
        "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
        "unmatched_id_queries": [
          {
            "result": "API ID 未命中；同義詞及別名查重待主圖鑑流程",
            "search_term": "reservation",
            "type": "待查而非斷言新詞"
          }
        ]
      },
      "choices": [
        {
          "id": "a",
          "text": {
            "en": "Asks whether you have a reservation",
            "zh-Hans": "询问是否有预约",
            "zh-Hant": "詢問是否有預約"
          }
        },
        {
          "id": "b",
          "text": {
            "en": "Asks whether you want to order",
            "zh-Hans": "询问要不要点餐",
            "zh-Hant": "詢問要不要點餐"
          }
        },
        {
          "id": "c",
          "text": {
            "en": "Asks whether you want takeaway",
            "zh-Hans": "询问要不要外带",
            "zh-Hant": "詢問要不要外帶"
          }
        }
      ],
      "correct_choice_id_internal": "a",
      "feedback": {
        "en": "予約 means a reservation.",
        "zh-Hans": "予約是预约。",
        "zh-Hant": "予約是預約。"
      },
      "followup_action": null,
      "id": "restaurant-waitlist.reservation",
      "learner_context": {
        "en": "In this example you have not booked.",
        "zh-Hans": "本例没有事先预约。",
        "zh-Hant": "本例沒有事先預約。"
      },
      "learner_prompt": {
        "en": "Listen and choose the meaning.",
        "zh-Hans": "听对方说话，选出意思。",
        "zh-Hant": "聽對方說話，選出意思。"
      },
      "phrasings": [
        {
          "audio_id": "restaurant-waitlist.reservation.p1.mp3",
          "audio_status": "未製作",
          "id": "restaurant-waitlist.reservation.p1",
          "role": "first",
          "speaker": "店員",
          "speed": "normal",
          "text": "ご予約はありますか。",
          "voice_locale": "ja-JP"
        },
        {
          "audio_id": "restaurant-waitlist.reservation.p2.mp3",
          "audio_status": "未製作",
          "id": "restaurant-waitlist.reservation.p2",
          "role": "review",
          "speaker": "店員",
          "speed": "normal",
          "text": "ご予約されていますか。",
          "voice_locale": "ja-JP"
        },
        {
          "audio_id": "restaurant-waitlist.reservation.p3.mp3",
          "audio_status": "未製作",
          "id": "restaurant-waitlist.reservation.p3",
          "role": "review",
          "speaker": "店員",
          "speed": "fast_and_ambience_pending",
          "text": "ご予約のお客様でしょうか。",
          "voice_locale": "ja-JP"
        }
      ],
      "response": "予約していません。",
      "response_audio": {
        "id": "restaurant-waitlist.reservation.response.mp3",
        "status": "未製作"
      },
      "response_translations": {
        "en": "I have not booked.",
        "zh-Hans": "没有预约。",
        "zh-Hant": "沒有預約。"
      },
      "short_id": "reservation",
      "speaker": "店員",
      "ui_state_transition_internal": "正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。",
      "visual_brief": {
        "brief": "顯示當題前提與說話者；不得在聽音前突出正確答案或顯示內部正確ID。",
        "pointer_note": null,
        "required_pointer": false,
        "status": "待製作或既有素材審核"
      },
      "work_time": {
        "review": "未進行",
        "rework": "未進行",
        "writing": "未逐題計時"
      }
    },
    "答後個案與回應": {
      "en": {
        "after_example": "In this example you have not booked.",
        "before": "You are at a restaurant reception. A staff member speaks.",
        "correct_feedback": "予約 means a reservation.",
        "original_context": "In this example you have not booked.",
        "response": "予約していません。",
        "response_translation": "I have not booked."
      },
      "zh-Hans": {
        "after_example": "本例没有事先预约。",
        "before": "你在餐厅接待处，店员开始说话。",
        "correct_feedback": "予約是预约。",
        "original_context": "本例没有事先预约。",
        "response": "予約していません。",
        "response_translation": "没有预约。"
      },
      "zh-Hant": {
        "after_example": "本例沒有事先預約。",
        "before": "你在餐廳接待處，店員開始說話。",
        "correct_feedback": "予約是預約。",
        "original_context": "本例沒有事先預約。",
        "response": "予約していません。",
        "response_translation": "沒有預約。"
      }
    },
    "解說": {
      "en": "予約 means a reservation.",
      "zh-Hans": "予約是预约。",
      "zh-Hant": "予約是預約。"
    },
    "選項": [
      "詢問是否有預約 / 詢問要不要點餐 / 詢問要不要外帶",
      "询问是否有预约 / 询问要不要点餐 / 询问要不要外带",
      "Asks whether you have a reservation / Asks whether you want to order / Asks whether you want takeaway"
    ]
  },
  "source_path": "scenes-jp-travel-01/draft-v3.json",
  "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
  "version_sha256": "71f003dcd6c0b734a4b79d4213870d10878ff78d7409b8f85271a8359e4cef93"
}
```
## restaurant-waitlist.write-name

```json
{
  "audio": [
    {
      "label": "p1 こちらにお名前をご記入ください。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.write-name.p1.mp3",
      "sha256": "603fdfec2f826649574f95a8f105976d0228a36b471ea701e912b56f8cae576d",
      "transcript_verified": "こちらにお名前をご記入ください。",
      "url": "/media/603fdfec2f826649574f95a8f105976d0228a36b471ea701e912b56f8cae576d"
    },
    {
      "label": "p2 お名前をこちらに書いてください。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.write-name.p2.mp3",
      "sha256": "ed7696bde9dffeb600644994dd1a32ed3ac19c6d5b7b3d75d32354948ac331b9",
      "transcript_verified": "お名前をこちらに書いてください。",
      "url": "/media/ed7696bde9dffeb600644994dd1a32ed3ac19c6d5b7b3d75d32354948ac331b9"
    },
    {
      "label": "p3 こちらの用紙にお名前をお願いします。",
      "path": "scenes-jp-travel-01/media-production-v1/audio/restaurant-waitlist.write-name.p3.mix.mp3",
      "sha256": "a5988e6ae6bead04823029fff494b88f66e2bb2e414003f7575cf6c1751b0fd0",
      "transcript_verified": "こちらの用紙にお名前をお願いします。",
      "url": "/media/a5988e6ae6bead04823029fff494b88f66e2bb2e414003f7575cf6c1751b0fd0"
    },
    {
      "label": "response はい、書きます。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.write-name.response.mp3",
      "sha256": "80d6b2f64132d2c4d53c97206b40d139e54d5278add76688856a37552df1de0f",
      "transcript_verified": "はい、書きます。",
      "url": "/media/80d6b2f64132d2c4d53c97206b40d139e54d5278add76688856a37552df1de0f"
    }
  ],
  "batch": "scenes-jp-travel-01",
  "candidate_revision": {
    "independent_review_sha256": "9cf0cd531312f23572203de09d977cb042d759be37f1518bcabe3140edd19874",
    "path": "scenes-three-audiences/jp-reveal-object-referents-2026-12-03/candidates.json",
    "sha256": "b1be153b99bc568b0b69cb3489bb213e39ba9807260f53681e80a9cb130810bf",
    "source_version_sha256": "19d9394659ad4a7378b4a29158b09ea9ea53a98e7bf1eaf2b33123182b840445"
  },
  "context": {
    "en": "You are at a restaurant reception. The staff member points to a sheet.",
    "zh-Hans": "你在餐厅接待处，店员指向一张纸。",
    "zh-Hant": "你在餐廳接待處，店員指向一張紙。"
  },
  "disabled": false,
  "id": "restaurant-waitlist.write-name",
  "images": [
    {
      "alt": "餐廳接待台有一張空白紙，箭頭指向紙張。",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/jp-reveal-object-referents-2026-12-03/restaurant-waitlist.write-name.before.zh-Hant.svg",
      "sha256": "475ca82bcbed1b3d76b73388289fd9eec3054571cdac4b7a44712b2081bb60d6",
      "url": "/media/475ca82bcbed1b3d76b73388289fd9eec3054571cdac4b7a44712b2081bb60d6"
    },
    {
      "alt": "餐廳接待台有一張空白紙，箭頭指向紙張。",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/jp-reveal-object-referents-2026-12-03/restaurant-waitlist.write-name.after.zh-Hant.svg",
      "sha256": "97b10b95f60b9416534dc82c7ea9c8e548b126ccf819289306ad4578b7a0bb98",
      "url": "/media/97b10b95f60b9416534dc82c7ea9c8e548b126ccf819289306ad4578b7a0bb98"
    },
    {
      "alt": "餐厅接待台有一张空白纸，箭头指向纸张。",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/jp-reveal-object-referents-2026-12-03/restaurant-waitlist.write-name.before.zh-Hans.svg",
      "sha256": "64168a4220543c8a6e2d578cca62391044828e7a78d2d34db724a59841e5b626",
      "url": "/media/64168a4220543c8a6e2d578cca62391044828e7a78d2d34db724a59841e5b626"
    },
    {
      "alt": "餐厅接待台有一张空白纸，箭头指向纸张。",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/jp-reveal-object-referents-2026-12-03/restaurant-waitlist.write-name.after.zh-Hans.svg",
      "sha256": "a5d1d90a3cf1941d9c0f18df31cf37195aa4def20d3c36a730b20c781ccdb71e",
      "url": "/media/a5d1d90a3cf1941d9c0f18df31cf37195aa4def20d3c36a730b20c781ccdb71e"
    },
    {
      "alt": "An arrow points to a blank sheet at the restaurant reception.",
      "label": "題前 en",
      "path": "scenes-three-audiences/jp-reveal-object-referents-2026-12-03/restaurant-waitlist.write-name.before.en.svg",
      "sha256": "e4e74c8b10973f191aca4d1b05c9c84933382f970108898f1767e29e0c985b5a",
      "url": "/media/e4e74c8b10973f191aca4d1b05c9c84933382f970108898f1767e29e0c985b5a"
    },
    {
      "alt": "An arrow points to a blank sheet at the restaurant reception.",
      "label": "答後 en",
      "path": "scenes-three-audiences/jp-reveal-object-referents-2026-12-03/restaurant-waitlist.write-name.after.en.svg",
      "sha256": "979b9ff0869af4f1a29443f19935f9779f7445fc7d4dd9dc451acb75561f25fe",
      "url": "/media/979b9ff0869af4f1a29443f19935f9779f7445fc7d4dd9dc451acb75561f25fe"
    }
  ],
  "review_text": {
    "三種問法": [
      "こちらにお名前をご記入ください。",
      "お名前をこちらに書いてください。",
      "こちらの用紙にお名前をお願いします。"
    ],
    "原題資料": {
      "atlas": {
        "candidates": [],
        "empty_policy": "若無適合候選，需產品確認空列或走主圖鑑查重相依，不可任意綁定。",
        "learning": "zh-ja",
        "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
        "unmatched_id_queries": []
      },
      "choices": [
        {
          "id": "a",
          "text": {
            "en": "Write your name on the sheet",
            "zh-Hans": "在纸上写姓名",
            "zh-Hant": "在紙上寫姓名"
          }
        },
        {
          "id": "b",
          "text": {
            "en": "Write the station name on the sheet",
            "zh-Hans": "在纸上写车站名称",
            "zh-Hant": "在紙上寫車站名稱"
          }
        },
        {
          "id": "c",
          "text": {
            "en": "Leave the restaurant immediately",
            "zh-Hans": "立即离开餐厅",
            "zh-Hant": "立刻離開餐廳"
          }
        }
      ],
      "correct_choice_id_internal": "a",
      "feedback": {
        "en": "お名前 is your name; 記入 means to write it in.",
        "zh-Hans": "お名前是姓名；記入是填写。",
        "zh-Hant": "お名前是姓名；記入是填寫。"
      },
      "followup_action": {
        "en": "Write the fictional name Hayashi on the waiting list.",
        "zh-Hans": "在名册写下虚构姓名林。",
        "zh-Hant": "在名冊寫下虛構姓名林。"
      },
      "id": "restaurant-waitlist.write-name",
      "learner_context": {
        "en": "The clerk points to the waiting list; your fictional name is Hayashi.",
        "zh-Hans": "店员指向候位名册；虚构姓名为林。",
        "zh-Hant": "店員指向候位名冊；虛構姓名為林。"
      },
      "learner_prompt": {
        "en": "Listen and choose the meaning.",
        "zh-Hans": "听对方说话，选出意思。",
        "zh-Hant": "聽對方說話，選出意思。"
      },
      "phrasings": [
        {
          "audio_id": "restaurant-waitlist.write-name.p1.mp3",
          "audio_status": "未製作",
          "id": "restaurant-waitlist.write-name.p1",
          "role": "first",
          "speaker": "店員",
          "speed": "normal",
          "text": "こちらにお名前をご記入ください。",
          "voice_locale": "ja-JP"
        },
        {
          "audio_id": "restaurant-waitlist.write-name.p2.mp3",
          "audio_status": "未製作",
          "id": "restaurant-waitlist.write-name.p2",
          "role": "review",
          "speaker": "店員",
          "speed": "normal",
          "text": "お名前をこちらに書いてください。",
          "voice_locale": "ja-JP"
        },
        {
          "audio_id": "restaurant-waitlist.write-name.p3.mp3",
          "audio_status": "未製作",
          "id": "restaurant-waitlist.write-name.p3",
          "role": "review",
          "speaker": "店員",
          "speed": "fast_and_ambience_pending",
          "text": "こちらの用紙にお名前をお願いします。",
          "voice_locale": "ja-JP"
        }
      ],
      "response": "はい、書きます。",
      "response_audio": {
        "id": "restaurant-waitlist.write-name.response.mp3",
        "status": "未製作"
      },
      "response_translations": {
        "en": "Yes, I will write it.",
        "zh-Hans": "好，我会写。",
        "zh-Hant": "好，我會寫。"
      },
      "short_id": "write-name",
      "speaker": "店員",
      "ui_state_transition_internal": "正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。",
      "visual_brief": {
        "brief": "顯示當題前提與說話者；不得在聽音前突出正確答案或顯示內部正確ID。",
        "pointer_note": "顯示與說話者指示一致的物件或方向；不得只以聲音中的こちら卻缺少指向。",
        "required_pointer": true,
        "status": "待製作或既有素材審核"
      },
      "work_time": {
        "review": "未進行",
        "rework": "未進行",
        "writing": "未逐題計時"
      }
    },
    "答後個案與回應": {
      "en": {
        "action": "",
        "after_example": "The clerk points to the waiting list; your fictional name is Hayashi.",
        "before": "You are at a restaurant reception. The staff member points to a sheet.",
        "correct_feedback": "お名前 is your name; 記入 means to write it in.",
        "original_context": "The clerk points to the waiting list; your fictional name is Hayashi.",
        "response": "はい、書きます。",
        "response_translation": "Yes, I will write it."
      },
      "zh-Hans": {
        "action": "",
        "after_example": "店员指向候位名册；虚构姓名为林。",
        "before": "你在餐厅接待处，店员指向一张纸。",
        "correct_feedback": "お名前是姓名；記入是填写。",
        "original_context": "店员指向候位名册；虚构姓名为林。",
        "response": "はい、書きます。",
        "response_translation": "好，我会写。"
      },
      "zh-Hant": {
        "action": "",
        "after_example": "店員指向候位名冊；虛構姓名為林。",
        "before": "你在餐廳接待處，店員指向一張紙。",
        "correct_feedback": "お名前是姓名；記入是填寫。",
        "original_context": "店員指向候位名冊；虛構姓名為林。",
        "response": "はい、書きます。",
        "response_translation": "好，我會寫。"
      }
    },
    "解說": {
      "en": "お名前 is your name; 記入 means to write it in.",
      "zh-Hans": "お名前是姓名；記入是填写。",
      "zh-Hant": "お名前是姓名；記入是填寫。"
    },
    "選項": [
      "在紙上寫姓名 / 在紙上寫電話號碼 / 在紙上寫用餐人數",
      "在纸上写姓名 / 在纸上写电话号码 / 在纸上写用餐人数",
      "Write your name on the sheet / Write your phone number on the sheet / Write the number of diners on the sheet"
    ]
  },
  "source_path": "scenes-jp-travel-01/draft-v3.json",
  "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
  "version_sha256": "b9700525edad55f1cea9a4e0c3fddad9f3ed2ac42cda8a438f6826f1fcdf3889"
}
```
## restaurant-waitlist.estimated-wait

```json
{
  "audio": [
    {
      "label": "p1 ２０分ほどお待ちいただきます。",
      "path": "scenes-three-audiences/twenty-minutes-review-2026-12-02/audio/p1-A.mp3",
      "sha256": "003679be08a62f97a5b1e20de4f8b74d19838bd963c824d2e110b2fc38f83431",
      "transcript_verified": "２０分ほどお待ちいただきます。",
      "url": "/media/003679be08a62f97a5b1e20de4f8b74d19838bd963c824d2e110b2fc38f83431"
    },
    {
      "label": "p2 お待ち時間は２０分くらいです。",
      "path": "scenes-three-audiences/twenty-minutes-review-2026-12-02/audio/p2-A.mp3",
      "sha256": "f8f698885461642cddfbc5a9a66850a5988aec17cbe1bd15af95c47a69782d60",
      "transcript_verified": "お待ち時間は２０分くらいです。",
      "url": "/media/f8f698885461642cddfbc5a9a66850a5988aec17cbe1bd15af95c47a69782d60"
    },
    {
      "label": "p3 ２０分程度お待ちください。",
      "path": "scenes-three-audiences/twenty-minutes-review-2026-12-02/audio/p3-A.mp3",
      "sha256": "52391dd7e2e48bbb3508204d01fec5ebc5d1f8c951d5289b7e9f914ba6298ef3",
      "transcript_verified": "２０分程度お待ちください。",
      "url": "/media/52391dd7e2e48bbb3508204d01fec5ebc5d1f8c951d5289b7e9f914ba6298ef3"
    },
    {
      "label": "response ２０分くらいですね。",
      "path": "scenes-three-audiences/twenty-minutes-review-2026-12-02/audio/response-A.mp3",
      "sha256": "1bcf2bf0dcaf380054738d8e138e2a24f2ff9d69230af834fdccae5061dbd530",
      "transcript_verified": "２０分くらいですね。",
      "url": "/media/1bcf2bf0dcaf380054738d8e138e2a24f2ff9d69230af834fdccae5061dbd530"
    }
  ],
  "batch": "scenes-jp-travel-01",
  "context": {
    "en": "You are on the list and ask how long the approximate wait is.",
    "zh-Hans": "已登记候位，询问约等多久；时间只是估计。",
    "zh-Hant": "已登記候位，詢問約等多久；時間只是估計。"
  },
  "disabled": false,
  "id": "restaurant-waitlist.estimated-wait",
  "images": [
    {
      "label": "題前靜態示意",
      "path": "scenes-jp-travel-01/visual-revision-v2/visuals/restaurant-neutral.svg",
      "sha256": "8ab27aab1ae2b4f04adad6286ef19e0d32737f2e5240a63a0be63fc0784a6822",
      "url": "/media/8ab27aab1ae2b4f04adad6286ef19e0d32737f2e5240a63a0be63fc0784a6822"
    }
  ],
  "pronunciation_note": "使用者已複聽同意本題四段候選 A；僅適用音檔，整題狀態請見下方。快速版已含音床，勿重疊。",
  "review_text": {
    "atlas": {
      "candidates": [],
      "empty_policy": "若無適合候選，需產品確認空列或走主圖鑑查重相依，不可任意綁定。",
      "learning": "zh-ja",
      "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
      "unmatched_id_queries": []
    },
    "choices": [
      {
        "id": "a",
        "text": {
          "en": "Wait about twenty minutes",
          "zh-Hans": "大约等二十分钟",
          "zh-Hant": "大約等二十分鐘"
        }
      },
      {
        "id": "b",
        "text": {
          "en": "Wait exactly two hours",
          "zh-Hans": "一定要等两小时",
          "zh-Hant": "一定要等兩小時"
        }
      },
      {
        "id": "c",
        "text": {
          "en": "Your table is ready now",
          "zh-Hans": "已经可以入座",
          "zh-Hant": "已經可以入座"
        }
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback": {
      "en": "ほど, くらい and 程度 indicate an approximation here.",
      "zh-Hans": "ほど、くらい、程度在这里均表示约略。",
      "zh-Hant": "ほど、くらい、程度在此都表示約略。"
    },
    "followup_action": null,
    "id": "restaurant-waitlist.estimated-wait",
    "learner_context": {
      "en": "You are on the list and ask how long the approximate wait is.",
      "zh-Hans": "已登记候位，询问约等多久；时间只是估计。",
      "zh-Hant": "已登記候位，詢問約等多久；時間只是估計。"
    },
    "learner_prompt": {
      "en": "Listen and choose the meaning.",
      "zh-Hans": "听对方说话，选出意思。",
      "zh-Hant": "聽對方說話，選出意思。"
    },
    "phrasings": [
      {
        "audio_id": "restaurant-waitlist.estimated-wait.p1.mp3",
        "audio_status": "未製作",
        "id": "restaurant-waitlist.estimated-wait.p1",
        "role": "first",
        "speaker": "店員",
        "speed": "normal",
        "text": "２０分ほどお待ちいただきます。",
        "voice_locale": "ja-JP"
      },
      {
        "audio_id": "restaurant-waitlist.estimated-wait.p2.mp3",
        "audio_status": "未製作",
        "id": "restaurant-waitlist.estimated-wait.p2",
        "role": "review",
        "speaker": "店員",
        "speed": "normal",
        "text": "お待ち時間は２０分くらいです。",
        "voice_locale": "ja-JP"
      },
      {
        "audio_id": "restaurant-waitlist.estimated-wait.p3.mp3",
        "audio_status": "未製作",
        "id": "restaurant-waitlist.estimated-wait.p3",
        "role": "review",
        "speaker": "店員",
        "speed": "fast_and_ambience_pending",
        "text": "２０分程度お待ちください。",
        "voice_locale": "ja-JP"
      }
    ],
    "response": "２０分くらいですね。",
    "response_audio": {
      "id": "restaurant-waitlist.estimated-wait.response.mp3",
      "status": "未製作"
    },
    "response_translations": {
      "en": "About twenty minutes, right?",
      "zh-Hans": "大约二十分钟，对吧。",
      "zh-Hant": "大約二十分鐘，對吧。"
    },
    "short_id": "estimated-wait",
    "speaker": "店員",
    "ui_state_transition_internal": "正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。",
    "visual_brief": {
      "brief": "顯示當題前提與說話者；不得在聽音前突出正確答案或顯示內部正確ID。",
      "pointer_note": null,
      "required_pointer": false,
      "status": "待製作或既有素材審核"
    },
    "work_time": {
      "review": "未進行",
      "rework": "未進行",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-jp-travel-01/draft-v3.json",
  "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
  "version_sha256": "c157c431b5fa51c0c481215fa94970a8e8d3b8a7b472a74d077e435da6caba1e"
}
```
## restaurant-waitlist.stay-nearby

```json
{
  "audio": [
    {
      "label": "p1 お呼びするまで、店の入口付近でお待ちください。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.stay-nearby.p1.mp3",
      "sha256": "bc31d2f8a1d1f28063a4b1bd2b3092fbf67d36aa31b4a7b68c479fc29c9f3eec",
      "transcript_verified": "お呼びするまで、店の入口付近でお待ちください。",
      "url": "/media/bc31d2f8a1d1f28063a4b1bd2b3092fbf67d36aa31b4a7b68c479fc29c9f3eec"
    },
    {
      "label": "p2 番号をお呼びするまで、お店の入口の近くでお待ちください。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.stay-nearby.p2.mp3",
      "sha256": "5391289484bcd85407e69e8af8885522f55db6f7e946300e9f495cd3b6ea283b",
      "transcript_verified": "番号をお呼びするまで、お店の入口の近くでお待ちください。",
      "url": "/media/5391289484bcd85407e69e8af8885522f55db6f7e946300e9f495cd3b6ea283b"
    },
    {
      "label": "p3 店の入口のそばで、お呼びするまでお待ちください。",
      "path": "scenes-jp-travel-01/media-production-v1/audio/restaurant-waitlist.stay-nearby.p3.mix.mp3",
      "sha256": "9ece9814f3022e5976874fd7b66438703c636976adb7bf682484eca129bf1e8d",
      "transcript_verified": "店の入口のそばで、お呼びするまでお待ちください。",
      "url": "/media/9ece9814f3022e5976874fd7b66438703c636976adb7bf682484eca129bf1e8d"
    },
    {
      "label": "response ここで待ちます。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.stay-nearby.response.mp3",
      "sha256": "790031e1d45fbec5f9909d0706cd07888ff9112ae4befc328a97fbfd55d6606a",
      "transcript_verified": "ここで待ちます。",
      "url": "/media/790031e1d45fbec5f9909d0706cd07888ff9112ae4befc328a97fbfd55d6606a"
    }
  ],
  "batch": "scenes-jp-travel-01",
  "candidate_revision": {
    "independent_review_sha256": "3c4603b2ab39a8827be093b60e01c192e2598df8c9abe3082e51eb450601e167",
    "path": "scenes-three-audiences/jp-reveal-same-context-choices-2026-12-03/candidates.json",
    "sha256": "b8992b5799c69a661f7cc6d7935080c511c07a7795f45cdace3fc23ada2205f8",
    "source_version_sha256": "5a3a34f119d9673deb1fac901a6e74a6c60d048b0cb1d5fa5b01a61815ea9320"
  },
  "context": {
    "en": "You have a fictional queue ticket; staff explain what to do while waiting.",
    "zh-Hans": "已取到虚构号码牌，店员说明如何等候。",
    "zh-Hant": "已取到虛構號碼牌，店員說明如何等候。"
  },
  "disabled": false,
  "id": "restaurant-waitlist.stay-nearby",
  "images": [
    {
      "alt": "虛構情境圖，請參照題前或答後文字。",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/jp-reveal-same-context-choices-2026-12-03/restaurant-waitlist.stay-nearby.before.zh-Hant.svg",
      "sha256": "cb866dcd6f6b71cf51eb6d242d5a773b1dfec0d89105e4332dc3ec6acebcce13",
      "url": "/media/cb866dcd6f6b71cf51eb6d242d5a773b1dfec0d89105e4332dc3ec6acebcce13"
    },
    {
      "alt": "虛構情境圖，請參照題前或答後文字。",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/jp-reveal-same-context-choices-2026-12-03/restaurant-waitlist.stay-nearby.after.zh-Hant.svg",
      "sha256": "cb866dcd6f6b71cf51eb6d242d5a773b1dfec0d89105e4332dc3ec6acebcce13",
      "url": "/media/cb866dcd6f6b71cf51eb6d242d5a773b1dfec0d89105e4332dc3ec6acebcce13"
    },
    {
      "alt": "虚构情境图，请参照题前或答后文字。",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/jp-reveal-same-context-choices-2026-12-03/restaurant-waitlist.stay-nearby.before.zh-Hans.svg",
      "sha256": "04be133bd729d382c3157a083266ba867d4d2376bee79ee08bdb6a3b17aa2152",
      "url": "/media/04be133bd729d382c3157a083266ba867d4d2376bee79ee08bdb6a3b17aa2152"
    },
    {
      "alt": "虚构情境图，请参照题前或答后文字。",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/jp-reveal-same-context-choices-2026-12-03/restaurant-waitlist.stay-nearby.after.zh-Hans.svg",
      "sha256": "04be133bd729d382c3157a083266ba867d4d2376bee79ee08bdb6a3b17aa2152",
      "url": "/media/04be133bd729d382c3157a083266ba867d4d2376bee79ee08bdb6a3b17aa2152"
    },
    {
      "alt": "Fictional scene illustration; refer to the context text.",
      "label": "題前 en",
      "path": "scenes-three-audiences/jp-reveal-same-context-choices-2026-12-03/restaurant-waitlist.stay-nearby.before.en.svg",
      "sha256": "7a0adfd40515a4140edf46cd1c02402722e6e963719999d5501fc8cc2fc6f0fb",
      "url": "/media/7a0adfd40515a4140edf46cd1c02402722e6e963719999d5501fc8cc2fc6f0fb"
    },
    {
      "alt": "Fictional scene illustration; refer to the context text.",
      "label": "答後 en",
      "path": "scenes-three-audiences/jp-reveal-same-context-choices-2026-12-03/restaurant-waitlist.stay-nearby.after.en.svg",
      "sha256": "7a0adfd40515a4140edf46cd1c02402722e6e963719999d5501fc8cc2fc6f0fb",
      "url": "/media/7a0adfd40515a4140edf46cd1c02402722e6e963719999d5501fc8cc2fc6f0fb"
    }
  ],
  "review_text": {
    "三種問法": [
      "お呼びするまで、店の入口付近でお待ちください。",
      "番号をお呼びするまで、お店の入口の近くでお待ちください。",
      "店の入口のそばで、お呼びするまでお待ちください。"
    ],
    "原題資料": {
      "atlas": {
        "candidates": [],
        "empty_policy": "若無適合候選，需產品確認空列或走主圖鑑查重相依，不可任意綁定。",
        "learning": "zh-ja",
        "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
        "unmatched_id_queries": []
      },
      "choices": [
        {
          "id": "a",
          "text": {
            "en": "Wait nearby to be called",
            "zh-Hans": "在附近等候叫号",
            "zh-Hant": "在附近等候叫號"
          }
        },
        {
          "id": "b",
          "text": {
            "en": "Go shopping far away for an hour",
            "zh-Hans": "先去远处购物一小时",
            "zh-Hant": "先去遠處購物一小時"
          }
        },
        {
          "id": "c",
          "text": {
            "en": "Throw away the queue ticket",
            "zh-Hans": "丢掉号码牌",
            "zh-Hant": "丟掉號碼牌"
          }
        }
      ],
      "correct_choice_id_internal": "a",
      "feedback": {
        "en": "店の入口付近 means near the shop entrance; wait there to be called.",
        "zh-Hans": "店の入口付近是店门口附近；在此等候叫号。",
        "zh-Hant": "店の入口付近是店門口附近；在此等候叫號。"
      },
      "followup_action": {
        "en": "Wait near the entrance to be called.",
        "zh-Hans": "在店入口附近等候叫号。",
        "zh-Hant": "在店入口附近等候叫號。"
      },
      "id": "restaurant-waitlist.stay-nearby",
      "learner_context": {
        "en": "You have a fictional queue ticket; staff explain what to do while waiting.",
        "zh-Hans": "已取到虚构号码牌，店员说明如何等候。",
        "zh-Hant": "已取到虛構號碼牌，店員說明如何等候。"
      },
      "learner_prompt": {
        "en": "Listen and choose the meaning.",
        "zh-Hans": "听对方说话，选出意思。",
        "zh-Hant": "聽對方說話，選出意思。"
      },
      "phrasings": [
        {
          "audio_id": "restaurant-waitlist.stay-nearby.p1.mp3",
          "audio_status": "未製作",
          "id": "restaurant-waitlist.stay-nearby.p1",
          "role": "first",
          "speaker": "店員",
          "speed": "normal",
          "text": "お呼びするまで、店の入口付近でお待ちください。",
          "voice_locale": "ja-JP"
        },
        {
          "audio_id": "restaurant-waitlist.stay-nearby.p2.mp3",
          "audio_status": "未製作",
          "id": "restaurant-waitlist.stay-nearby.p2",
          "role": "review",
          "speaker": "店員",
          "speed": "normal",
          "text": "番号をお呼びするまで、お店の入口の近くでお待ちください。",
          "voice_locale": "ja-JP"
        },
        {
          "audio_id": "restaurant-waitlist.stay-nearby.p3.mp3",
          "audio_status": "未製作",
          "id": "restaurant-waitlist.stay-nearby.p3",
          "role": "review",
          "speaker": "店員",
          "speed": "fast_and_ambience_pending",
          "text": "店の入口のそばで、お呼びするまでお待ちください。",
          "voice_locale": "ja-JP"
        }
      ],
      "response": "ここで待ちます。",
      "response_audio": {
        "id": "restaurant-waitlist.stay-nearby.response.mp3",
        "status": "未製作"
      },
      "response_translations": {
        "en": "I will wait here.",
        "zh-Hans": "我在这里等。",
        "zh-Hant": "我在這裡等。"
      },
      "short_id": "stay-nearby",
      "speaker": "店員",
      "ui_state_transition_internal": "正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。",
      "visual_brief": {
        "brief": "顯示當題前提與說話者；不得在聽音前突出正確答案或顯示內部正確ID。",
        "pointer_note": null,
        "required_pointer": false,
        "status": "待製作或既有素材審核"
      },
      "work_time": {
        "review": "未進行",
        "rework": "未進行",
        "writing": "未逐題計時"
      }
    },
    "答後個案與回應": {
      "en": {
        "after_example": "You have a fictional queue ticket; staff explain what to do while waiting.",
        "before": "You have a fictional queue ticket; staff explain what to do while waiting.",
        "correct_feedback": "店の入口付近 means near the shop entrance; wait there to be called.",
        "original_context": "You have a fictional queue ticket; staff explain what to do while waiting.",
        "response": "ここで待ちます。",
        "response_translation": "I will wait here."
      },
      "zh-Hans": {
        "after_example": "已取到虚构号码牌，店员说明如何等候。",
        "before": "已取到虚构号码牌，店员说明如何等候。",
        "correct_feedback": "店の入口付近是店门口附近；在此等候叫号。",
        "original_context": "已取到虚构号码牌，店员说明如何等候。",
        "response": "ここで待ちます。",
        "response_translation": "我在这里等。"
      },
      "zh-Hant": {
        "after_example": "已取到虛構號碼牌，店員說明如何等候。",
        "before": "已取到虛構號碼牌，店員說明如何等候。",
        "correct_feedback": "店の入口付近是店門口附近；在此等候叫號。",
        "original_context": "已取到虛構號碼牌，店員說明如何等候。",
        "response": "ここで待ちます。",
        "response_translation": "我在這裡等。"
      }
    },
    "解說": {
      "en": "店の入口付近 means near the shop entrance; wait there to be called.",
      "zh-Hans": "店の入口付近是店门口附近；在此等候叫号。",
      "zh-Hant": "店の入口付近是店門口附近；在此等候叫號。"
    },
    "選項": [
      "在店入口附近等候叫號 / 在店內座位等候叫號 / 在隔壁店門口等候叫號",
      "在店入口附近等候叫号 / 在店内座位等候叫号 / 在隔壁店门口等候叫号",
      "Wait near this shop entrance to be called / Wait at a seat inside the shop to be called / Wait at the neighbouring shop entrance to be called"
    ]
  },
  "source_path": "scenes-jp-travel-01/draft-v3.json",
  "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
  "version_sha256": "8f79a1a5b7c77229fd57e625643859d88b9c3dffd7b392d6ab4b9b73e7c8c4cf"
}
```
## restaurant-waitlist.counter-seat

```json
{
  "audio": [
    {
      "label": "p1 カウンター席でもよろしいですか。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.counter-seat.p1.mp3",
      "sha256": "1c74518be30f79aa3ab25ae174b7368271c863c33bd61982dd85305c57a2af72",
      "transcript_verified": "カウンター席でもよろしいですか。",
      "url": "/media/1c74518be30f79aa3ab25ae174b7368271c863c33bd61982dd85305c57a2af72"
    },
    {
      "label": "p2 カウンターのお席でも大丈夫ですか。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.counter-seat.p2.mp3",
      "sha256": "6cd462ba360b281ffaaff25eb6d29fc030dfd3c6e4cb846a815e2d7a2bf4ddd5",
      "transcript_verified": "カウンターのお席でも大丈夫ですか。",
      "url": "/media/6cd462ba360b281ffaaff25eb6d29fc030dfd3c6e4cb846a815e2d7a2bf4ddd5"
    },
    {
      "label": "p3 カウンター席でよろしいでしょうか。",
      "path": "scenes-jp-travel-01/media-production-v1/audio/restaurant-waitlist.counter-seat.p3.mix.mp3",
      "sha256": "8a91122589de73b172ff4382a09e496c4c72d7c140e33612d3c3804e2b31d929",
      "transcript_verified": "カウンター席でよろしいでしょうか。",
      "url": "/media/8a91122589de73b172ff4382a09e496c4c72d7c140e33612d3c3804e2b31d929"
    },
    {
      "label": "response カウンターで大丈夫です。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.counter-seat.response.mp3",
      "sha256": "8f007b864ac315f02d768b8f3308196a40ab7a7607fc6ee6b076dcadf469b1aa",
      "transcript_verified": "カウンターで大丈夫です。",
      "url": "/media/8f007b864ac315f02d768b8f3308196a40ab7a7607fc6ee6b076dcadf469b1aa"
    }
  ],
  "batch": "scenes-jp-travel-01",
  "candidate_revision": {
    "independent_review_sha256": "36f8a58f1d2cef3d2d62d481f0f78b5a01967568f461c4beb738970b51c15422",
    "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/candidates.json",
    "sha256": "c0b0ee2c17bb1e35019427c6c18a090634ac13ceeee5c8980e101e94d41aba9f",
    "source_version_sha256": "78d1114011128ff87766f0e924a2b854f98969381b570df932e2edab961d7a0c"
  },
  "context": {
    "en": "You are at a restaurant reception. A staff member speaks.",
    "zh-Hans": "你在餐厅接待处，店员开始说话。",
    "zh-Hant": "你在餐廳接待處，店員開始說話。"
  },
  "disabled": false,
  "id": "restaurant-waitlist.counter-seat",
  "images": [
    {
      "alt": "你在餐廳接待處，店員開始說話。",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.counter-seat.before.zh-Hant.svg",
      "sha256": "2d45a781320ba0a8e2c73d7aece2928c4570a3979c1acee1479666792a9669a7",
      "url": "/media/2d45a781320ba0a8e2c73d7aece2928c4570a3979c1acee1479666792a9669a7"
    },
    {
      "alt": "兩人可接受坐吧台；店員確認座位。",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.counter-seat.after.zh-Hant.svg",
      "sha256": "9e5192e088e8b690c967ad3d34551e39ee2ae44653523387db34044cdf2aea21",
      "url": "/media/9e5192e088e8b690c967ad3d34551e39ee2ae44653523387db34044cdf2aea21"
    },
    {
      "alt": "你在餐厅接待处，店员开始说话。",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.counter-seat.before.zh-Hans.svg",
      "sha256": "0d905ee6021b1c318fbe79d269646910bf73b93e1c8e907d27a108d74e053a16",
      "url": "/media/0d905ee6021b1c318fbe79d269646910bf73b93e1c8e907d27a108d74e053a16"
    },
    {
      "alt": "两人可以坐吧台；店员确认座位。",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.counter-seat.after.zh-Hans.svg",
      "sha256": "34ae42b51ee4eaf149221c61411b6959fd549646d0f1e42e80660c91b7c89a8a",
      "url": "/media/34ae42b51ee4eaf149221c61411b6959fd549646d0f1e42e80660c91b7c89a8a"
    },
    {
      "alt": "You are at a restaurant reception. A staff member speaks.",
      "label": "題前 en",
      "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.counter-seat.before.en.svg",
      "sha256": "3823011f0582c6d143a90e39b22e29f4e07737eeb6d9686e71d11b739dc4a873",
      "url": "/media/3823011f0582c6d143a90e39b22e29f4e07737eeb6d9686e71d11b739dc4a873"
    },
    {
      "alt": "Both of you are willing to sit at the counter; staff check.",
      "label": "答後 en",
      "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.counter-seat.after.en.svg",
      "sha256": "b51945a4a7349171817ed3acdee1bdca06c85a5f677338c0ca441b594e5faa01",
      "url": "/media/b51945a4a7349171817ed3acdee1bdca06c85a5f677338c0ca441b594e5faa01"
    }
  ],
  "review_text": {
    "三種問法": [
      "カウンター席でもよろしいですか。",
      "カウンターのお席でも大丈夫ですか。",
      "カウンター席でよろしいでしょうか。"
    ],
    "原題資料": {
      "atlas": {
        "candidates": [
          {
            "chinese": "吧檯座位",
            "headword": "カウンター席",
            "id": "counter-seat",
            "note": "依情境物件出現才可連結；不把器具釋為動作",
            "status": "API存在；僅候選，尚待逐題語意／圖像／權益核對"
          }
        ],
        "empty_policy": "若無適合候選，需產品確認空列或走主圖鑑查重相依，不可任意綁定。",
        "learning": "zh-ja",
        "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
        "unmatched_id_queries": []
      },
      "choices": [
        {
          "id": "a",
          "text": {
            "en": "Checks whether counter seats are acceptable",
            "zh-Hans": "确认吧台座位可不可以",
            "zh-Hant": "確認吧台座位可不可以"
          }
        },
        {
          "id": "b",
          "text": {
            "en": "Checks whether you want to pay",
            "zh-Hans": "确认要不要付款",
            "zh-Hant": "確認要不要付款"
          }
        },
        {
          "id": "c",
          "text": {
            "en": "Checks what you want to drink",
            "zh-Hans": "确认想喝什么",
            "zh-Hant": "確認想喝什麼"
          }
        }
      ],
      "correct_choice_id_internal": "a",
      "feedback": {
        "en": "カウンター席 means counter seating.",
        "zh-Hans": "カウンター席是吧台座位。",
        "zh-Hant": "カウンター席是吧台座位。"
      },
      "followup_action": null,
      "id": "restaurant-waitlist.counter-seat",
      "learner_context": {
        "en": "Both of you are willing to sit at the counter; staff check.",
        "zh-Hans": "两人可以坐吧台；店员确认座位。",
        "zh-Hant": "兩人可接受坐吧台；店員確認座位。"
      },
      "learner_prompt": {
        "en": "Listen and choose the meaning.",
        "zh-Hans": "听对方说话，选出意思。",
        "zh-Hant": "聽對方說話，選出意思。"
      },
      "phrasings": [
        {
          "audio_id": "restaurant-waitlist.counter-seat.p1.mp3",
          "audio_status": "未製作",
          "id": "restaurant-waitlist.counter-seat.p1",
          "role": "first",
          "speaker": "店員",
          "speed": "normal",
          "text": "カウンター席でもよろしいですか。",
          "voice_locale": "ja-JP"
        },
        {
          "audio_id": "restaurant-waitlist.counter-seat.p2.mp3",
          "audio_status": "未製作",
          "id": "restaurant-waitlist.counter-seat.p2",
          "role": "review",
          "speaker": "店員",
          "speed": "normal",
          "text": "カウンターのお席でも大丈夫ですか。",
          "voice_locale": "ja-JP"
        },
        {
          "audio_id": "restaurant-waitlist.counter-seat.p3.mp3",
          "audio_status": "未製作",
          "id": "restaurant-waitlist.counter-seat.p3",
          "role": "review",
          "speaker": "店員",
          "speed": "fast_and_ambience_pending",
          "text": "カウンター席でよろしいでしょうか。",
          "voice_locale": "ja-JP"
        }
      ],
      "response": "カウンターで大丈夫です。",
      "response_audio": {
        "id": "restaurant-waitlist.counter-seat.response.mp3",
        "status": "未製作"
      },
      "response_translations": {
        "en": "The counter is fine.",
        "zh-Hans": "坐吧台可以。",
        "zh-Hant": "坐吧台可以。"
      },
      "short_id": "counter-seat",
      "speaker": "店員",
      "ui_state_transition_internal": "正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。",
      "visual_brief": {
        "brief": "顯示當題前提與說話者；不得在聽音前突出正確答案或顯示內部正確ID。",
        "pointer_note": null,
        "required_pointer": false,
        "status": "待製作或既有素材審核"
      },
      "work_time": {
        "review": "未進行",
        "rework": "未進行",
        "writing": "未逐題計時"
      }
    },
    "答後個案與回應": {
      "en": {
        "after_example": "Both of you are willing to sit at the counter; staff check.",
        "before": "You are at a restaurant reception. A staff member speaks.",
        "correct_feedback": "カウンター席 means counter seating.",
        "original_context": "Both of you are willing to sit at the counter; staff check.",
        "response": "カウンターで大丈夫です。",
        "response_translation": "The counter is fine."
      },
      "zh-Hans": {
        "after_example": "两人可以坐吧台；店员确认座位。",
        "before": "你在餐厅接待处，店员开始说话。",
        "correct_feedback": "カウンター席是吧台座位。",
        "original_context": "两人可以坐吧台；店员确认座位。",
        "response": "カウンターで大丈夫です。",
        "response_translation": "坐吧台可以。"
      },
      "zh-Hant": {
        "after_example": "兩人可接受坐吧台；店員確認座位。",
        "before": "你在餐廳接待處，店員開始說話。",
        "correct_feedback": "カウンター席是吧台座位。",
        "original_context": "兩人可接受坐吧台；店員確認座位。",
        "response": "カウンターで大丈夫です。",
        "response_translation": "坐吧台可以。"
      }
    },
    "解說": {
      "en": "カウンター席 means counter seating.",
      "zh-Hans": "カウンター席是吧台座位。",
      "zh-Hant": "カウンター席是吧台座位。"
    },
    "選項": [
      "確認吧台座位可不可以 / 確認要不要付款 / 確認想喝什麼",
      "确认吧台座位可不可以 / 确认要不要付款 / 确认想喝什么",
      "Checks whether counter seats are acceptable / Checks whether you want to pay / Checks what you want to drink"
    ]
  },
  "source_path": "scenes-jp-travel-01/draft-v3.json",
  "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
  "version_sha256": "468a7c79edbaee062bbb2eebe8b93334826fe53c17c2b93984ecbd1466979943"
}
```

## 日本實景：同版題級使用者收件

下列依原始使用者匯出、固定來源頁 data 與 manifest 對齊題目 ID、版本及 source_version，逐筆保留原文字、媒體引用及資產 SHA；收件 SHA `d759898e308be41baaa252de76a6791063d60acc6cb76dd400c6d004c0742083`。此為當時題級可採用，不推定每種語言或音段逐一審查、已複製圖片、UI 或正式整合。答後材料不得提前顯示；如上方另有較新已採用版本，以較新具體決定為準，不能用此歷史實景覆蓋。各場後續候選／決定仍需逐一核對。

```json
[
  {
    "decision": {
      "review_file": "tuji-jp-restaurant-waitlist-realistic-v2-review.json",
      "review_sha256": "f5c466fb1405ca8fe8a2974ee966d118b7341baa16816057b3bd23640c99f579",
      "manifest": "docs/content/scenes-three-audiences/jp-restaurant-waitlist-realistic-v2-2026-12-04/manifest.json",
      "manifest_sha256": "b9eb0d94bf49e2b973f98944769c877d9dd85c00ebf49cadc52082a77e2feb0a",
      "question_id": "restaurant-waitlist.party-size",
      "version_sha256": "546be03cf4490b3057a8da8e90a9eeb84d0fb96da0fe50f8fbbd2ba0e4a41ff9",
      "source_version": "4e94427593ca45e2e5238f878bdd0d42ea3ca7b9fb8637623a3f9a29cf34281e",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "restaurant-waitlist.party-size",
      "batch": "scenes-jp-travel-01",
      "context": {
        "en": "You are at a restaurant reception. A staff member speaks.",
        "zh-Hans": "你在餐厅接待处，店员开始说话。",
        "zh-Hant": "你在餐廳接待處，店員開始說話。"
      },
      "audio": [
        {
          "label": "p1 何名様ですか。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.party-size.p1.mp3",
          "sha256": "cfe69697d5c4e36837ec6b22370d054c5da14cbd08172cdc2e4f3bb11a4d3789",
          "transcript_verified": "何名様ですか。",
          "url": "/media/cfe69697d5c4e36837ec6b22370d054c5da14cbd08172cdc2e4f3bb11a4d3789"
        },
        {
          "label": "p2 お客様は何名様ですか。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.party-size.p2.mp3",
          "sha256": "8b6510ac573e4b86b8343ebd33a63e893e2c5703f6cd6161e3086910c11001a7",
          "transcript_verified": "お客様は何名様ですか。",
          "url": "/media/8b6510ac573e4b86b8343ebd33a63e893e2c5703f6cd6161e3086910c11001a7"
        },
        {
          "label": "p3 ご来店は何名様でしょうか。",
          "path": "scenes-jp-travel-01/media-production-v1/audio/restaurant-waitlist.party-size.p3.mix.mp3",
          "sha256": "c8e3840c4bbe7a43e8cf9e5238956b1c62fe7a5edeb7a3e1d6326d350d688f19",
          "transcript_verified": "ご来店は何名様でしょうか。",
          "url": "/media/c8e3840c4bbe7a43e8cf9e5238956b1c62fe7a5edeb7a3e1d6326d350d688f19"
        },
        {
          "label": "response 二人です。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.party-size.response.mp3",
          "sha256": "fd64a986313212e04e1cfc393534352c2a52ee263e414afae9501d7f6b5e4d57",
          "transcript_verified": "二人です。",
          "url": "/media/fd64a986313212e04e1cfc393534352c2a52ee263e414afae9501d7f6b5e4d57"
        }
      ],
      "review_text": {
        "三種問法": [
          "何名様ですか。",
          "お客様は何名様ですか。",
          "ご来店は何名様でしょうか。"
        ],
        "原題資料": {
          "atlas": {
            "candidates": [],
            "empty_policy": "若無適合候選，需產品確認空列或走主圖鑑查重相依，不可任意綁定。",
            "learning": "zh-ja",
            "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
            "unmatched_id_queries": []
          },
          "choices": [
            {
              "id": "a",
              "text": {
                "en": "Asks how many people",
                "zh-Hans": "询问人数",
                "zh-Hant": "詢問人數"
              }
            },
            {
              "id": "b",
              "text": {
                "en": "Asks your name",
                "zh-Hans": "询问姓名",
                "zh-Hant": "詢問姓名"
              }
            },
            {
              "id": "c",
              "text": {
                "en": "Asks how you will pay",
                "zh-Hans": "询问付款方式",
                "zh-Hant": "詢問付款方式"
              }
            }
          ],
          "correct_choice_id_internal": "a",
          "feedback": {
            "en": "二人 is read ふたり.",
            "zh-Hans": "二人读作ふたり。",
            "zh-Hant": "二人讀作ふたり。"
          },
          "followup_action": null,
          "id": "restaurant-waitlist.party-size",
          "learner_context": {
            "en": "You and a friend arrive: two people in total.",
            "zh-Hans": "你和朋友到店，共两位。",
            "zh-Hant": "你和朋友到店，總共兩位。"
          },
          "learner_prompt": {
            "en": "Listen and choose the meaning.",
            "zh-Hans": "听对方说话，选出意思。",
            "zh-Hant": "聽對方說話，選出意思。"
          },
          "phrasings": [
            {
              "audio_id": "restaurant-waitlist.party-size.p1.mp3",
              "audio_status": "未製作",
              "id": "restaurant-waitlist.party-size.p1",
              "role": "first",
              "speaker": "店員",
              "speed": "normal",
              "text": "何名様ですか。",
              "voice_locale": "ja-JP"
            },
            {
              "audio_id": "restaurant-waitlist.party-size.p2.mp3",
              "audio_status": "未製作",
              "id": "restaurant-waitlist.party-size.p2",
              "role": "review",
              "speaker": "店員",
              "speed": "normal",
              "text": "お客様は何名様ですか。",
              "voice_locale": "ja-JP"
            },
            {
              "audio_id": "restaurant-waitlist.party-size.p3.mp3",
              "audio_status": "未製作",
              "id": "restaurant-waitlist.party-size.p3",
              "role": "review",
              "speaker": "店員",
              "speed": "fast_and_ambience_pending",
              "text": "ご来店は何名様でしょうか。",
              "voice_locale": "ja-JP"
            }
          ],
          "response": "二人です。",
          "response_audio": {
            "id": "restaurant-waitlist.party-size.response.mp3",
            "status": "未製作"
          },
          "response_translations": {
            "en": "Two people.",
            "zh-Hans": "两位。",
            "zh-Hant": "兩位。"
          },
          "short_id": "party-size",
          "speaker": "店員",
          "ui_state_transition_internal": "正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。",
          "visual_brief": {
            "brief": "顯示當題前提與說話者；不得在聽音前突出正確答案或顯示內部正確ID。",
            "pointer_note": null,
            "required_pointer": false,
            "status": "待製作或既有素材審核"
          },
          "work_time": {
            "review": "未進行",
            "rework": "未進行",
            "writing": "未逐題計時"
          }
        },
        "答後個案與回應": {
          "en": {
            "after_example": "You and a friend arrive: two people in total.",
            "before": "You are at a restaurant reception. A staff member speaks.",
            "correct_feedback": "二人 is read ふたり.",
            "original_context": "You and a friend arrive: two people in total.",
            "response": "二人です。",
            "response_translation": "Two people."
          },
          "zh-Hans": {
            "after_example": "你和朋友到店，共两位。",
            "before": "你在餐厅接待处，店员开始说话。",
            "correct_feedback": "二人读作ふたり。",
            "original_context": "你和朋友到店，共两位。",
            "response": "二人です。",
            "response_translation": "两位。"
          },
          "zh-Hant": {
            "after_example": "你和朋友到店，總共兩位。",
            "before": "你在餐廳接待處，店員開始說話。",
            "correct_feedback": "二人讀作ふたり。",
            "original_context": "你和朋友到店，總共兩位。",
            "response": "二人です。",
            "response_translation": "兩位。"
          }
        },
        "解說": {
          "en": "二人 is read ふたり.",
          "zh-Hans": "二人读作ふたり。",
          "zh-Hant": "二人讀作ふたり。"
        },
        "選項": [
          "詢問人數 / 詢問姓名 / 詢問付款方式",
          "询问人数 / 询问姓名 / 询问付款方式",
          "Asks how many people / Asks your name / Asks how you will pay"
        ]
      },
      "warning": null,
      "source_version": "4e94427593ca45e2e5238f878bdd0d42ea3ca7b9fb8637623a3f9a29cf34281e",
      "version_sha256": "546be03cf4490b3057a8da8e90a9eeb84d0fb96da0fe50f8fbbd2ba0e4a41ff9"
    },
    "data_sha256": "b93946fd1cca60ad0f1016675fd55c760e75032293d40f75aea511baeadeca04",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "0247b5741ed3e9c1c5eeb4632d69f89bcbdc934bb8af4cd0be830f9a8d060d3b",
      "sheet.png": "815d779020be728e4a5ea2d928fae8389c52c9bf7d3d6b300e65313034d34fef",
      "index.html": "df01ef410533431683cf23cf22101afb1d8ebcc9b1a6c5715442d56b0930fe48",
      "app.js": "932451ecdfe75f263eb998aff4f886fb3610e25016b9c5a8acc96604e891deec",
      "data.json": "b93946fd1cca60ad0f1016675fd55c760e75032293d40f75aea511baeadeca04"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-restaurant-waitlist-realistic-v2-review.json",
      "review_sha256": "f5c466fb1405ca8fe8a2974ee966d118b7341baa16816057b3bd23640c99f579",
      "manifest": "docs/content/scenes-three-audiences/jp-restaurant-waitlist-realistic-v2-2026-12-04/manifest.json",
      "manifest_sha256": "b9eb0d94bf49e2b973f98944769c877d9dd85c00ebf49cadc52082a77e2feb0a",
      "question_id": "restaurant-waitlist.reservation",
      "version_sha256": "534cdeadb40edbf594cb3294c79d3786e3d3a6c6f1799dcf26685becb1a77164",
      "source_version": "71f003dcd6c0b734a4b79d4213870d10878ff78d7409b8f85271a8359e4cef93",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "restaurant-waitlist.reservation",
      "batch": "scenes-jp-travel-01",
      "context": {
        "en": "You are at a restaurant reception. A staff member speaks.",
        "zh-Hans": "你在餐厅接待处，店员开始说话。",
        "zh-Hant": "你在餐廳接待處，店員開始說話。"
      },
      "audio": [
        {
          "label": "p1 ご予約はありますか。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.reservation.p1.mp3",
          "sha256": "48859fa2f482172de115be86536d5ba43395592b846396f704dedef794453534",
          "transcript_verified": "ご予約はありますか。",
          "url": "/media/48859fa2f482172de115be86536d5ba43395592b846396f704dedef794453534"
        },
        {
          "label": "p2 ご予約されていますか。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.reservation.p2.mp3",
          "sha256": "7e3d19370433a92b04c8ee5d6c86fe1a0293017bc39e9a6fb86d378bfb9c4a11",
          "transcript_verified": "ご予約されていますか。",
          "url": "/media/7e3d19370433a92b04c8ee5d6c86fe1a0293017bc39e9a6fb86d378bfb9c4a11"
        },
        {
          "label": "p3 ご予約のお客様でしょうか。",
          "path": "scenes-jp-travel-01/media-production-v1/audio/restaurant-waitlist.reservation.p3.mix.mp3",
          "sha256": "f59531ee749f60bf5303bd9361c980bde7667635b08052a08b7f7ace48f49bed",
          "transcript_verified": "ご予約のお客様でしょうか。",
          "url": "/media/f59531ee749f60bf5303bd9361c980bde7667635b08052a08b7f7ace48f49bed"
        },
        {
          "label": "response 予約していません。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.reservation.response.mp3",
          "sha256": "d1a8b8b16d7e78c061e56cf1d4d54f34e92882ac815d4b44fdb45ddd2ab34699",
          "transcript_verified": "予約していません。",
          "url": "/media/d1a8b8b16d7e78c061e56cf1d4d54f34e92882ac815d4b44fdb45ddd2ab34699"
        }
      ],
      "review_text": {
        "三種問法": [
          "ご予約はありますか。",
          "ご予約されていますか。",
          "ご予約のお客様でしょうか。"
        ],
        "原題資料": {
          "atlas": {
            "candidates": [],
            "empty_policy": "若無適合候選，需產品確認空列或走主圖鑑查重相依，不可任意綁定。",
            "learning": "zh-ja",
            "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
            "unmatched_id_queries": [
              {
                "result": "API ID 未命中；同義詞及別名查重待主圖鑑流程",
                "search_term": "reservation",
                "type": "待查而非斷言新詞"
              }
            ]
          },
          "choices": [
            {
              "id": "a",
              "text": {
                "en": "Asks whether you have a reservation",
                "zh-Hans": "询问是否有预约",
                "zh-Hant": "詢問是否有預約"
              }
            },
            {
              "id": "b",
              "text": {
                "en": "Asks whether you want to order",
                "zh-Hans": "询问要不要点餐",
                "zh-Hant": "詢問要不要點餐"
              }
            },
            {
              "id": "c",
              "text": {
                "en": "Asks whether you want takeaway",
                "zh-Hans": "询问要不要外带",
                "zh-Hant": "詢問要不要外帶"
              }
            }
          ],
          "correct_choice_id_internal": "a",
          "feedback": {
            "en": "予約 means a reservation.",
            "zh-Hans": "予約是预约。",
            "zh-Hant": "予約是預約。"
          },
          "followup_action": null,
          "id": "restaurant-waitlist.reservation",
          "learner_context": {
            "en": "In this example you have not booked.",
            "zh-Hans": "本例没有事先预约。",
            "zh-Hant": "本例沒有事先預約。"
          },
          "learner_prompt": {
            "en": "Listen and choose the meaning.",
            "zh-Hans": "听对方说话，选出意思。",
            "zh-Hant": "聽對方說話，選出意思。"
          },
          "phrasings": [
            {
              "audio_id": "restaurant-waitlist.reservation.p1.mp3",
              "audio_status": "未製作",
              "id": "restaurant-waitlist.reservation.p1",
              "role": "first",
              "speaker": "店員",
              "speed": "normal",
              "text": "ご予約はありますか。",
              "voice_locale": "ja-JP"
            },
            {
              "audio_id": "restaurant-waitlist.reservation.p2.mp3",
              "audio_status": "未製作",
              "id": "restaurant-waitlist.reservation.p2",
              "role": "review",
              "speaker": "店員",
              "speed": "normal",
              "text": "ご予約されていますか。",
              "voice_locale": "ja-JP"
            },
            {
              "audio_id": "restaurant-waitlist.reservation.p3.mp3",
              "audio_status": "未製作",
              "id": "restaurant-waitlist.reservation.p3",
              "role": "review",
              "speaker": "店員",
              "speed": "fast_and_ambience_pending",
              "text": "ご予約のお客様でしょうか。",
              "voice_locale": "ja-JP"
            }
          ],
          "response": "予約していません。",
          "response_audio": {
            "id": "restaurant-waitlist.reservation.response.mp3",
            "status": "未製作"
          },
          "response_translations": {
            "en": "I have not booked.",
            "zh-Hans": "没有预约。",
            "zh-Hant": "沒有預約。"
          },
          "short_id": "reservation",
          "speaker": "店員",
          "ui_state_transition_internal": "正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。",
          "visual_brief": {
            "brief": "顯示當題前提與說話者；不得在聽音前突出正確答案或顯示內部正確ID。",
            "pointer_note": null,
            "required_pointer": false,
            "status": "待製作或既有素材審核"
          },
          "work_time": {
            "review": "未進行",
            "rework": "未進行",
            "writing": "未逐題計時"
          }
        },
        "答後個案與回應": {
          "en": {
            "after_example": "In this example you have not booked.",
            "before": "You are at a restaurant reception. A staff member speaks.",
            "correct_feedback": "予約 means a reservation.",
            "original_context": "In this example you have not booked.",
            "response": "予約していません。",
            "response_translation": "I have not booked."
          },
          "zh-Hans": {
            "after_example": "本例没有事先预约。",
            "before": "你在餐厅接待处，店员开始说话。",
            "correct_feedback": "予約是预约。",
            "original_context": "本例没有事先预约。",
            "response": "予約していません。",
            "response_translation": "没有预约。"
          },
          "zh-Hant": {
            "after_example": "本例沒有事先預約。",
            "before": "你在餐廳接待處，店員開始說話。",
            "correct_feedback": "予約是預約。",
            "original_context": "本例沒有事先預約。",
            "response": "予約していません。",
            "response_translation": "沒有預約。"
          }
        },
        "解說": {
          "en": "予約 means a reservation.",
          "zh-Hans": "予約是预约。",
          "zh-Hant": "予約是預約。"
        },
        "選項": [
          "詢問是否有預約 / 詢問要不要點餐 / 詢問要不要外帶",
          "询问是否有预约 / 询问要不要点餐 / 询问要不要外带",
          "Asks whether you have a reservation / Asks whether you want to order / Asks whether you want takeaway"
        ]
      },
      "warning": null,
      "source_version": "71f003dcd6c0b734a4b79d4213870d10878ff78d7409b8f85271a8359e4cef93",
      "version_sha256": "534cdeadb40edbf594cb3294c79d3786e3d3a6c6f1799dcf26685becb1a77164"
    },
    "data_sha256": "b93946fd1cca60ad0f1016675fd55c760e75032293d40f75aea511baeadeca04",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "0247b5741ed3e9c1c5eeb4632d69f89bcbdc934bb8af4cd0be830f9a8d060d3b",
      "sheet.png": "815d779020be728e4a5ea2d928fae8389c52c9bf7d3d6b300e65313034d34fef",
      "index.html": "df01ef410533431683cf23cf22101afb1d8ebcc9b1a6c5715442d56b0930fe48",
      "app.js": "932451ecdfe75f263eb998aff4f886fb3610e25016b9c5a8acc96604e891deec",
      "data.json": "b93946fd1cca60ad0f1016675fd55c760e75032293d40f75aea511baeadeca04"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-restaurant-waitlist-realistic-v2-review.json",
      "review_sha256": "f5c466fb1405ca8fe8a2974ee966d118b7341baa16816057b3bd23640c99f579",
      "manifest": "docs/content/scenes-three-audiences/jp-restaurant-waitlist-realistic-v2-2026-12-04/manifest.json",
      "manifest_sha256": "b9eb0d94bf49e2b973f98944769c877d9dd85c00ebf49cadc52082a77e2feb0a",
      "question_id": "restaurant-waitlist.write-name",
      "version_sha256": "07f2ac6dd201ebcd3f8fe1fed2d987b81c6eb8353d7c7bb6d25b67163fb07d03",
      "source_version": "b9700525edad55f1cea9a4e0c3fddad9f3ed2ac42cda8a438f6826f1fcdf3889",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "restaurant-waitlist.write-name",
      "batch": "scenes-jp-travel-01",
      "context": {
        "en": "You are at a restaurant reception. The staff member points to a sheet.",
        "zh-Hans": "你在餐厅接待处，店员指向一张纸。",
        "zh-Hant": "你在餐廳接待處，店員指向一張紙。"
      },
      "audio": [
        {
          "label": "p1 こちらにお名前をご記入ください。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.write-name.p1.mp3",
          "sha256": "603fdfec2f826649574f95a8f105976d0228a36b471ea701e912b56f8cae576d",
          "transcript_verified": "こちらにお名前をご記入ください。",
          "url": "/media/603fdfec2f826649574f95a8f105976d0228a36b471ea701e912b56f8cae576d"
        },
        {
          "label": "p2 お名前をこちらに書いてください。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.write-name.p2.mp3",
          "sha256": "ed7696bde9dffeb600644994dd1a32ed3ac19c6d5b7b3d75d32354948ac331b9",
          "transcript_verified": "お名前をこちらに書いてください。",
          "url": "/media/ed7696bde9dffeb600644994dd1a32ed3ac19c6d5b7b3d75d32354948ac331b9"
        },
        {
          "label": "p3 こちらの用紙にお名前をお願いします。",
          "path": "scenes-jp-travel-01/media-production-v1/audio/restaurant-waitlist.write-name.p3.mix.mp3",
          "sha256": "a5988e6ae6bead04823029fff494b88f66e2bb2e414003f7575cf6c1751b0fd0",
          "transcript_verified": "こちらの用紙にお名前をお願いします。",
          "url": "/media/a5988e6ae6bead04823029fff494b88f66e2bb2e414003f7575cf6c1751b0fd0"
        },
        {
          "label": "response はい、書きます。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.write-name.response.mp3",
          "sha256": "80d6b2f64132d2c4d53c97206b40d139e54d5278add76688856a37552df1de0f",
          "transcript_verified": "はい、書きます。",
          "url": "/media/80d6b2f64132d2c4d53c97206b40d139e54d5278add76688856a37552df1de0f"
        }
      ],
      "review_text": {
        "三種問法": [
          "こちらにお名前をご記入ください。",
          "お名前をこちらに書いてください。",
          "こちらの用紙にお名前をお願いします。"
        ],
        "原題資料": {
          "atlas": {
            "candidates": [],
            "empty_policy": "若無適合候選，需產品確認空列或走主圖鑑查重相依，不可任意綁定。",
            "learning": "zh-ja",
            "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
            "unmatched_id_queries": []
          },
          "choices": [
            {
              "id": "a",
              "text": {
                "en": "Write your name on the sheet",
                "zh-Hans": "在纸上写姓名",
                "zh-Hant": "在紙上寫姓名"
              }
            },
            {
              "id": "b",
              "text": {
                "en": "Write the station name on the sheet",
                "zh-Hans": "在纸上写车站名称",
                "zh-Hant": "在紙上寫車站名稱"
              }
            },
            {
              "id": "c",
              "text": {
                "en": "Leave the restaurant immediately",
                "zh-Hans": "立即离开餐厅",
                "zh-Hant": "立刻離開餐廳"
              }
            }
          ],
          "correct_choice_id_internal": "a",
          "feedback": {
            "en": "お名前 is your name; 記入 means to write it in.",
            "zh-Hans": "お名前是姓名；記入是填写。",
            "zh-Hant": "お名前是姓名；記入是填寫。"
          },
          "followup_action": {
            "en": "Write the fictional name Hayashi on the waiting list.",
            "zh-Hans": "在名册写下虚构姓名林。",
            "zh-Hant": "在名冊寫下虛構姓名林。"
          },
          "id": "restaurant-waitlist.write-name",
          "learner_context": {
            "en": "The clerk points to the waiting list; your fictional name is Hayashi.",
            "zh-Hans": "店员指向候位名册；虚构姓名为林。",
            "zh-Hant": "店員指向候位名冊；虛構姓名為林。"
          },
          "learner_prompt": {
            "en": "Listen and choose the meaning.",
            "zh-Hans": "听对方说话，选出意思。",
            "zh-Hant": "聽對方說話，選出意思。"
          },
          "phrasings": [
            {
              "audio_id": "restaurant-waitlist.write-name.p1.mp3",
              "audio_status": "未製作",
              "id": "restaurant-waitlist.write-name.p1",
              "role": "first",
              "speaker": "店員",
              "speed": "normal",
              "text": "こちらにお名前をご記入ください。",
              "voice_locale": "ja-JP"
            },
            {
              "audio_id": "restaurant-waitlist.write-name.p2.mp3",
              "audio_status": "未製作",
              "id": "restaurant-waitlist.write-name.p2",
              "role": "review",
              "speaker": "店員",
              "speed": "normal",
              "text": "お名前をこちらに書いてください。",
              "voice_locale": "ja-JP"
            },
            {
              "audio_id": "restaurant-waitlist.write-name.p3.mp3",
              "audio_status": "未製作",
              "id": "restaurant-waitlist.write-name.p3",
              "role": "review",
              "speaker": "店員",
              "speed": "fast_and_ambience_pending",
              "text": "こちらの用紙にお名前をお願いします。",
              "voice_locale": "ja-JP"
            }
          ],
          "response": "はい、書きます。",
          "response_audio": {
            "id": "restaurant-waitlist.write-name.response.mp3",
            "status": "未製作"
          },
          "response_translations": {
            "en": "Yes, I will write it.",
            "zh-Hans": "好，我会写。",
            "zh-Hant": "好，我會寫。"
          },
          "short_id": "write-name",
          "speaker": "店員",
          "ui_state_transition_internal": "正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。",
          "visual_brief": {
            "brief": "顯示當題前提與說話者；不得在聽音前突出正確答案或顯示內部正確ID。",
            "pointer_note": "顯示與說話者指示一致的物件或方向；不得只以聲音中的こちら卻缺少指向。",
            "required_pointer": true,
            "status": "待製作或既有素材審核"
          },
          "work_time": {
            "review": "未進行",
            "rework": "未進行",
            "writing": "未逐題計時"
          }
        },
        "答後個案與回應": {
          "en": {
            "action": "",
            "after_example": "The clerk points to the waiting list; your fictional name is Hayashi.",
            "before": "You are at a restaurant reception. The staff member points to a sheet.",
            "correct_feedback": "お名前 is your name; 記入 means to write it in.",
            "original_context": "The clerk points to the waiting list; your fictional name is Hayashi.",
            "response": "はい、書きます。",
            "response_translation": "Yes, I will write it."
          },
          "zh-Hans": {
            "action": "",
            "after_example": "店员指向候位名册；虚构姓名为林。",
            "before": "你在餐厅接待处，店员指向一张纸。",
            "correct_feedback": "お名前是姓名；記入是填写。",
            "original_context": "店员指向候位名册；虚构姓名为林。",
            "response": "はい、書きます。",
            "response_translation": "好，我会写。"
          },
          "zh-Hant": {
            "action": "",
            "after_example": "店員指向候位名冊；虛構姓名為林。",
            "before": "你在餐廳接待處，店員指向一張紙。",
            "correct_feedback": "お名前是姓名；記入是填寫。",
            "original_context": "店員指向候位名冊；虛構姓名為林。",
            "response": "はい、書きます。",
            "response_translation": "好，我會寫。"
          }
        },
        "解說": {
          "en": "お名前 is your name; 記入 means to write it in.",
          "zh-Hans": "お名前是姓名；記入是填写。",
          "zh-Hant": "お名前是姓名；記入是填寫。"
        },
        "選項": [
          "在紙上寫姓名 / 在紙上寫電話號碼 / 在紙上寫用餐人數",
          "在纸上写姓名 / 在纸上写电话号码 / 在纸上写用餐人数",
          "Write your name on the sheet / Write your phone number on the sheet / Write the number of diners on the sheet"
        ]
      },
      "warning": null,
      "source_version": "b9700525edad55f1cea9a4e0c3fddad9f3ed2ac42cda8a438f6826f1fcdf3889",
      "version_sha256": "07f2ac6dd201ebcd3f8fe1fed2d987b81c6eb8353d7c7bb6d25b67163fb07d03"
    },
    "data_sha256": "b93946fd1cca60ad0f1016675fd55c760e75032293d40f75aea511baeadeca04",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "0247b5741ed3e9c1c5eeb4632d69f89bcbdc934bb8af4cd0be830f9a8d060d3b",
      "sheet.png": "815d779020be728e4a5ea2d928fae8389c52c9bf7d3d6b300e65313034d34fef",
      "index.html": "df01ef410533431683cf23cf22101afb1d8ebcc9b1a6c5715442d56b0930fe48",
      "app.js": "932451ecdfe75f263eb998aff4f886fb3610e25016b9c5a8acc96604e891deec",
      "data.json": "b93946fd1cca60ad0f1016675fd55c760e75032293d40f75aea511baeadeca04"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-restaurant-waitlist-realistic-v2-review.json",
      "review_sha256": "f5c466fb1405ca8fe8a2974ee966d118b7341baa16816057b3bd23640c99f579",
      "manifest": "docs/content/scenes-three-audiences/jp-restaurant-waitlist-realistic-v2-2026-12-04/manifest.json",
      "manifest_sha256": "b9eb0d94bf49e2b973f98944769c877d9dd85c00ebf49cadc52082a77e2feb0a",
      "question_id": "restaurant-waitlist.estimated-wait",
      "version_sha256": "8ff03bff9ee055989e9f5ae9566d5a5d282ae49a5dd133c859a2f40de17e32a5",
      "source_version": "c157c431b5fa51c0c481215fa94970a8e8d3b8a7b472a74d077e435da6caba1e",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "restaurant-waitlist.estimated-wait",
      "batch": "scenes-jp-travel-01",
      "context": {
        "en": "You are on the list and ask how long the approximate wait is.",
        "zh-Hans": "已登记候位，询问约等多久；时间只是估计。",
        "zh-Hant": "已登記候位，詢問約等多久；時間只是估計。"
      },
      "audio": [
        {
          "label": "p1 ２０分ほどお待ちいただきます。",
          "path": "scenes-three-audiences/twenty-minutes-review-2026-12-02/audio/p1-A.mp3",
          "sha256": "003679be08a62f97a5b1e20de4f8b74d19838bd963c824d2e110b2fc38f83431",
          "transcript_verified": "２０分ほどお待ちいただきます。",
          "url": "/media/003679be08a62f97a5b1e20de4f8b74d19838bd963c824d2e110b2fc38f83431"
        },
        {
          "label": "p2 お待ち時間は２０分くらいです。",
          "path": "scenes-three-audiences/twenty-minutes-review-2026-12-02/audio/p2-A.mp3",
          "sha256": "f8f698885461642cddfbc5a9a66850a5988aec17cbe1bd15af95c47a69782d60",
          "transcript_verified": "お待ち時間は２０分くらいです。",
          "url": "/media/f8f698885461642cddfbc5a9a66850a5988aec17cbe1bd15af95c47a69782d60"
        },
        {
          "label": "p3 ２０分程度お待ちください。",
          "path": "scenes-three-audiences/twenty-minutes-review-2026-12-02/audio/p3-A.mp3",
          "sha256": "52391dd7e2e48bbb3508204d01fec5ebc5d1f8c951d5289b7e9f914ba6298ef3",
          "transcript_verified": "２０分程度お待ちください。",
          "url": "/media/52391dd7e2e48bbb3508204d01fec5ebc5d1f8c951d5289b7e9f914ba6298ef3"
        },
        {
          "label": "response ２０分くらいですね。",
          "path": "scenes-three-audiences/twenty-minutes-review-2026-12-02/audio/response-A.mp3",
          "sha256": "1bcf2bf0dcaf380054738d8e138e2a24f2ff9d69230af834fdccae5061dbd530",
          "transcript_verified": "２０分くらいですね。",
          "url": "/media/1bcf2bf0dcaf380054738d8e138e2a24f2ff9d69230af834fdccae5061dbd530"
        }
      ],
      "review_text": {
        "atlas": {
          "candidates": [],
          "empty_policy": "若無適合候選，需產品確認空列或走主圖鑑查重相依，不可任意綁定。",
          "learning": "zh-ja",
          "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
          "unmatched_id_queries": []
        },
        "choices": [
          {
            "id": "a",
            "text": {
              "en": "Wait about twenty minutes",
              "zh-Hans": "大约等二十分钟",
              "zh-Hant": "大約等二十分鐘"
            }
          },
          {
            "id": "b",
            "text": {
              "en": "Wait exactly two hours",
              "zh-Hans": "一定要等两小时",
              "zh-Hant": "一定要等兩小時"
            }
          },
          {
            "id": "c",
            "text": {
              "en": "Your table is ready now",
              "zh-Hans": "已经可以入座",
              "zh-Hant": "已經可以入座"
            }
          }
        ],
        "correct_choice_id_internal": "a",
        "feedback": {
          "en": "ほど, くらい and 程度 indicate an approximation here.",
          "zh-Hans": "ほど、くらい、程度在这里均表示约略。",
          "zh-Hant": "ほど、くらい、程度在此都表示約略。"
        },
        "followup_action": null,
        "id": "restaurant-waitlist.estimated-wait",
        "learner_context": {
          "en": "You are on the list and ask how long the approximate wait is.",
          "zh-Hans": "已登记候位，询问约等多久；时间只是估计。",
          "zh-Hant": "已登記候位，詢問約等多久；時間只是估計。"
        },
        "learner_prompt": {
          "en": "Listen and choose the meaning.",
          "zh-Hans": "听对方说话，选出意思。",
          "zh-Hant": "聽對方說話，選出意思。"
        },
        "phrasings": [
          {
            "audio_id": "restaurant-waitlist.estimated-wait.p1.mp3",
            "audio_status": "未製作",
            "id": "restaurant-waitlist.estimated-wait.p1",
            "role": "first",
            "speaker": "店員",
            "speed": "normal",
            "text": "２０分ほどお待ちいただきます。",
            "voice_locale": "ja-JP"
          },
          {
            "audio_id": "restaurant-waitlist.estimated-wait.p2.mp3",
            "audio_status": "未製作",
            "id": "restaurant-waitlist.estimated-wait.p2",
            "role": "review",
            "speaker": "店員",
            "speed": "normal",
            "text": "お待ち時間は２０分くらいです。",
            "voice_locale": "ja-JP"
          },
          {
            "audio_id": "restaurant-waitlist.estimated-wait.p3.mp3",
            "audio_status": "未製作",
            "id": "restaurant-waitlist.estimated-wait.p3",
            "role": "review",
            "speaker": "店員",
            "speed": "fast_and_ambience_pending",
            "text": "２０分程度お待ちください。",
            "voice_locale": "ja-JP"
          }
        ],
        "response": "２０分くらいですね。",
        "response_audio": {
          "id": "restaurant-waitlist.estimated-wait.response.mp3",
          "status": "未製作"
        },
        "response_translations": {
          "en": "About twenty minutes, right?",
          "zh-Hans": "大约二十分钟，对吧。",
          "zh-Hant": "大約二十分鐘，對吧。"
        },
        "short_id": "estimated-wait",
        "speaker": "店員",
        "ui_state_transition_internal": "正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。",
        "visual_brief": {
          "brief": "顯示當題前提與說話者；不得在聽音前突出正確答案或顯示內部正確ID。",
          "pointer_note": null,
          "required_pointer": false,
          "status": "待製作或既有素材審核"
        },
        "work_time": {
          "review": "未進行",
          "rework": "未進行",
          "writing": "未逐題計時"
        }
      },
      "warning": null,
      "source_version": "c157c431b5fa51c0c481215fa94970a8e8d3b8a7b472a74d077e435da6caba1e",
      "version_sha256": "8ff03bff9ee055989e9f5ae9566d5a5d282ae49a5dd133c859a2f40de17e32a5"
    },
    "data_sha256": "b93946fd1cca60ad0f1016675fd55c760e75032293d40f75aea511baeadeca04",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "0247b5741ed3e9c1c5eeb4632d69f89bcbdc934bb8af4cd0be830f9a8d060d3b",
      "sheet.png": "815d779020be728e4a5ea2d928fae8389c52c9bf7d3d6b300e65313034d34fef",
      "index.html": "df01ef410533431683cf23cf22101afb1d8ebcc9b1a6c5715442d56b0930fe48",
      "app.js": "932451ecdfe75f263eb998aff4f886fb3610e25016b9c5a8acc96604e891deec",
      "data.json": "b93946fd1cca60ad0f1016675fd55c760e75032293d40f75aea511baeadeca04"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-restaurant-waitlist-realistic-v2-review.json",
      "review_sha256": "f5c466fb1405ca8fe8a2974ee966d118b7341baa16816057b3bd23640c99f579",
      "manifest": "docs/content/scenes-three-audiences/jp-restaurant-waitlist-realistic-v2-2026-12-04/manifest.json",
      "manifest_sha256": "b9eb0d94bf49e2b973f98944769c877d9dd85c00ebf49cadc52082a77e2feb0a",
      "question_id": "restaurant-waitlist.stay-nearby",
      "version_sha256": "7867d63580feb61d2e8e840e6ea451bd0c7cf3816b052799a9c3ae79675a9a29",
      "source_version": "8f79a1a5b7c77229fd57e625643859d88b9c3dffd7b392d6ab4b9b73e7c8c4cf",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "restaurant-waitlist.stay-nearby",
      "batch": "scenes-jp-travel-01",
      "context": {
        "en": "You have a fictional queue ticket; staff explain what to do while waiting.",
        "zh-Hans": "已取到虚构号码牌，店员说明如何等候。",
        "zh-Hant": "已取到虛構號碼牌，店員說明如何等候。"
      },
      "audio": [
        {
          "label": "p1 お呼びするまで、店の入口付近でお待ちください。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.stay-nearby.p1.mp3",
          "sha256": "bc31d2f8a1d1f28063a4b1bd2b3092fbf67d36aa31b4a7b68c479fc29c9f3eec",
          "transcript_verified": "お呼びするまで、店の入口付近でお待ちください。",
          "url": "/media/bc31d2f8a1d1f28063a4b1bd2b3092fbf67d36aa31b4a7b68c479fc29c9f3eec"
        },
        {
          "label": "p2 番号をお呼びするまで、お店の入口の近くでお待ちください。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.stay-nearby.p2.mp3",
          "sha256": "5391289484bcd85407e69e8af8885522f55db6f7e946300e9f495cd3b6ea283b",
          "transcript_verified": "番号をお呼びするまで、お店の入口の近くでお待ちください。",
          "url": "/media/5391289484bcd85407e69e8af8885522f55db6f7e946300e9f495cd3b6ea283b"
        },
        {
          "label": "p3 店の入口のそばで、お呼びするまでお待ちください。",
          "path": "scenes-jp-travel-01/media-production-v1/audio/restaurant-waitlist.stay-nearby.p3.mix.mp3",
          "sha256": "9ece9814f3022e5976874fd7b66438703c636976adb7bf682484eca129bf1e8d",
          "transcript_verified": "店の入口のそばで、お呼びするまでお待ちください。",
          "url": "/media/9ece9814f3022e5976874fd7b66438703c636976adb7bf682484eca129bf1e8d"
        },
        {
          "label": "response ここで待ちます。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.stay-nearby.response.mp3",
          "sha256": "790031e1d45fbec5f9909d0706cd07888ff9112ae4befc328a97fbfd55d6606a",
          "transcript_verified": "ここで待ちます。",
          "url": "/media/790031e1d45fbec5f9909d0706cd07888ff9112ae4befc328a97fbfd55d6606a"
        }
      ],
      "review_text": {
        "三種問法": [
          "お呼びするまで、店の入口付近でお待ちください。",
          "番号をお呼びするまで、お店の入口の近くでお待ちください。",
          "店の入口のそばで、お呼びするまでお待ちください。"
        ],
        "原題資料": {
          "atlas": {
            "candidates": [],
            "empty_policy": "若無適合候選，需產品確認空列或走主圖鑑查重相依，不可任意綁定。",
            "learning": "zh-ja",
            "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
            "unmatched_id_queries": []
          },
          "choices": [
            {
              "id": "a",
              "text": {
                "en": "Wait nearby to be called",
                "zh-Hans": "在附近等候叫号",
                "zh-Hant": "在附近等候叫號"
              }
            },
            {
              "id": "b",
              "text": {
                "en": "Go shopping far away for an hour",
                "zh-Hans": "先去远处购物一小时",
                "zh-Hant": "先去遠處購物一小時"
              }
            },
            {
              "id": "c",
              "text": {
                "en": "Throw away the queue ticket",
                "zh-Hans": "丢掉号码牌",
                "zh-Hant": "丟掉號碼牌"
              }
            }
          ],
          "correct_choice_id_internal": "a",
          "feedback": {
            "en": "店の入口付近 means near the shop entrance; wait there to be called.",
            "zh-Hans": "店の入口付近是店门口附近；在此等候叫号。",
            "zh-Hant": "店の入口付近是店門口附近；在此等候叫號。"
          },
          "followup_action": {
            "en": "Wait near the entrance to be called.",
            "zh-Hans": "在店入口附近等候叫号。",
            "zh-Hant": "在店入口附近等候叫號。"
          },
          "id": "restaurant-waitlist.stay-nearby",
          "learner_context": {
            "en": "You have a fictional queue ticket; staff explain what to do while waiting.",
            "zh-Hans": "已取到虚构号码牌，店员说明如何等候。",
            "zh-Hant": "已取到虛構號碼牌，店員說明如何等候。"
          },
          "learner_prompt": {
            "en": "Listen and choose the meaning.",
            "zh-Hans": "听对方说话，选出意思。",
            "zh-Hant": "聽對方說話，選出意思。"
          },
          "phrasings": [
            {
              "audio_id": "restaurant-waitlist.stay-nearby.p1.mp3",
              "audio_status": "未製作",
              "id": "restaurant-waitlist.stay-nearby.p1",
              "role": "first",
              "speaker": "店員",
              "speed": "normal",
              "text": "お呼びするまで、店の入口付近でお待ちください。",
              "voice_locale": "ja-JP"
            },
            {
              "audio_id": "restaurant-waitlist.stay-nearby.p2.mp3",
              "audio_status": "未製作",
              "id": "restaurant-waitlist.stay-nearby.p2",
              "role": "review",
              "speaker": "店員",
              "speed": "normal",
              "text": "番号をお呼びするまで、お店の入口の近くでお待ちください。",
              "voice_locale": "ja-JP"
            },
            {
              "audio_id": "restaurant-waitlist.stay-nearby.p3.mp3",
              "audio_status": "未製作",
              "id": "restaurant-waitlist.stay-nearby.p3",
              "role": "review",
              "speaker": "店員",
              "speed": "fast_and_ambience_pending",
              "text": "店の入口のそばで、お呼びするまでお待ちください。",
              "voice_locale": "ja-JP"
            }
          ],
          "response": "ここで待ちます。",
          "response_audio": {
            "id": "restaurant-waitlist.stay-nearby.response.mp3",
            "status": "未製作"
          },
          "response_translations": {
            "en": "I will wait here.",
            "zh-Hans": "我在这里等。",
            "zh-Hant": "我在這裡等。"
          },
          "short_id": "stay-nearby",
          "speaker": "店員",
          "ui_state_transition_internal": "正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。",
          "visual_brief": {
            "brief": "顯示當題前提與說話者；不得在聽音前突出正確答案或顯示內部正確ID。",
            "pointer_note": null,
            "required_pointer": false,
            "status": "待製作或既有素材審核"
          },
          "work_time": {
            "review": "未進行",
            "rework": "未進行",
            "writing": "未逐題計時"
          }
        },
        "答後個案與回應": {
          "en": {
            "after_example": "You have a fictional queue ticket; staff explain what to do while waiting.",
            "before": "You have a fictional queue ticket; staff explain what to do while waiting.",
            "correct_feedback": "店の入口付近 means near the shop entrance; wait there to be called.",
            "original_context": "You have a fictional queue ticket; staff explain what to do while waiting.",
            "response": "ここで待ちます。",
            "response_translation": "I will wait here."
          },
          "zh-Hans": {
            "after_example": "已取到虚构号码牌，店员说明如何等候。",
            "before": "已取到虚构号码牌，店员说明如何等候。",
            "correct_feedback": "店の入口付近是店门口附近；在此等候叫号。",
            "original_context": "已取到虚构号码牌，店员说明如何等候。",
            "response": "ここで待ちます。",
            "response_translation": "我在这里等。"
          },
          "zh-Hant": {
            "after_example": "已取到虛構號碼牌，店員說明如何等候。",
            "before": "已取到虛構號碼牌，店員說明如何等候。",
            "correct_feedback": "店の入口付近是店門口附近；在此等候叫號。",
            "original_context": "已取到虛構號碼牌，店員說明如何等候。",
            "response": "ここで待ちます。",
            "response_translation": "我在這裡等。"
          }
        },
        "解說": {
          "en": "店の入口付近 means near the shop entrance; wait there to be called.",
          "zh-Hans": "店の入口付近是店门口附近；在此等候叫号。",
          "zh-Hant": "店の入口付近是店門口附近；在此等候叫號。"
        },
        "選項": [
          "在店入口附近等候叫號 / 在店內座位等候叫號 / 在隔壁店門口等候叫號",
          "在店入口附近等候叫号 / 在店内座位等候叫号 / 在隔壁店门口等候叫号",
          "Wait near this shop entrance to be called / Wait at a seat inside the shop to be called / Wait at the neighbouring shop entrance to be called"
        ]
      },
      "warning": null,
      "source_version": "8f79a1a5b7c77229fd57e625643859d88b9c3dffd7b392d6ab4b9b73e7c8c4cf",
      "version_sha256": "7867d63580feb61d2e8e840e6ea451bd0c7cf3816b052799a9c3ae79675a9a29"
    },
    "data_sha256": "b93946fd1cca60ad0f1016675fd55c760e75032293d40f75aea511baeadeca04",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "0247b5741ed3e9c1c5eeb4632d69f89bcbdc934bb8af4cd0be830f9a8d060d3b",
      "sheet.png": "815d779020be728e4a5ea2d928fae8389c52c9bf7d3d6b300e65313034d34fef",
      "index.html": "df01ef410533431683cf23cf22101afb1d8ebcc9b1a6c5715442d56b0930fe48",
      "app.js": "932451ecdfe75f263eb998aff4f886fb3610e25016b9c5a8acc96604e891deec",
      "data.json": "b93946fd1cca60ad0f1016675fd55c760e75032293d40f75aea511baeadeca04"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-restaurant-waitlist-realistic-v2-review.json",
      "review_sha256": "f5c466fb1405ca8fe8a2974ee966d118b7341baa16816057b3bd23640c99f579",
      "manifest": "docs/content/scenes-three-audiences/jp-restaurant-waitlist-realistic-v2-2026-12-04/manifest.json",
      "manifest_sha256": "b9eb0d94bf49e2b973f98944769c877d9dd85c00ebf49cadc52082a77e2feb0a",
      "question_id": "restaurant-waitlist.counter-seat",
      "version_sha256": "152ef94c870c8081a1cd83c4f137b2862aa8bd2dd7a1abb85658cc18fd579426",
      "source_version": "468a7c79edbaee062bbb2eebe8b93334826fe53c17c2b93984ecbd1466979943",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "restaurant-waitlist.counter-seat",
      "batch": "scenes-jp-travel-01",
      "context": {
        "en": "You are at a restaurant reception. A staff member speaks.",
        "zh-Hans": "你在餐厅接待处，店员开始说话。",
        "zh-Hant": "你在餐廳接待處，店員開始說話。"
      },
      "audio": [
        {
          "label": "p1 カウンター席でもよろしいですか。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.counter-seat.p1.mp3",
          "sha256": "1c74518be30f79aa3ab25ae174b7368271c863c33bd61982dd85305c57a2af72",
          "transcript_verified": "カウンター席でもよろしいですか。",
          "url": "/media/1c74518be30f79aa3ab25ae174b7368271c863c33bd61982dd85305c57a2af72"
        },
        {
          "label": "p2 カウンターのお席でも大丈夫ですか。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.counter-seat.p2.mp3",
          "sha256": "6cd462ba360b281ffaaff25eb6d29fc030dfd3c6e4cb846a815e2d7a2bf4ddd5",
          "transcript_verified": "カウンターのお席でも大丈夫ですか。",
          "url": "/media/6cd462ba360b281ffaaff25eb6d29fc030dfd3c6e4cb846a815e2d7a2bf4ddd5"
        },
        {
          "label": "p3 カウンター席でよろしいでしょうか。",
          "path": "scenes-jp-travel-01/media-production-v1/audio/restaurant-waitlist.counter-seat.p3.mix.mp3",
          "sha256": "8a91122589de73b172ff4382a09e496c4c72d7c140e33612d3c3804e2b31d929",
          "transcript_verified": "カウンター席でよろしいでしょうか。",
          "url": "/media/8a91122589de73b172ff4382a09e496c4c72d7c140e33612d3c3804e2b31d929"
        },
        {
          "label": "response カウンターで大丈夫です。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.counter-seat.response.mp3",
          "sha256": "8f007b864ac315f02d768b8f3308196a40ab7a7607fc6ee6b076dcadf469b1aa",
          "transcript_verified": "カウンターで大丈夫です。",
          "url": "/media/8f007b864ac315f02d768b8f3308196a40ab7a7607fc6ee6b076dcadf469b1aa"
        }
      ],
      "review_text": {
        "三種問法": [
          "カウンター席でもよろしいですか。",
          "カウンターのお席でも大丈夫ですか。",
          "カウンター席でよろしいでしょうか。"
        ],
        "原題資料": {
          "atlas": {
            "candidates": [
              {
                "chinese": "吧檯座位",
                "headword": "カウンター席",
                "id": "counter-seat",
                "note": "依情境物件出現才可連結；不把器具釋為動作",
                "status": "API存在；僅候選，尚待逐題語意／圖像／權益核對"
              }
            ],
            "empty_policy": "若無適合候選，需產品確認空列或走主圖鑑查重相依，不可任意綁定。",
            "learning": "zh-ja",
            "snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
            "unmatched_id_queries": []
          },
          "choices": [
            {
              "id": "a",
              "text": {
                "en": "Checks whether counter seats are acceptable",
                "zh-Hans": "确认吧台座位可不可以",
                "zh-Hant": "確認吧台座位可不可以"
              }
            },
            {
              "id": "b",
              "text": {
                "en": "Checks whether you want to pay",
                "zh-Hans": "确认要不要付款",
                "zh-Hant": "確認要不要付款"
              }
            },
            {
              "id": "c",
              "text": {
                "en": "Checks what you want to drink",
                "zh-Hans": "确认想喝什么",
                "zh-Hant": "確認想喝什麼"
              }
            }
          ],
          "correct_choice_id_internal": "a",
          "feedback": {
            "en": "カウンター席 means counter seating.",
            "zh-Hans": "カウンター席是吧台座位。",
            "zh-Hant": "カウンター席是吧台座位。"
          },
          "followup_action": null,
          "id": "restaurant-waitlist.counter-seat",
          "learner_context": {
            "en": "Both of you are willing to sit at the counter; staff check.",
            "zh-Hans": "两人可以坐吧台；店员确认座位。",
            "zh-Hant": "兩人可接受坐吧台；店員確認座位。"
          },
          "learner_prompt": {
            "en": "Listen and choose the meaning.",
            "zh-Hans": "听对方说话，选出意思。",
            "zh-Hant": "聽對方說話，選出意思。"
          },
          "phrasings": [
            {
              "audio_id": "restaurant-waitlist.counter-seat.p1.mp3",
              "audio_status": "未製作",
              "id": "restaurant-waitlist.counter-seat.p1",
              "role": "first",
              "speaker": "店員",
              "speed": "normal",
              "text": "カウンター席でもよろしいですか。",
              "voice_locale": "ja-JP"
            },
            {
              "audio_id": "restaurant-waitlist.counter-seat.p2.mp3",
              "audio_status": "未製作",
              "id": "restaurant-waitlist.counter-seat.p2",
              "role": "review",
              "speaker": "店員",
              "speed": "normal",
              "text": "カウンターのお席でも大丈夫ですか。",
              "voice_locale": "ja-JP"
            },
            {
              "audio_id": "restaurant-waitlist.counter-seat.p3.mp3",
              "audio_status": "未製作",
              "id": "restaurant-waitlist.counter-seat.p3",
              "role": "review",
              "speaker": "店員",
              "speed": "fast_and_ambience_pending",
              "text": "カウンター席でよろしいでしょうか。",
              "voice_locale": "ja-JP"
            }
          ],
          "response": "カウンターで大丈夫です。",
          "response_audio": {
            "id": "restaurant-waitlist.counter-seat.response.mp3",
            "status": "未製作"
          },
          "response_translations": {
            "en": "The counter is fine.",
            "zh-Hans": "坐吧台可以。",
            "zh-Hant": "坐吧台可以。"
          },
          "short_id": "counter-seat",
          "speaker": "店員",
          "ui_state_transition_internal": "正確或錯誤皆顯示正解與說明；按繼續。複習作為新回合，不覆寫首練結果。",
          "visual_brief": {
            "brief": "顯示當題前提與說話者；不得在聽音前突出正確答案或顯示內部正確ID。",
            "pointer_note": null,
            "required_pointer": false,
            "status": "待製作或既有素材審核"
          },
          "work_time": {
            "review": "未進行",
            "rework": "未進行",
            "writing": "未逐題計時"
          }
        },
        "答後個案與回應": {
          "en": {
            "after_example": "Both of you are willing to sit at the counter; staff check.",
            "before": "You are at a restaurant reception. A staff member speaks.",
            "correct_feedback": "カウンター席 means counter seating.",
            "original_context": "Both of you are willing to sit at the counter; staff check.",
            "response": "カウンターで大丈夫です。",
            "response_translation": "The counter is fine."
          },
          "zh-Hans": {
            "after_example": "两人可以坐吧台；店员确认座位。",
            "before": "你在餐厅接待处，店员开始说话。",
            "correct_feedback": "カウンター席是吧台座位。",
            "original_context": "两人可以坐吧台；店员确认座位。",
            "response": "カウンターで大丈夫です。",
            "response_translation": "坐吧台可以。"
          },
          "zh-Hant": {
            "after_example": "兩人可接受坐吧台；店員確認座位。",
            "before": "你在餐廳接待處，店員開始說話。",
            "correct_feedback": "カウンター席是吧台座位。",
            "original_context": "兩人可接受坐吧台；店員確認座位。",
            "response": "カウンターで大丈夫です。",
            "response_translation": "坐吧台可以。"
          }
        },
        "解說": {
          "en": "カウンター席 means counter seating.",
          "zh-Hans": "カウンター席是吧台座位。",
          "zh-Hant": "カウンター席是吧台座位。"
        },
        "選項": [
          "確認吧台座位可不可以 / 確認要不要付款 / 確認想喝什麼",
          "确认吧台座位可不可以 / 确认要不要付款 / 确认想喝什么",
          "Checks whether counter seats are acceptable / Checks whether you want to pay / Checks what you want to drink"
        ]
      },
      "warning": null,
      "source_version": "468a7c79edbaee062bbb2eebe8b93334826fe53c17c2b93984ecbd1466979943",
      "version_sha256": "152ef94c870c8081a1cd83c4f137b2862aa8bd2dd7a1abb85658cc18fd579426"
    },
    "data_sha256": "b93946fd1cca60ad0f1016675fd55c760e75032293d40f75aea511baeadeca04",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "0247b5741ed3e9c1c5eeb4632d69f89bcbdc934bb8af4cd0be830f9a8d060d3b",
      "sheet.png": "815d779020be728e4a5ea2d928fae8389c52c9bf7d3d6b300e65313034d34fef",
      "index.html": "df01ef410533431683cf23cf22101afb1d8ebcc9b1a6c5715442d56b0930fe48",
      "app.js": "932451ecdfe75f263eb998aff4f886fb3610e25016b9c5a8acc96604e891deec",
      "data.json": "b93946fd1cca60ad0f1016675fd55c760e75032293d40f75aea511baeadeca04"
    }
  }
]
```

## 12/03 同版題級原始收件

逐題固定來源、版本、原始匯出及同版狀態；原件 SHA `a712c6d8bfa5a8ce15126dc15db92fc8657193b2a502d2c41eb5cf0d824101c5`、清冊 SHA `6c566afc5df7f5835ad77f1e94d08185a4f93f83109efb5a6eb2ebb0cb19332f`、8766 快照 SHA `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。可採用僅限原題級及該版，未記逐語檢視；僅舊版表示此快照未見同版收件，不代表未審或拒絕。較新收件可覆蓋此歷史狀態，不能倒退套用；引用媒體雜湊不等於新增音訊採用或可重用權利。

```json
[
  {
    "question_id": "restaurant-waitlist.party-size",
    "batch": "scenes-jp-travel-01",
    "source_path": "scenes-jp-travel-01/draft-v3.json",
    "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
    "version_sha256": "4e94427593ca45e2e5238f878bdd0d42ea3ca7b9fb8637623a3f9a29cf34281e",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-travel-01",
        "question_id": "restaurant-waitlist.party-size",
        "version_sha256": "4e94427593ca45e2e5238f878bdd0d42ea3ca7b9fb8637623a3f9a29cf34281e",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T07:32:20.257Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 何名様ですか。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.party-size.p1.mp3",
        "sha256": "cfe69697d5c4e36837ec6b22370d054c5da14cbd08172cdc2e4f3bb11a4d3789",
        "actual_sha256": "cfe69697d5c4e36837ec6b22370d054c5da14cbd08172cdc2e4f3bb11a4d3789",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 お客様は何名様ですか。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.party-size.p2.mp3",
        "sha256": "8b6510ac573e4b86b8343ebd33a63e893e2c5703f6cd6161e3086910c11001a7",
        "actual_sha256": "8b6510ac573e4b86b8343ebd33a63e893e2c5703f6cd6161e3086910c11001a7",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 ご来店は何名様でしょうか。",
        "path": "scenes-jp-travel-01/media-production-v1/audio/restaurant-waitlist.party-size.p3.mix.mp3",
        "sha256": "c8e3840c4bbe7a43e8cf9e5238956b1c62fe7a5edeb7a3e1d6326d350d688f19",
        "actual_sha256": "c8e3840c4bbe7a43e8cf9e5238956b1c62fe7a5edeb7a3e1d6326d350d688f19",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response 二人です。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.party-size.response.mp3",
        "sha256": "fd64a986313212e04e1cfc393534352c2a52ee263e414afae9501d7f6b5e4d57",
        "actual_sha256": "fd64a986313212e04e1cfc393534352c2a52ee263e414afae9501d7f6b5e4d57",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.party-size.before.zh-Hant.svg",
        "sha256": "2d45a781320ba0a8e2c73d7aece2928c4570a3979c1acee1479666792a9669a7",
        "actual_sha256": "2d45a781320ba0a8e2c73d7aece2928c4570a3979c1acee1479666792a9669a7",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.party-size.after.zh-Hant.svg",
        "sha256": "348cabece4e6d84906739cb4ceb3a0e97bf60ff4b9ccdd98cdbf4233e6705630",
        "actual_sha256": "348cabece4e6d84906739cb4ceb3a0e97bf60ff4b9ccdd98cdbf4233e6705630",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.party-size.before.zh-Hans.svg",
        "sha256": "0d905ee6021b1c318fbe79d269646910bf73b93e1c8e907d27a108d74e053a16",
        "actual_sha256": "0d905ee6021b1c318fbe79d269646910bf73b93e1c8e907d27a108d74e053a16",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.party-size.after.zh-Hans.svg",
        "sha256": "cb224b8fbf9023c0c096f0da506ec9b6a45e0d9cb4fafeaa6081388f5f2ec012",
        "actual_sha256": "cb224b8fbf9023c0c096f0da506ec9b6a45e0d9cb4fafeaa6081388f5f2ec012",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 en",
        "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.party-size.before.en.svg",
        "sha256": "3823011f0582c6d143a90e39b22e29f4e07737eeb6d9686e71d11b739dc4a873",
        "actual_sha256": "3823011f0582c6d143a90e39b22e29f4e07737eeb6d9686e71d11b739dc4a873",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.party-size.after.en.svg",
        "sha256": "92c2bc2e6029dc249e9806c65009f176b9335c8aa68af94d1a590897b085a35b",
        "actual_sha256": "92c2bc2e6029dc249e9806c65009f176b9335c8aa68af94d1a590897b085a35b",
        "match": true
      }
    ]
  },
  {
    "question_id": "restaurant-waitlist.reservation",
    "batch": "scenes-jp-travel-01",
    "source_path": "scenes-jp-travel-01/draft-v3.json",
    "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
    "version_sha256": "71f003dcd6c0b734a4b79d4213870d10878ff78d7409b8f85271a8359e4cef93",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-travel-01",
        "question_id": "restaurant-waitlist.reservation",
        "version_sha256": "71f003dcd6c0b734a4b79d4213870d10878ff78d7409b8f85271a8359e4cef93",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T07:32:34.873Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 ご予約はありますか。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.reservation.p1.mp3",
        "sha256": "48859fa2f482172de115be86536d5ba43395592b846396f704dedef794453534",
        "actual_sha256": "48859fa2f482172de115be86536d5ba43395592b846396f704dedef794453534",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 ご予約されていますか。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.reservation.p2.mp3",
        "sha256": "7e3d19370433a92b04c8ee5d6c86fe1a0293017bc39e9a6fb86d378bfb9c4a11",
        "actual_sha256": "7e3d19370433a92b04c8ee5d6c86fe1a0293017bc39e9a6fb86d378bfb9c4a11",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 ご予約のお客様でしょうか。",
        "path": "scenes-jp-travel-01/media-production-v1/audio/restaurant-waitlist.reservation.p3.mix.mp3",
        "sha256": "f59531ee749f60bf5303bd9361c980bde7667635b08052a08b7f7ace48f49bed",
        "actual_sha256": "f59531ee749f60bf5303bd9361c980bde7667635b08052a08b7f7ace48f49bed",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response 予約していません。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.reservation.response.mp3",
        "sha256": "d1a8b8b16d7e78c061e56cf1d4d54f34e92882ac815d4b44fdb45ddd2ab34699",
        "actual_sha256": "d1a8b8b16d7e78c061e56cf1d4d54f34e92882ac815d4b44fdb45ddd2ab34699",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.reservation.before.zh-Hant.svg",
        "sha256": "2d45a781320ba0a8e2c73d7aece2928c4570a3979c1acee1479666792a9669a7",
        "actual_sha256": "2d45a781320ba0a8e2c73d7aece2928c4570a3979c1acee1479666792a9669a7",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.reservation.after.zh-Hant.svg",
        "sha256": "c75da0a42351644a12db396c9963876b60e4e6f0a5f619df476bb6fc2046cac6",
        "actual_sha256": "c75da0a42351644a12db396c9963876b60e4e6f0a5f619df476bb6fc2046cac6",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.reservation.before.zh-Hans.svg",
        "sha256": "0d905ee6021b1c318fbe79d269646910bf73b93e1c8e907d27a108d74e053a16",
        "actual_sha256": "0d905ee6021b1c318fbe79d269646910bf73b93e1c8e907d27a108d74e053a16",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.reservation.after.zh-Hans.svg",
        "sha256": "ce9a11023adf892a47f2567c31b0faab684900f0046184ecff80f1fd60f82bd5",
        "actual_sha256": "ce9a11023adf892a47f2567c31b0faab684900f0046184ecff80f1fd60f82bd5",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 en",
        "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.reservation.before.en.svg",
        "sha256": "3823011f0582c6d143a90e39b22e29f4e07737eeb6d9686e71d11b739dc4a873",
        "actual_sha256": "3823011f0582c6d143a90e39b22e29f4e07737eeb6d9686e71d11b739dc4a873",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.reservation.after.en.svg",
        "sha256": "0cd2b14381802b165479dd743a2daef8173491577cfe20e23ed185f2b418dbe0",
        "actual_sha256": "0cd2b14381802b165479dd743a2daef8173491577cfe20e23ed185f2b418dbe0",
        "match": true
      }
    ]
  },
  {
    "question_id": "restaurant-waitlist.write-name",
    "batch": "scenes-jp-travel-01",
    "source_path": "scenes-jp-travel-01/draft-v3.json",
    "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
    "version_sha256": "b9700525edad55f1cea9a4e0c3fddad9f3ed2ac42cda8a438f6826f1fcdf3889",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-travel-01",
        "question_id": "restaurant-waitlist.write-name",
        "version_sha256": "b9700525edad55f1cea9a4e0c3fddad9f3ed2ac42cda8a438f6826f1fcdf3889",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T07:32:51.306Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 こちらにお名前をご記入ください。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.write-name.p1.mp3",
        "sha256": "603fdfec2f826649574f95a8f105976d0228a36b471ea701e912b56f8cae576d",
        "actual_sha256": "603fdfec2f826649574f95a8f105976d0228a36b471ea701e912b56f8cae576d",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 お名前をこちらに書いてください。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.write-name.p2.mp3",
        "sha256": "ed7696bde9dffeb600644994dd1a32ed3ac19c6d5b7b3d75d32354948ac331b9",
        "actual_sha256": "ed7696bde9dffeb600644994dd1a32ed3ac19c6d5b7b3d75d32354948ac331b9",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 こちらの用紙にお名前をお願いします。",
        "path": "scenes-jp-travel-01/media-production-v1/audio/restaurant-waitlist.write-name.p3.mix.mp3",
        "sha256": "a5988e6ae6bead04823029fff494b88f66e2bb2e414003f7575cf6c1751b0fd0",
        "actual_sha256": "a5988e6ae6bead04823029fff494b88f66e2bb2e414003f7575cf6c1751b0fd0",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response はい、書きます。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.write-name.response.mp3",
        "sha256": "80d6b2f64132d2c4d53c97206b40d139e54d5278add76688856a37552df1de0f",
        "actual_sha256": "80d6b2f64132d2c4d53c97206b40d139e54d5278add76688856a37552df1de0f",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/jp-reveal-object-referents-2026-12-03/restaurant-waitlist.write-name.before.zh-Hant.svg",
        "sha256": "475ca82bcbed1b3d76b73388289fd9eec3054571cdac4b7a44712b2081bb60d6",
        "actual_sha256": "475ca82bcbed1b3d76b73388289fd9eec3054571cdac4b7a44712b2081bb60d6",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/jp-reveal-object-referents-2026-12-03/restaurant-waitlist.write-name.after.zh-Hant.svg",
        "sha256": "97b10b95f60b9416534dc82c7ea9c8e548b126ccf819289306ad4578b7a0bb98",
        "actual_sha256": "97b10b95f60b9416534dc82c7ea9c8e548b126ccf819289306ad4578b7a0bb98",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/jp-reveal-object-referents-2026-12-03/restaurant-waitlist.write-name.before.zh-Hans.svg",
        "sha256": "64168a4220543c8a6e2d578cca62391044828e7a78d2d34db724a59841e5b626",
        "actual_sha256": "64168a4220543c8a6e2d578cca62391044828e7a78d2d34db724a59841e5b626",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/jp-reveal-object-referents-2026-12-03/restaurant-waitlist.write-name.after.zh-Hans.svg",
        "sha256": "a5d1d90a3cf1941d9c0f18df31cf37195aa4def20d3c36a730b20c781ccdb71e",
        "actual_sha256": "a5d1d90a3cf1941d9c0f18df31cf37195aa4def20d3c36a730b20c781ccdb71e",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 en",
        "path": "scenes-three-audiences/jp-reveal-object-referents-2026-12-03/restaurant-waitlist.write-name.before.en.svg",
        "sha256": "e4e74c8b10973f191aca4d1b05c9c84933382f970108898f1767e29e0c985b5a",
        "actual_sha256": "e4e74c8b10973f191aca4d1b05c9c84933382f970108898f1767e29e0c985b5a",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-three-audiences/jp-reveal-object-referents-2026-12-03/restaurant-waitlist.write-name.after.en.svg",
        "sha256": "979b9ff0869af4f1a29443f19935f9779f7445fc7d4dd9dc451acb75561f25fe",
        "actual_sha256": "979b9ff0869af4f1a29443f19935f9779f7445fc7d4dd9dc451acb75561f25fe",
        "match": true
      }
    ]
  },
  {
    "question_id": "restaurant-waitlist.estimated-wait",
    "batch": "scenes-jp-travel-01",
    "source_path": "scenes-jp-travel-01/draft-v3.json",
    "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
    "version_sha256": "c157c431b5fa51c0c481215fa94970a8e8d3b8a7b472a74d077e435da6caba1e",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-travel-01",
        "question_id": "restaurant-waitlist.estimated-wait",
        "version_sha256": "c157c431b5fa51c0c481215fa94970a8e8d3b8a7b472a74d077e435da6caba1e",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T07:33:08.256Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 ２０分ほどお待ちいただきます。",
        "path": "scenes-three-audiences/twenty-minutes-review-2026-12-02/audio/p1-A.mp3",
        "sha256": "003679be08a62f97a5b1e20de4f8b74d19838bd963c824d2e110b2fc38f83431",
        "actual_sha256": "003679be08a62f97a5b1e20de4f8b74d19838bd963c824d2e110b2fc38f83431",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 お待ち時間は２０分くらいです。",
        "path": "scenes-three-audiences/twenty-minutes-review-2026-12-02/audio/p2-A.mp3",
        "sha256": "f8f698885461642cddfbc5a9a66850a5988aec17cbe1bd15af95c47a69782d60",
        "actual_sha256": "f8f698885461642cddfbc5a9a66850a5988aec17cbe1bd15af95c47a69782d60",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 ２０分程度お待ちください。",
        "path": "scenes-three-audiences/twenty-minutes-review-2026-12-02/audio/p3-A.mp3",
        "sha256": "52391dd7e2e48bbb3508204d01fec5ebc5d1f8c951d5289b7e9f914ba6298ef3",
        "actual_sha256": "52391dd7e2e48bbb3508204d01fec5ebc5d1f8c951d5289b7e9f914ba6298ef3",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response ２０分くらいですね。",
        "path": "scenes-three-audiences/twenty-minutes-review-2026-12-02/audio/response-A.mp3",
        "sha256": "1bcf2bf0dcaf380054738d8e138e2a24f2ff9d69230af834fdccae5061dbd530",
        "actual_sha256": "1bcf2bf0dcaf380054738d8e138e2a24f2ff9d69230af834fdccae5061dbd530",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前靜態示意",
        "path": "scenes-jp-travel-01/visual-revision-v2/visuals/restaurant-neutral.svg",
        "sha256": "8ab27aab1ae2b4f04adad6286ef19e0d32737f2e5240a63a0be63fc0784a6822",
        "actual_sha256": "8ab27aab1ae2b4f04adad6286ef19e0d32737f2e5240a63a0be63fc0784a6822",
        "match": true
      }
    ]
  },
  {
    "question_id": "restaurant-waitlist.stay-nearby",
    "batch": "scenes-jp-travel-01",
    "source_path": "scenes-jp-travel-01/draft-v3.json",
    "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
    "version_sha256": "8f79a1a5b7c77229fd57e625643859d88b9c3dffd7b392d6ab4b9b73e7c8c4cf",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-travel-01",
        "question_id": "restaurant-waitlist.stay-nearby",
        "version_sha256": "8f79a1a5b7c77229fd57e625643859d88b9c3dffd7b392d6ab4b9b73e7c8c4cf",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T07:33:27.589Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 お呼びするまで、店の入口付近でお待ちください。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.stay-nearby.p1.mp3",
        "sha256": "bc31d2f8a1d1f28063a4b1bd2b3092fbf67d36aa31b4a7b68c479fc29c9f3eec",
        "actual_sha256": "bc31d2f8a1d1f28063a4b1bd2b3092fbf67d36aa31b4a7b68c479fc29c9f3eec",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 番号をお呼びするまで、お店の入口の近くでお待ちください。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.stay-nearby.p2.mp3",
        "sha256": "5391289484bcd85407e69e8af8885522f55db6f7e946300e9f495cd3b6ea283b",
        "actual_sha256": "5391289484bcd85407e69e8af8885522f55db6f7e946300e9f495cd3b6ea283b",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 店の入口のそばで、お呼びするまでお待ちください。",
        "path": "scenes-jp-travel-01/media-production-v1/audio/restaurant-waitlist.stay-nearby.p3.mix.mp3",
        "sha256": "9ece9814f3022e5976874fd7b66438703c636976adb7bf682484eca129bf1e8d",
        "actual_sha256": "9ece9814f3022e5976874fd7b66438703c636976adb7bf682484eca129bf1e8d",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response ここで待ちます。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.stay-nearby.response.mp3",
        "sha256": "790031e1d45fbec5f9909d0706cd07888ff9112ae4befc328a97fbfd55d6606a",
        "actual_sha256": "790031e1d45fbec5f9909d0706cd07888ff9112ae4befc328a97fbfd55d6606a",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/jp-reveal-same-context-choices-2026-12-03/restaurant-waitlist.stay-nearby.before.zh-Hant.svg",
        "sha256": "cb866dcd6f6b71cf51eb6d242d5a773b1dfec0d89105e4332dc3ec6acebcce13",
        "actual_sha256": "cb866dcd6f6b71cf51eb6d242d5a773b1dfec0d89105e4332dc3ec6acebcce13",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/jp-reveal-same-context-choices-2026-12-03/restaurant-waitlist.stay-nearby.after.zh-Hant.svg",
        "sha256": "cb866dcd6f6b71cf51eb6d242d5a773b1dfec0d89105e4332dc3ec6acebcce13",
        "actual_sha256": "cb866dcd6f6b71cf51eb6d242d5a773b1dfec0d89105e4332dc3ec6acebcce13",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/jp-reveal-same-context-choices-2026-12-03/restaurant-waitlist.stay-nearby.before.zh-Hans.svg",
        "sha256": "04be133bd729d382c3157a083266ba867d4d2376bee79ee08bdb6a3b17aa2152",
        "actual_sha256": "04be133bd729d382c3157a083266ba867d4d2376bee79ee08bdb6a3b17aa2152",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/jp-reveal-same-context-choices-2026-12-03/restaurant-waitlist.stay-nearby.after.zh-Hans.svg",
        "sha256": "04be133bd729d382c3157a083266ba867d4d2376bee79ee08bdb6a3b17aa2152",
        "actual_sha256": "04be133bd729d382c3157a083266ba867d4d2376bee79ee08bdb6a3b17aa2152",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 en",
        "path": "scenes-three-audiences/jp-reveal-same-context-choices-2026-12-03/restaurant-waitlist.stay-nearby.before.en.svg",
        "sha256": "7a0adfd40515a4140edf46cd1c02402722e6e963719999d5501fc8cc2fc6f0fb",
        "actual_sha256": "7a0adfd40515a4140edf46cd1c02402722e6e963719999d5501fc8cc2fc6f0fb",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-three-audiences/jp-reveal-same-context-choices-2026-12-03/restaurant-waitlist.stay-nearby.after.en.svg",
        "sha256": "7a0adfd40515a4140edf46cd1c02402722e6e963719999d5501fc8cc2fc6f0fb",
        "actual_sha256": "7a0adfd40515a4140edf46cd1c02402722e6e963719999d5501fc8cc2fc6f0fb",
        "match": true
      }
    ]
  },
  {
    "question_id": "restaurant-waitlist.counter-seat",
    "batch": "scenes-jp-travel-01",
    "source_path": "scenes-jp-travel-01/draft-v3.json",
    "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
    "version_sha256": "468a7c79edbaee062bbb2eebe8b93334826fe53c17c2b93984ecbd1466979943",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-travel-01",
        "question_id": "restaurant-waitlist.counter-seat",
        "version_sha256": "468a7c79edbaee062bbb2eebe8b93334826fe53c17c2b93984ecbd1466979943",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T07:33:40.321Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 カウンター席でもよろしいですか。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.counter-seat.p1.mp3",
        "sha256": "1c74518be30f79aa3ab25ae174b7368271c863c33bd61982dd85305c57a2af72",
        "actual_sha256": "1c74518be30f79aa3ab25ae174b7368271c863c33bd61982dd85305c57a2af72",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 カウンターのお席でも大丈夫ですか。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.counter-seat.p2.mp3",
        "sha256": "6cd462ba360b281ffaaff25eb6d29fc030dfd3c6e4cb846a815e2d7a2bf4ddd5",
        "actual_sha256": "6cd462ba360b281ffaaff25eb6d29fc030dfd3c6e4cb846a815e2d7a2bf4ddd5",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 カウンター席でよろしいでしょうか。",
        "path": "scenes-jp-travel-01/media-production-v1/audio/restaurant-waitlist.counter-seat.p3.mix.mp3",
        "sha256": "8a91122589de73b172ff4382a09e496c4c72d7c140e33612d3c3804e2b31d929",
        "actual_sha256": "8a91122589de73b172ff4382a09e496c4c72d7c140e33612d3c3804e2b31d929",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response カウンターで大丈夫です。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/restaurant-waitlist.counter-seat.response.mp3",
        "sha256": "8f007b864ac315f02d768b8f3308196a40ab7a7607fc6ee6b076dcadf469b1aa",
        "actual_sha256": "8f007b864ac315f02d768b8f3308196a40ab7a7607fc6ee6b076dcadf469b1aa",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.counter-seat.before.zh-Hant.svg",
        "sha256": "2d45a781320ba0a8e2c73d7aece2928c4570a3979c1acee1479666792a9669a7",
        "actual_sha256": "2d45a781320ba0a8e2c73d7aece2928c4570a3979c1acee1479666792a9669a7",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.counter-seat.after.zh-Hant.svg",
        "sha256": "9e5192e088e8b690c967ad3d34551e39ee2ae44653523387db34044cdf2aea21",
        "actual_sha256": "9e5192e088e8b690c967ad3d34551e39ee2ae44653523387db34044cdf2aea21",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.counter-seat.before.zh-Hans.svg",
        "sha256": "0d905ee6021b1c318fbe79d269646910bf73b93e1c8e907d27a108d74e053a16",
        "actual_sha256": "0d905ee6021b1c318fbe79d269646910bf73b93e1c8e907d27a108d74e053a16",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.counter-seat.after.zh-Hans.svg",
        "sha256": "34ae42b51ee4eaf149221c61411b6959fd549646d0f1e42e80660c91b7c89a8a",
        "actual_sha256": "34ae42b51ee4eaf149221c61411b6959fd549646d0f1e42e80660c91b7c89a8a",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 en",
        "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.counter-seat.before.en.svg",
        "sha256": "3823011f0582c6d143a90e39b22e29f4e07737eeb6d9686e71d11b739dc4a873",
        "actual_sha256": "3823011f0582c6d143a90e39b22e29f4e07737eeb6d9686e71d11b739dc4a873",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-three-audiences/jp-reveal-travel-counters-2026-12-03/restaurant-waitlist.counter-seat.after.en.svg",
        "sha256": "b51945a4a7349171817ed3acdee1bdca06c85a5f677338c0ca441b594e5faa01",
        "actual_sha256": "b51945a4a7349171817ed3acdee1bdca06c85a5f677338c0ca441b594e5faa01",
        "match": true
      }
    ]
  }
]
```
