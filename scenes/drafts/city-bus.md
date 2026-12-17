# 搭公車 — city-bus

**舊版固定來源，非可發布定稿。** 客群：日本旅遊；來源 `source-8766-snapshot.json` SHA-256 `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。下列原始欄位完整照錄，包含題前、問法、選項／回應及媒體引用，正選僅以來源可證資料為準；來源若未明示則不得推斷。題前和答後不可互換；視覺、語音、音床、權利、詞條及 App 時序均待核。後續決定高於本基底；逐題未對齊的新決定與待決問題必須合併後才能交付。

## city-bus.front-door

```json
{
  "audio": [
    {
      "label": "p1 前のドアからお乗りください。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.front-door.p1.mp3",
      "sha256": "9c64bb0c5130796329eaa3fed1d124c327701bee49345727a1d6134dddad9599",
      "transcript_verified": "前のドアからお乗りください。",
      "url": "/media/9c64bb0c5130796329eaa3fed1d124c327701bee49345727a1d6134dddad9599"
    },
    {
      "label": "p2 ご乗車は前のドアからお願いします。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.front-door.p2.mp3",
      "sha256": "4cc65be30519edeece365838f7b71c712f80eddfc84a569eac64a3e1b1b48730",
      "transcript_verified": "ご乗車は前のドアからお願いします。",
      "url": "/media/4cc65be30519edeece365838f7b71c712f80eddfc84a569eac64a3e1b1b48730"
    },
    {
      "label": "p3 前からお乗りください。",
      "path": "scenes-jp-travel-01/media-production-v1/audio/city-bus.front-door.p3.mix.mp3",
      "sha256": "81f3cb29697b0b2342e07394c8fd640bf73728548be953cc1c04f1637e01a3fc",
      "transcript_verified": "前からお乗りください。",
      "url": "/media/81f3cb29697b0b2342e07394c8fd640bf73728548be953cc1c04f1637e01a3fc"
    },
    {
      "label": "response 前からですね。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.front-door.response.mp3",
      "sha256": "cbaf512ba5683bba1d9369b8d0e6751d343c4283e9c9c22baabd757e7cba6dcc",
      "transcript_verified": "前からですね。",
      "url": "/media/cbaf512ba5683bba1d9369b8d0e6751d343c4283e9c9c22baabd757e7cba6dcc"
    }
  ],
  "batch": "scenes-jp-travel-01",
  "context": {
    "en": "This bus collects the fare on boarding; you are at the stop and ask which door to use.",
    "zh-Hans": "这趟巴士采用上车时付费；你在站牌边，询问要从哪个门上车。",
    "zh-Hant": "這趟巴士採上車時付費；你在站牌邊，詢問要從哪個門上車。"
  },
  "disabled": false,
  "id": "city-bus.front-door",
  "images": [
    {
      "label": "題前靜態示意",
      "path": "scenes-jp-travel-01/visual-revision-v2/visuals/bus-stop-neutral.svg",
      "sha256": "ee244fe00a0a07e146e5001710fa06ef1bc8b108b7f311b000cb6eb15f64b09d",
      "url": "/media/ee244fe00a0a07e146e5001710fa06ef1bc8b108b7f311b000cb6eb15f64b09d"
    }
  ],
  "review_text": {
    "atlas": {
      "candidates": [
        {
          "chinese": "公車",
          "headword": "バス",
          "id": "bus",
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
          "en": "Board at the front door",
          "zh-Hans": "从前门上车",
          "zh-Hant": "從前門上車"
        }
      },
      {
        "id": "b",
        "text": {
          "en": "Board at the rear door",
          "zh-Hans": "从后门上车",
          "zh-Hant": "從後門上車"
        }
      },
      {
        "id": "c",
        "text": {
          "en": "Get off at the front door",
          "zh-Hans": "从前门下车",
          "zh-Hant": "從前門下車"
        }
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback": {
      "en": "This example boards at the front and pays first; procedures vary.",
      "zh-Hans": "本例前门上车先付；实际因线路而异。",
      "zh-Hant": "本例前門上車先付；實際依路線而異。"
    },
    "followup_action": {
      "en": "Board through the front door.",
      "zh-Hans": "从前门上车。",
      "zh-Hant": "從前門上車。"
    },
    "id": "city-bus.front-door",
    "learner_context": {
      "en": "This bus collects the fare on boarding; you are at the stop and ask which door to use.",
      "zh-Hans": "这趟巴士采用上车时付费；你在站牌边，询问要从哪个门上车。",
      "zh-Hant": "這趟巴士採上車時付費；你在站牌邊，詢問要從哪個門上車。"
    },
    "learner_prompt": {
      "en": "Listen and choose the meaning.",
      "zh-Hans": "听对方说话，选出意思。",
      "zh-Hant": "聽對方說話，選出意思。"
    },
    "phrasings": [
      {
        "audio_id": "city-bus.front-door.p1.mp3",
        "audio_status": "未製作",
        "id": "city-bus.front-door.p1",
        "role": "first",
        "speaker": "司機",
        "speed": "normal",
        "text": "前のドアからお乗りください。",
        "voice_locale": "ja-JP"
      },
      {
        "audio_id": "city-bus.front-door.p2.mp3",
        "audio_status": "未製作",
        "id": "city-bus.front-door.p2",
        "role": "review",
        "speaker": "司機",
        "speed": "normal",
        "text": "ご乗車は前のドアからお願いします。",
        "voice_locale": "ja-JP"
      },
      {
        "audio_id": "city-bus.front-door.p3.mp3",
        "audio_status": "未製作",
        "id": "city-bus.front-door.p3",
        "role": "review",
        "speaker": "司機",
        "speed": "fast_and_ambience_pending",
        "text": "前からお乗りください。",
        "voice_locale": "ja-JP"
      }
    ],
    "response": "前からですね。",
    "response_audio": {
      "id": "city-bus.front-door.response.mp3",
      "status": "未製作"
    },
    "response_translations": {
      "en": "From the front, right?",
      "zh-Hans": "从前面上车，对吧。",
      "zh-Hant": "從前面上車，對吧。"
    },
    "short_id": "front-door",
    "speaker": "司機",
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
  "version_sha256": "aa302fbc4ff1cf4ff5649512020a472b89c5013174ccd2e5f414d07f953ac8e0"
}
```
## city-bus.numbered-ticket

```json
{
  "audio": [
    {
      "label": "p1 整理券をお取りください。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.numbered-ticket.p1.mp3",
      "sha256": "708aa6844939858faac41fc21338a9feaaef8fcd3e228535fcc9798065007cd9",
      "transcript_verified": "整理券をお取りください。",
      "url": "/media/708aa6844939858faac41fc21338a9feaaef8fcd3e228535fcc9798065007cd9"
    },
    {
      "label": "p2 ご乗車の際に中ドアで整理券をお取りください。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.numbered-ticket.p2.mp3",
      "sha256": "c41f20bfd258f140814b1493854bb4eedf662387e613504e8e7027a6abcd4498",
      "transcript_verified": "ご乗車の際に中ドアで整理券をお取りください。",
      "url": "/media/c41f20bfd258f140814b1493854bb4eedf662387e613504e8e7027a6abcd4498"
    },
    {
      "label": "p3 現金のお客様は整理券をお願いします。",
      "path": "scenes-jp-travel-01/media-production-v1/audio/city-bus.numbered-ticket.p3.mix.mp3",
      "sha256": "ff137bebf2dcc6e138ea083c824420e59b0a3878a4e2bb3589109d7f2d8d0c00",
      "transcript_verified": "現金のお客様は整理券をお願いします。",
      "url": "/media/ff137bebf2dcc6e138ea083c824420e59b0a3878a4e2bb3589109d7f2d8d0c00"
    },
    {
      "label": "response 整理券を取ります。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.numbered-ticket.response.mp3",
      "sha256": "787295283a8bcf0e2deabc141605e9c316698e0b38edfcb297f8a9a40ef0aebe",
      "transcript_verified": "整理券を取ります。",
      "url": "/media/787295283a8bcf0e2deabc141605e9c316698e0b38edfcb297f8a9a40ef0aebe"
    }
  ],
  "batch": "scenes-jp-travel-01",
  "candidate_revision": {
    "independent_review_sha256": "70f514dc4a1ae612dd4637157c15ba3e37f0f1d2b471e9846379e08aede4053c",
    "path": "scenes-three-audiences/jp-numbered-ticket-visual-v4-2026-12-03/candidates.json",
    "sha256": "01b43a74d6cb71027d5a34caadecbd5abe8683764c282e77a350eda9bf13897f",
    "source_version_sha256": "a78f5060260f86b4fe70fc0ec996106fd826489d26b0def541d2da6c31d839d6"
  },
  "context": {
    "en": "You are preparing to board this pay-on-exit bus after its first stop and will pay cash, without an IC card.",
    "zh-Hans": "你准备乘坐这趟后付现金巴士，从非始发站上车，不使用 IC 卡。",
    "zh-Hant": "你準備搭乘這趟後付現金巴士，從非起站上車，不使用 IC 卡。"
  },
  "disabled": false,
  "id": "city-bus.numbered-ticket",
  "images": [
    {
      "alt": "虛構巴士側面，標有前門與中門；未顯示取券設備。",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/jp-numbered-ticket-visual-v4-2026-12-03/city-bus.numbered-ticket.before.zh-Hant.svg",
      "sha256": "246dcef6ab20384b38595d498cc6d3a49e7e47a193e9874360979f7b94376170",
      "url": "/media/246dcef6ab20384b38595d498cc6d3a49e7e47a193e9874360979f7b94376170"
    },
    {
      "alt": "虛構巴士的中門旁示意整理券機與紙券；實際配置依車輛不同。",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/jp-numbered-ticket-visual-v4-2026-12-03/city-bus.numbered-ticket.after.zh-Hant.svg",
      "sha256": "d28891d8c66d617778bbabce55b9f410683ad21ba3222126809614888b07e002",
      "url": "/media/d28891d8c66d617778bbabce55b9f410683ad21ba3222126809614888b07e002"
    },
    {
      "alt": "虚构巴士侧面，标有前门与中门；未显示取券设备。",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/jp-numbered-ticket-visual-v4-2026-12-03/city-bus.numbered-ticket.before.zh-Hans.svg",
      "sha256": "d33a6eaaad3a687dc69465dac3a54772d752d65ec4a67d02d648353d7c079e45",
      "url": "/media/d33a6eaaad3a687dc69465dac3a54772d752d65ec4a67d02d648353d7c079e45"
    },
    {
      "alt": "虚构巴士的中门旁示意整理券机与纸券；实际配置因车辆而异。",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/jp-numbered-ticket-visual-v4-2026-12-03/city-bus.numbered-ticket.after.zh-Hans.svg",
      "sha256": "9fb0d46f89d5cec680bcdfeffc312605a16c569ae4485d81edf0d83e7f2f33f1",
      "url": "/media/9fb0d46f89d5cec680bcdfeffc312605a16c569ae4485d81edf0d83e7f2f33f1"
    },
    {
      "alt": "Fictional bus side view with front and middle doors marked; no ticket machine is shown.",
      "label": "題前 en",
      "path": "scenes-three-audiences/jp-numbered-ticket-visual-v4-2026-12-03/city-bus.numbered-ticket.before.en.svg",
      "sha256": "b27434457f98fe1765185d84ca8c103d2335e3e135324dc884857943d9aee5f7",
      "url": "/media/b27434457f98fe1765185d84ca8c103d2335e3e135324dc884857943d9aee5f7"
    },
    {
      "alt": "A fictional numbered-ticket machine and paper ticket are shown beside the middle door; actual layouts vary.",
      "label": "答後 en",
      "path": "scenes-three-audiences/jp-numbered-ticket-visual-v4-2026-12-03/city-bus.numbered-ticket.after.en.svg",
      "sha256": "62fe83b5b45936101286eb0600d29fdb495484682153501af219b566aa77b67d",
      "url": "/media/62fe83b5b45936101286eb0600d29fdb495484682153501af219b566aa77b67d"
    }
  ],
  "review_text": {
    "三種問法": [
      "整理券をお取りください。",
      "ご乗車の際に中ドアで整理券をお取りください。",
      "現金のお客様は整理券をお願いします。"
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
            "en": "The cash passenger takes a numbered ticket",
            "zh-Hans": "现金乘客取整理券",
            "zh-Hant": "現金乘客取整理券"
          }
        },
        {
          "id": "b",
          "text": {
            "en": "Pay the fare immediately",
            "zh-Hans": "直接投入车资",
            "zh-Hant": "直接投入車資"
          }
        },
        {
          "id": "c",
          "text": {
            "en": "Take the stop-request button",
            "zh-Hans": "取下车按钮",
            "zh-Hant": "取下車按鈕"
          }
        }
      ],
      "correct_choice_id_internal": "a",
      "feedback": {
        "en": "In this example cash passengers take a ticket; IC procedures vary.",
        "zh-Hans": "本例现金乘客取整理券；IC 卡处理因车型而异。",
        "zh-Hant": "本例現金乘客取整理券；IC 卡處理依車種不同。"
      },
      "followup_action": {
        "en": "Take a numbered ticket from the middle-door machine when boarding.",
        "zh-Hans": "上车时从中门设备取整理券。",
        "zh-Hant": "上車時從中門設備取整理券。"
      },
      "id": "city-bus.numbered-ticket",
      "learner_context": {
        "en": "Separate Tama-style rear-boarding, pay-on-exit example: a cash passenger boards after the first stop, without an IC card.",
        "zh-Hans": "另一趟多摩型后门后付示意：现金乘客从非始发站上车，未用 IC 卡。",
        "zh-Hant": "另一趟多摩型後門後付示意：現金乘客從非起站上車，未用 IC 卡。"
      },
      "learner_prompt": {
        "en": "Listen and choose the meaning.",
        "zh-Hans": "听对方说话，选出意思。",
        "zh-Hant": "聽對方說話，選出意思。"
      },
      "phrasings": [
        {
          "audio_id": "city-bus.numbered-ticket.p1.mp3",
          "audio_status": "未製作",
          "id": "city-bus.numbered-ticket.p1",
          "role": "first",
          "speaker": "司機",
          "speed": "normal",
          "text": "整理券をお取りください。",
          "voice_locale": "ja-JP"
        },
        {
          "audio_id": "city-bus.numbered-ticket.p2.mp3",
          "audio_status": "未製作",
          "id": "city-bus.numbered-ticket.p2",
          "role": "review",
          "speaker": "司機",
          "speed": "normal",
          "text": "ご乗車の際に中ドアで整理券をお取りください。",
          "voice_locale": "ja-JP"
        },
        {
          "audio_id": "city-bus.numbered-ticket.p3.mp3",
          "audio_status": "未製作",
          "id": "city-bus.numbered-ticket.p3",
          "role": "review",
          "speaker": "司機",
          "speed": "fast_and_ambience_pending",
          "text": "現金のお客様は整理券をお願いします。",
          "voice_locale": "ja-JP"
        }
      ],
      "response": "整理券を取ります。",
      "response_audio": {
        "id": "city-bus.numbered-ticket.response.mp3",
        "status": "未製作"
      },
      "response_translations": {
        "en": "I will take a numbered ticket.",
        "zh-Hans": "我拿整理券。",
        "zh-Hant": "我拿整理券。"
      },
      "short_id": "numbered-ticket",
      "speaker": "司機",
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
        "action": "Take a numbered ticket from the middle-door machine when boarding.",
        "after_example": "In this example, take a numbered ticket on boarding.",
        "before": "You are preparing to board this pay-on-exit bus after its first stop and will pay cash, without an IC card.",
        "correct_feedback": "In this example cash passengers take a ticket; IC procedures vary.",
        "original_context": "Separate Tama-style rear-boarding, pay-on-exit example: a cash passenger boards after the first stop, without an IC card.",
        "response": "整理券を取ります。",
        "response_translation": "I will take a numbered ticket."
      },
      "zh-Hans": {
        "action": "上车时从中门设备取整理券。",
        "after_example": "本例上车时取整理券。",
        "before": "你准备乘坐这趟后付现金巴士，从非始发站上车，不使用 IC 卡。",
        "correct_feedback": "本例现金乘客取整理券；IC 卡处理因车型而异。",
        "original_context": "另一趟多摩型后门后付示意：现金乘客从非始发站上车，未用 IC 卡。",
        "response": "整理券を取ります。",
        "response_translation": "我拿整理券。"
      },
      "zh-Hant": {
        "action": "上車時從中門設備取整理券。",
        "after_example": "本例上車時取整理券。",
        "before": "你準備搭乘這趟後付現金巴士，從非起站上車，不使用 IC 卡。",
        "correct_feedback": "本例現金乘客取整理券；IC 卡處理依車種不同。",
        "original_context": "另一趟多摩型後門後付示意：現金乘客從非起站上車，未用 IC 卡。",
        "response": "整理券を取ります。",
        "response_translation": "我拿整理券。"
      }
    },
    "解說": {
      "en": "In this example cash passengers take a ticket; IC procedures vary.",
      "zh-Hans": "本例现金乘客取整理券；IC 卡处理因车型而异。",
      "zh-Hant": "本例現金乘客取整理券；IC 卡處理依車種不同。"
    },
    "選項": [
      "現金乘客取整理券 / 現金乘客取路線圖 / 現金乘客取時刻表",
      "现金乘客取整理券 / 现金乘客取路线图 / 现金乘客取时刻表",
      "The cash passenger takes a numbered ticket / The cash passenger takes a route map / The cash passenger takes a timetable"
    ]
  },
  "source_path": "scenes-jp-travel-01/draft-v3.json",
  "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
  "version_sha256": "8e2fa191bed0501c57ce38f1e3d97b6ed2369ad2a0023fe01f1e056be1da7e93"
}
```
## city-bus.ic-reader

```json
{
  "audio": [
    {
      "label": "p1 ICカードは、こちらの読み取り機にタッチしてください。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.ic-reader.p1.mp3",
      "sha256": "47a41bb989b16525e69359d846b1cf1d9e55fa4f05bdbf069bd0b143519bfdc3",
      "transcript_verified": "ICカードは、こちらの読み取り機にタッチしてください。",
      "url": "/media/47a41bb989b16525e69359d846b1cf1d9e55fa4f05bdbf069bd0b143519bfdc3"
    },
    {
      "label": "p2 カードはこちらの読み取り機にタッチしてください。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.ic-reader.p2.mp3",
      "sha256": "03aa0036ee4816d9f6a21a2112f093b378f3f9705ac4ba7293e4f39b45d2eb50",
      "transcript_verified": "カードはこちらの読み取り機にタッチしてください。",
      "url": "/media/03aa0036ee4816d9f6a21a2112f093b378f3f9705ac4ba7293e4f39b45d2eb50"
    },
    {
      "label": "p3 ICカードはこちらにタッチをお願いします。",
      "path": "scenes-jp-travel-01/media-production-v1/audio/city-bus.ic-reader.p3.mix.mp3",
      "sha256": "ae7fd90c4ed1b5958f0c04d93a29f04f0207c258bb50d37a247164c9e0c6effe",
      "transcript_verified": "ICカードはこちらにタッチをお願いします。",
      "url": "/media/ae7fd90c4ed1b5958f0c04d93a29f04f0207c258bb50d37a247164c9e0c6effe"
    },
    {
      "label": "response こちらですね。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.ic-reader.response.mp3",
      "sha256": "0a0957afa81cfdab7dd78a14d48fafdc5d61bef4f93e76e1a0622b236f29090b",
      "transcript_verified": "こちらですね。",
      "url": "/media/0a0957afa81cfdab7dd78a14d48fafdc5d61bef4f93e76e1a0622b236f29090b"
    }
  ],
  "batch": "scenes-jp-travel-01",
  "candidate_revision": {
    "independent_review_sha256": "74f95a3714e8fc4980e4fb1143a7f785b7f4b2199a9206b514582cf3471de9e8",
    "path": "scenes-three-audiences/jp-demonstrative-visual-2026-12-03/candidates.json",
    "sha256": "197f3650f18f76fbc91c4e4ef0268c545fb46c729ce727fa3603d73b03616847",
    "source_version_sha256": "b657a0ab3e546ebb500577d3b7879f8a0d1e983d73cc21f065ca15f5015cab9d"
  },
  "context": {
    "en": "Another passenger boards a Tama-style pay-on-exit bus through the middle door with an IC card.",
    "zh-Hans": "另一位乘客搭多摩型后付巴士，由中门上车并持 IC 卡。",
    "zh-Hant": "另一位乘客搭多摩型後付巴士，由中門上車並持 IC 卡。"
  },
  "disabled": false,
  "id": "city-bus.ic-reader",
  "images": [
    {
      "alt": "虛構後付巴士中門上車區，有一個讀卡設備及乘客；箭頭指向該設備。",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/jp-demonstrative-visual-2026-12-03/city-bus.ic-reader.before.zh-Hant.svg",
      "sha256": "138d46bd1c5ee170e7294fea190fd28c26a1751c5829feb82a7f1c38f8d88fc6",
      "url": "/media/138d46bd1c5ee170e7294fea190fd28c26a1751c5829feb82a7f1c38f8d88fc6"
    },
    {
      "alt": "虛構後付巴士中門上車區，有一個讀卡設備及乘客；箭頭指向該設備。",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/jp-demonstrative-visual-2026-12-03/city-bus.ic-reader.after.zh-Hant.svg",
      "sha256": "2e2d401237b50ef6da5c635c8ff67a4ad3e255b28cde894b26d3e77389d3b2fb",
      "url": "/media/2e2d401237b50ef6da5c635c8ff67a4ad3e255b28cde894b26d3e77389d3b2fb"
    },
    {
      "alt": "虚构后付巴士中门上车区，有一个读卡设备及乘客；箭头指向该设备。",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/jp-demonstrative-visual-2026-12-03/city-bus.ic-reader.before.zh-Hans.svg",
      "sha256": "3be1d6eff05f538b4e1206c104cf3e9f28fdc23da042e40f9781641b53a79dcc",
      "url": "/media/3be1d6eff05f538b4e1206c104cf3e9f28fdc23da042e40f9781641b53a79dcc"
    },
    {
      "alt": "虚构后付巴士中门上车区，有一个读卡设备及乘客；箭头指向该设备。",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/jp-demonstrative-visual-2026-12-03/city-bus.ic-reader.after.zh-Hans.svg",
      "sha256": "396f37cf905a5ad94ddff58620231ce9020e5476801be14bc5fcb91f46db74a6",
      "url": "/media/396f37cf905a5ad94ddff58620231ce9020e5476801be14bc5fcb91f46db74a6"
    },
    {
      "alt": "A fictional pay-on-exit bus middle-door boarding area with one card reader and a passenger; an arrow points to it.",
      "label": "題前 en",
      "path": "scenes-three-audiences/jp-demonstrative-visual-2026-12-03/city-bus.ic-reader.before.en.svg",
      "sha256": "0706ad7ff02094d596235716583496b1a1267b3ea9b154f4c47043140d0a3d4e",
      "url": "/media/0706ad7ff02094d596235716583496b1a1267b3ea9b154f4c47043140d0a3d4e"
    },
    {
      "alt": "A fictional pay-on-exit bus middle-door boarding area with one card reader and a passenger; an arrow points to it.",
      "label": "答後 en",
      "path": "scenes-three-audiences/jp-demonstrative-visual-2026-12-03/city-bus.ic-reader.after.en.svg",
      "sha256": "c74e08a510dff5cf86db625a65066857339af39355a9f8122ec9c98190db9a80",
      "url": "/media/c74e08a510dff5cf86db625a65066857339af39355a9f8122ec9c98190db9a80"
    }
  ],
  "review_text": {
    "三種問法": [
      "ICカードは、こちらの読み取り機にタッチしてください。",
      "カードはこちらの読み取り機にタッチしてください。",
      "ICカードはこちらにタッチをお願いします。"
    ],
    "原題資料": {
      "atlas": {
        "candidates": [
          {
            "chinese": "交通IC卡",
            "headword": "交通系ICカード",
            "id": "transit-ic-card",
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
            "en": "Tap the boarding reader",
            "zh-Hans": "在上车处读卡器感应",
            "zh-Hant": "在上車處讀卡機感應"
          }
        },
        {
          "id": "b",
          "text": {
            "en": "Hand the card to the driver",
            "zh-Hans": "把卡交给司机保管",
            "zh-Hant": "把卡交給司機保管"
          }
        },
        {
          "id": "c",
          "text": {
            "en": "Tap only at the station counter",
            "zh-Hans": "只在车站窗口感应",
            "zh-Hant": "只在車站窗口感應"
          }
        }
      ],
      "correct_choice_id_internal": "a",
      "feedback": {
        "en": "In this pay-on-exit IC example, tap on boarding and on exit; no numbered ticket is needed.",
        "zh-Hans": "此后付 IC 示例上下车均感应；无需取整理券。",
        "zh-Hant": "此後付 IC 示例上車與下車皆感應；無需取整理券。"
      },
      "followup_action": {
        "en": "Tap the indicated reader when boarding.",
        "zh-Hans": "将 IC 卡感应上车处所指的读卡器。",
        "zh-Hant": "將 IC 卡感應上車處所指的讀卡機。"
      },
      "id": "city-bus.ic-reader",
      "learner_context": {
        "en": "A separate passenger boards a Tama-style pay-on-exit bus through the middle door and uses an IC card.",
        "zh-Hans": "另一位乘客搭多摩型后付巴士，以 IC 卡付款；从中门上车，指示上车感应器位置。",
        "zh-Hant": "另一位乘客搭多摩型後付巴士，以 IC 卡付款；從中門上車，指示入站感應器位置。"
      },
      "learner_prompt": {
        "en": "Listen and choose the meaning.",
        "zh-Hans": "听对方说话，选出意思。",
        "zh-Hant": "聽對方說話，選出意思。"
      },
      "phrasings": [
        {
          "audio_id": "city-bus.ic-reader.p1.mp3",
          "audio_status": "未製作",
          "id": "city-bus.ic-reader.p1",
          "role": "first",
          "speaker": "司機",
          "speed": "normal",
          "text": "ICカードは、こちらの読み取り機にタッチしてください。",
          "voice_locale": "ja-JP"
        },
        {
          "audio_id": "city-bus.ic-reader.p2.mp3",
          "audio_status": "未製作",
          "id": "city-bus.ic-reader.p2",
          "role": "review",
          "speaker": "司機",
          "speed": "normal",
          "text": "カードはこちらの読み取り機にタッチしてください。",
          "voice_locale": "ja-JP"
        },
        {
          "audio_id": "city-bus.ic-reader.p3.mp3",
          "audio_status": "未製作",
          "id": "city-bus.ic-reader.p3",
          "role": "review",
          "speaker": "司機",
          "speed": "fast_and_ambience_pending",
          "text": "ICカードはこちらにタッチをお願いします。",
          "voice_locale": "ja-JP"
        }
      ],
      "response": "こちらですね。",
      "response_audio": {
        "id": "city-bus.ic-reader.response.mp3",
        "status": "未製作"
      },
      "response_translations": {
        "en": "Here, right?",
        "zh-Hans": "这里，对吧。",
        "zh-Hant": "這裡，對吧。"
      },
      "short_id": "ic-reader",
      "speaker": "司機",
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
        "after_example": "A separate passenger boards a Tama-style pay-on-exit bus through the middle door and uses an IC card.",
        "before": "Another passenger boards a Tama-style pay-on-exit bus through the middle door with an IC card.",
        "correct_feedback": "In this pay-on-exit IC example, tap on boarding and on exit; no numbered ticket is needed.",
        "original_context": "A separate passenger boards a Tama-style pay-on-exit bus through the middle door and uses an IC card.",
        "response": "こちらですね。",
        "response_translation": "Here, right?"
      },
      "zh-Hans": {
        "after_example": "另一位乘客搭多摩型后付巴士，以 IC 卡付款；从中门上车，指示上车感应器位置。",
        "before": "另一位乘客搭多摩型后付巴士，由中门上车并持 IC 卡。",
        "correct_feedback": "此后付 IC 示例上下车均感应；无需取整理券。",
        "original_context": "另一位乘客搭多摩型后付巴士，以 IC 卡付款；从中门上车，指示上车感应器位置。",
        "response": "こちらですね。",
        "response_translation": "这里，对吧。"
      },
      "zh-Hant": {
        "after_example": "另一位乘客搭多摩型後付巴士，以 IC 卡付款；從中門上車，指示入站感應器位置。",
        "before": "另一位乘客搭多摩型後付巴士，由中門上車並持 IC 卡。",
        "correct_feedback": "此後付 IC 示例上車與下車皆感應；無需取整理券。",
        "original_context": "另一位乘客搭多摩型後付巴士，以 IC 卡付款；從中門上車，指示入站感應器位置。",
        "response": "こちらですね。",
        "response_translation": "這裡，對吧。"
      }
    },
    "解說": {
      "en": "In this pay-on-exit IC example, tap on boarding and on exit; no numbered ticket is needed.",
      "zh-Hans": "此后付 IC 示例上下车均感应；无需取整理券。",
      "zh-Hant": "此後付 IC 示例上車與下車皆感應；無需取整理券。"
    },
    "選項": [
      "在上車處讀卡機感應 / 在上車處讀卡機領取新的 IC 卡 / 把 IC 卡交給司機保管",
      "在上车处读卡机感应 / 在上车处读卡机领取新的 IC 卡 / 把 IC 卡交给司机保管",
      "Tap the boarding reader / Collect a new IC card at the boarding reader / Hand your IC card to the driver for safekeeping"
    ]
  },
  "source_path": "scenes-jp-travel-01/draft-v3.json",
  "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
  "version_sha256": "7aaaef757b82b36422c45f820b52252c40ebe2eca3b3ad02481608a92c48e755"
}
```
## city-bus.next-stop

```json
{
  "audio": [
    {
      "label": "p1 次は、桜公園です。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.next-stop.p1.mp3",
      "sha256": "fc56f9f3187cab5bbe60ad5da08041b9645afb3c4521f26a384517bdbb62d3fe",
      "transcript_verified": "次は、桜公園です。",
      "url": "/media/fc56f9f3187cab5bbe60ad5da08041b9645afb3c4521f26a384517bdbb62d3fe"
    },
    {
      "label": "p2 次の停留所は桜公園です。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.next-stop.p2.mp3",
      "sha256": "dc999a3334f9a57e865edd322acafe2d2671a0234c82fbff88f70713a88324a1",
      "transcript_verified": "次の停留所は桜公園です。",
      "url": "/media/dc999a3334f9a57e865edd322acafe2d2671a0234c82fbff88f70713a88324a1"
    },
    {
      "label": "p3 次は桜公園、まもなく到着します。",
      "path": "scenes-jp-travel-01/media-production-v1/audio/city-bus.next-stop.p3.mix.mp3",
      "sha256": "464ed21519aa26952fc321dba76baccacccd2abc9d5b2e2ca1d9cf7663c8f13f",
      "transcript_verified": "次は桜公園、まもなく到着します。",
      "url": "/media/464ed21519aa26952fc321dba76baccacccd2abc9d5b2e2ca1d9cf7663c8f13f"
    },
    {
      "label": "response 次は桜公園ですね。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.next-stop.response.mp3",
      "sha256": "a689e1c2c57b27af807852a9557cef9779f12f10349762bf198b030cf8fcfbf0",
      "transcript_verified": "次は桜公園ですね。",
      "url": "/media/a689e1c2c57b27af807852a9557cef9779f12f10349762bf198b030cf8fcfbf0"
    }
  ],
  "batch": "scenes-jp-travel-01",
  "candidate_revision": {
    "independent_review_sha256": "00b82ed534b876165babd590e62d506905d1d51f68010cfa2aec90c8cd384299",
    "path": "scenes-three-audiences/jp-bus-sign-referents-2026-12-03/candidates.json",
    "sha256": "3d8e900cfb471990aa65d4d09c6c00132110349167c52113fa5ba49326328b13",
    "source_version_sha256": "edabd6b3dad5262eea45bf12f76d6a82a0c1b9fd16113ef3ddc05d7b6e63534a"
  },
  "context": {
    "en": "You want to get off at fictional Sakura Park and listen for the next stop.",
    "zh-Hans": "车上听下一站，想在「桜公園」下车；站名为虚构。",
    "zh-Hant": "車上聽下一站，想在「桜公園」下車；站名為虛構。"
  },
  "disabled": false,
  "id": "city-bus.next-stop",
  "images": [
    {
      "alt": "虛構巴士車內，聽廣播；答前沒有顯示站名。",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/jp-bus-sign-referents-2026-12-03/city-bus.next-stop.before.zh-Hant.svg",
      "sha256": "77ed5ccd6dcba225838217e8ace319e16ef0f9e5b92f4a036fa399737dd5213c",
      "url": "/media/77ed5ccd6dcba225838217e8ace319e16ef0f9e5b92f4a036fa399737dd5213c"
    },
    {
      "alt": "虛構巴士車內，答後顯示本例下一站桜公園。",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/jp-bus-sign-referents-2026-12-03/city-bus.next-stop.after.zh-Hant.svg",
      "sha256": "099b7e8275faebaf1ce3fb25529f420d631c201eeaa2da3726c4d5c4b46c2e3c",
      "url": "/media/099b7e8275faebaf1ce3fb25529f420d631c201eeaa2da3726c4d5c4b46c2e3c"
    },
    {
      "alt": "虚构巴士车内，听广播；答前没有显示站名。",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/jp-bus-sign-referents-2026-12-03/city-bus.next-stop.before.zh-Hans.svg",
      "sha256": "1f97315a9a0256a3a5a874fdfaaa548ec38a6f48177d92e984742db13ab61fc2",
      "url": "/media/1f97315a9a0256a3a5a874fdfaaa548ec38a6f48177d92e984742db13ab61fc2"
    },
    {
      "alt": "虚构巴士车内，答后显示本例下一站桜公園。",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/jp-bus-sign-referents-2026-12-03/city-bus.next-stop.after.zh-Hans.svg",
      "sha256": "d48891b63ce984942c5e3f20fe668db5e39fd002f794f729439d6f1652012589",
      "url": "/media/d48891b63ce984942c5e3f20fe668db5e39fd002f794f729439d6f1652012589"
    },
    {
      "alt": "Fictional bus interior while listening to an announcement; no stop name is displayed before the answer.",
      "label": "題前 en",
      "path": "scenes-three-audiences/jp-bus-sign-referents-2026-12-03/city-bus.next-stop.before.en.svg",
      "sha256": "f2d9ce47c801b72aefcde07aa0759fed68fa8a09c179298050a45ac84b12daa3",
      "url": "/media/f2d9ce47c801b72aefcde07aa0759fed68fa8a09c179298050a45ac84b12daa3"
    },
    {
      "alt": "Fictional bus interior; after answering, the example next stop Sakura Park is shown.",
      "label": "答後 en",
      "path": "scenes-three-audiences/jp-bus-sign-referents-2026-12-03/city-bus.next-stop.after.en.svg",
      "sha256": "4b3c6a26301c0464449cb893d735cdb1c6b84be55ba459f499c80976c14ab778",
      "url": "/media/4b3c6a26301c0464449cb893d735cdb1c6b84be55ba459f499c80976c14ab778"
    }
  ],
  "review_text": {
    "三種問法": [
      "次は、桜公園です。",
      "次の停留所は桜公園です。",
      "次は桜公園、まもなく到着します。"
    ],
    "原題資料": {
      "atlas": {
        "candidates": [
          {
            "chinese": "公車站",
            "headword": "バス停",
            "id": "bus-stop",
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
            "en": "The next stop is Sakura Park",
            "zh-Hans": "下一站是桜公園",
            "zh-Hant": "下一站是桜公園"
          }
        },
        {
          "id": "b",
          "text": {
            "en": "The next stop is Chuo Station",
            "zh-Hans": "下一站是中央駅",
            "zh-Hant": "下一站是中央駅"
          }
        },
        {
          "id": "c",
          "text": {
            "en": "The bus will not stop at Sakura Park",
            "zh-Hans": "桜公園不停靠",
            "zh-Hant": "桜公園不停靠"
          }
        }
      ],
      "correct_choice_id_internal": "a",
      "feedback": {
        "en": "次は introduces the next stop.",
        "zh-Hans": "次は表示下一站。",
        "zh-Hant": "次は表示下一站。"
      },
      "followup_action": null,
      "id": "city-bus.next-stop",
      "learner_context": {
        "en": "You want to get off at fictional Sakura Park and listen for the next stop.",
        "zh-Hans": "车上听下一站，想在「桜公園」下车；站名为虚构。",
        "zh-Hant": "車上聽下一站，想在「桜公園」下車；站名為虛構。"
      },
      "learner_prompt": {
        "en": "Listen and choose the meaning.",
        "zh-Hans": "听对方说话，选出意思。",
        "zh-Hant": "聽對方說話，選出意思。"
      },
      "phrasings": [
        {
          "audio_id": "city-bus.next-stop.p1.mp3",
          "audio_status": "未製作",
          "id": "city-bus.next-stop.p1",
          "role": "first",
          "speaker": "車內廣播",
          "speed": "normal",
          "text": "次は、桜公園です。",
          "voice_locale": "ja-JP"
        },
        {
          "audio_id": "city-bus.next-stop.p2.mp3",
          "audio_status": "未製作",
          "id": "city-bus.next-stop.p2",
          "role": "review",
          "speaker": "車內廣播",
          "speed": "normal",
          "text": "次の停留所は桜公園です。",
          "voice_locale": "ja-JP"
        },
        {
          "audio_id": "city-bus.next-stop.p3.mp3",
          "audio_status": "未製作",
          "id": "city-bus.next-stop.p3",
          "role": "review",
          "speaker": "車內廣播",
          "speed": "fast_and_ambience_pending",
          "text": "次は桜公園、まもなく到着します。",
          "voice_locale": "ja-JP"
        }
      ],
      "response": "次は桜公園ですね。",
      "response_audio": {
        "id": "city-bus.next-stop.response.mp3",
        "status": "未製作"
      },
      "response_translations": {
        "en": "Sakura Park is next, right?",
        "zh-Hans": "下一站是桜公園，对吧。",
        "zh-Hant": "下一站是桜公園，對吧。"
      },
      "short_id": "next-stop",
      "speaker": "車內廣播",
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
        "after_example": "You want to get off at fictional Sakura Park and listen for the next stop.",
        "before": "You want to get off at fictional Sakura Park and listen for the next stop.",
        "correct_feedback": "次は introduces the next stop.",
        "original_context": "You want to get off at fictional Sakura Park and listen for the next stop.",
        "response": "次は桜公園ですね。",
        "response_translation": "Sakura Park is next, right?"
      },
      "zh-Hans": {
        "after_example": "车上听下一站，想在「桜公園」下车；站名为虚构。",
        "before": "车上听下一站，想在「桜公園」下车；站名为虚构。",
        "correct_feedback": "次は表示下一站。",
        "original_context": "车上听下一站，想在「桜公園」下车；站名为虚构。",
        "response": "次は桜公園ですね。",
        "response_translation": "下一站是桜公園，对吧。"
      },
      "zh-Hant": {
        "after_example": "車上聽下一站，想在「桜公園」下車；站名為虛構。",
        "before": "車上聽下一站，想在「桜公園」下車；站名為虛構。",
        "correct_feedback": "次は表示下一站。",
        "original_context": "車上聽下一站，想在「桜公園」下車；站名為虛構。",
        "response": "次は桜公園ですね。",
        "response_translation": "下一站是桜公園，對吧。"
      }
    },
    "解說": {
      "en": "次は introduces the next stop.",
      "zh-Hans": "次は表示下一站。",
      "zh-Hant": "次は表示下一站。"
    },
    "選項": [
      "下一站是桜公園 / 下一站是中央駅 / 桜公園不停靠",
      "下一站是桜公園 / 下一站是中央駅 / 桜公園不停靠",
      "The next stop is Sakura Park / The next stop is Chuo Station / The bus will not stop at Sakura Park"
    ]
  },
  "source_path": "scenes-jp-travel-01/draft-v3.json",
  "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
  "version_sha256": "713d41159678a7103d0e65ea5a95adfd50020a40b088dd7b01cb222d456a844a"
}
```
## city-bus.stop-button

```json
{
  "audio": [
    {
      "label": "p1 お降りの方は降車ボタンを押してください。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.stop-button.p1.mp3",
      "sha256": "0643040f2f6cbbd3e340cd875d3eb0c8ac9a4c1659267aaaa825dfbceed57d26",
      "transcript_verified": "お降りの方は降車ボタンを押してください。",
      "url": "/media/0643040f2f6cbbd3e340cd875d3eb0c8ac9a4c1659267aaaa825dfbceed57d26"
    },
    {
      "label": "p2 次で降りる方はボタンを押してください。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.stop-button.p2.mp3",
      "sha256": "6eebfbec1049c4c1cca54cb443879bde1ef54147accc41496213f82249c5f5a7",
      "transcript_verified": "次で降りる方はボタンを押してください。",
      "url": "/media/6eebfbec1049c4c1cca54cb443879bde1ef54147accc41496213f82249c5f5a7"
    },
    {
      "label": "p3 降車される方はボタンでお知らせください。",
      "path": "scenes-jp-travel-01/media-production-v1/audio/city-bus.stop-button.p3.mix.mp3",
      "sha256": "daa340ddac50853c1ac3ee1ec08b3fee0f87ace1d9d209abf14cfcced5144719",
      "transcript_verified": "降車される方はボタンでお知らせください。",
      "url": "/media/daa340ddac50853c1ac3ee1ec08b3fee0f87ace1d9d209abf14cfcced5144719"
    }
  ],
  "batch": "scenes-jp-travel-01",
  "candidate_revision": {
    "independent_review_sha256": "80e3bc721fabd3e65d37b9f49c27d63527eb35adf2a98f486e187ba4fa51e87d",
    "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/candidates.json",
    "sha256": "4c448e704b0af7db735c66d906dabe902b53adccbd0d978df75d83d5e0877f63",
    "source_version_sha256": "b7135f07a5c5ce02e5819b2ccaa625519b5f8183b99d1cca18d41199ca108420"
  },
  "context": {
    "en": "Your stop has been announced; you want the bus to stop there.",
    "zh-Hans": "目的地已被广播；准备请求在下一站下车。",
    "zh-Hant": "目的地已被廣播；準備要求在下一站下車。"
  },
  "disabled": false,
  "id": "city-bus.stop-button",
  "images": [
    {
      "alt": "巴士車內。目的地已被廣播；準備要求在下一站下車。",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/city-bus.stop-button.before.zh-Hant.svg",
      "sha256": "31ce311a9e30819d654792a3e259dfb260ab7d045f553483ec66a2ee5b8451dc",
      "url": "/media/31ce311a9e30819d654792a3e259dfb260ab7d045f553483ec66a2ee5b8451dc"
    },
    {
      "alt": "巴士車內。按下車按鈕通知司機。",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/city-bus.stop-button.after.zh-Hant.svg",
      "sha256": "c3ccf3638e40e895ecc69a65c085056805337ba611b0469e2b1d03dc64eb8987",
      "url": "/media/c3ccf3638e40e895ecc69a65c085056805337ba611b0469e2b1d03dc64eb8987"
    },
    {
      "alt": "巴士车内。目的地已被广播；准备请求在下一站下车。",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/city-bus.stop-button.before.zh-Hans.svg",
      "sha256": "0401212524c7bcda74f440b17db2665652a283191635ddac7d3adc8eba79beaa",
      "url": "/media/0401212524c7bcda74f440b17db2665652a283191635ddac7d3adc8eba79beaa"
    },
    {
      "alt": "巴士车内。按下车按钮通知司机。",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/city-bus.stop-button.after.zh-Hans.svg",
      "sha256": "0798b3d77be617c377a5210d39541769e15c0fba62ffa01afe0117f8fd6be85c",
      "url": "/media/0798b3d77be617c377a5210d39541769e15c0fba62ffa01afe0117f8fd6be85c"
    },
    {
      "alt": "Inside the bus。Your stop has been announced; you want the bus to stop there.",
      "label": "題前 en",
      "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/city-bus.stop-button.before.en.svg",
      "sha256": "d27ba4e8a565feffb0dfe0dace2d4db97a939bfb99031865f7e42672081c588c",
      "url": "/media/d27ba4e8a565feffb0dfe0dace2d4db97a939bfb99031865f7e42672081c588c"
    },
    {
      "alt": "Inside the bus。Press the stop-request button to notify the driver.",
      "label": "答後 en",
      "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/city-bus.stop-button.after.en.svg",
      "sha256": "7bc3e82c4cf2ae03d17fbd84e52b8b346dcc825ae810d2dc24b05ce56cc52da7",
      "url": "/media/7bc3e82c4cf2ae03d17fbd84e52b8b346dcc825ae810d2dc24b05ce56cc52da7"
    }
  ],
  "review_text": {
    "三種問法": [
      "お降りの方は降車ボタンを押してください。",
      "次で降りる方はボタンを押してください。",
      "降車される方はボタンでお知らせください。"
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
            "en": "Press the stop-request button",
            "zh-Hans": "按下车按钮",
            "zh-Hant": "按下車按鈕"
          }
        },
        {
          "id": "b",
          "text": {
            "en": "Press the emergency door control",
            "zh-Hans": "按车门紧急开关",
            "zh-Hant": "按車門緊急開關"
          }
        },
        {
          "id": "c",
          "text": {
            "en": "Open the door yourself without pressing a button",
            "zh-Hans": "不按按钮直接打开车门",
            "zh-Hant": "不按鈕直接打開車門"
          }
        }
      ],
      "correct_choice_id_internal": "a",
      "feedback": {
        "en": "The button tells the driver you want to get off at the next stop.",
        "zh-Hans": "按钮用于通知司机在下一站下车。",
        "zh-Hant": "按鈕是通知司機在下一站下車。"
      },
      "followup_action": {
        "en": "Press the stop-request button.",
        "zh-Hans": "按下车按钮。",
        "zh-Hant": "按下車按鈕。"
      },
      "id": "city-bus.stop-button",
      "learner_context": {
        "en": "Your stop has been announced; you want the bus to stop there.",
        "zh-Hans": "目的地已被广播；准备请求在下一站下车。",
        "zh-Hant": "目的地已被廣播；準備要求在下一站下車。"
      },
      "learner_prompt": {
        "en": "Listen and choose the meaning.",
        "zh-Hans": "听对方说话，选出意思。",
        "zh-Hant": "聽對方說話，選出意思。"
      },
      "phrasings": [
        {
          "audio_id": "city-bus.stop-button.p1.mp3",
          "audio_status": "未製作",
          "id": "city-bus.stop-button.p1",
          "role": "first",
          "speaker": "車內廣播",
          "speed": "normal",
          "text": "お降りの方は降車ボタンを押してください。",
          "voice_locale": "ja-JP"
        },
        {
          "audio_id": "city-bus.stop-button.p2.mp3",
          "audio_status": "未製作",
          "id": "city-bus.stop-button.p2",
          "role": "review",
          "speaker": "車內廣播",
          "speed": "normal",
          "text": "次で降りる方はボタンを押してください。",
          "voice_locale": "ja-JP"
        },
        {
          "audio_id": "city-bus.stop-button.p3.mp3",
          "audio_status": "未製作",
          "id": "city-bus.stop-button.p3",
          "role": "review",
          "speaker": "車內廣播",
          "speed": "fast_and_ambience_pending",
          "text": "降車される方はボタンでお知らせください。",
          "voice_locale": "ja-JP"
        }
      ],
      "response": null,
      "response_audio": {
        "id": null,
        "status": "動作回應，無口語音檔"
      },
      "response_translations": null,
      "short_id": "stop-button",
      "speaker": "車內廣播",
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
        "action": "Press the stop-request button.",
        "after_example": "Press the stop-request button to notify the driver.",
        "before": "Your stop has been announced; you want the bus to stop there.",
        "correct_feedback": "The button tells the driver you want to get off at the next stop.",
        "original_context": "Your stop has been announced; you want the bus to stop there.",
        "response": null,
        "response_translation": ""
      },
      "zh-Hans": {
        "action": "按下车按钮。",
        "after_example": "按下车按钮通知司机。",
        "before": "目的地已被广播；准备请求在下一站下车。",
        "correct_feedback": "按钮用于通知司机在下一站下车。",
        "original_context": "目的地已被广播；准备请求在下一站下车。",
        "response": null,
        "response_translation": ""
      },
      "zh-Hant": {
        "action": "按下車按鈕。",
        "after_example": "按下車按鈕通知司機。",
        "before": "目的地已被廣播；準備要求在下一站下車。",
        "correct_feedback": "按鈕是通知司機在下一站下車。",
        "original_context": "目的地已被廣播；準備要求在下一站下車。",
        "response": null,
        "response_translation": ""
      }
    },
    "解說": {
      "en": "The button tells the driver you want to get off at the next stop.",
      "zh-Hans": "按钮用于通知司机在下一站下车。",
      "zh-Hant": "按鈕是通知司機在下一站下車。"
    },
    "選項": [
      "按下車按鈕通知司機 / 不按按鈕，用口頭通知司機 / 不按按鈕，向司機出示整理券",
      "按下车按钮通知司机 / 不按按钮，用口头通知司机 / 不按按钮，向司机出示整理券",
      "Press the stop-request button to notify the driver / Notify the driver verbally without pressing the button / Show the driver a numbered ticket without pressing the button"
    ]
  },
  "source_path": "scenes-jp-travel-01/draft-v3.json",
  "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
  "version_sha256": "80f63e3f3b1358e2aa42330f4356a938a8b1a4a0d1f332e9954a8f2cd47ca580"
}
```
## city-bus.change-when-stopped

```json
{
  "audio": [
    {
      "label": "p1 両替はバスが止まってからお願いします。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.change-when-stopped.p1.mp3",
      "sha256": "18209fa880cea0c7213cd91d9d08d1a2ba9278e903643f51b82b20a5bce45396",
      "transcript_verified": "両替はバスが止まってからお願いします。",
      "url": "/media/18209fa880cea0c7213cd91d9d08d1a2ba9278e903643f51b82b20a5bce45396"
    },
    {
      "label": "p2 両替は停車中にお願いします。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.change-when-stopped.p2.mp3",
      "sha256": "368fbf60a49a238f2fe3708727d55d47b0d0ba694a55bdcc38d2f0744088604d",
      "transcript_verified": "両替は停車中にお願いします。",
      "url": "/media/368fbf60a49a238f2fe3708727d55d47b0d0ba694a55bdcc38d2f0744088604d"
    },
    {
      "label": "p3 バスが停車してから両替してください。",
      "path": "scenes-jp-travel-01/media-production-v1/audio/city-bus.change-when-stopped.p3.mix.mp3",
      "sha256": "acd6b774dc63e80928f70b7f853256e3a691704537262775ed4fcd90d7aaf6f4",
      "transcript_verified": "バスが停車してから両替してください。",
      "url": "/media/acd6b774dc63e80928f70b7f853256e3a691704537262775ed4fcd90d7aaf6f4"
    },
    {
      "label": "response 止まってからですね。",
      "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.change-when-stopped.response.mp3",
      "sha256": "e0184bde7fb29b4910a4310f1dac156e77dfb0295b3ed011b168e84711bc1d98",
      "transcript_verified": "止まってからですね。",
      "url": "/media/e0184bde7fb29b4910a4310f1dac156e77dfb0295b3ed011b168e84711bc1d98"
    }
  ],
  "batch": "scenes-jp-travel-01",
  "candidate_revision": {
    "independent_review_sha256": "5a26b007a158245164df7146855ec0541320627c05e53e1a12ad4c8ddf2e838b",
    "path": "scenes-three-audiences/jp-bus-change-safety-candidate-2026-12-03/candidates.json",
    "sha256": "7dd493939b1df2b4c0371129fd17fd29512caa5591ea4295b5abfe9f41be7723",
    "source_version_sha256": "945a30ceed36e30a1ed9483825d3009242c96e31e71f0f3e0ca775af0161c2f3"
  },
  "context": {
    "en": "You are on a moving pay-on-exit cash bus.",
    "zh-Hans": "你搭后付现金巴士，车正在行驶。",
    "zh-Hant": "你搭後付現金巴士，車正在行駛。"
  },
  "disabled": false,
  "id": "city-bus.change-when-stopped",
  "images": [
    {
      "alt": "虛構巴士內部示意；車正在行駛。",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/jp-bus-change-safety-candidate-2026-12-03/city-bus.change-when-stopped.before.zh-Hant.svg",
      "sha256": "14b8c3fb3d6e52201dc35334cd1cb866e4a01512a46d8eab76968beee65b0187",
      "url": "/media/14b8c3fb3d6e52201dc35334cd1cb866e4a01512a46d8eab76968beee65b0187"
    },
    {
      "alt": "虛構巴士內部示意；車正在行駛。",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/jp-bus-change-safety-candidate-2026-12-03/city-bus.change-when-stopped.after.zh-Hant.svg",
      "sha256": "14b8c3fb3d6e52201dc35334cd1cb866e4a01512a46d8eab76968beee65b0187",
      "url": "/media/14b8c3fb3d6e52201dc35334cd1cb866e4a01512a46d8eab76968beee65b0187"
    },
    {
      "alt": "虚构巴士内部示意；车正在行驶。",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/jp-bus-change-safety-candidate-2026-12-03/city-bus.change-when-stopped.before.zh-Hans.svg",
      "sha256": "621767f4d8fc554f7fc695fbcdc8d4603ee206deaab798b59bfedbc191618c6a",
      "url": "/media/621767f4d8fc554f7fc695fbcdc8d4603ee206deaab798b59bfedbc191618c6a"
    },
    {
      "alt": "虚构巴士内部示意；车正在行驶。",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/jp-bus-change-safety-candidate-2026-12-03/city-bus.change-when-stopped.after.zh-Hans.svg",
      "sha256": "621767f4d8fc554f7fc695fbcdc8d4603ee206deaab798b59bfedbc191618c6a",
      "url": "/media/621767f4d8fc554f7fc695fbcdc8d4603ee206deaab798b59bfedbc191618c6a"
    },
    {
      "alt": "Fictional bus interior; the bus is moving.",
      "label": "題前 en",
      "path": "scenes-three-audiences/jp-bus-change-safety-candidate-2026-12-03/city-bus.change-when-stopped.before.en.svg",
      "sha256": "f1110d1ddfb9888447ed51c7b943ad72704d6d72bb728359b2a9cd32815af0b0",
      "url": "/media/f1110d1ddfb9888447ed51c7b943ad72704d6d72bb728359b2a9cd32815af0b0"
    },
    {
      "alt": "Fictional bus interior; the bus is moving.",
      "label": "答後 en",
      "path": "scenes-three-audiences/jp-bus-change-safety-candidate-2026-12-03/city-bus.change-when-stopped.after.en.svg",
      "sha256": "f1110d1ddfb9888447ed51c7b943ad72704d6d72bb728359b2a9cd32815af0b0",
      "url": "/media/f1110d1ddfb9888447ed51c7b943ad72704d6d72bb728359b2a9cd32815af0b0"
    }
  ],
  "review_text": {
    "三種問法": [
      "両替はバスが止まってからお願いします。",
      "両替は停車中にお願いします。",
      "バスが停車してから両替してください。"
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
            "en": "Wait until the bus stops to change money",
            "zh-Hans": "等车停稳再换零钱",
            "zh-Hant": "等車停妥再換零錢"
          }
        },
        {
          "id": "b",
          "text": {
            "en": "Walk to the machine while the bus is moving",
            "zh-Hans": "行驶中立刻走去换钱",
            "zh-Hant": "行駛中立刻走去換錢"
          }
        },
        {
          "id": "c",
          "text": {
            "en": "Drop the note on the floor",
            "zh-Hans": "把纸币丢到地上",
            "zh-Hant": "把紙鈔丟到地上"
          }
        }
      ],
      "correct_choice_id_internal": "a",
      "feedback": {
        "en": "両替 means changing money; wait until the bus stops.",
        "zh-Hans": "両替是换零钱；请等停车。",
        "zh-Hant": "両替是換零錢；請等停車。"
      },
      "followup_action": {
        "en": "Wait until the bus stops before changing money.",
        "zh-Hans": "等车停稳后再换零钱。",
        "zh-Hant": "等車停妥後再換零錢。"
      },
      "id": "city-bus.change-when-stopped",
      "learner_context": {
        "en": "You are on a moving pay-on-exit cash bus and want to change money.",
        "zh-Hans": "你搭后付现金巴士，车正在行驶；想换零钱。",
        "zh-Hant": "你搭後付現金巴士，車正在行駛；想換零錢。"
      },
      "learner_prompt": {
        "en": "Listen and choose the meaning.",
        "zh-Hans": "听对方说话，选出意思。",
        "zh-Hant": "聽對方說話，選出意思。"
      },
      "phrasings": [
        {
          "audio_id": "city-bus.change-when-stopped.p1.mp3",
          "audio_status": "未製作",
          "id": "city-bus.change-when-stopped.p1",
          "role": "first",
          "speaker": "司機",
          "speed": "normal",
          "text": "両替はバスが止まってからお願いします。",
          "voice_locale": "ja-JP"
        },
        {
          "audio_id": "city-bus.change-when-stopped.p2.mp3",
          "audio_status": "未製作",
          "id": "city-bus.change-when-stopped.p2",
          "role": "review",
          "speaker": "司機",
          "speed": "normal",
          "text": "両替は停車中にお願いします。",
          "voice_locale": "ja-JP"
        },
        {
          "audio_id": "city-bus.change-when-stopped.p3.mp3",
          "audio_status": "未製作",
          "id": "city-bus.change-when-stopped.p3",
          "role": "review",
          "speaker": "司機",
          "speed": "fast_and_ambience_pending",
          "text": "バスが停車してから両替してください。",
          "voice_locale": "ja-JP"
        }
      ],
      "response": "止まってからですね。",
      "response_audio": {
        "id": "city-bus.change-when-stopped.response.mp3",
        "status": "未製作"
      },
      "response_translations": {
        "en": "After the bus stops, right?",
        "zh-Hans": "等停车后，对吧。",
        "zh-Hant": "等停車後，對吧。"
      },
      "short_id": "change-when-stopped",
      "speaker": "司機",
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
        "action": "Wait until the bus stops before changing money.",
        "after_example": "You are on a moving pay-on-exit cash bus and want to change money.",
        "before": "You are on a moving pay-on-exit cash bus.",
        "correct_feedback": "両替 means changing money; wait until the bus stops.",
        "original_context": "You are on a moving pay-on-exit cash bus and want to change money.",
        "response": "止まってからですね。",
        "response_translation": "After the bus stops, right?"
      },
      "zh-Hans": {
        "action": "等车停稳后再换零钱。",
        "after_example": "你搭后付现金巴士，车正在行驶；想换零钱。",
        "before": "你搭后付现金巴士，车正在行驶。",
        "correct_feedback": "両替是换零钱；请等停车。",
        "original_context": "你搭后付现金巴士，车正在行驶；想换零钱。",
        "response": "止まってからですね。",
        "response_translation": "等停车后，对吧。"
      },
      "zh-Hant": {
        "action": "等車停妥後再換零錢。",
        "after_example": "你搭後付現金巴士，車正在行駛；想換零錢。",
        "before": "你搭後付現金巴士，車正在行駛。",
        "correct_feedback": "両替是換零錢；請等停車。",
        "original_context": "你搭後付現金巴士，車正在行駛；想換零錢。",
        "response": "止まってからですね。",
        "response_translation": "等停車後，對吧。"
      }
    },
    "解說": {
      "en": "両替 means changing money; wait until the bus stops.",
      "zh-Hans": "両替是换零钱；请等停车。",
      "zh-Hant": "両替是換零錢；請等停車。"
    },
    "選項": [
      "等車停妥後換零錢 / 等車停妥後支付車資 / 等車停妥後出示整理券",
      "等车停稳后换零钱 / 等车停稳后支付车资 / 等车停稳后出示整理券",
      "Change money after the bus stops / Pay the fare after the bus stops / Show a numbered ticket after the bus stops"
    ]
  },
  "source_path": "scenes-jp-travel-01/draft-v3.json",
  "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
  "version_sha256": "7149dbace858e56e9943986c4384859b21b75e8eccd2a95b2036938768e9160a"
}
```

## 日本實景：同版題級使用者收件

下列依原始使用者匯出、固定來源頁 data 與 manifest 對齊題目 ID、版本及 source_version，逐筆保留原文字、媒體引用及資產 SHA；收件 SHA `d759898e308be41baaa252de76a6791063d60acc6cb76dd400c6d004c0742083`。此為當時題級可採用，不推定每種語言或音段逐一審查、已複製圖片、UI 或正式整合。答後材料不得提前顯示；如上方另有較新已採用版本，以較新具體決定為準，不能用此歷史實景覆蓋。各場後續候選／決定仍需逐一核對。

```json
[
  {
    "decision": {
      "review_file": "tuji-jp-city-bus-realistic-v1-review.json",
      "review_sha256": "15e08a459d30d518100f6cd2f5f6c3bcae4377fe8cca14b13e1915462f651457",
      "manifest": "docs/content/scenes-three-audiences/jp-city-bus-realistic-2026-12-04/manifest.json",
      "manifest_sha256": "d09e2bb4e6410ee6b51e5002602d54c91e096abc7431ab3f0198e9933211dfe5",
      "question_id": "city-bus.front-door",
      "version_sha256": "6fb447fd539c72a212f8082333776be435a332193665f44d01fbe7a7c6100db0",
      "source_version": "aa302fbc4ff1cf4ff5649512020a472b89c5013174ccd2e5f414d07f953ac8e0",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "city-bus.front-door",
      "batch": "scenes-jp-travel-01",
      "context": {
        "en": "This bus collects the fare on boarding; you are at the stop and ask which door to use.",
        "zh-Hans": "这趟巴士采用上车时付费；你在站牌边，询问要从哪个门上车。",
        "zh-Hant": "這趟巴士採上車時付費；你在站牌邊，詢問要從哪個門上車。"
      },
      "audio": [
        {
          "label": "p1 前のドアからお乗りください。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.front-door.p1.mp3",
          "sha256": "9c64bb0c5130796329eaa3fed1d124c327701bee49345727a1d6134dddad9599",
          "transcript_verified": "前のドアからお乗りください。",
          "url": "/media/9c64bb0c5130796329eaa3fed1d124c327701bee49345727a1d6134dddad9599"
        },
        {
          "label": "p2 ご乗車は前のドアからお願いします。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.front-door.p2.mp3",
          "sha256": "4cc65be30519edeece365838f7b71c712f80eddfc84a569eac64a3e1b1b48730",
          "transcript_verified": "ご乗車は前のドアからお願いします。",
          "url": "/media/4cc65be30519edeece365838f7b71c712f80eddfc84a569eac64a3e1b1b48730"
        },
        {
          "label": "p3 前からお乗りください。",
          "path": "scenes-jp-travel-01/media-production-v1/audio/city-bus.front-door.p3.mix.mp3",
          "sha256": "81f3cb29697b0b2342e07394c8fd640bf73728548be953cc1c04f1637e01a3fc",
          "transcript_verified": "前からお乗りください。",
          "url": "/media/81f3cb29697b0b2342e07394c8fd640bf73728548be953cc1c04f1637e01a3fc"
        },
        {
          "label": "response 前からですね。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.front-door.response.mp3",
          "sha256": "cbaf512ba5683bba1d9369b8d0e6751d343c4283e9c9c22baabd757e7cba6dcc",
          "transcript_verified": "前からですね。",
          "url": "/media/cbaf512ba5683bba1d9369b8d0e6751d343c4283e9c9c22baabd757e7cba6dcc"
        }
      ],
      "review_text": {
        "atlas": {
          "candidates": [
            {
              "chinese": "公車",
              "headword": "バス",
              "id": "bus",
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
              "en": "Board at the front door",
              "zh-Hans": "从前门上车",
              "zh-Hant": "從前門上車"
            }
          },
          {
            "id": "b",
            "text": {
              "en": "Board at the rear door",
              "zh-Hans": "从后门上车",
              "zh-Hant": "從後門上車"
            }
          },
          {
            "id": "c",
            "text": {
              "en": "Get off at the front door",
              "zh-Hans": "从前门下车",
              "zh-Hant": "從前門下車"
            }
          }
        ],
        "correct_choice_id_internal": "a",
        "feedback": {
          "en": "This example boards at the front and pays first; procedures vary.",
          "zh-Hans": "本例前门上车先付；实际因线路而异。",
          "zh-Hant": "本例前門上車先付；實際依路線而異。"
        },
        "followup_action": {
          "en": "Board through the front door.",
          "zh-Hans": "从前门上车。",
          "zh-Hant": "從前門上車。"
        },
        "id": "city-bus.front-door",
        "learner_context": {
          "en": "This bus collects the fare on boarding; you are at the stop and ask which door to use.",
          "zh-Hans": "这趟巴士采用上车时付费；你在站牌边，询问要从哪个门上车。",
          "zh-Hant": "這趟巴士採上車時付費；你在站牌邊，詢問要從哪個門上車。"
        },
        "learner_prompt": {
          "en": "Listen and choose the meaning.",
          "zh-Hans": "听对方说话，选出意思。",
          "zh-Hant": "聽對方說話，選出意思。"
        },
        "phrasings": [
          {
            "audio_id": "city-bus.front-door.p1.mp3",
            "audio_status": "未製作",
            "id": "city-bus.front-door.p1",
            "role": "first",
            "speaker": "司機",
            "speed": "normal",
            "text": "前のドアからお乗りください。",
            "voice_locale": "ja-JP"
          },
          {
            "audio_id": "city-bus.front-door.p2.mp3",
            "audio_status": "未製作",
            "id": "city-bus.front-door.p2",
            "role": "review",
            "speaker": "司機",
            "speed": "normal",
            "text": "ご乗車は前のドアからお願いします。",
            "voice_locale": "ja-JP"
          },
          {
            "audio_id": "city-bus.front-door.p3.mp3",
            "audio_status": "未製作",
            "id": "city-bus.front-door.p3",
            "role": "review",
            "speaker": "司機",
            "speed": "fast_and_ambience_pending",
            "text": "前からお乗りください。",
            "voice_locale": "ja-JP"
          }
        ],
        "response": "前からですね。",
        "response_audio": {
          "id": "city-bus.front-door.response.mp3",
          "status": "未製作"
        },
        "response_translations": {
          "en": "From the front, right?",
          "zh-Hans": "从前面上车，对吧。",
          "zh-Hant": "從前面上車，對吧。"
        },
        "short_id": "front-door",
        "speaker": "司機",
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
      "source_version": "aa302fbc4ff1cf4ff5649512020a472b89c5013174ccd2e5f414d07f953ac8e0",
      "version_sha256": "6fb447fd539c72a212f8082333776be435a332193665f44d01fbe7a7c6100db0"
    },
    "data_sha256": "c7035bfd67924a59aa40bf6d6807d4094ca52fe110b9a60ef195f4454cc36e24",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "95344803cd9c1dd01d0c5cf1603838390a05373c41a56b8975ac773fa7e35b14",
      "reader.png": "b9803fef2cd2d4da5ee4f2c69057f9ca7d8cbc81b18069d3d49c1e3e0934d517",
      "interior.png": "e4c1d4289c190d2d06dff0ba3e1e359d93da6c63c39b31aad130e3a2c781befe",
      "index.html": "b99512baafa59f36d37c5dce183f1dc878c5204d43814e7556d7d77795f28bb0",
      "app.js": "60dc32c400564e1dee5a57a6575d98554e166b697d878ccd1f9f2de444265a59",
      "data.json": "c7035bfd67924a59aa40bf6d6807d4094ca52fe110b9a60ef195f4454cc36e24"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-city-bus-realistic-v1-review.json",
      "review_sha256": "15e08a459d30d518100f6cd2f5f6c3bcae4377fe8cca14b13e1915462f651457",
      "manifest": "docs/content/scenes-three-audiences/jp-city-bus-realistic-2026-12-04/manifest.json",
      "manifest_sha256": "d09e2bb4e6410ee6b51e5002602d54c91e096abc7431ab3f0198e9933211dfe5",
      "question_id": "city-bus.numbered-ticket",
      "version_sha256": "1561a7820f870294f0a77fa40de12081d33a3dcfe954a0029c12e1179d368918",
      "source_version": "8e2fa191bed0501c57ce38f1e3d97b6ed2369ad2a0023fe01f1e056be1da7e93",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "city-bus.numbered-ticket",
      "batch": "scenes-jp-travel-01",
      "context": {
        "en": "You are preparing to board this pay-on-exit bus after its first stop and will pay cash, without an IC card.",
        "zh-Hans": "你准备乘坐这趟后付现金巴士，从非始发站上车，不使用 IC 卡。",
        "zh-Hant": "你準備搭乘這趟後付現金巴士，從非起站上車，不使用 IC 卡。"
      },
      "audio": [
        {
          "label": "p1 整理券をお取りください。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.numbered-ticket.p1.mp3",
          "sha256": "708aa6844939858faac41fc21338a9feaaef8fcd3e228535fcc9798065007cd9",
          "transcript_verified": "整理券をお取りください。",
          "url": "/media/708aa6844939858faac41fc21338a9feaaef8fcd3e228535fcc9798065007cd9"
        },
        {
          "label": "p2 ご乗車の際に中ドアで整理券をお取りください。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.numbered-ticket.p2.mp3",
          "sha256": "c41f20bfd258f140814b1493854bb4eedf662387e613504e8e7027a6abcd4498",
          "transcript_verified": "ご乗車の際に中ドアで整理券をお取りください。",
          "url": "/media/c41f20bfd258f140814b1493854bb4eedf662387e613504e8e7027a6abcd4498"
        },
        {
          "label": "p3 現金のお客様は整理券をお願いします。",
          "path": "scenes-jp-travel-01/media-production-v1/audio/city-bus.numbered-ticket.p3.mix.mp3",
          "sha256": "ff137bebf2dcc6e138ea083c824420e59b0a3878a4e2bb3589109d7f2d8d0c00",
          "transcript_verified": "現金のお客様は整理券をお願いします。",
          "url": "/media/ff137bebf2dcc6e138ea083c824420e59b0a3878a4e2bb3589109d7f2d8d0c00"
        },
        {
          "label": "response 整理券を取ります。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.numbered-ticket.response.mp3",
          "sha256": "787295283a8bcf0e2deabc141605e9c316698e0b38edfcb297f8a9a40ef0aebe",
          "transcript_verified": "整理券を取ります。",
          "url": "/media/787295283a8bcf0e2deabc141605e9c316698e0b38edfcb297f8a9a40ef0aebe"
        }
      ],
      "review_text": {
        "三種問法": [
          "整理券をお取りください。",
          "ご乗車の際に中ドアで整理券をお取りください。",
          "現金のお客様は整理券をお願いします。"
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
                "en": "The cash passenger takes a numbered ticket",
                "zh-Hans": "现金乘客取整理券",
                "zh-Hant": "現金乘客取整理券"
              }
            },
            {
              "id": "b",
              "text": {
                "en": "Pay the fare immediately",
                "zh-Hans": "直接投入车资",
                "zh-Hant": "直接投入車資"
              }
            },
            {
              "id": "c",
              "text": {
                "en": "Take the stop-request button",
                "zh-Hans": "取下车按钮",
                "zh-Hant": "取下車按鈕"
              }
            }
          ],
          "correct_choice_id_internal": "a",
          "feedback": {
            "en": "In this example cash passengers take a ticket; IC procedures vary.",
            "zh-Hans": "本例现金乘客取整理券；IC 卡处理因车型而异。",
            "zh-Hant": "本例現金乘客取整理券；IC 卡處理依車種不同。"
          },
          "followup_action": {
            "en": "Take a numbered ticket from the middle-door machine when boarding.",
            "zh-Hans": "上车时从中门设备取整理券。",
            "zh-Hant": "上車時從中門設備取整理券。"
          },
          "id": "city-bus.numbered-ticket",
          "learner_context": {
            "en": "Separate Tama-style rear-boarding, pay-on-exit example: a cash passenger boards after the first stop, without an IC card.",
            "zh-Hans": "另一趟多摩型后门后付示意：现金乘客从非始发站上车，未用 IC 卡。",
            "zh-Hant": "另一趟多摩型後門後付示意：現金乘客從非起站上車，未用 IC 卡。"
          },
          "learner_prompt": {
            "en": "Listen and choose the meaning.",
            "zh-Hans": "听对方说话，选出意思。",
            "zh-Hant": "聽對方說話，選出意思。"
          },
          "phrasings": [
            {
              "audio_id": "city-bus.numbered-ticket.p1.mp3",
              "audio_status": "未製作",
              "id": "city-bus.numbered-ticket.p1",
              "role": "first",
              "speaker": "司機",
              "speed": "normal",
              "text": "整理券をお取りください。",
              "voice_locale": "ja-JP"
            },
            {
              "audio_id": "city-bus.numbered-ticket.p2.mp3",
              "audio_status": "未製作",
              "id": "city-bus.numbered-ticket.p2",
              "role": "review",
              "speaker": "司機",
              "speed": "normal",
              "text": "ご乗車の際に中ドアで整理券をお取りください。",
              "voice_locale": "ja-JP"
            },
            {
              "audio_id": "city-bus.numbered-ticket.p3.mp3",
              "audio_status": "未製作",
              "id": "city-bus.numbered-ticket.p3",
              "role": "review",
              "speaker": "司機",
              "speed": "fast_and_ambience_pending",
              "text": "現金のお客様は整理券をお願いします。",
              "voice_locale": "ja-JP"
            }
          ],
          "response": "整理券を取ります。",
          "response_audio": {
            "id": "city-bus.numbered-ticket.response.mp3",
            "status": "未製作"
          },
          "response_translations": {
            "en": "I will take a numbered ticket.",
            "zh-Hans": "我拿整理券。",
            "zh-Hant": "我拿整理券。"
          },
          "short_id": "numbered-ticket",
          "speaker": "司機",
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
            "action": "Take a numbered ticket from the middle-door machine when boarding.",
            "after_example": "In this example, take a numbered ticket on boarding.",
            "before": "You are preparing to board this pay-on-exit bus after its first stop and will pay cash, without an IC card.",
            "correct_feedback": "In this example cash passengers take a ticket; IC procedures vary.",
            "original_context": "Separate Tama-style rear-boarding, pay-on-exit example: a cash passenger boards after the first stop, without an IC card.",
            "response": "整理券を取ります。",
            "response_translation": "I will take a numbered ticket."
          },
          "zh-Hans": {
            "action": "上车时从中门设备取整理券。",
            "after_example": "本例上车时取整理券。",
            "before": "你准备乘坐这趟后付现金巴士，从非始发站上车，不使用 IC 卡。",
            "correct_feedback": "本例现金乘客取整理券；IC 卡处理因车型而异。",
            "original_context": "另一趟多摩型后门后付示意：现金乘客从非始发站上车，未用 IC 卡。",
            "response": "整理券を取ります。",
            "response_translation": "我拿整理券。"
          },
          "zh-Hant": {
            "action": "上車時從中門設備取整理券。",
            "after_example": "本例上車時取整理券。",
            "before": "你準備搭乘這趟後付現金巴士，從非起站上車，不使用 IC 卡。",
            "correct_feedback": "本例現金乘客取整理券；IC 卡處理依車種不同。",
            "original_context": "另一趟多摩型後門後付示意：現金乘客從非起站上車，未用 IC 卡。",
            "response": "整理券を取ります。",
            "response_translation": "我拿整理券。"
          }
        },
        "解說": {
          "en": "In this example cash passengers take a ticket; IC procedures vary.",
          "zh-Hans": "本例现金乘客取整理券；IC 卡处理因车型而异。",
          "zh-Hant": "本例現金乘客取整理券；IC 卡處理依車種不同。"
        },
        "選項": [
          "現金乘客取整理券 / 現金乘客取路線圖 / 現金乘客取時刻表",
          "现金乘客取整理券 / 现金乘客取路线图 / 现金乘客取时刻表",
          "The cash passenger takes a numbered ticket / The cash passenger takes a route map / The cash passenger takes a timetable"
        ]
      },
      "warning": null,
      "source_version": "8e2fa191bed0501c57ce38f1e3d97b6ed2369ad2a0023fe01f1e056be1da7e93",
      "version_sha256": "1561a7820f870294f0a77fa40de12081d33a3dcfe954a0029c12e1179d368918"
    },
    "data_sha256": "c7035bfd67924a59aa40bf6d6807d4094ca52fe110b9a60ef195f4454cc36e24",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "95344803cd9c1dd01d0c5cf1603838390a05373c41a56b8975ac773fa7e35b14",
      "reader.png": "b9803fef2cd2d4da5ee4f2c69057f9ca7d8cbc81b18069d3d49c1e3e0934d517",
      "interior.png": "e4c1d4289c190d2d06dff0ba3e1e359d93da6c63c39b31aad130e3a2c781befe",
      "index.html": "b99512baafa59f36d37c5dce183f1dc878c5204d43814e7556d7d77795f28bb0",
      "app.js": "60dc32c400564e1dee5a57a6575d98554e166b697d878ccd1f9f2de444265a59",
      "data.json": "c7035bfd67924a59aa40bf6d6807d4094ca52fe110b9a60ef195f4454cc36e24"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-city-bus-realistic-v1-review.json",
      "review_sha256": "15e08a459d30d518100f6cd2f5f6c3bcae4377fe8cca14b13e1915462f651457",
      "manifest": "docs/content/scenes-three-audiences/jp-city-bus-realistic-2026-12-04/manifest.json",
      "manifest_sha256": "d09e2bb4e6410ee6b51e5002602d54c91e096abc7431ab3f0198e9933211dfe5",
      "question_id": "city-bus.ic-reader",
      "version_sha256": "83d417a69b4b949a7d296889a036a10947fec03e6c36107e80facfe639c03d74",
      "source_version": "7aaaef757b82b36422c45f820b52252c40ebe2eca3b3ad02481608a92c48e755",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "city-bus.ic-reader",
      "batch": "scenes-jp-travel-01",
      "context": {
        "en": "Another passenger boards a Tama-style pay-on-exit bus through the middle door with an IC card.",
        "zh-Hans": "另一位乘客搭多摩型后付巴士，由中门上车并持 IC 卡。",
        "zh-Hant": "另一位乘客搭多摩型後付巴士，由中門上車並持 IC 卡。"
      },
      "audio": [
        {
          "label": "p1 ICカードは、こちらの読み取り機にタッチしてください。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.ic-reader.p1.mp3",
          "sha256": "47a41bb989b16525e69359d846b1cf1d9e55fa4f05bdbf069bd0b143519bfdc3",
          "transcript_verified": "ICカードは、こちらの読み取り機にタッチしてください。",
          "url": "/media/47a41bb989b16525e69359d846b1cf1d9e55fa4f05bdbf069bd0b143519bfdc3"
        },
        {
          "label": "p2 カードはこちらの読み取り機にタッチしてください。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.ic-reader.p2.mp3",
          "sha256": "03aa0036ee4816d9f6a21a2112f093b378f3f9705ac4ba7293e4f39b45d2eb50",
          "transcript_verified": "カードはこちらの読み取り機にタッチしてください。",
          "url": "/media/03aa0036ee4816d9f6a21a2112f093b378f3f9705ac4ba7293e4f39b45d2eb50"
        },
        {
          "label": "p3 ICカードはこちらにタッチをお願いします。",
          "path": "scenes-jp-travel-01/media-production-v1/audio/city-bus.ic-reader.p3.mix.mp3",
          "sha256": "ae7fd90c4ed1b5958f0c04d93a29f04f0207c258bb50d37a247164c9e0c6effe",
          "transcript_verified": "ICカードはこちらにタッチをお願いします。",
          "url": "/media/ae7fd90c4ed1b5958f0c04d93a29f04f0207c258bb50d37a247164c9e0c6effe"
        },
        {
          "label": "response こちらですね。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.ic-reader.response.mp3",
          "sha256": "0a0957afa81cfdab7dd78a14d48fafdc5d61bef4f93e76e1a0622b236f29090b",
          "transcript_verified": "こちらですね。",
          "url": "/media/0a0957afa81cfdab7dd78a14d48fafdc5d61bef4f93e76e1a0622b236f29090b"
        }
      ],
      "review_text": {
        "三種問法": [
          "ICカードは、こちらの読み取り機にタッチしてください。",
          "カードはこちらの読み取り機にタッチしてください。",
          "ICカードはこちらにタッチをお願いします。"
        ],
        "原題資料": {
          "atlas": {
            "candidates": [
              {
                "chinese": "交通IC卡",
                "headword": "交通系ICカード",
                "id": "transit-ic-card",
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
                "en": "Tap the boarding reader",
                "zh-Hans": "在上车处读卡器感应",
                "zh-Hant": "在上車處讀卡機感應"
              }
            },
            {
              "id": "b",
              "text": {
                "en": "Hand the card to the driver",
                "zh-Hans": "把卡交给司机保管",
                "zh-Hant": "把卡交給司機保管"
              }
            },
            {
              "id": "c",
              "text": {
                "en": "Tap only at the station counter",
                "zh-Hans": "只在车站窗口感应",
                "zh-Hant": "只在車站窗口感應"
              }
            }
          ],
          "correct_choice_id_internal": "a",
          "feedback": {
            "en": "In this pay-on-exit IC example, tap on boarding and on exit; no numbered ticket is needed.",
            "zh-Hans": "此后付 IC 示例上下车均感应；无需取整理券。",
            "zh-Hant": "此後付 IC 示例上車與下車皆感應；無需取整理券。"
          },
          "followup_action": {
            "en": "Tap the indicated reader when boarding.",
            "zh-Hans": "将 IC 卡感应上车处所指的读卡器。",
            "zh-Hant": "將 IC 卡感應上車處所指的讀卡機。"
          },
          "id": "city-bus.ic-reader",
          "learner_context": {
            "en": "A separate passenger boards a Tama-style pay-on-exit bus through the middle door and uses an IC card.",
            "zh-Hans": "另一位乘客搭多摩型后付巴士，以 IC 卡付款；从中门上车，指示上车感应器位置。",
            "zh-Hant": "另一位乘客搭多摩型後付巴士，以 IC 卡付款；從中門上車，指示入站感應器位置。"
          },
          "learner_prompt": {
            "en": "Listen and choose the meaning.",
            "zh-Hans": "听对方说话，选出意思。",
            "zh-Hant": "聽對方說話，選出意思。"
          },
          "phrasings": [
            {
              "audio_id": "city-bus.ic-reader.p1.mp3",
              "audio_status": "未製作",
              "id": "city-bus.ic-reader.p1",
              "role": "first",
              "speaker": "司機",
              "speed": "normal",
              "text": "ICカードは、こちらの読み取り機にタッチしてください。",
              "voice_locale": "ja-JP"
            },
            {
              "audio_id": "city-bus.ic-reader.p2.mp3",
              "audio_status": "未製作",
              "id": "city-bus.ic-reader.p2",
              "role": "review",
              "speaker": "司機",
              "speed": "normal",
              "text": "カードはこちらの読み取り機にタッチしてください。",
              "voice_locale": "ja-JP"
            },
            {
              "audio_id": "city-bus.ic-reader.p3.mp3",
              "audio_status": "未製作",
              "id": "city-bus.ic-reader.p3",
              "role": "review",
              "speaker": "司機",
              "speed": "fast_and_ambience_pending",
              "text": "ICカードはこちらにタッチをお願いします。",
              "voice_locale": "ja-JP"
            }
          ],
          "response": "こちらですね。",
          "response_audio": {
            "id": "city-bus.ic-reader.response.mp3",
            "status": "未製作"
          },
          "response_translations": {
            "en": "Here, right?",
            "zh-Hans": "这里，对吧。",
            "zh-Hant": "這裡，對吧。"
          },
          "short_id": "ic-reader",
          "speaker": "司機",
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
            "after_example": "A separate passenger boards a Tama-style pay-on-exit bus through the middle door and uses an IC card.",
            "before": "Another passenger boards a Tama-style pay-on-exit bus through the middle door with an IC card.",
            "correct_feedback": "In this pay-on-exit IC example, tap on boarding and on exit; no numbered ticket is needed.",
            "original_context": "A separate passenger boards a Tama-style pay-on-exit bus through the middle door and uses an IC card.",
            "response": "こちらですね。",
            "response_translation": "Here, right?"
          },
          "zh-Hans": {
            "after_example": "另一位乘客搭多摩型后付巴士，以 IC 卡付款；从中门上车，指示上车感应器位置。",
            "before": "另一位乘客搭多摩型后付巴士，由中门上车并持 IC 卡。",
            "correct_feedback": "此后付 IC 示例上下车均感应；无需取整理券。",
            "original_context": "另一位乘客搭多摩型后付巴士，以 IC 卡付款；从中门上车，指示上车感应器位置。",
            "response": "こちらですね。",
            "response_translation": "这里，对吧。"
          },
          "zh-Hant": {
            "after_example": "另一位乘客搭多摩型後付巴士，以 IC 卡付款；從中門上車，指示入站感應器位置。",
            "before": "另一位乘客搭多摩型後付巴士，由中門上車並持 IC 卡。",
            "correct_feedback": "此後付 IC 示例上車與下車皆感應；無需取整理券。",
            "original_context": "另一位乘客搭多摩型後付巴士，以 IC 卡付款；從中門上車，指示入站感應器位置。",
            "response": "こちらですね。",
            "response_translation": "這裡，對吧。"
          }
        },
        "解說": {
          "en": "In this pay-on-exit IC example, tap on boarding and on exit; no numbered ticket is needed.",
          "zh-Hans": "此后付 IC 示例上下车均感应；无需取整理券。",
          "zh-Hant": "此後付 IC 示例上車與下車皆感應；無需取整理券。"
        },
        "選項": [
          "在上車處讀卡機感應 / 在上車處讀卡機領取新的 IC 卡 / 把 IC 卡交給司機保管",
          "在上车处读卡机感应 / 在上车处读卡机领取新的 IC 卡 / 把 IC 卡交给司机保管",
          "Tap the boarding reader / Collect a new IC card at the boarding reader / Hand your IC card to the driver for safekeeping"
        ]
      },
      "warning": null,
      "source_version": "7aaaef757b82b36422c45f820b52252c40ebe2eca3b3ad02481608a92c48e755",
      "version_sha256": "83d417a69b4b949a7d296889a036a10947fec03e6c36107e80facfe639c03d74"
    },
    "data_sha256": "c7035bfd67924a59aa40bf6d6807d4094ca52fe110b9a60ef195f4454cc36e24",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "95344803cd9c1dd01d0c5cf1603838390a05373c41a56b8975ac773fa7e35b14",
      "reader.png": "b9803fef2cd2d4da5ee4f2c69057f9ca7d8cbc81b18069d3d49c1e3e0934d517",
      "interior.png": "e4c1d4289c190d2d06dff0ba3e1e359d93da6c63c39b31aad130e3a2c781befe",
      "index.html": "b99512baafa59f36d37c5dce183f1dc878c5204d43814e7556d7d77795f28bb0",
      "app.js": "60dc32c400564e1dee5a57a6575d98554e166b697d878ccd1f9f2de444265a59",
      "data.json": "c7035bfd67924a59aa40bf6d6807d4094ca52fe110b9a60ef195f4454cc36e24"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-city-bus-realistic-v1-review.json",
      "review_sha256": "15e08a459d30d518100f6cd2f5f6c3bcae4377fe8cca14b13e1915462f651457",
      "manifest": "docs/content/scenes-three-audiences/jp-city-bus-realistic-2026-12-04/manifest.json",
      "manifest_sha256": "d09e2bb4e6410ee6b51e5002602d54c91e096abc7431ab3f0198e9933211dfe5",
      "question_id": "city-bus.next-stop",
      "version_sha256": "cf2340a50640278f9efafa457a5a65b34682d38b673b336b75472a27c3909ecd",
      "source_version": "713d41159678a7103d0e65ea5a95adfd50020a40b088dd7b01cb222d456a844a",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "city-bus.next-stop",
      "batch": "scenes-jp-travel-01",
      "context": {
        "en": "You want to get off at fictional Sakura Park and listen for the next stop.",
        "zh-Hans": "车上听下一站，想在「桜公園」下车；站名为虚构。",
        "zh-Hant": "車上聽下一站，想在「桜公園」下車；站名為虛構。"
      },
      "audio": [
        {
          "label": "p1 次は、桜公園です。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.next-stop.p1.mp3",
          "sha256": "fc56f9f3187cab5bbe60ad5da08041b9645afb3c4521f26a384517bdbb62d3fe",
          "transcript_verified": "次は、桜公園です。",
          "url": "/media/fc56f9f3187cab5bbe60ad5da08041b9645afb3c4521f26a384517bdbb62d3fe"
        },
        {
          "label": "p2 次の停留所は桜公園です。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.next-stop.p2.mp3",
          "sha256": "dc999a3334f9a57e865edd322acafe2d2671a0234c82fbff88f70713a88324a1",
          "transcript_verified": "次の停留所は桜公園です。",
          "url": "/media/dc999a3334f9a57e865edd322acafe2d2671a0234c82fbff88f70713a88324a1"
        },
        {
          "label": "p3 次は桜公園、まもなく到着します。",
          "path": "scenes-jp-travel-01/media-production-v1/audio/city-bus.next-stop.p3.mix.mp3",
          "sha256": "464ed21519aa26952fc321dba76baccacccd2abc9d5b2e2ca1d9cf7663c8f13f",
          "transcript_verified": "次は桜公園、まもなく到着します。",
          "url": "/media/464ed21519aa26952fc321dba76baccacccd2abc9d5b2e2ca1d9cf7663c8f13f"
        },
        {
          "label": "response 次は桜公園ですね。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.next-stop.response.mp3",
          "sha256": "a689e1c2c57b27af807852a9557cef9779f12f10349762bf198b030cf8fcfbf0",
          "transcript_verified": "次は桜公園ですね。",
          "url": "/media/a689e1c2c57b27af807852a9557cef9779f12f10349762bf198b030cf8fcfbf0"
        }
      ],
      "review_text": {
        "三種問法": [
          "次は、桜公園です。",
          "次の停留所は桜公園です。",
          "次は桜公園、まもなく到着します。"
        ],
        "原題資料": {
          "atlas": {
            "candidates": [
              {
                "chinese": "公車站",
                "headword": "バス停",
                "id": "bus-stop",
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
                "en": "The next stop is Sakura Park",
                "zh-Hans": "下一站是桜公園",
                "zh-Hant": "下一站是桜公園"
              }
            },
            {
              "id": "b",
              "text": {
                "en": "The next stop is Chuo Station",
                "zh-Hans": "下一站是中央駅",
                "zh-Hant": "下一站是中央駅"
              }
            },
            {
              "id": "c",
              "text": {
                "en": "The bus will not stop at Sakura Park",
                "zh-Hans": "桜公園不停靠",
                "zh-Hant": "桜公園不停靠"
              }
            }
          ],
          "correct_choice_id_internal": "a",
          "feedback": {
            "en": "次は introduces the next stop.",
            "zh-Hans": "次は表示下一站。",
            "zh-Hant": "次は表示下一站。"
          },
          "followup_action": null,
          "id": "city-bus.next-stop",
          "learner_context": {
            "en": "You want to get off at fictional Sakura Park and listen for the next stop.",
            "zh-Hans": "车上听下一站，想在「桜公園」下车；站名为虚构。",
            "zh-Hant": "車上聽下一站，想在「桜公園」下車；站名為虛構。"
          },
          "learner_prompt": {
            "en": "Listen and choose the meaning.",
            "zh-Hans": "听对方说话，选出意思。",
            "zh-Hant": "聽對方說話，選出意思。"
          },
          "phrasings": [
            {
              "audio_id": "city-bus.next-stop.p1.mp3",
              "audio_status": "未製作",
              "id": "city-bus.next-stop.p1",
              "role": "first",
              "speaker": "車內廣播",
              "speed": "normal",
              "text": "次は、桜公園です。",
              "voice_locale": "ja-JP"
            },
            {
              "audio_id": "city-bus.next-stop.p2.mp3",
              "audio_status": "未製作",
              "id": "city-bus.next-stop.p2",
              "role": "review",
              "speaker": "車內廣播",
              "speed": "normal",
              "text": "次の停留所は桜公園です。",
              "voice_locale": "ja-JP"
            },
            {
              "audio_id": "city-bus.next-stop.p3.mp3",
              "audio_status": "未製作",
              "id": "city-bus.next-stop.p3",
              "role": "review",
              "speaker": "車內廣播",
              "speed": "fast_and_ambience_pending",
              "text": "次は桜公園、まもなく到着します。",
              "voice_locale": "ja-JP"
            }
          ],
          "response": "次は桜公園ですね。",
          "response_audio": {
            "id": "city-bus.next-stop.response.mp3",
            "status": "未製作"
          },
          "response_translations": {
            "en": "Sakura Park is next, right?",
            "zh-Hans": "下一站是桜公園，对吧。",
            "zh-Hant": "下一站是桜公園，對吧。"
          },
          "short_id": "next-stop",
          "speaker": "車內廣播",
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
            "after_example": "You want to get off at fictional Sakura Park and listen for the next stop.",
            "before": "You want to get off at fictional Sakura Park and listen for the next stop.",
            "correct_feedback": "次は introduces the next stop.",
            "original_context": "You want to get off at fictional Sakura Park and listen for the next stop.",
            "response": "次は桜公園ですね。",
            "response_translation": "Sakura Park is next, right?"
          },
          "zh-Hans": {
            "after_example": "车上听下一站，想在「桜公園」下车；站名为虚构。",
            "before": "车上听下一站，想在「桜公園」下车；站名为虚构。",
            "correct_feedback": "次は表示下一站。",
            "original_context": "车上听下一站，想在「桜公園」下车；站名为虚构。",
            "response": "次は桜公園ですね。",
            "response_translation": "下一站是桜公園，对吧。"
          },
          "zh-Hant": {
            "after_example": "車上聽下一站，想在「桜公園」下車；站名為虛構。",
            "before": "車上聽下一站，想在「桜公園」下車；站名為虛構。",
            "correct_feedback": "次は表示下一站。",
            "original_context": "車上聽下一站，想在「桜公園」下車；站名為虛構。",
            "response": "次は桜公園ですね。",
            "response_translation": "下一站是桜公園，對吧。"
          }
        },
        "解說": {
          "en": "次は introduces the next stop.",
          "zh-Hans": "次は表示下一站。",
          "zh-Hant": "次は表示下一站。"
        },
        "選項": [
          "下一站是桜公園 / 下一站是中央駅 / 桜公園不停靠",
          "下一站是桜公園 / 下一站是中央駅 / 桜公園不停靠",
          "The next stop is Sakura Park / The next stop is Chuo Station / The bus will not stop at Sakura Park"
        ]
      },
      "warning": null,
      "source_version": "713d41159678a7103d0e65ea5a95adfd50020a40b088dd7b01cb222d456a844a",
      "version_sha256": "cf2340a50640278f9efafa457a5a65b34682d38b673b336b75472a27c3909ecd"
    },
    "data_sha256": "c7035bfd67924a59aa40bf6d6807d4094ca52fe110b9a60ef195f4454cc36e24",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "95344803cd9c1dd01d0c5cf1603838390a05373c41a56b8975ac773fa7e35b14",
      "reader.png": "b9803fef2cd2d4da5ee4f2c69057f9ca7d8cbc81b18069d3d49c1e3e0934d517",
      "interior.png": "e4c1d4289c190d2d06dff0ba3e1e359d93da6c63c39b31aad130e3a2c781befe",
      "index.html": "b99512baafa59f36d37c5dce183f1dc878c5204d43814e7556d7d77795f28bb0",
      "app.js": "60dc32c400564e1dee5a57a6575d98554e166b697d878ccd1f9f2de444265a59",
      "data.json": "c7035bfd67924a59aa40bf6d6807d4094ca52fe110b9a60ef195f4454cc36e24"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-city-bus-realistic-v1-review.json",
      "review_sha256": "15e08a459d30d518100f6cd2f5f6c3bcae4377fe8cca14b13e1915462f651457",
      "manifest": "docs/content/scenes-three-audiences/jp-city-bus-realistic-2026-12-04/manifest.json",
      "manifest_sha256": "d09e2bb4e6410ee6b51e5002602d54c91e096abc7431ab3f0198e9933211dfe5",
      "question_id": "city-bus.stop-button",
      "version_sha256": "d13c7214477043574d5100678f547760941490aba10dae4b7316b0eeac701752",
      "source_version": "80f63e3f3b1358e2aa42330f4356a938a8b1a4a0d1f332e9954a8f2cd47ca580",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "city-bus.stop-button",
      "batch": "scenes-jp-travel-01",
      "context": {
        "en": "Your stop has been announced; you want the bus to stop there.",
        "zh-Hans": "目的地已被广播；准备请求在下一站下车。",
        "zh-Hant": "目的地已被廣播；準備要求在下一站下車。"
      },
      "audio": [
        {
          "label": "p1 お降りの方は降車ボタンを押してください。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.stop-button.p1.mp3",
          "sha256": "0643040f2f6cbbd3e340cd875d3eb0c8ac9a4c1659267aaaa825dfbceed57d26",
          "transcript_verified": "お降りの方は降車ボタンを押してください。",
          "url": "/media/0643040f2f6cbbd3e340cd875d3eb0c8ac9a4c1659267aaaa825dfbceed57d26"
        },
        {
          "label": "p2 次で降りる方はボタンを押してください。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.stop-button.p2.mp3",
          "sha256": "6eebfbec1049c4c1cca54cb443879bde1ef54147accc41496213f82249c5f5a7",
          "transcript_verified": "次で降りる方はボタンを押してください。",
          "url": "/media/6eebfbec1049c4c1cca54cb443879bde1ef54147accc41496213f82249c5f5a7"
        },
        {
          "label": "p3 降車される方はボタンでお知らせください。",
          "path": "scenes-jp-travel-01/media-production-v1/audio/city-bus.stop-button.p3.mix.mp3",
          "sha256": "daa340ddac50853c1ac3ee1ec08b3fee0f87ace1d9d209abf14cfcced5144719",
          "transcript_verified": "降車される方はボタンでお知らせください。",
          "url": "/media/daa340ddac50853c1ac3ee1ec08b3fee0f87ace1d9d209abf14cfcced5144719"
        }
      ],
      "review_text": {
        "三種問法": [
          "お降りの方は降車ボタンを押してください。",
          "次で降りる方はボタンを押してください。",
          "降車される方はボタンでお知らせください。"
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
                "en": "Press the stop-request button",
                "zh-Hans": "按下车按钮",
                "zh-Hant": "按下車按鈕"
              }
            },
            {
              "id": "b",
              "text": {
                "en": "Press the emergency door control",
                "zh-Hans": "按车门紧急开关",
                "zh-Hant": "按車門緊急開關"
              }
            },
            {
              "id": "c",
              "text": {
                "en": "Open the door yourself without pressing a button",
                "zh-Hans": "不按按钮直接打开车门",
                "zh-Hant": "不按鈕直接打開車門"
              }
            }
          ],
          "correct_choice_id_internal": "a",
          "feedback": {
            "en": "The button tells the driver you want to get off at the next stop.",
            "zh-Hans": "按钮用于通知司机在下一站下车。",
            "zh-Hant": "按鈕是通知司機在下一站下車。"
          },
          "followup_action": {
            "en": "Press the stop-request button.",
            "zh-Hans": "按下车按钮。",
            "zh-Hant": "按下車按鈕。"
          },
          "id": "city-bus.stop-button",
          "learner_context": {
            "en": "Your stop has been announced; you want the bus to stop there.",
            "zh-Hans": "目的地已被广播；准备请求在下一站下车。",
            "zh-Hant": "目的地已被廣播；準備要求在下一站下車。"
          },
          "learner_prompt": {
            "en": "Listen and choose the meaning.",
            "zh-Hans": "听对方说话，选出意思。",
            "zh-Hant": "聽對方說話，選出意思。"
          },
          "phrasings": [
            {
              "audio_id": "city-bus.stop-button.p1.mp3",
              "audio_status": "未製作",
              "id": "city-bus.stop-button.p1",
              "role": "first",
              "speaker": "車內廣播",
              "speed": "normal",
              "text": "お降りの方は降車ボタンを押してください。",
              "voice_locale": "ja-JP"
            },
            {
              "audio_id": "city-bus.stop-button.p2.mp3",
              "audio_status": "未製作",
              "id": "city-bus.stop-button.p2",
              "role": "review",
              "speaker": "車內廣播",
              "speed": "normal",
              "text": "次で降りる方はボタンを押してください。",
              "voice_locale": "ja-JP"
            },
            {
              "audio_id": "city-bus.stop-button.p3.mp3",
              "audio_status": "未製作",
              "id": "city-bus.stop-button.p3",
              "role": "review",
              "speaker": "車內廣播",
              "speed": "fast_and_ambience_pending",
              "text": "降車される方はボタンでお知らせください。",
              "voice_locale": "ja-JP"
            }
          ],
          "response": null,
          "response_audio": {
            "id": null,
            "status": "動作回應，無口語音檔"
          },
          "response_translations": null,
          "short_id": "stop-button",
          "speaker": "車內廣播",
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
            "action": "Press the stop-request button.",
            "after_example": "Press the stop-request button to notify the driver.",
            "before": "Your stop has been announced; you want the bus to stop there.",
            "correct_feedback": "The button tells the driver you want to get off at the next stop.",
            "original_context": "Your stop has been announced; you want the bus to stop there.",
            "response": null,
            "response_translation": ""
          },
          "zh-Hans": {
            "action": "按下车按钮。",
            "after_example": "按下车按钮通知司机。",
            "before": "目的地已被广播；准备请求在下一站下车。",
            "correct_feedback": "按钮用于通知司机在下一站下车。",
            "original_context": "目的地已被广播；准备请求在下一站下车。",
            "response": null,
            "response_translation": ""
          },
          "zh-Hant": {
            "action": "按下車按鈕。",
            "after_example": "按下車按鈕通知司機。",
            "before": "目的地已被廣播；準備要求在下一站下車。",
            "correct_feedback": "按鈕是通知司機在下一站下車。",
            "original_context": "目的地已被廣播；準備要求在下一站下車。",
            "response": null,
            "response_translation": ""
          }
        },
        "解說": {
          "en": "The button tells the driver you want to get off at the next stop.",
          "zh-Hans": "按钮用于通知司机在下一站下车。",
          "zh-Hant": "按鈕是通知司機在下一站下車。"
        },
        "選項": [
          "按下車按鈕通知司機 / 不按按鈕，用口頭通知司機 / 不按按鈕，向司機出示整理券",
          "按下车按钮通知司机 / 不按按钮，用口头通知司机 / 不按按钮，向司机出示整理券",
          "Press the stop-request button to notify the driver / Notify the driver verbally without pressing the button / Show the driver a numbered ticket without pressing the button"
        ]
      },
      "warning": null,
      "source_version": "80f63e3f3b1358e2aa42330f4356a938a8b1a4a0d1f332e9954a8f2cd47ca580",
      "version_sha256": "d13c7214477043574d5100678f547760941490aba10dae4b7316b0eeac701752"
    },
    "data_sha256": "c7035bfd67924a59aa40bf6d6807d4094ca52fe110b9a60ef195f4454cc36e24",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "95344803cd9c1dd01d0c5cf1603838390a05373c41a56b8975ac773fa7e35b14",
      "reader.png": "b9803fef2cd2d4da5ee4f2c69057f9ca7d8cbc81b18069d3d49c1e3e0934d517",
      "interior.png": "e4c1d4289c190d2d06dff0ba3e1e359d93da6c63c39b31aad130e3a2c781befe",
      "index.html": "b99512baafa59f36d37c5dce183f1dc878c5204d43814e7556d7d77795f28bb0",
      "app.js": "60dc32c400564e1dee5a57a6575d98554e166b697d878ccd1f9f2de444265a59",
      "data.json": "c7035bfd67924a59aa40bf6d6807d4094ca52fe110b9a60ef195f4454cc36e24"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-city-bus-realistic-v1-review.json",
      "review_sha256": "15e08a459d30d518100f6cd2f5f6c3bcae4377fe8cca14b13e1915462f651457",
      "manifest": "docs/content/scenes-three-audiences/jp-city-bus-realistic-2026-12-04/manifest.json",
      "manifest_sha256": "d09e2bb4e6410ee6b51e5002602d54c91e096abc7431ab3f0198e9933211dfe5",
      "question_id": "city-bus.change-when-stopped",
      "version_sha256": "ff9d99903170e26a298205c4723c8323ee26c7ac4bea50c6464611df7ad65309",
      "source_version": "7149dbace858e56e9943986c4384859b21b75e8eccd2a95b2036938768e9160a",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "city-bus.change-when-stopped",
      "batch": "scenes-jp-travel-01",
      "context": {
        "en": "You are on a moving pay-on-exit cash bus.",
        "zh-Hans": "你搭后付现金巴士，车正在行驶。",
        "zh-Hant": "你搭後付現金巴士，車正在行駛。"
      },
      "audio": [
        {
          "label": "p1 両替はバスが止まってからお願いします。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.change-when-stopped.p1.mp3",
          "sha256": "18209fa880cea0c7213cd91d9d08d1a2ba9278e903643f51b82b20a5bce45396",
          "transcript_verified": "両替はバスが止まってからお願いします。",
          "url": "/media/18209fa880cea0c7213cd91d9d08d1a2ba9278e903643f51b82b20a5bce45396"
        },
        {
          "label": "p2 両替は停車中にお願いします。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.change-when-stopped.p2.mp3",
          "sha256": "368fbf60a49a238f2fe3708727d55d47b0d0ba694a55bdcc38d2f0744088604d",
          "transcript_verified": "両替は停車中にお願いします。",
          "url": "/media/368fbf60a49a238f2fe3708727d55d47b0d0ba694a55bdcc38d2f0744088604d"
        },
        {
          "label": "p3 バスが停車してから両替してください。",
          "path": "scenes-jp-travel-01/media-production-v1/audio/city-bus.change-when-stopped.p3.mix.mp3",
          "sha256": "acd6b774dc63e80928f70b7f853256e3a691704537262775ed4fcd90d7aaf6f4",
          "transcript_verified": "バスが停車してから両替してください。",
          "url": "/media/acd6b774dc63e80928f70b7f853256e3a691704537262775ed4fcd90d7aaf6f4"
        },
        {
          "label": "response 止まってからですね。",
          "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.change-when-stopped.response.mp3",
          "sha256": "e0184bde7fb29b4910a4310f1dac156e77dfb0295b3ed011b168e84711bc1d98",
          "transcript_verified": "止まってからですね。",
          "url": "/media/e0184bde7fb29b4910a4310f1dac156e77dfb0295b3ed011b168e84711bc1d98"
        }
      ],
      "review_text": {
        "三種問法": [
          "両替はバスが止まってからお願いします。",
          "両替は停車中にお願いします。",
          "バスが停車してから両替してください。"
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
                "en": "Wait until the bus stops to change money",
                "zh-Hans": "等车停稳再换零钱",
                "zh-Hant": "等車停妥再換零錢"
              }
            },
            {
              "id": "b",
              "text": {
                "en": "Walk to the machine while the bus is moving",
                "zh-Hans": "行驶中立刻走去换钱",
                "zh-Hant": "行駛中立刻走去換錢"
              }
            },
            {
              "id": "c",
              "text": {
                "en": "Drop the note on the floor",
                "zh-Hans": "把纸币丢到地上",
                "zh-Hant": "把紙鈔丟到地上"
              }
            }
          ],
          "correct_choice_id_internal": "a",
          "feedback": {
            "en": "両替 means changing money; wait until the bus stops.",
            "zh-Hans": "両替是换零钱；请等停车。",
            "zh-Hant": "両替是換零錢；請等停車。"
          },
          "followup_action": {
            "en": "Wait until the bus stops before changing money.",
            "zh-Hans": "等车停稳后再换零钱。",
            "zh-Hant": "等車停妥後再換零錢。"
          },
          "id": "city-bus.change-when-stopped",
          "learner_context": {
            "en": "You are on a moving pay-on-exit cash bus and want to change money.",
            "zh-Hans": "你搭后付现金巴士，车正在行驶；想换零钱。",
            "zh-Hant": "你搭後付現金巴士，車正在行駛；想換零錢。"
          },
          "learner_prompt": {
            "en": "Listen and choose the meaning.",
            "zh-Hans": "听对方说话，选出意思。",
            "zh-Hant": "聽對方說話，選出意思。"
          },
          "phrasings": [
            {
              "audio_id": "city-bus.change-when-stopped.p1.mp3",
              "audio_status": "未製作",
              "id": "city-bus.change-when-stopped.p1",
              "role": "first",
              "speaker": "司機",
              "speed": "normal",
              "text": "両替はバスが止まってからお願いします。",
              "voice_locale": "ja-JP"
            },
            {
              "audio_id": "city-bus.change-when-stopped.p2.mp3",
              "audio_status": "未製作",
              "id": "city-bus.change-when-stopped.p2",
              "role": "review",
              "speaker": "司機",
              "speed": "normal",
              "text": "両替は停車中にお願いします。",
              "voice_locale": "ja-JP"
            },
            {
              "audio_id": "city-bus.change-when-stopped.p3.mp3",
              "audio_status": "未製作",
              "id": "city-bus.change-when-stopped.p3",
              "role": "review",
              "speaker": "司機",
              "speed": "fast_and_ambience_pending",
              "text": "バスが停車してから両替してください。",
              "voice_locale": "ja-JP"
            }
          ],
          "response": "止まってからですね。",
          "response_audio": {
            "id": "city-bus.change-when-stopped.response.mp3",
            "status": "未製作"
          },
          "response_translations": {
            "en": "After the bus stops, right?",
            "zh-Hans": "等停车后，对吧。",
            "zh-Hant": "等停車後，對吧。"
          },
          "short_id": "change-when-stopped",
          "speaker": "司機",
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
            "action": "Wait until the bus stops before changing money.",
            "after_example": "You are on a moving pay-on-exit cash bus and want to change money.",
            "before": "You are on a moving pay-on-exit cash bus.",
            "correct_feedback": "両替 means changing money; wait until the bus stops.",
            "original_context": "You are on a moving pay-on-exit cash bus and want to change money.",
            "response": "止まってからですね。",
            "response_translation": "After the bus stops, right?"
          },
          "zh-Hans": {
            "action": "等车停稳后再换零钱。",
            "after_example": "你搭后付现金巴士，车正在行驶；想换零钱。",
            "before": "你搭后付现金巴士，车正在行驶。",
            "correct_feedback": "両替是换零钱；请等停车。",
            "original_context": "你搭后付现金巴士，车正在行驶；想换零钱。",
            "response": "止まってからですね。",
            "response_translation": "等停车后，对吧。"
          },
          "zh-Hant": {
            "action": "等車停妥後再換零錢。",
            "after_example": "你搭後付現金巴士，車正在行駛；想換零錢。",
            "before": "你搭後付現金巴士，車正在行駛。",
            "correct_feedback": "両替是換零錢；請等停車。",
            "original_context": "你搭後付現金巴士，車正在行駛；想換零錢。",
            "response": "止まってからですね。",
            "response_translation": "等停車後，對吧。"
          }
        },
        "解說": {
          "en": "両替 means changing money; wait until the bus stops.",
          "zh-Hans": "両替是换零钱；请等停车。",
          "zh-Hant": "両替是換零錢；請等停車。"
        },
        "選項": [
          "等車停妥後換零錢 / 等車停妥後支付車資 / 等車停妥後出示整理券",
          "等车停稳后换零钱 / 等车停稳后支付车资 / 等车停稳后出示整理券",
          "Change money after the bus stops / Pay the fare after the bus stops / Show a numbered ticket after the bus stops"
        ]
      },
      "warning": null,
      "source_version": "7149dbace858e56e9943986c4384859b21b75e8eccd2a95b2036938768e9160a",
      "version_sha256": "ff9d99903170e26a298205c4723c8323ee26c7ac4bea50c6464611df7ad65309"
    },
    "data_sha256": "c7035bfd67924a59aa40bf6d6807d4094ca52fe110b9a60ef195f4454cc36e24",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "95344803cd9c1dd01d0c5cf1603838390a05373c41a56b8975ac773fa7e35b14",
      "reader.png": "b9803fef2cd2d4da5ee4f2c69057f9ca7d8cbc81b18069d3d49c1e3e0934d517",
      "interior.png": "e4c1d4289c190d2d06dff0ba3e1e359d93da6c63c39b31aad130e3a2c781befe",
      "index.html": "b99512baafa59f36d37c5dce183f1dc878c5204d43814e7556d7d77795f28bb0",
      "app.js": "60dc32c400564e1dee5a57a6575d98554e166b697d878ccd1f9f2de444265a59",
      "data.json": "c7035bfd67924a59aa40bf6d6807d4094ca52fe110b9a60ef195f4454cc36e24"
    }
  }
]
```

## 12/03 同版題級原始收件

逐題固定來源、版本、原始匯出及同版狀態；原件 SHA `a712c6d8bfa5a8ce15126dc15db92fc8657193b2a502d2c41eb5cf0d824101c5`、清冊 SHA `6c566afc5df7f5835ad77f1e94d08185a4f93f83109efb5a6eb2ebb0cb19332f`、8766 快照 SHA `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。可採用僅限原題級及該版，未記逐語檢視；僅舊版表示此快照未見同版收件，不代表未審或拒絕。較新收件可覆蓋此歷史狀態，不能倒退套用；引用媒體雜湊不等於新增音訊採用或可重用權利。

```json
[
  {
    "question_id": "city-bus.front-door",
    "batch": "scenes-jp-travel-01",
    "source_path": "scenes-jp-travel-01/draft-v3.json",
    "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
    "version_sha256": "aa302fbc4ff1cf4ff5649512020a472b89c5013174ccd2e5f414d07f953ac8e0",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-travel-01",
        "question_id": "city-bus.front-door",
        "version_sha256": "aa302fbc4ff1cf4ff5649512020a472b89c5013174ccd2e5f414d07f953ac8e0",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:20:30.540Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 前のドアからお乗りください。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.front-door.p1.mp3",
        "sha256": "9c64bb0c5130796329eaa3fed1d124c327701bee49345727a1d6134dddad9599",
        "actual_sha256": "9c64bb0c5130796329eaa3fed1d124c327701bee49345727a1d6134dddad9599",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 ご乗車は前のドアからお願いします。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.front-door.p2.mp3",
        "sha256": "4cc65be30519edeece365838f7b71c712f80eddfc84a569eac64a3e1b1b48730",
        "actual_sha256": "4cc65be30519edeece365838f7b71c712f80eddfc84a569eac64a3e1b1b48730",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 前からお乗りください。",
        "path": "scenes-jp-travel-01/media-production-v1/audio/city-bus.front-door.p3.mix.mp3",
        "sha256": "81f3cb29697b0b2342e07394c8fd640bf73728548be953cc1c04f1637e01a3fc",
        "actual_sha256": "81f3cb29697b0b2342e07394c8fd640bf73728548be953cc1c04f1637e01a3fc",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response 前からですね。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.front-door.response.mp3",
        "sha256": "cbaf512ba5683bba1d9369b8d0e6751d343c4283e9c9c22baabd757e7cba6dcc",
        "actual_sha256": "cbaf512ba5683bba1d9369b8d0e6751d343c4283e9c9c22baabd757e7cba6dcc",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前靜態示意",
        "path": "scenes-jp-travel-01/visual-revision-v2/visuals/bus-stop-neutral.svg",
        "sha256": "ee244fe00a0a07e146e5001710fa06ef1bc8b108b7f311b000cb6eb15f64b09d",
        "actual_sha256": "ee244fe00a0a07e146e5001710fa06ef1bc8b108b7f311b000cb6eb15f64b09d",
        "match": true
      }
    ]
  },
  {
    "question_id": "city-bus.numbered-ticket",
    "batch": "scenes-jp-travel-01",
    "source_path": "scenes-jp-travel-01/draft-v3.json",
    "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
    "version_sha256": "8e2fa191bed0501c57ce38f1e3d97b6ed2369ad2a0023fe01f1e056be1da7e93",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-travel-01",
        "question_id": "city-bus.numbered-ticket",
        "version_sha256": "8e2fa191bed0501c57ce38f1e3d97b6ed2369ad2a0023fe01f1e056be1da7e93",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T07:30:50.593Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 整理券をお取りください。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.numbered-ticket.p1.mp3",
        "sha256": "708aa6844939858faac41fc21338a9feaaef8fcd3e228535fcc9798065007cd9",
        "actual_sha256": "708aa6844939858faac41fc21338a9feaaef8fcd3e228535fcc9798065007cd9",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 ご乗車の際に中ドアで整理券をお取りください。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.numbered-ticket.p2.mp3",
        "sha256": "c41f20bfd258f140814b1493854bb4eedf662387e613504e8e7027a6abcd4498",
        "actual_sha256": "c41f20bfd258f140814b1493854bb4eedf662387e613504e8e7027a6abcd4498",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 現金のお客様は整理券をお願いします。",
        "path": "scenes-jp-travel-01/media-production-v1/audio/city-bus.numbered-ticket.p3.mix.mp3",
        "sha256": "ff137bebf2dcc6e138ea083c824420e59b0a3878a4e2bb3589109d7f2d8d0c00",
        "actual_sha256": "ff137bebf2dcc6e138ea083c824420e59b0a3878a4e2bb3589109d7f2d8d0c00",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response 整理券を取ります。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.numbered-ticket.response.mp3",
        "sha256": "787295283a8bcf0e2deabc141605e9c316698e0b38edfcb297f8a9a40ef0aebe",
        "actual_sha256": "787295283a8bcf0e2deabc141605e9c316698e0b38edfcb297f8a9a40ef0aebe",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/jp-numbered-ticket-visual-v4-2026-12-03/city-bus.numbered-ticket.before.zh-Hant.svg",
        "sha256": "246dcef6ab20384b38595d498cc6d3a49e7e47a193e9874360979f7b94376170",
        "actual_sha256": "246dcef6ab20384b38595d498cc6d3a49e7e47a193e9874360979f7b94376170",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/jp-numbered-ticket-visual-v4-2026-12-03/city-bus.numbered-ticket.after.zh-Hant.svg",
        "sha256": "d28891d8c66d617778bbabce55b9f410683ad21ba3222126809614888b07e002",
        "actual_sha256": "d28891d8c66d617778bbabce55b9f410683ad21ba3222126809614888b07e002",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/jp-numbered-ticket-visual-v4-2026-12-03/city-bus.numbered-ticket.before.zh-Hans.svg",
        "sha256": "d33a6eaaad3a687dc69465dac3a54772d752d65ec4a67d02d648353d7c079e45",
        "actual_sha256": "d33a6eaaad3a687dc69465dac3a54772d752d65ec4a67d02d648353d7c079e45",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/jp-numbered-ticket-visual-v4-2026-12-03/city-bus.numbered-ticket.after.zh-Hans.svg",
        "sha256": "9fb0d46f89d5cec680bcdfeffc312605a16c569ae4485d81edf0d83e7f2f33f1",
        "actual_sha256": "9fb0d46f89d5cec680bcdfeffc312605a16c569ae4485d81edf0d83e7f2f33f1",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 en",
        "path": "scenes-three-audiences/jp-numbered-ticket-visual-v4-2026-12-03/city-bus.numbered-ticket.before.en.svg",
        "sha256": "b27434457f98fe1765185d84ca8c103d2335e3e135324dc884857943d9aee5f7",
        "actual_sha256": "b27434457f98fe1765185d84ca8c103d2335e3e135324dc884857943d9aee5f7",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-three-audiences/jp-numbered-ticket-visual-v4-2026-12-03/city-bus.numbered-ticket.after.en.svg",
        "sha256": "62fe83b5b45936101286eb0600d29fdb495484682153501af219b566aa77b67d",
        "actual_sha256": "62fe83b5b45936101286eb0600d29fdb495484682153501af219b566aa77b67d",
        "match": true
      }
    ]
  },
  {
    "question_id": "city-bus.ic-reader",
    "batch": "scenes-jp-travel-01",
    "source_path": "scenes-jp-travel-01/draft-v3.json",
    "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
    "version_sha256": "7aaaef757b82b36422c45f820b52252c40ebe2eca3b3ad02481608a92c48e755",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-travel-01",
        "question_id": "city-bus.ic-reader",
        "version_sha256": "7aaaef757b82b36422c45f820b52252c40ebe2eca3b3ad02481608a92c48e755",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T07:31:10.891Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 ICカードは、こちらの読み取り機にタッチしてください。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.ic-reader.p1.mp3",
        "sha256": "47a41bb989b16525e69359d846b1cf1d9e55fa4f05bdbf069bd0b143519bfdc3",
        "actual_sha256": "47a41bb989b16525e69359d846b1cf1d9e55fa4f05bdbf069bd0b143519bfdc3",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 カードはこちらの読み取り機にタッチしてください。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.ic-reader.p2.mp3",
        "sha256": "03aa0036ee4816d9f6a21a2112f093b378f3f9705ac4ba7293e4f39b45d2eb50",
        "actual_sha256": "03aa0036ee4816d9f6a21a2112f093b378f3f9705ac4ba7293e4f39b45d2eb50",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 ICカードはこちらにタッチをお願いします。",
        "path": "scenes-jp-travel-01/media-production-v1/audio/city-bus.ic-reader.p3.mix.mp3",
        "sha256": "ae7fd90c4ed1b5958f0c04d93a29f04f0207c258bb50d37a247164c9e0c6effe",
        "actual_sha256": "ae7fd90c4ed1b5958f0c04d93a29f04f0207c258bb50d37a247164c9e0c6effe",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response こちらですね。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.ic-reader.response.mp3",
        "sha256": "0a0957afa81cfdab7dd78a14d48fafdc5d61bef4f93e76e1a0622b236f29090b",
        "actual_sha256": "0a0957afa81cfdab7dd78a14d48fafdc5d61bef4f93e76e1a0622b236f29090b",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/jp-demonstrative-visual-2026-12-03/city-bus.ic-reader.before.zh-Hant.svg",
        "sha256": "138d46bd1c5ee170e7294fea190fd28c26a1751c5829feb82a7f1c38f8d88fc6",
        "actual_sha256": "138d46bd1c5ee170e7294fea190fd28c26a1751c5829feb82a7f1c38f8d88fc6",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/jp-demonstrative-visual-2026-12-03/city-bus.ic-reader.after.zh-Hant.svg",
        "sha256": "2e2d401237b50ef6da5c635c8ff67a4ad3e255b28cde894b26d3e77389d3b2fb",
        "actual_sha256": "2e2d401237b50ef6da5c635c8ff67a4ad3e255b28cde894b26d3e77389d3b2fb",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/jp-demonstrative-visual-2026-12-03/city-bus.ic-reader.before.zh-Hans.svg",
        "sha256": "3be1d6eff05f538b4e1206c104cf3e9f28fdc23da042e40f9781641b53a79dcc",
        "actual_sha256": "3be1d6eff05f538b4e1206c104cf3e9f28fdc23da042e40f9781641b53a79dcc",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/jp-demonstrative-visual-2026-12-03/city-bus.ic-reader.after.zh-Hans.svg",
        "sha256": "396f37cf905a5ad94ddff58620231ce9020e5476801be14bc5fcb91f46db74a6",
        "actual_sha256": "396f37cf905a5ad94ddff58620231ce9020e5476801be14bc5fcb91f46db74a6",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 en",
        "path": "scenes-three-audiences/jp-demonstrative-visual-2026-12-03/city-bus.ic-reader.before.en.svg",
        "sha256": "0706ad7ff02094d596235716583496b1a1267b3ea9b154f4c47043140d0a3d4e",
        "actual_sha256": "0706ad7ff02094d596235716583496b1a1267b3ea9b154f4c47043140d0a3d4e",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-three-audiences/jp-demonstrative-visual-2026-12-03/city-bus.ic-reader.after.en.svg",
        "sha256": "c74e08a510dff5cf86db625a65066857339af39355a9f8122ec9c98190db9a80",
        "actual_sha256": "c74e08a510dff5cf86db625a65066857339af39355a9f8122ec9c98190db9a80",
        "match": true
      }
    ]
  },
  {
    "question_id": "city-bus.next-stop",
    "batch": "scenes-jp-travel-01",
    "source_path": "scenes-jp-travel-01/draft-v3.json",
    "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
    "version_sha256": "713d41159678a7103d0e65ea5a95adfd50020a40b088dd7b01cb222d456a844a",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-travel-01",
        "question_id": "city-bus.next-stop",
        "version_sha256": "713d41159678a7103d0e65ea5a95adfd50020a40b088dd7b01cb222d456a844a",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T07:31:25.757Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 次は、桜公園です。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.next-stop.p1.mp3",
        "sha256": "fc56f9f3187cab5bbe60ad5da08041b9645afb3c4521f26a384517bdbb62d3fe",
        "actual_sha256": "fc56f9f3187cab5bbe60ad5da08041b9645afb3c4521f26a384517bdbb62d3fe",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 次の停留所は桜公園です。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.next-stop.p2.mp3",
        "sha256": "dc999a3334f9a57e865edd322acafe2d2671a0234c82fbff88f70713a88324a1",
        "actual_sha256": "dc999a3334f9a57e865edd322acafe2d2671a0234c82fbff88f70713a88324a1",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 次は桜公園、まもなく到着します。",
        "path": "scenes-jp-travel-01/media-production-v1/audio/city-bus.next-stop.p3.mix.mp3",
        "sha256": "464ed21519aa26952fc321dba76baccacccd2abc9d5b2e2ca1d9cf7663c8f13f",
        "actual_sha256": "464ed21519aa26952fc321dba76baccacccd2abc9d5b2e2ca1d9cf7663c8f13f",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response 次は桜公園ですね。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.next-stop.response.mp3",
        "sha256": "a689e1c2c57b27af807852a9557cef9779f12f10349762bf198b030cf8fcfbf0",
        "actual_sha256": "a689e1c2c57b27af807852a9557cef9779f12f10349762bf198b030cf8fcfbf0",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/jp-bus-sign-referents-2026-12-03/city-bus.next-stop.before.zh-Hant.svg",
        "sha256": "77ed5ccd6dcba225838217e8ace319e16ef0f9e5b92f4a036fa399737dd5213c",
        "actual_sha256": "77ed5ccd6dcba225838217e8ace319e16ef0f9e5b92f4a036fa399737dd5213c",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/jp-bus-sign-referents-2026-12-03/city-bus.next-stop.after.zh-Hant.svg",
        "sha256": "099b7e8275faebaf1ce3fb25529f420d631c201eeaa2da3726c4d5c4b46c2e3c",
        "actual_sha256": "099b7e8275faebaf1ce3fb25529f420d631c201eeaa2da3726c4d5c4b46c2e3c",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/jp-bus-sign-referents-2026-12-03/city-bus.next-stop.before.zh-Hans.svg",
        "sha256": "1f97315a9a0256a3a5a874fdfaaa548ec38a6f48177d92e984742db13ab61fc2",
        "actual_sha256": "1f97315a9a0256a3a5a874fdfaaa548ec38a6f48177d92e984742db13ab61fc2",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/jp-bus-sign-referents-2026-12-03/city-bus.next-stop.after.zh-Hans.svg",
        "sha256": "d48891b63ce984942c5e3f20fe668db5e39fd002f794f729439d6f1652012589",
        "actual_sha256": "d48891b63ce984942c5e3f20fe668db5e39fd002f794f729439d6f1652012589",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 en",
        "path": "scenes-three-audiences/jp-bus-sign-referents-2026-12-03/city-bus.next-stop.before.en.svg",
        "sha256": "f2d9ce47c801b72aefcde07aa0759fed68fa8a09c179298050a45ac84b12daa3",
        "actual_sha256": "f2d9ce47c801b72aefcde07aa0759fed68fa8a09c179298050a45ac84b12daa3",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-three-audiences/jp-bus-sign-referents-2026-12-03/city-bus.next-stop.after.en.svg",
        "sha256": "4b3c6a26301c0464449cb893d735cdb1c6b84be55ba459f499c80976c14ab778",
        "actual_sha256": "4b3c6a26301c0464449cb893d735cdb1c6b84be55ba459f499c80976c14ab778",
        "match": true
      }
    ]
  },
  {
    "question_id": "city-bus.stop-button",
    "batch": "scenes-jp-travel-01",
    "source_path": "scenes-jp-travel-01/draft-v3.json",
    "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
    "version_sha256": "80f63e3f3b1358e2aa42330f4356a938a8b1a4a0d1f332e9954a8f2cd47ca580",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-travel-01",
        "question_id": "city-bus.stop-button",
        "version_sha256": "80f63e3f3b1358e2aa42330f4356a938a8b1a4a0d1f332e9954a8f2cd47ca580",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T07:31:43.039Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 お降りの方は降車ボタンを押してください。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.stop-button.p1.mp3",
        "sha256": "0643040f2f6cbbd3e340cd875d3eb0c8ac9a4c1659267aaaa825dfbceed57d26",
        "actual_sha256": "0643040f2f6cbbd3e340cd875d3eb0c8ac9a4c1659267aaaa825dfbceed57d26",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 次で降りる方はボタンを押してください。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.stop-button.p2.mp3",
        "sha256": "6eebfbec1049c4c1cca54cb443879bde1ef54147accc41496213f82249c5f5a7",
        "actual_sha256": "6eebfbec1049c4c1cca54cb443879bde1ef54147accc41496213f82249c5f5a7",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 降車される方はボタンでお知らせください。",
        "path": "scenes-jp-travel-01/media-production-v1/audio/city-bus.stop-button.p3.mix.mp3",
        "sha256": "daa340ddac50853c1ac3ee1ec08b3fee0f87ace1d9d209abf14cfcced5144719",
        "actual_sha256": "daa340ddac50853c1ac3ee1ec08b3fee0f87ace1d9d209abf14cfcced5144719",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/city-bus.stop-button.before.zh-Hant.svg",
        "sha256": "31ce311a9e30819d654792a3e259dfb260ab7d045f553483ec66a2ee5b8451dc",
        "actual_sha256": "31ce311a9e30819d654792a3e259dfb260ab7d045f553483ec66a2ee5b8451dc",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/city-bus.stop-button.after.zh-Hant.svg",
        "sha256": "c3ccf3638e40e895ecc69a65c085056805337ba611b0469e2b1d03dc64eb8987",
        "actual_sha256": "c3ccf3638e40e895ecc69a65c085056805337ba611b0469e2b1d03dc64eb8987",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/city-bus.stop-button.before.zh-Hans.svg",
        "sha256": "0401212524c7bcda74f440b17db2665652a283191635ddac7d3adc8eba79beaa",
        "actual_sha256": "0401212524c7bcda74f440b17db2665652a283191635ddac7d3adc8eba79beaa",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/city-bus.stop-button.after.zh-Hans.svg",
        "sha256": "0798b3d77be617c377a5210d39541769e15c0fba62ffa01afe0117f8fd6be85c",
        "actual_sha256": "0798b3d77be617c377a5210d39541769e15c0fba62ffa01afe0117f8fd6be85c",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 en",
        "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/city-bus.stop-button.before.en.svg",
        "sha256": "d27ba4e8a565feffb0dfe0dace2d4db97a939bfb99031865f7e42672081c588c",
        "actual_sha256": "d27ba4e8a565feffb0dfe0dace2d4db97a939bfb99031865f7e42672081c588c",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/city-bus.stop-button.after.en.svg",
        "sha256": "7bc3e82c4cf2ae03d17fbd84e52b8b346dcc825ae810d2dc24b05ce56cc52da7",
        "actual_sha256": "7bc3e82c4cf2ae03d17fbd84e52b8b346dcc825ae810d2dc24b05ce56cc52da7",
        "match": true
      }
    ]
  },
  {
    "question_id": "city-bus.change-when-stopped",
    "batch": "scenes-jp-travel-01",
    "source_path": "scenes-jp-travel-01/draft-v3.json",
    "source_sha256": "e921026e2a16ac09e41bcd1ea904ce3e02ba737ee73cf5eb2a6f1760bf9c1658",
    "version_sha256": "7149dbace858e56e9943986c4384859b21b75e8eccd2a95b2036938768e9160a",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-travel-01",
        "question_id": "city-bus.change-when-stopped",
        "version_sha256": "7149dbace858e56e9943986c4384859b21b75e8eccd2a95b2036938768e9160a",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T07:32:04.273Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 両替はバスが止まってからお願いします。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.change-when-stopped.p1.mp3",
        "sha256": "18209fa880cea0c7213cd91d9d08d1a2ba9278e903643f51b82b20a5bce45396",
        "actual_sha256": "18209fa880cea0c7213cd91d9d08d1a2ba9278e903643f51b82b20a5bce45396",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 両替は停車中にお願いします。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.change-when-stopped.p2.mp3",
        "sha256": "368fbf60a49a238f2fe3708727d55d47b0d0ba694a55bdcc38d2f0744088604d",
        "actual_sha256": "368fbf60a49a238f2fe3708727d55d47b0d0ba694a55bdcc38d2f0744088604d",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 バスが停車してから両替してください。",
        "path": "scenes-jp-travel-01/media-production-v1/audio/city-bus.change-when-stopped.p3.mix.mp3",
        "sha256": "acd6b774dc63e80928f70b7f853256e3a691704537262775ed4fcd90d7aaf6f4",
        "actual_sha256": "acd6b774dc63e80928f70b7f853256e3a691704537262775ed4fcd90d7aaf6f4",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response 止まってからですね。",
        "path": "scenes-jp-travel-01/media-production-v1/normalized/city-bus.change-when-stopped.response.mp3",
        "sha256": "e0184bde7fb29b4910a4310f1dac156e77dfb0295b3ed011b168e84711bc1d98",
        "actual_sha256": "e0184bde7fb29b4910a4310f1dac156e77dfb0295b3ed011b168e84711bc1d98",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/jp-bus-change-safety-candidate-2026-12-03/city-bus.change-when-stopped.before.zh-Hant.svg",
        "sha256": "14b8c3fb3d6e52201dc35334cd1cb866e4a01512a46d8eab76968beee65b0187",
        "actual_sha256": "14b8c3fb3d6e52201dc35334cd1cb866e4a01512a46d8eab76968beee65b0187",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/jp-bus-change-safety-candidate-2026-12-03/city-bus.change-when-stopped.after.zh-Hant.svg",
        "sha256": "14b8c3fb3d6e52201dc35334cd1cb866e4a01512a46d8eab76968beee65b0187",
        "actual_sha256": "14b8c3fb3d6e52201dc35334cd1cb866e4a01512a46d8eab76968beee65b0187",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/jp-bus-change-safety-candidate-2026-12-03/city-bus.change-when-stopped.before.zh-Hans.svg",
        "sha256": "621767f4d8fc554f7fc695fbcdc8d4603ee206deaab798b59bfedbc191618c6a",
        "actual_sha256": "621767f4d8fc554f7fc695fbcdc8d4603ee206deaab798b59bfedbc191618c6a",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/jp-bus-change-safety-candidate-2026-12-03/city-bus.change-when-stopped.after.zh-Hans.svg",
        "sha256": "621767f4d8fc554f7fc695fbcdc8d4603ee206deaab798b59bfedbc191618c6a",
        "actual_sha256": "621767f4d8fc554f7fc695fbcdc8d4603ee206deaab798b59bfedbc191618c6a",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 en",
        "path": "scenes-three-audiences/jp-bus-change-safety-candidate-2026-12-03/city-bus.change-when-stopped.before.en.svg",
        "sha256": "f1110d1ddfb9888447ed51c7b943ad72704d6d72bb728359b2a9cd32815af0b0",
        "actual_sha256": "f1110d1ddfb9888447ed51c7b943ad72704d6d72bb728359b2a9cd32815af0b0",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-three-audiences/jp-bus-change-safety-candidate-2026-12-03/city-bus.change-when-stopped.after.en.svg",
        "sha256": "f1110d1ddfb9888447ed51c7b943ad72704d6d72bb728359b2a9cd32815af0b0",
        "actual_sha256": "f1110d1ddfb9888447ed51c7b943ad72704d6d72bb728359b2a9cd32815af0b0",
        "match": true
      }
    ]
  }
]
```
