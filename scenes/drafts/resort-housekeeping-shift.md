# 度假村旅館房務 — resort-housekeeping-shift

**舊版固定來源，非可發布定稿。** 客群：日本打工；來源 `source-8766-snapshot.json` SHA-256 `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。下列原始欄位完整照錄，包含題前、問法、選項／回應及媒體引用，正選僅以來源可證資料為準；來源若未明示則不得推斷。題前和答後不可互換；視覺、語音、音床、權利、詞條及 App 時序均待核。後續決定高於本基底；逐題未對齊的新決定與待決問題必須合併後才能交付。

## resort-housekeeping-shift.checkout

```json
{
  "audio": [
    {
      "label": "first チェックアウトした部屋から掃除してください。",
      "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.checkout.p1.mp3",
      "sha256": "fcfe640a175dfe649e8b2f43e22f3445dafe691cc18bd53fcf96628c2ddb41b1",
      "transcript_verified": "チェックアウトした部屋から掃除してください。",
      "url": "/media/fcfe640a175dfe649e8b2f43e22f3445dafe691cc18bd53fcf96628c2ddb41b1"
    },
    {
      "label": "review チェックアウト済みの部屋を先に清掃してください。",
      "path": "scenes-jp-wh-01/audio-draft-v4/resort-housekeeping-shift.checkout.p2.mp3",
      "sha256": "4388a56f36e585e8fff4354a2f097db287af621298991e3e48db3c833b6c0ab8",
      "transcript_verified": "チェックアウト済みの部屋を先に清掃してください。",
      "url": "/media/4388a56f36e585e8fff4354a2f097db287af621298991e3e48db3c833b6c0ab8"
    },
    {
      "label": "review-fast まずチェックアウト後の部屋を掃除してください。",
      "path": "scenes-jp-wh-01/fast-mix-v5/resort-housekeeping-shift.checkout.p3.mp3",
      "sha256": "2c8cb01faa50e9f7205970faa26a8e57db23f284c2381fb131166a038fa28b51",
      "transcript_verified": "まずチェックアウト後の部屋を掃除してください。",
      "url": "/media/2c8cb01faa50e9f7205970faa26a8e57db23f284c2381fb131166a038fa28b51"
    },
    {
      "label": "回應",
      "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.checkout.response.mp3",
      "sha256": "b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75",
      "transcript_verified": "分かりました。",
      "url": "/media/b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75"
    }
  ],
  "batch": "scenes-jp-wh-01",
  "context": {
    "en": {
      "after_feedback": "Clean checked-out rooms first",
      "before": "You are a housekeeper; there are checked-out and stayover rooms today.",
      "choices": [
        {
          "id": "a",
          "text": "Clean checked-out rooms first"
        },
        {
          "id": "b",
          "text": "Clean stayover rooms first"
        },
        {
          "id": "c",
          "text": "Clean the restaurant first"
        }
      ]
    },
    "zh-Hans": {
      "after_feedback": "先打扫已退房房间",
      "before": "你是房务员，今日有退房及续住房间。",
      "choices": [
        {
          "id": "a",
          "text": "先打扫已退房房间"
        },
        {
          "id": "b",
          "text": "先打扫续住房间"
        },
        {
          "id": "c",
          "text": "先打扫餐厅"
        }
      ]
    },
    "zh-Hant": {
      "after_feedback": "先打掃已退房房間",
      "before": "你是房務員，今日有退房及續住房間。",
      "choices": [
        {
          "id": "a",
          "text": "先打掃已退房房間"
        },
        {
          "id": "b",
          "text": "先打掃續住房間"
        },
        {
          "id": "c",
          "text": "先打掃餐廳"
        }
      ]
    }
  },
  "disabled": false,
  "id": "resort-housekeeping-shift.checkout",
  "images": [
    {
      "label": "題前 zh-Hant",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.checkout.zh-Hant.svg",
      "sha256": "e65214a78536b26f89c3f31f84013a12ce0f7cd5b808a10611ebbd5e6b983a76",
      "url": "/media/e65214a78536b26f89c3f31f84013a12ce0f7cd5b808a10611ebbd5e6b983a76"
    },
    {
      "label": "答後 zh-Hant",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.checkout.zh-Hant.svg",
      "sha256": "269d595579e2ff882bee4e67437f6b4cdb273064bc780f9c608ef686f20a5ffd",
      "url": "/media/269d595579e2ff882bee4e67437f6b4cdb273064bc780f9c608ef686f20a5ffd"
    },
    {
      "label": "題前 zh-Hans",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.checkout.zh-Hans.svg",
      "sha256": "369c6197c25382f0c020ede4f6f992e190cc1e58e403d1364f98e00efcb40216",
      "url": "/media/369c6197c25382f0c020ede4f6f992e190cc1e58e403d1364f98e00efcb40216"
    },
    {
      "label": "答後 zh-Hans",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.checkout.zh-Hans.svg",
      "sha256": "d1327b093386e290a938f985856e1311adfb455995465ba029097cabcdb5fcef",
      "url": "/media/d1327b093386e290a938f985856e1311adfb455995465ba029097cabcdb5fcef"
    },
    {
      "label": "題前 en",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.checkout.en.svg",
      "sha256": "6837d033a919e6efe3c51907bdf133f12746879b527cb1056fed754834e894f9",
      "url": "/media/6837d033a919e6efe3c51907bdf133f12746879b527cb1056fed754834e894f9"
    },
    {
      "label": "答後 en",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.checkout.en.svg",
      "sha256": "6650fdda684eb55aedbbe20afa38c8bd7e22c3279bbf1d8d9f020e41366a6d71",
      "url": "/media/6650fdda684eb55aedbbe20afa38c8bd7e22c3279bbf1d8d9f020e41366a6d71"
    }
  ],
  "review_text": {
    "atlas": {
      "api_snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
      "candidate_ids": [],
      "candidate_word": {},
      "learning": "zh-ja",
      "status": "未查得候選；待針對本題查重並評估圖鑑相依，不宣稱不存在"
    },
    "evaluation_internal": {
      "action_result": "理解指示並按本店操作；僅示意，不執行現實操作。",
      "correct_choice_id": "a"
    },
    "learner_facing": {
      "en": {
        "after_feedback": "Clean checked-out rooms first",
        "before": "You are a housekeeper; there are checked-out and stayover rooms today.",
        "choices": [
          {
            "id": "a",
            "text": "Clean checked-out rooms first"
          },
          {
            "id": "b",
            "text": "Clean stayover rooms first"
          },
          {
            "id": "c",
            "text": "Clean the restaurant first"
          }
        ]
      },
      "zh-Hans": {
        "after_feedback": "先打扫已退房房间",
        "before": "你是房务员，今日有退房及续住房间。",
        "choices": [
          {
            "id": "a",
            "text": "先打扫已退房房间"
          },
          {
            "id": "b",
            "text": "先打扫续住房间"
          },
          {
            "id": "c",
            "text": "先打扫餐厅"
          }
        ]
      },
      "zh-Hant": {
        "after_feedback": "先打掃已退房房間",
        "before": "你是房務員，今日有退房及續住房間。",
        "choices": [
          {
            "id": "a",
            "text": "先打掃已退房房間"
          },
          {
            "id": "b",
            "text": "先打掃續住房間"
          },
          {
            "id": "c",
            "text": "先打掃餐廳"
          }
        ]
      }
    },
    "meaning_zh_hant": "先打掃已退房房間",
    "prompts": [
      {
        "ambience_path": null,
        "ambience_required": false,
        "audio_path": "audio-draft-v1/resort-housekeeping-shift.checkout.p1.mp3",
        "audio_sha256": "fcfe640a175dfe649e8b2f43e22f3445dafe691cc18bd53fcf96628c2ddb41b1",
        "id": "resort-housekeeping-shift.checkout.p1",
        "role": "first",
        "speech_rate": "normal",
        "text": "チェックアウトした部屋から掃除してください。",
        "voice_locale": "ja-JP"
      },
      {
        "ambience_path": null,
        "ambience_required": false,
        "audio_path": "audio-draft-v4/resort-housekeeping-shift.checkout.p2.mp3",
        "audio_sha256": "4388a56f36e585e8fff4354a2f097db287af621298991e3e48db3c833b6c0ab8",
        "id": "resort-housekeeping-shift.checkout.p2",
        "role": "review",
        "speech_rate": "normal",
        "text": "チェックアウト済みの部屋を先に清掃してください。",
        "voice_locale": "ja-JP"
      },
      {
        "ambience_already_mixed": true,
        "ambience_path": "docs/content/scenes-three-audiences/final-mix-v1/beds/move.wav",
        "ambience_path_base": "project_root",
        "ambience_required": true,
        "ambience_sha256": "dc758f99156e9fab1a1700f718da66957a8e38ed7512c4cdc3b0ea2787935d89",
        "audio_path": "fast-mix-v5/resort-housekeeping-shift.checkout.p3.mp3",
        "audio_sha256": "2c8cb01faa50e9f7205970faa26a8e57db23f284c2381fb131166a038fa28b51",
        "id": "resort-housekeeping-shift.checkout.p3",
        "mixing_instructions": "audio_path 已含音床；不要重複疊加。音床路徑僅供來源與 hash 核對。",
        "processing_manifest": "fast-mix-v5-manifest.json",
        "processing_manifest_sha256": "fdf723aa5335f2c3b85fff76b4753c8f61ddb9da834ec881bcefc3908cd2f851",
        "role": "review-fast",
        "speech_rate": "乾人聲以 ffmpeg atempo=1.25 處理；相對其他問法的實際速度尚未主觀審聽。",
        "subjective_listening": "未進行",
        "text": "まずチェックアウト後の部屋を掃除してください。",
        "voice_locale": "ja-JP"
      }
    ],
    "question_id": "resort-housekeeping-shift.checkout",
    "response_audio_path": "audio-draft-v1/resort-housekeeping-shift.checkout.response.mp3",
    "response_audio_sha256": "b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75",
    "review": {
      "audio": "本機候選已製作、未主觀聽審；實際檔案依本版選用清單",
      "independent": "待審查",
      "native": "非制度類：獨立審查待完成；不聲稱已母語審稿"
    },
    "short_response": "分かりました。",
    "situation_internal": "你是房務員，今天有已退房與續住的房間。",
    "speaker": "主管",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "已返工，未逐題計時"
    }
  },
  "source_path": "scenes-jp-wh-01/draft-v9.json",
  "source_sha256": "7cc0deb553819a4a00dc8c35bf36b082d0ab5017d86a3995f16e34901278c36c",
  "version_sha256": "5f2d63124d808f7a700494349e5d362dc68b745da5cf1bb4a3f4db8332622340"
}
```
## resort-housekeeping-shift.stayover

```json
{
  "audio": [
    {
      "label": "first 連泊の部屋は簡単に整えてください。",
      "path": "scenes-jp-wh-01/audio-draft-v4/resort-housekeeping-shift.stayover.p1.mp3",
      "sha256": "f213e626df0bd4d5b87f721564c1603d69ae2715fbe92458a64c0c004da8d211",
      "transcript_verified": "連泊の部屋は簡単に整えてください。",
      "url": "/media/f213e626df0bd4d5b87f721564c1603d69ae2715fbe92458a64c0c004da8d211"
    },
    {
      "label": "review 連泊中のお部屋は簡単な清掃をお願いします。",
      "path": "scenes-jp-wh-01/audio-draft-v4/resort-housekeeping-shift.stayover.p2.mp3",
      "sha256": "16bbea6a092874cf6e0b0d9eb6e92c9210bfec7f868705c9d08f22696174a80a",
      "transcript_verified": "連泊中のお部屋は簡単な清掃をお願いします。",
      "url": "/media/16bbea6a092874cf6e0b0d9eb6e92c9210bfec7f868705c9d08f22696174a80a"
    },
    {
      "label": "review-fast 連泊のお部屋は簡単にお掃除してください。",
      "path": "scenes-jp-wh-01/fast-mix-v5/resort-housekeeping-shift.stayover.p3.mp3",
      "sha256": "19df0dec96d3a72e021e2ff0cbb4ca94ec027b5c74e873098e425d3efd9a5241",
      "transcript_verified": "連泊のお部屋は簡単にお掃除してください。",
      "url": "/media/19df0dec96d3a72e021e2ff0cbb4ca94ec027b5c74e873098e425d3efd9a5241"
    },
    {
      "label": "回應",
      "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.stayover.response.mp3",
      "sha256": "b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75",
      "transcript_verified": "分かりました。",
      "url": "/media/b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75"
    }
  ],
  "batch": "scenes-jp-wh-01",
  "context": {
    "en": {
      "after_feedback": "Tidy the stayover room briefly",
      "before": "The guest has agreed to let staff enter the room; your supervisor explains the cleaning plan.",
      "choices": [
        {
          "id": "a",
          "text": "Tidy the stayover room briefly"
        },
        {
          "id": "b",
          "text": "Prepare a new check-in"
        },
        {
          "id": "c",
          "text": "Stop replenishing supplies"
        }
      ]
    },
    "zh-Hans": {
      "after_feedback": "续住房间做简单整理",
      "before": "住客已同意员工进入房间；主管说明打扫安排。",
      "choices": [
        {
          "id": "a",
          "text": "续住房间做简单整理"
        },
        {
          "id": "b",
          "text": "先准备新的入住登记"
        },
        {
          "id": "c",
          "text": "停止补充备品"
        }
      ]
    },
    "zh-Hant": {
      "after_feedback": "續住房間做簡單整理",
      "before": "住客已同意員工進入房間；主管說明打掃安排。",
      "choices": [
        {
          "id": "a",
          "text": "續住房間做簡單整理"
        },
        {
          "id": "b",
          "text": "先準備新的入住登記"
        },
        {
          "id": "c",
          "text": "停止補充備品"
        }
      ]
    }
  },
  "disabled": false,
  "id": "resort-housekeeping-shift.stayover",
  "images": [
    {
      "label": "題前 zh-Hant",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.stayover.zh-Hant.svg",
      "sha256": "e65214a78536b26f89c3f31f84013a12ce0f7cd5b808a10611ebbd5e6b983a76",
      "url": "/media/e65214a78536b26f89c3f31f84013a12ce0f7cd5b808a10611ebbd5e6b983a76"
    },
    {
      "label": "答後 zh-Hant",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.stayover.zh-Hant.svg",
      "sha256": "bcf4a7b0a36090c2cc9358d64323715e09fea3cc060a312403bb319cdb3c29c3",
      "url": "/media/bcf4a7b0a36090c2cc9358d64323715e09fea3cc060a312403bb319cdb3c29c3"
    },
    {
      "label": "題前 zh-Hans",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.stayover.zh-Hans.svg",
      "sha256": "369c6197c25382f0c020ede4f6f992e190cc1e58e403d1364f98e00efcb40216",
      "url": "/media/369c6197c25382f0c020ede4f6f992e190cc1e58e403d1364f98e00efcb40216"
    },
    {
      "label": "答後 zh-Hans",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.stayover.zh-Hans.svg",
      "sha256": "698bb0d640b0916bdc78b7ffcb9e37379364361230440ad03a287b1fe618d7ba",
      "url": "/media/698bb0d640b0916bdc78b7ffcb9e37379364361230440ad03a287b1fe618d7ba"
    },
    {
      "label": "題前 en",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.stayover.en.svg",
      "sha256": "6837d033a919e6efe3c51907bdf133f12746879b527cb1056fed754834e894f9",
      "url": "/media/6837d033a919e6efe3c51907bdf133f12746879b527cb1056fed754834e894f9"
    },
    {
      "label": "答後 en",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.stayover.en.svg",
      "sha256": "de136b2aca8cc698814028587ec23f8828bbcffc50f71a0202fb5729fb4e9a9b",
      "url": "/media/de136b2aca8cc698814028587ec23f8828bbcffc50f71a0202fb5729fb4e9a9b"
    }
  ],
  "review_text": {
    "atlas": {
      "api_snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
      "candidate_ids": [],
      "candidate_word": {},
      "learning": "zh-ja",
      "status": "未查得候選；待針對本題查重並評估圖鑑相依，不宣稱不存在"
    },
    "evaluation_internal": {
      "action_result": "理解指示並按本店操作；僅示意，不執行現實操作。",
      "correct_choice_id": "a"
    },
    "learner_facing": {
      "en": {
        "after_feedback": "Tidy the stayover room briefly",
        "before": "The guest has agreed to let staff enter the room; your supervisor explains the cleaning plan.",
        "choices": [
          {
            "id": "a",
            "text": "Tidy the stayover room briefly"
          },
          {
            "id": "b",
            "text": "Prepare a new check-in"
          },
          {
            "id": "c",
            "text": "Stop replenishing supplies"
          }
        ]
      },
      "zh-Hans": {
        "after_feedback": "续住房间做简单整理",
        "before": "住客已同意员工进入房间；主管说明打扫安排。",
        "choices": [
          {
            "id": "a",
            "text": "续住房间做简单整理"
          },
          {
            "id": "b",
            "text": "先准备新的入住登记"
          },
          {
            "id": "c",
            "text": "停止补充备品"
          }
        ]
      },
      "zh-Hant": {
        "after_feedback": "續住房間做簡單整理",
        "before": "住客已同意員工進入房間；主管說明打掃安排。",
        "choices": [
          {
            "id": "a",
            "text": "續住房間做簡單整理"
          },
          {
            "id": "b",
            "text": "先準備新的入住登記"
          },
          {
            "id": "c",
            "text": "停止補充備品"
          }
        ]
      }
    },
    "meaning_zh_hant": "續住房間做簡單整理",
    "prompts": [
      {
        "ambience_path": null,
        "ambience_required": false,
        "audio_path": "audio-draft-v4/resort-housekeeping-shift.stayover.p1.mp3",
        "audio_sha256": "f213e626df0bd4d5b87f721564c1603d69ae2715fbe92458a64c0c004da8d211",
        "id": "resort-housekeeping-shift.stayover.p1",
        "role": "first",
        "speech_rate": "normal",
        "text": "連泊の部屋は簡単に整えてください。",
        "voice_locale": "ja-JP"
      },
      {
        "ambience_path": null,
        "ambience_required": false,
        "audio_path": "audio-draft-v4/resort-housekeeping-shift.stayover.p2.mp3",
        "audio_sha256": "16bbea6a092874cf6e0b0d9eb6e92c9210bfec7f868705c9d08f22696174a80a",
        "id": "resort-housekeeping-shift.stayover.p2",
        "role": "review",
        "speech_rate": "normal",
        "text": "連泊中のお部屋は簡単な清掃をお願いします。",
        "voice_locale": "ja-JP"
      },
      {
        "ambience_already_mixed": true,
        "ambience_path": "docs/content/scenes-three-audiences/final-mix-v1/beds/move.wav",
        "ambience_path_base": "project_root",
        "ambience_required": true,
        "ambience_sha256": "dc758f99156e9fab1a1700f718da66957a8e38ed7512c4cdc3b0ea2787935d89",
        "audio_path": "fast-mix-v5/resort-housekeeping-shift.stayover.p3.mp3",
        "audio_sha256": "19df0dec96d3a72e021e2ff0cbb4ca94ec027b5c74e873098e425d3efd9a5241",
        "id": "resort-housekeeping-shift.stayover.p3",
        "mixing_instructions": "audio_path 已含音床；不要重複疊加。音床路徑僅供來源與 hash 核對。",
        "processing_manifest": "fast-mix-v5-manifest.json",
        "processing_manifest_sha256": "fdf723aa5335f2c3b85fff76b4753c8f61ddb9da834ec881bcefc3908cd2f851",
        "role": "review-fast",
        "speech_rate": "乾人聲以 ffmpeg atempo=1.25 處理；相對其他問法的實際速度尚未主觀審聽。",
        "subjective_listening": "未進行",
        "text": "連泊のお部屋は簡単にお掃除してください。",
        "voice_locale": "ja-JP"
      }
    ],
    "question_id": "resort-housekeeping-shift.stayover",
    "response_audio_path": "audio-draft-v1/resort-housekeeping-shift.stayover.response.mp3",
    "response_audio_sha256": "b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75",
    "review": {
      "audio": "本機候選已製作、未主觀聽審；實際檔案依本版選用清單",
      "independent": "待審查",
      "native": "非制度類：獨立審查待完成；不聲稱已母語審稿"
    },
    "short_response": "分かりました。",
    "situation_internal": "續住房間已有住客同意入內整理。",
    "speaker": "主管",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "已返工，未逐題計時"
    }
  },
  "source_path": "scenes-jp-wh-01/draft-v9.json",
  "source_sha256": "7cc0deb553819a4a00dc8c35bf36b082d0ab5017d86a3995f16e34901278c36c",
  "version_sha256": "ffaea545459c242e08e6491ee362f3234a7d3fafa2576a3093bcd43d8236358e"
}
```
## resort-housekeeping-shift.supplies

```json
{
  "audio": [
    {
      "label": "first アメニティを補充してください。",
      "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.supplies.p1.mp3",
      "sha256": "4ce74b7364af6298d307a8a0b1b72a7575355efbccbc6ef9a4fa196b103a84db",
      "transcript_verified": "アメニティを補充してください。",
      "url": "/media/4ce74b7364af6298d307a8a0b1b72a7575355efbccbc6ef9a4fa196b103a84db"
    },
    {
      "label": "review 備品を補充しておいてください。",
      "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.supplies.p2.mp3",
      "sha256": "6692492421b97e800f8c0c6cc87a22a4deab544866f0a6032402bab917eb9871",
      "transcript_verified": "備品を補充しておいてください。",
      "url": "/media/6692492421b97e800f8c0c6cc87a22a4deab544866f0a6032402bab917eb9871"
    },
    {
      "label": "review-fast お部屋のアメニティを補充してください。",
      "path": "scenes-jp-wh-01/fast-mix-v5/resort-housekeeping-shift.supplies.p3.mp3",
      "sha256": "21e891e220aa0f23ef95d7da68da00ebe2a9e0c82ac6b3a2bffc56d36dc820c3",
      "transcript_verified": "お部屋のアメニティを補充してください。",
      "url": "/media/21e891e220aa0f23ef95d7da68da00ebe2a9e0c82ac6b3a2bffc56d36dc820c3"
    },
    {
      "label": "回應",
      "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.supplies.response.mp3",
      "sha256": "b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75",
      "transcript_verified": "分かりました。",
      "url": "/media/b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75"
    }
  ],
  "batch": "scenes-jp-wh-01",
  "context": {
    "en": {
      "after_feedback": "Replenish room amenities",
      "before": "You are preparing a guest room when your supervisor gives an instruction.",
      "choices": [
        {
          "id": "a",
          "text": "Replenish room amenities"
        },
        {
          "id": "b",
          "text": "Remove all amenities"
        },
        {
          "id": "c",
          "text": "Close the room"
        }
      ]
    },
    "zh-Hans": {
      "after_feedback": "补充客房备品",
      "before": "你正在整理客房，主管向你说明工作。",
      "choices": [
        {
          "id": "a",
          "text": "补充客房备品"
        },
        {
          "id": "b",
          "text": "撤走所有备品"
        },
        {
          "id": "c",
          "text": "关闭客房"
        }
      ]
    },
    "zh-Hant": {
      "after_feedback": "補充客房備品",
      "before": "你正在整理客房，主管向你說明工作。",
      "choices": [
        {
          "id": "a",
          "text": "補充客房備品"
        },
        {
          "id": "b",
          "text": "撤走所有備品"
        },
        {
          "id": "c",
          "text": "關閉客房"
        }
      ]
    }
  },
  "disabled": false,
  "id": "resort-housekeeping-shift.supplies",
  "images": [
    {
      "label": "題前 zh-Hant",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.supplies.zh-Hant.svg",
      "sha256": "e65214a78536b26f89c3f31f84013a12ce0f7cd5b808a10611ebbd5e6b983a76",
      "url": "/media/e65214a78536b26f89c3f31f84013a12ce0f7cd5b808a10611ebbd5e6b983a76"
    },
    {
      "label": "答後 zh-Hant",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.supplies.zh-Hant.svg",
      "sha256": "ecf2229d5e0bb1b8b0936e8c5f7f50fadaf748efea1021bbb1bcef816d800a13",
      "url": "/media/ecf2229d5e0bb1b8b0936e8c5f7f50fadaf748efea1021bbb1bcef816d800a13"
    },
    {
      "label": "題前 zh-Hans",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.supplies.zh-Hans.svg",
      "sha256": "369c6197c25382f0c020ede4f6f992e190cc1e58e403d1364f98e00efcb40216",
      "url": "/media/369c6197c25382f0c020ede4f6f992e190cc1e58e403d1364f98e00efcb40216"
    },
    {
      "label": "答後 zh-Hans",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.supplies.zh-Hans.svg",
      "sha256": "8f1d714d6b4a79dc115c3bdacd9f71e8156b5c584d49970e8b569dd9810ce554",
      "url": "/media/8f1d714d6b4a79dc115c3bdacd9f71e8156b5c584d49970e8b569dd9810ce554"
    },
    {
      "label": "題前 en",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.supplies.en.svg",
      "sha256": "6837d033a919e6efe3c51907bdf133f12746879b527cb1056fed754834e894f9",
      "url": "/media/6837d033a919e6efe3c51907bdf133f12746879b527cb1056fed754834e894f9"
    },
    {
      "label": "答後 en",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.supplies.en.svg",
      "sha256": "96004ff0cd510e37e69fdf5fb945df21027a9f8750685e3fd7b688da3b874d6d",
      "url": "/media/96004ff0cd510e37e69fdf5fb945df21027a9f8750685e3fd7b688da3b874d6d"
    }
  ],
  "review_text": {
    "atlas": {
      "api_snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
      "candidate_ids": [],
      "candidate_word": {},
      "learning": "zh-ja",
      "status": "未查得候選；待針對本題查重並評估圖鑑相依，不宣稱不存在"
    },
    "evaluation_internal": {
      "action_result": "理解指示並按本店操作；僅示意，不執行現實操作。",
      "correct_choice_id": "a"
    },
    "learner_facing": {
      "en": {
        "after_feedback": "Replenish room amenities",
        "before": "You are preparing a guest room when your supervisor gives an instruction.",
        "choices": [
          {
            "id": "a",
            "text": "Replenish room amenities"
          },
          {
            "id": "b",
            "text": "Remove all amenities"
          },
          {
            "id": "c",
            "text": "Close the room"
          }
        ]
      },
      "zh-Hans": {
        "after_feedback": "补充客房备品",
        "before": "你正在整理客房，主管向你说明工作。",
        "choices": [
          {
            "id": "a",
            "text": "补充客房备品"
          },
          {
            "id": "b",
            "text": "撤走所有备品"
          },
          {
            "id": "c",
            "text": "关闭客房"
          }
        ]
      },
      "zh-Hant": {
        "after_feedback": "補充客房備品",
        "before": "你正在整理客房，主管向你說明工作。",
        "choices": [
          {
            "id": "a",
            "text": "補充客房備品"
          },
          {
            "id": "b",
            "text": "撤走所有備品"
          },
          {
            "id": "c",
            "text": "關閉客房"
          }
        ]
      }
    },
    "meaning_zh_hant": "補充客房備品",
    "prompts": [
      {
        "ambience_path": null,
        "ambience_required": false,
        "audio_path": "audio-draft-v1/resort-housekeeping-shift.supplies.p1.mp3",
        "audio_sha256": "4ce74b7364af6298d307a8a0b1b72a7575355efbccbc6ef9a4fa196b103a84db",
        "id": "resort-housekeeping-shift.supplies.p1",
        "role": "first",
        "speech_rate": "normal",
        "text": "アメニティを補充してください。",
        "voice_locale": "ja-JP"
      },
      {
        "ambience_path": null,
        "ambience_required": false,
        "audio_path": "audio-draft-v1/resort-housekeeping-shift.supplies.p2.mp3",
        "audio_sha256": "6692492421b97e800f8c0c6cc87a22a4deab544866f0a6032402bab917eb9871",
        "id": "resort-housekeeping-shift.supplies.p2",
        "role": "review",
        "speech_rate": "normal",
        "text": "備品を補充しておいてください。",
        "voice_locale": "ja-JP"
      },
      {
        "ambience_already_mixed": true,
        "ambience_path": "docs/content/scenes-three-audiences/final-mix-v1/beds/move.wav",
        "ambience_path_base": "project_root",
        "ambience_required": true,
        "ambience_sha256": "dc758f99156e9fab1a1700f718da66957a8e38ed7512c4cdc3b0ea2787935d89",
        "audio_path": "fast-mix-v5/resort-housekeeping-shift.supplies.p3.mp3",
        "audio_sha256": "21e891e220aa0f23ef95d7da68da00ebe2a9e0c82ac6b3a2bffc56d36dc820c3",
        "id": "resort-housekeeping-shift.supplies.p3",
        "mixing_instructions": "audio_path 已含音床；不要重複疊加。音床路徑僅供來源與 hash 核對。",
        "processing_manifest": "fast-mix-v5-manifest.json",
        "processing_manifest_sha256": "fdf723aa5335f2c3b85fff76b4753c8f61ddb9da834ec881bcefc3908cd2f851",
        "role": "review-fast",
        "speech_rate": "乾人聲以 ffmpeg atempo=1.25 處理；相對其他問法的實際速度尚未主觀審聽。",
        "subjective_listening": "未進行",
        "text": "お部屋のアメニティを補充してください。",
        "voice_locale": "ja-JP"
      }
    ],
    "question_id": "resort-housekeeping-shift.supplies",
    "response_audio_path": "audio-draft-v1/resort-housekeeping-shift.supplies.response.mp3",
    "response_audio_sha256": "b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75",
    "review": {
      "audio": "本機候選已製作、未主觀聽審；實際檔案依本版選用清單",
      "independent": "待審查",
      "native": "非制度類：獨立審查待完成；不聲稱已母語審稿"
    },
    "short_response": "分かりました。",
    "situation_internal": "你在客房內準備補充消耗品。",
    "speaker": "主管",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "已返工，未逐題計時"
    }
  },
  "source_path": "scenes-jp-wh-01/draft-v9.json",
  "source_sha256": "7cc0deb553819a4a00dc8c35bf36b082d0ab5017d86a3995f16e34901278c36c",
  "version_sha256": "600a040561d26c311fa24fd744b086e58b10a7cad859309178a4ac4f47c62f31"
}
```
## resort-housekeeping-shift.futon

```json
{
  "audio": [
    {
      "label": "first 布団を敷いてください。",
      "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.futon.p1.mp3",
      "sha256": "01583f30c3bdf4e879d80cf0c7b7c320807be051167d653ffe672cc7da14b721",
      "transcript_verified": "布団を敷いてください。",
      "url": "/media/01583f30c3bdf4e879d80cf0c7b7c320807be051167d653ffe672cc7da14b721"
    },
    {
      "label": "review お布団を敷いておいてください。",
      "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.futon.p2.mp3",
      "sha256": "51928c4904a2e44906cda8202c8e2433e2fbc610f25d0c857986be4a35d925f0",
      "transcript_verified": "お布団を敷いておいてください。",
      "url": "/media/51928c4904a2e44906cda8202c8e2433e2fbc610f25d0c857986be4a35d925f0"
    },
    {
      "label": "review-fast 布団を用意して敷いてください。",
      "path": "scenes-jp-wh-01/fast-mix-v5/resort-housekeeping-shift.futon.p3.mp3",
      "sha256": "c519d23a8e1db6f7b5444f563bf974e561eaab34355d036ea1cb2f4d92cb756d",
      "transcript_verified": "布団を用意して敷いてください。",
      "url": "/media/c519d23a8e1db6f7b5444f563bf974e561eaab34355d036ea1cb2f4d92cb756d"
    },
    {
      "label": "回應",
      "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.futon.response.mp3",
      "sha256": "d1bd05bbf3c69cede5813d595564b8334df05056c1b58782faeee6f16b0d5832",
      "transcript_verified": "分かりました。",
      "url": "/media/d1bd05bbf3c69cede5813d595564b8334df05056c1b58782faeee6f16b0d5832"
    }
  ],
  "batch": "scenes-jp-wh-01",
  "context": {
    "en": {
      "after_feedback": "Lay out the futon",
      "before": "The fictional inn uses futons; your supervisor gives an instruction.",
      "choices": [
        {
          "id": "a",
          "text": "Lay out the futon"
        },
        {
          "id": "b",
          "text": "Put the futon away"
        },
        {
          "id": "c",
          "text": "Clean the bath"
        }
      ]
    },
    "zh-Hans": {
      "after_feedback": "铺好布团",
      "before": "虚构旅馆使用日式布团；主管向你说明工作。",
      "choices": [
        {
          "id": "a",
          "text": "铺好布团"
        },
        {
          "id": "b",
          "text": "把布团收起"
        },
        {
          "id": "c",
          "text": "清洗浴缸"
        }
      ]
    },
    "zh-Hant": {
      "after_feedback": "鋪好布團",
      "before": "虛構旅館使用日式布團；主管向你說明工作。",
      "choices": [
        {
          "id": "a",
          "text": "鋪好布團"
        },
        {
          "id": "b",
          "text": "把布團收起"
        },
        {
          "id": "c",
          "text": "清洗浴缸"
        }
      ]
    }
  },
  "disabled": false,
  "id": "resort-housekeeping-shift.futon",
  "images": [
    {
      "label": "題前 zh-Hant",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.futon.zh-Hant.svg",
      "sha256": "e65214a78536b26f89c3f31f84013a12ce0f7cd5b808a10611ebbd5e6b983a76",
      "url": "/media/e65214a78536b26f89c3f31f84013a12ce0f7cd5b808a10611ebbd5e6b983a76"
    },
    {
      "label": "答後 zh-Hant",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.futon.zh-Hant.svg",
      "sha256": "2b711ad48ba01c1a6cbacec66116e9b5acb3567165bc21ab189b099c35653f1f",
      "url": "/media/2b711ad48ba01c1a6cbacec66116e9b5acb3567165bc21ab189b099c35653f1f"
    },
    {
      "label": "題前 zh-Hans",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.futon.zh-Hans.svg",
      "sha256": "369c6197c25382f0c020ede4f6f992e190cc1e58e403d1364f98e00efcb40216",
      "url": "/media/369c6197c25382f0c020ede4f6f992e190cc1e58e403d1364f98e00efcb40216"
    },
    {
      "label": "答後 zh-Hans",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.futon.zh-Hans.svg",
      "sha256": "8c807e7fc72b1fb166f2e0f0f1253792c8064f752e49515946edd44dd8d14c5c",
      "url": "/media/8c807e7fc72b1fb166f2e0f0f1253792c8064f752e49515946edd44dd8d14c5c"
    },
    {
      "label": "題前 en",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.futon.en.svg",
      "sha256": "6837d033a919e6efe3c51907bdf133f12746879b527cb1056fed754834e894f9",
      "url": "/media/6837d033a919e6efe3c51907bdf133f12746879b527cb1056fed754834e894f9"
    },
    {
      "label": "答後 en",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.futon.en.svg",
      "sha256": "c5c0612de19bc8c2e21fb1f9a68fa8a4f8660ee8e070c0986c4459fee528f750",
      "url": "/media/c5c0612de19bc8c2e21fb1f9a68fa8a4f8660ee8e070c0986c4459fee528f750"
    }
  ],
  "review_text": {
    "atlas": {
      "api_snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
      "candidate_ids": [
        "futon"
      ],
      "candidate_word": {
        "futon": "布団"
      },
      "learning": "zh-ja",
      "status": "候選，須獨立審核詞義和圖像"
    },
    "evaluation_internal": {
      "action_result": "理解指示並按本店操作；僅示意，不執行現實操作。",
      "correct_choice_id": "a"
    },
    "learner_facing": {
      "en": {
        "after_feedback": "Lay out the futon",
        "before": "The fictional inn uses futons; your supervisor gives an instruction.",
        "choices": [
          {
            "id": "a",
            "text": "Lay out the futon"
          },
          {
            "id": "b",
            "text": "Put the futon away"
          },
          {
            "id": "c",
            "text": "Clean the bath"
          }
        ]
      },
      "zh-Hans": {
        "after_feedback": "铺好布团",
        "before": "虚构旅馆使用日式布团；主管向你说明工作。",
        "choices": [
          {
            "id": "a",
            "text": "铺好布团"
          },
          {
            "id": "b",
            "text": "把布团收起"
          },
          {
            "id": "c",
            "text": "清洗浴缸"
          }
        ]
      },
      "zh-Hant": {
        "after_feedback": "鋪好布團",
        "before": "虛構旅館使用日式布團；主管向你說明工作。",
        "choices": [
          {
            "id": "a",
            "text": "鋪好布團"
          },
          {
            "id": "b",
            "text": "把布團收起"
          },
          {
            "id": "c",
            "text": "清洗浴缸"
          }
        ]
      }
    },
    "meaning_zh_hant": "鋪好布團",
    "prompts": [
      {
        "ambience_path": null,
        "ambience_required": false,
        "audio_path": "audio-draft-v1/resort-housekeeping-shift.futon.p1.mp3",
        "audio_sha256": "01583f30c3bdf4e879d80cf0c7b7c320807be051167d653ffe672cc7da14b721",
        "id": "resort-housekeeping-shift.futon.p1",
        "role": "first",
        "speech_rate": "normal",
        "text": "布団を敷いてください。",
        "voice_locale": "ja-JP"
      },
      {
        "ambience_path": null,
        "ambience_required": false,
        "audio_path": "audio-draft-v1/resort-housekeeping-shift.futon.p2.mp3",
        "audio_sha256": "51928c4904a2e44906cda8202c8e2433e2fbc610f25d0c857986be4a35d925f0",
        "id": "resort-housekeeping-shift.futon.p2",
        "role": "review",
        "speech_rate": "normal",
        "text": "お布団を敷いておいてください。",
        "voice_locale": "ja-JP"
      },
      {
        "ambience_already_mixed": true,
        "ambience_path": "docs/content/scenes-three-audiences/final-mix-v1/beds/move.wav",
        "ambience_path_base": "project_root",
        "ambience_required": true,
        "ambience_sha256": "dc758f99156e9fab1a1700f718da66957a8e38ed7512c4cdc3b0ea2787935d89",
        "audio_path": "fast-mix-v5/resort-housekeeping-shift.futon.p3.mp3",
        "audio_sha256": "c519d23a8e1db6f7b5444f563bf974e561eaab34355d036ea1cb2f4d92cb756d",
        "id": "resort-housekeeping-shift.futon.p3",
        "mixing_instructions": "audio_path 已含音床；不要重複疊加。音床路徑僅供來源與 hash 核對。",
        "processing_manifest": "fast-mix-v5-manifest.json",
        "processing_manifest_sha256": "fdf723aa5335f2c3b85fff76b4753c8f61ddb9da834ec881bcefc3908cd2f851",
        "role": "review-fast",
        "speech_rate": "乾人聲以 ffmpeg atempo=1.25 處理；相對其他問法的實際速度尚未主觀審聽。",
        "subjective_listening": "未進行",
        "text": "布団を用意して敷いてください。",
        "voice_locale": "ja-JP"
      }
    ],
    "question_id": "resort-housekeeping-shift.futon",
    "response_audio_path": "audio-draft-v1/resort-housekeeping-shift.futon.response.mp3",
    "response_audio_sha256": "d1bd05bbf3c69cede5813d595564b8334df05056c1b58782faeee6f16b0d5832",
    "review": {
      "audio": "本機候選已製作、未主觀聽審；實際檔案依本版選用清單",
      "independent": "待審查",
      "native": "非制度類：獨立審查待完成；不聲稱已母語審稿"
    },
    "short_response": "分かりました。",
    "situation_internal": "虛構旅館以日式布團鋪床。",
    "speaker": "主管",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "已返工，未逐題計時"
    }
  },
  "source_path": "scenes-jp-wh-01/draft-v9.json",
  "source_sha256": "7cc0deb553819a4a00dc8c35bf36b082d0ab5017d86a3995f16e34901278c36c",
  "version_sha256": "3e6d308fffb1275b5dba3ebb779b3b628243782834dcb1e243920b3b1b0d1e5c"
}
```
## resort-housekeeping-shift.towel

```json
{
  "audio": [
    {
      "label": "first タオルをもう一枚ください。",
      "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.towel.p1.mp3",
      "sha256": "77cdd9fb5a9323d3c6e47856310d999733290b904a50d95ed8cb88a7429a2a81",
      "transcript_verified": "タオルをもう一枚ください。",
      "url": "/media/77cdd9fb5a9323d3c6e47856310d999733290b904a50d95ed8cb88a7429a2a81"
    },
    {
      "label": "review タオルを一枚追加でお願いします。",
      "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.towel.p2.mp3",
      "sha256": "0b798f6b133fb2bbc212ef28e91e79d2d4f3d5cbb5edde6812e65fef22cecf8e",
      "transcript_verified": "タオルを一枚追加でお願いします。",
      "url": "/media/0b798f6b133fb2bbc212ef28e91e79d2d4f3d5cbb5edde6812e65fef22cecf8e"
    },
    {
      "label": "review-fast タオルをもう一枚いただけますか。",
      "path": "scenes-jp-wh-01/fast-mix-v5/resort-housekeeping-shift.towel.p3.mp3",
      "sha256": "68cc0e643a8c604ea227ca7f6ed29420f7c2f3d8752d771e7bf3be3fe0e0d9f2",
      "transcript_verified": "タオルをもう一枚いただけますか。",
      "url": "/media/68cc0e643a8c604ea227ca7f6ed29420f7c2f3d8752d771e7bf3be3fe0e0d9f2"
    },
    {
      "label": "回應",
      "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.towel.response.mp3",
      "sha256": "7a52d3224b6ad11a984ee4dfee397af66a2c3d9cf22c831fb47723e6459c95e4",
      "transcript_verified": "かしこまりました。",
      "url": "/media/7a52d3224b6ad11a984ee4dfee397af66a2c3d9cf22c831fb47723e6459c95e4"
    }
  ],
  "batch": "scenes-jp-wh-01",
  "context": {
    "en": {
      "after_feedback": "Bring one more towel",
      "before": "You meet a guest at the room door.",
      "choices": [
        {
          "id": "a",
          "text": "Bring one more towel"
        },
        {
          "id": "b",
          "text": "Take away all towels"
        },
        {
          "id": "c",
          "text": "Bring two more towels"
        }
      ]
    },
    "zh-Hans": {
      "after_feedback": "再给一条毛巾",
      "before": "你在房门口遇到房客。",
      "choices": [
        {
          "id": "a",
          "text": "再给一条毛巾"
        },
        {
          "id": "b",
          "text": "拿走所有毛巾"
        },
        {
          "id": "c",
          "text": "再给两条毛巾"
        }
      ]
    },
    "zh-Hant": {
      "after_feedback": "再給一條毛巾",
      "before": "你在房門口遇到房客。",
      "choices": [
        {
          "id": "a",
          "text": "再給一條毛巾"
        },
        {
          "id": "b",
          "text": "拿走所有毛巾"
        },
        {
          "id": "c",
          "text": "再給兩條毛巾"
        }
      ]
    }
  },
  "disabled": false,
  "id": "resort-housekeeping-shift.towel",
  "images": [
    {
      "label": "題前 zh-Hant",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.towel.zh-Hant.svg",
      "sha256": "b4665cd7d1d44d2c11d87a02ae81d37fc4433ef1ca058e84f21c6c2ed4b6286a",
      "url": "/media/b4665cd7d1d44d2c11d87a02ae81d37fc4433ef1ca058e84f21c6c2ed4b6286a"
    },
    {
      "label": "答後 zh-Hant",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.towel.zh-Hant.svg",
      "sha256": "76fcad3cc79c5e26f1f8418276ff582d03a25417b94efe9f46b08d06a30f8357",
      "url": "/media/76fcad3cc79c5e26f1f8418276ff582d03a25417b94efe9f46b08d06a30f8357"
    },
    {
      "label": "題前 zh-Hans",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.towel.zh-Hans.svg",
      "sha256": "a8efad9d01cbcc98a4d5a5c061304e420b585b34567294d7dcd2814c514736d0",
      "url": "/media/a8efad9d01cbcc98a4d5a5c061304e420b585b34567294d7dcd2814c514736d0"
    },
    {
      "label": "答後 zh-Hans",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.towel.zh-Hans.svg",
      "sha256": "36c9f79db42dce135f3db8185697968556c4d598e75d4a89adf748ca1ebc4c4e",
      "url": "/media/36c9f79db42dce135f3db8185697968556c4d598e75d4a89adf748ca1ebc4c4e"
    },
    {
      "label": "題前 en",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.towel.en.svg",
      "sha256": "18a6746ac2b3d08b5d56cc6a9b4e826de9010a7176836f360ddfc7f26eb8bfd4",
      "url": "/media/18a6746ac2b3d08b5d56cc6a9b4e826de9010a7176836f360ddfc7f26eb8bfd4"
    },
    {
      "label": "答後 en",
      "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.towel.en.svg",
      "sha256": "5ea88c9f9362678b4cca027d3801c45d5b5b9e3d3603594794ca1484bcbd1f59",
      "url": "/media/5ea88c9f9362678b4cca027d3801c45d5b5b9e3d3603594794ca1484bcbd1f59"
    }
  ],
  "review_text": {
    "atlas": {
      "api_snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
      "candidate_ids": [
        "towel"
      ],
      "candidate_word": {
        "towel": "タオル"
      },
      "learning": "zh-ja",
      "status": "候選，須獨立審核詞義和圖像"
    },
    "evaluation_internal": {
      "action_result": "理解指示並按本店操作；僅示意，不執行現實操作。",
      "correct_choice_id": "a"
    },
    "learner_facing": {
      "en": {
        "after_feedback": "Bring one more towel",
        "before": "You meet a guest at the room door.",
        "choices": [
          {
            "id": "a",
            "text": "Bring one more towel"
          },
          {
            "id": "b",
            "text": "Take away all towels"
          },
          {
            "id": "c",
            "text": "Bring two more towels"
          }
        ]
      },
      "zh-Hans": {
        "after_feedback": "再给一条毛巾",
        "before": "你在房门口遇到房客。",
        "choices": [
          {
            "id": "a",
            "text": "再给一条毛巾"
          },
          {
            "id": "b",
            "text": "拿走所有毛巾"
          },
          {
            "id": "c",
            "text": "再给两条毛巾"
          }
        ]
      },
      "zh-Hant": {
        "after_feedback": "再給一條毛巾",
        "before": "你在房門口遇到房客。",
        "choices": [
          {
            "id": "a",
            "text": "再給一條毛巾"
          },
          {
            "id": "b",
            "text": "拿走所有毛巾"
          },
          {
            "id": "c",
            "text": "再給兩條毛巾"
          }
        ]
      }
    },
    "meaning_zh_hant": "再給一條毛巾",
    "prompts": [
      {
        "ambience_path": null,
        "ambience_required": false,
        "audio_path": "audio-draft-v1/resort-housekeeping-shift.towel.p1.mp3",
        "audio_sha256": "77cdd9fb5a9323d3c6e47856310d999733290b904a50d95ed8cb88a7429a2a81",
        "id": "resort-housekeeping-shift.towel.p1",
        "role": "first",
        "speech_rate": "normal",
        "text": "タオルをもう一枚ください。",
        "voice_locale": "ja-JP"
      },
      {
        "ambience_path": null,
        "ambience_required": false,
        "audio_path": "audio-draft-v1/resort-housekeeping-shift.towel.p2.mp3",
        "audio_sha256": "0b798f6b133fb2bbc212ef28e91e79d2d4f3d5cbb5edde6812e65fef22cecf8e",
        "id": "resort-housekeeping-shift.towel.p2",
        "role": "review",
        "speech_rate": "normal",
        "text": "タオルを一枚追加でお願いします。",
        "voice_locale": "ja-JP"
      },
      {
        "ambience_already_mixed": true,
        "ambience_path": "docs/content/scenes-three-audiences/final-mix-v1/beds/move.wav",
        "ambience_path_base": "project_root",
        "ambience_required": true,
        "ambience_sha256": "dc758f99156e9fab1a1700f718da66957a8e38ed7512c4cdc3b0ea2787935d89",
        "audio_path": "fast-mix-v5/resort-housekeeping-shift.towel.p3.mp3",
        "audio_sha256": "68cc0e643a8c604ea227ca7f6ed29420f7c2f3d8752d771e7bf3be3fe0e0d9f2",
        "id": "resort-housekeeping-shift.towel.p3",
        "mixing_instructions": "audio_path 已含音床；不要重複疊加。音床路徑僅供來源與 hash 核對。",
        "processing_manifest": "fast-mix-v5-manifest.json",
        "processing_manifest_sha256": "fdf723aa5335f2c3b85fff76b4753c8f61ddb9da834ec881bcefc3908cd2f851",
        "role": "review-fast",
        "speech_rate": "乾人聲以 ffmpeg atempo=1.25 處理；相對其他問法的實際速度尚未主觀審聽。",
        "subjective_listening": "未進行",
        "text": "タオルをもう一枚いただけますか。",
        "voice_locale": "ja-JP"
      }
    ],
    "question_id": "resort-housekeeping-shift.towel",
    "response_audio_path": "audio-draft-v1/resort-housekeeping-shift.towel.response.mp3",
    "response_audio_sha256": "7a52d3224b6ad11a984ee4dfee397af66a2c3d9cf22c831fb47723e6459c95e4",
    "review": {
      "audio": "本機候選已製作、未主觀聽審；實際檔案依本版選用清單",
      "independent": "待審查",
      "native": "非制度類：獨立審查待完成；不聲稱已母語審稿"
    },
    "short_response": "かしこまりました。",
    "situation_internal": "房客正在房門口，需要多一條毛巾。",
    "speaker": "房客",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "已返工，未逐題計時"
    }
  },
  "source_path": "scenes-jp-wh-01/draft-v9.json",
  "source_sha256": "7cc0deb553819a4a00dc8c35bf36b082d0ab5017d86a3995f16e34901278c36c",
  "version_sha256": "b5754a02290437be2da3a46d2c509da044022c66871433342acb0409afbc45b5"
}
```
## resort-housekeeping-shift.bath

```json
{
  "audio": [
    {
      "label": "first 大浴場は何時までですか。",
      "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.bath.p1.mp3",
      "sha256": "23f1e756d6c43460ea845037a559facc4b539bd82e59a5b52e27e3fccbde2d49",
      "transcript_verified": "大浴場は何時までですか。",
      "url": "/media/23f1e756d6c43460ea845037a559facc4b539bd82e59a5b52e27e3fccbde2d49"
    },
    {
      "label": "review 大浴場は何時まで使えますか。",
      "path": "scenes-jp-wh-01/audio-draft-v4/resort-housekeeping-shift.bath.p2.mp3",
      "sha256": "86d12f3ebe131dd96f7abc81258acf05f648f2b4ae081dfea9b0eb34e0eebfea",
      "transcript_verified": "大浴場は何時まで使えますか。",
      "url": "/media/86d12f3ebe131dd96f7abc81258acf05f648f2b4ae081dfea9b0eb34e0eebfea"
    },
    {
      "label": "review-fast 大浴場は何時まで利用できますか。",
      "path": "scenes-jp-wh-01/fast-mix-v5/resort-housekeeping-shift.bath.p3.mp3",
      "sha256": "3501561994bf0e462def54d50ebe203249737e16662370a72f53fe5e864e33e7",
      "transcript_verified": "大浴場は何時まで利用できますか。",
      "url": "/media/3501561994bf0e462def54d50ebe203249737e16662370a72f53fe5e864e33e7"
    },
    {
      "label": "回應",
      "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.bath.response.mp3",
      "sha256": "6767c0c472636682ca7d30b6bd816279681c683cb823f5e0f361f5a6d9294d03",
      "transcript_verified": "二十三時までです。",
      "url": "/media/6767c0c472636682ca7d30b6bd816279681c683cb823f5e0f361f5a6d9294d03"
    }
  ],
  "batch": "scenes-jp-wh-01",
  "candidate_revision": {
    "independent_review_sha256": "b08eb0532e6b925061b45694096a779883df8fdff49ffbc06039809bf470ec6c",
    "path": "scenes-three-audiences/jp-reveal-work-and-clinic-2026-12-03/candidates.json",
    "sha256": "8ae46c45f9014677dac5146e2adfb52c66cc3a37d2e010d2e02e242d9dae50ca",
    "source_version_sha256": "bd2ec879c16b20f5aab74f3f79227314a148f16bfabbfb22ca32d42f45408ac2"
  },
  "context": {
    "en": "You are working at a fictional inn. A guest speaks.",
    "zh-Hans": "你在虚构旅馆工作，客人开始说话。",
    "zh-Hant": "你在虛構旅館工作，房客開始說話。"
  },
  "disabled": false,
  "id": "resort-housekeeping-shift.bath",
  "images": [
    {
      "alt": "你在虛構旅館工作，房客開始說話。",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/jp-reveal-work-and-clinic-2026-12-03/resort-housekeeping-shift.bath.before.zh-Hant.svg",
      "sha256": "00c1df805fdd4cfd498b7c00fbb4f20830dc8a75d41444ad89656c14c7a5922f",
      "url": "/media/00c1df805fdd4cfd498b7c00fbb4f20830dc8a75d41444ad89656c14c7a5922f"
    },
    {
      "alt": "虛構旅館今日大浴場開到二十三時；員工工作卡顯示該時間。",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/jp-reveal-work-and-clinic-2026-12-03/resort-housekeeping-shift.bath.after.zh-Hant.svg",
      "sha256": "3f35349ba57186b6ca2e3afeca1e23e3006548ae6f75fb7253e4defe1d0b85cd",
      "url": "/media/3f35349ba57186b6ca2e3afeca1e23e3006548ae6f75fb7253e4defe1d0b85cd"
    },
    {
      "alt": "你在虚构旅馆工作，客人开始说话。",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/jp-reveal-work-and-clinic-2026-12-03/resort-housekeeping-shift.bath.before.zh-Hans.svg",
      "sha256": "43d51f977dae6f8fec96f2759edfe49c2ae182e48deceba6fd0f21dd4308ffab",
      "url": "/media/43d51f977dae6f8fec96f2759edfe49c2ae182e48deceba6fd0f21dd4308ffab"
    },
    {
      "alt": "虚构旅馆今日大浴场开到二十三时；员工工作卡显示该时间。",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/jp-reveal-work-and-clinic-2026-12-03/resort-housekeeping-shift.bath.after.zh-Hans.svg",
      "sha256": "9774335af37b1b25980e3eb770b75da104c63533f4aa0115293acb1fe32f1006",
      "url": "/media/9774335af37b1b25980e3eb770b75da104c63533f4aa0115293acb1fe32f1006"
    },
    {
      "alt": "You are working at a fictional inn. A guest speaks.",
      "label": "題前 en",
      "path": "scenes-three-audiences/jp-reveal-work-and-clinic-2026-12-03/resort-housekeeping-shift.bath.before.en.svg",
      "sha256": "768406218388d00a16bec8eea1b7919c1973fe78c43578a0f50d59ab4dcc4672",
      "url": "/media/768406218388d00a16bec8eea1b7919c1973fe78c43578a0f50d59ab4dcc4672"
    },
    {
      "alt": "At the fictional inn, your staff card shows that the communal bath closes at 23:00 today.",
      "label": "答後 en",
      "path": "scenes-three-audiences/jp-reveal-work-and-clinic-2026-12-03/resort-housekeeping-shift.bath.after.en.svg",
      "sha256": "c7d902e59eac7f06fddba80516d1c2a25ad7a49d20543c3b202dd0cb234ffa7e",
      "url": "/media/c7d902e59eac7f06fddba80516d1c2a25ad7a49d20543c3b202dd0cb234ffa7e"
    }
  ],
  "review_text": {
    "三種問法": [
      "大浴場は何時までですか。",
      "大浴場は何時まで使えますか。",
      "大浴場は何時まで利用できますか。"
    ],
    "原題資料": {
      "atlas": {
        "api_snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
        "candidate_ids": [],
        "candidate_word": {},
        "learning": "zh-ja",
        "status": "未查得候選；待針對本題查重並評估圖鑑相依，不宣稱不存在"
      },
      "evaluation_internal": {
        "action_result": "理解指示並按本店操作；僅示意，不執行現實操作。",
        "correct_choice_id": "a"
      },
      "learner_facing": {
        "en": {
          "after_feedback": "The guest asks when the communal bath closes",
          "before": "At the fictional inn, your staff card shows that the communal bath closes at 23:00 today.",
          "choices": [
            {
              "id": "a",
              "text": "The guest asks when the communal bath closes"
            },
            {
              "id": "b",
              "text": "The guest asks where the communal bath is"
            },
            {
              "id": "c",
              "text": "The guest asks when breakfast starts"
            }
          ]
        },
        "zh-Hans": {
          "after_feedback": "房客询问大浴场开放到何时",
          "before": "虚构旅馆今日大浴场开到二十三时；员工工作卡显示该时间。",
          "choices": [
            {
              "id": "a",
              "text": "房客询问大浴场开放到何时"
            },
            {
              "id": "b",
              "text": "房客询问大浴场在哪里"
            },
            {
              "id": "c",
              "text": "房客询问早餐何时开始"
            }
          ]
        },
        "zh-Hant": {
          "after_feedback": "房客詢問大浴場開放到何時",
          "before": "虛構旅館今日大浴場開到二十三時；員工工作卡顯示該時間。",
          "choices": [
            {
              "id": "a",
              "text": "房客詢問大浴場開放到何時"
            },
            {
              "id": "b",
              "text": "房客詢問大浴場在哪裡"
            },
            {
              "id": "c",
              "text": "房客詢問早餐何時開始"
            }
          ]
        }
      },
      "meaning_zh_hant": "房客詢問大浴場開放到何時",
      "prompts": [
        {
          "ambience_path": null,
          "ambience_required": false,
          "audio_path": "audio-draft-v1/resort-housekeeping-shift.bath.p1.mp3",
          "audio_sha256": "23f1e756d6c43460ea845037a559facc4b539bd82e59a5b52e27e3fccbde2d49",
          "id": "resort-housekeeping-shift.bath.p1",
          "role": "first",
          "speech_rate": "normal",
          "text": "大浴場は何時までですか。",
          "voice_locale": "ja-JP"
        },
        {
          "ambience_path": null,
          "ambience_required": false,
          "audio_path": "audio-draft-v4/resort-housekeeping-shift.bath.p2.mp3",
          "audio_sha256": "86d12f3ebe131dd96f7abc81258acf05f648f2b4ae081dfea9b0eb34e0eebfea",
          "id": "resort-housekeeping-shift.bath.p2",
          "role": "review",
          "speech_rate": "normal",
          "text": "大浴場は何時まで使えますか。",
          "voice_locale": "ja-JP"
        },
        {
          "ambience_already_mixed": true,
          "ambience_path": "docs/content/scenes-three-audiences/final-mix-v1/beds/move.wav",
          "ambience_path_base": "project_root",
          "ambience_required": true,
          "ambience_sha256": "dc758f99156e9fab1a1700f718da66957a8e38ed7512c4cdc3b0ea2787935d89",
          "audio_path": "fast-mix-v5/resort-housekeeping-shift.bath.p3.mp3",
          "audio_sha256": "3501561994bf0e462def54d50ebe203249737e16662370a72f53fe5e864e33e7",
          "id": "resort-housekeeping-shift.bath.p3",
          "mixing_instructions": "audio_path 已含音床；不要重複疊加。音床路徑僅供來源與 hash 核對。",
          "processing_manifest": "fast-mix-v5-manifest.json",
          "processing_manifest_sha256": "fdf723aa5335f2c3b85fff76b4753c8f61ddb9da834ec881bcefc3908cd2f851",
          "role": "review-fast",
          "speech_rate": "乾人聲以 ffmpeg atempo=1.25 處理；相對其他問法的實際速度尚未主觀審聽。",
          "subjective_listening": "未進行",
          "text": "大浴場は何時まで利用できますか。",
          "voice_locale": "ja-JP"
        }
      ],
      "question_id": "resort-housekeeping-shift.bath",
      "response_audio_path": "audio-draft-v1/resort-housekeeping-shift.bath.response.mp3",
      "response_audio_sha256": "6767c0c472636682ca7d30b6bd816279681c683cb823f5e0f361f5a6d9294d03",
      "review": {
        "audio": "本機候選已製作、未主觀聽審；實際檔案依本版選用清單",
        "independent": "待審查",
        "native": "非制度類：獨立審查待完成；不聲稱已母語審稿"
      },
      "short_response": "二十三時までです。",
      "situation_internal": "虛構旅館今日大浴場開到二十三時；前提顯示員工工作卡。",
      "speaker": "房客",
      "work_time": {
        "draft": "未逐題計時",
        "review": "未進行",
        "rework": "已返工，未逐題計時"
      }
    },
    "答後個案與回應": {
      "en": {
        "action": "",
        "after_example": "At the fictional inn, your staff card shows that the communal bath closes at 23:00 today.",
        "before": "You are working at a fictional inn. A guest speaks.",
        "correct_feedback": "The guest asks when the communal bath closes",
        "original_context": "At the fictional inn, your staff card shows that the communal bath closes at 23:00 today.",
        "response": "二十三時までです。"
      },
      "zh-Hans": {
        "action": "",
        "after_example": "虚构旅馆今日大浴场开到二十三时；员工工作卡显示该时间。",
        "before": "你在虚构旅馆工作，客人开始说话。",
        "correct_feedback": "房客询问大浴场开放到何时",
        "original_context": "虚构旅馆今日大浴场开到二十三时；员工工作卡显示该时间。",
        "response": "二十三時までです。"
      },
      "zh-Hant": {
        "action": "",
        "after_example": "虛構旅館今日大浴場開到二十三時；員工工作卡顯示該時間。",
        "before": "你在虛構旅館工作，房客開始說話。",
        "correct_feedback": "房客詢問大浴場開放到何時",
        "original_context": "虛構旅館今日大浴場開到二十三時；員工工作卡顯示該時間。",
        "response": "二十三時までです。"
      }
    },
    "解說": {
      "en": "The guest asks when the communal bath closes",
      "zh-Hans": "房客询问大浴场开放到何时",
      "zh-Hant": "房客詢問大浴場開放到何時"
    },
    "選項": [
      "房客詢問大浴場開放到何時 / 房客詢問大浴場在哪裡 / 房客詢問早餐何時開始",
      "房客询问大浴场开放到何时 / 房客询问大浴场在哪里 / 房客询问早餐何时开始",
      "The guest asks when the communal bath closes / The guest asks where the communal bath is / The guest asks when breakfast starts"
    ]
  },
  "source_path": "scenes-jp-wh-01/draft-v9.json",
  "source_sha256": "7cc0deb553819a4a00dc8c35bf36b082d0ab5017d86a3995f16e34901278c36c",
  "version_sha256": "5f509d3e579b5ff99a91c2cf8618700885a1cc18fd1fcb2c89660436c41fae95"
}
```

## 日本實景：同版題級使用者收件

下列依原始使用者匯出、固定來源頁 data 與 manifest 對齊題目 ID、版本及 source_version，逐筆保留原文字、媒體引用及資產 SHA；收件 SHA `d759898e308be41baaa252de76a6791063d60acc6cb76dd400c6d004c0742083`。此為當時題級可採用，不推定每種語言或音段逐一審查、已複製圖片、UI 或正式整合。答後材料不得提前顯示；如上方另有較新已採用版本，以較新具體決定為準，不能用此歷史實景覆蓋。各場後續候選／決定仍需逐一核對。

```json
[
  {
    "decision": {
      "review_file": "tuji-jp-resort-housekeeping-realistic-v1-review.json",
      "review_sha256": "27e6c9c0054258b43c0bfd6d419272550914d591e71ad0ab72e351c308b4cc45",
      "manifest": "docs/content/scenes-three-audiences/jp-resort-housekeeping-realistic-2026-12-04/manifest.json",
      "manifest_sha256": "3d69be8da134a1916dbb4199277c673228510be97d4927de1e0d7216b5e4b988",
      "question_id": "resort-housekeeping-shift.checkout",
      "version_sha256": "fdcf3bc5a9e09191a5961378428b6f64fa1f3e45134b2bd444544cbb8ee94f62",
      "source_version": "5f2d63124d808f7a700494349e5d362dc68b745da5cf1bb4a3f4db8332622340",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "resort-housekeeping-shift.checkout",
      "batch": "scenes-jp-wh-01",
      "context": {
        "en": {
          "after_feedback": "Clean checked-out rooms first",
          "before": "You are a housekeeper; there are checked-out and stayover rooms today.",
          "choices": [
            {
              "id": "a",
              "text": "Clean checked-out rooms first"
            },
            {
              "id": "b",
              "text": "Clean stayover rooms first"
            },
            {
              "id": "c",
              "text": "Clean the restaurant first"
            }
          ]
        },
        "zh-Hans": {
          "after_feedback": "先打扫已退房房间",
          "before": "你是房务员，今日有退房及续住房间。",
          "choices": [
            {
              "id": "a",
              "text": "先打扫已退房房间"
            },
            {
              "id": "b",
              "text": "先打扫续住房间"
            },
            {
              "id": "c",
              "text": "先打扫餐厅"
            }
          ]
        },
        "zh-Hant": {
          "after_feedback": "先打掃已退房房間",
          "before": "你是房務員，今日有退房及續住房間。",
          "choices": [
            {
              "id": "a",
              "text": "先打掃已退房房間"
            },
            {
              "id": "b",
              "text": "先打掃續住房間"
            },
            {
              "id": "c",
              "text": "先打掃餐廳"
            }
          ]
        }
      },
      "audio": [
        {
          "label": "first チェックアウトした部屋から掃除してください。",
          "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.checkout.p1.mp3",
          "sha256": "fcfe640a175dfe649e8b2f43e22f3445dafe691cc18bd53fcf96628c2ddb41b1",
          "transcript_verified": "チェックアウトした部屋から掃除してください。",
          "url": "/media/fcfe640a175dfe649e8b2f43e22f3445dafe691cc18bd53fcf96628c2ddb41b1"
        },
        {
          "label": "review チェックアウト済みの部屋を先に清掃してください。",
          "path": "scenes-jp-wh-01/audio-draft-v4/resort-housekeeping-shift.checkout.p2.mp3",
          "sha256": "4388a56f36e585e8fff4354a2f097db287af621298991e3e48db3c833b6c0ab8",
          "transcript_verified": "チェックアウト済みの部屋を先に清掃してください。",
          "url": "/media/4388a56f36e585e8fff4354a2f097db287af621298991e3e48db3c833b6c0ab8"
        },
        {
          "label": "review-fast まずチェックアウト後の部屋を掃除してください。",
          "path": "scenes-jp-wh-01/fast-mix-v5/resort-housekeeping-shift.checkout.p3.mp3",
          "sha256": "2c8cb01faa50e9f7205970faa26a8e57db23f284c2381fb131166a038fa28b51",
          "transcript_verified": "まずチェックアウト後の部屋を掃除してください。",
          "url": "/media/2c8cb01faa50e9f7205970faa26a8e57db23f284c2381fb131166a038fa28b51"
        },
        {
          "label": "回應",
          "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.checkout.response.mp3",
          "sha256": "b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75",
          "transcript_verified": "分かりました。",
          "url": "/media/b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75"
        }
      ],
      "review_text": {
        "atlas": {
          "api_snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
          "candidate_ids": [],
          "candidate_word": {},
          "learning": "zh-ja",
          "status": "未查得候選；待針對本題查重並評估圖鑑相依，不宣稱不存在"
        },
        "evaluation_internal": {
          "action_result": "理解指示並按本店操作；僅示意，不執行現實操作。",
          "correct_choice_id": "a"
        },
        "learner_facing": {
          "en": {
            "after_feedback": "Clean checked-out rooms first",
            "before": "You are a housekeeper; there are checked-out and stayover rooms today.",
            "choices": [
              {
                "id": "a",
                "text": "Clean checked-out rooms first"
              },
              {
                "id": "b",
                "text": "Clean stayover rooms first"
              },
              {
                "id": "c",
                "text": "Clean the restaurant first"
              }
            ]
          },
          "zh-Hans": {
            "after_feedback": "先打扫已退房房间",
            "before": "你是房务员，今日有退房及续住房间。",
            "choices": [
              {
                "id": "a",
                "text": "先打扫已退房房间"
              },
              {
                "id": "b",
                "text": "先打扫续住房间"
              },
              {
                "id": "c",
                "text": "先打扫餐厅"
              }
            ]
          },
          "zh-Hant": {
            "after_feedback": "先打掃已退房房間",
            "before": "你是房務員，今日有退房及續住房間。",
            "choices": [
              {
                "id": "a",
                "text": "先打掃已退房房間"
              },
              {
                "id": "b",
                "text": "先打掃續住房間"
              },
              {
                "id": "c",
                "text": "先打掃餐廳"
              }
            ]
          }
        },
        "meaning_zh_hant": "先打掃已退房房間",
        "prompts": [
          {
            "ambience_path": null,
            "ambience_required": false,
            "audio_path": "audio-draft-v1/resort-housekeeping-shift.checkout.p1.mp3",
            "audio_sha256": "fcfe640a175dfe649e8b2f43e22f3445dafe691cc18bd53fcf96628c2ddb41b1",
            "id": "resort-housekeeping-shift.checkout.p1",
            "role": "first",
            "speech_rate": "normal",
            "text": "チェックアウトした部屋から掃除してください。",
            "voice_locale": "ja-JP"
          },
          {
            "ambience_path": null,
            "ambience_required": false,
            "audio_path": "audio-draft-v4/resort-housekeeping-shift.checkout.p2.mp3",
            "audio_sha256": "4388a56f36e585e8fff4354a2f097db287af621298991e3e48db3c833b6c0ab8",
            "id": "resort-housekeeping-shift.checkout.p2",
            "role": "review",
            "speech_rate": "normal",
            "text": "チェックアウト済みの部屋を先に清掃してください。",
            "voice_locale": "ja-JP"
          },
          {
            "ambience_already_mixed": true,
            "ambience_path": "docs/content/scenes-three-audiences/final-mix-v1/beds/move.wav",
            "ambience_path_base": "project_root",
            "ambience_required": true,
            "ambience_sha256": "dc758f99156e9fab1a1700f718da66957a8e38ed7512c4cdc3b0ea2787935d89",
            "audio_path": "fast-mix-v5/resort-housekeeping-shift.checkout.p3.mp3",
            "audio_sha256": "2c8cb01faa50e9f7205970faa26a8e57db23f284c2381fb131166a038fa28b51",
            "id": "resort-housekeeping-shift.checkout.p3",
            "mixing_instructions": "audio_path 已含音床；不要重複疊加。音床路徑僅供來源與 hash 核對。",
            "processing_manifest": "fast-mix-v5-manifest.json",
            "processing_manifest_sha256": "fdf723aa5335f2c3b85fff76b4753c8f61ddb9da834ec881bcefc3908cd2f851",
            "role": "review-fast",
            "speech_rate": "乾人聲以 ffmpeg atempo=1.25 處理；相對其他問法的實際速度尚未主觀審聽。",
            "subjective_listening": "未進行",
            "text": "まずチェックアウト後の部屋を掃除してください。",
            "voice_locale": "ja-JP"
          }
        ],
        "question_id": "resort-housekeeping-shift.checkout",
        "response_audio_path": "audio-draft-v1/resort-housekeeping-shift.checkout.response.mp3",
        "response_audio_sha256": "b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75",
        "review": {
          "audio": "本機候選已製作、未主觀聽審；實際檔案依本版選用清單",
          "independent": "待審查",
          "native": "非制度類：獨立審查待完成；不聲稱已母語審稿"
        },
        "short_response": "分かりました。",
        "situation_internal": "你是房務員，今天有已退房與續住的房間。",
        "speaker": "主管",
        "work_time": {
          "draft": "未逐題計時",
          "review": "未進行",
          "rework": "已返工，未逐題計時"
        }
      },
      "warning": null,
      "source_version": "5f2d63124d808f7a700494349e5d362dc68b745da5cf1bb4a3f4db8332622340",
      "version_sha256": "fdcf3bc5a9e09191a5961378428b6f64fa1f3e45134b2bd444544cbb8ee94f62"
    },
    "data_sha256": "65bedaa3a91d893473c46d99f1d075de2970d3741150831b25f729523b4e6a10",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "46a2f1c95b47c6fff983f9e35781483235ffcbd95628a0cb8d9c8ec1cb60739c",
      "room.png": "689a657a80cef4f627545ac97db5b20ace11e319069aace08ab92ba146f5d024",
      "guest.png": "dcd2a775fc959ca57d6e3933a5230ecf9a246f6c10e827dd7522d28a13e18899",
      "index.html": "4b575052cd153bd08dd4f34bf3d3f2035aa9c9b776bb2546522bde37d58e1f3e",
      "app.js": "23630d03ac5063b55a487d92eca7494e744e508e6d1acbb4ee1d0513e135ee29",
      "data.json": "65bedaa3a91d893473c46d99f1d075de2970d3741150831b25f729523b4e6a10"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-resort-housekeeping-realistic-v1-review.json",
      "review_sha256": "27e6c9c0054258b43c0bfd6d419272550914d591e71ad0ab72e351c308b4cc45",
      "manifest": "docs/content/scenes-three-audiences/jp-resort-housekeeping-realistic-2026-12-04/manifest.json",
      "manifest_sha256": "3d69be8da134a1916dbb4199277c673228510be97d4927de1e0d7216b5e4b988",
      "question_id": "resort-housekeeping-shift.stayover",
      "version_sha256": "8fc5c1d74addd92c6ea61e53f95e414b86ca229afd899fde1922f9daffcfa97b",
      "source_version": "ffaea545459c242e08e6491ee362f3234a7d3fafa2576a3093bcd43d8236358e",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "resort-housekeeping-shift.stayover",
      "batch": "scenes-jp-wh-01",
      "context": {
        "en": {
          "after_feedback": "Tidy the stayover room briefly",
          "before": "The guest has agreed to let staff enter the room; your supervisor explains the cleaning plan.",
          "choices": [
            {
              "id": "a",
              "text": "Tidy the stayover room briefly"
            },
            {
              "id": "b",
              "text": "Prepare a new check-in"
            },
            {
              "id": "c",
              "text": "Stop replenishing supplies"
            }
          ]
        },
        "zh-Hans": {
          "after_feedback": "续住房间做简单整理",
          "before": "住客已同意员工进入房间；主管说明打扫安排。",
          "choices": [
            {
              "id": "a",
              "text": "续住房间做简单整理"
            },
            {
              "id": "b",
              "text": "先准备新的入住登记"
            },
            {
              "id": "c",
              "text": "停止补充备品"
            }
          ]
        },
        "zh-Hant": {
          "after_feedback": "續住房間做簡單整理",
          "before": "住客已同意員工進入房間；主管說明打掃安排。",
          "choices": [
            {
              "id": "a",
              "text": "續住房間做簡單整理"
            },
            {
              "id": "b",
              "text": "先準備新的入住登記"
            },
            {
              "id": "c",
              "text": "停止補充備品"
            }
          ]
        }
      },
      "audio": [
        {
          "label": "first 連泊の部屋は簡単に整えてください。",
          "path": "scenes-jp-wh-01/audio-draft-v4/resort-housekeeping-shift.stayover.p1.mp3",
          "sha256": "f213e626df0bd4d5b87f721564c1603d69ae2715fbe92458a64c0c004da8d211",
          "transcript_verified": "連泊の部屋は簡単に整えてください。",
          "url": "/media/f213e626df0bd4d5b87f721564c1603d69ae2715fbe92458a64c0c004da8d211"
        },
        {
          "label": "review 連泊中のお部屋は簡単な清掃をお願いします。",
          "path": "scenes-jp-wh-01/audio-draft-v4/resort-housekeeping-shift.stayover.p2.mp3",
          "sha256": "16bbea6a092874cf6e0b0d9eb6e92c9210bfec7f868705c9d08f22696174a80a",
          "transcript_verified": "連泊中のお部屋は簡単な清掃をお願いします。",
          "url": "/media/16bbea6a092874cf6e0b0d9eb6e92c9210bfec7f868705c9d08f22696174a80a"
        },
        {
          "label": "review-fast 連泊のお部屋は簡単にお掃除してください。",
          "path": "scenes-jp-wh-01/fast-mix-v5/resort-housekeeping-shift.stayover.p3.mp3",
          "sha256": "19df0dec96d3a72e021e2ff0cbb4ca94ec027b5c74e873098e425d3efd9a5241",
          "transcript_verified": "連泊のお部屋は簡単にお掃除してください。",
          "url": "/media/19df0dec96d3a72e021e2ff0cbb4ca94ec027b5c74e873098e425d3efd9a5241"
        },
        {
          "label": "回應",
          "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.stayover.response.mp3",
          "sha256": "b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75",
          "transcript_verified": "分かりました。",
          "url": "/media/b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75"
        }
      ],
      "review_text": {
        "atlas": {
          "api_snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
          "candidate_ids": [],
          "candidate_word": {},
          "learning": "zh-ja",
          "status": "未查得候選；待針對本題查重並評估圖鑑相依，不宣稱不存在"
        },
        "evaluation_internal": {
          "action_result": "理解指示並按本店操作；僅示意，不執行現實操作。",
          "correct_choice_id": "a"
        },
        "learner_facing": {
          "en": {
            "after_feedback": "Tidy the stayover room briefly",
            "before": "The guest has agreed to let staff enter the room; your supervisor explains the cleaning plan.",
            "choices": [
              {
                "id": "a",
                "text": "Tidy the stayover room briefly"
              },
              {
                "id": "b",
                "text": "Prepare a new check-in"
              },
              {
                "id": "c",
                "text": "Stop replenishing supplies"
              }
            ]
          },
          "zh-Hans": {
            "after_feedback": "续住房间做简单整理",
            "before": "住客已同意员工进入房间；主管说明打扫安排。",
            "choices": [
              {
                "id": "a",
                "text": "续住房间做简单整理"
              },
              {
                "id": "b",
                "text": "先准备新的入住登记"
              },
              {
                "id": "c",
                "text": "停止补充备品"
              }
            ]
          },
          "zh-Hant": {
            "after_feedback": "續住房間做簡單整理",
            "before": "住客已同意員工進入房間；主管說明打掃安排。",
            "choices": [
              {
                "id": "a",
                "text": "續住房間做簡單整理"
              },
              {
                "id": "b",
                "text": "先準備新的入住登記"
              },
              {
                "id": "c",
                "text": "停止補充備品"
              }
            ]
          }
        },
        "meaning_zh_hant": "續住房間做簡單整理",
        "prompts": [
          {
            "ambience_path": null,
            "ambience_required": false,
            "audio_path": "audio-draft-v4/resort-housekeeping-shift.stayover.p1.mp3",
            "audio_sha256": "f213e626df0bd4d5b87f721564c1603d69ae2715fbe92458a64c0c004da8d211",
            "id": "resort-housekeeping-shift.stayover.p1",
            "role": "first",
            "speech_rate": "normal",
            "text": "連泊の部屋は簡単に整えてください。",
            "voice_locale": "ja-JP"
          },
          {
            "ambience_path": null,
            "ambience_required": false,
            "audio_path": "audio-draft-v4/resort-housekeeping-shift.stayover.p2.mp3",
            "audio_sha256": "16bbea6a092874cf6e0b0d9eb6e92c9210bfec7f868705c9d08f22696174a80a",
            "id": "resort-housekeeping-shift.stayover.p2",
            "role": "review",
            "speech_rate": "normal",
            "text": "連泊中のお部屋は簡単な清掃をお願いします。",
            "voice_locale": "ja-JP"
          },
          {
            "ambience_already_mixed": true,
            "ambience_path": "docs/content/scenes-three-audiences/final-mix-v1/beds/move.wav",
            "ambience_path_base": "project_root",
            "ambience_required": true,
            "ambience_sha256": "dc758f99156e9fab1a1700f718da66957a8e38ed7512c4cdc3b0ea2787935d89",
            "audio_path": "fast-mix-v5/resort-housekeeping-shift.stayover.p3.mp3",
            "audio_sha256": "19df0dec96d3a72e021e2ff0cbb4ca94ec027b5c74e873098e425d3efd9a5241",
            "id": "resort-housekeeping-shift.stayover.p3",
            "mixing_instructions": "audio_path 已含音床；不要重複疊加。音床路徑僅供來源與 hash 核對。",
            "processing_manifest": "fast-mix-v5-manifest.json",
            "processing_manifest_sha256": "fdf723aa5335f2c3b85fff76b4753c8f61ddb9da834ec881bcefc3908cd2f851",
            "role": "review-fast",
            "speech_rate": "乾人聲以 ffmpeg atempo=1.25 處理；相對其他問法的實際速度尚未主觀審聽。",
            "subjective_listening": "未進行",
            "text": "連泊のお部屋は簡単にお掃除してください。",
            "voice_locale": "ja-JP"
          }
        ],
        "question_id": "resort-housekeeping-shift.stayover",
        "response_audio_path": "audio-draft-v1/resort-housekeeping-shift.stayover.response.mp3",
        "response_audio_sha256": "b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75",
        "review": {
          "audio": "本機候選已製作、未主觀聽審；實際檔案依本版選用清單",
          "independent": "待審查",
          "native": "非制度類：獨立審查待完成；不聲稱已母語審稿"
        },
        "short_response": "分かりました。",
        "situation_internal": "續住房間已有住客同意入內整理。",
        "speaker": "主管",
        "work_time": {
          "draft": "未逐題計時",
          "review": "未進行",
          "rework": "已返工，未逐題計時"
        }
      },
      "warning": null,
      "source_version": "ffaea545459c242e08e6491ee362f3234a7d3fafa2576a3093bcd43d8236358e",
      "version_sha256": "8fc5c1d74addd92c6ea61e53f95e414b86ca229afd899fde1922f9daffcfa97b"
    },
    "data_sha256": "65bedaa3a91d893473c46d99f1d075de2970d3741150831b25f729523b4e6a10",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "46a2f1c95b47c6fff983f9e35781483235ffcbd95628a0cb8d9c8ec1cb60739c",
      "room.png": "689a657a80cef4f627545ac97db5b20ace11e319069aace08ab92ba146f5d024",
      "guest.png": "dcd2a775fc959ca57d6e3933a5230ecf9a246f6c10e827dd7522d28a13e18899",
      "index.html": "4b575052cd153bd08dd4f34bf3d3f2035aa9c9b776bb2546522bde37d58e1f3e",
      "app.js": "23630d03ac5063b55a487d92eca7494e744e508e6d1acbb4ee1d0513e135ee29",
      "data.json": "65bedaa3a91d893473c46d99f1d075de2970d3741150831b25f729523b4e6a10"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-resort-housekeeping-realistic-v1-review.json",
      "review_sha256": "27e6c9c0054258b43c0bfd6d419272550914d591e71ad0ab72e351c308b4cc45",
      "manifest": "docs/content/scenes-three-audiences/jp-resort-housekeeping-realistic-2026-12-04/manifest.json",
      "manifest_sha256": "3d69be8da134a1916dbb4199277c673228510be97d4927de1e0d7216b5e4b988",
      "question_id": "resort-housekeeping-shift.supplies",
      "version_sha256": "e009f1ec3c3c663f280af030ff53ed95eb4ecd61d630046c1119e9534e651a02",
      "source_version": "600a040561d26c311fa24fd744b086e58b10a7cad859309178a4ac4f47c62f31",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "resort-housekeeping-shift.supplies",
      "batch": "scenes-jp-wh-01",
      "context": {
        "en": {
          "after_feedback": "Replenish room amenities",
          "before": "You are preparing a guest room when your supervisor gives an instruction.",
          "choices": [
            {
              "id": "a",
              "text": "Replenish room amenities"
            },
            {
              "id": "b",
              "text": "Remove all amenities"
            },
            {
              "id": "c",
              "text": "Close the room"
            }
          ]
        },
        "zh-Hans": {
          "after_feedback": "补充客房备品",
          "before": "你正在整理客房，主管向你说明工作。",
          "choices": [
            {
              "id": "a",
              "text": "补充客房备品"
            },
            {
              "id": "b",
              "text": "撤走所有备品"
            },
            {
              "id": "c",
              "text": "关闭客房"
            }
          ]
        },
        "zh-Hant": {
          "after_feedback": "補充客房備品",
          "before": "你正在整理客房，主管向你說明工作。",
          "choices": [
            {
              "id": "a",
              "text": "補充客房備品"
            },
            {
              "id": "b",
              "text": "撤走所有備品"
            },
            {
              "id": "c",
              "text": "關閉客房"
            }
          ]
        }
      },
      "audio": [
        {
          "label": "first アメニティを補充してください。",
          "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.supplies.p1.mp3",
          "sha256": "4ce74b7364af6298d307a8a0b1b72a7575355efbccbc6ef9a4fa196b103a84db",
          "transcript_verified": "アメニティを補充してください。",
          "url": "/media/4ce74b7364af6298d307a8a0b1b72a7575355efbccbc6ef9a4fa196b103a84db"
        },
        {
          "label": "review 備品を補充しておいてください。",
          "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.supplies.p2.mp3",
          "sha256": "6692492421b97e800f8c0c6cc87a22a4deab544866f0a6032402bab917eb9871",
          "transcript_verified": "備品を補充しておいてください。",
          "url": "/media/6692492421b97e800f8c0c6cc87a22a4deab544866f0a6032402bab917eb9871"
        },
        {
          "label": "review-fast お部屋のアメニティを補充してください。",
          "path": "scenes-jp-wh-01/fast-mix-v5/resort-housekeeping-shift.supplies.p3.mp3",
          "sha256": "21e891e220aa0f23ef95d7da68da00ebe2a9e0c82ac6b3a2bffc56d36dc820c3",
          "transcript_verified": "お部屋のアメニティを補充してください。",
          "url": "/media/21e891e220aa0f23ef95d7da68da00ebe2a9e0c82ac6b3a2bffc56d36dc820c3"
        },
        {
          "label": "回應",
          "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.supplies.response.mp3",
          "sha256": "b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75",
          "transcript_verified": "分かりました。",
          "url": "/media/b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75"
        }
      ],
      "review_text": {
        "atlas": {
          "api_snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
          "candidate_ids": [],
          "candidate_word": {},
          "learning": "zh-ja",
          "status": "未查得候選；待針對本題查重並評估圖鑑相依，不宣稱不存在"
        },
        "evaluation_internal": {
          "action_result": "理解指示並按本店操作；僅示意，不執行現實操作。",
          "correct_choice_id": "a"
        },
        "learner_facing": {
          "en": {
            "after_feedback": "Replenish room amenities",
            "before": "You are preparing a guest room when your supervisor gives an instruction.",
            "choices": [
              {
                "id": "a",
                "text": "Replenish room amenities"
              },
              {
                "id": "b",
                "text": "Remove all amenities"
              },
              {
                "id": "c",
                "text": "Close the room"
              }
            ]
          },
          "zh-Hans": {
            "after_feedback": "补充客房备品",
            "before": "你正在整理客房，主管向你说明工作。",
            "choices": [
              {
                "id": "a",
                "text": "补充客房备品"
              },
              {
                "id": "b",
                "text": "撤走所有备品"
              },
              {
                "id": "c",
                "text": "关闭客房"
              }
            ]
          },
          "zh-Hant": {
            "after_feedback": "補充客房備品",
            "before": "你正在整理客房，主管向你說明工作。",
            "choices": [
              {
                "id": "a",
                "text": "補充客房備品"
              },
              {
                "id": "b",
                "text": "撤走所有備品"
              },
              {
                "id": "c",
                "text": "關閉客房"
              }
            ]
          }
        },
        "meaning_zh_hant": "補充客房備品",
        "prompts": [
          {
            "ambience_path": null,
            "ambience_required": false,
            "audio_path": "audio-draft-v1/resort-housekeeping-shift.supplies.p1.mp3",
            "audio_sha256": "4ce74b7364af6298d307a8a0b1b72a7575355efbccbc6ef9a4fa196b103a84db",
            "id": "resort-housekeeping-shift.supplies.p1",
            "role": "first",
            "speech_rate": "normal",
            "text": "アメニティを補充してください。",
            "voice_locale": "ja-JP"
          },
          {
            "ambience_path": null,
            "ambience_required": false,
            "audio_path": "audio-draft-v1/resort-housekeeping-shift.supplies.p2.mp3",
            "audio_sha256": "6692492421b97e800f8c0c6cc87a22a4deab544866f0a6032402bab917eb9871",
            "id": "resort-housekeeping-shift.supplies.p2",
            "role": "review",
            "speech_rate": "normal",
            "text": "備品を補充しておいてください。",
            "voice_locale": "ja-JP"
          },
          {
            "ambience_already_mixed": true,
            "ambience_path": "docs/content/scenes-three-audiences/final-mix-v1/beds/move.wav",
            "ambience_path_base": "project_root",
            "ambience_required": true,
            "ambience_sha256": "dc758f99156e9fab1a1700f718da66957a8e38ed7512c4cdc3b0ea2787935d89",
            "audio_path": "fast-mix-v5/resort-housekeeping-shift.supplies.p3.mp3",
            "audio_sha256": "21e891e220aa0f23ef95d7da68da00ebe2a9e0c82ac6b3a2bffc56d36dc820c3",
            "id": "resort-housekeeping-shift.supplies.p3",
            "mixing_instructions": "audio_path 已含音床；不要重複疊加。音床路徑僅供來源與 hash 核對。",
            "processing_manifest": "fast-mix-v5-manifest.json",
            "processing_manifest_sha256": "fdf723aa5335f2c3b85fff76b4753c8f61ddb9da834ec881bcefc3908cd2f851",
            "role": "review-fast",
            "speech_rate": "乾人聲以 ffmpeg atempo=1.25 處理；相對其他問法的實際速度尚未主觀審聽。",
            "subjective_listening": "未進行",
            "text": "お部屋のアメニティを補充してください。",
            "voice_locale": "ja-JP"
          }
        ],
        "question_id": "resort-housekeeping-shift.supplies",
        "response_audio_path": "audio-draft-v1/resort-housekeeping-shift.supplies.response.mp3",
        "response_audio_sha256": "b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75",
        "review": {
          "audio": "本機候選已製作、未主觀聽審；實際檔案依本版選用清單",
          "independent": "待審查",
          "native": "非制度類：獨立審查待完成；不聲稱已母語審稿"
        },
        "short_response": "分かりました。",
        "situation_internal": "你在客房內準備補充消耗品。",
        "speaker": "主管",
        "work_time": {
          "draft": "未逐題計時",
          "review": "未進行",
          "rework": "已返工，未逐題計時"
        }
      },
      "warning": null,
      "source_version": "600a040561d26c311fa24fd744b086e58b10a7cad859309178a4ac4f47c62f31",
      "version_sha256": "e009f1ec3c3c663f280af030ff53ed95eb4ecd61d630046c1119e9534e651a02"
    },
    "data_sha256": "65bedaa3a91d893473c46d99f1d075de2970d3741150831b25f729523b4e6a10",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "46a2f1c95b47c6fff983f9e35781483235ffcbd95628a0cb8d9c8ec1cb60739c",
      "room.png": "689a657a80cef4f627545ac97db5b20ace11e319069aace08ab92ba146f5d024",
      "guest.png": "dcd2a775fc959ca57d6e3933a5230ecf9a246f6c10e827dd7522d28a13e18899",
      "index.html": "4b575052cd153bd08dd4f34bf3d3f2035aa9c9b776bb2546522bde37d58e1f3e",
      "app.js": "23630d03ac5063b55a487d92eca7494e744e508e6d1acbb4ee1d0513e135ee29",
      "data.json": "65bedaa3a91d893473c46d99f1d075de2970d3741150831b25f729523b4e6a10"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-resort-housekeeping-realistic-v1-review.json",
      "review_sha256": "27e6c9c0054258b43c0bfd6d419272550914d591e71ad0ab72e351c308b4cc45",
      "manifest": "docs/content/scenes-three-audiences/jp-resort-housekeeping-realistic-2026-12-04/manifest.json",
      "manifest_sha256": "3d69be8da134a1916dbb4199277c673228510be97d4927de1e0d7216b5e4b988",
      "question_id": "resort-housekeeping-shift.futon",
      "version_sha256": "b0c994b448462472f35b7d040f67caa171c0649504e8d07833fe801923cdf65b",
      "source_version": "3e6d308fffb1275b5dba3ebb779b3b628243782834dcb1e243920b3b1b0d1e5c",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "resort-housekeeping-shift.futon",
      "batch": "scenes-jp-wh-01",
      "context": {
        "en": {
          "after_feedback": "Lay out the futon",
          "before": "The fictional inn uses futons; your supervisor gives an instruction.",
          "choices": [
            {
              "id": "a",
              "text": "Lay out the futon"
            },
            {
              "id": "b",
              "text": "Put the futon away"
            },
            {
              "id": "c",
              "text": "Clean the bath"
            }
          ]
        },
        "zh-Hans": {
          "after_feedback": "铺好布团",
          "before": "虚构旅馆使用日式布团；主管向你说明工作。",
          "choices": [
            {
              "id": "a",
              "text": "铺好布团"
            },
            {
              "id": "b",
              "text": "把布团收起"
            },
            {
              "id": "c",
              "text": "清洗浴缸"
            }
          ]
        },
        "zh-Hant": {
          "after_feedback": "鋪好布團",
          "before": "虛構旅館使用日式布團；主管向你說明工作。",
          "choices": [
            {
              "id": "a",
              "text": "鋪好布團"
            },
            {
              "id": "b",
              "text": "把布團收起"
            },
            {
              "id": "c",
              "text": "清洗浴缸"
            }
          ]
        }
      },
      "audio": [
        {
          "label": "first 布団を敷いてください。",
          "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.futon.p1.mp3",
          "sha256": "01583f30c3bdf4e879d80cf0c7b7c320807be051167d653ffe672cc7da14b721",
          "transcript_verified": "布団を敷いてください。",
          "url": "/media/01583f30c3bdf4e879d80cf0c7b7c320807be051167d653ffe672cc7da14b721"
        },
        {
          "label": "review お布団を敷いておいてください。",
          "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.futon.p2.mp3",
          "sha256": "51928c4904a2e44906cda8202c8e2433e2fbc610f25d0c857986be4a35d925f0",
          "transcript_verified": "お布団を敷いておいてください。",
          "url": "/media/51928c4904a2e44906cda8202c8e2433e2fbc610f25d0c857986be4a35d925f0"
        },
        {
          "label": "review-fast 布団を用意して敷いてください。",
          "path": "scenes-jp-wh-01/fast-mix-v5/resort-housekeeping-shift.futon.p3.mp3",
          "sha256": "c519d23a8e1db6f7b5444f563bf974e561eaab34355d036ea1cb2f4d92cb756d",
          "transcript_verified": "布団を用意して敷いてください。",
          "url": "/media/c519d23a8e1db6f7b5444f563bf974e561eaab34355d036ea1cb2f4d92cb756d"
        },
        {
          "label": "回應",
          "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.futon.response.mp3",
          "sha256": "d1bd05bbf3c69cede5813d595564b8334df05056c1b58782faeee6f16b0d5832",
          "transcript_verified": "分かりました。",
          "url": "/media/d1bd05bbf3c69cede5813d595564b8334df05056c1b58782faeee6f16b0d5832"
        }
      ],
      "review_text": {
        "atlas": {
          "api_snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
          "candidate_ids": [
            "futon"
          ],
          "candidate_word": {
            "futon": "布団"
          },
          "learning": "zh-ja",
          "status": "候選，須獨立審核詞義和圖像"
        },
        "evaluation_internal": {
          "action_result": "理解指示並按本店操作；僅示意，不執行現實操作。",
          "correct_choice_id": "a"
        },
        "learner_facing": {
          "en": {
            "after_feedback": "Lay out the futon",
            "before": "The fictional inn uses futons; your supervisor gives an instruction.",
            "choices": [
              {
                "id": "a",
                "text": "Lay out the futon"
              },
              {
                "id": "b",
                "text": "Put the futon away"
              },
              {
                "id": "c",
                "text": "Clean the bath"
              }
            ]
          },
          "zh-Hans": {
            "after_feedback": "铺好布团",
            "before": "虚构旅馆使用日式布团；主管向你说明工作。",
            "choices": [
              {
                "id": "a",
                "text": "铺好布团"
              },
              {
                "id": "b",
                "text": "把布团收起"
              },
              {
                "id": "c",
                "text": "清洗浴缸"
              }
            ]
          },
          "zh-Hant": {
            "after_feedback": "鋪好布團",
            "before": "虛構旅館使用日式布團；主管向你說明工作。",
            "choices": [
              {
                "id": "a",
                "text": "鋪好布團"
              },
              {
                "id": "b",
                "text": "把布團收起"
              },
              {
                "id": "c",
                "text": "清洗浴缸"
              }
            ]
          }
        },
        "meaning_zh_hant": "鋪好布團",
        "prompts": [
          {
            "ambience_path": null,
            "ambience_required": false,
            "audio_path": "audio-draft-v1/resort-housekeeping-shift.futon.p1.mp3",
            "audio_sha256": "01583f30c3bdf4e879d80cf0c7b7c320807be051167d653ffe672cc7da14b721",
            "id": "resort-housekeeping-shift.futon.p1",
            "role": "first",
            "speech_rate": "normal",
            "text": "布団を敷いてください。",
            "voice_locale": "ja-JP"
          },
          {
            "ambience_path": null,
            "ambience_required": false,
            "audio_path": "audio-draft-v1/resort-housekeeping-shift.futon.p2.mp3",
            "audio_sha256": "51928c4904a2e44906cda8202c8e2433e2fbc610f25d0c857986be4a35d925f0",
            "id": "resort-housekeeping-shift.futon.p2",
            "role": "review",
            "speech_rate": "normal",
            "text": "お布団を敷いておいてください。",
            "voice_locale": "ja-JP"
          },
          {
            "ambience_already_mixed": true,
            "ambience_path": "docs/content/scenes-three-audiences/final-mix-v1/beds/move.wav",
            "ambience_path_base": "project_root",
            "ambience_required": true,
            "ambience_sha256": "dc758f99156e9fab1a1700f718da66957a8e38ed7512c4cdc3b0ea2787935d89",
            "audio_path": "fast-mix-v5/resort-housekeeping-shift.futon.p3.mp3",
            "audio_sha256": "c519d23a8e1db6f7b5444f563bf974e561eaab34355d036ea1cb2f4d92cb756d",
            "id": "resort-housekeeping-shift.futon.p3",
            "mixing_instructions": "audio_path 已含音床；不要重複疊加。音床路徑僅供來源與 hash 核對。",
            "processing_manifest": "fast-mix-v5-manifest.json",
            "processing_manifest_sha256": "fdf723aa5335f2c3b85fff76b4753c8f61ddb9da834ec881bcefc3908cd2f851",
            "role": "review-fast",
            "speech_rate": "乾人聲以 ffmpeg atempo=1.25 處理；相對其他問法的實際速度尚未主觀審聽。",
            "subjective_listening": "未進行",
            "text": "布団を用意して敷いてください。",
            "voice_locale": "ja-JP"
          }
        ],
        "question_id": "resort-housekeeping-shift.futon",
        "response_audio_path": "audio-draft-v1/resort-housekeeping-shift.futon.response.mp3",
        "response_audio_sha256": "d1bd05bbf3c69cede5813d595564b8334df05056c1b58782faeee6f16b0d5832",
        "review": {
          "audio": "本機候選已製作、未主觀聽審；實際檔案依本版選用清單",
          "independent": "待審查",
          "native": "非制度類：獨立審查待完成；不聲稱已母語審稿"
        },
        "short_response": "分かりました。",
        "situation_internal": "虛構旅館以日式布團鋪床。",
        "speaker": "主管",
        "work_time": {
          "draft": "未逐題計時",
          "review": "未進行",
          "rework": "已返工，未逐題計時"
        }
      },
      "warning": null,
      "source_version": "3e6d308fffb1275b5dba3ebb779b3b628243782834dcb1e243920b3b1b0d1e5c",
      "version_sha256": "b0c994b448462472f35b7d040f67caa171c0649504e8d07833fe801923cdf65b"
    },
    "data_sha256": "65bedaa3a91d893473c46d99f1d075de2970d3741150831b25f729523b4e6a10",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "46a2f1c95b47c6fff983f9e35781483235ffcbd95628a0cb8d9c8ec1cb60739c",
      "room.png": "689a657a80cef4f627545ac97db5b20ace11e319069aace08ab92ba146f5d024",
      "guest.png": "dcd2a775fc959ca57d6e3933a5230ecf9a246f6c10e827dd7522d28a13e18899",
      "index.html": "4b575052cd153bd08dd4f34bf3d3f2035aa9c9b776bb2546522bde37d58e1f3e",
      "app.js": "23630d03ac5063b55a487d92eca7494e744e508e6d1acbb4ee1d0513e135ee29",
      "data.json": "65bedaa3a91d893473c46d99f1d075de2970d3741150831b25f729523b4e6a10"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-resort-housekeeping-realistic-v1-review.json",
      "review_sha256": "27e6c9c0054258b43c0bfd6d419272550914d591e71ad0ab72e351c308b4cc45",
      "manifest": "docs/content/scenes-three-audiences/jp-resort-housekeeping-realistic-2026-12-04/manifest.json",
      "manifest_sha256": "3d69be8da134a1916dbb4199277c673228510be97d4927de1e0d7216b5e4b988",
      "question_id": "resort-housekeeping-shift.towel",
      "version_sha256": "eb9a2ca19ec48066debb39f33c79594787522313612f0816d3c344aeea2d78c4",
      "source_version": "b5754a02290437be2da3a46d2c509da044022c66871433342acb0409afbc45b5",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "resort-housekeeping-shift.towel",
      "batch": "scenes-jp-wh-01",
      "context": {
        "en": {
          "after_feedback": "Bring one more towel",
          "before": "You meet a guest at the room door.",
          "choices": [
            {
              "id": "a",
              "text": "Bring one more towel"
            },
            {
              "id": "b",
              "text": "Take away all towels"
            },
            {
              "id": "c",
              "text": "Bring two more towels"
            }
          ]
        },
        "zh-Hans": {
          "after_feedback": "再给一条毛巾",
          "before": "你在房门口遇到房客。",
          "choices": [
            {
              "id": "a",
              "text": "再给一条毛巾"
            },
            {
              "id": "b",
              "text": "拿走所有毛巾"
            },
            {
              "id": "c",
              "text": "再给两条毛巾"
            }
          ]
        },
        "zh-Hant": {
          "after_feedback": "再給一條毛巾",
          "before": "你在房門口遇到房客。",
          "choices": [
            {
              "id": "a",
              "text": "再給一條毛巾"
            },
            {
              "id": "b",
              "text": "拿走所有毛巾"
            },
            {
              "id": "c",
              "text": "再給兩條毛巾"
            }
          ]
        }
      },
      "audio": [
        {
          "label": "first タオルをもう一枚ください。",
          "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.towel.p1.mp3",
          "sha256": "77cdd9fb5a9323d3c6e47856310d999733290b904a50d95ed8cb88a7429a2a81",
          "transcript_verified": "タオルをもう一枚ください。",
          "url": "/media/77cdd9fb5a9323d3c6e47856310d999733290b904a50d95ed8cb88a7429a2a81"
        },
        {
          "label": "review タオルを一枚追加でお願いします。",
          "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.towel.p2.mp3",
          "sha256": "0b798f6b133fb2bbc212ef28e91e79d2d4f3d5cbb5edde6812e65fef22cecf8e",
          "transcript_verified": "タオルを一枚追加でお願いします。",
          "url": "/media/0b798f6b133fb2bbc212ef28e91e79d2d4f3d5cbb5edde6812e65fef22cecf8e"
        },
        {
          "label": "review-fast タオルをもう一枚いただけますか。",
          "path": "scenes-jp-wh-01/fast-mix-v5/resort-housekeeping-shift.towel.p3.mp3",
          "sha256": "68cc0e643a8c604ea227ca7f6ed29420f7c2f3d8752d771e7bf3be3fe0e0d9f2",
          "transcript_verified": "タオルをもう一枚いただけますか。",
          "url": "/media/68cc0e643a8c604ea227ca7f6ed29420f7c2f3d8752d771e7bf3be3fe0e0d9f2"
        },
        {
          "label": "回應",
          "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.towel.response.mp3",
          "sha256": "7a52d3224b6ad11a984ee4dfee397af66a2c3d9cf22c831fb47723e6459c95e4",
          "transcript_verified": "かしこまりました。",
          "url": "/media/7a52d3224b6ad11a984ee4dfee397af66a2c3d9cf22c831fb47723e6459c95e4"
        }
      ],
      "review_text": {
        "atlas": {
          "api_snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
          "candidate_ids": [
            "towel"
          ],
          "candidate_word": {
            "towel": "タオル"
          },
          "learning": "zh-ja",
          "status": "候選，須獨立審核詞義和圖像"
        },
        "evaluation_internal": {
          "action_result": "理解指示並按本店操作；僅示意，不執行現實操作。",
          "correct_choice_id": "a"
        },
        "learner_facing": {
          "en": {
            "after_feedback": "Bring one more towel",
            "before": "You meet a guest at the room door.",
            "choices": [
              {
                "id": "a",
                "text": "Bring one more towel"
              },
              {
                "id": "b",
                "text": "Take away all towels"
              },
              {
                "id": "c",
                "text": "Bring two more towels"
              }
            ]
          },
          "zh-Hans": {
            "after_feedback": "再给一条毛巾",
            "before": "你在房门口遇到房客。",
            "choices": [
              {
                "id": "a",
                "text": "再给一条毛巾"
              },
              {
                "id": "b",
                "text": "拿走所有毛巾"
              },
              {
                "id": "c",
                "text": "再给两条毛巾"
              }
            ]
          },
          "zh-Hant": {
            "after_feedback": "再給一條毛巾",
            "before": "你在房門口遇到房客。",
            "choices": [
              {
                "id": "a",
                "text": "再給一條毛巾"
              },
              {
                "id": "b",
                "text": "拿走所有毛巾"
              },
              {
                "id": "c",
                "text": "再給兩條毛巾"
              }
            ]
          }
        },
        "meaning_zh_hant": "再給一條毛巾",
        "prompts": [
          {
            "ambience_path": null,
            "ambience_required": false,
            "audio_path": "audio-draft-v1/resort-housekeeping-shift.towel.p1.mp3",
            "audio_sha256": "77cdd9fb5a9323d3c6e47856310d999733290b904a50d95ed8cb88a7429a2a81",
            "id": "resort-housekeeping-shift.towel.p1",
            "role": "first",
            "speech_rate": "normal",
            "text": "タオルをもう一枚ください。",
            "voice_locale": "ja-JP"
          },
          {
            "ambience_path": null,
            "ambience_required": false,
            "audio_path": "audio-draft-v1/resort-housekeeping-shift.towel.p2.mp3",
            "audio_sha256": "0b798f6b133fb2bbc212ef28e91e79d2d4f3d5cbb5edde6812e65fef22cecf8e",
            "id": "resort-housekeeping-shift.towel.p2",
            "role": "review",
            "speech_rate": "normal",
            "text": "タオルを一枚追加でお願いします。",
            "voice_locale": "ja-JP"
          },
          {
            "ambience_already_mixed": true,
            "ambience_path": "docs/content/scenes-three-audiences/final-mix-v1/beds/move.wav",
            "ambience_path_base": "project_root",
            "ambience_required": true,
            "ambience_sha256": "dc758f99156e9fab1a1700f718da66957a8e38ed7512c4cdc3b0ea2787935d89",
            "audio_path": "fast-mix-v5/resort-housekeeping-shift.towel.p3.mp3",
            "audio_sha256": "68cc0e643a8c604ea227ca7f6ed29420f7c2f3d8752d771e7bf3be3fe0e0d9f2",
            "id": "resort-housekeeping-shift.towel.p3",
            "mixing_instructions": "audio_path 已含音床；不要重複疊加。音床路徑僅供來源與 hash 核對。",
            "processing_manifest": "fast-mix-v5-manifest.json",
            "processing_manifest_sha256": "fdf723aa5335f2c3b85fff76b4753c8f61ddb9da834ec881bcefc3908cd2f851",
            "role": "review-fast",
            "speech_rate": "乾人聲以 ffmpeg atempo=1.25 處理；相對其他問法的實際速度尚未主觀審聽。",
            "subjective_listening": "未進行",
            "text": "タオルをもう一枚いただけますか。",
            "voice_locale": "ja-JP"
          }
        ],
        "question_id": "resort-housekeeping-shift.towel",
        "response_audio_path": "audio-draft-v1/resort-housekeeping-shift.towel.response.mp3",
        "response_audio_sha256": "7a52d3224b6ad11a984ee4dfee397af66a2c3d9cf22c831fb47723e6459c95e4",
        "review": {
          "audio": "本機候選已製作、未主觀聽審；實際檔案依本版選用清單",
          "independent": "待審查",
          "native": "非制度類：獨立審查待完成；不聲稱已母語審稿"
        },
        "short_response": "かしこまりました。",
        "situation_internal": "房客正在房門口，需要多一條毛巾。",
        "speaker": "房客",
        "work_time": {
          "draft": "未逐題計時",
          "review": "未進行",
          "rework": "已返工，未逐題計時"
        }
      },
      "warning": null,
      "source_version": "b5754a02290437be2da3a46d2c509da044022c66871433342acb0409afbc45b5",
      "version_sha256": "eb9a2ca19ec48066debb39f33c79594787522313612f0816d3c344aeea2d78c4"
    },
    "data_sha256": "65bedaa3a91d893473c46d99f1d075de2970d3741150831b25f729523b4e6a10",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "46a2f1c95b47c6fff983f9e35781483235ffcbd95628a0cb8d9c8ec1cb60739c",
      "room.png": "689a657a80cef4f627545ac97db5b20ace11e319069aace08ab92ba146f5d024",
      "guest.png": "dcd2a775fc959ca57d6e3933a5230ecf9a246f6c10e827dd7522d28a13e18899",
      "index.html": "4b575052cd153bd08dd4f34bf3d3f2035aa9c9b776bb2546522bde37d58e1f3e",
      "app.js": "23630d03ac5063b55a487d92eca7494e744e508e6d1acbb4ee1d0513e135ee29",
      "data.json": "65bedaa3a91d893473c46d99f1d075de2970d3741150831b25f729523b4e6a10"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-resort-housekeeping-realistic-v1-review.json",
      "review_sha256": "27e6c9c0054258b43c0bfd6d419272550914d591e71ad0ab72e351c308b4cc45",
      "manifest": "docs/content/scenes-three-audiences/jp-resort-housekeeping-realistic-2026-12-04/manifest.json",
      "manifest_sha256": "3d69be8da134a1916dbb4199277c673228510be97d4927de1e0d7216b5e4b988",
      "question_id": "resort-housekeeping-shift.bath",
      "version_sha256": "6b578aad139128179eb1c9126a085c0f1fae4eb8453a4e66c4b69f5ea4496526",
      "source_version": "5f509d3e579b5ff99a91c2cf8618700885a1cc18fd1fcb2c89660436c41fae95",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "resort-housekeeping-shift.bath",
      "batch": "scenes-jp-wh-01",
      "context": {
        "en": "You are working at a fictional inn. A guest speaks.",
        "zh-Hans": "你在虚构旅馆工作，客人开始说话。",
        "zh-Hant": "你在虛構旅館工作，房客開始說話。"
      },
      "audio": [
        {
          "label": "first 大浴場は何時までですか。",
          "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.bath.p1.mp3",
          "sha256": "23f1e756d6c43460ea845037a559facc4b539bd82e59a5b52e27e3fccbde2d49",
          "transcript_verified": "大浴場は何時までですか。",
          "url": "/media/23f1e756d6c43460ea845037a559facc4b539bd82e59a5b52e27e3fccbde2d49"
        },
        {
          "label": "review 大浴場は何時まで使えますか。",
          "path": "scenes-jp-wh-01/audio-draft-v4/resort-housekeeping-shift.bath.p2.mp3",
          "sha256": "86d12f3ebe131dd96f7abc81258acf05f648f2b4ae081dfea9b0eb34e0eebfea",
          "transcript_verified": "大浴場は何時まで使えますか。",
          "url": "/media/86d12f3ebe131dd96f7abc81258acf05f648f2b4ae081dfea9b0eb34e0eebfea"
        },
        {
          "label": "review-fast 大浴場は何時まで利用できますか。",
          "path": "scenes-jp-wh-01/fast-mix-v5/resort-housekeeping-shift.bath.p3.mp3",
          "sha256": "3501561994bf0e462def54d50ebe203249737e16662370a72f53fe5e864e33e7",
          "transcript_verified": "大浴場は何時まで利用できますか。",
          "url": "/media/3501561994bf0e462def54d50ebe203249737e16662370a72f53fe5e864e33e7"
        },
        {
          "label": "回應",
          "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.bath.response.mp3",
          "sha256": "6767c0c472636682ca7d30b6bd816279681c683cb823f5e0f361f5a6d9294d03",
          "transcript_verified": "二十三時までです。",
          "url": "/media/6767c0c472636682ca7d30b6bd816279681c683cb823f5e0f361f5a6d9294d03"
        }
      ],
      "review_text": {
        "三種問法": [
          "大浴場は何時までですか。",
          "大浴場は何時まで使えますか。",
          "大浴場は何時まで利用できますか。"
        ],
        "原題資料": {
          "atlas": {
            "api_snapshot_sha256": "7282102ae39b2c5275930faea116091e9db2ebb94b3167b4de1ab83bd7d9d530",
            "candidate_ids": [],
            "candidate_word": {},
            "learning": "zh-ja",
            "status": "未查得候選；待針對本題查重並評估圖鑑相依，不宣稱不存在"
          },
          "evaluation_internal": {
            "action_result": "理解指示並按本店操作；僅示意，不執行現實操作。",
            "correct_choice_id": "a"
          },
          "learner_facing": {
            "en": {
              "after_feedback": "The guest asks when the communal bath closes",
              "before": "At the fictional inn, your staff card shows that the communal bath closes at 23:00 today.",
              "choices": [
                {
                  "id": "a",
                  "text": "The guest asks when the communal bath closes"
                },
                {
                  "id": "b",
                  "text": "The guest asks where the communal bath is"
                },
                {
                  "id": "c",
                  "text": "The guest asks when breakfast starts"
                }
              ]
            },
            "zh-Hans": {
              "after_feedback": "房客询问大浴场开放到何时",
              "before": "虚构旅馆今日大浴场开到二十三时；员工工作卡显示该时间。",
              "choices": [
                {
                  "id": "a",
                  "text": "房客询问大浴场开放到何时"
                },
                {
                  "id": "b",
                  "text": "房客询问大浴场在哪里"
                },
                {
                  "id": "c",
                  "text": "房客询问早餐何时开始"
                }
              ]
            },
            "zh-Hant": {
              "after_feedback": "房客詢問大浴場開放到何時",
              "before": "虛構旅館今日大浴場開到二十三時；員工工作卡顯示該時間。",
              "choices": [
                {
                  "id": "a",
                  "text": "房客詢問大浴場開放到何時"
                },
                {
                  "id": "b",
                  "text": "房客詢問大浴場在哪裡"
                },
                {
                  "id": "c",
                  "text": "房客詢問早餐何時開始"
                }
              ]
            }
          },
          "meaning_zh_hant": "房客詢問大浴場開放到何時",
          "prompts": [
            {
              "ambience_path": null,
              "ambience_required": false,
              "audio_path": "audio-draft-v1/resort-housekeeping-shift.bath.p1.mp3",
              "audio_sha256": "23f1e756d6c43460ea845037a559facc4b539bd82e59a5b52e27e3fccbde2d49",
              "id": "resort-housekeeping-shift.bath.p1",
              "role": "first",
              "speech_rate": "normal",
              "text": "大浴場は何時までですか。",
              "voice_locale": "ja-JP"
            },
            {
              "ambience_path": null,
              "ambience_required": false,
              "audio_path": "audio-draft-v4/resort-housekeeping-shift.bath.p2.mp3",
              "audio_sha256": "86d12f3ebe131dd96f7abc81258acf05f648f2b4ae081dfea9b0eb34e0eebfea",
              "id": "resort-housekeeping-shift.bath.p2",
              "role": "review",
              "speech_rate": "normal",
              "text": "大浴場は何時まで使えますか。",
              "voice_locale": "ja-JP"
            },
            {
              "ambience_already_mixed": true,
              "ambience_path": "docs/content/scenes-three-audiences/final-mix-v1/beds/move.wav",
              "ambience_path_base": "project_root",
              "ambience_required": true,
              "ambience_sha256": "dc758f99156e9fab1a1700f718da66957a8e38ed7512c4cdc3b0ea2787935d89",
              "audio_path": "fast-mix-v5/resort-housekeeping-shift.bath.p3.mp3",
              "audio_sha256": "3501561994bf0e462def54d50ebe203249737e16662370a72f53fe5e864e33e7",
              "id": "resort-housekeeping-shift.bath.p3",
              "mixing_instructions": "audio_path 已含音床；不要重複疊加。音床路徑僅供來源與 hash 核對。",
              "processing_manifest": "fast-mix-v5-manifest.json",
              "processing_manifest_sha256": "fdf723aa5335f2c3b85fff76b4753c8f61ddb9da834ec881bcefc3908cd2f851",
              "role": "review-fast",
              "speech_rate": "乾人聲以 ffmpeg atempo=1.25 處理；相對其他問法的實際速度尚未主觀審聽。",
              "subjective_listening": "未進行",
              "text": "大浴場は何時まで利用できますか。",
              "voice_locale": "ja-JP"
            }
          ],
          "question_id": "resort-housekeeping-shift.bath",
          "response_audio_path": "audio-draft-v1/resort-housekeeping-shift.bath.response.mp3",
          "response_audio_sha256": "6767c0c472636682ca7d30b6bd816279681c683cb823f5e0f361f5a6d9294d03",
          "review": {
            "audio": "本機候選已製作、未主觀聽審；實際檔案依本版選用清單",
            "independent": "待審查",
            "native": "非制度類：獨立審查待完成；不聲稱已母語審稿"
          },
          "short_response": "二十三時までです。",
          "situation_internal": "虛構旅館今日大浴場開到二十三時；前提顯示員工工作卡。",
          "speaker": "房客",
          "work_time": {
            "draft": "未逐題計時",
            "review": "未進行",
            "rework": "已返工，未逐題計時"
          }
        },
        "答後個案與回應": {
          "en": {
            "action": "",
            "after_example": "At the fictional inn, your staff card shows that the communal bath closes at 23:00 today.",
            "before": "You are working at a fictional inn. A guest speaks.",
            "correct_feedback": "The guest asks when the communal bath closes",
            "original_context": "At the fictional inn, your staff card shows that the communal bath closes at 23:00 today.",
            "response": "二十三時までです。"
          },
          "zh-Hans": {
            "action": "",
            "after_example": "虚构旅馆今日大浴场开到二十三时；员工工作卡显示该时间。",
            "before": "你在虚构旅馆工作，客人开始说话。",
            "correct_feedback": "房客询问大浴场开放到何时",
            "original_context": "虚构旅馆今日大浴场开到二十三时；员工工作卡显示该时间。",
            "response": "二十三時までです。"
          },
          "zh-Hant": {
            "action": "",
            "after_example": "虛構旅館今日大浴場開到二十三時；員工工作卡顯示該時間。",
            "before": "你在虛構旅館工作，房客開始說話。",
            "correct_feedback": "房客詢問大浴場開放到何時",
            "original_context": "虛構旅館今日大浴場開到二十三時；員工工作卡顯示該時間。",
            "response": "二十三時までです。"
          }
        },
        "解說": {
          "en": "The guest asks when the communal bath closes",
          "zh-Hans": "房客询问大浴场开放到何时",
          "zh-Hant": "房客詢問大浴場開放到何時"
        },
        "選項": [
          "房客詢問大浴場開放到何時 / 房客詢問大浴場在哪裡 / 房客詢問早餐何時開始",
          "房客询问大浴场开放到何时 / 房客询问大浴场在哪里 / 房客询问早餐何时开始",
          "The guest asks when the communal bath closes / The guest asks where the communal bath is / The guest asks when breakfast starts"
        ]
      },
      "warning": null,
      "source_version": "5f509d3e579b5ff99a91c2cf8618700885a1cc18fd1fcb2c89660436c41fae95",
      "version_sha256": "6b578aad139128179eb1c9126a085c0f1fae4eb8453a4e66c4b69f5ea4496526"
    },
    "data_sha256": "65bedaa3a91d893473c46d99f1d075de2970d3741150831b25f729523b4e6a10",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "46a2f1c95b47c6fff983f9e35781483235ffcbd95628a0cb8d9c8ec1cb60739c",
      "room.png": "689a657a80cef4f627545ac97db5b20ace11e319069aace08ab92ba146f5d024",
      "guest.png": "dcd2a775fc959ca57d6e3933a5230ecf9a246f6c10e827dd7522d28a13e18899",
      "index.html": "4b575052cd153bd08dd4f34bf3d3f2035aa9c9b776bb2546522bde37d58e1f3e",
      "app.js": "23630d03ac5063b55a487d92eca7494e744e508e6d1acbb4ee1d0513e135ee29",
      "data.json": "65bedaa3a91d893473c46d99f1d075de2970d3741150831b25f729523b4e6a10"
    }
  }
]
```

## 12/03 同版題級原始收件

逐題固定來源、版本、原始匯出及同版狀態；原件 SHA `a712c6d8bfa5a8ce15126dc15db92fc8657193b2a502d2c41eb5cf0d824101c5`、清冊 SHA `6c566afc5df7f5835ad77f1e94d08185a4f93f83109efb5a6eb2ebb0cb19332f`、8766 快照 SHA `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。可採用僅限原題級及該版，未記逐語檢視；僅舊版表示此快照未見同版收件，不代表未審或拒絕。較新收件可覆蓋此歷史狀態，不能倒退套用；引用媒體雜湊不等於新增音訊採用或可重用權利。

```json
[
  {
    "question_id": "resort-housekeeping-shift.checkout",
    "batch": "scenes-jp-wh-01",
    "source_path": "scenes-jp-wh-01/draft-v9.json",
    "source_sha256": "7cc0deb553819a4a00dc8c35bf36b082d0ab5017d86a3995f16e34901278c36c",
    "version_sha256": "5f2d63124d808f7a700494349e5d362dc68b745da5cf1bb4a3f4db8332622340",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-wh-01",
        "question_id": "resort-housekeeping-shift.checkout",
        "version_sha256": "5f2d63124d808f7a700494349e5d362dc68b745da5cf1bb4a3f4db8332622340",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:18:32.729Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "first チェックアウトした部屋から掃除してください。",
        "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.checkout.p1.mp3",
        "sha256": "fcfe640a175dfe649e8b2f43e22f3445dafe691cc18bd53fcf96628c2ddb41b1",
        "actual_sha256": "fcfe640a175dfe649e8b2f43e22f3445dafe691cc18bd53fcf96628c2ddb41b1",
        "match": true
      },
      {
        "kind": "audio",
        "label": "review チェックアウト済みの部屋を先に清掃してください。",
        "path": "scenes-jp-wh-01/audio-draft-v4/resort-housekeeping-shift.checkout.p2.mp3",
        "sha256": "4388a56f36e585e8fff4354a2f097db287af621298991e3e48db3c833b6c0ab8",
        "actual_sha256": "4388a56f36e585e8fff4354a2f097db287af621298991e3e48db3c833b6c0ab8",
        "match": true
      },
      {
        "kind": "audio",
        "label": "review-fast まずチェックアウト後の部屋を掃除してください。",
        "path": "scenes-jp-wh-01/fast-mix-v5/resort-housekeeping-shift.checkout.p3.mp3",
        "sha256": "2c8cb01faa50e9f7205970faa26a8e57db23f284c2381fb131166a038fa28b51",
        "actual_sha256": "2c8cb01faa50e9f7205970faa26a8e57db23f284c2381fb131166a038fa28b51",
        "match": true
      },
      {
        "kind": "audio",
        "label": "回應",
        "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.checkout.response.mp3",
        "sha256": "b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75",
        "actual_sha256": "b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.checkout.zh-Hant.svg",
        "sha256": "e65214a78536b26f89c3f31f84013a12ce0f7cd5b808a10611ebbd5e6b983a76",
        "actual_sha256": "e65214a78536b26f89c3f31f84013a12ce0f7cd5b808a10611ebbd5e6b983a76",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.checkout.zh-Hant.svg",
        "sha256": "269d595579e2ff882bee4e67437f6b4cdb273064bc780f9c608ef686f20a5ffd",
        "actual_sha256": "269d595579e2ff882bee4e67437f6b4cdb273064bc780f9c608ef686f20a5ffd",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.checkout.zh-Hans.svg",
        "sha256": "369c6197c25382f0c020ede4f6f992e190cc1e58e403d1364f98e00efcb40216",
        "actual_sha256": "369c6197c25382f0c020ede4f6f992e190cc1e58e403d1364f98e00efcb40216",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.checkout.zh-Hans.svg",
        "sha256": "d1327b093386e290a938f985856e1311adfb455995465ba029097cabcdb5fcef",
        "actual_sha256": "d1327b093386e290a938f985856e1311adfb455995465ba029097cabcdb5fcef",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 en",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.checkout.en.svg",
        "sha256": "6837d033a919e6efe3c51907bdf133f12746879b527cb1056fed754834e894f9",
        "actual_sha256": "6837d033a919e6efe3c51907bdf133f12746879b527cb1056fed754834e894f9",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.checkout.en.svg",
        "sha256": "6650fdda684eb55aedbbe20afa38c8bd7e22c3279bbf1d8d9f020e41366a6d71",
        "actual_sha256": "6650fdda684eb55aedbbe20afa38c8bd7e22c3279bbf1d8d9f020e41366a6d71",
        "match": true
      }
    ]
  },
  {
    "question_id": "resort-housekeeping-shift.stayover",
    "batch": "scenes-jp-wh-01",
    "source_path": "scenes-jp-wh-01/draft-v9.json",
    "source_sha256": "7cc0deb553819a4a00dc8c35bf36b082d0ab5017d86a3995f16e34901278c36c",
    "version_sha256": "ffaea545459c242e08e6491ee362f3234a7d3fafa2576a3093bcd43d8236358e",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-wh-01",
        "question_id": "resort-housekeeping-shift.stayover",
        "version_sha256": "ffaea545459c242e08e6491ee362f3234a7d3fafa2576a3093bcd43d8236358e",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:18:42.329Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "first 連泊の部屋は簡単に整えてください。",
        "path": "scenes-jp-wh-01/audio-draft-v4/resort-housekeeping-shift.stayover.p1.mp3",
        "sha256": "f213e626df0bd4d5b87f721564c1603d69ae2715fbe92458a64c0c004da8d211",
        "actual_sha256": "f213e626df0bd4d5b87f721564c1603d69ae2715fbe92458a64c0c004da8d211",
        "match": true
      },
      {
        "kind": "audio",
        "label": "review 連泊中のお部屋は簡単な清掃をお願いします。",
        "path": "scenes-jp-wh-01/audio-draft-v4/resort-housekeeping-shift.stayover.p2.mp3",
        "sha256": "16bbea6a092874cf6e0b0d9eb6e92c9210bfec7f868705c9d08f22696174a80a",
        "actual_sha256": "16bbea6a092874cf6e0b0d9eb6e92c9210bfec7f868705c9d08f22696174a80a",
        "match": true
      },
      {
        "kind": "audio",
        "label": "review-fast 連泊のお部屋は簡単にお掃除してください。",
        "path": "scenes-jp-wh-01/fast-mix-v5/resort-housekeeping-shift.stayover.p3.mp3",
        "sha256": "19df0dec96d3a72e021e2ff0cbb4ca94ec027b5c74e873098e425d3efd9a5241",
        "actual_sha256": "19df0dec96d3a72e021e2ff0cbb4ca94ec027b5c74e873098e425d3efd9a5241",
        "match": true
      },
      {
        "kind": "audio",
        "label": "回應",
        "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.stayover.response.mp3",
        "sha256": "b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75",
        "actual_sha256": "b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.stayover.zh-Hant.svg",
        "sha256": "e65214a78536b26f89c3f31f84013a12ce0f7cd5b808a10611ebbd5e6b983a76",
        "actual_sha256": "e65214a78536b26f89c3f31f84013a12ce0f7cd5b808a10611ebbd5e6b983a76",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.stayover.zh-Hant.svg",
        "sha256": "bcf4a7b0a36090c2cc9358d64323715e09fea3cc060a312403bb319cdb3c29c3",
        "actual_sha256": "bcf4a7b0a36090c2cc9358d64323715e09fea3cc060a312403bb319cdb3c29c3",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.stayover.zh-Hans.svg",
        "sha256": "369c6197c25382f0c020ede4f6f992e190cc1e58e403d1364f98e00efcb40216",
        "actual_sha256": "369c6197c25382f0c020ede4f6f992e190cc1e58e403d1364f98e00efcb40216",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.stayover.zh-Hans.svg",
        "sha256": "698bb0d640b0916bdc78b7ffcb9e37379364361230440ad03a287b1fe618d7ba",
        "actual_sha256": "698bb0d640b0916bdc78b7ffcb9e37379364361230440ad03a287b1fe618d7ba",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 en",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.stayover.en.svg",
        "sha256": "6837d033a919e6efe3c51907bdf133f12746879b527cb1056fed754834e894f9",
        "actual_sha256": "6837d033a919e6efe3c51907bdf133f12746879b527cb1056fed754834e894f9",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.stayover.en.svg",
        "sha256": "de136b2aca8cc698814028587ec23f8828bbcffc50f71a0202fb5729fb4e9a9b",
        "actual_sha256": "de136b2aca8cc698814028587ec23f8828bbcffc50f71a0202fb5729fb4e9a9b",
        "match": true
      }
    ]
  },
  {
    "question_id": "resort-housekeeping-shift.supplies",
    "batch": "scenes-jp-wh-01",
    "source_path": "scenes-jp-wh-01/draft-v9.json",
    "source_sha256": "7cc0deb553819a4a00dc8c35bf36b082d0ab5017d86a3995f16e34901278c36c",
    "version_sha256": "600a040561d26c311fa24fd744b086e58b10a7cad859309178a4ac4f47c62f31",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-wh-01",
        "question_id": "resort-housekeeping-shift.supplies",
        "version_sha256": "600a040561d26c311fa24fd744b086e58b10a7cad859309178a4ac4f47c62f31",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:18:47.978Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "first アメニティを補充してください。",
        "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.supplies.p1.mp3",
        "sha256": "4ce74b7364af6298d307a8a0b1b72a7575355efbccbc6ef9a4fa196b103a84db",
        "actual_sha256": "4ce74b7364af6298d307a8a0b1b72a7575355efbccbc6ef9a4fa196b103a84db",
        "match": true
      },
      {
        "kind": "audio",
        "label": "review 備品を補充しておいてください。",
        "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.supplies.p2.mp3",
        "sha256": "6692492421b97e800f8c0c6cc87a22a4deab544866f0a6032402bab917eb9871",
        "actual_sha256": "6692492421b97e800f8c0c6cc87a22a4deab544866f0a6032402bab917eb9871",
        "match": true
      },
      {
        "kind": "audio",
        "label": "review-fast お部屋のアメニティを補充してください。",
        "path": "scenes-jp-wh-01/fast-mix-v5/resort-housekeeping-shift.supplies.p3.mp3",
        "sha256": "21e891e220aa0f23ef95d7da68da00ebe2a9e0c82ac6b3a2bffc56d36dc820c3",
        "actual_sha256": "21e891e220aa0f23ef95d7da68da00ebe2a9e0c82ac6b3a2bffc56d36dc820c3",
        "match": true
      },
      {
        "kind": "audio",
        "label": "回應",
        "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.supplies.response.mp3",
        "sha256": "b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75",
        "actual_sha256": "b98ad9ad16bb889060e67e32537cddf3bf80f30d9bf90e6b63fac38c5c556d75",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.supplies.zh-Hant.svg",
        "sha256": "e65214a78536b26f89c3f31f84013a12ce0f7cd5b808a10611ebbd5e6b983a76",
        "actual_sha256": "e65214a78536b26f89c3f31f84013a12ce0f7cd5b808a10611ebbd5e6b983a76",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.supplies.zh-Hant.svg",
        "sha256": "ecf2229d5e0bb1b8b0936e8c5f7f50fadaf748efea1021bbb1bcef816d800a13",
        "actual_sha256": "ecf2229d5e0bb1b8b0936e8c5f7f50fadaf748efea1021bbb1bcef816d800a13",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.supplies.zh-Hans.svg",
        "sha256": "369c6197c25382f0c020ede4f6f992e190cc1e58e403d1364f98e00efcb40216",
        "actual_sha256": "369c6197c25382f0c020ede4f6f992e190cc1e58e403d1364f98e00efcb40216",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.supplies.zh-Hans.svg",
        "sha256": "8f1d714d6b4a79dc115c3bdacd9f71e8156b5c584d49970e8b569dd9810ce554",
        "actual_sha256": "8f1d714d6b4a79dc115c3bdacd9f71e8156b5c584d49970e8b569dd9810ce554",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 en",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.supplies.en.svg",
        "sha256": "6837d033a919e6efe3c51907bdf133f12746879b527cb1056fed754834e894f9",
        "actual_sha256": "6837d033a919e6efe3c51907bdf133f12746879b527cb1056fed754834e894f9",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.supplies.en.svg",
        "sha256": "96004ff0cd510e37e69fdf5fb945df21027a9f8750685e3fd7b688da3b874d6d",
        "actual_sha256": "96004ff0cd510e37e69fdf5fb945df21027a9f8750685e3fd7b688da3b874d6d",
        "match": true
      }
    ]
  },
  {
    "question_id": "resort-housekeeping-shift.futon",
    "batch": "scenes-jp-wh-01",
    "source_path": "scenes-jp-wh-01/draft-v9.json",
    "source_sha256": "7cc0deb553819a4a00dc8c35bf36b082d0ab5017d86a3995f16e34901278c36c",
    "version_sha256": "3e6d308fffb1275b5dba3ebb779b3b628243782834dcb1e243920b3b1b0d1e5c",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-wh-01",
        "question_id": "resort-housekeeping-shift.futon",
        "version_sha256": "3e6d308fffb1275b5dba3ebb779b3b628243782834dcb1e243920b3b1b0d1e5c",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:18:53.712Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "first 布団を敷いてください。",
        "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.futon.p1.mp3",
        "sha256": "01583f30c3bdf4e879d80cf0c7b7c320807be051167d653ffe672cc7da14b721",
        "actual_sha256": "01583f30c3bdf4e879d80cf0c7b7c320807be051167d653ffe672cc7da14b721",
        "match": true
      },
      {
        "kind": "audio",
        "label": "review お布団を敷いておいてください。",
        "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.futon.p2.mp3",
        "sha256": "51928c4904a2e44906cda8202c8e2433e2fbc610f25d0c857986be4a35d925f0",
        "actual_sha256": "51928c4904a2e44906cda8202c8e2433e2fbc610f25d0c857986be4a35d925f0",
        "match": true
      },
      {
        "kind": "audio",
        "label": "review-fast 布団を用意して敷いてください。",
        "path": "scenes-jp-wh-01/fast-mix-v5/resort-housekeeping-shift.futon.p3.mp3",
        "sha256": "c519d23a8e1db6f7b5444f563bf974e561eaab34355d036ea1cb2f4d92cb756d",
        "actual_sha256": "c519d23a8e1db6f7b5444f563bf974e561eaab34355d036ea1cb2f4d92cb756d",
        "match": true
      },
      {
        "kind": "audio",
        "label": "回應",
        "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.futon.response.mp3",
        "sha256": "d1bd05bbf3c69cede5813d595564b8334df05056c1b58782faeee6f16b0d5832",
        "actual_sha256": "d1bd05bbf3c69cede5813d595564b8334df05056c1b58782faeee6f16b0d5832",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.futon.zh-Hant.svg",
        "sha256": "e65214a78536b26f89c3f31f84013a12ce0f7cd5b808a10611ebbd5e6b983a76",
        "actual_sha256": "e65214a78536b26f89c3f31f84013a12ce0f7cd5b808a10611ebbd5e6b983a76",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.futon.zh-Hant.svg",
        "sha256": "2b711ad48ba01c1a6cbacec66116e9b5acb3567165bc21ab189b099c35653f1f",
        "actual_sha256": "2b711ad48ba01c1a6cbacec66116e9b5acb3567165bc21ab189b099c35653f1f",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.futon.zh-Hans.svg",
        "sha256": "369c6197c25382f0c020ede4f6f992e190cc1e58e403d1364f98e00efcb40216",
        "actual_sha256": "369c6197c25382f0c020ede4f6f992e190cc1e58e403d1364f98e00efcb40216",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.futon.zh-Hans.svg",
        "sha256": "8c807e7fc72b1fb166f2e0f0f1253792c8064f752e49515946edd44dd8d14c5c",
        "actual_sha256": "8c807e7fc72b1fb166f2e0f0f1253792c8064f752e49515946edd44dd8d14c5c",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 en",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.futon.en.svg",
        "sha256": "6837d033a919e6efe3c51907bdf133f12746879b527cb1056fed754834e894f9",
        "actual_sha256": "6837d033a919e6efe3c51907bdf133f12746879b527cb1056fed754834e894f9",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.futon.en.svg",
        "sha256": "c5c0612de19bc8c2e21fb1f9a68fa8a4f8660ee8e070c0986c4459fee528f750",
        "actual_sha256": "c5c0612de19bc8c2e21fb1f9a68fa8a4f8660ee8e070c0986c4459fee528f750",
        "match": true
      }
    ]
  },
  {
    "question_id": "resort-housekeeping-shift.towel",
    "batch": "scenes-jp-wh-01",
    "source_path": "scenes-jp-wh-01/draft-v9.json",
    "source_sha256": "7cc0deb553819a4a00dc8c35bf36b082d0ab5017d86a3995f16e34901278c36c",
    "version_sha256": "b5754a02290437be2da3a46d2c509da044022c66871433342acb0409afbc45b5",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-wh-01",
        "question_id": "resort-housekeeping-shift.towel",
        "version_sha256": "b5754a02290437be2da3a46d2c509da044022c66871433342acb0409afbc45b5",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:19:00.011Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "first タオルをもう一枚ください。",
        "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.towel.p1.mp3",
        "sha256": "77cdd9fb5a9323d3c6e47856310d999733290b904a50d95ed8cb88a7429a2a81",
        "actual_sha256": "77cdd9fb5a9323d3c6e47856310d999733290b904a50d95ed8cb88a7429a2a81",
        "match": true
      },
      {
        "kind": "audio",
        "label": "review タオルを一枚追加でお願いします。",
        "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.towel.p2.mp3",
        "sha256": "0b798f6b133fb2bbc212ef28e91e79d2d4f3d5cbb5edde6812e65fef22cecf8e",
        "actual_sha256": "0b798f6b133fb2bbc212ef28e91e79d2d4f3d5cbb5edde6812e65fef22cecf8e",
        "match": true
      },
      {
        "kind": "audio",
        "label": "review-fast タオルをもう一枚いただけますか。",
        "path": "scenes-jp-wh-01/fast-mix-v5/resort-housekeeping-shift.towel.p3.mp3",
        "sha256": "68cc0e643a8c604ea227ca7f6ed29420f7c2f3d8752d771e7bf3be3fe0e0d9f2",
        "actual_sha256": "68cc0e643a8c604ea227ca7f6ed29420f7c2f3d8752d771e7bf3be3fe0e0d9f2",
        "match": true
      },
      {
        "kind": "audio",
        "label": "回應",
        "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.towel.response.mp3",
        "sha256": "7a52d3224b6ad11a984ee4dfee397af66a2c3d9cf22c831fb47723e6459c95e4",
        "actual_sha256": "7a52d3224b6ad11a984ee4dfee397af66a2c3d9cf22c831fb47723e6459c95e4",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.towel.zh-Hant.svg",
        "sha256": "b4665cd7d1d44d2c11d87a02ae81d37fc4433ef1ca058e84f21c6c2ed4b6286a",
        "actual_sha256": "b4665cd7d1d44d2c11d87a02ae81d37fc4433ef1ca058e84f21c6c2ed4b6286a",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.towel.zh-Hant.svg",
        "sha256": "76fcad3cc79c5e26f1f8418276ff582d03a25417b94efe9f46b08d06a30f8357",
        "actual_sha256": "76fcad3cc79c5e26f1f8418276ff582d03a25417b94efe9f46b08d06a30f8357",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.towel.zh-Hans.svg",
        "sha256": "a8efad9d01cbcc98a4d5a5c061304e420b585b34567294d7dcd2814c514736d0",
        "actual_sha256": "a8efad9d01cbcc98a4d5a5c061304e420b585b34567294d7dcd2814c514736d0",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.towel.zh-Hans.svg",
        "sha256": "36c9f79db42dce135f3db8185697968556c4d598e75d4a89adf748ca1ebc4c4e",
        "actual_sha256": "36c9f79db42dce135f3db8185697968556c4d598e75d4a89adf748ca1ebc4c4e",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 en",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/before/resort-housekeeping-shift.towel.en.svg",
        "sha256": "18a6746ac2b3d08b5d56cc6a9b4e826de9010a7176836f360ddfc7f26eb8bfd4",
        "actual_sha256": "18a6746ac2b3d08b5d56cc6a9b4e826de9010a7176836f360ddfc7f26eb8bfd4",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-jp-wh-01/visual-completion-v2-2026-12-02/after/resort-housekeeping-shift.towel.en.svg",
        "sha256": "5ea88c9f9362678b4cca027d3801c45d5b5b9e3d3603594794ca1484bcbd1f59",
        "actual_sha256": "5ea88c9f9362678b4cca027d3801c45d5b5b9e3d3603594794ca1484bcbd1f59",
        "match": true
      }
    ]
  },
  {
    "question_id": "resort-housekeeping-shift.bath",
    "batch": "scenes-jp-wh-01",
    "source_path": "scenes-jp-wh-01/draft-v9.json",
    "source_sha256": "7cc0deb553819a4a00dc8c35bf36b082d0ab5017d86a3995f16e34901278c36c",
    "version_sha256": "5f509d3e579b5ff99a91c2cf8618700885a1cc18fd1fcb2c89660436c41fae95",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-wh-01",
        "question_id": "resort-housekeeping-shift.bath",
        "version_sha256": "5f509d3e579b5ff99a91c2cf8618700885a1cc18fd1fcb2c89660436c41fae95",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T07:28:04.293Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "first 大浴場は何時までですか。",
        "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.bath.p1.mp3",
        "sha256": "23f1e756d6c43460ea845037a559facc4b539bd82e59a5b52e27e3fccbde2d49",
        "actual_sha256": "23f1e756d6c43460ea845037a559facc4b539bd82e59a5b52e27e3fccbde2d49",
        "match": true
      },
      {
        "kind": "audio",
        "label": "review 大浴場は何時まで使えますか。",
        "path": "scenes-jp-wh-01/audio-draft-v4/resort-housekeeping-shift.bath.p2.mp3",
        "sha256": "86d12f3ebe131dd96f7abc81258acf05f648f2b4ae081dfea9b0eb34e0eebfea",
        "actual_sha256": "86d12f3ebe131dd96f7abc81258acf05f648f2b4ae081dfea9b0eb34e0eebfea",
        "match": true
      },
      {
        "kind": "audio",
        "label": "review-fast 大浴場は何時まで利用できますか。",
        "path": "scenes-jp-wh-01/fast-mix-v5/resort-housekeeping-shift.bath.p3.mp3",
        "sha256": "3501561994bf0e462def54d50ebe203249737e16662370a72f53fe5e864e33e7",
        "actual_sha256": "3501561994bf0e462def54d50ebe203249737e16662370a72f53fe5e864e33e7",
        "match": true
      },
      {
        "kind": "audio",
        "label": "回應",
        "path": "scenes-jp-wh-01/audio-draft-v1/resort-housekeeping-shift.bath.response.mp3",
        "sha256": "6767c0c472636682ca7d30b6bd816279681c683cb823f5e0f361f5a6d9294d03",
        "actual_sha256": "6767c0c472636682ca7d30b6bd816279681c683cb823f5e0f361f5a6d9294d03",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/jp-reveal-work-and-clinic-2026-12-03/resort-housekeeping-shift.bath.before.zh-Hant.svg",
        "sha256": "00c1df805fdd4cfd498b7c00fbb4f20830dc8a75d41444ad89656c14c7a5922f",
        "actual_sha256": "00c1df805fdd4cfd498b7c00fbb4f20830dc8a75d41444ad89656c14c7a5922f",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/jp-reveal-work-and-clinic-2026-12-03/resort-housekeeping-shift.bath.after.zh-Hant.svg",
        "sha256": "3f35349ba57186b6ca2e3afeca1e23e3006548ae6f75fb7253e4defe1d0b85cd",
        "actual_sha256": "3f35349ba57186b6ca2e3afeca1e23e3006548ae6f75fb7253e4defe1d0b85cd",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/jp-reveal-work-and-clinic-2026-12-03/resort-housekeeping-shift.bath.before.zh-Hans.svg",
        "sha256": "43d51f977dae6f8fec96f2759edfe49c2ae182e48deceba6fd0f21dd4308ffab",
        "actual_sha256": "43d51f977dae6f8fec96f2759edfe49c2ae182e48deceba6fd0f21dd4308ffab",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/jp-reveal-work-and-clinic-2026-12-03/resort-housekeeping-shift.bath.after.zh-Hans.svg",
        "sha256": "9774335af37b1b25980e3eb770b75da104c63533f4aa0115293acb1fe32f1006",
        "actual_sha256": "9774335af37b1b25980e3eb770b75da104c63533f4aa0115293acb1fe32f1006",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 en",
        "path": "scenes-three-audiences/jp-reveal-work-and-clinic-2026-12-03/resort-housekeeping-shift.bath.before.en.svg",
        "sha256": "768406218388d00a16bec8eea1b7919c1973fe78c43578a0f50d59ab4dcc4672",
        "actual_sha256": "768406218388d00a16bec8eea1b7919c1973fe78c43578a0f50d59ab4dcc4672",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-three-audiences/jp-reveal-work-and-clinic-2026-12-03/resort-housekeeping-shift.bath.after.en.svg",
        "sha256": "c7d902e59eac7f06fddba80516d1c2a25ad7a49d20543c3b202dd0cb234ffa7e",
        "actual_sha256": "c7d902e59eac7f06fddba80516d1c2a25ad7a49d20543c3b202dd0cb234ffa7e",
        "match": true
      }
    ]
  }
]
```
