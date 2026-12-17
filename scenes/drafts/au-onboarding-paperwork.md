# 入職文件 — au-onboarding-paperwork

**舊版固定來源，非可發布定稿。** 客群：澳洲打工；來源 `source-8766-snapshot.json` SHA-256 `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。下列原始欄位完整照錄，包含題前、問法、選項／回應及媒體引用，正選僅以來源可證資料為準；來源若未明示則不得推斷。題前和答後不可互換；視覺、語音、音床、權利、詞條及 App 時序均待核。後續決定高於本基底；逐題未對齊的新決定與待決問題必須合併後才能交付。

## au-onboarding-paperwork.tfn

```json
{
  "audio": [
    {
      "label": "p1 Could you provide your tax file number?",
      "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.tfn.p1.mp3",
      "sha256": "995d663ad0752c0347c5f98c145c608c5dbdebad90f3d15bebab849a538b88f1",
      "transcript_verified": "Could you provide your tax file number?",
      "url": "/media/995d663ad0752c0347c5f98c145c608c5dbdebad90f3d15bebab849a538b88f1"
    },
    {
      "label": "p2 Can I have your TFN, please?",
      "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.tfn.p2.mp3",
      "sha256": "15655a632cfef6e634e8df782e5267e099f9e2c37ffae5760ac37ec4c115a8c5",
      "transcript_verified": "Can I have your TFN, please?",
      "url": "/media/15655a632cfef6e634e8df782e5267e099f9e2c37ffae5760ac37ec4c115a8c5"
    },
    {
      "label": "p3-fast-mix Please give us your tax file number.",
      "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.tfn.p3-fast-mix.mp3",
      "sha256": "2230d0962adc734209e1bc0c729333f33e94c058ea823463c88b3de9d1d0bae8",
      "transcript_verified": "Please give us your tax file number.",
      "url": "/media/2230d0962adc734209e1bc0c729333f33e94c058ea823463c88b3de9d1d0bae8"
    },
    {
      "label": "response I can provide it securely.",
      "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.tfn.response.mp3",
      "sha256": "a1c75b2cacd52f41877b2647d748bb8376108a755ca90e18481636e148cded58",
      "transcript_verified": "I can provide it securely.",
      "url": "/media/a1c75b2cacd52f41877b2647d748bb8376108a755ca90e18481636e148cded58"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你已準備好可安全提供的個人入職資料。",
  "disabled": false,
  "id": "au-onboarding-paperwork.tfn",
  "images": [
    {
      "label": "before zh-Hant",
      "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.tfn.zh-Hant.before.svg",
      "sha256": "488b06f725a2c240b61d9845eb39323bf39758810f6dec5898a4aec4b2e59187",
      "url": "/media/488b06f725a2c240b61d9845eb39323bf39758810f6dec5898a4aec4b2e59187"
    },
    {
      "label": "after zh-Hant",
      "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.tfn.zh-Hant.after.svg",
      "sha256": "a969471d4623d0e62224bba40b856fe567ac007d72376b96a1dedd394be61f41",
      "url": "/media/a969471d4623d0e62224bba40b856fe567ac007d72376b96a1dedd394be61f41"
    },
    {
      "label": "before zh-Hans",
      "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.tfn.zh-Hans.before.svg",
      "sha256": "6940e75fc4a665b75b55e7d2799fb8c292f8f4e17fe9b48ef21a74e88768f4ea",
      "url": "/media/6940e75fc4a665b75b55e7d2799fb8c292f8f4e17fe9b48ef21a74e88768f4ea"
    },
    {
      "label": "after zh-Hans",
      "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.tfn.zh-Hans.after.svg",
      "sha256": "ef76b86838f48f406043868a29ef54b05f944da8809d8d7c40cd440b5ae51cbe",
      "url": "/media/ef76b86838f48f406043868a29ef54b05f944da8809d8d7c40cd440b5ae51cbe"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "tax-file-number：本機候選為英文 TFN 示意、未見日本字樣，非官方文件；澳洲／雪梨適用性、正式 CDN 及實機未核准。",
      "learning": "zh-en",
      "missing_or_conditional": "",
      "recommended_candidates": [
        "tax-file-number"
      ]
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "提供税务档案号码",
        "zh_hant": "提供稅務檔案號碼"
      },
      {
        "id": "b",
        "zh_hans": "提供银行卡密码",
        "zh_hant": "提供銀行卡密碼"
      },
      {
        "id": "c",
        "zh_hans": "提供护照照片",
        "zh_hant": "提供護照照片"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "提供税务档案号码。",
    "feedback_zh_hant": "提供稅務檔案號碼。",
    "id": "au-onboarding-paperwork.tfn",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "稅號文件標頭會洩題；題前禁顯，答後僅為虛構示意，不顯示真實稅號。"
    },
    "meaning_zh_hant": "請提供 TFN",
    "media": {
      "app_test": "未進行",
      "human_listening": "未進行",
      "p1_p2_p3": "TTS 尚未產生；p3 需實際加速並疊合法情境音",
      "response": "待生成，動作不配音",
      "visual": "逐題狀態及圖鑑條件見 image_timing；場面圖尚未製作與實測"
    },
    "on_correct_internal": "完成聽辨後先顯示正解及解說，再顯示 response_context，然後才要求口語回應或顯示／播放示範回應；繼續。",
    "on_wrong_internal": "完成聽辨後先顯示正解及解說，不重試；再顯示 response_context，然後才要求口語回應或顯示／播放示範回應；繼續。",
    "phrasings": [
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-onboarding-paperwork.tfn.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Could you provide your tax file number?",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-onboarding-paperwork.tfn.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Can I have your TFN, please?",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-onboarding-paperwork.tfn.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "Please give us your tax file number.",
        "voice": null
      }
    ],
    "pre_zh_hans": "你已准备好可安全提供的个人入职资料。",
    "pre_zh_hant": "你已準備好可安全提供的個人入職資料。",
    "response": "I can provide it securely.",
    "response_context": {
      "timing": "聽辨選擇作答完成後，不論正誤，先顯示此虛構人物設定；再要求口語回應或顯示／播放示範回應。聽辨作答前不可顯示；實際時序待測試。",
      "zh_hans": "此虚构人物已有税号，可通过安全方式提供。",
      "zh_hant": "此虛構人物已有稅號，可透過安全方式提供。"
    },
    "response_zh_hans": "我可以通过安全方式提供。",
    "response_zh_hant": "我可以透過安全方式提供。",
    "source_scope": {
      "scope": "myGov 支持雇主入職時詢問 TFN 和基金資料及 TFN declaration；不推定所有人的資格、已有基金或特定扣稅結果。",
      "source": "https://my.gov.au/en/services/work/starting-a-job/what-your-employer-needs-from-you/providing-financial-details-to-your-employer",
      "status": "受限語境候選，待獨立審查；原 ATO 正文要求未解除前維持停用"
    },
    "speaker": "經理",
    "work_time": {
      "review": "回應前提顯示時序修訂待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_override": "scenes-au-wh-01/draft-v8.json",
  "source_override_sha256": "1ac6d02fe952609afcfbee2000ca83991bc156319a5e71a2644a157890bcf45f",
  "source_path": "scenes-au-wh-01/draft-v8.json",
  "source_sha256": "1ac6d02fe952609afcfbee2000ca83991bc156319a5e71a2644a157890bcf45f",
  "version_sha256": "9f8bba475e75f59bc8f37726754cc4923c196dfb6f58fda4ee11f375fd2a61e5",
  "warning": "虛構入職案例；已有 TFN 僅屬答後設定，不依簽證推定稅務身分。ATO 參考含 2026 年指引及 2024 年範例；新版待審，正式 App 未驗。"
}
```
## au-onboarding-paperwork.declaration

```json
{
  "audio": [
    {
      "label": "p1 Please complete the TFN declaration.",
      "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.declaration.p1.mp3",
      "sha256": "483619a5a8bd9718c82a0597f384a956a112a51c46adafce9ac69b96d60506d0",
      "transcript_verified": "Please complete the TFN declaration.",
      "url": "/media/483619a5a8bd9718c82a0597f384a956a112a51c46adafce9ac69b96d60506d0"
    },
    {
      "label": "p2 Could you fill in the tax file number declaration?",
      "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.declaration.p2.mp3",
      "sha256": "c869a7751e280291ecf24519cd72a842a7a256aa274b3f1809422a909121ab4b",
      "transcript_verified": "Could you fill in the tax file number declaration?",
      "url": "/media/c869a7751e280291ecf24519cd72a842a7a256aa274b3f1809422a909121ab4b"
    },
    {
      "label": "p3-fast-mix Can you complete this TFN declaration form?",
      "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.declaration.p3-fast-mix.mp3",
      "sha256": "7bbf32cb29d2692759313d74e9ae876544b30f8442c4f17d045091d34f7f5c9e",
      "transcript_verified": "Can you complete this TFN declaration form?",
      "url": "/media/7bbf32cb29d2692759313d74e9ae876544b30f8442c4f17d045091d34f7f5c9e"
    },
    {
      "label": "response I’ll fill it in.",
      "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.declaration.response.mp3",
      "sha256": "fd8a70316116fbfe7edb5b90298328bca14ce42ec0c5cf5d908a389e2df7cdff",
      "transcript_verified": "I’ll fill it in.",
      "url": "/media/fd8a70316116fbfe7edb5b90298328bca14ce42ec0c5cf5d908a389e2df7cdff"
    }
  ],
  "batch": "scenes-au-wh-01",
  "candidate_revision": {
    "candidate_file_sha256": "41d4cbcb4c772bfb47cc96e8f8f85f3f17f72642ef11c8705992f5ed7fc09648",
    "candidate_path": "scenes-three-audiences/au-reveal-context-options-final-2026-12-03/candidates.json",
    "candidate_sha256": "9093cee557dfba8c0e8c4235ab3a0d123c519b7f329a1eb0f3359aeba60c89f8",
    "scope": "isolated review proposal; not a learner state machine",
    "source_version_sha256": "c42adf13700ad84c16cd7ee9446cafc617cfd412587bc0e39690d497d3236e1a",
    "unapproved": true
  },
  "context": "你正在辦理入職，經理遞來一張虛構的空白資料表。",
  "disabled": false,
  "id": "au-onboarding-paperwork.declaration",
  "images": [
    {
      "label": "before zh-Hant",
      "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.declaration.zh-Hant.before.svg",
      "sha256": "de0857a52dc6ceb0d3ef233b8f6da78cc32ee69cf67e61fe9df3be762bf2fe1e",
      "url": "/media/de0857a52dc6ceb0d3ef233b8f6da78cc32ee69cf67e61fe9df3be762bf2fe1e"
    },
    {
      "label": "after zh-Hant",
      "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.declaration.zh-Hant.after.svg",
      "sha256": "970135e42eebff1f7cea355a9ee910b0f3c05b04434f393d7b79ac165dbe9866",
      "url": "/media/970135e42eebff1f7cea355a9ee910b0f3c05b04434f393d7b79ac165dbe9866"
    },
    {
      "label": "before zh-Hans",
      "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.declaration.zh-Hans.before.svg",
      "sha256": "bd1f7d3d53e60016cbddc983447c317abb96f2f80052c197d0178246df3b225e",
      "url": "/media/bd1f7d3d53e60016cbddc983447c317abb96f2f80052c197d0178246df3b225e"
    },
    {
      "label": "after zh-Hans",
      "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.declaration.zh-Hans.after.svg",
      "sha256": "e1720bf4ea5bd1f939d4e3907765da79284aa97ef18a298de92f0cb8adaabd28",
      "url": "/media/e1720bf4ea5bd1f939d4e3907765da79284aa97ef18a298de92f0cb8adaabd28"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "tax-file-number：本機候選為英文 TFN 示意、未見日本字樣，非官方文件；澳洲／雪梨適用性、正式 CDN 及實機未核准。",
      "learning": "zh-en",
      "missing_or_conditional": "TFN declaration 表單本身待查詞；實際可用線上或紙本方式。",
      "recommended_candidates": [
        "tax-file-number"
      ]
    },
    "choices": [
      {
        "id": "a",
        "zh-Hans": "填写税号申报表",
        "zh-Hant": "填寫稅號申報表"
      },
      {
        "id": "super-form",
        "zh-Hans": "填写养老金账户选择表",
        "zh-Hant": "填寫退休金帳戶選擇表"
      },
      {
        "id": "contact-form",
        "zh-Hans": "填写员工联系资料表",
        "zh-Hant": "填寫員工聯絡資料表"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "填写税号申报表。",
    "feedback_zh_hant": "填寫稅號申報表。",
    "id": "au-onboarding-paperwork.declaration",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "稅號文件標頭會洩題；題前禁顯，答後僅為虛構示意，不顯示真實稅號。"
    },
    "meaning_zh_hant": "請填 TFN 申報表",
    "media": {
      "app_test": "未進行",
      "human_listening": "未進行",
      "p1_p2_p3": "TTS 尚未產生；p3 需實際加速並疊合法情境音",
      "response": "待生成，動作不配音",
      "visual": "逐題狀態及圖鑑條件見 image_timing；場面圖尚未製作與實測"
    },
    "on_correct_internal": "顯示正解、回應及解說；繼續",
    "on_wrong_internal": "顯示正解與解說；不重試，繼續",
    "phrasings": [
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-onboarding-paperwork.declaration.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Please complete the TFN declaration.",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-onboarding-paperwork.declaration.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Could you fill in the tax file number declaration?",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-onboarding-paperwork.declaration.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "Can you complete this TFN declaration form?",
        "voice": null
      }
    ],
    "pre_zh_hans": "你正在办理入职，经理递来一张虚构的空白资料表。",
    "pre_zh_hant": "你正在辦理入職，經理遞來一張虛構的空白資料表。",
    "response": "I’ll fill it in.",
    "response_zh_hans": "我会填写。",
    "response_zh_hant": "我會填寫。",
    "source_scope": {
      "scope": "myGov 支持雇主入職時詢問 TFN 和基金資料及 TFN declaration；不推定所有人的資格、已有基金或特定扣稅結果。",
      "source": "https://my.gov.au/en/services/work/starting-a-job/what-your-employer-needs-from-you/providing-financial-details-to-your-employer",
      "status": "受限語境候選，待獨立審查；原 ATO 正文要求未解除前維持停用"
    },
    "speaker": "經理",
    "work_time": {
      "review": "v2 已獨立複審；v3 待複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_override": "scenes-au-wh-01/draft-v8.json",
  "source_override_sha256": "1ac6d02fe952609afcfbee2000ca83991bc156319a5e71a2644a157890bcf45f",
  "source_path": "scenes-au-wh-01/draft-v8.json",
  "source_sha256": "1ac6d02fe952609afcfbee2000ca83991bc156319a5e71a2644a157890bcf45f",
  "version_sha256": "30bf230f44f229d9cc8970c13f6f038c1492c7a85135a998b7fb6748ab744013",
  "warning": "虛構入職案例；表格為示意，不代表必須紙本或真實官方版型。ATO 參考含 2026 年指引及 2024 年範例；新版待審，正式 App 未驗。"
}
```
## au-onboarding-paperwork.super

```json
{
  "audio": [
    {
      "label": "p1 Do you have a super fund?",
      "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.super.p1.mp3",
      "sha256": "332212f6a44276c07587282eeaf84021d60c13ae0af1fbce8c996f23e59adf89",
      "transcript_verified": "Do you have a super fund?",
      "url": "/media/332212f6a44276c07587282eeaf84021d60c13ae0af1fbce8c996f23e59adf89"
    },
    {
      "label": "p2 Have you got a superannuation fund?",
      "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.super.p2.mp3",
      "sha256": "ff83a76af0ca5cfba7542414a4d48f24e4aec56bc1eb866fa5d5f00e8e9fd344",
      "transcript_verified": "Have you got a superannuation fund?",
      "url": "/media/ff83a76af0ca5cfba7542414a4d48f24e4aec56bc1eb866fa5d5f00e8e9fd344"
    },
    {
      "label": "p3-fast-mix Do you already have a super account?",
      "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.super.p3-fast-mix.mp3",
      "sha256": "d429e80ef0080af3cbed77fede7b2f90d77cdc2091390c850ff6fdf6b19699e4",
      "transcript_verified": "Do you already have a super account?",
      "url": "/media/d429e80ef0080af3cbed77fede7b2f90d77cdc2091390c850ff6fdf6b19699e4"
    },
    {
      "label": "response Yes, I have a super fund.",
      "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.super.response.mp3",
      "sha256": "7a2623f044fb1bb97687efd73f19c616ea9da615ce754f7258c6118580e11bf0",
      "transcript_verified": "Yes, I have a super fund.",
      "url": "/media/7a2623f044fb1bb97687efd73f19c616ea9da615ce754f7258c6118580e11bf0"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你已準備好個人入職資料。",
  "disabled": false,
  "id": "au-onboarding-paperwork.super",
  "images": [
    {
      "label": "before zh-Hant",
      "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.super.zh-Hant.before.svg",
      "sha256": "488b06f725a2c240b61d9845eb39323bf39758810f6dec5898a4aec4b2e59187",
      "url": "/media/488b06f725a2c240b61d9845eb39323bf39758810f6dec5898a4aec4b2e59187"
    },
    {
      "label": "after zh-Hant",
      "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.super.zh-Hant.after.svg",
      "sha256": "3f79f07510c1e03a9cbe3fec7cb3b70ba707bc8cba7f936c0abe5faa73afb5f1",
      "url": "/media/3f79f07510c1e03a9cbe3fec7cb3b70ba707bc8cba7f936c0abe5faa73afb5f1"
    },
    {
      "label": "before zh-Hans",
      "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.super.zh-Hans.before.svg",
      "sha256": "6940e75fc4a665b75b55e7d2799fb8c292f8f4e17fe9b48ef21a74e88768f4ea",
      "url": "/media/6940e75fc4a665b75b55e7d2799fb8c292f8f4e17fe9b48ef21a74e88768f4ea"
    },
    {
      "label": "after zh-Hans",
      "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.super.zh-Hans.after.svg",
      "sha256": "78e3fcc0727f3de61b40a70d590e6cc7a1bf0f8fd2d04a444f6cf68dfcea078a",
      "url": "/media/78e3fcc0727f3de61b40a70d590e6cc7a1bf0f8fd2d04a444f6cf68dfcea078a"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "superannuation：本機候選為 SUPER 示意報表，未見日本格式；澳洲／雪梨適用性、正式 CDN 及實機未核准。",
      "learning": "zh-en",
      "missing_or_conditional": "",
      "recommended_candidates": [
        "superannuation"
      ]
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "是否已有退休金基金",
        "zh_hant": "是否已有退休金基金"
      },
      {
        "id": "b",
        "zh_hans": "是否已有银行贷款",
        "zh_hant": "是否已有銀行貸款"
      },
      {
        "id": "c",
        "zh_hans": "是否要加班",
        "zh_hant": "是否要加班"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "是否已有退休金基金。",
    "feedback_zh_hant": "是否已有退休金基金。",
    "id": "au-onboarding-paperwork.super",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "候選圖為示意報表，不代表個人實際基金資料；題前禁顯。"
    },
    "meaning_zh_hant": "問是否有 super 帳戶",
    "media": {
      "app_test": "未進行",
      "human_listening": "未進行",
      "p1_p2_p3": "TTS 尚未產生；p3 需實際加速並疊合法情境音",
      "response": "待生成，動作不配音",
      "visual": "逐題狀態及圖鑑條件見 image_timing；場面圖尚未製作與實測"
    },
    "on_correct_internal": "完成聽辨後先顯示正解及解說，再顯示 response_context，然後才要求口語回應或顯示／播放示範回應；繼續。",
    "on_wrong_internal": "完成聽辨後先顯示正解及解說，不重試；再顯示 response_context，然後才要求口語回應或顯示／播放示範回應；繼續。",
    "phrasings": [
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-onboarding-paperwork.super.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Do you have a super fund?",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-onboarding-paperwork.super.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Have you got a superannuation fund?",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-onboarding-paperwork.super.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "Do you already have a super account?",
        "voice": null
      }
    ],
    "pre_zh_hans": "你已准备好个人入职资料。",
    "pre_zh_hant": "你已準備好個人入職資料。",
    "response": "Yes, I have a super fund.",
    "response_context": {
      "timing": "聽辨選擇作答完成後，不論正誤，先顯示此虛構人物設定；再要求口語回應或顯示／播放示範回應。聽辨作答前不可顯示；實際時序待測試。",
      "zh_hans": "本例的虚构人物已有退休金基金。",
      "zh_hant": "本例的虛構人物已有退休金基金。"
    },
    "response_zh_hans": "有，我有退休金基金。",
    "response_zh_hant": "有，我有退休金基金。",
    "source_scope": {
      "scope": "myGov 支持雇主入職時詢問 TFN 和基金資料及 TFN declaration；不推定所有人的資格、已有基金或特定扣稅結果。",
      "source": "https://my.gov.au/en/services/work/starting-a-job/what-your-employer-needs-from-you/providing-financial-details-to-your-employer",
      "status": "受限語境候選，待獨立審查；原 ATO 正文要求未解除前維持停用"
    },
    "speaker": "經理",
    "work_time": {
      "review": "回應前提顯示時序修訂待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_override": "scenes-au-wh-01/draft-v8.json",
  "source_override_sha256": "1ac6d02fe952609afcfbee2000ca83991bc156319a5e71a2644a157890bcf45f",
  "source_path": "scenes-au-wh-01/draft-v8.json",
  "source_sha256": "1ac6d02fe952609afcfbee2000ca83991bc156319a5e71a2644a157890bcf45f",
  "version_sha256": "71892b6025b05516d81d7254a4d8d689ae3a7abb8e5f90cfff231c2c775218ef",
  "warning": "虛構入職案例；已有基金只屬本例，不代表人人均有或可選基金。ATO 參考資料含 2026 年指引及 2023 年表格示例；新版待審，正式 App 未驗。"
}
```
## au-onboarding-paperwork.bank-details

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-nine-v1/au-onboarding-paperwork.bank-details.p1.mp3",
      "sha256": "1e70c38c1662cf4ec1f3d45aca4d41a8758d40febe610c0c5281abc1480ab133",
      "transcript_verified": "Could you provide your BSB and account number?",
      "url": "/media/1e70c38c1662cf4ec1f3d45aca4d41a8758d40febe610c0c5281abc1480ab133"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-nine-v1/au-onboarding-paperwork.bank-details.p2.mp3",
      "sha256": "427f61d9e5ad880afa19904708ff2249f0d630f671f8d7e27067fd9e94833a9f",
      "transcript_verified": "Can I have your BSB and bank account number?",
      "url": "/media/427f61d9e5ad880afa19904708ff2249f0d630f671f8d7e27067fd9e94833a9f"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-nine-v1/au-onboarding-paperwork.bank-details.p3.mix.mp3",
      "sha256": "4edf3fb1e18d97647097d9047cab86f81e72588cb276229a37d88377a31732ff",
      "transcript_verified": "Please give us your bank BSB and account number.",
      "url": "/media/4edf3fb1e18d97647097d9047cab86f81e72588cb276229a37d88377a31732ff"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-nine-v1/au-onboarding-paperwork.bank-details.response.mp3",
      "sha256": "503e8cd8c9f6e48c4cda77dbfb273b6dd92e5f5c35ae2e4256b677f554422dda",
      "transcript_verified": "I’ll provide them securely.",
      "url": "/media/503e8cd8c9f6e48c4cda77dbfb273b6dd92e5f5c35ae2e4256b677f554422dda"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你在虛構餐廳辦理入職。",
  "disabled": false,
  "id": "au-onboarding-paperwork.bank-details",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-onboarding-paperwork.bank-details.before.svg",
      "sha256": "8d306b4403a9f7418a3a62934d3b450d115a51713f47a387af4b6c8972828bf5",
      "url": "/media/8d306b4403a9f7418a3a62934d3b450d115a51713f47a387af4b6c8972828bf5"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-onboarding-paperwork.bank-details.after.svg",
      "sha256": "18a539929a6df2c5f49469189f74444ec4d2320326fa16307884cfabb1ad1b59",
      "url": "/media/18a539929a6df2c5f49469189f74444ec4d2320326fa16307884cfabb1ad1b59"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "本題無已核實候選圖片；澳洲／雪梨適用性及是否誤用日本外觀待取得實圖後確認，缺詞由圖鑑流程查重。",
      "learning": "zh-en",
      "missing_or_conditional": "BSB 和銀行帳號詞條待查重；不輸入真實資料。",
      "recommended_candidates": []
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "提供 BSB 与账号",
        "zh_hant": "提供 BSB 與帳號"
      },
      {
        "id": "b",
        "zh_hans": "提供银行登录密码",
        "zh_hant": "提供銀行登入密碼"
      },
      {
        "id": "c",
        "zh_hans": "提供信用卡安全码",
        "zh_hant": "提供信用卡安全碼"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "提供 BSB 与账号。",
    "feedback_zh_hant": "提供 BSB 與帳號。",
    "id": "au-onboarding-paperwork.bank-details",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "題前表單不顯示 BSB、帳號、密碼或安全碼等目標欄；答後只可用虛構欄位，不收真資料。"
    },
    "meaning_zh_hant": "請提供 BSB 與帳號",
    "media": {
      "app_test": "未進行",
      "human_listening": "未進行",
      "p1_p2_p3": "TTS 尚未產生；p3 需實際加速並疊合法情境音",
      "response": "待生成，動作不配音",
      "visual": "逐題狀態及圖鑑條件見 image_timing；場面圖尚未製作與實測"
    },
    "on_correct_internal": "聽辨完成後顯示正解與解說，再顯示 response_context，然後才要求或示範回應；繼續。",
    "on_wrong_internal": "聽辨完成後顯示正解與解說，不重試；再顯示 response_context，然後才要求或示範回應；繼續。",
    "phrasings": [
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-onboarding-paperwork.bank-details.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Could you provide your BSB and account number?",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-onboarding-paperwork.bank-details.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Can I have your BSB and bank account number?",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-onboarding-paperwork.bank-details.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "Please give us your bank BSB and account number.",
        "voice": null
      }
    ],
    "pre_zh_hans": "你在虚构餐厅办理入职。",
    "pre_zh_hant": "你在虛構餐廳辦理入職。",
    "response": "I’ll provide them securely.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "经理正说明薪资资料；画面中的表单为虚构示意。",
      "zh_hant": "經理正說明薪資資料；畫面中的表單為虛構示意。"
    },
    "response_zh_hans": "我会通过安全方式提供。",
    "response_zh_hant": "我會透過安全方式提供。",
    "speaker": "經理",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "704136dfa54cc70665fe8dc1c7ea2991b953a492d599253abdfe9a6282e3b1ec"
}
```
## au-onboarding-paperwork.emergency

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-nine-v1/au-onboarding-paperwork.emergency.p1.mp3",
      "sha256": "7f4a8130b76408657c307cce49b438f3c81b0108a0c63bd638b00d95e6e30704",
      "transcript_verified": "Who is your emergency contact?",
      "url": "/media/7f4a8130b76408657c307cce49b438f3c81b0108a0c63bd638b00d95e6e30704"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-nine-v1/au-onboarding-paperwork.emergency.p2.mp3",
      "sha256": "ece2e1684060f5a24dc9e7bf42f0131e276a8de1726ff8014c4aa28abc1c7f8b",
      "transcript_verified": "Can you give us an emergency contact?",
      "url": "/media/ece2e1684060f5a24dc9e7bf42f0131e276a8de1726ff8014c4aa28abc1c7f8b"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-nine-v1/au-onboarding-paperwork.emergency.p3.mix.mp3",
      "sha256": "1ed28e148eae4600947712788f6ed292c6e8c61ab49eca46093aca50f82c0551",
      "transcript_verified": "Please provide the name of your emergency contact.",
      "url": "/media/1ed28e148eae4600947712788f6ed292c6e8c61ab49eca46093aca50f82c0551"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-nine-v1/au-onboarding-paperwork.emergency.response.mp3",
      "sha256": "f488e602c39bcad0b14b02b2d1fedce9293dde135568333a0620b2659b46c054",
      "transcript_verified": "I’ll provide their details.",
      "url": "/media/f488e602c39bcad0b14b02b2d1fedce9293dde135568333a0620b2659b46c054"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你在虛構餐廳辦理入職。",
  "disabled": false,
  "id": "au-onboarding-paperwork.emergency",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-onboarding-paperwork.emergency.before.svg",
      "sha256": "538286e3e8df239f3fb75a8d3610a6a5d21a11e0afb4a8ff557172295bfdcae0",
      "url": "/media/538286e3e8df239f3fb75a8d3610a6a5d21a11e0afb4a8ff557172295bfdcae0"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-onboarding-paperwork.emergency.after.svg",
      "sha256": "8ac3c82804eb77c9f791233c0b07f3f6c82baeb49aa1ac9a8e736cc51314cebc",
      "url": "/media/8ac3c82804eb77c9f791233c0b07f3f6c82baeb49aa1ac9a8e736cc51314cebc"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "本題無已核實候選圖片；澳洲／雪梨適用性及是否誤用日本外觀待取得實圖後確認，缺詞由圖鑑流程查重。",
      "learning": "zh-en",
      "missing_or_conditional": "緊急聯絡人詞條待查重。",
      "recommended_candidates": []
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "提供紧急联系人",
        "zh_hant": "提供緊急聯絡人"
      },
      {
        "id": "b",
        "zh_hans": "提供主管姓名",
        "zh_hant": "提供主管姓名"
      },
      {
        "id": "c",
        "zh_hans": "提供上班地址",
        "zh_hant": "提供上班地址"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "提供紧急联系人。",
    "feedback_zh_hant": "提供緊急聯絡人。",
    "id": "au-onboarding-paperwork.emergency",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "不得洩答或與題目設定衝突；畫面待製作、審查與實測。"
    },
    "meaning_zh_hant": "請提供緊急聯絡人",
    "media": {
      "app_test": "未進行",
      "human_listening": "未進行",
      "p1_p2_p3": "TTS 尚未產生；p3 需實際加速並疊合法情境音",
      "response": "待生成，動作不配音",
      "visual": "逐題狀態及圖鑑條件見 image_timing；場面圖尚未製作與實測"
    },
    "on_correct_internal": "聽辨完成後顯示正解與解說，再顯示 response_context，然後才要求或示範回應；繼續。",
    "on_wrong_internal": "聽辨完成後顯示正解與解說，不重試；再顯示 response_context，然後才要求或示範回應；繼續。",
    "phrasings": [
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-onboarding-paperwork.emergency.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Who is your emergency contact?",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-onboarding-paperwork.emergency.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Can you give us an emergency contact?",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-onboarding-paperwork.emergency.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "Please provide the name of your emergency contact.",
        "voice": null
      }
    ],
    "pre_zh_hans": "你在虚构餐厅办理入职。",
    "pre_zh_hant": "你在虛構餐廳辦理入職。",
    "response": "I’ll provide their details.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "你已准备一位虚构紧急联系人。",
      "zh_hant": "你已準備一位虛構緊急聯絡人。"
    },
    "response_zh_hans": "我会提供联系资料。",
    "response_zh_hant": "我會提供聯絡資料。",
    "speaker": "經理",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "7efd6ee64c6aad4410f9d0a45222d94f76b221b3b63f53b576448dd8f13634ac"
}
```
## au-onboarding-paperwork.pay-cycle

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-nine-v1/au-onboarding-paperwork.pay-cycle.p1.mp3",
      "sha256": "784baac5cc9f4dec2513354887ddae320c2c1b84aafea7d0a83b2dfb6e865ee5",
      "transcript_verified": "You’ll be paid fortnightly.",
      "url": "/media/784baac5cc9f4dec2513354887ddae320c2c1b84aafea7d0a83b2dfb6e865ee5"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-nine-v1/au-onboarding-paperwork.pay-cycle.p2.mp3",
      "sha256": "46ee927011105b832d8f46dbd3ea04c88529ef7cfd44867268eed65b7fa973a9",
      "transcript_verified": "We pay every two weeks.",
      "url": "/media/46ee927011105b832d8f46dbd3ea04c88529ef7cfd44867268eed65b7fa973a9"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-nine-v1/au-onboarding-paperwork.pay-cycle.p3.mix.mp3",
      "sha256": "8db2238bca537c7f974050bd170e3dbd26730dc53538840fbd62ddbc2b6e5086",
      "transcript_verified": "Your pay is fortnightly, every two weeks.",
      "url": "/media/8db2238bca537c7f974050bd170e3dbd26730dc53538840fbd62ddbc2b6e5086"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-nine-v1/au-onboarding-paperwork.pay-cycle.response.mp3",
      "sha256": "be69d48ac10a27049736ffa77a767ac0c5e4106579e7ff48286506408e68ab5a",
      "transcript_verified": "Every two weeks.",
      "url": "/media/be69d48ac10a27049736ffa77a767ac0c5e4106579e7ff48286506408e68ab5a"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你在虛構餐廳辦理入職。",
  "disabled": false,
  "id": "au-onboarding-paperwork.pay-cycle",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-onboarding-paperwork.pay-cycle.before.svg",
      "sha256": "538286e3e8df239f3fb75a8d3610a6a5d21a11e0afb4a8ff557172295bfdcae0",
      "url": "/media/538286e3e8df239f3fb75a8d3610a6a5d21a11e0afb4a8ff557172295bfdcae0"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-onboarding-paperwork.pay-cycle.after.svg",
      "sha256": "e2d89b4263bc7b9fb425b3da166c8070319fa335543920f039ec7aa0f1dfcfaa",
      "url": "/media/e2d89b4263bc7b9fb425b3da166c8070319fa335543920f039ec7aa0f1dfcfaa"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "本題無已核實候選圖片；澳洲／雪梨適用性及是否誤用日本外觀待取得實圖後確認，缺詞由圖鑑流程查重。",
      "learning": "zh-en",
      "missing_or_conditional": "pay slip 僅作相關詞，不等於薪資週期；直接詞條待查重。",
      "recommended_candidates": []
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "每两周发薪一次",
        "zh_hant": "每兩週發薪一次"
      },
      {
        "id": "b",
        "zh_hans": "每周发薪一次",
        "zh_hant": "每週發薪一次"
      },
      {
        "id": "c",
        "zh_hans": "每月发薪一次",
        "zh_hant": "每月發薪一次"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "每两周发薪一次。",
    "feedback_zh_hant": "每兩週發薪一次。",
    "id": "au-onboarding-paperwork.pay-cycle",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "pay-slip 只屬相關詞彙，不等於發薪週期；不得將它當成本題週期證據。"
    },
    "meaning_zh_hant": "告知每兩週發薪",
    "media": {
      "app_test": "未進行",
      "human_listening": "未進行",
      "p1_p2_p3": "TTS 尚未產生；p3 需實際加速並疊合法情境音",
      "response": "待生成，動作不配音",
      "visual": "逐題狀態及圖鑑條件見 image_timing；場面圖尚未製作與實測"
    },
    "on_correct_internal": "聽辨完成後顯示正解與解說，再顯示 response_context，然後才要求或示範回應；繼續。",
    "on_wrong_internal": "聽辨完成後顯示正解與解說，不重試；再顯示 response_context，然後才要求或示範回應；繼續。",
    "phrasings": [
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-onboarding-paperwork.pay-cycle.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "You’ll be paid fortnightly.",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-onboarding-paperwork.pay-cycle.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "We pay every two weeks.",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-onboarding-paperwork.pay-cycle.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "Your pay is fortnightly, every two weeks.",
        "voice": null
      }
    ],
    "pre_zh_hans": "你在虚构餐厅办理入职。",
    "pre_zh_hant": "你在虛構餐廳辦理入職。",
    "response": "Every two weeks.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "虚构餐厅经理正在说明工资发放安排。",
      "zh_hant": "虛構餐廳經理正在說明薪資發放安排。"
    },
    "response_zh_hans": "每两周。",
    "response_zh_hant": "每兩週。",
    "speaker": "經理",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "a2806b054f5675783556cfbb5a73de5d8ebc7b21d1bad5e9f72418445e782e5c"
}
```

## 澳洲日文字幕：已採用版本限定

使用者原始匯出之日文文字 accept，僅限下列題 ID、來源版本、音軌索引或畫面版；收件 SHA `81e2b37945974570040793cc14b6729e97b0aa06df9963daeb763bde0debe4ba`。不得自動移轉到其他題版或較新實景；原候選的待審標籤由此同版收件覆蓋，其餘權利、母語、時序與 App 不因此通過。畫面文字先維持答後及時序封鎖；未核對音訊播放，既有免重聽保持原範圍。

```json
[
  {
    "question_id": "au-onboarding-paperwork.tfn",
    "source_version": "9f8bba475e75f59bc8f37726754cc4923c196dfb6f58fda4ee11f375fd2a61e5",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Could you provide your tax file number?",
    "ja_accepted": "タックスファイルナンバーを教えていただけますか。",
    "source_pointer": "/4/scenes/1/questions/0/review_text/phrasings/0",
    "audio_sha256": "995d663ad0752c0347c5f98c145c608c5dbdebad90f3d15bebab849a538b88f1",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.tfn",
    "source_version": "9f8bba475e75f59bc8f37726754cc4923c196dfb6f58fda4ee11f375fd2a61e5",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Can I have your TFN, please?",
    "ja_accepted": "TFN を教えていただけますか。",
    "source_pointer": "/4/scenes/1/questions/0/review_text/phrasings/1",
    "audio_sha256": "15655a632cfef6e634e8df782e5267e099f9e2c37ffae5760ac37ec4c115a8c5",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.tfn",
    "source_version": "9f8bba475e75f59bc8f37726754cc4923c196dfb6f58fda4ee11f375fd2a61e5",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Please give us your tax file number.",
    "ja_accepted": "タックスファイルナンバーをお知らせください。",
    "source_pointer": "/4/scenes/1/questions/0/review_text/phrasings/2",
    "audio_sha256": "2230d0962adc734209e1bc0c729333f33e94c058ea823463c88b3de9d1d0bae8",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.tfn",
    "source_version": "9f8bba475e75f59bc8f37726754cc4923c196dfb6f58fda4ee11f375fd2a61e5",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "I can provide it securely.",
    "ja_accepted": "安全な方法でお伝えできます。",
    "source_pointer": "/4/scenes/1/questions/0/review_text/response",
    "audio_sha256": "a1c75b2cacd52f41877b2647d748bb8376108a755ca90e18481636e148cded58",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.declaration",
    "source_version": "30bf230f44f229d9cc8970c13f6f038c1492c7a85135a998b7fb6748ab744013",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Please complete the TFN declaration.",
    "ja_accepted": "TFN 申告書に記入してください。",
    "source_pointer": "/4/scenes/1/questions/1/review_text/phrasings/0",
    "audio_sha256": "483619a5a8bd9718c82a0597f384a956a112a51c46adafce9ac69b96d60506d0",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.declaration",
    "source_version": "30bf230f44f229d9cc8970c13f6f038c1492c7a85135a998b7fb6748ab744013",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Could you fill in the tax file number declaration?",
    "ja_accepted": "タックスファイルナンバーの申告書に記入していただけますか。",
    "source_pointer": "/4/scenes/1/questions/1/review_text/phrasings/1",
    "audio_sha256": "c869a7751e280291ecf24519cd72a842a7a256aa274b3f1809422a909121ab4b",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.declaration",
    "source_version": "30bf230f44f229d9cc8970c13f6f038c1492c7a85135a998b7fb6748ab744013",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Can you complete this TFN declaration form?",
    "ja_accepted": "この TFN 申告書に記入していただけますか。",
    "source_pointer": "/4/scenes/1/questions/1/review_text/phrasings/2",
    "audio_sha256": "7bbf32cb29d2692759313d74e9ae876544b30f8442c4f17d045091d34f7f5c9e",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.declaration",
    "source_version": "30bf230f44f229d9cc8970c13f6f038c1492c7a85135a998b7fb6748ab744013",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "I’ll fill it in.",
    "ja_accepted": "記入します。",
    "source_pointer": "/4/scenes/1/questions/1/review_text/response",
    "audio_sha256": "fd8a70316116fbfe7edb5b90298328bca14ce42ec0c5cf5d908a389e2df7cdff",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.super",
    "source_version": "71892b6025b05516d81d7254a4d8d689ae3a7abb8e5f90cfff231c2c775218ef",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Do you have a super fund?",
    "ja_accepted": "スーパーアニュエーションの基金に加入していますか。",
    "source_pointer": "/4/scenes/1/questions/2/review_text/phrasings/0",
    "audio_sha256": "332212f6a44276c07587282eeaf84021d60c13ae0af1fbce8c996f23e59adf89",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.super",
    "source_version": "71892b6025b05516d81d7254a4d8d689ae3a7abb8e5f90cfff231c2c775218ef",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Have you got a superannuation fund?",
    "ja_accepted": "スーパーアニュエーションの基金に加入していますか。",
    "source_pointer": "/4/scenes/1/questions/2/review_text/phrasings/1",
    "audio_sha256": "ff83a76af0ca5cfba7542414a4d48f24e4aec56bc1eb866fa5d5f00e8e9fd344",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.super",
    "source_version": "71892b6025b05516d81d7254a4d8d689ae3a7abb8e5f90cfff231c2c775218ef",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Do you already have a super account?",
    "ja_accepted": "スーパーアニュエーションの口座をすでに持っていますか。",
    "source_pointer": "/4/scenes/1/questions/2/review_text/phrasings/2",
    "audio_sha256": "d429e80ef0080af3cbed77fede7b2f90d77cdc2091390c850ff6fdf6b19699e4",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.super",
    "source_version": "71892b6025b05516d81d7254a4d8d689ae3a7abb8e5f90cfff231c2c775218ef",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Yes, I have a super fund.",
    "ja_accepted": "はい、スーパーアニュエーションの基金に加入しています。",
    "source_pointer": "/4/scenes/1/questions/2/review_text/response",
    "audio_sha256": "7a2623f044fb1bb97687efd73f19c616ea9da615ce754f7258c6118580e11bf0",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.bank-details",
    "source_version": "704136dfa54cc70665fe8dc1c7ea2991b953a492d599253abdfe9a6282e3b1ec",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Could you provide your BSB and account number?",
    "ja_accepted": "BSB と口座番号を教えていただけますか。",
    "source_pointer": "/4/scenes/1/questions/3/review_text/phrasings/0",
    "audio_sha256": "1e70c38c1662cf4ec1f3d45aca4d41a8758d40febe610c0c5281abc1480ab133",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.bank-details",
    "source_version": "704136dfa54cc70665fe8dc1c7ea2991b953a492d599253abdfe9a6282e3b1ec",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Can I have your BSB and bank account number?",
    "ja_accepted": "BSB と銀行口座番号を教えていただけますか。",
    "source_pointer": "/4/scenes/1/questions/3/review_text/phrasings/1",
    "audio_sha256": "427f61d9e5ad880afa19904708ff2249f0d630f671f8d7e27067fd9e94833a9f",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.bank-details",
    "source_version": "704136dfa54cc70665fe8dc1c7ea2991b953a492d599253abdfe9a6282e3b1ec",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Please give us your bank BSB and account number.",
    "ja_accepted": "銀行の BSB と口座番号をお知らせください。",
    "source_pointer": "/4/scenes/1/questions/3/review_text/phrasings/2",
    "audio_sha256": "4edf3fb1e18d97647097d9047cab86f81e72588cb276229a37d88377a31732ff",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.bank-details",
    "source_version": "704136dfa54cc70665fe8dc1c7ea2991b953a492d599253abdfe9a6282e3b1ec",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "I’ll provide them securely.",
    "ja_accepted": "安全な方法でお伝えします。",
    "source_pointer": "/4/scenes/1/questions/3/review_text/response",
    "audio_sha256": "503e8cd8c9f6e48c4cda77dbfb273b6dd92e5f5c35ae2e4256b677f554422dda",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.emergency",
    "source_version": "7efd6ee64c6aad4410f9d0a45222d94f76b221b3b63f53b576448dd8f13634ac",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Who is your emergency contact?",
    "ja_accepted": "緊急連絡先はどなたですか。",
    "source_pointer": "/4/scenes/1/questions/4/review_text/phrasings/0",
    "audio_sha256": "7f4a8130b76408657c307cce49b438f3c81b0108a0c63bd638b00d95e6e30704",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.emergency",
    "source_version": "7efd6ee64c6aad4410f9d0a45222d94f76b221b3b63f53b576448dd8f13634ac",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Can you give us an emergency contact?",
    "ja_accepted": "緊急連絡先を教えていただけますか。",
    "source_pointer": "/4/scenes/1/questions/4/review_text/phrasings/1",
    "audio_sha256": "ece2e1684060f5a24dc9e7bf42f0131e276a8de1726ff8014c4aa28abc1c7f8b",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.emergency",
    "source_version": "7efd6ee64c6aad4410f9d0a45222d94f76b221b3b63f53b576448dd8f13634ac",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Please provide the name of your emergency contact.",
    "ja_accepted": "緊急連絡先の方のお名前をお知らせください。",
    "source_pointer": "/4/scenes/1/questions/4/review_text/phrasings/2",
    "audio_sha256": "1ed28e148eae4600947712788f6ed292c6e8c61ab49eca46093aca50f82c0551",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.emergency",
    "source_version": "7efd6ee64c6aad4410f9d0a45222d94f76b221b3b63f53b576448dd8f13634ac",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "I’ll provide their details.",
    "ja_accepted": "その方の情報をお伝えします。",
    "source_pointer": "/4/scenes/1/questions/4/review_text/response",
    "audio_sha256": "f488e602c39bcad0b14b02b2d1fedce9293dde135568333a0620b2659b46c054",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.pay-cycle",
    "source_version": "a2806b054f5675783556cfbb5a73de5d8ebc7b21d1bad5e9f72418445e782e5c",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "You’ll be paid fortnightly.",
    "ja_accepted": "給与は2週間ごとに支払われます。",
    "source_pointer": "/4/scenes/1/questions/5/review_text/phrasings/0",
    "audio_sha256": "784baac5cc9f4dec2513354887ddae320c2c1b84aafea7d0a83b2dfb6e865ee5",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.pay-cycle",
    "source_version": "a2806b054f5675783556cfbb5a73de5d8ebc7b21d1bad5e9f72418445e782e5c",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "We pay every two weeks.",
    "ja_accepted": "給与は2週間ごとに支払います。",
    "source_pointer": "/4/scenes/1/questions/5/review_text/phrasings/1",
    "audio_sha256": "46ee927011105b832d8f46dbd3ea04c88529ef7cfd44867268eed65b7fa973a9",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.pay-cycle",
    "source_version": "a2806b054f5675783556cfbb5a73de5d8ebc7b21d1bad5e9f72418445e782e5c",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Your pay is fortnightly, every two weeks.",
    "ja_accepted": "給与は2週間ごとに支払われます。",
    "source_pointer": "/4/scenes/1/questions/5/review_text/phrasings/2",
    "audio_sha256": "8db2238bca537c7f974050bd170e3dbd26730dc53538840fbd62ddbc2b6e5086",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-onboarding-paperwork.pay-cycle",
    "source_version": "a2806b054f5675783556cfbb5a73de5d8ebc7b21d1bad5e9f72418445e782e5c",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Every two weeks.",
    "ja_accepted": "2週間ごとですね。",
    "source_pointer": "/4/scenes/1/questions/5/review_text/response",
    "audio_sha256": "be69d48ac10a27049736ffa77a767ac0c5e4106579e7ff48286506408e68ab5a",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-onboarding-subtitle-review-v1.json",
    "review_sha256": "4ece78eb321047d914fbde338a1d54f34be19689d23062b3284c4ce4e94a8d28",
    "candidate_sha256": "cb5da27625490714410df390e2b71ec8781a83b4cc06eee00d4aceba3dbef1bb",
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
    "question_id": "au-onboarding-paperwork.tfn",
    "source_version": "9f8bba475e75f59bc8f37726754cc4923c196dfb6f58fda4ee11f375fd2a61e5",
    "review_version_sha256": "00a74ebe41b69f02f018848b1a8855f978c7967215547e0f3edfcd5630570426",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-onboarding-paperwork-realistic-v2-review.json",
    "original_sha256": "1ace0354a1804e1450a880da6462ef3f2460a430a8709e080fb726a8910b3290",
    "page": "au-onboarding-paperwork-realistic-v2-2026-12-04",
    "page_data_sha256": "1771463a1d541c07f9779ca04a411d386093ea60483b6cd0db9d3a18fddb39d4",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-onboarding-paperwork.declaration",
    "source_version": "30bf230f44f229d9cc8970c13f6f038c1492c7a85135a998b7fb6748ab744013",
    "review_version_sha256": "d8f523c77dcbc1ce442d190db8fef5a36e2f4ec3de8929093180f34b2f9dac3c",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-onboarding-paperwork-realistic-v2-review.json",
    "original_sha256": "1ace0354a1804e1450a880da6462ef3f2460a430a8709e080fb726a8910b3290",
    "page": "au-onboarding-paperwork-realistic-v2-2026-12-04",
    "page_data_sha256": "1771463a1d541c07f9779ca04a411d386093ea60483b6cd0db9d3a18fddb39d4",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-onboarding-paperwork.super",
    "source_version": "71892b6025b05516d81d7254a4d8d689ae3a7abb8e5f90cfff231c2c775218ef",
    "review_version_sha256": "f32e181c92f8e7112bc9bc6311e759a59ad24c9b4befb788ad34a1fa00ca4c9f",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-onboarding-paperwork-realistic-v2-review.json",
    "original_sha256": "1ace0354a1804e1450a880da6462ef3f2460a430a8709e080fb726a8910b3290",
    "page": "au-onboarding-paperwork-realistic-v2-2026-12-04",
    "page_data_sha256": "1771463a1d541c07f9779ca04a411d386093ea60483b6cd0db9d3a18fddb39d4",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-onboarding-paperwork.bank-details",
    "source_version": "704136dfa54cc70665fe8dc1c7ea2991b953a492d599253abdfe9a6282e3b1ec",
    "review_version_sha256": "4ab032eadf465f45b290e6032bbb68a0706150d90cd22b2d269459619f1d6527",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-onboarding-paperwork-realistic-v2-review.json",
    "original_sha256": "1ace0354a1804e1450a880da6462ef3f2460a430a8709e080fb726a8910b3290",
    "page": "au-onboarding-paperwork-realistic-v2-2026-12-04",
    "page_data_sha256": "1771463a1d541c07f9779ca04a411d386093ea60483b6cd0db9d3a18fddb39d4",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-onboarding-paperwork.emergency",
    "source_version": "7efd6ee64c6aad4410f9d0a45222d94f76b221b3b63f53b576448dd8f13634ac",
    "review_version_sha256": "7b41d520d5628f2f1e9c204d69feee8586d66c3c3857bb1ecfa50ddbccb6f93b",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-onboarding-paperwork-realistic-v2-review.json",
    "original_sha256": "1ace0354a1804e1450a880da6462ef3f2460a430a8709e080fb726a8910b3290",
    "page": "au-onboarding-paperwork-realistic-v2-2026-12-04",
    "page_data_sha256": "1771463a1d541c07f9779ca04a411d386093ea60483b6cd0db9d3a18fddb39d4",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-onboarding-paperwork.pay-cycle",
    "source_version": "a2806b054f5675783556cfbb5a73de5d8ebc7b21d1bad5e9f72418445e782e5c",
    "review_version_sha256": "cfe7bc7889ac7873b72776d59ae466c7604e9e48838f604d49b3dbe3a6df24bb",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-onboarding-paperwork-realistic-v2-review.json",
    "original_sha256": "1ace0354a1804e1450a880da6462ef3f2460a430a8709e080fb726a8910b3290",
    "page": "au-onboarding-paperwork-realistic-v2-2026-12-04",
    "page_data_sha256": "1771463a1d541c07f9779ca04a411d386093ea60483b6cd0db9d3a18fddb39d4",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-onboarding-paperwork.tfn",
    "source_version": "9f8bba475e75f59bc8f37726754cc4923c196dfb6f58fda4ee11f375fd2a61e5",
    "review_version_sha256": "eeef060044456c282d1cd9c4ab35247fddf86e00b783187af163494795ef9538",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-onboarding-paperwork-realistic-v3-review.json",
    "original_sha256": "631a7d30fbe8f45b9099ead3ef221af036965bdb9611952502feef8e84e6c77d",
    "page": "au-onboarding-paperwork-realistic-v3-2026-12-04",
    "page_data_sha256": "d547da41cb50ec045c2fdd68fc706fad09ed9f8e1b5e601cd921bd5d9880c550",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-onboarding-paperwork.declaration",
    "source_version": "30bf230f44f229d9cc8970c13f6f038c1492c7a85135a998b7fb6748ab744013",
    "review_version_sha256": "c6ec63e898071930d6ff2941aed52b4bc95b0b64305d5adfeec3950eb86e61f2",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-onboarding-paperwork-realistic-v3-review.json",
    "original_sha256": "631a7d30fbe8f45b9099ead3ef221af036965bdb9611952502feef8e84e6c77d",
    "page": "au-onboarding-paperwork-realistic-v3-2026-12-04",
    "page_data_sha256": "d547da41cb50ec045c2fdd68fc706fad09ed9f8e1b5e601cd921bd5d9880c550",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-onboarding-paperwork.super",
    "source_version": "71892b6025b05516d81d7254a4d8d689ae3a7abb8e5f90cfff231c2c775218ef",
    "review_version_sha256": "018a4b583ee1921307f6da60ba001d4b7d59d6a8feb22a2cd3874de5f4c2d9fc",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-onboarding-paperwork-realistic-v3-review.json",
    "original_sha256": "631a7d30fbe8f45b9099ead3ef221af036965bdb9611952502feef8e84e6c77d",
    "page": "au-onboarding-paperwork-realistic-v3-2026-12-04",
    "page_data_sha256": "d547da41cb50ec045c2fdd68fc706fad09ed9f8e1b5e601cd921bd5d9880c550",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-onboarding-paperwork.bank-details",
    "source_version": "704136dfa54cc70665fe8dc1c7ea2991b953a492d599253abdfe9a6282e3b1ec",
    "review_version_sha256": "5e6ede5e044152b850bf08c66411f48b0f8f36abd640a10198436c30695bd488",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-onboarding-paperwork-realistic-v3-review.json",
    "original_sha256": "631a7d30fbe8f45b9099ead3ef221af036965bdb9611952502feef8e84e6c77d",
    "page": "au-onboarding-paperwork-realistic-v3-2026-12-04",
    "page_data_sha256": "d547da41cb50ec045c2fdd68fc706fad09ed9f8e1b5e601cd921bd5d9880c550",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-onboarding-paperwork.emergency",
    "source_version": "7efd6ee64c6aad4410f9d0a45222d94f76b221b3b63f53b576448dd8f13634ac",
    "review_version_sha256": "4aa024e99f6e0077cab64c556267071c9f48332253d1920a632aeb167ddf7e22",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-onboarding-paperwork-realistic-v3-review.json",
    "original_sha256": "631a7d30fbe8f45b9099ead3ef221af036965bdb9611952502feef8e84e6c77d",
    "page": "au-onboarding-paperwork-realistic-v3-2026-12-04",
    "page_data_sha256": "d547da41cb50ec045c2fdd68fc706fad09ed9f8e1b5e601cd921bd5d9880c550",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  },
  {
    "question_id": "au-onboarding-paperwork.pay-cycle",
    "source_version": "a2806b054f5675783556cfbb5a73de5d8ebc7b21d1bad5e9f72418445e782e5c",
    "review_version_sha256": "cbb509f5e0698fa62833d7bbd1ccaf478df50b669cb3ae597d3acd78b371d600",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-onboarding-paperwork-realistic-v3-review.json",
    "original_sha256": "631a7d30fbe8f45b9099ead3ef221af036965bdb9611952502feef8e84e6c77d",
    "page": "au-onboarding-paperwork-realistic-v3-2026-12-04",
    "page_data_sha256": "d547da41cb50ec045c2fdd68fc706fad09ed9f8e1b5e601cd921bd5d9880c550",
    "page_manifest_sha256": null,
    "receipt_manifest_sha256": "7bed994af38c6f5935d8a6ae6fffb3d6db98847d1e24298a08ac22a8f80fcdbb"
  }
]
```

## 12/03 同版題級原始收件

逐題固定來源、版本、原始匯出及同版狀態；原件 SHA `a712c6d8bfa5a8ce15126dc15db92fc8657193b2a502d2c41eb5cf0d824101c5`、清冊 SHA `6c566afc5df7f5835ad77f1e94d08185a4f93f83109efb5a6eb2ebb0cb19332f`、8766 快照 SHA `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。可採用僅限原題級及該版，未記逐語檢視；僅舊版表示此快照未見同版收件，不代表未審或拒絕。較新收件可覆蓋此歷史狀態，不能倒退套用；引用媒體雜湊不等於新增音訊採用或可重用權利。

```json
[
  {
    "question_id": "au-onboarding-paperwork.tfn",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v8.json",
    "source_sha256": "1ac6d02fe952609afcfbee2000ca83991bc156319a5e71a2644a157890bcf45f",
    "version_sha256": "9f8bba475e75f59bc8f37726754cc4923c196dfb6f58fda4ee11f375fd2a61e5",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-onboarding-paperwork.tfn",
        "version_sha256": "9f8bba475e75f59bc8f37726754cc4923c196dfb6f58fda4ee11f375fd2a61e5",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:26:27.128Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 Could you provide your tax file number?",
        "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.tfn.p1.mp3",
        "sha256": "995d663ad0752c0347c5f98c145c608c5dbdebad90f3d15bebab849a538b88f1",
        "actual_sha256": "995d663ad0752c0347c5f98c145c608c5dbdebad90f3d15bebab849a538b88f1",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 Can I have your TFN, please?",
        "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.tfn.p2.mp3",
        "sha256": "15655a632cfef6e634e8df782e5267e099f9e2c37ffae5760ac37ec4c115a8c5",
        "actual_sha256": "15655a632cfef6e634e8df782e5267e099f9e2c37ffae5760ac37ec4c115a8c5",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3-fast-mix Please give us your tax file number.",
        "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.tfn.p3-fast-mix.mp3",
        "sha256": "2230d0962adc734209e1bc0c729333f33e94c058ea823463c88b3de9d1d0bae8",
        "actual_sha256": "2230d0962adc734209e1bc0c729333f33e94c058ea823463c88b3de9d1d0bae8",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response I can provide it securely.",
        "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.tfn.response.mp3",
        "sha256": "a1c75b2cacd52f41877b2647d748bb8376108a755ca90e18481636e148cded58",
        "actual_sha256": "a1c75b2cacd52f41877b2647d748bb8376108a755ca90e18481636e148cded58",
        "match": true
      },
      {
        "kind": "images",
        "label": "before zh-Hant",
        "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.tfn.zh-Hant.before.svg",
        "sha256": "488b06f725a2c240b61d9845eb39323bf39758810f6dec5898a4aec4b2e59187",
        "actual_sha256": "488b06f725a2c240b61d9845eb39323bf39758810f6dec5898a4aec4b2e59187",
        "match": true
      },
      {
        "kind": "images",
        "label": "after zh-Hant",
        "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.tfn.zh-Hant.after.svg",
        "sha256": "a969471d4623d0e62224bba40b856fe567ac007d72376b96a1dedd394be61f41",
        "actual_sha256": "a969471d4623d0e62224bba40b856fe567ac007d72376b96a1dedd394be61f41",
        "match": true
      },
      {
        "kind": "images",
        "label": "before zh-Hans",
        "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.tfn.zh-Hans.before.svg",
        "sha256": "6940e75fc4a665b75b55e7d2799fb8c292f8f4e17fe9b48ef21a74e88768f4ea",
        "actual_sha256": "6940e75fc4a665b75b55e7d2799fb8c292f8f4e17fe9b48ef21a74e88768f4ea",
        "match": true
      },
      {
        "kind": "images",
        "label": "after zh-Hans",
        "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.tfn.zh-Hans.after.svg",
        "sha256": "ef76b86838f48f406043868a29ef54b05f944da8809d8d7c40cd440b5ae51cbe",
        "actual_sha256": "ef76b86838f48f406043868a29ef54b05f944da8809d8d7c40cd440b5ae51cbe",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-onboarding-paperwork.declaration",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v8.json",
    "source_sha256": "1ac6d02fe952609afcfbee2000ca83991bc156319a5e71a2644a157890bcf45f",
    "version_sha256": "30bf230f44f229d9cc8970c13f6f038c1492c7a85135a998b7fb6748ab744013",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-onboarding-paperwork.declaration",
        "version_sha256": "30bf230f44f229d9cc8970c13f6f038c1492c7a85135a998b7fb6748ab744013",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T12:26:42.491Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 Please complete the TFN declaration.",
        "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.declaration.p1.mp3",
        "sha256": "483619a5a8bd9718c82a0597f384a956a112a51c46adafce9ac69b96d60506d0",
        "actual_sha256": "483619a5a8bd9718c82a0597f384a956a112a51c46adafce9ac69b96d60506d0",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 Could you fill in the tax file number declaration?",
        "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.declaration.p2.mp3",
        "sha256": "c869a7751e280291ecf24519cd72a842a7a256aa274b3f1809422a909121ab4b",
        "actual_sha256": "c869a7751e280291ecf24519cd72a842a7a256aa274b3f1809422a909121ab4b",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3-fast-mix Can you complete this TFN declaration form?",
        "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.declaration.p3-fast-mix.mp3",
        "sha256": "7bbf32cb29d2692759313d74e9ae876544b30f8442c4f17d045091d34f7f5c9e",
        "actual_sha256": "7bbf32cb29d2692759313d74e9ae876544b30f8442c4f17d045091d34f7f5c9e",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response I’ll fill it in.",
        "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.declaration.response.mp3",
        "sha256": "fd8a70316116fbfe7edb5b90298328bca14ce42ec0c5cf5d908a389e2df7cdff",
        "actual_sha256": "fd8a70316116fbfe7edb5b90298328bca14ce42ec0c5cf5d908a389e2df7cdff",
        "match": true
      },
      {
        "kind": "images",
        "label": "before zh-Hant",
        "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.declaration.zh-Hant.before.svg",
        "sha256": "de0857a52dc6ceb0d3ef233b8f6da78cc32ee69cf67e61fe9df3be762bf2fe1e",
        "actual_sha256": "de0857a52dc6ceb0d3ef233b8f6da78cc32ee69cf67e61fe9df3be762bf2fe1e",
        "match": true
      },
      {
        "kind": "images",
        "label": "after zh-Hant",
        "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.declaration.zh-Hant.after.svg",
        "sha256": "970135e42eebff1f7cea355a9ee910b0f3c05b04434f393d7b79ac165dbe9866",
        "actual_sha256": "970135e42eebff1f7cea355a9ee910b0f3c05b04434f393d7b79ac165dbe9866",
        "match": true
      },
      {
        "kind": "images",
        "label": "before zh-Hans",
        "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.declaration.zh-Hans.before.svg",
        "sha256": "bd1f7d3d53e60016cbddc983447c317abb96f2f80052c197d0178246df3b225e",
        "actual_sha256": "bd1f7d3d53e60016cbddc983447c317abb96f2f80052c197d0178246df3b225e",
        "match": true
      },
      {
        "kind": "images",
        "label": "after zh-Hans",
        "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.declaration.zh-Hans.after.svg",
        "sha256": "e1720bf4ea5bd1f939d4e3907765da79284aa97ef18a298de92f0cb8adaabd28",
        "actual_sha256": "e1720bf4ea5bd1f939d4e3907765da79284aa97ef18a298de92f0cb8adaabd28",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-onboarding-paperwork.super",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v8.json",
    "source_sha256": "1ac6d02fe952609afcfbee2000ca83991bc156319a5e71a2644a157890bcf45f",
    "version_sha256": "71892b6025b05516d81d7254a4d8d689ae3a7abb8e5f90cfff231c2c775218ef",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-onboarding-paperwork.super",
        "version_sha256": "71892b6025b05516d81d7254a4d8d689ae3a7abb8e5f90cfff231c2c775218ef",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:26:54.261Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 Do you have a super fund?",
        "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.super.p1.mp3",
        "sha256": "332212f6a44276c07587282eeaf84021d60c13ae0af1fbce8c996f23e59adf89",
        "actual_sha256": "332212f6a44276c07587282eeaf84021d60c13ae0af1fbce8c996f23e59adf89",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 Have you got a superannuation fund?",
        "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.super.p2.mp3",
        "sha256": "ff83a76af0ca5cfba7542414a4d48f24e4aec56bc1eb866fa5d5f00e8e9fd344",
        "actual_sha256": "ff83a76af0ca5cfba7542414a4d48f24e4aec56bc1eb866fa5d5f00e8e9fd344",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3-fast-mix Do you already have a super account?",
        "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.super.p3-fast-mix.mp3",
        "sha256": "d429e80ef0080af3cbed77fede7b2f90d77cdc2091390c850ff6fdf6b19699e4",
        "actual_sha256": "d429e80ef0080af3cbed77fede7b2f90d77cdc2091390c850ff6fdf6b19699e4",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response Yes, I have a super fund.",
        "path": "scenes-au-wh-01/source-followup-audio-v1/au-onboarding-paperwork.super.response.mp3",
        "sha256": "7a2623f044fb1bb97687efd73f19c616ea9da615ce754f7258c6118580e11bf0",
        "actual_sha256": "7a2623f044fb1bb97687efd73f19c616ea9da615ce754f7258c6118580e11bf0",
        "match": true
      },
      {
        "kind": "images",
        "label": "before zh-Hant",
        "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.super.zh-Hant.before.svg",
        "sha256": "488b06f725a2c240b61d9845eb39323bf39758810f6dec5898a4aec4b2e59187",
        "actual_sha256": "488b06f725a2c240b61d9845eb39323bf39758810f6dec5898a4aec4b2e59187",
        "match": true
      },
      {
        "kind": "images",
        "label": "after zh-Hant",
        "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.super.zh-Hant.after.svg",
        "sha256": "3f79f07510c1e03a9cbe3fec7cb3b70ba707bc8cba7f936c0abe5faa73afb5f1",
        "actual_sha256": "3f79f07510c1e03a9cbe3fec7cb3b70ba707bc8cba7f936c0abe5faa73afb5f1",
        "match": true
      },
      {
        "kind": "images",
        "label": "before zh-Hans",
        "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.super.zh-Hans.before.svg",
        "sha256": "6940e75fc4a665b75b55e7d2799fb8c292f8f4e17fe9b48ef21a74e88768f4ea",
        "actual_sha256": "6940e75fc4a665b75b55e7d2799fb8c292f8f4e17fe9b48ef21a74e88768f4ea",
        "match": true
      },
      {
        "kind": "images",
        "label": "after zh-Hans",
        "path": "scenes-au-wh-01/source-followup-visual-v2/au-onboarding-paperwork.super.zh-Hans.after.svg",
        "sha256": "78e3fcc0727f3de61b40a70d590e6cc7a1bf0f8fd2d04a444f6cf68dfcea078a",
        "actual_sha256": "78e3fcc0727f3de61b40a70d590e6cc7a1bf0f8fd2d04a444f6cf68dfcea078a",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-onboarding-paperwork.bank-details",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v7.json",
    "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
    "version_sha256": "704136dfa54cc70665fe8dc1c7ea2991b953a492d599253abdfe9a6282e3b1ec",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-onboarding-paperwork.bank-details",
        "version_sha256": "704136dfa54cc70665fe8dc1c7ea2991b953a492d599253abdfe9a6282e3b1ec",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-01T15:04:32.365Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "1",
        "path": "scenes-au-wh-01/audio-nine-v1/au-onboarding-paperwork.bank-details.p1.mp3",
        "sha256": "1e70c38c1662cf4ec1f3d45aca4d41a8758d40febe610c0c5281abc1480ab133",
        "actual_sha256": "1e70c38c1662cf4ec1f3d45aca4d41a8758d40febe610c0c5281abc1480ab133",
        "match": true
      },
      {
        "kind": "audio",
        "label": "2",
        "path": "scenes-au-wh-01/audio-nine-v1/au-onboarding-paperwork.bank-details.p2.mp3",
        "sha256": "427f61d9e5ad880afa19904708ff2249f0d630f671f8d7e27067fd9e94833a9f",
        "actual_sha256": "427f61d9e5ad880afa19904708ff2249f0d630f671f8d7e27067fd9e94833a9f",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix",
        "path": "scenes-au-wh-01/ambient-mix-nine-v1/au-onboarding-paperwork.bank-details.p3.mix.mp3",
        "sha256": "4edf3fb1e18d97647097d9047cab86f81e72588cb276229a37d88377a31732ff",
        "actual_sha256": "4edf3fb1e18d97647097d9047cab86f81e72588cb276229a37d88377a31732ff",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-wh-01/audio-nine-v1/au-onboarding-paperwork.bank-details.response.mp3",
        "sha256": "503e8cd8c9f6e48c4cda77dbfb273b6dd92e5f5c35ae2e4256b677f554422dda",
        "actual_sha256": "503e8cd8c9f6e48c4cda77dbfb273b6dd92e5f5c35ae2e4256b677f554422dda",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-onboarding-paperwork.bank-details.before.svg",
        "sha256": "8d306b4403a9f7418a3a62934d3b450d115a51713f47a387af4b6c8972828bf5",
        "actual_sha256": "8d306b4403a9f7418a3a62934d3b450d115a51713f47a387af4b6c8972828bf5",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-onboarding-paperwork.bank-details.after.svg",
        "sha256": "18a539929a6df2c5f49469189f74444ec4d2320326fa16307884cfabb1ad1b59",
        "actual_sha256": "18a539929a6df2c5f49469189f74444ec4d2320326fa16307884cfabb1ad1b59",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-onboarding-paperwork.emergency",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v7.json",
    "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
    "version_sha256": "7efd6ee64c6aad4410f9d0a45222d94f76b221b3b63f53b576448dd8f13634ac",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-onboarding-paperwork.emergency",
        "version_sha256": "7efd6ee64c6aad4410f9d0a45222d94f76b221b3b63f53b576448dd8f13634ac",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-01T15:06:06.198Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "1",
        "path": "scenes-au-wh-01/audio-nine-v1/au-onboarding-paperwork.emergency.p1.mp3",
        "sha256": "7f4a8130b76408657c307cce49b438f3c81b0108a0c63bd638b00d95e6e30704",
        "actual_sha256": "7f4a8130b76408657c307cce49b438f3c81b0108a0c63bd638b00d95e6e30704",
        "match": true
      },
      {
        "kind": "audio",
        "label": "2",
        "path": "scenes-au-wh-01/audio-nine-v1/au-onboarding-paperwork.emergency.p2.mp3",
        "sha256": "ece2e1684060f5a24dc9e7bf42f0131e276a8de1726ff8014c4aa28abc1c7f8b",
        "actual_sha256": "ece2e1684060f5a24dc9e7bf42f0131e276a8de1726ff8014c4aa28abc1c7f8b",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix",
        "path": "scenes-au-wh-01/ambient-mix-nine-v1/au-onboarding-paperwork.emergency.p3.mix.mp3",
        "sha256": "1ed28e148eae4600947712788f6ed292c6e8c61ab49eca46093aca50f82c0551",
        "actual_sha256": "1ed28e148eae4600947712788f6ed292c6e8c61ab49eca46093aca50f82c0551",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-wh-01/audio-nine-v1/au-onboarding-paperwork.emergency.response.mp3",
        "sha256": "f488e602c39bcad0b14b02b2d1fedce9293dde135568333a0620b2659b46c054",
        "actual_sha256": "f488e602c39bcad0b14b02b2d1fedce9293dde135568333a0620b2659b46c054",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-onboarding-paperwork.emergency.before.svg",
        "sha256": "538286e3e8df239f3fb75a8d3610a6a5d21a11e0afb4a8ff557172295bfdcae0",
        "actual_sha256": "538286e3e8df239f3fb75a8d3610a6a5d21a11e0afb4a8ff557172295bfdcae0",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-onboarding-paperwork.emergency.after.svg",
        "sha256": "8ac3c82804eb77c9f791233c0b07f3f6c82baeb49aa1ac9a8e736cc51314cebc",
        "actual_sha256": "8ac3c82804eb77c9f791233c0b07f3f6c82baeb49aa1ac9a8e736cc51314cebc",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-onboarding-paperwork.pay-cycle",
    "batch": "scenes-au-wh-01",
    "source_path": "scenes-au-wh-01/draft-v7.json",
    "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
    "version_sha256": "a2806b054f5675783556cfbb5a73de5d8ebc7b21d1bad5e9f72418445e782e5c",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-wh-01",
        "question_id": "au-onboarding-paperwork.pay-cycle",
        "version_sha256": "a2806b054f5675783556cfbb5a73de5d8ebc7b21d1bad5e9f72418445e782e5c",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-01T15:32:09.329Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "1",
        "path": "scenes-au-wh-01/audio-nine-v1/au-onboarding-paperwork.pay-cycle.p1.mp3",
        "sha256": "784baac5cc9f4dec2513354887ddae320c2c1b84aafea7d0a83b2dfb6e865ee5",
        "actual_sha256": "784baac5cc9f4dec2513354887ddae320c2c1b84aafea7d0a83b2dfb6e865ee5",
        "match": true
      },
      {
        "kind": "audio",
        "label": "2",
        "path": "scenes-au-wh-01/audio-nine-v1/au-onboarding-paperwork.pay-cycle.p2.mp3",
        "sha256": "46ee927011105b832d8f46dbd3ea04c88529ef7cfd44867268eed65b7fa973a9",
        "actual_sha256": "46ee927011105b832d8f46dbd3ea04c88529ef7cfd44867268eed65b7fa973a9",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3_mix",
        "path": "scenes-au-wh-01/ambient-mix-nine-v1/au-onboarding-paperwork.pay-cycle.p3.mix.mp3",
        "sha256": "8db2238bca537c7f974050bd170e3dbd26730dc53538840fbd62ddbc2b6e5086",
        "actual_sha256": "8db2238bca537c7f974050bd170e3dbd26730dc53538840fbd62ddbc2b6e5086",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-wh-01/audio-nine-v1/au-onboarding-paperwork.pay-cycle.response.mp3",
        "sha256": "be69d48ac10a27049736ffa77a767ac0c5e4106579e7ff48286506408e68ab5a",
        "actual_sha256": "be69d48ac10a27049736ffa77a767ac0c5e4106579e7ff48286506408e68ab5a",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-onboarding-paperwork.pay-cycle.before.svg",
        "sha256": "538286e3e8df239f3fb75a8d3610a6a5d21a11e0afb4a8ff557172295bfdcae0",
        "actual_sha256": "538286e3e8df239f3fb75a8d3610a6a5d21a11e0afb4a8ff557172295bfdcae0",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後",
        "path": "scenes-au-wh-01/visual-candidates-v5/au-onboarding-paperwork.pay-cycle.after.svg",
        "sha256": "e2d89b4263bc7b9fb425b3da166c8070319fa335543920f039ec7aa0f1dfcfaa",
        "actual_sha256": "e2d89b4263bc7b9fb425b3da166c8070319fa335543920f039ec7aa0f1dfcfaa",
        "match": true
      }
    ]
  }
]
```
