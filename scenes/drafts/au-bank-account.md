# 銀行開戶 — au-bank-account

**舊版固定來源，非可發布定稿。** 客群：澳洲留學生；來源 `source-8766-snapshot.json` SHA-256 `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。下列原始欄位完整照錄，包含題前、問法、選項／回應及媒體引用，正選僅以來源可證資料為準；來源若未明示則不得推斷。題前和答後不可互換；視覺、語音、音床、權利、詞條及 App 時序均待核。後續決定高於本基底；逐題未對齊的新決定與待決問題必須合併後才能交付。

## au-bank-account.id-documents

```json
{
  "audio": [
    {
      "label": "p1",
      "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.id-documents.p1.mp3",
      "sha256": "363892b873c1c5fbefaa0e71c29a8d17968c9063a9ccf3bdeb70387bb874cc68",
      "transcript_verified": "Could I see your passport and visa details?",
      "url": "/media/363892b873c1c5fbefaa0e71c29a8d17968c9063a9ccf3bdeb70387bb874cc68"
    },
    {
      "label": "p2",
      "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.id-documents.p2.mp3",
      "sha256": "1244900e54050ed4733ef329f2bfa1d458d68672d160b6183fcb8f0d18a5f8d8",
      "transcript_verified": "Can you show me your passport and visa details?",
      "url": "/media/1244900e54050ed4733ef329f2bfa1d458d68672d160b6183fcb8f0d18a5f8d8"
    },
    {
      "label": "fast_mix",
      "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.id-documents.p3-fast-mix.mp3",
      "sha256": "39fc6a157b6da0c8362258cced186bcd48e719ef5b818d682a915f53d11ba8b7",
      "transcript_verified": "May I check your passport and visa information?",
      "url": "/media/39fc6a157b6da0c8362258cced186bcd48e719ef5b818d682a915f53d11ba8b7"
    },
    {
      "label": "response",
      "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.id-documents.response.mp3",
      "sha256": "8d7f53a5d03cafb15af0d052a7b0a38c5d8d68b5ab22336e1e3be513911b0b71",
      "transcript_verified": "Here they are.",
      "url": "/media/8d7f53a5d03cafb15af0d052a7b0a38c5d8d68b5ab22336e1e3be513911b0b71"
    }
  ],
  "batch": "scenes-au-student-01",
  "context": {
    "zh-Hans": "你在虚构银行柜台办理日常交易账户，带着身份证件。",
    "zh-Hant": "你在虛構銀行窗口辦理日常交易帳戶，帶著身分文件。"
  },
  "disabled": false,
  "id": "au-bank-account.id-documents",
  "images": [
    {
      "label": "before",
      "path": "scenes-au-student-01/visual-candidate-v3/au-bank-account.id-documents.before.svg",
      "sha256": "5a97f4b48163ccead8ab35a89f14f681456d2519b1b750049ba83d56015fb8ac",
      "url": "/media/5a97f4b48163ccead8ab35a89f14f681456d2519b1b750049ba83d56015fb8ac"
    },
    {
      "label": "after",
      "path": "scenes-au-student-01/visual-candidate-v3/au-bank-account.id-documents.after.svg",
      "sha256": "c2355e5ca310ecc12683bfb88321079e97418bbcc6aa588a9c44bff887b5dd20",
      "url": "/media/c2355e5ca310ecc12683bfb88321079e97418bbcc6aa588a9c44bff887b5dd20"
    }
  ],
  "review_text": {
    "after_feedback": {
      "zh-Hans": "出示护照及签证资料。",
      "zh-Hant": "出示護照及簽證資料。"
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
          "id": "passport",
          "image_regional_verdict": "未逐張目視、遠端未核；澳洲外觀與正式來源待查",
          "image_url": "https://img.nexflow.team/word-images/identity-documents-2026-10/passport-v1-f57fc8ad485f.webp",
          "word": "passport"
        }
      ],
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
      "unresolved": "無確切建議時保留空列並交圖鑑查重／產品確認；候選非正式綁定"
    },
    "before": {
      "zh-Hans": "你在虚构银行柜台办理日常交易账户，带着身份证件。",
      "zh-Hant": "你在虛構銀行窗口辦理日常交易帳戶，帶著身分文件。"
    },
    "before_source": "v2 display text; original is internal and may include answer",
    "choices": [
      {
        "id": "a",
        "zh-Hans": "出示护照及签证资料",
        "zh-Hant": "出示護照及簽證資料"
      },
      {
        "id": "b",
        "zh-Hans": "出示学生证和租约",
        "zh-Hant": "出示學生證和租約"
      },
      {
        "id": "c",
        "zh-Hans": "出示驾照和收据",
        "zh-Hant": "出示駕照和收據"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-bank-account.id-documents",
    "internal_situation": {
      "zh-Hans": "你在虚构银行柜台，护照及有效签证资料均已备好。",
      "zh-Hant": "你在虛構銀行窗口，護照及有效簽證資料均已備妥。"
    },
    "meaning_zh-Hans": "出示护照及签证资料",
    "meaning_zh-Hant": "出示護照及簽證資料",
    "media": {
      "actual_files": "未生成，hash 未有",
      "ambience": "依場景製作、授權與實聽待完成",
      "p1": "au-bank-account.id-documents.p1.mp3",
      "p2": "au-bank-account.id-documents.p2.mp3",
      "p3": "au-bank-account.id-documents.p3.mp3",
      "p3_rate": "待生成：先 TTS 再可測加速並疊環境音",
      "response": "au-bank-account.id-documents.response.mp3",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede（供應商候選；實際生成與澳洲口音聽審待完成）",
      "voice_locale": "en-AU"
    },
    "note": "",
    "phrasings": [
      "Could I see your passport and visa details?",
      "Can you show me your passport and visa details?",
      "May I check your passport and visa information?"
    ],
    "response": {
      "action": "遞出護照與虛構簽證資料",
      "spoken_en_AU": "Here they are.",
      "zh-Hans": "都在这里。",
      "zh-Hant": "都在這裡。"
    },
    "speaker": "bank officer",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_path": "scenes-au-student-01/draft-v8.json",
  "source_sha256": "782280b0c1279488dd28efe6e4b5109eeaa68d5428996c2ca898f0cefdcf49c5",
  "version_sha256": "7de8699ae1c24a1d24c63278a19fed6f33ef16052f052e4661c69649451c8f69"
}
```
## au-bank-account.address

```json
{
  "audio": [
    {
      "label": "p1",
      "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.address.p1.mp3",
      "sha256": "aaee3bc00a4e8fe26dc4c0a36f801839bf337b1960adb47b8715cc6b48989dfe",
      "transcript_verified": "What’s your Australian address?",
      "url": "/media/aaee3bc00a4e8fe26dc4c0a36f801839bf337b1960adb47b8715cc6b48989dfe"
    },
    {
      "label": "p2",
      "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.address.p2.mp3",
      "sha256": "17e79de3fdc2fe426cf8f13ce1539117cd1d54b677e61b27f85d60fe28036bdf",
      "transcript_verified": "Could you give me your address in Australia?",
      "url": "/media/17e79de3fdc2fe426cf8f13ce1539117cd1d54b677e61b27f85d60fe28036bdf"
    },
    {
      "label": "fast_mix",
      "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.address.p3-fast-mix.mp3",
      "sha256": "e32d99710e6a3054e9d8ed51e3e5d66e73a56a72ebea4253f9a6bccc179aa3cf",
      "transcript_verified": "Can you tell me your current Australian address?",
      "url": "/media/e32d99710e6a3054e9d8ed51e3e5d66e73a56a72ebea4253f9a6bccc179aa3cf"
    },
    {
      "label": "response",
      "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.address.response.mp3",
      "sha256": "6812b46f4019c8df098e20b5875f02be3f630a064e058da173758290d5d45287",
      "transcript_verified": "It’s on this form.",
      "url": "/media/6812b46f4019c8df098e20b5875f02be3f630a064e058da173758290d5d45287"
    }
  ],
  "batch": "scenes-au-student-01",
  "candidate_revision": {
    "candidate_file_sha256": "9cd56ecdca9c96edf4525ebda8916a3728d6e0f5d8b3786967282a9faf883dd3",
    "candidate_path": "scenes-three-audiences/au-reveal-revision-2026-12-03/candidates.json",
    "candidate_sha256": "be688b153202d64af9b469b850a52ec81b69000092a7f46103ed14623bf44046",
    "scope": "isolated review proposal; not a learner state machine",
    "source_version_sha256": "f051abfd0d69557a93613e4a6d2a472b1b7c1e387baa2b7c433feba196174242",
    "unapproved": true
  },
  "context": {
    "zh-Hans": "你在虚构银行柜台办理手续。",
    "zh-Hant": "你在虛構銀行窗口辦理手續。"
  },
  "disabled": false,
  "id": "au-bank-account.address",
  "images": [
    {
      "alt": "題前示意：你在虛構銀行窗口辦理手續。；虛構情境示意，未完成任何交易或手續。",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-bank-account.address.before.zh-Hant.svg",
      "sha256": "824ad8a78cb0ac1bb7efb88f9e7d3ed6f1c5c000a6e4b21a73a6fbaccf73d5f7",
      "url": "/media/824ad8a78cb0ac1bb7efb88f9e7d3ed6f1c5c000a6e4b21a73a6fbaccf73d5f7"
    },
    {
      "alt": "答對後個案示例：你在窗口辦理開戶，手邊有虛構的澳洲住址表。；虛構情境示意，未完成任何交易或手續。",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-bank-account.address.after.zh-Hant.svg",
      "sha256": "1237a82c1efe65d4c7c88f6525887397ab2a551697db6e248545a7e9f44c6009",
      "url": "/media/1237a82c1efe65d4c7c88f6525887397ab2a551697db6e248545a7e9f44c6009"
    },
    {
      "alt": "题前示意：你在虚构银行柜台办理手续。；虚构情境示意，未完成任何交易或手续。",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-bank-account.address.before.zh-Hans.svg",
      "sha256": "6b149c5317756d37d1358b9799b7191552d0a3442f3a38032862fd9cc1402d50",
      "url": "/media/6b149c5317756d37d1358b9799b7191552d0a3442f3a38032862fd9cc1402d50"
    },
    {
      "alt": "答对后个案示例：你在柜台办理开户，手边有虚构的澳洲住址表。；虚构情境示意，未完成任何交易或手续。",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-bank-account.address.after.zh-Hans.svg",
      "sha256": "3a70e9d3c4ca447605d805f0fd67408438bd986caf32d65d9c86e61ddfc65276",
      "url": "/media/3a70e9d3c4ca447605d805f0fd67408438bd986caf32d65d9c86e61ddfc65276"
    }
  ],
  "review_text": {
    "after_correct_case": {
      "zh-Hans": "你在柜台办理开户，手边有虚构的澳洲住址表。",
      "zh-Hant": "你在窗口辦理開戶，手邊有虛構的澳洲住址表。"
    },
    "after_feedback": {
      "zh-Hans": "询问澳洲地址。",
      "zh-Hant": "詢問澳洲地址。"
    },
    "atlas": {
      "learning": "zh-en",
      "presentation_policy": {
        "after_answer_only": true,
        "before_answer": false,
        "condition": "候選非正式綁定；須完成正式來源、顯示畫面和授權驗證，答後方可展示。"
      },
      "recommended_candidates": [],
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
      "unresolved": "無確切建議時保留空列並交圖鑑查重／產品確認；候選非正式綁定"
    },
    "before": {
      "zh-Hans": "你在虚构银行柜台办理手续。",
      "zh-Hant": "你在虛構銀行窗口辦理手續。"
    },
    "before_source": "v2 display text; original is internal and may include answer",
    "choices": [
      {
        "id": "a",
        "zh-Hans": "询问澳洲地址",
        "zh-Hant": "詢問澳洲地址"
      },
      {
        "id": "b",
        "zh-Hans": "询问出生日期",
        "zh-Hant": "詢問出生日期"
      },
      {
        "id": "c",
        "zh-Hans": "询问海外汇款金额",
        "zh-Hant": "詢問海外匯款金額"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-bank-account.address",
    "internal_situation": {
      "zh-Hans": "你有现居澳洲地址，记在虚构表单。",
      "zh-Hant": "你有現居澳洲地址，記在虛構表單。"
    },
    "localized_action_candidate": {
      "zh-Hans": "指向虚构住址",
      "zh-Hant": "指向虛構住址"
    },
    "meaning_zh-Hans": "询问澳洲地址",
    "meaning_zh-Hant": "詢問澳洲地址",
    "media": {
      "actual_files": "未生成，hash 未有",
      "ambience": "依場景製作、授權與實聽待完成",
      "p1": "au-bank-account.address.p1.mp3",
      "p2": "au-bank-account.address.p2.mp3",
      "p3": "au-bank-account.address.p3.mp3",
      "p3_rate": "待生成：先 TTS 再可測加速並疊環境音",
      "response": "au-bank-account.address.response.mp3",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede（供應商候選；實際生成與澳洲口音聽審待完成）",
      "voice_locale": "en-AU"
    },
    "note": "",
    "original_visuals_for_reference": [
      {
        "label": "before",
        "path": "scenes-au-student-01/visual-candidate-v3/au-bank-account.address.before.svg",
        "sha256": "5a97f4b48163ccead8ab35a89f14f681456d2519b1b750049ba83d56015fb8ac",
        "url": "/media/5a97f4b48163ccead8ab35a89f14f681456d2519b1b750049ba83d56015fb8ac"
      },
      {
        "label": "after",
        "path": "scenes-au-student-01/visual-candidate-v3/au-bank-account.address.after.svg",
        "sha256": "95a1c9f2cd38d01a889e3f98979d728317628ec6bc3e2a57650260ff5073b7c6",
        "url": "/media/95a1c9f2cd38d01a889e3f98979d728317628ec6bc3e2a57650260ff5073b7c6"
      }
    ],
    "phrasings": [
      "What’s your Australian address?",
      "Could you give me your address in Australia?",
      "Can you tell me your current Australian address?"
    ],
    "response": {
      "action": "指向虛構住址",
      "spoken_en_AU": "It’s on this form.",
      "zh-Hans": "在这张表上。",
      "zh-Hant": "在這張表上。"
    },
    "speaker": "bank officer",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_path": "scenes-au-student-01/draft-v8.json",
  "source_sha256": "782280b0c1279488dd28efe6e4b5109eeaa68d5428996c2ca898f0cefdcf49c5",
  "version_sha256": "c5b5e9f60703a3bafad656e3fafc65e2b86b65ebb98d517e75ee196550f3f253"
}
```
## au-bank-account.account-type

```json
{
  "audio": [
    {
      "label": "p1",
      "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.account-type.p1.mp3",
      "sha256": "18bc5004342671b46d10539ccb0e929506e2a169a3c46db895fdaa87fcfe7323",
      "transcript_verified": "What type of account would you like?",
      "url": "/media/18bc5004342671b46d10539ccb0e929506e2a169a3c46db895fdaa87fcfe7323"
    },
    {
      "label": "p2",
      "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.account-type.p2.mp3",
      "sha256": "8e3c398f991d88173e8650e932762fc27b1e2cad5f98a7d64ab97a69ab2f3b49",
      "transcript_verified": "Which kind of account would you like to open?",
      "url": "/media/8e3c398f991d88173e8650e932762fc27b1e2cad5f98a7d64ab97a69ab2f3b49"
    },
    {
      "label": "fast_mix",
      "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.account-type.p3-fast-mix.mp3",
      "sha256": "6fba769dfbeafec5c478a6e5636262c487e665910f3605312a30928b00da8be8",
      "transcript_verified": "What sort of account are you after?",
      "url": "/media/6fba769dfbeafec5c478a6e5636262c487e665910f3605312a30928b00da8be8"
    },
    {
      "label": "response",
      "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.account-type.response.mp3",
      "sha256": "06c0970c480c0232576a03450517e62b6fdd5d3cf28d19586241d420cabcb4c6",
      "transcript_verified": "An everyday account, please.",
      "url": "/media/06c0970c480c0232576a03450517e62b6fdd5d3cf28d19586241d420cabcb4c6"
    }
  ],
  "batch": "scenes-au-student-01",
  "candidate_revision": {
    "candidate_file_sha256": "9cd56ecdca9c96edf4525ebda8916a3728d6e0f5d8b3786967282a9faf883dd3",
    "candidate_path": "scenes-three-audiences/au-reveal-revision-2026-12-03/candidates.json",
    "candidate_sha256": "df667df9a01881855a5791f270d7a3941fe9f52b7495ca9a37456828a9645d16",
    "scope": "isolated review proposal; not a learner state machine",
    "source_version_sha256": "b0f3d667402d78c8896faf33ee030db8e59662c1deb69215d623871a6afd8043",
    "unapproved": true
  },
  "context": {
    "zh-Hans": "你在虚构银行柜台办理手续。",
    "zh-Hant": "你在虛構銀行窗口辦理手續。"
  },
  "disabled": false,
  "id": "au-bank-account.account-type",
  "images": [
    {
      "alt": "題前示意：你在虛構銀行窗口辦理手續。；虛構情境示意，未完成任何交易或手續。",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-bank-account.account-type.before.zh-Hant.svg",
      "sha256": "824ad8a78cb0ac1bb7efb88f9e7d3ed6f1c5c000a6e4b21a73a6fbaccf73d5f7",
      "url": "/media/824ad8a78cb0ac1bb7efb88f9e7d3ed6f1c5c000a6e4b21a73a6fbaccf73d5f7"
    },
    {
      "alt": "答對後個案示例：你到虛構銀行窗口，打算開日常交易帳戶。；虛構情境示意，未完成任何交易或手續。",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-bank-account.account-type.after.zh-Hant.svg",
      "sha256": "7db712f7633379e5bbfb1429756bb8f4382917b3a5361e3d909587ebce63093c",
      "url": "/media/7db712f7633379e5bbfb1429756bb8f4382917b3a5361e3d909587ebce63093c"
    },
    {
      "alt": "题前示意：你在虚构银行柜台办理手续。；虚构情境示意，未完成任何交易或手续。",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-bank-account.account-type.before.zh-Hans.svg",
      "sha256": "6b149c5317756d37d1358b9799b7191552d0a3442f3a38032862fd9cc1402d50",
      "url": "/media/6b149c5317756d37d1358b9799b7191552d0a3442f3a38032862fd9cc1402d50"
    },
    {
      "alt": "答对后个案示例：你到虚构银行柜台，打算开日常交易账户。；虚构情境示意，未完成任何交易或手续。",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-bank-account.account-type.after.zh-Hans.svg",
      "sha256": "4189bd9a3796b2783b138d481843b17f08ef654b92b021c06ba42223612cea27",
      "url": "/media/4189bd9a3796b2783b138d481843b17f08ef654b92b021c06ba42223612cea27"
    }
  ],
  "review_text": {
    "after_correct_case": {
      "zh-Hans": "你到虚构银行柜台，打算开日常交易账户。",
      "zh-Hant": "你到虛構銀行窗口，打算開日常交易帳戶。"
    },
    "after_feedback": {
      "zh-Hans": "询问想开哪类账户。",
      "zh-Hant": "詢問想開哪類帳戶。"
    },
    "atlas": {
      "learning": "zh-en",
      "presentation_policy": {
        "after_answer_only": true,
        "before_answer": false,
        "condition": "候選非正式綁定；須完成正式來源、顯示畫面和授權驗證，答後方可展示。"
      },
      "recommended_candidates": [],
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
      "unresolved": "無確切建議時保留空列並交圖鑑查重／產品確認；候選非正式綁定"
    },
    "before": {
      "zh-Hans": "你在虚构银行柜台办理手续。",
      "zh-Hant": "你在虛構銀行窗口辦理手續。"
    },
    "before_source": "v2 display text; original is internal and may include answer",
    "choices": [
      {
        "id": "a",
        "zh-Hans": "询问想开哪类账户",
        "zh-Hant": "詢問想開哪類帳戶"
      },
      {
        "id": "b",
        "zh-Hans": "询问提款卡颜色",
        "zh-Hant": "詢問提款卡顏色"
      },
      {
        "id": "c",
        "zh-Hans": "询问现金金额",
        "zh-Hant": "詢問現金金額"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-bank-account.account-type",
    "internal_situation": {
      "zh-Hans": "你希望开供日常消费的账户。",
      "zh-Hant": "你希望開供日常消費的帳戶。"
    },
    "localized_action_candidate": {
      "zh-Hans": null,
      "zh-Hant": null
    },
    "meaning_zh-Hans": "询问想开哪类账户",
    "meaning_zh-Hant": "詢問想開哪類帳戶",
    "media": {
      "actual_files": "未生成，hash 未有",
      "ambience": "依場景製作、授權與實聽待完成",
      "p1": "au-bank-account.account-type.p1.mp3",
      "p2": "au-bank-account.account-type.p2.mp3",
      "p3": "au-bank-account.account-type.p3.mp3",
      "p3_rate": "待生成：先 TTS 再可測加速並疊環境音",
      "response": "au-bank-account.account-type.response.mp3",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede（供應商候選；實際生成與澳洲口音聽審待完成）",
      "voice_locale": "en-AU"
    },
    "note": "",
    "original_visuals_for_reference": [
      {
        "label": "before",
        "path": "scenes-au-student-01/visual-candidate-v3/au-bank-account.account-type.before.svg",
        "sha256": "5a97f4b48163ccead8ab35a89f14f681456d2519b1b750049ba83d56015fb8ac",
        "url": "/media/5a97f4b48163ccead8ab35a89f14f681456d2519b1b750049ba83d56015fb8ac"
      },
      {
        "label": "after",
        "path": "scenes-au-student-01/visual-candidate-v3/au-bank-account.account-type.after.svg",
        "sha256": "df3cb8e11f84a38df8ad99029b4259ea32121bbd5600efda1cf2627667810670",
        "url": "/media/df3cb8e11f84a38df8ad99029b4259ea32121bbd5600efda1cf2627667810670"
      }
    ],
    "phrasings": [
      "What type of account would you like?",
      "Which kind of account would you like to open?",
      "What sort of account are you after?"
    ],
    "response": {
      "action": null,
      "spoken_en_AU": "An everyday account, please.",
      "zh-Hans": "请给我日常交易账户。",
      "zh-Hant": "請給我日常交易帳戶。"
    },
    "speaker": "bank officer",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_path": "scenes-au-student-01/draft-v8.json",
  "source_sha256": "782280b0c1279488dd28efe6e4b5109eeaa68d5428996c2ca898f0cefdcf49c5",
  "version_sha256": "9773e6b96cdf68022616a752663c98b83a6a73033a370fb9922b1ce53492b19f"
}
```
## au-bank-account.tfn

```json
{
  "audio": [
    {
      "label": "p1 Do you have a tax file number?",
      "path": "scenes-au-student-01/source-followup-audio-v1/au-bank-account.tfn.p1.mp3",
      "sha256": "eaf0f4ca81fbf1d54a2d45830047a79105711ceb4e96988f25b190f3641c916a",
      "transcript_verified": "Do you have a tax file number?",
      "url": "/media/eaf0f4ca81fbf1d54a2d45830047a79105711ceb4e96988f25b190f3641c916a"
    },
    {
      "label": "p2 Have you got a TFN?",
      "path": "scenes-au-student-01/source-followup-audio-v1/au-bank-account.tfn.p2.mp3",
      "sha256": "8dd416b4f8c9697e42b9918819bf725fe8249fbac9c7df26735c5aa6d518747d",
      "transcript_verified": "Have you got a TFN?",
      "url": "/media/8dd416b4f8c9697e42b9918819bf725fe8249fbac9c7df26735c5aa6d518747d"
    },
    {
      "label": "p3-fast-mix Do you have a TFN yet?",
      "path": "scenes-au-student-01/source-followup-audio-v1/au-bank-account.tfn.p3-fast-mix.mp3",
      "sha256": "2d129324ae661fa017dc1b29d312765bf8fcb29d518f1641aadac26bf2bb1640",
      "transcript_verified": "Do you have a TFN yet?",
      "url": "/media/2d129324ae661fa017dc1b29d312765bf8fcb29d518f1641aadac26bf2bb1640"
    },
    {
      "label": "response Not yet.",
      "path": "scenes-au-student-01/source-followup-audio-v1/au-bank-account.tfn.response.mp3",
      "sha256": "445847a385dadac788ed1c5bde4ed20f0bf61b2c82266b33ae68dabf41be06b9",
      "transcript_verified": "Not yet.",
      "url": "/media/445847a385dadac788ed1c5bde4ed20f0bf61b2c82266b33ae68dabf41be06b9"
    }
  ],
  "batch": "scenes-au-student-01",
  "context": {
    "zh-Hans": "你正在虚构银行柜台办理开户。",
    "zh-Hant": "你正在虛構銀行窗口辦理開戶。"
  },
  "disabled": false,
  "id": "au-bank-account.tfn",
  "images": [
    {
      "label": "before zh-Hant",
      "path": "scenes-au-student-01/source-followup-visual-v2/au-bank-account.tfn.zh-Hant.before.svg",
      "sha256": "b8c5b02dc5d207b7df04d2743a440d75cafa6325c50ba9452bf753f5701faa9d",
      "url": "/media/b8c5b02dc5d207b7df04d2743a440d75cafa6325c50ba9452bf753f5701faa9d"
    },
    {
      "label": "after zh-Hant",
      "path": "scenes-au-student-01/source-followup-visual-v2/au-bank-account.tfn.zh-Hant.after.svg",
      "sha256": "a969471d4623d0e62224bba40b856fe567ac007d72376b96a1dedd394be61f41",
      "url": "/media/a969471d4623d0e62224bba40b856fe567ac007d72376b96a1dedd394be61f41"
    },
    {
      "label": "before zh-Hans",
      "path": "scenes-au-student-01/source-followup-visual-v2/au-bank-account.tfn.zh-Hans.before.svg",
      "sha256": "767e2b928c777d655e958001bf494bffb06ac4ee2f2392b6829970c0800ea6c0",
      "url": "/media/767e2b928c777d655e958001bf494bffb06ac4ee2f2392b6829970c0800ea6c0"
    },
    {
      "label": "after zh-Hans",
      "path": "scenes-au-student-01/source-followup-visual-v2/au-bank-account.tfn.zh-Hans.after.svg",
      "sha256": "ef76b86838f48f406043868a29ef54b05f944da8809d8d7c40cd440b5ae51cbe",
      "url": "/media/ef76b86838f48f406043868a29ef54b05f944da8809d8d7c40cd440b5ae51cbe"
    }
  ],
  "review_text": {
    "after_feedback": {
      "zh-Hans": "TFN 是税务档案号码。没有提供不必然无法开户；银行可能就利息扣税，适用方式依税务身份及条件不同，请向银行或 ATO 确认。",
      "zh-Hant": "TFN 是稅務檔案號碼。沒有提供不必然無法開戶；銀行可能就利息扣稅，適用方式依稅務身分及條件不同，請向銀行或 ATO 確認。"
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
          "id": "tax-file-number",
          "image_regional_verdict": "未逐張目視、遠端未核；澳洲外觀與正式來源待查",
          "image_url": "https://img.nexflow.team/word-images/australia/words/tax-file-number/5a5628fb51efff2e8be27bb1e7e2ec02122e8611de4858176d7e6e2412ade22a.webp",
          "word": "tax file number"
        }
      ],
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
      "unresolved": "無確切建議時保留空列並交圖鑑查重／產品確認；候選非正式綁定"
    },
    "before": {
      "zh-Hans": "你正在虚构银行柜台办理开户。",
      "zh-Hant": "你正在虛構銀行窗口辦理開戶。"
    },
    "before_source": "v2 display text; original is internal and may include answer",
    "choices": [
      {
        "id": "a",
        "zh-Hans": "询问是否已有税务档案号码",
        "zh-Hant": "詢問是否已有稅務檔案號碼"
      },
      {
        "id": "b",
        "zh-Hans": "询问是否已有学生证",
        "zh-Hant": "詢問是否已有學生證"
      },
      {
        "id": "c",
        "zh-Hans": "询问是否已有澳洲手机",
        "zh-Hant": "詢問是否已有澳洲手機"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-bank-account.tfn",
    "internal_situation": {
      "zh-Hans": "本例尚未取得 TFN，柜台询问现况。",
      "zh-Hant": "本例尚未取得 TFN，窗口詢問現況。"
    },
    "meaning_zh-Hans": "询问是否已有税务档案号码",
    "meaning_zh-Hant": "詢問是否已有稅務檔案號碼",
    "media": {
      "actual_files": "未生成，hash 未有",
      "ambience": "依場景製作、授權與實聽待完成",
      "p1": "au-bank-account.tfn.p1.mp3",
      "p2": "au-bank-account.tfn.p2.mp3",
      "p3": "au-bank-account.tfn.p3.mp3",
      "p3_rate": "待生成：先 TTS 再可測加速並疊環境音",
      "response": "au-bank-account.tfn.response.mp3",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede（供應商候選；實際生成與澳洲口音聽審待完成）",
      "voice_locale": "en-AU"
    },
    "note": "未提供TFN不等於不能開戶；可能就利息預扣稅，依稅務身分與適用條件不同，向銀行/ATO確認。",
    "phrasings": [
      "Do you have a tax file number?",
      "Have you got a TFN?",
      "Do you have a TFN yet?"
    ],
    "response": {
      "action": null,
      "spoken_en_AU": "Not yet.",
      "zh-Hans": "还没有。",
      "zh-Hant": "還沒有。"
    },
    "response_context": {
      "timing": "聽辨選擇作答後先顯示正解與解說，再顯示此虛構狀態，然後要求或播放口語回應；無論正確或錯誤均如此。實際 App 時序待驗。",
      "zh-Hans": "此例你尚未取得 TFN。",
      "zh-Hant": "此例你尚未取得 TFN。"
    },
    "source_scope": {
      "source": "https://www.anz.com.au/privacy/centre/information-required-law/",
      "status": "受限語境候選，待獨立審查；未核 ATO 原文前維持停用",
      "support": "ANZ 開戶可詢問 TFN、提供非強制，未提供時可能就利息扣繳；不代表所有銀行或身分。"
    },
    "speaker": "bank officer",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_override": "scenes-au-student-01/draft-v9.json",
  "source_override_sha256": "232c9dae208e3a111f14105d71563174ea48a398f45e91dd56bece8cc58bde31",
  "source_path": "scenes-au-student-01/draft-v9.json",
  "source_sha256": "232c9dae208e3a111f14105d71563174ea48a398f45e91dd56bece8cc58bde31",
  "version_sha256": "01cb266ca1a5b2562e8c0ea5d5f7a6d3ca1c69a090b62afeea74d997b31a3949",
  "warning": "虛構 ANZ 開戶情境；ATO 利息資料適用 2025–26 稅年。未提供 TFN 的處理依稅務居民身分與條件而異；新版待審，音訊權利及正式 App 未驗。"
}
```
## au-bank-account.card-delivery

```json
{
  "audio": [
    {
      "label": "p1",
      "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.card-delivery.p1.mp3",
      "sha256": "ec826097faf80a5a31bd41e65822ca05029c5a1a89f51103b3976d21e6532ff7",
      "transcript_verified": "Your debit card will be posted to your address.",
      "url": "/media/ec826097faf80a5a31bd41e65822ca05029c5a1a89f51103b3976d21e6532ff7"
    },
    {
      "label": "p2",
      "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.card-delivery.p2.mp3",
      "sha256": "26ced1ff25e67e2a89ede90db565eed76960f3a247361ed97f7e0639609f1aaa",
      "transcript_verified": "We’ll send your debit card to your address by post.",
      "url": "/media/26ced1ff25e67e2a89ede90db565eed76960f3a247361ed97f7e0639609f1aaa"
    },
    {
      "label": "fast_mix",
      "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.card-delivery.p3-fast-mix.mp3",
      "sha256": "251e9e39af6d3a7a9d9256ee57744dc5299f514d267158f76d9ad7a9e0c5c66e",
      "transcript_verified": "Your card will be mailed to your address.",
      "url": "/media/251e9e39af6d3a7a9d9256ee57744dc5299f514d267158f76d9ad7a9e0c5c66e"
    },
    {
      "label": "response",
      "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.card-delivery.response.mp3",
      "sha256": "c3fa91479ac5f491b7a6afc2fefa694b065ded9259bc83c54838a51e9692eeac",
      "transcript_verified": "Thanks.",
      "url": "/media/c3fa91479ac5f491b7a6afc2fefa694b065ded9259bc83c54838a51e9692eeac"
    }
  ],
  "batch": "scenes-au-student-01",
  "candidate_revision": {
    "candidate_file_sha256": "4e2177c4f3e2aa1238a9a889233e1c96af91cc12f0f153dbfb3554eb8dc1e324",
    "candidate_path": "scenes-three-audiences/au-reveal-followup-2026-12-03/candidates.json",
    "candidate_sha256": "34cc09ca362367a5ea08c06cfd317b758bb7a8ecc13939bafe1c8314fe074199",
    "scope": "isolated review proposal; not a learner state machine",
    "source_version_sha256": "18da27af3bff1f6133694ad76f86c738a6e2845114a64922e682c1abe0a84796",
    "unapproved": true
  },
  "context": {
    "zh-Hans": "你在虚构银行柜台办理手续。",
    "zh-Hant": "你在虛構銀行窗口辦理手續。"
  },
  "disabled": false,
  "id": "au-bank-account.card-delivery",
  "images": [
    {
      "alt": "題前示意：你在虛構銀行窗口辦理手續。；虛構情境示意，未完成任何交易或手續。",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/au-reveal-followup-2026-12-03/visuals/au-bank-account.card-delivery.before.zh-Hant.svg",
      "sha256": "824ad8a78cb0ac1bb7efb88f9e7d3ed6f1c5c000a6e4b21a73a6fbaccf73d5f7",
      "url": "/media/824ad8a78cb0ac1bb7efb88f9e7d3ed6f1c5c000a6e4b21a73a6fbaccf73d5f7"
    },
    {
      "alt": "示意信封與虛構住址表。",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/au-reveal-followup-2026-12-03/visuals/au-bank-account.card-delivery.after.zh-Hant.svg",
      "sha256": "abd96c0afbf00defc466311a701692336f03dea081e72dcb59fd61c5e3f5e102",
      "url": "/media/abd96c0afbf00defc466311a701692336f03dea081e72dcb59fd61c5e3f5e102"
    },
    {
      "alt": "题前示意：你在虚构银行柜台办理手续。；虚构情境示意，未完成任何交易或手续。",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/au-reveal-followup-2026-12-03/visuals/au-bank-account.card-delivery.before.zh-Hans.svg",
      "sha256": "6b149c5317756d37d1358b9799b7191552d0a3442f3a38032862fd9cc1402d50",
      "url": "/media/6b149c5317756d37d1358b9799b7191552d0a3442f3a38032862fd9cc1402d50"
    },
    {
      "alt": "示意信封与虚构住址表。",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/au-reveal-followup-2026-12-03/visuals/au-bank-account.card-delivery.after.zh-Hans.svg",
      "sha256": "abd96c0afbf00defc466311a701692336f03dea081e72dcb59fd61c5e3f5e102",
      "url": "/media/abd96c0afbf00defc466311a701692336f03dea081e72dcb59fd61c5e3f5e102"
    }
  ],
  "review_text": {
    "after_correct_case": {
      "zh-Hans": "本例银行已核对你登记的澳洲地址，工作人员接着说明。",
      "zh-Hant": "本例銀行已核對你登記的澳洲地址，行員接著說明。"
    },
    "after_feedback": {
      "zh-Hans": "金融卡会寄到地址。",
      "zh-Hant": "金融卡會寄到地址。"
    },
    "atlas": {
      "learning": "zh-en",
      "presentation_policy": {
        "after_answer_only": true,
        "before_answer": false,
        "condition": "候選非正式綁定；須完成正式來源、顯示畫面和授權驗證，答後方可展示。"
      },
      "recommended_candidates": [],
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
      "unresolved": "無確切建議時保留空列並交圖鑑查重／產品確認；候選非正式綁定"
    },
    "before": {
      "zh-Hans": "你在虚构银行柜台办理手续。",
      "zh-Hant": "你在虛構銀行窗口辦理手續。"
    },
    "before_source": "v2 display text; original is internal and may include answer",
    "choices": [
      {
        "id": "a",
        "zh-Hans": "金融卡会寄到地址",
        "zh-Hant": "金融卡會寄到地址"
      },
      {
        "id": "b",
        "zh-Hans": "金融卡要在机场领取",
        "zh-Hant": "金融卡要在機場領取"
      },
      {
        "id": "c",
        "zh-Hans": "金融卡要自己打印",
        "zh-Hant": "金融卡要自己列印"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-bank-account.card-delivery",
    "internal_situation": {
      "zh-Hans": "本例银行已接受登记的澳洲地址，银行职员说明卡片寄送安排。",
      "zh-Hant": "本例銀行已接受登記的澳洲地址，行員說明卡片寄送安排。"
    },
    "localized_action_candidate": null,
    "meaning_zh-Hans": "金融卡会寄到地址",
    "meaning_zh-Hant": "金融卡會寄到地址",
    "media": {
      "actual_files": "未生成，hash 未有",
      "ambience": "依場景製作、授權與實聽待完成",
      "p1": "au-bank-account.card-delivery.p1.mp3",
      "p2": "au-bank-account.card-delivery.p2.mp3",
      "p3": "au-bank-account.card-delivery.p3.mp3",
      "p3_rate": "待生成：先 TTS 再可測加速並疊環境音",
      "response": "au-bank-account.card-delivery.response.mp3",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede（供應商候選；實際生成與澳洲口音聽審待完成）",
      "voice_locale": "en-AU"
    },
    "note": "虛構銀行安排；實際寄送或領卡依銀行及產品。",
    "original_visuals_for_reference": [
      {
        "label": "before",
        "path": "scenes-au-student-01/visual-candidate-v3/au-bank-account.card-delivery.before.svg",
        "sha256": "1437ed320e46fb2e5ed6f812b0657bfbb74f2a8f35cc4db080f7beb1ee58febc",
        "url": "/media/1437ed320e46fb2e5ed6f812b0657bfbb74f2a8f35cc4db080f7beb1ee58febc"
      },
      {
        "label": "after",
        "path": "scenes-au-student-01/visual-candidate-v3/au-bank-account.card-delivery.after.svg",
        "sha256": "abd96c0afbf00defc466311a701692336f03dea081e72dcb59fd61c5e3f5e102",
        "url": "/media/abd96c0afbf00defc466311a701692336f03dea081e72dcb59fd61c5e3f5e102"
      }
    ],
    "phrasings": [
      "Your debit card will be posted to your address.",
      "We’ll send your debit card to your address by post.",
      "Your card will be mailed to your address."
    ],
    "response": {
      "action": null,
      "spoken_en_AU": "Thanks.",
      "zh-Hans": "谢谢。",
      "zh-Hant": "謝謝。"
    },
    "speaker": "bank officer",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_path": "scenes-au-student-01/draft-v8.json",
  "source_sha256": "782280b0c1279488dd28efe6e4b5109eeaa68d5428996c2ca898f0cefdcf49c5",
  "version_sha256": "496a3ffc311e9b74b8a9f8a19e70faafa191fa72dbc80597c2d2074bc930968e"
}
```
## au-bank-account.app

```json
{
  "audio": [
    {
      "label": "p1",
      "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.app.p1.mp3",
      "sha256": "1302b118f1088cac1c9a216bc199824050a10967697a4c084a39d0e8a5aa79b6",
      "transcript_verified": "You can set up the banking app on your phone.",
      "url": "/media/1302b118f1088cac1c9a216bc199824050a10967697a4c084a39d0e8a5aa79b6"
    },
    {
      "label": "p2",
      "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.app.p2.mp3",
      "sha256": "4fc872317d28150d8f774c53eb5c99fe722f3c703c29776f34029971bc3ea1df",
      "transcript_verified": "You can set up our app on your mobile.",
      "url": "/media/4fc872317d28150d8f774c53eb5c99fe722f3c703c29776f34029971bc3ea1df"
    },
    {
      "label": "fast_mix",
      "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.app.p3-fast-mix.mp3",
      "sha256": "6d9c242aadbef04342ec3bbd58f22a65298a057df2388c0eca179fae8a25ab32",
      "transcript_verified": "You’re able to set up the bank app on your phone.",
      "url": "/media/6d9c242aadbef04342ec3bbd58f22a65298a057df2388c0eca179fae8a25ab32"
    },
    {
      "label": "response",
      "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.app.response.mp3",
      "sha256": "6240bb89bb7da873f59d73a3d4aabf4d2229685568b0429bddc06402b4ce8214",
      "transcript_verified": "Okay, thanks.",
      "url": "/media/6240bb89bb7da873f59d73a3d4aabf4d2229685568b0429bddc06402b4ce8214"
    }
  ],
  "batch": "scenes-au-student-01",
  "candidate_revision": {
    "candidate_file_sha256": "41d4cbcb4c772bfb47cc96e8f8f85f3f17f72642ef11c8705992f5ed7fc09648",
    "candidate_path": "scenes-three-audiences/au-reveal-context-options-final-2026-12-03/candidates.json",
    "candidate_sha256": "dee43a0f88934142f692c22fb1f7f4b8aa601d7e67fe02d4ea681f9bcedc65bd",
    "scope": "isolated review proposal; not a learner state machine",
    "source_version_sha256": "48944849baa8fc1085cd92cf18c0b28175bce11bb3c106f2b83c4c1490f39f22",
    "unapproved": true
  },
  "context": {
    "zh-Hans": "银行工作人员正在介绍虚构银行的服务。",
    "zh-Hant": "行員正在介紹虛構銀行的服務。"
  },
  "disabled": false,
  "id": "au-bank-account.app",
  "images": [
    {
      "label": "before",
      "path": "scenes-au-student-01/visual-candidate-v3/au-bank-account.app.before.svg",
      "sha256": "df646a820dc00acdc6e93159099b3d82367d1f55db0b1638f8942c17f0e3f8e1",
      "url": "/media/df646a820dc00acdc6e93159099b3d82367d1f55db0b1638f8942c17f0e3f8e1"
    },
    {
      "label": "after",
      "path": "scenes-au-student-01/visual-candidate-v3/au-bank-account.app.after.svg",
      "sha256": "1da14bcdf1b170d8b5f2f498e100bcbbf90ccc93866823cd25f77553de9dd19f",
      "url": "/media/1da14bcdf1b170d8b5f2f498e100bcbbf90ccc93866823cd25f77553de9dd19f"
    }
  ],
  "review_text": {
    "after_feedback": {
      "zh-Hans": "可以在手机设置银行 app。",
      "zh-Hant": "可以在手機設定銀行 app。"
    },
    "atlas": {
      "learning": "zh-en",
      "presentation_policy": {
        "after_answer_only": true,
        "before_answer": false,
        "condition": "候選非正式綁定；須完成正式來源、顯示畫面和授權驗證，答後方可展示。"
      },
      "recommended_candidates": [],
      "snapshot_sha256": "ecf5eea3620f7fa91f24d96edfbef57fda1cff87c23749b3b8eb9ee6c53c6505",
      "unresolved": "無確切建議時保留空列並交圖鑑查重／產品確認；候選非正式綁定"
    },
    "before": {
      "zh-Hans": "银行工作人员正在介绍虚构银行的服务。",
      "zh-Hant": "行員正在介紹虛構銀行的服務。"
    },
    "before_source": "v2 display text; original is internal and may include answer",
    "choices": [
      {
        "id": "a",
        "zh-Hans": "可以在手机设置银行 app",
        "zh-Hant": "可以在手機設定銀行 app"
      },
      {
        "id": "app-balance",
        "zh-Hans": "可以在手机的银行 app 查看账户余额",
        "zh-Hant": "可以在手機的銀行 app 查看帳戶餘額"
      },
      {
        "id": "app-card",
        "zh-Hans": "可以在手机的银行 app 申请新卡",
        "zh-Hant": "可以在手機的銀行 app 申請新卡"
      }
    ],
    "correct_choice_id_internal": "a",
    "id": "au-bank-account.app",
    "internal_situation": {
      "zh-Hans": "银行职员介绍此虚构银行的手机银行。",
      "zh-Hant": "行員介紹此虛構銀行的行動銀行。"
    },
    "meaning_zh-Hans": "可以在手机设置银行 app",
    "meaning_zh-Hant": "可以在手機設定銀行 app",
    "media": {
      "actual_files": "未生成，hash 未有",
      "ambience": "依場景製作、授權與實聽待完成",
      "p1": "au-bank-account.app.p1.mp3",
      "p2": "au-bank-account.app.p2.mp3",
      "p3": "au-bank-account.app.p3.mp3",
      "p3_rate": "待生成：先 TTS 再可測加速並疊環境音",
      "response": "au-bank-account.app.response.mp3",
      "voice_candidate": "en-AU-Chirp3-HD-Aoede（供應商候選；實際生成與澳洲口音聽審待完成）",
      "voice_locale": "en-AU"
    },
    "note": "只理解提醒；不收集密碼。",
    "phrasings": [
      "You can set up the banking app on your phone.",
      "You can set up our app on your mobile.",
      "You’re able to set up the bank app on your phone."
    ],
    "response": {
      "action": null,
      "spoken_en_AU": "Okay, thanks.",
      "zh-Hans": "好的，谢谢。",
      "zh-Hant": "好的，謝謝。"
    },
    "speaker": "bank officer",
    "work_time": {
      "draft": "未逐題計時",
      "review": "未進行",
      "rework": "未進行"
    }
  },
  "source_path": "scenes-au-student-01/draft-v8.json",
  "source_sha256": "782280b0c1279488dd28efe6e4b5109eeaa68d5428996c2ca898f0cefdcf49c5",
  "version_sha256": "ab33a0228508ba9d47a2d3f417c99bed3bc65d81a096dc61a10df2661d5fbf97"
}
```

## 澳洲日文字幕：已採用版本限定

使用者原始匯出之日文文字 accept，僅限下列題 ID、來源版本、音軌索引或畫面版；收件 SHA `81e2b37945974570040793cc14b6729e97b0aa06df9963daeb763bde0debe4ba`。不得自動移轉到其他題版或較新實景；原候選的待審標籤由此同版收件覆蓋，其餘權利、母語、時序與 App 不因此通過。畫面文字先維持答後及時序封鎖；未核對音訊播放，既有免重聽保持原範圍。

```json
[
  {
    "question_id": "au-bank-account.id-documents",
    "source_version": "7de8699ae1c24a1d24c63278a19fed6f33ef16052f052e4661c69649451c8f69",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Could I see your passport and visa details?",
    "ja_accepted": "パスポートとビザの情報を見せていただけますか。",
    "source_pointer": "/3/scenes/1/questions/0/review_text/phrasings/0",
    "audio_sha256": "363892b873c1c5fbefaa0e71c29a8d17968c9063a9ccf3bdeb70387bb874cc68",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.id-documents",
    "source_version": "7de8699ae1c24a1d24c63278a19fed6f33ef16052f052e4661c69649451c8f69",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Can you show me your passport and visa details?",
    "ja_accepted": "パスポートとビザの情報を見せていただけますか。",
    "source_pointer": "/3/scenes/1/questions/0/review_text/phrasings/1",
    "audio_sha256": "1244900e54050ed4733ef329f2bfa1d458d68672d160b6183fcb8f0d18a5f8d8",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.id-documents",
    "source_version": "7de8699ae1c24a1d24c63278a19fed6f33ef16052f052e4661c69649451c8f69",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "May I check your passport and visa information?",
    "ja_accepted": "パスポートとビザの情報を確認してもよろしいですか。",
    "source_pointer": "/3/scenes/1/questions/0/review_text/phrasings/2",
    "audio_sha256": "39fc6a157b6da0c8362258cced186bcd48e719ef5b818d682a915f53d11ba8b7",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.id-documents",
    "source_version": "7de8699ae1c24a1d24c63278a19fed6f33ef16052f052e4661c69649451c8f69",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Here they are.",
    "ja_accepted": "こちらです。",
    "source_pointer": "/3/scenes/1/questions/0/review_text/response/spoken_en_AU",
    "audio_sha256": "8d7f53a5d03cafb15af0d052a7b0a38c5d8d68b5ab22336e1e3be513911b0b71",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.address",
    "source_version": "c5b5e9f60703a3bafad656e3fafc65e2b86b65ebb98d517e75ee196550f3f253",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "What’s your Australian address?",
    "ja_accepted": "オーストラリアの住所はどちらですか。",
    "source_pointer": "/3/scenes/1/questions/1/review_text/phrasings/0",
    "audio_sha256": "aaee3bc00a4e8fe26dc4c0a36f801839bf337b1960adb47b8715cc6b48989dfe",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.address",
    "source_version": "c5b5e9f60703a3bafad656e3fafc65e2b86b65ebb98d517e75ee196550f3f253",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Could you give me your address in Australia?",
    "ja_accepted": "オーストラリアの住所を教えていただけますか。",
    "source_pointer": "/3/scenes/1/questions/1/review_text/phrasings/1",
    "audio_sha256": "17e79de3fdc2fe426cf8f13ce1539117cd1d54b677e61b27f85d60fe28036bdf",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.address",
    "source_version": "c5b5e9f60703a3bafad656e3fafc65e2b86b65ebb98d517e75ee196550f3f253",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Can you tell me your current Australian address?",
    "ja_accepted": "現在のオーストラリアの住所を教えていただけますか。",
    "source_pointer": "/3/scenes/1/questions/1/review_text/phrasings/2",
    "audio_sha256": "e32d99710e6a3054e9d8ed51e3e5d66e73a56a72ebea4253f9a6bccc179aa3cf",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.address",
    "source_version": "c5b5e9f60703a3bafad656e3fafc65e2b86b65ebb98d517e75ee196550f3f253",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "It’s on this form.",
    "ja_accepted": "この用紙に書いてあります。",
    "source_pointer": "/3/scenes/1/questions/1/review_text/response/spoken_en_AU",
    "audio_sha256": "6812b46f4019c8df098e20b5875f02be3f630a064e058da173758290d5d45287",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.account-type",
    "source_version": "9773e6b96cdf68022616a752663c98b83a6a73033a370fb9922b1ce53492b19f",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "What type of account would you like?",
    "ja_accepted": "どの種類の口座をご希望ですか。",
    "source_pointer": "/3/scenes/1/questions/2/review_text/phrasings/0",
    "audio_sha256": "18bc5004342671b46d10539ccb0e929506e2a169a3c46db895fdaa87fcfe7323",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.account-type",
    "source_version": "9773e6b96cdf68022616a752663c98b83a6a73033a370fb9922b1ce53492b19f",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Which kind of account would you like to open?",
    "ja_accepted": "どの種類の口座を開設したいですか。",
    "source_pointer": "/3/scenes/1/questions/2/review_text/phrasings/1",
    "audio_sha256": "8e3c398f991d88173e8650e932762fc27b1e2cad5f98a7d64ab97a69ab2f3b49",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.account-type",
    "source_version": "9773e6b96cdf68022616a752663c98b83a6a73033a370fb9922b1ce53492b19f",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "What sort of account are you after?",
    "ja_accepted": "どのような口座をお探しですか。",
    "source_pointer": "/3/scenes/1/questions/2/review_text/phrasings/2",
    "audio_sha256": "6fba769dfbeafec5c478a6e5636262c487e665910f3605312a30928b00da8be8",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.account-type",
    "source_version": "9773e6b96cdf68022616a752663c98b83a6a73033a370fb9922b1ce53492b19f",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "An everyday account, please.",
    "ja_accepted": "日常取引用の口座をお願いします。",
    "source_pointer": "/3/scenes/1/questions/2/review_text/response/spoken_en_AU",
    "audio_sha256": "06c0970c480c0232576a03450517e62b6fdd5d3cf28d19586241d420cabcb4c6",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.tfn",
    "source_version": "01cb266ca1a5b2562e8c0ea5d5f7a6d3ca1c69a090b62afeea74d997b31a3949",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Do you have a tax file number?",
    "ja_accepted": "タックスファイルナンバーはお持ちですか。",
    "source_pointer": "/3/scenes/1/questions/3/review_text/phrasings/0",
    "audio_sha256": "eaf0f4ca81fbf1d54a2d45830047a79105711ceb4e96988f25b190f3641c916a",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.tfn",
    "source_version": "01cb266ca1a5b2562e8c0ea5d5f7a6d3ca1c69a090b62afeea74d997b31a3949",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "Have you got a TFN?",
    "ja_accepted": "TFN はお持ちですか。",
    "source_pointer": "/3/scenes/1/questions/3/review_text/phrasings/1",
    "audio_sha256": "8dd416b4f8c9697e42b9918819bf725fe8249fbac9c7df26735c5aa6d518747d",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.tfn",
    "source_version": "01cb266ca1a5b2562e8c0ea5d5f7a6d3ca1c69a090b62afeea74d997b31a3949",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Do you have a TFN yet?",
    "ja_accepted": "TFN はもうお持ちですか。",
    "source_pointer": "/3/scenes/1/questions/3/review_text/phrasings/2",
    "audio_sha256": "2d129324ae661fa017dc1b29d312765bf8fcb29d518f1641aadac26bf2bb1640",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.tfn",
    "source_version": "01cb266ca1a5b2562e8c0ea5d5f7a6d3ca1c69a090b62afeea74d997b31a3949",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Not yet.",
    "ja_accepted": "まだ持っていません。",
    "source_pointer": "/3/scenes/1/questions/3/review_text/response/spoken_en_AU",
    "audio_sha256": "445847a385dadac788ed1c5bde4ed20f0bf61b2c82266b33ae68dabf41be06b9",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.card-delivery",
    "source_version": "496a3ffc311e9b74b8a9f8a19e70faafa191fa72dbc80597c2d2074bc930968e",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "Your debit card will be posted to your address.",
    "ja_accepted": "デビットカードをご住所に郵送します。",
    "source_pointer": "/3/scenes/1/questions/4/review_text/phrasings/0",
    "audio_sha256": "ec826097faf80a5a31bd41e65822ca05029c5a1a89f51103b3976d21e6532ff7",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.card-delivery",
    "source_version": "496a3ffc311e9b74b8a9f8a19e70faafa191fa72dbc80597c2d2074bc930968e",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "We’ll send your debit card to your address by post.",
    "ja_accepted": "デビットカードをご住所に郵送します。",
    "source_pointer": "/3/scenes/1/questions/4/review_text/phrasings/1",
    "audio_sha256": "26ced1ff25e67e2a89ede90db565eed76960f3a247361ed97f7e0639609f1aaa",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.card-delivery",
    "source_version": "496a3ffc311e9b74b8a9f8a19e70faafa191fa72dbc80597c2d2074bc930968e",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "Your card will be mailed to your address.",
    "ja_accepted": "カードをご住所に郵送します。",
    "source_pointer": "/3/scenes/1/questions/4/review_text/phrasings/2",
    "audio_sha256": "251e9e39af6d3a7a9d9256ee57744dc5299f514d267158f76d9ad7a9e0c5c66e",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.card-delivery",
    "source_version": "496a3ffc311e9b74b8a9f8a19e70faafa191fa72dbc80597c2d2074bc930968e",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Thanks.",
    "ja_accepted": "ありがとうございます。",
    "source_pointer": "/3/scenes/1/questions/4/review_text/response/spoken_en_AU",
    "audio_sha256": "c3fa91479ac5f491b7a6afc2fefa694b065ded9259bc83c54838a51e9692eeac",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.app",
    "source_version": "ab33a0228508ba9d47a2d3f417c99bed3bc65d81a096dc61a10df2661d5fbf97",
    "type": "phrasing",
    "audio_index": 0,
    "variant": null,
    "original_text": "You can set up the banking app on your phone.",
    "ja_accepted": "銀行アプリを携帯電話で設定できます。",
    "source_pointer": "/3/scenes/1/questions/5/review_text/phrasings/0",
    "audio_sha256": "1302b118f1088cac1c9a216bc199824050a10967697a4c084a39d0e8a5aa79b6",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.app",
    "source_version": "ab33a0228508ba9d47a2d3f417c99bed3bc65d81a096dc61a10df2661d5fbf97",
    "type": "phrasing",
    "audio_index": 1,
    "variant": null,
    "original_text": "You can set up our app on your mobile.",
    "ja_accepted": "当行のアプリを携帯電話で設定できます。",
    "source_pointer": "/3/scenes/1/questions/5/review_text/phrasings/1",
    "audio_sha256": "4fc872317d28150d8f774c53eb5c99fe722f3c703c29776f34029971bc3ea1df",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.app",
    "source_version": "ab33a0228508ba9d47a2d3f417c99bed3bc65d81a096dc61a10df2661d5fbf97",
    "type": "phrasing",
    "audio_index": 2,
    "variant": null,
    "original_text": "You’re able to set up the bank app on your phone.",
    "ja_accepted": "銀行アプリを携帯電話で設定できます。",
    "source_pointer": "/3/scenes/1/questions/5/review_text/phrasings/2",
    "audio_sha256": "6d9c242aadbef04342ec3bbd58f22a65298a057df2388c0eca179fae8a25ab32",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
    "timing_source": "blocked_until_post_answer_and_audio_alignment_defined",
    "decision": "accept"
  },
  {
    "question_id": "au-bank-account.app",
    "source_version": "ab33a0228508ba9d47a2d3f417c99bed3bc65d81a096dc61a10df2661d5fbf97",
    "type": "response",
    "audio_index": 3,
    "variant": null,
    "original_text": "Okay, thanks.",
    "ja_accepted": "分かりました。ありがとうございます。",
    "source_pointer": "/3/scenes/1/questions/5/review_text/response/spoken_en_AU",
    "audio_sha256": "6240bb89bb7da873f59d73a3d4aabf4d2229685568b0429bddc06402b4ce8214",
    "source_image_sha256": null,
    "review_file": "tuji-au-ja-bank-subtitle-review-v1.json",
    "review_sha256": "e6f9eb3d752caaa67743ce78abf0124a739034293b4999e33d6fd084a2f8026b",
    "candidate_sha256": "c61bdbc19b92ecbf1e969dcb076e144d9892bd9cf5063f8b865bec3df297d0ba",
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
    "question_id": "au-bank-account.id-documents",
    "source_version": "7de8699ae1c24a1d24c63278a19fed6f33ef16052f052e4661c69649451c8f69",
    "review_version_sha256": "826dfd09db9686f9b55e7e232b65dfcb0c55b491950ba245850b03a52b17267f",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-bank-account-realistic-v2-review.json",
    "original_sha256": "eec6cfb2fb800da47455be3eee0ebfcd3baaf44b5c4d0f405204ddaa96b0d650",
    "page": "au-bank-account-realistic-v2-2026-12-04",
    "page_data_sha256": "52f874d63e9c3e91b21489ada6de13d589bf3543c761024f85f57c791442eced",
    "page_manifest_sha256": "904f43c01c65c7712f263cee50ac1f8e8e80d16005f4b2f32132576924f83e2f",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-bank-account.address",
    "source_version": "c5b5e9f60703a3bafad656e3fafc65e2b86b65ebb98d517e75ee196550f3f253",
    "review_version_sha256": "dc5c1a4e1d0d3ad21559edd03d2b49d52c1604d0eae56e9e3ff3caa26999e58b",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-bank-account-realistic-v2-review.json",
    "original_sha256": "eec6cfb2fb800da47455be3eee0ebfcd3baaf44b5c4d0f405204ddaa96b0d650",
    "page": "au-bank-account-realistic-v2-2026-12-04",
    "page_data_sha256": "52f874d63e9c3e91b21489ada6de13d589bf3543c761024f85f57c791442eced",
    "page_manifest_sha256": "904f43c01c65c7712f263cee50ac1f8e8e80d16005f4b2f32132576924f83e2f",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-bank-account.account-type",
    "source_version": "9773e6b96cdf68022616a752663c98b83a6a73033a370fb9922b1ce53492b19f",
    "review_version_sha256": "da6ba944b22579724c9571271a674b0b563a2917c35b06e22ccc7952c449a17f",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-bank-account-realistic-v2-review.json",
    "original_sha256": "eec6cfb2fb800da47455be3eee0ebfcd3baaf44b5c4d0f405204ddaa96b0d650",
    "page": "au-bank-account-realistic-v2-2026-12-04",
    "page_data_sha256": "52f874d63e9c3e91b21489ada6de13d589bf3543c761024f85f57c791442eced",
    "page_manifest_sha256": "904f43c01c65c7712f263cee50ac1f8e8e80d16005f4b2f32132576924f83e2f",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-bank-account.tfn",
    "source_version": "01cb266ca1a5b2562e8c0ea5d5f7a6d3ca1c69a090b62afeea74d997b31a3949",
    "review_version_sha256": "6540f07079718050d24cdc670546edf874e9ded4a3f1d157480580b8fbcd3761",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-bank-account-realistic-v2-review.json",
    "original_sha256": "eec6cfb2fb800da47455be3eee0ebfcd3baaf44b5c4d0f405204ddaa96b0d650",
    "page": "au-bank-account-realistic-v2-2026-12-04",
    "page_data_sha256": "52f874d63e9c3e91b21489ada6de13d589bf3543c761024f85f57c791442eced",
    "page_manifest_sha256": "904f43c01c65c7712f263cee50ac1f8e8e80d16005f4b2f32132576924f83e2f",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-bank-account.card-delivery",
    "source_version": "496a3ffc311e9b74b8a9f8a19e70faafa191fa72dbc80597c2d2074bc930968e",
    "review_version_sha256": "82e56c536731179d1652cf72e98cc52236ba28dd2c7f087fef77c3075a7e7e55",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-bank-account-realistic-v2-review.json",
    "original_sha256": "eec6cfb2fb800da47455be3eee0ebfcd3baaf44b5c4d0f405204ddaa96b0d650",
    "page": "au-bank-account-realistic-v2-2026-12-04",
    "page_data_sha256": "52f874d63e9c3e91b21489ada6de13d589bf3543c761024f85f57c791442eced",
    "page_manifest_sha256": "904f43c01c65c7712f263cee50ac1f8e8e80d16005f4b2f32132576924f83e2f",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  },
  {
    "question_id": "au-bank-account.app",
    "source_version": "ab33a0228508ba9d47a2d3f417c99bed3bc65d81a096dc61a10df2661d5fbf97",
    "review_version_sha256": "0acb2b6b99641229e0205b4b6f5fd125ac777b24007ec7d474aa62360f53695f",
    "locale": "未於收件分語言",
    "status": "可採用",
    "original_export": "tuji-au-bank-account-realistic-v2-review.json",
    "original_sha256": "eec6cfb2fb800da47455be3eee0ebfcd3baaf44b5c4d0f405204ddaa96b0d650",
    "page": "au-bank-account-realistic-v2-2026-12-04",
    "page_data_sha256": "52f874d63e9c3e91b21489ada6de13d589bf3543c761024f85f57c791442eced",
    "page_manifest_sha256": "904f43c01c65c7712f263cee50ac1f8e8e80d16005f4b2f32132576924f83e2f",
    "receipt_manifest_sha256": "7aca4fee3114c2017881f1090ec56b19e60a63259d3ceee80e040121802f96b1"
  }
]
```

## 12/03 同版題級原始收件

逐題固定來源、版本、原始匯出及同版狀態；原件 SHA `a712c6d8bfa5a8ce15126dc15db92fc8657193b2a502d2c41eb5cf0d824101c5`、清冊 SHA `6c566afc5df7f5835ad77f1e94d08185a4f93f83109efb5a6eb2ebb0cb19332f`、8766 快照 SHA `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。可採用僅限原題級及該版，未記逐語檢視；僅舊版表示此快照未見同版收件，不代表未審或拒絕。較新收件可覆蓋此歷史狀態，不能倒退套用；引用媒體雜湊不等於新增音訊採用或可重用權利。

```json
[
  {
    "question_id": "au-bank-account.id-documents",
    "batch": "scenes-au-student-01",
    "source_path": "scenes-au-student-01/draft-v8.json",
    "source_sha256": "782280b0c1279488dd28efe6e4b5109eeaa68d5428996c2ca898f0cefdcf49c5",
    "version_sha256": "7de8699ae1c24a1d24c63278a19fed6f33ef16052f052e4661c69649451c8f69",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-student-01",
        "question_id": "au-bank-account.id-documents",
        "version_sha256": "7de8699ae1c24a1d24c63278a19fed6f33ef16052f052e4661c69649451c8f69",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-01T14:44:49.628Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1",
        "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.id-documents.p1.mp3",
        "sha256": "363892b873c1c5fbefaa0e71c29a8d17968c9063a9ccf3bdeb70387bb874cc68",
        "actual_sha256": "363892b873c1c5fbefaa0e71c29a8d17968c9063a9ccf3bdeb70387bb874cc68",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2",
        "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.id-documents.p2.mp3",
        "sha256": "1244900e54050ed4733ef329f2bfa1d458d68672d160b6183fcb8f0d18a5f8d8",
        "actual_sha256": "1244900e54050ed4733ef329f2bfa1d458d68672d160b6183fcb8f0d18a5f8d8",
        "match": true
      },
      {
        "kind": "audio",
        "label": "fast_mix",
        "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.id-documents.p3-fast-mix.mp3",
        "sha256": "39fc6a157b6da0c8362258cced186bcd48e719ef5b818d682a915f53d11ba8b7",
        "actual_sha256": "39fc6a157b6da0c8362258cced186bcd48e719ef5b818d682a915f53d11ba8b7",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.id-documents.response.mp3",
        "sha256": "8d7f53a5d03cafb15af0d052a7b0a38c5d8d68b5ab22336e1e3be513911b0b71",
        "actual_sha256": "8d7f53a5d03cafb15af0d052a7b0a38c5d8d68b5ab22336e1e3be513911b0b71",
        "match": true
      },
      {
        "kind": "images",
        "label": "before",
        "path": "scenes-au-student-01/visual-candidate-v3/au-bank-account.id-documents.before.svg",
        "sha256": "5a97f4b48163ccead8ab35a89f14f681456d2519b1b750049ba83d56015fb8ac",
        "actual_sha256": "5a97f4b48163ccead8ab35a89f14f681456d2519b1b750049ba83d56015fb8ac",
        "match": true
      },
      {
        "kind": "images",
        "label": "after",
        "path": "scenes-au-student-01/visual-candidate-v3/au-bank-account.id-documents.after.svg",
        "sha256": "c2355e5ca310ecc12683bfb88321079e97418bbcc6aa588a9c44bff887b5dd20",
        "actual_sha256": "c2355e5ca310ecc12683bfb88321079e97418bbcc6aa588a9c44bff887b5dd20",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-bank-account.address",
    "batch": "scenes-au-student-01",
    "source_path": "scenes-au-student-01/draft-v8.json",
    "source_sha256": "782280b0c1279488dd28efe6e4b5109eeaa68d5428996c2ca898f0cefdcf49c5",
    "version_sha256": "c5b5e9f60703a3bafad656e3fafc65e2b86b65ebb98d517e75ee196550f3f253",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-student-01",
        "question_id": "au-bank-account.address",
        "version_sha256": "c5b5e9f60703a3bafad656e3fafc65e2b86b65ebb98d517e75ee196550f3f253",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T07:36:31.405Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1",
        "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.address.p1.mp3",
        "sha256": "aaee3bc00a4e8fe26dc4c0a36f801839bf337b1960adb47b8715cc6b48989dfe",
        "actual_sha256": "aaee3bc00a4e8fe26dc4c0a36f801839bf337b1960adb47b8715cc6b48989dfe",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2",
        "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.address.p2.mp3",
        "sha256": "17e79de3fdc2fe426cf8f13ce1539117cd1d54b677e61b27f85d60fe28036bdf",
        "actual_sha256": "17e79de3fdc2fe426cf8f13ce1539117cd1d54b677e61b27f85d60fe28036bdf",
        "match": true
      },
      {
        "kind": "audio",
        "label": "fast_mix",
        "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.address.p3-fast-mix.mp3",
        "sha256": "e32d99710e6a3054e9d8ed51e3e5d66e73a56a72ebea4253f9a6bccc179aa3cf",
        "actual_sha256": "e32d99710e6a3054e9d8ed51e3e5d66e73a56a72ebea4253f9a6bccc179aa3cf",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.address.response.mp3",
        "sha256": "6812b46f4019c8df098e20b5875f02be3f630a064e058da173758290d5d45287",
        "actual_sha256": "6812b46f4019c8df098e20b5875f02be3f630a064e058da173758290d5d45287",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-bank-account.address.before.zh-Hant.svg",
        "sha256": "824ad8a78cb0ac1bb7efb88f9e7d3ed6f1c5c000a6e4b21a73a6fbaccf73d5f7",
        "actual_sha256": "824ad8a78cb0ac1bb7efb88f9e7d3ed6f1c5c000a6e4b21a73a6fbaccf73d5f7",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-bank-account.address.after.zh-Hant.svg",
        "sha256": "1237a82c1efe65d4c7c88f6525887397ab2a551697db6e248545a7e9f44c6009",
        "actual_sha256": "1237a82c1efe65d4c7c88f6525887397ab2a551697db6e248545a7e9f44c6009",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-bank-account.address.before.zh-Hans.svg",
        "sha256": "6b149c5317756d37d1358b9799b7191552d0a3442f3a38032862fd9cc1402d50",
        "actual_sha256": "6b149c5317756d37d1358b9799b7191552d0a3442f3a38032862fd9cc1402d50",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-bank-account.address.after.zh-Hans.svg",
        "sha256": "3a70e9d3c4ca447605d805f0fd67408438bd986caf32d65d9c86e61ddfc65276",
        "actual_sha256": "3a70e9d3c4ca447605d805f0fd67408438bd986caf32d65d9c86e61ddfc65276",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-bank-account.account-type",
    "batch": "scenes-au-student-01",
    "source_path": "scenes-au-student-01/draft-v8.json",
    "source_sha256": "782280b0c1279488dd28efe6e4b5109eeaa68d5428996c2ca898f0cefdcf49c5",
    "version_sha256": "9773e6b96cdf68022616a752663c98b83a6a73033a370fb9922b1ce53492b19f",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-student-01",
        "question_id": "au-bank-account.account-type",
        "version_sha256": "9773e6b96cdf68022616a752663c98b83a6a73033a370fb9922b1ce53492b19f",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T07:37:08.204Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1",
        "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.account-type.p1.mp3",
        "sha256": "18bc5004342671b46d10539ccb0e929506e2a169a3c46db895fdaa87fcfe7323",
        "actual_sha256": "18bc5004342671b46d10539ccb0e929506e2a169a3c46db895fdaa87fcfe7323",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2",
        "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.account-type.p2.mp3",
        "sha256": "8e3c398f991d88173e8650e932762fc27b1e2cad5f98a7d64ab97a69ab2f3b49",
        "actual_sha256": "8e3c398f991d88173e8650e932762fc27b1e2cad5f98a7d64ab97a69ab2f3b49",
        "match": true
      },
      {
        "kind": "audio",
        "label": "fast_mix",
        "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.account-type.p3-fast-mix.mp3",
        "sha256": "6fba769dfbeafec5c478a6e5636262c487e665910f3605312a30928b00da8be8",
        "actual_sha256": "6fba769dfbeafec5c478a6e5636262c487e665910f3605312a30928b00da8be8",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.account-type.response.mp3",
        "sha256": "06c0970c480c0232576a03450517e62b6fdd5d3cf28d19586241d420cabcb4c6",
        "actual_sha256": "06c0970c480c0232576a03450517e62b6fdd5d3cf28d19586241d420cabcb4c6",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-bank-account.account-type.before.zh-Hant.svg",
        "sha256": "824ad8a78cb0ac1bb7efb88f9e7d3ed6f1c5c000a6e4b21a73a6fbaccf73d5f7",
        "actual_sha256": "824ad8a78cb0ac1bb7efb88f9e7d3ed6f1c5c000a6e4b21a73a6fbaccf73d5f7",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-bank-account.account-type.after.zh-Hant.svg",
        "sha256": "7db712f7633379e5bbfb1429756bb8f4382917b3a5361e3d909587ebce63093c",
        "actual_sha256": "7db712f7633379e5bbfb1429756bb8f4382917b3a5361e3d909587ebce63093c",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-bank-account.account-type.before.zh-Hans.svg",
        "sha256": "6b149c5317756d37d1358b9799b7191552d0a3442f3a38032862fd9cc1402d50",
        "actual_sha256": "6b149c5317756d37d1358b9799b7191552d0a3442f3a38032862fd9cc1402d50",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/au-reveal-revision-2026-12-03/visuals/au-bank-account.account-type.after.zh-Hans.svg",
        "sha256": "4189bd9a3796b2783b138d481843b17f08ef654b92b021c06ba42223612cea27",
        "actual_sha256": "4189bd9a3796b2783b138d481843b17f08ef654b92b021c06ba42223612cea27",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-bank-account.tfn",
    "batch": "scenes-au-student-01",
    "source_path": "scenes-au-student-01/draft-v9.json",
    "source_sha256": "232c9dae208e3a111f14105d71563174ea48a398f45e91dd56bece8cc58bde31",
    "version_sha256": "01cb266ca1a5b2562e8c0ea5d5f7a6d3ca1c69a090b62afeea74d997b31a3949",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-student-01",
        "question_id": "au-bank-account.tfn",
        "version_sha256": "01cb266ca1a5b2562e8c0ea5d5f7a6d3ca1c69a090b62afeea74d997b31a3949",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T10:22:13.187Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 Do you have a tax file number?",
        "path": "scenes-au-student-01/source-followup-audio-v1/au-bank-account.tfn.p1.mp3",
        "sha256": "eaf0f4ca81fbf1d54a2d45830047a79105711ceb4e96988f25b190f3641c916a",
        "actual_sha256": "eaf0f4ca81fbf1d54a2d45830047a79105711ceb4e96988f25b190f3641c916a",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 Have you got a TFN?",
        "path": "scenes-au-student-01/source-followup-audio-v1/au-bank-account.tfn.p2.mp3",
        "sha256": "8dd416b4f8c9697e42b9918819bf725fe8249fbac9c7df26735c5aa6d518747d",
        "actual_sha256": "8dd416b4f8c9697e42b9918819bf725fe8249fbac9c7df26735c5aa6d518747d",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3-fast-mix Do you have a TFN yet?",
        "path": "scenes-au-student-01/source-followup-audio-v1/au-bank-account.tfn.p3-fast-mix.mp3",
        "sha256": "2d129324ae661fa017dc1b29d312765bf8fcb29d518f1641aadac26bf2bb1640",
        "actual_sha256": "2d129324ae661fa017dc1b29d312765bf8fcb29d518f1641aadac26bf2bb1640",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response Not yet.",
        "path": "scenes-au-student-01/source-followup-audio-v1/au-bank-account.tfn.response.mp3",
        "sha256": "445847a385dadac788ed1c5bde4ed20f0bf61b2c82266b33ae68dabf41be06b9",
        "actual_sha256": "445847a385dadac788ed1c5bde4ed20f0bf61b2c82266b33ae68dabf41be06b9",
        "match": true
      },
      {
        "kind": "images",
        "label": "before zh-Hant",
        "path": "scenes-au-student-01/source-followup-visual-v2/au-bank-account.tfn.zh-Hant.before.svg",
        "sha256": "b8c5b02dc5d207b7df04d2743a440d75cafa6325c50ba9452bf753f5701faa9d",
        "actual_sha256": "b8c5b02dc5d207b7df04d2743a440d75cafa6325c50ba9452bf753f5701faa9d",
        "match": true
      },
      {
        "kind": "images",
        "label": "after zh-Hant",
        "path": "scenes-au-student-01/source-followup-visual-v2/au-bank-account.tfn.zh-Hant.after.svg",
        "sha256": "a969471d4623d0e62224bba40b856fe567ac007d72376b96a1dedd394be61f41",
        "actual_sha256": "a969471d4623d0e62224bba40b856fe567ac007d72376b96a1dedd394be61f41",
        "match": true
      },
      {
        "kind": "images",
        "label": "before zh-Hans",
        "path": "scenes-au-student-01/source-followup-visual-v2/au-bank-account.tfn.zh-Hans.before.svg",
        "sha256": "767e2b928c777d655e958001bf494bffb06ac4ee2f2392b6829970c0800ea6c0",
        "actual_sha256": "767e2b928c777d655e958001bf494bffb06ac4ee2f2392b6829970c0800ea6c0",
        "match": true
      },
      {
        "kind": "images",
        "label": "after zh-Hans",
        "path": "scenes-au-student-01/source-followup-visual-v2/au-bank-account.tfn.zh-Hans.after.svg",
        "sha256": "ef76b86838f48f406043868a29ef54b05f944da8809d8d7c40cd440b5ae51cbe",
        "actual_sha256": "ef76b86838f48f406043868a29ef54b05f944da8809d8d7c40cd440b5ae51cbe",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-bank-account.card-delivery",
    "batch": "scenes-au-student-01",
    "source_path": "scenes-au-student-01/draft-v8.json",
    "source_sha256": "782280b0c1279488dd28efe6e4b5109eeaa68d5428996c2ca898f0cefdcf49c5",
    "version_sha256": "496a3ffc311e9b74b8a9f8a19e70faafa191fa72dbc80597c2d2074bc930968e",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-student-01",
        "question_id": "au-bank-account.card-delivery",
        "version_sha256": "496a3ffc311e9b74b8a9f8a19e70faafa191fa72dbc80597c2d2074bc930968e",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T07:39:18.787Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1",
        "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.card-delivery.p1.mp3",
        "sha256": "ec826097faf80a5a31bd41e65822ca05029c5a1a89f51103b3976d21e6532ff7",
        "actual_sha256": "ec826097faf80a5a31bd41e65822ca05029c5a1a89f51103b3976d21e6532ff7",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2",
        "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.card-delivery.p2.mp3",
        "sha256": "26ced1ff25e67e2a89ede90db565eed76960f3a247361ed97f7e0639609f1aaa",
        "actual_sha256": "26ced1ff25e67e2a89ede90db565eed76960f3a247361ed97f7e0639609f1aaa",
        "match": true
      },
      {
        "kind": "audio",
        "label": "fast_mix",
        "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.card-delivery.p3-fast-mix.mp3",
        "sha256": "251e9e39af6d3a7a9d9256ee57744dc5299f514d267158f76d9ad7a9e0c5c66e",
        "actual_sha256": "251e9e39af6d3a7a9d9256ee57744dc5299f514d267158f76d9ad7a9e0c5c66e",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.card-delivery.response.mp3",
        "sha256": "c3fa91479ac5f491b7a6afc2fefa694b065ded9259bc83c54838a51e9692eeac",
        "actual_sha256": "c3fa91479ac5f491b7a6afc2fefa694b065ded9259bc83c54838a51e9692eeac",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/au-reveal-followup-2026-12-03/visuals/au-bank-account.card-delivery.before.zh-Hant.svg",
        "sha256": "824ad8a78cb0ac1bb7efb88f9e7d3ed6f1c5c000a6e4b21a73a6fbaccf73d5f7",
        "actual_sha256": "824ad8a78cb0ac1bb7efb88f9e7d3ed6f1c5c000a6e4b21a73a6fbaccf73d5f7",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/au-reveal-followup-2026-12-03/visuals/au-bank-account.card-delivery.after.zh-Hant.svg",
        "sha256": "abd96c0afbf00defc466311a701692336f03dea081e72dcb59fd61c5e3f5e102",
        "actual_sha256": "abd96c0afbf00defc466311a701692336f03dea081e72dcb59fd61c5e3f5e102",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/au-reveal-followup-2026-12-03/visuals/au-bank-account.card-delivery.before.zh-Hans.svg",
        "sha256": "6b149c5317756d37d1358b9799b7191552d0a3442f3a38032862fd9cc1402d50",
        "actual_sha256": "6b149c5317756d37d1358b9799b7191552d0a3442f3a38032862fd9cc1402d50",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/au-reveal-followup-2026-12-03/visuals/au-bank-account.card-delivery.after.zh-Hans.svg",
        "sha256": "abd96c0afbf00defc466311a701692336f03dea081e72dcb59fd61c5e3f5e102",
        "actual_sha256": "abd96c0afbf00defc466311a701692336f03dea081e72dcb59fd61c5e3f5e102",
        "match": true
      }
    ]
  },
  {
    "question_id": "au-bank-account.app",
    "batch": "scenes-au-student-01",
    "source_path": "scenes-au-student-01/draft-v8.json",
    "source_sha256": "782280b0c1279488dd28efe6e4b5109eeaa68d5428996c2ca898f0cefdcf49c5",
    "version_sha256": "ab33a0228508ba9d47a2d3f417c99bed3bc65d81a096dc61a10df2661d5fbf97",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-au-student-01",
        "question_id": "au-bank-account.app",
        "version_sha256": "ab33a0228508ba9d47a2d3f417c99bed3bc65d81a096dc61a10df2661d5fbf97",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T07:39:45.537Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1",
        "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.app.p1.mp3",
        "sha256": "1302b118f1088cac1c9a216bc199824050a10967697a4c084a39d0e8a5aa79b6",
        "actual_sha256": "1302b118f1088cac1c9a216bc199824050a10967697a4c084a39d0e8a5aa79b6",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2",
        "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.app.p2.mp3",
        "sha256": "4fc872317d28150d8f774c53eb5c99fe722f3c703c29776f34029971bc3ea1df",
        "actual_sha256": "4fc872317d28150d8f774c53eb5c99fe722f3c703c29776f34029971bc3ea1df",
        "match": true
      },
      {
        "kind": "audio",
        "label": "fast_mix",
        "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.app.p3-fast-mix.mp3",
        "sha256": "6d9c242aadbef04342ec3bbd58f22a65298a057df2388c0eca179fae8a25ab32",
        "actual_sha256": "6d9c242aadbef04342ec3bbd58f22a65298a057df2388c0eca179fae8a25ab32",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response",
        "path": "scenes-au-student-01/audio-candidate-v2/au-bank-account.app.response.mp3",
        "sha256": "6240bb89bb7da873f59d73a3d4aabf4d2229685568b0429bddc06402b4ce8214",
        "actual_sha256": "6240bb89bb7da873f59d73a3d4aabf4d2229685568b0429bddc06402b4ce8214",
        "match": true
      },
      {
        "kind": "images",
        "label": "before",
        "path": "scenes-au-student-01/visual-candidate-v3/au-bank-account.app.before.svg",
        "sha256": "df646a820dc00acdc6e93159099b3d82367d1f55db0b1638f8942c17f0e3f8e1",
        "actual_sha256": "df646a820dc00acdc6e93159099b3d82367d1f55db0b1638f8942c17f0e3f8e1",
        "match": true
      },
      {
        "kind": "images",
        "label": "after",
        "path": "scenes-au-student-01/visual-candidate-v3/au-bank-account.app.after.svg",
        "sha256": "1da14bcdf1b170d8b5f2f498e100bcbbf90ccc93866823cd25f77553de9dd19f",
        "actual_sha256": "1da14bcdf1b170d8b5f2f498e100bcbbf90ccc93866823cd25f77553de9dd19f",
        "match": true
      }
    ]
  }
]
```
