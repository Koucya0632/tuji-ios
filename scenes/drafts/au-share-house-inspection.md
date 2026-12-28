# 合租看房 — au-share-house-inspection

**舊版固定來源，非可發布定稿。** 客群：澳洲留學生；來源 `source-8766-snapshot.json` SHA-256 `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。下列原始欄位完整照錄，包含題前、問法、選項／回應及媒體引用，正選僅以來源可證資料為準；來源若未明示則不得推斷。題前和答後不可互換；視覺、語音、音床、權利、詞條及 App 時序均待核。後續決定高於本基底；逐題未對齊的新決定與待決問題必須合併後才能交付。

## 較新已採用：四語場面開場

使用者對精確來源整項已採用（2026-12-16 交接），意圖在問題之前呈現；不代表逐語聽審或 UI 已接線。來源 handoff SHA `2ea5f4b0b1ce18da68fb8558f171712d1e29b5038bb37fb917d5bccdb136adde`、原稿 SHA `e59317fda1eda5affc854551ac3d9e98442cd33b65857714de728b6e0ca85fe3`、審稿資料 SHA `bb9145be9139e76f796ee4df6fa710ea5aa44cf92373e58d3c941c5acf24d7cf`。目前 schema／guard 不支援此四語映射，呈現、切語與時序待驗；住戶人數／指涉仍待決，不從開場推定。

**en**：In this fictional Sydney share-house viewing, you discuss moving in and costs with the head tenant. In New South Wales (NSW), the applicable rules may differ depending on the sharing arrangement. This example does not determine your tenancy status.

**ja**：この架空のシドニーのシェアハウス内見場面では、入居や費用についてヘッドテナント（主たる借主）と話します。ニューサウスウェールズ州（NSW）では、シェアの形態によって適用されるルールが異なる場合があります。この例では、あなたの賃貸上の立場を判断しません。

**zh-Hans**：在这个虚构的悉尼合租看房场景中，你会和主租客讨论入住与费用。在新南威尔士州（NSW），不同合租安排的适用规则可能不同；本例不判定你的租赁身份。

**zh-Hant**：在這個虛構的雪梨合租看房場面，你會和主租客討論入住與費用。在新南威爾斯州（NSW），不同合租安排的適用規則可能不同；本例不判定你的租賃身分。

## au-share-house-inspection.move-in

```json
{
  "audio": [
    {
      "label": "p1",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.move-in.p1.mp3",
      "sha256": "dec463da0f6f738f7f218beac44a7248872430dcaea7e7fc007d68101674967c",
      "transcript_verified": "When are you looking to move in?",
      "url": "/media/dec463da0f6f738f7f218beac44a7248872430dcaea7e7fc007d68101674967c"
    },
    {
      "label": "p2",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.move-in.p2.mp3",
      "sha256": "bf2503e45633bd5ca3808cd122cf627acfb94417658006e1b49bc31795aa2d67",
      "transcript_verified": "When would you like to move in?",
      "url": "/media/bf2503e45633bd5ca3808cd122cf627acfb94417658006e1b49bc31795aa2d67"
    },
    {
      "label": "fast_mix",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.move-in.p3-fast-mix.mp3",
      "sha256": "d30ffd97321c9612fab35d90dc925589d8d3eeefcdc5087b3dca18e4b3fa7753",
      "transcript_verified": "What date are you hoping to move in?",
      "url": "/media/d30ffd97321c9612fab35d90dc925589d8d3eeefcdc5087b3dca18e4b3fa7753"
    },
    {
      "label": "response",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.move-in.response.mp3",
      "sha256": "31c05a61293061073443b0a4fc7bd548f3605630ba68066128bb245a45230f0c",
      "transcript_verified": "On 10 January.",
      "url": "/media/31c05a61293061073443b0a4fc7bd548f3605630ba68066128bb245a45230f0c"
    }
  ],
  "batch": "scenes-au-student-01",
  "candidate_revision": {
    "candidate_file_sha256": "9cd56ecdca9c96edf4525ebda8916a3728d6e0f5d8b3786967282a9faf883dd3",
    "candidate_path": "scenes-three-audiences/au-reveal-revision-2026-12-03/candidates.json",
    "candidate_sha256": "b9eab7ef0810c03099c3620858ee78f3ae3aba67b190df19f7171ee01eba5698",
    "scope": "isolated review proposal; not a learner state machine",
    "source_version_sha256": "f9e38ec164039f5898ff095455d01f690f38ea85049403eb70cbf84ba90cda02",
    "unapproved": true
  },
  "context": {
    "zh-Hans": "你正在与主租客看虚构合租屋。",
    "zh-Hant": "你正在與主租客看虛構合租屋。"
  },
  "disabled": false,
  "id": "au-share-house-inspection.move-in",
  "images": [
    {
      "alt": "題前示意：你正在與主租客看虛構合租屋。；虛構情境示意，未完成任何交易或手續。",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-share-house-inspection.move-in.before.zh-Hant.svg",
      "sha256": "ee5e0172f1f8c272becf5b389773ce4a1d1101d9442a46b13e40367e4a40cd1c",
      "url": "/media/ee5e0172f1f8c272becf5b389773ce4a1d1101d9442a46b13e40367e4a40cd1c"
    },
    {
      "alt": "答對後個案示例：你在看虛構合租屋，計畫 1 月 10 日搬入。；虛構情境示意，未完成任何交易或手續。",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-share-house-inspection.move-in.after.zh-Hant.svg",
      "sha256": "834a9e817f2ef294d8d10872700058f96124847df05eb491e8b0a88b2b0420bd",
      "url": "/media/834a9e817f2ef294d8d10872700058f96124847df05eb491e8b0a88b2b0420bd"
    },
    {
      "alt": "题前示意：你正在与主租客看虚构合租屋。；虚构情境示意，未完成任何交易或手续。",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-share-house-inspection.move-in.before.zh-Hans.svg",
      "sha256": "6a2139285f710cdf535e9ad891cc256c63b2dbee0a21a8316e7511cdd9c75b05",
      "url": "/media/6a2139285f710cdf535e9ad891cc256c63b2dbee0a21a8316e7511cdd9c75b05"
    },
    {
      "alt": "答对后个案示例：你在看虚构合租屋，计划 1 月 10 日搬入。；虚构情境示意，未完成任何交易或手续。",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-share-house-inspection.move-in.after.zh-Hans.svg",
      "sha256": "3e099625cb4fe87eb918bde2f117ee90c8fd05e3210223aadecce2db9d5c482c",
      "url": "/media/3e099625cb4fe87eb918bde2f117ee90c8fd05e3210223aadecce2db9d5c482c"
    }
  ],
  "review_text": {
    "after_correct_case": {
      "zh-Hans": "你在看虚构合租屋，计划 1 月 10 日搬入。",
      "zh-Hant": "你在看虛構合租屋，計畫 1 月 10 日搬入。"
    },
    "after_feedback": {
      "zh-Hans": "询问想何时搬入。",
      "zh-Hant": "詢問想何時搬入。"
    },
    "atlas": {
      "learning": "zh-en",
      "presentation_policy": {
        "after_answer_only": true,
        "before_answer": false,
        "condition": "候選非正式綁定；須完成正式來源、顯示畫面和授權驗證，答後方可展示。"
      },
      "recommended_candidates": [
        {
          "id": "view-a-room",
          "image_regional_verdict": "未逐張目視、遠端未核；澳洲外觀與正式來源待查",
          "image_url": "https://img.nexflow.team/word-images/australia/words/view-a-room/f263ccb96f249e444f9174e6be1ce19f8aa8a7ab1810099deaa18760742b3793.webp",
          "word": "view a room"
        }
      ],
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
      "unresolved": "無確切建議時保留空列並交圖鑑查重／產品確認；候選非正式綁定"
    },
    "before": {
      "zh-Hans": "你正在与主租客看虚构合租屋。",
      "zh-Hant": "你正在與主租客看虛構合租屋。"
    },
    "before_source": "v2 display text; original is internal and may include answer",
    "choices": [
      {
        "id": "a",
        "zh-Hans": "询问想何时搬入",
        "zh-Hant": "詢問想何時搬入"
      },
      {
        "id": "b",
        "zh-Hans": "询问何时搬离旧办公室",
        "zh-Hant": "詢問何時搬離舊辦公室"
      },
      {
        "id": "c",
        "zh-Hans": "询问何时开始上课",
        "zh-Hant": "詢問何時開始上課"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-share-house-inspection.move-in",
    "internal_situation": {
      "zh-Hans": "你正在和主租客看房，预计 1 月 10 日搬入。",
      "zh-Hant": "你正在和主租客看房，預計 1 月 10 日搬入。"
    },
    "localized_action_candidate": {
      "zh-Hans": null,
      "zh-Hant": null
    },
    "meaning_zh-Hans": "询问想何时搬入",
    "meaning_zh-Hant": "詢問想何時搬入",
    "media": {
      "actual_files": "未生成，hash 未有",
      "ambience": "依場景製作、授權與實聽待完成",
      "p1": "au-share-house-inspection.move-in.p1.mp3",
      "p2": "au-share-house-inspection.move-in.p2.mp3",
      "p3": "au-share-house-inspection.move-in.p3.mp3",
      "p3_rate": "待生成：先 TTS 再可測加速並疊環境音",
      "response": "au-share-house-inspection.move-in.response.mp3",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede（供應商候選；實際生成與澳洲口音聽審待完成）",
      "voice_locale": "en-AU"
    },
    "note": "",
    "original_visuals_for_reference": [
      {
        "label": "before",
        "path": "scenes-au-student-01/visual-candidate-v3/au-share-house-inspection.move-in.before.svg",
        "sha256": "e064588c188dd9b70178d563f5ce6af125c0ed481a3b9e6ef7a6c4f1cc06fc4f",
        "url": "/media/e064588c188dd9b70178d563f5ce6af125c0ed481a3b9e6ef7a6c4f1cc06fc4f"
      },
      {
        "label": "after",
        "path": "scenes-au-student-01/visual-candidate-v3/au-share-house-inspection.move-in.after.svg",
        "sha256": "414f57b8604d989469d96b7a4fc18dd9f58bc494805219b79660552d2a48e2f3",
        "url": "/media/414f57b8604d989469d96b7a4fc18dd9f58bc494805219b79660552d2a48e2f3"
      }
    ],
    "phrasings": [
      "When are you looking to move in?",
      "When would you like to move in?",
      "What date are you hoping to move in?"
    ],
    "response": {
      "action": null,
      "spoken_en_AU": "On 10 January.",
      "zh-Hans": "一月十日。",
      "zh-Hant": "一月十日。"
    },
    "speaker": "head tenant",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_path": "scenes-au-student-01/draft-v8.json",
  "source_sha256": "782280b0c1279488dd28efe6e4b5109eeaa68d5428996c2ca898f0cefdcf49c5",
  "version_sha256": "5ffb6b6d981143c69ea6002a9ed40fc36c5b28571a53addb37124ce1f10717d5"
}
```
## au-share-house-inspection.stay-length

```json
{
  "audio": [
    {
      "label": "p1",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.stay-length.p1.mp3",
      "sha256": "b46aaedc351549542701b30f9e5391571216fb0345d02a03d5f7531c2420fc1e",
      "transcript_verified": "How long are you planning to stay?",
      "url": "/media/b46aaedc351549542701b30f9e5391571216fb0345d02a03d5f7531c2420fc1e"
    },
    {
      "label": "p2",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.stay-length.p2.mp3",
      "sha256": "bec163382b564bd7a0e2a140e616ac4fe77fdd0792ec35a50295c6cd4f8125c5",
      "transcript_verified": "How long do you plan to live here?",
      "url": "/media/bec163382b564bd7a0e2a140e616ac4fe77fdd0792ec35a50295c6cd4f8125c5"
    },
    {
      "label": "fast_mix",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.stay-length.p3-fast-mix.mp3",
      "sha256": "19e370208bff12042eaaf9ffda4ae7e91920bec86a0b540f0c5b98f41979a9e0",
      "transcript_verified": "How long are you looking to stay for?",
      "url": "/media/19e370208bff12042eaaf9ffda4ae7e91920bec86a0b540f0c5b98f41979a9e0"
    },
    {
      "label": "response",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.stay-length.response.mp3",
      "sha256": "380a0ff36b64aae5ca3016a8798f022ad03014a12aea15d5c29ce7345cdd923b",
      "transcript_verified": "About six months.",
      "url": "/media/380a0ff36b64aae5ca3016a8798f022ad03014a12aea15d5c29ce7345cdd923b"
    }
  ],
  "batch": "scenes-au-student-01",
  "candidate_revision": {
    "candidate_file_sha256": "9cd56ecdca9c96edf4525ebda8916a3728d6e0f5d8b3786967282a9faf883dd3",
    "candidate_path": "scenes-three-audiences/au-reveal-revision-2026-12-03/candidates.json",
    "candidate_sha256": "940e15a54faef05450fa05865b8ea973f5f997e665470f4211bebb399501d6bc",
    "scope": "isolated review proposal; not a learner state machine",
    "source_version_sha256": "c8422f8f3f69657d3c46843552e45795bd1a0e0eef3512833476ee32b7e26231",
    "unapproved": true
  },
  "context": {
    "zh-Hans": "你正在与主租客看虚构合租屋。",
    "zh-Hant": "你正在與主租客看虛構合租屋。"
  },
  "disabled": false,
  "id": "au-share-house-inspection.stay-length",
  "images": [
    {
      "alt": "題前示意：你正在與主租客看虛構合租屋。；虛構情境示意，未完成任何交易或手續。",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-share-house-inspection.stay-length.before.zh-Hant.svg",
      "sha256": "ee5e0172f1f8c272becf5b389773ce4a1d1101d9442a46b13e40367e4a40cd1c",
      "url": "/media/ee5e0172f1f8c272becf5b389773ce4a1d1101d9442a46b13e40367e4a40cd1c"
    },
    {
      "alt": "答對後個案示例：你正在與主租客看房，打算住六個月。；虛構情境示意，未完成任何交易或手續。",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-share-house-inspection.stay-length.after.zh-Hant.svg",
      "sha256": "cbf7c80db0aab4741f077f30ad042111aabc195a16fbdf1f5f319159ff3680e1",
      "url": "/media/cbf7c80db0aab4741f077f30ad042111aabc195a16fbdf1f5f319159ff3680e1"
    },
    {
      "alt": "题前示意：你正在与主租客看虚构合租屋。；虚构情境示意，未完成任何交易或手续。",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-share-house-inspection.stay-length.before.zh-Hans.svg",
      "sha256": "6a2139285f710cdf535e9ad891cc256c63b2dbee0a21a8316e7511cdd9c75b05",
      "url": "/media/6a2139285f710cdf535e9ad891cc256c63b2dbee0a21a8316e7511cdd9c75b05"
    },
    {
      "alt": "答对后个案示例：你正在与主租客看房，打算住六个月。；虚构情境示意，未完成任何交易或手续。",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-share-house-inspection.stay-length.after.zh-Hans.svg",
      "sha256": "a25690daad98f79c73aa6f5558ae2a41344fc667558b7b1379ef1cf19cdc2364",
      "url": "/media/a25690daad98f79c73aa6f5558ae2a41344fc667558b7b1379ef1cf19cdc2364"
    }
  ],
  "review_text": {
    "after_correct_case": {
      "zh-Hans": "你正在与主租客看房，打算住六个月。",
      "zh-Hant": "你正在與主租客看房，打算住六個月。"
    },
    "after_feedback": {
      "zh-Hans": "询问预计住多久。",
      "zh-Hant": "詢問預計住多久。"
    },
    "atlas": {
      "learning": "zh-en",
      "presentation_policy": {
        "after_answer_only": true,
        "before_answer": false,
        "condition": "候選非正式綁定；須完成正式來源、顯示畫面和授權驗證，答後方可展示。"
      },
      "recommended_candidates": [
        {
          "id": "share-house",
          "image_regional_verdict": "未逐張目視、遠端未核；澳洲外觀與正式來源待查",
          "image_url": "https://img.nexflow.team/word-images/australia/words/share-house/6408e84a6fd9d6c9bcb8e182de3b9d86f0c39cc8842fb8826947d85fc706abde.webp",
          "word": "share house"
        }
      ],
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
      "unresolved": "無確切建議時保留空列並交圖鑑查重／產品確認；候選非正式綁定"
    },
    "before": {
      "zh-Hans": "你正在与主租客看虚构合租屋。",
      "zh-Hant": "你正在與主租客看虛構合租屋。"
    },
    "before_source": "v2 display text; original is internal and may include answer",
    "choices": [
      {
        "id": "a",
        "zh-Hans": "询问预计住多久",
        "zh-Hant": "詢問預計住多久"
      },
      {
        "id": "b",
        "zh-Hans": "询问每周上班几天",
        "zh-Hant": "詢問每週上班幾天"
      },
      {
        "id": "c",
        "zh-Hans": "询问参观要多久",
        "zh-Hant": "詢問參觀要多久"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-share-house-inspection.stay-length",
    "internal_situation": {
      "zh-Hans": "你计划住六个月。",
      "zh-Hant": "你計畫住六個月。"
    },
    "localized_action_candidate": {
      "zh-Hans": null,
      "zh-Hant": null
    },
    "meaning_zh-Hans": "询问预计住多久",
    "meaning_zh-Hant": "詢問預計住多久",
    "media": {
      "actual_files": "未生成，hash 未有",
      "ambience": "依場景製作、授權與實聽待完成",
      "p1": "au-share-house-inspection.stay-length.p1.mp3",
      "p2": "au-share-house-inspection.stay-length.p2.mp3",
      "p3": "au-share-house-inspection.stay-length.p3.mp3",
      "p3_rate": "待生成：先 TTS 再可測加速並疊環境音",
      "response": "au-share-house-inspection.stay-length.response.mp3",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede（供應商候選；實際生成與澳洲口音聽審待完成）",
      "voice_locale": "en-AU"
    },
    "note": "",
    "original_visuals_for_reference": [
      {
        "label": "before",
        "path": "scenes-au-student-01/visual-candidate-v3/au-share-house-inspection.stay-length.before.svg",
        "sha256": "e064588c188dd9b70178d563f5ce6af125c0ed481a3b9e6ef7a6c4f1cc06fc4f",
        "url": "/media/e064588c188dd9b70178d563f5ce6af125c0ed481a3b9e6ef7a6c4f1cc06fc4f"
      },
      {
        "label": "after",
        "path": "scenes-au-student-01/visual-candidate-v3/au-share-house-inspection.stay-length.after.svg",
        "sha256": "414f57b8604d989469d96b7a4fc18dd9f58bc494805219b79660552d2a48e2f3",
        "url": "/media/414f57b8604d989469d96b7a4fc18dd9f58bc494805219b79660552d2a48e2f3"
      }
    ],
    "phrasings": [
      "How long are you planning to stay?",
      "How long do you plan to live here?",
      "How long are you looking to stay for?"
    ],
    "response": {
      "action": null,
      "spoken_en_AU": "About six months.",
      "zh-Hans": "大约六个月。",
      "zh-Hant": "大約六個月。"
    },
    "speaker": "head tenant",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_path": "scenes-au-student-01/draft-v8.json",
  "source_sha256": "782280b0c1279488dd28efe6e4b5109eeaa68d5428996c2ca898f0cefdcf49c5",
  "version_sha256": "b88ff372347ad13e6b4fac35fa81d14138172945b19421dfb6dc255ae06fb630"
}
```
## au-share-house-inspection.weekly-rent

```json
{
  "audio": [
    {
      "label": "p1",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.weekly-rent.p1.mp3",
      "sha256": "64fcb7c783fc2bdb4f97762193c9ba6d4042a8619c6d9006dd0aba192df5ccba",
      "transcript_verified": "The rent is three hundred dollars a week.",
      "url": "/media/64fcb7c783fc2bdb4f97762193c9ba6d4042a8619c6d9006dd0aba192df5ccba"
    },
    {
      "label": "p2",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.weekly-rent.p2.mp3",
      "sha256": "c03e3d6b12bb03f0a5430bbc1db92cdfb68abfb6f5eeba841b00965eda9157ec",
      "transcript_verified": "It’s three hundred dollars per week in rent.",
      "url": "/media/c03e3d6b12bb03f0a5430bbc1db92cdfb68abfb6f5eeba841b00965eda9157ec"
    },
    {
      "label": "fast_mix",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.weekly-rent.p3-fast-mix.mp3",
      "sha256": "d04be4bc56a623fe424e5bdd58ff58cdfcc168800c18d966cd9deb7dda3e71aa",
      "transcript_verified": "The weekly rent is three hundred dollars.",
      "url": "/media/d04be4bc56a623fe424e5bdd58ff58cdfcc168800c18d966cd9deb7dda3e71aa"
    },
    {
      "label": "response",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.weekly-rent.response.mp3",
      "sha256": "6778180002f5707e8dee91b774b57988e50e80b475cf7555acac2f2ec9d2f728",
      "transcript_verified": "Three hundred a week.",
      "url": "/media/6778180002f5707e8dee91b774b57988e50e80b475cf7555acac2f2ec9d2f728"
    }
  ],
  "batch": "scenes-au-student-01",
  "context": {
    "zh-Hans": "你已询问这间虚构房源的每周租金。",
    "zh-Hant": "你已詢問這間虛構房源的每週租金。"
  },
  "disabled": false,
  "id": "au-share-house-inspection.weekly-rent",
  "images": [
    {
      "label": "before",
      "path": "scenes-au-student-01/visual-candidate-v3/au-share-house-inspection.weekly-rent.before.svg",
      "sha256": "8d674b47e9a183aa7991f001fe10de42ea6929ae1404c9a53f3128bd1f4a9d32",
      "url": "/media/8d674b47e9a183aa7991f001fe10de42ea6929ae1404c9a53f3128bd1f4a9d32"
    },
    {
      "label": "after",
      "path": "scenes-au-student-01/visual-candidate-v3/au-share-house-inspection.weekly-rent.after.svg",
      "sha256": "25d72b1e1752cb53d0c57a34b75186646effc192a38aad6a2b53d7b053005cb9",
      "url": "/media/25d72b1e1752cb53d0c57a34b75186646effc192a38aad6a2b53d7b053005cb9"
    }
  ],
  "review_text": {
    "after_feedback": {
      "zh-Hans": "每周租金 300 澳元。",
      "zh-Hant": "每週租金 300 澳元。"
    },
    "atlas": {
      "learning": "zh-en",
      "presentation_policy": {
        "after_answer_only": true,
        "before_answer": false,
        "condition": "候選非正式綁定；須完成正式來源、顯示畫面和授權驗證，答後方可展示。"
      },
      "recommended_candidates": [
        {
          "id": "share-house",
          "image_regional_verdict": "未逐張目視、遠端未核；澳洲外觀與正式來源待查",
          "image_url": "https://img.nexflow.team/word-images/australia/words/share-house/6408e84a6fd9d6c9bcb8e182de3b9d86f0c39cc8842fb8826947d85fc706abde.webp",
          "word": "share house"
        }
      ],
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
      "unresolved": "無確切建議時保留空列並交圖鑑查重／產品確認；候選非正式綁定"
    },
    "before": {
      "zh-Hans": "你已询问这间虚构房源的每周租金。",
      "zh-Hant": "你已詢問這間虛構房源的每週租金。"
    },
    "before_source": "v2 display text; original is internal and may include answer",
    "choices": [
      {
        "id": "a",
        "zh-Hans": "每周租金 300 澳元",
        "zh-Hant": "每週租金 300 澳元"
      },
      {
        "id": "b",
        "zh-Hans": "每周租金 250 澳元",
        "zh-Hant": "每週租金 250 澳元"
      },
      {
        "id": "c",
        "zh-Hans": "每周租金 350 澳元",
        "zh-Hant": "每週租金 350 澳元"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-share-house-inspection.weekly-rent",
    "internal_situation": {
      "zh-Hans": "你问了每周租金；这间虚构房间是每周 300 澳元。",
      "zh-Hant": "你問了每週租金；這間虛構房間是每週 300 澳元。"
    },
    "meaning_zh-Hans": "每周租金 300 澳元",
    "meaning_zh-Hant": "每週租金 300 澳元",
    "media": {
      "actual_files": "未生成，hash 未有",
      "ambience": "依場景製作、授權與實聽待完成",
      "p1": "au-share-house-inspection.weekly-rent.p1.mp3",
      "p2": "au-share-house-inspection.weekly-rent.p2.mp3",
      "p3": "au-share-house-inspection.weekly-rent.p3.mp3",
      "p3_rate": "待生成：先 TTS 再可測加速並疊環境音",
      "response": "au-share-house-inspection.weekly-rent.response.mp3",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede（供應商候選；實際生成與澳洲口音聽審待完成）",
      "voice_locale": "en-AU"
    },
    "note": "僅虛構例子，非行情或費用承諾。",
    "phrasings": [
      "The rent is three hundred dollars a week.",
      "It’s three hundred dollars per week in rent.",
      "The weekly rent is three hundred dollars."
    ],
    "response": {
      "action": null,
      "spoken_en_AU": "Three hundred a week.",
      "zh-Hans": "每周三百元。",
      "zh-Hant": "每週三百元。"
    },
    "speaker": "head tenant",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_path": "scenes-au-student-01/draft-v8.json",
  "source_sha256": "782280b0c1279488dd28efe6e4b5109eeaa68d5428996c2ca898f0cefdcf49c5",
  "version_sha256": "be2c5233ccef60a26edbdba3acb19ac9c3ec231de78a869c75b30141dc216df8"
}
```
## au-share-house-inspection.included

```json
{
  "audio": [
    {
      "label": "p1",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.included.p1.mp3",
      "sha256": "6bd8f9c6b26017bfa166efffe5f9f4cd00ad91425ce1e82c5050ee5072268b3a",
      "transcript_verified": "The rent includes electricity, water and internet.",
      "url": "/media/6bd8f9c6b26017bfa166efffe5f9f4cd00ad91425ce1e82c5050ee5072268b3a"
    },
    {
      "label": "p2",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.included.p2.mp3",
      "sha256": "82ec53c8920cb33698baeae232d4fdb7250e30e502044062a8062c2ee7c71437",
      "transcript_verified": "Electricity, water and internet are included in the rent.",
      "url": "/media/82ec53c8920cb33698baeae232d4fdb7250e30e502044062a8062c2ee7c71437"
    },
    {
      "label": "fast_mix",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.included.p3-fast-mix.mp3",
      "sha256": "5d64272d6f05c6b290ea5f52b2906a7a83dcdd3b91b1b0a0c43927b12d391a60",
      "transcript_verified": "The rent covers water, electricity and internet.",
      "url": "/media/5d64272d6f05c6b290ea5f52b2906a7a83dcdd3b91b1b0a0c43927b12d391a60"
    },
    {
      "label": "response",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.included.response.mp3",
      "sha256": "a2b44954827afcf2f4b530ad12bcaab79ea9fd66142e5b20daab7b0c1e942761",
      "transcript_verified": "Water, electricity and internet.",
      "url": "/media/a2b44954827afcf2f4b530ad12bcaab79ea9fd66142e5b20daab7b0c1e942761"
    }
  ],
  "batch": "scenes-au-student-01",
  "candidate_revision": {
    "candidate_file_sha256": "41d4cbcb4c772bfb47cc96e8f8f85f3f17f72642ef11c8705992f5ed7fc09648",
    "candidate_path": "scenes-three-audiences/au-reveal-context-options-final-2026-12-03/candidates.json",
    "candidate_sha256": "e11f8592111f907cbc273f5ca3489f885a1e55a3608bb79f0c588d32e8982783",
    "scope": "isolated two-question review proposal; not learner state machine",
    "source_version_sha256": "0f0650a098b9ec5a3d633011eb25de307ba86fc617ff30a57a734e3db38434ae",
    "unapproved": true
  },
  "context": {
    "zh-Hans": "你已询问这间虚构房源的租金包含哪些账单。",
    "zh-Hant": "你已詢問這間虛構房源的租金包含哪些帳單。"
  },
  "disabled": false,
  "id": "au-share-house-inspection.included",
  "images": [
    {
      "label": "before",
      "path": "scenes-au-student-01/visual-candidate-v3/au-share-house-inspection.included.before.svg",
      "sha256": "8d674b47e9a183aa7991f001fe10de42ea6929ae1404c9a53f3128bd1f4a9d32",
      "url": "/media/8d674b47e9a183aa7991f001fe10de42ea6929ae1404c9a53f3128bd1f4a9d32"
    },
    {
      "label": "after",
      "path": "scenes-au-student-01/visual-candidate-v3/au-share-house-inspection.included.after.svg",
      "sha256": "0181c3d59b07b2c1a3a9c097bed63f0c5889dae33f14e72bc129de2ce8921fe3",
      "url": "/media/0181c3d59b07b2c1a3a9c097bed63f0c5889dae33f14e72bc129de2ce8921fe3"
    }
  ],
  "review_text": {
    "after_feedback": {
      "zh-Hans": "租金包含水、电及网络。",
      "zh-Hant": "租金包含水、電及網路。"
    },
    "atlas": {
      "learning": "zh-en",
      "presentation_policy": {
        "after_answer_only": true,
        "before_answer": false,
        "condition": "候選非正式綁定；須完成正式來源、顯示畫面和授權驗證，答後方可展示。"
      },
      "recommended_candidates": [
        {
          "after_answer_only": true,
          "before_answer": false,
          "display_condition": "不可於作答前顯示：圖片直接顯示 bills included 與租金。",
          "id": "bills-included",
          "image_regional_verdict": "未逐張目視、遠端未核；澳洲外觀與正式來源待查",
          "image_url": "https://img.nexflow.team/word-images/australia/words/bills-included/dd81367f4a29c9d54aba7d6b0a1df16502bdb2b9613790d1c2ca6717f0f92bf5.webp",
          "word": "bills included"
        }
      ],
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
      "unresolved": "無確切建議時保留空列並交圖鑑查重／產品確認；候選非正式綁定"
    },
    "before": {
      "zh-Hans": "你已询问这间虚构房源的租金包含哪些账单。",
      "zh-Hant": "你已詢問這間虛構房源的租金包含哪些帳單。"
    },
    "before_source": "v2 display text; original is internal and may include answer",
    "candidate_limits": [
      "依音句不得臆造店家政策或保證權益；保留此題虛構個案、健康與安全前提。",
      "錯選合理性與三問法對應須逐題獨立審查；尚非真人無音盲測或使用者採用。",
      "舊版審稿依原版本保留；新錯選使用新 stable ID，不得承接 b/c 分析。",
      "四選為平衡組合辨識；任意聽懂其中兩項即可鎖定正答，不能宣稱獨立檢驗三個詞。"
    ],
    "choices": [
      {
        "id": "a",
        "zh-Hans": "水：有；电：有；网络：有",
        "zh-Hant": "水：有；電：有；網路：有"
      },
      {
        "id": "water-only",
        "zh-Hans": "水：有；电：无；网络：无",
        "zh-Hant": "水：有；電：無；網路：無"
      },
      {
        "id": "electricity-only",
        "zh-Hans": "水：无；电：有；网络：无",
        "zh-Hant": "水：無；電：有；網路：無"
      },
      {
        "id": "internet-only",
        "zh-Hans": "水：无；电：无；网络：有",
        "zh-Hant": "水：無；電：無；網路：有"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-share-house-inspection.included",
    "internal_situation": {
      "zh-Hans": "你问了账单包含哪些项目；此例主租客说包含水电和网络。",
      "zh-Hant": "你問了帳單包含哪些項目；此例主租客說包含水電和網路。"
    },
    "meaning_zh-Hans": "租金包含水、电及网络",
    "meaning_zh-Hant": "租金包含水、電及網路",
    "media": {
      "actual_files": "未生成，hash 未有",
      "ambience": "依場景製作、授權與實聽待完成",
      "p1": "au-share-house-inspection.included.p1.mp3",
      "p2": "au-share-house-inspection.included.p2.mp3",
      "p3": "au-share-house-inspection.included.p3.mp3",
      "p3_rate": "待生成：先 TTS 再可測加速並疊環境音",
      "response": "au-share-house-inspection.included.response.mp3",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede（供應商候選；實際生成與澳洲口音聽審待完成）",
      "voice_locale": "en-AU"
    },
    "note": "逐間房屋約定不同。",
    "phrasings": [
      "The rent includes electricity, water and internet.",
      "Electricity, water and internet are included in the rent.",
      "The rent covers water, electricity and internet."
    ],
    "question_prompt": null,
    "response": {
      "action": null,
      "spoken_en_AU": "Water, electricity and internet.",
      "zh-Hans": "水、电和网络。",
      "zh-Hant": "水、電和網路。"
    },
    "speaker": "head tenant",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_path": "scenes-au-student-01/draft-v8.json",
  "source_sha256": "782280b0c1279488dd28efe6e4b5109eeaa68d5428996c2ca898f0cefdcf49c5",
  "version_sha256": "b53bbed144757dbf317d71f522a2535ea9ed8c88ed4103644ddedd5c78e73f2c"
}
```
## au-share-house-inspection.bond

```json
{
  "audio": [
    {
      "label": "p1",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.bond.p1.mp3",
      "sha256": "c8682018d201df1a0a0608af0c35b08b427b76b752178f6bc781899f48d595b3",
      "transcript_verified": "The bond is six hundred dollars.",
      "url": "/media/c8682018d201df1a0a0608af0c35b08b427b76b752178f6bc781899f48d595b3"
    },
    {
      "label": "p2",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.bond.p2.mp3",
      "sha256": "4d3c3292594a4706a54fa6540b9a4baac40b654991ded32afba46cabb22fb0bb",
      "transcript_verified": "The rental bond is six hundred dollars.",
      "url": "/media/4d3c3292594a4706a54fa6540b9a4baac40b654991ded32afba46cabb22fb0bb"
    },
    {
      "label": "fast_mix",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.bond.p3-fast-mix.mp3",
      "sha256": "4efd22475128504300a671e0903361b961aea2332789b183ded8d3e1f65b86bf",
      "transcript_verified": "It’s a six-hundred-dollar bond.",
      "url": "/media/4efd22475128504300a671e0903361b961aea2332789b183ded8d3e1f65b86bf"
    },
    {
      "label": "response",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.bond.response.mp3",
      "sha256": "94d97cd72c42bbff74af781b70e6e7453e7489490ef4968515693994051392a3",
      "transcript_verified": "Six hundred dollars.",
      "url": "/media/94d97cd72c42bbff74af781b70e6e7453e7489490ef4968515693994051392a3"
    }
  ],
  "batch": "scenes-au-student-01",
  "context": {
    "zh-Hans": "你已询问这间虚构房源的押金。",
    "zh-Hant": "你已詢問這間虛構房源的押金。"
  },
  "disabled": false,
  "id": "au-share-house-inspection.bond",
  "images": [
    {
      "label": "before",
      "path": "scenes-au-student-01/visual-candidate-v3/au-share-house-inspection.bond.before.svg",
      "sha256": "8d674b47e9a183aa7991f001fe10de42ea6929ae1404c9a53f3128bd1f4a9d32",
      "url": "/media/8d674b47e9a183aa7991f001fe10de42ea6929ae1404c9a53f3128bd1f4a9d32"
    },
    {
      "label": "after",
      "path": "scenes-au-student-01/visual-candidate-v3/au-share-house-inspection.bond.after.svg",
      "sha256": "25d72b1e1752cb53d0c57a34b75186646effc192a38aad6a2b53d7b053005cb9",
      "url": "/media/25d72b1e1752cb53d0c57a34b75186646effc192a38aad6a2b53d7b053005cb9"
    }
  ],
  "review_text": {
    "after_feedback": {
      "zh-Hans": "此例报价的押金是 600 澳元；合租的法律关系及适用押金规定应依实际安排确认，本题不作判定。",
      "zh-Hant": "此例報價的押金是 600 澳元；合租的法律關係及適用押金規定應依實際安排確認，本題不判定。"
    },
    "atlas": {
      "learning": "zh-en",
      "presentation_policy": {
        "after_answer_only": true,
        "before_answer": false,
        "condition": "候選非正式綁定；須完成正式來源、顯示畫面和授權驗證，答後方可展示。"
      },
      "recommended_candidates": [
        {
          "after_answer_only": true,
          "before_answer": false,
          "display_condition": "不可於作答前顯示；答後須標示圖片為不同示例，圖示金額非本題報價。",
          "id": "rental-bond",
          "image_regional_verdict": "未逐張目視、遠端未核；澳洲外觀與正式來源待查",
          "image_url": "https://img.nexflow.team/word-images/australia/words/rental-bond/6ea630102a82cbcb5611afb78170a311ab574d7f2df8d13037d5b4e7b9dbedc9.webp",
          "required_after_caption": {
            "zh-Hans": "图为另一个示例，A$1,200 并非本题押金；本题为 A$600。",
            "zh-Hant": "圖為另一個示例，A$1,200 並非本題押金；本題為 A$600。"
          },
          "word": "rental bond"
        }
      ],
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
      "unresolved": "無確切建議時保留空列並交圖鑑查重／產品確認；候選非正式綁定"
    },
    "before": {
      "zh-Hans": "你已询问这间虚构房源的押金。",
      "zh-Hant": "你已詢問這間虛構房源的押金。"
    },
    "before_source": "v2 display text; original is internal and may include answer",
    "choices": [
      {
        "id": "a",
        "zh-Hans": "押金是 600 澳元",
        "zh-Hant": "押金是 600 澳元"
      },
      {
        "id": "b",
        "zh-Hans": "押金是 300 澳元",
        "zh-Hant": "押金是 300 澳元"
      },
      {
        "id": "c",
        "zh-Hans": "押金是 1,200 澳元",
        "zh-Hant": "押金是 1,200 澳元"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-share-house-inspection.bond",
    "internal_situation": {
      "zh-Hans": "你问了押金；虚构房源报价 600 澳元。",
      "zh-Hant": "你問了押金；虛構房源報價 600 澳元。"
    },
    "meaning_zh-Hans": "押金是 600 澳元",
    "meaning_zh-Hant": "押金是 600 澳元",
    "media": {
      "actual_files": "未生成，hash 未有",
      "ambience": "依場景製作、授權與實聽待完成",
      "p1": "au-share-house-inspection.bond.p1.mp3",
      "p2": "au-share-house-inspection.bond.p2.mp3",
      "p3": "au-share-house-inspection.bond.p3.mp3",
      "p3_rate": "待生成：先 TTS 再可測加速並疊環境音",
      "response": "au-share-house-inspection.bond.response.mp3",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede（供應商候選；實際生成與澳洲口音聽審待完成）",
      "voice_locale": "en-AU"
    },
    "note": "只聽數額，不判定法律身分、押金上限或繳納方式。",
    "phrasings": [
      "The bond is six hundred dollars.",
      "The rental bond is six hundred dollars.",
      "It’s a six-hundred-dollar bond."
    ],
    "response": {
      "action": null,
      "spoken_en_AU": "Six hundred dollars.",
      "zh-Hans": "六百元。",
      "zh-Hant": "六百元。"
    },
    "speaker": "head tenant",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_path": "scenes-au-student-01/draft-v8.json",
  "source_sha256": "782280b0c1279488dd28efe6e4b5109eeaa68d5428996c2ca898f0cefdcf49c5",
  "version_sha256": "73b64611a0b04b02759ea4249e4d0c42c9714545b96d019e4d78b6f8769a1f8c"
}
```
## au-share-house-inspection.residents

```json
{
  "audio": [
    {
      "label": "p1",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.residents.p1.mp3",
      "sha256": "bc43df7c5cbfaaf21675f69527151e3665c18c10df38dac502ff4c2421e6be6c",
      "transcript_verified": "Two other people live here.",
      "url": "/media/bc43df7c5cbfaaf21675f69527151e3665c18c10df38dac502ff4c2421e6be6c"
    },
    {
      "label": "p2",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.residents.p2.mp3",
      "sha256": "76928b860d852cbbfd8094830cc9e319944653583f5bb5c530bb5767639b2ba8",
      "transcript_verified": "There are two other people living here.",
      "url": "/media/76928b860d852cbbfd8094830cc9e319944653583f5bb5c530bb5767639b2ba8"
    },
    {
      "label": "fast_mix",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.residents.p3-fast-mix.mp3",
      "sha256": "6a87ea30755e753a19e71bebd2ad6d3308affb44af54677c2749a4f2576ad9b7",
      "transcript_verified": "Two other housemates live here.",
      "url": "/media/6a87ea30755e753a19e71bebd2ad6d3308affb44af54677c2749a4f2576ad9b7"
    },
    {
      "label": "response",
      "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.residents.response.mp3",
      "sha256": "a1e894aa8d5679f2c96ab09c124b2157413f21f14491bd289f5b9dd5d61e1443",
      "transcript_verified": "Two other people.",
      "url": "/media/a1e894aa8d5679f2c96ab09c124b2157413f21f14491bd289f5b9dd5d61e1443"
    }
  ],
  "batch": "scenes-au-student-01",
  "candidate_revision": {
    "candidate_file_sha256": "beb9248c0c8a2aa9804019cebef76c998c60813bac4df2e63b76566dc39141a6",
    "candidate_path": "scenes-three-audiences/au-reveal-referent-candidates-2026-12-03/candidates.json",
    "candidate_sha256": "5ed6d44c8b086a1b1b2cc383e8c775f2aa23b4fb0adb4421989ccc8cdc762759",
    "scope": "isolated review proposal; not a learner state machine",
    "source_version_sha256": "77c061b46a763fc26af8bf5a1aff4f8868b6a0651ed035bf41bae5d4962cc84e",
    "unapproved": true
  },
  "context": {
    "zh-Hans": "你已询问还有谁住在这间合租屋。",
    "zh-Hant": "你已詢問還有誰住在這間合租屋。"
  },
  "disabled": false,
  "id": "au-share-house-inspection.residents",
  "images": [
    {
      "label": "before",
      "path": "scenes-au-student-01/visual-candidate-v3/au-share-house-inspection.residents.before.svg",
      "sha256": "8d674b47e9a183aa7991f001fe10de42ea6929ae1404c9a53f3128bd1f4a9d32",
      "url": "/media/8d674b47e9a183aa7991f001fe10de42ea6929ae1404c9a53f3128bd1f4a9d32"
    },
    {
      "label": "after",
      "path": "scenes-au-student-01/visual-candidate-v3/au-share-house-inspection.residents.after.svg",
      "sha256": "b9ab7f374c11178cd7a039ca3022dfeab4bd7bdf48bf0a161b9f54d161836443",
      "url": "/media/b9ab7f374c11178cd7a039ca3022dfeab4bd7bdf48bf0a161b9f54d161836443"
    }
  ],
  "review_text": {
    "after_feedback": {
      "zh-Hans": "另外有两人住这里。",
      "zh-Hant": "另外有兩人住這裡。"
    },
    "atlas": {
      "learning": "zh-en",
      "presentation_policy": {
        "after_answer_only": true,
        "before_answer": false,
        "condition": "候選非正式綁定；須完成正式來源、顯示畫面和授權驗證，答後方可展示。"
      },
      "recommended_candidates": [
        {
          "id": "share-house",
          "image_regional_verdict": "未逐張目視、遠端未核；澳洲外觀與正式來源待查",
          "image_url": "https://img.nexflow.team/word-images/australia/words/share-house/6408e84a6fd9d6c9bcb8e182de3b9d86f0c39cc8842fb8826947d85fc706abde.webp",
          "word": "share house"
        }
      ],
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
      "unresolved": "無確切建議時保留空列並交圖鑑查重／產品確認；候選非正式綁定"
    },
    "before": {
      "zh-Hans": "你已询问还有谁住在这间合租屋。",
      "zh-Hant": "你已詢問還有誰住在這間合租屋。"
    },
    "before_source": "v2 display text; original is internal and may include answer",
    "choices": [
      {
        "id": "a",
        "zh-Hans": "另外有两人住这里",
        "zh-Hant": "另外有兩人住這裡"
      },
      {
        "id": "other-one",
        "zh-Hans": "另外有一人住这里",
        "zh-Hant": "另外有一人住這裡"
      },
      {
        "id": "other-three",
        "zh-Hans": "另外有三人住这里",
        "zh-Hant": "另外有三人住這裡"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-share-house-inspection.residents",
    "internal_situation": {
      "zh-Hans": "你询问现在还有谁住在这里。",
      "zh-Hant": "你詢問現在還有誰住在這裡。"
    },
    "meaning_zh-Hans": "另外有两人住这里",
    "meaning_zh-Hant": "另外有兩人住這裡",
    "media": {
      "actual_files": "未生成，hash 未有",
      "ambience": "依場景製作、授權與實聽待完成",
      "p1": "au-share-house-inspection.residents.p1.mp3",
      "p2": "au-share-house-inspection.residents.p2.mp3",
      "p3": "au-share-house-inspection.residents.p3.mp3",
      "p3_rate": "待生成：先 TTS 再可測加速並疊環境音",
      "response": "au-share-house-inspection.residents.response.mp3",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede（供應商候選；實際生成與澳洲口音聽審待完成）",
      "voice_locale": "en-AU"
    },
    "note": "",
    "phrasings": [
      "Two other people live here.",
      "There are two other people living here.",
      "Two other housemates live here."
    ],
    "response": {
      "action": null,
      "spoken_en_AU": "Two other people.",
      "zh-Hans": "另外有两个人。",
      "zh-Hant": "另外有兩個人。"
    },
    "speaker": "head tenant",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_path": "scenes-au-student-01/draft-v8.json",
  "source_sha256": "782280b0c1279488dd28efe6e4b5109eeaa68d5428996c2ca898f0cefdcf49c5",
  "version_sha256": "a1ce49586da1e7691e1ddbdcd2684f8f5c7a4ce4c6848a84609d5c61fe5ca521"
}
```

## 後續採用的角色文案項目

整項採用範圍以固定來源為準，並非 UI 已接線或逐語母語驗收；來源合併候選 SHA `4777c62de2c80505f83f7b7a35d0af01f77ffe7df7e23b56b0602264519b055f`。

```json
{
  "source_pointer": "/0",
  "original_data_item": {
    "title": "新增角色與中性提示",
    "source": "native-au-speaker-extensions-2026-12-11/使用者待確認.md",
    "sha256": "426510e3ea21e9ee14bbfbfab104177fb09c414aa77e04d35750f58993a6a383",
    "text": "# 澳洲場面新增角色文字\n\n這兩組是新加的介面文字，請由使用者確認；不是正式場面資料，也不代表內容已經上線。\n\n| 原稿角色 | 繁體中文 | 簡體中文 | 英文 | 日文 |\n| --- | --- | --- | --- | --- |\n| 合租主租客 | 主租客 | 主租客 | Head tenant | 主たる借り手 |\n| 餐廳經理 | 餐廳經理 | 餐厅经理 | Restaurant manager | レストランのマネージャー |\n\n兩種角色的 iOS 聽辨提示採「對方說了什麼？」（简中：对方说了什么？；英文：What did they say?；日文：何と言いましたか？），可涵蓋提問與陳述。餐廳其餘六題沿用已存在的「客人」角色。既有「店長」文字及既有審稿保留。\n"
  },
  "export_decision": {
    "title": "新增角色與中性提示",
    "source": "native-au-speaker-extensions-2026-12-11/使用者待確認.md",
    "sha256": "426510e3ea21e9ee14bbfbfab104177fb09c414aa77e04d35750f58993a6a383",
    "decision": "採用",
    "comment": ""
  },
  "decision_scope": "item-level source version; not proof each language was individually reviewed"
}
```

## 澳洲日文字幕：已採用版本限定

使用者原始匯出之日文文字 accept，僅限下列題 ID、來源版本、音軌索引或畫面版；收件 SHA `81e2b37945974570040793cc14b6729e97b0aa06df9963daeb763bde0debe4ba`。不得自動移轉到其他題版或較新實景；原候選的待審標籤由此同版收件覆蓋，其餘權利、母語、時序與 App 不因此通過。畫面文字先維持答後及時序封鎖；未核對音訊播放，既有免重聽保持原範圍。

```json
[
  {
    "question_id": "au-share-house-inspection.move-in",
    "source_version": "5ffb6b6d981143c69ea6002a9ed40fc36c5b28571a53addb37124ce1f10717d5",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "When are you looking to move in?",
    "ja_accepted": "いつ頃入居を考えていますか。",
    "source_pointer": "/3/scenes/3/questions/0/review_text/phrasings/0",
    "audio_sha256": "dec463da0f6f738f7f218beac44a7248872430dcaea7e7fc007d68101674967c",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.move-in",
    "source_version": "5ffb6b6d981143c69ea6002a9ed40fc36c5b28571a53addb37124ce1f10717d5",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "When would you like to move in?",
    "ja_accepted": "いつ入居したいですか。",
    "source_pointer": "/3/scenes/3/questions/0/review_text/phrasings/1",
    "audio_sha256": "bf2503e45633bd5ca3808cd122cf627acfb94417658006e1b49bc31795aa2d67",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.move-in",
    "source_version": "5ffb6b6d981143c69ea6002a9ed40fc36c5b28571a53addb37124ce1f10717d5",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "What date are you hoping to move in?",
    "ja_accepted": "何日に入居を希望していますか。",
    "source_pointer": "/3/scenes/3/questions/0/review_text/phrasings/2",
    "audio_sha256": "d30ffd97321c9612fab35d90dc925589d8d3eeefcdc5087b3dca18e4b3fa7753",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.move-in",
    "source_version": "5ffb6b6d981143c69ea6002a9ed40fc36c5b28571a53addb37124ce1f10717d5",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "On 10 January.",
    "ja_accepted": "1月10日です。",
    "source_pointer": "/3/scenes/3/questions/0/review_text/response/spoken_en_AU",
    "audio_sha256": "31c05a61293061073443b0a4fc7bd548f3605630ba68066128bb245a45230f0c",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.stay-length",
    "source_version": "b88ff372347ad13e6b4fac35fa81d14138172945b19421dfb6dc255ae06fb630",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "How long are you planning to stay?",
    "ja_accepted": "どのくらい滞在する予定ですか。",
    "source_pointer": "/3/scenes/3/questions/1/review_text/phrasings/0",
    "audio_sha256": "b46aaedc351549542701b30f9e5391571216fb0345d02a03d5f7531c2420fc1e",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.stay-length",
    "source_version": "b88ff372347ad13e6b4fac35fa81d14138172945b19421dfb6dc255ae06fb630",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "How long do you plan to live here?",
    "ja_accepted": "ここにどのくらい住む予定ですか。",
    "source_pointer": "/3/scenes/3/questions/1/review_text/phrasings/1",
    "audio_sha256": "bec163382b564bd7a0e2a140e616ac4fe77fdd0792ec35a50295c6cd4f8125c5",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.stay-length",
    "source_version": "b88ff372347ad13e6b4fac35fa81d14138172945b19421dfb6dc255ae06fb630",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "How long are you looking to stay for?",
    "ja_accepted": "どのくらい滞在する予定ですか。",
    "source_pointer": "/3/scenes/3/questions/1/review_text/phrasings/2",
    "audio_sha256": "19e370208bff12042eaaf9ffda4ae7e91920bec86a0b540f0c5b98f41979a9e0",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.stay-length",
    "source_version": "b88ff372347ad13e6b4fac35fa81d14138172945b19421dfb6dc255ae06fb630",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "About six months.",
    "ja_accepted": "約6か月です。",
    "source_pointer": "/3/scenes/3/questions/1/review_text/response/spoken_en_AU",
    "audio_sha256": "380a0ff36b64aae5ca3016a8798f022ad03014a12aea15d5c29ce7345cdd923b",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.weekly-rent",
    "source_version": "be2c5233ccef60a26edbdba3acb19ac9c3ec231de78a869c75b30141dc216df8",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "The rent is three hundred dollars a week.",
    "ja_accepted": "家賃は週300ドルです。",
    "source_pointer": "/3/scenes/3/questions/2/review_text/phrasings/0",
    "audio_sha256": "64fcb7c783fc2bdb4f97762193c9ba6d4042a8619c6d9006dd0aba192df5ccba",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.weekly-rent",
    "source_version": "be2c5233ccef60a26edbdba3acb19ac9c3ec231de78a869c75b30141dc216df8",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "It’s three hundred dollars per week in rent.",
    "ja_accepted": "家賃は週300ドルです。",
    "source_pointer": "/3/scenes/3/questions/2/review_text/phrasings/1",
    "audio_sha256": "c03e3d6b12bb03f0a5430bbc1db92cdfb68abfb6f5eeba841b00965eda9157ec",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.weekly-rent",
    "source_version": "be2c5233ccef60a26edbdba3acb19ac9c3ec231de78a869c75b30141dc216df8",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "The weekly rent is three hundred dollars.",
    "ja_accepted": "週の家賃は300ドルです。",
    "source_pointer": "/3/scenes/3/questions/2/review_text/phrasings/2",
    "audio_sha256": "d04be4bc56a623fe424e5bdd58ff58cdfcc168800c18d966cd9deb7dda3e71aa",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.weekly-rent",
    "source_version": "be2c5233ccef60a26edbdba3acb19ac9c3ec231de78a869c75b30141dc216df8",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Three hundred a week.",
    "ja_accepted": "週300ドルですね。",
    "source_pointer": "/3/scenes/3/questions/2/review_text/response/spoken_en_AU",
    "audio_sha256": "6778180002f5707e8dee91b774b57988e50e80b475cf7555acac2f2ec9d2f728",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.included",
    "source_version": "b53bbed144757dbf317d71f522a2535ea9ed8c88ed4103644ddedd5c78e73f2c",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "The rent includes electricity, water and internet.",
    "ja_accepted": "家賃には電気、水道、インターネットが含まれています。",
    "source_pointer": "/3/scenes/3/questions/3/review_text/phrasings/0",
    "audio_sha256": "6bd8f9c6b26017bfa166efffe5f9f4cd00ad91425ce1e82c5050ee5072268b3a",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.included",
    "source_version": "b53bbed144757dbf317d71f522a2535ea9ed8c88ed4103644ddedd5c78e73f2c",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Electricity, water and internet are included in the rent.",
    "ja_accepted": "電気、水道、インターネットは家賃に含まれています。",
    "source_pointer": "/3/scenes/3/questions/3/review_text/phrasings/1",
    "audio_sha256": "82ec53c8920cb33698baeae232d4fdb7250e30e502044062a8062c2ee7c71437",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.included",
    "source_version": "b53bbed144757dbf317d71f522a2535ea9ed8c88ed4103644ddedd5c78e73f2c",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "The rent covers water, electricity and internet.",
    "ja_accepted": "家賃には水道、電気、インターネットが含まれています。",
    "source_pointer": "/3/scenes/3/questions/3/review_text/phrasings/2",
    "audio_sha256": "5d64272d6f05c6b290ea5f52b2906a7a83dcdd3b91b1b0a0c43927b12d391a60",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.included",
    "source_version": "b53bbed144757dbf317d71f522a2535ea9ed8c88ed4103644ddedd5c78e73f2c",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Water, electricity and internet.",
    "ja_accepted": "水道、電気、インターネットですね。",
    "source_pointer": "/3/scenes/3/questions/3/review_text/response/spoken_en_AU",
    "audio_sha256": "a2b44954827afcf2f4b530ad12bcaab79ea9fd66142e5b20daab7b0c1e942761",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.bond",
    "source_version": "73b64611a0b04b02759ea4249e4d0c42c9714545b96d019e4d78b6f8769a1f8c",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "The bond is six hundred dollars.",
    "ja_accepted": "保証金は600ドルです。",
    "source_pointer": "/3/scenes/3/questions/4/review_text/phrasings/0",
    "audio_sha256": "c8682018d201df1a0a0608af0c35b08b427b76b752178f6bc781899f48d595b3",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.bond",
    "source_version": "73b64611a0b04b02759ea4249e4d0c42c9714545b96d019e4d78b6f8769a1f8c",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "The rental bond is six hundred dollars.",
    "ja_accepted": "賃貸の保証金は600ドルです。",
    "source_pointer": "/3/scenes/3/questions/4/review_text/phrasings/1",
    "audio_sha256": "4d3c3292594a4706a54fa6540b9a4baac40b654991ded32afba46cabb22fb0bb",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.bond",
    "source_version": "73b64611a0b04b02759ea4249e4d0c42c9714545b96d019e4d78b6f8769a1f8c",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "It’s a six-hundred-dollar bond.",
    "ja_accepted": "保証金は600ドルです。",
    "source_pointer": "/3/scenes/3/questions/4/review_text/phrasings/2",
    "audio_sha256": "4efd22475128504300a671e0903361b961aea2332789b183ded8d3e1f65b86bf",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.bond",
    "source_version": "73b64611a0b04b02759ea4249e4d0c42c9714545b96d019e4d78b6f8769a1f8c",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Six hundred dollars.",
    "ja_accepted": "600ドルですね。",
    "source_pointer": "/3/scenes/3/questions/4/review_text/response/spoken_en_AU",
    "audio_sha256": "94d97cd72c42bbff74af781b70e6e7453e7489490ef4968515693994051392a3",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.residents",
    "source_version": "a1ce49586da1e7691e1ddbdcd2684f8f5c7a4ce4c6848a84609d5c61fe5ca521",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Two other people live here.",
    "ja_accepted": "ここには他に2人住んでいます。",
    "source_pointer": "/3/scenes/3/questions/5/review_text/phrasings/0",
    "audio_sha256": "bc43df7c5cbfaaf21675f69527151e3665c18c10df38dac502ff4c2421e6be6c",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.residents",
    "source_version": "a1ce49586da1e7691e1ddbdcd2684f8f5c7a4ce4c6848a84609d5c61fe5ca521",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "There are two other people living here.",
    "ja_accepted": "ここには他に2人住んでいます。",
    "source_pointer": "/3/scenes/3/questions/5/review_text/phrasings/1",
    "audio_sha256": "76928b860d852cbbfd8094830cc9e319944653583f5bb5c530bb5767639b2ba8",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.residents",
    "source_version": "a1ce49586da1e7691e1ddbdcd2684f8f5c7a4ce4c6848a84609d5c61fe5ca521",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Two other housemates live here.",
    "ja_accepted": "ここには他に2人の同居人が住んでいます。",
    "source_pointer": "/3/scenes/3/questions/5/review_text/phrasings/2",
    "audio_sha256": "6a87ea30755e753a19e71bebd2ad6d3308affb44af54677c2749a4f2576ad9b7",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-share-house-inspection.residents",
    "source_version": "a1ce49586da1e7691e1ddbdcd2684f8f5c7a4ce4c6848a84609d5c61fe5ca521",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Two other people.",
    "ja_accepted": "他に2人ですね。",
    "source_pointer": "/3/scenes/3/questions/5/review_text/response/spoken_en_AU",
    "audio_sha256": "a1e894aa8d5679f2c96ab09c124b2157413f21f14491bd289f5b9dd5d61e1443",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-sharehouse-subtitle-review-v1.json",
    "review_sha256": "0653f22eaf67a75a6a1cd0018f944b05fd4f92b4d89500d0e69363808693aabf",
    "candidate_sha256": "5c61bb68d14e3150cd37ef558f2ef6941a9d0326fd7122d8c67a4dc5bb830905",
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
    "question_id": "au-share-house-inspection.move-in",
    "source_version": "5ffb6b6d981143c69ea6002a9ed40fc36c5b28571a53addb37124ce1f10717d5",
    "review_version_sha256": "1389c3bb8cbcc8a21d6c31c292b9594fc8019432128777cb5ea78ed1f0e3895d",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-share-house-realistic-v2-review.json",
    "original_sha256": "a106a32d75d2a7369cb6cc4259948de7ca131d992aed3e17b91539ec057129a8",
    "page": "au-share-house-realistic-v2-2026-12-04",
    "page_data_sha256": "b3eb5d5574825c402a5f2a175cf4ab95054a4e46c96c822ddcbd1d81f1910934",
    "page_manifest_sha256": "f0a8c4f3623896b505f8ab8e9150fbec0f5699f9838584915fa64649ecb52bbb",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-share-house-inspection.stay-length",
    "source_version": "b88ff372347ad13e6b4fac35fa81d14138172945b19421dfb6dc255ae06fb630",
    "review_version_sha256": "7d06bdff787e244b5c6fa32cbef2d632132ffa1ccb90f2bd560fa7237138ee40",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-share-house-realistic-v2-review.json",
    "original_sha256": "a106a32d75d2a7369cb6cc4259948de7ca131d992aed3e17b91539ec057129a8",
    "page": "au-share-house-realistic-v2-2026-12-04",
    "page_data_sha256": "b3eb5d5574825c402a5f2a175cf4ab95054a4e46c96c822ddcbd1d81f1910934",
    "page_manifest_sha256": "f0a8c4f3623896b505f8ab8e9150fbec0f5699f9838584915fa64649ecb52bbb",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-share-house-inspection.weekly-rent",
    "source_version": "be2c5233ccef60a26edbdba3acb19ac9c3ec231de78a869c75b30141dc216df8",
    "review_version_sha256": "87a093d7274425009ec232678a08c73161310492fd361be4bb489c1febe4b99d",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-share-house-realistic-v2-review.json",
    "original_sha256": "a106a32d75d2a7369cb6cc4259948de7ca131d992aed3e17b91539ec057129a8",
    "page": "au-share-house-realistic-v2-2026-12-04",
    "page_data_sha256": "b3eb5d5574825c402a5f2a175cf4ab95054a4e46c96c822ddcbd1d81f1910934",
    "page_manifest_sha256": "f0a8c4f3623896b505f8ab8e9150fbec0f5699f9838584915fa64649ecb52bbb",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-share-house-inspection.included",
    "source_version": "b53bbed144757dbf317d71f522a2535ea9ed8c88ed4103644ddedd5c78e73f2c",
    "review_version_sha256": "1819245a23bd34a616e7e0eb39840d2eb3fa9cd12890584d4daffe6e56c02327",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-share-house-realistic-v2-review.json",
    "original_sha256": "a106a32d75d2a7369cb6cc4259948de7ca131d992aed3e17b91539ec057129a8",
    "page": "au-share-house-realistic-v2-2026-12-04",
    "page_data_sha256": "b3eb5d5574825c402a5f2a175cf4ab95054a4e46c96c822ddcbd1d81f1910934",
    "page_manifest_sha256": "f0a8c4f3623896b505f8ab8e9150fbec0f5699f9838584915fa64649ecb52bbb",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-share-house-inspection.bond",
    "source_version": "73b64611a0b04b02759ea4249e4d0c42c9714545b96d019e4d78b6f8769a1f8c",
    "review_version_sha256": "cfe8236d763b5e3766ef873706a35d95dff8966b386d11c417ad5d971e852bb4",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-share-house-realistic-v2-review.json",
    "original_sha256": "a106a32d75d2a7369cb6cc4259948de7ca131d992aed3e17b91539ec057129a8",
    "page": "au-share-house-realistic-v2-2026-12-04",
    "page_data_sha256": "b3eb5d5574825c402a5f2a175cf4ab95054a4e46c96c822ddcbd1d81f1910934",
    "page_manifest_sha256": "f0a8c4f3623896b505f8ab8e9150fbec0f5699f9838584915fa64649ecb52bbb",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-share-house-inspection.residents",
    "source_version": "a1ce49586da1e7691e1ddbdcd2684f8f5c7a4ce4c6848a84609d5c61fe5ca521",
    "review_version_sha256": "cfc4253a8be8b92aba9388ccf212b5b2e92e5f4d324eacc53862d9ac437b1786",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-share-house-realistic-v2-review.json",
    "original_sha256": "a106a32d75d2a7369cb6cc4259948de7ca131d992aed3e17b91539ec057129a8",
    "page": "au-share-house-realistic-v2-2026-12-04",
    "page_data_sha256": "b3eb5d5574825c402a5f2a175cf4ab95054a4e46c96c822ddcbd1d81f1910934",
    "page_manifest_sha256": "f0a8c4f3623896b505f8ab8e9150fbec0f5699f9838584915fa64649ecb52bbb",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  }
]
```

## 12/03 同版題級原始收件

逐題固定來源、版本、原始匯出及同版狀態；原件 SHA `a712c6d8bfa5a8ce15126dc15db92fc8657193b2a502d2c41eb5cf0d824101c5`、清冊 SHA `6c566afc5df7f5835ad77f1e94d08185a4f93f83109efb5a6eb2ebb0cb19332f`、8766 快照 SHA `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。可採用僅限原題級及該版，未記逐語檢視；僅舊版表示此快照未見同版收件，不代表未審或拒絕。較新收件可覆蓋此歷史狀態，不能倒退套用；引用媒體雜湊不等於新增音訊採用或可重用權利。

```json
[
  {
    "question_id": "au-share-house-inspection.move-in",
    "batch": "scenes-au-student-01",
    "source_path": "scenes-au-student-01/draft-v8.json",
    "source_sha256": "782280b0c1279488dd28efe6e4b5109eeaa68d5428996c2ca898f0cefdcf49c5",
    "version_sha256": "5ffb6b6d981143c69ea6002a9ed40fc36c5b28571a53addb37124ce1f10717d5",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-student-01",
        "question_id": "au-share-house-inspection.move-in",
        "version_sha256": "5ffb6b6d981143c69ea6002a9ed40fc36c5b28571a53addb37124ce1f10717d5",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:23:39.359Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.move-in.p1.mp3",
        "sha256": "dec463da0f6f738f7f218beac44a7248872430dcaea7e7fc007d68101674967c",
        "actual_sha256": "dec463da0f6f738f7f218beac44a7248872430dcaea7e7fc007d68101674967c",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.move-in.p2.mp3",
        "sha256": "bf2503e45633bd5ca3808cd122cf627acfb94417658006e1b49bc31795aa2d67",
        "actual_sha256": "bf2503e45633bd5ca3808cd122cf627acfb94417658006e1b49bc31795aa2d67",
        "match": true
      },
      {
        "kind": "audio",
        "label": "fast_mix",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.move-in.p3-fast-mix.mp3",
        "sha256": "d30ffd97321c9612fab35d90dc925589d8d3eeefcdc5087b3dca18e4b3fa7753",
        "actual_sha256": "d30ffd97321c9612fab35d90dc925589d8d3eeefcdc5087b3dca18e4b3fa7753",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.move-in.response.mp3",
        "sha256": "31c05a61293061073443b0a4fc7bd548f3605630ba68066128bb245a45230f0c",
        "actual_sha256": "31c05a61293061073443b0a4fc7bd548f3605630ba68066128bb245a45230f0c",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-share-house-inspection.move-in.before.zh-Hant.svg",
        "sha256": "ee5e0172f1f8c272becf5b389773ce4a1d1101d9442a46b13e40367e4a40cd1c",
        "actual_sha256": "ee5e0172f1f8c272becf5b389773ce4a1d1101d9442a46b13e40367e4a40cd1c",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-share-house-inspection.move-in.after.zh-Hant.svg",
        "sha256": "834a9e817f2ef294d8d10872700058f96124847df05eb491e8b0a88b2b0420bd",
        "actual_sha256": "834a9e817f2ef294d8d10872700058f96124847df05eb491e8b0a88b2b0420bd",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-share-house-inspection.move-in.before.zh-Hans.svg",
        "sha256": "6a2139285f710cdf535e9ad891cc256c63b2dbee0a21a8316e7511cdd9c75b05",
        "actual_sha256": "6a2139285f710cdf535e9ad891cc256c63b2dbee0a21a8316e7511cdd9c75b05",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-share-house-inspection.move-in.after.zh-Hans.svg",
        "sha256": "3e099625cb4fe87eb918bde2f117ee90c8fd05e3210223aadecce2db9d5c482c",
        "actual_sha256": "3e099625cb4fe87eb918bde2f117ee90c8fd05e3210223aadecce2db9d5c482c",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-share-house-inspection.stay-length",
    "batch": "scenes-au-student-01",
    "source_path": "scenes-au-student-01/draft-v8.json",
    "source_sha256": "782280b0c1279488dd28efe6e4b5109eeaa68d5428996c2ca898f0cefdcf49c5",
    "version_sha256": "b88ff372347ad13e6b4fac35fa81d14138172945b19421dfb6dc255ae06fb630",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-student-01",
        "question_id": "au-share-house-inspection.stay-length",
        "version_sha256": "b88ff372347ad13e6b4fac35fa81d14138172945b19421dfb6dc255ae06fb630",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:23:56.025Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.stay-length.p1.mp3",
        "sha256": "b46aaedc351549542701b30f9e5391571216fb0345d02a03d5f7531c2420fc1e",
        "actual_sha256": "b46aaedc351549542701b30f9e5391571216fb0345d02a03d5f7531c2420fc1e",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.stay-length.p2.mp3",
        "sha256": "bec163382b564bd7a0e2a140e616ac4fe77fdd0792ec35a50295c6cd4f8125c5",
        "actual_sha256": "bec163382b564bd7a0e2a140e616ac4fe77fdd0792ec35a50295c6cd4f8125c5",
        "match": true
      },
      {
        "kind": "audio",
        "label": "fast_mix",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.stay-length.p3-fast-mix.mp3",
        "sha256": "19e370208bff12042eaaf9ffda4ae7e91920bec86a0b540f0c5b98f41979a9e0",
        "actual_sha256": "19e370208bff12042eaaf9ffda4ae7e91920bec86a0b540f0c5b98f41979a9e0",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.stay-length.response.mp3",
        "sha256": "380a0ff36b64aae5ca3016a8798f022ad03014a12aea15d5c29ce7345cdd923b",
        "actual_sha256": "380a0ff36b64aae5ca3016a8798f022ad03014a12aea15d5c29ce7345cdd923b",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-share-house-inspection.stay-length.before.zh-Hant.svg",
        "sha256": "ee5e0172f1f8c272becf5b389773ce4a1d1101d9442a46b13e40367e4a40cd1c",
        "actual_sha256": "ee5e0172f1f8c272becf5b389773ce4a1d1101d9442a46b13e40367e4a40cd1c",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-share-house-inspection.stay-length.after.zh-Hant.svg",
        "sha256": "cbf7c80db0aab4741f077f30ad042111aabc195a16fbdf1f5f319159ff3680e1",
        "actual_sha256": "cbf7c80db0aab4741f077f30ad042111aabc195a16fbdf1f5f319159ff3680e1",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-share-house-inspection.stay-length.before.zh-Hans.svg",
        "sha256": "6a2139285f710cdf535e9ad891cc256c63b2dbee0a21a8316e7511cdd9c75b05",
        "actual_sha256": "6a2139285f710cdf535e9ad891cc256c63b2dbee0a21a8316e7511cdd9c75b05",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-share-house-inspection.stay-length.after.zh-Hans.svg",
        "sha256": "a25690daad98f79c73aa6f5558ae2a41344fc667558b7b1379ef1cf19cdc2364",
        "actual_sha256": "a25690daad98f79c73aa6f5558ae2a41344fc667558b7b1379ef1cf19cdc2364",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-share-house-inspection.weekly-rent",
    "batch": "scenes-au-student-01",
    "source_path": "scenes-au-student-01/draft-v8.json",
    "source_sha256": "782280b0c1279488dd28efe6e4b5109eeaa68d5428996c2ca898f0cefdcf49c5",
    "version_sha256": "be2c5233ccef60a26edbdba3acb19ac9c3ec231de78a869c75b30141dc216df8",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-student-01",
        "question_id": "au-share-house-inspection.weekly-rent",
        "version_sha256": "be2c5233ccef60a26edbdba3acb19ac9c3ec231de78a869c75b30141dc216df8",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:23:54.916Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.weekly-rent.p1.mp3",
        "sha256": "64fcb7c783fc2bdb4f97762193c9ba6d4042a8619c6d9006dd0aba192df5ccba",
        "actual_sha256": "64fcb7c783fc2bdb4f97762193c9ba6d4042a8619c6d9006dd0aba192df5ccba",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.weekly-rent.p2.mp3",
        "sha256": "c03e3d6b12bb03f0a5430bbc1db92cdfb68abfb6f5eeba841b00965eda9157ec",
        "actual_sha256": "c03e3d6b12bb03f0a5430bbc1db92cdfb68abfb6f5eeba841b00965eda9157ec",
        "match": true
      },
      {
        "kind": "audio",
        "label": "fast_mix",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.weekly-rent.p3-fast-mix.mp3",
        "sha256": "d04be4bc56a623fe424e5bdd58ff58cdfcc168800c18d966cd9deb7dda3e71aa",
        "actual_sha256": "d04be4bc56a623fe424e5bdd58ff58cdfcc168800c18d966cd9deb7dda3e71aa",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.weekly-rent.response.mp3",
        "sha256": "6778180002f5707e8dee91b774b57988e50e80b475cf7555acac2f2ec9d2f728",
        "actual_sha256": "6778180002f5707e8dee91b774b57988e50e80b475cf7555acac2f2ec9d2f728",
        "match": true
      },
      {
        "kind": "images",
        "label": "before",
        "path": "scenes-au-student-01/visual-candidate-v3/au-share-house-inspection.weekly-rent.before.svg",
        "sha256": "8d674b47e9a183aa7991f001fe10de42ea6929ae1404c9a53f3128bd1f4a9d32",
        "actual_sha256": "8d674b47e9a183aa7991f001fe10de42ea6929ae1404c9a53f3128bd1f4a9d32",
        "match": true
      },
      {
        "kind": "images",
        "label": "after",
        "path": "scenes-au-student-01/visual-candidate-v3/au-share-house-inspection.weekly-rent.after.svg",
        "sha256": "25d72b1e1752cb53d0c57a34b75186646effc192a38aad6a2b53d7b053005cb9",
        "actual_sha256": "25d72b1e1752cb53d0c57a34b75186646effc192a38aad6a2b53d7b053005cb9",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-share-house-inspection.included",
    "batch": "scenes-au-student-01",
    "source_path": "scenes-au-student-01/draft-v8.json",
    "source_sha256": "782280b0c1279488dd28efe6e4b5109eeaa68d5428996c2ca898f0cefdcf49c5",
    "version_sha256": "b53bbed144757dbf317d71f522a2535ea9ed8c88ed4103644ddedd5c78e73f2c",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-student-01",
        "question_id": "au-share-house-inspection.included",
        "version_sha256": "b53bbed144757dbf317d71f522a2535ea9ed8c88ed4103644ddedd5c78e73f2c",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:24:16.392Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.included.p1.mp3",
        "sha256": "6bd8f9c6b26017bfa166efffe5f9f4cd00ad91425ce1e82c5050ee5072268b3a",
        "actual_sha256": "6bd8f9c6b26017bfa166efffe5f9f4cd00ad91425ce1e82c5050ee5072268b3a",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.included.p2.mp3",
        "sha256": "82ec53c8920cb33698baeae232d4fdb7250e30e502044062a8062c2ee7c71437",
        "actual_sha256": "82ec53c8920cb33698baeae232d4fdb7250e30e502044062a8062c2ee7c71437",
        "match": true
      },
      {
        "kind": "audio",
        "label": "fast_mix",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.included.p3-fast-mix.mp3",
        "sha256": "5d64272d6f05c6b290ea5f52b2906a7a83dcdd3b91b1b0a0c43927b12d391a60",
        "actual_sha256": "5d64272d6f05c6b290ea5f52b2906a7a83dcdd3b91b1b0a0c43927b12d391a60",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.included.response.mp3",
        "sha256": "a2b44954827afcf2f4b530ad12bcaab79ea9fd66142e5b20daab7b0c1e942761",
        "actual_sha256": "a2b44954827afcf2f4b530ad12bcaab79ea9fd66142e5b20daab7b0c1e942761",
        "match": true
      },
      {
        "kind": "images",
        "label": "before",
        "path": "scenes-au-student-01/visual-candidate-v3/au-share-house-inspection.included.before.svg",
        "sha256": "8d674b47e9a183aa7991f001fe10de42ea6929ae1404c9a53f3128bd1f4a9d32",
        "actual_sha256": "8d674b47e9a183aa7991f001fe10de42ea6929ae1404c9a53f3128bd1f4a9d32",
        "match": true
      },
      {
        "kind": "images",
        "label": "after",
        "path": "scenes-au-student-01/visual-candidate-v3/au-share-house-inspection.included.after.svg",
        "sha256": "0181c3d59b07b2c1a3a9c097bed63f0c5889dae33f14e72bc129de2ce8921fe3",
        "actual_sha256": "0181c3d59b07b2c1a3a9c097bed63f0c5889dae33f14e72bc129de2ce8921fe3",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-share-house-inspection.bond",
    "batch": "scenes-au-student-01",
    "source_path": "scenes-au-student-01/draft-v8.json",
    "source_sha256": "782280b0c1279488dd28efe6e4b5109eeaa68d5428996c2ca898f0cefdcf49c5",
    "version_sha256": "73b64611a0b04b02759ea4249e4d0c42c9714545b96d019e4d78b6f8769a1f8c",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-student-01",
        "question_id": "au-share-house-inspection.bond",
        "version_sha256": "73b64611a0b04b02759ea4249e4d0c42c9714545b96d019e4d78b6f8769a1f8c",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:24:22.666Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.bond.p1.mp3",
        "sha256": "c8682018d201df1a0a0608af0c35b08b427b76b752178f6bc781899f48d595b3",
        "actual_sha256": "c8682018d201df1a0a0608af0c35b08b427b76b752178f6bc781899f48d595b3",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.bond.p2.mp3",
        "sha256": "4d3c3292594a4706a54fa6540b9a4baac40b654991ded32afba46cabb22fb0bb",
        "actual_sha256": "4d3c3292594a4706a54fa6540b9a4baac40b654991ded32afba46cabb22fb0bb",
        "match": true
      },
      {
        "kind": "audio",
        "label": "fast_mix",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.bond.p3-fast-mix.mp3",
        "sha256": "4efd22475128504300a671e0903361b961aea2332789b183ded8d3e1f65b86bf",
        "actual_sha256": "4efd22475128504300a671e0903361b961aea2332789b183ded8d3e1f65b86bf",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.bond.response.mp3",
        "sha256": "94d97cd72c42bbff74af781b70e6e7453e7489490ef4968515693994051392a3",
        "actual_sha256": "94d97cd72c42bbff74af781b70e6e7453e7489490ef4968515693994051392a3",
        "match": true
      },
      {
        "kind": "images",
        "label": "before",
        "path": "scenes-au-student-01/visual-candidate-v3/au-share-house-inspection.bond.before.svg",
        "sha256": "8d674b47e9a183aa7991f001fe10de42ea6929ae1404c9a53f3128bd1f4a9d32",
        "actual_sha256": "8d674b47e9a183aa7991f001fe10de42ea6929ae1404c9a53f3128bd1f4a9d32",
        "match": true
      },
      {
        "kind": "images",
        "label": "after",
        "path": "scenes-au-student-01/visual-candidate-v3/au-share-house-inspection.bond.after.svg",
        "sha256": "25d72b1e1752cb53d0c57a34b75186646effc192a38aad6a2b53d7b053005cb9",
        "actual_sha256": "25d72b1e1752cb53d0c57a34b75186646effc192a38aad6a2b53d7b053005cb9",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-share-house-inspection.residents",
    "batch": "scenes-au-student-01",
    "source_path": "scenes-au-student-01/draft-v8.json",
    "source_sha256": "782280b0c1279488dd28efe6e4b5109eeaa68d5428996c2ca898f0cefdcf49c5",
    "version_sha256": "a1ce49586da1e7691e1ddbdcd2684f8f5c7a4ce4c6848a84609d5c61fe5ca521",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-student-01",
        "question_id": "au-share-house-inspection.residents",
        "version_sha256": "a1ce49586da1e7691e1ddbdcd2684f8f5c7a4ce4c6848a84609d5c61fe5ca521",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:24:40.442Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.residents.p1.mp3",
        "sha256": "bc43df7c5cbfaaf21675f69527151e3665c18c10df38dac502ff4c2421e6be6c",
        "actual_sha256": "bc43df7c5cbfaaf21675f69527151e3665c18c10df38dac502ff4c2421e6be6c",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.residents.p2.mp3",
        "sha256": "76928b860d852cbbfd8094830cc9e319944653583f5bb5c530bb5767639b2ba8",
        "actual_sha256": "76928b860d852cbbfd8094830cc9e319944653583f5bb5c530bb5767639b2ba8",
        "match": true
      },
      {
        "kind": "audio",
        "label": "fast_mix",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.residents.p3-fast-mix.mp3",
        "sha256": "6a87ea30755e753a19e71bebd2ad6d3308affb44af54677c2749a4f2576ad9b7",
        "actual_sha256": "6a87ea30755e753a19e71bebd2ad6d3308affb44af54677c2749a4f2576ad9b7",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-student-01/audio-candidate-v2/au-share-house-inspection.residents.response.mp3",
        "sha256": "a1e894aa8d5679f2c96ab09c124b2157413f21f14491bd289f5b9dd5d61e1443",
        "actual_sha256": "a1e894aa8d5679f2c96ab09c124b2157413f21f14491bd289f5b9dd5d61e1443",
        "match": true
      },
      {
        "kind": "images",
        "label": "before",
        "path": "scenes-au-student-01/visual-candidate-v3/au-share-house-inspection.residents.before.svg",
        "sha256": "8d674b47e9a183aa7991f001fe10de42ea6929ae1404c9a53f3128bd1f4a9d32",
        "actual_sha256": "8d674b47e9a183aa7991f001fe10de42ea6929ae1404c9a53f3128bd1f4a9d32",
        "match": true
      },
      {
        "kind": "images",
        "label": "after",
        "path": "scenes-au-student-01/visual-candidate-v3/au-share-house-inspection.residents.after.svg",
        "sha256": "b9ab7f374c11178cd7a039ca3022dfeab4bd7bdf48bf0a161b9f54d161836443",
        "actual_sha256": "b9ab7f374c11178cd7a039ca3022dfeab4bd7bdf48bf0a161b9f54d161836443",
        "match": true
      }
    ]
  }
]
```
