# 銀行開戶 — bank-account-opening

**舊版固定來源，非可發布定稿。** 客群：日本留學生；來源 `source-8766-snapshot.json` SHA-256 `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。下列原始欄位完整照錄，包含題前、問法、選項／回應及媒體引用，正選僅以來源可證資料為準；來源若未明示則不得推斷。題前和答後不可互換；視覺、語音、音床、權利、詞條及 App 時序均待核。後續決定高於本基底；逐題未對齊的新決定與待決問題必須合併後才能交付。

## bank-account-opening.service

```json
{
  "audio": [
    {
      "label": "p1 本日はどのようなお手続きですか。",
      "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.service.p1.mp3",
      "sha256": "dd117adf7557a0ee1c19dc96325d145398a160d058a57796c348e44844f43a18",
      "transcript_verified": "本日はどのようなお手続きですか。",
      "url": "/media/dd117adf7557a0ee1c19dc96325d145398a160d058a57796c348e44844f43a18"
    },
    {
      "label": "p2 今日はどんなお手続きでしょうか。",
      "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.service.p2.mp3",
      "sha256": "ae352772c879d6cca0d4b1d328c5211d6b8ff8bc61a3322e0c8b97752bbf4561",
      "transcript_verified": "今日はどんなお手続きでしょうか。",
      "url": "/media/ae352772c879d6cca0d4b1d328c5211d6b8ff8bc61a3322e0c8b97752bbf4561"
    },
    {
      "label": "p3 本日のお手続きをお伺いできますか。",
      "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.service.p3.mp3",
      "sha256": "87378fc8fc434b689b522e1de85e6bb6971f170655a0462fa5b490da70a2393d",
      "transcript_verified": "本日のお手続きをお伺いできますか。",
      "url": "/media/87378fc8fc434b689b522e1de85e6bb6971f170655a0462fa5b490da70a2393d"
    },
    {
      "label": "response 口座を開きたいです。",
      "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.service.response.mp3",
      "sha256": "61ec5b84ee47e3d9d3b4511eb8ea1086f8b5c30d72a43df7c99d1ffb178dd68f",
      "transcript_verified": "口座を開きたいです。",
      "url": "/media/61ec5b84ee47e3d9d3b4511eb8ea1086f8b5c30d72a43df7c99d1ffb178dd68f"
    }
  ],
  "batch": "scenes-jp-student-01",
  "candidate_revision": {
    "path": "scenes-three-audiences/bank-service-neutral-2026-12-03/candidate.json",
    "sha256": "fdec42bddd822b9322311582e6e569afa849473fad24cd36cf04ccd9c0109410",
    "source_version_sha256": "7dde788295d1ae75cbeecac023d6f38d03269a5f37f3f7c4971459aaff647a46"
  },
  "context": {
    "en": {
      "before": "You are at a bank counter. The teller begins speaking.",
      "correct_feedback": "Ask to open an account.",
      "correct_feedback_after_incorrect": "Ask to open an account.",
      "incorrect_prefix": "Not quite.",
      "prompt": "Listen and select the meaning."
    },
    "zh-Hans": {
      "before": "你在银行柜台，工作人员开始说话。",
      "correct_feedback": "办理开户。",
      "correct_feedback_after_incorrect": "办理开户。",
      "incorrect_prefix": "这次未答对。",
      "prompt": "听对方的话，选出意思。"
    },
    "zh-Hant": {
      "before": "你在銀行窗口，行員開始說話。",
      "correct_feedback": "辦理開戶。",
      "correct_feedback_after_incorrect": "辦理開戶。",
      "incorrect_prefix": "這次未答對。",
      "prompt": "聽對方的話，選出意思。"
    }
  },
  "disabled": false,
  "id": "bank-account-opening.service",
  "images": [
    {
      "alt": "銀行窗口與行員的示意，未顯示特定辦理項目。",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/bank-service-neutral-2026-12-03/before.zh-Hant.svg",
      "sha256": "d19b32666fb1fef7e2c4616b6b0d558839d3f09c4840756e265e2dff1470e4ec",
      "url": "/media/d19b32666fb1fef7e2c4616b6b0d558839d3f09c4840756e265e2dff1470e4ec"
    },
    {
      "alt": "銀行窗口示意；此例答後說明想開生活費帳戶。",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/bank-service-neutral-2026-12-03/after.zh-Hant.svg",
      "sha256": "57b6cd3e5d4624740b059952a376d63e24dc5b867cf467f4e1b4b817b9ded7b3",
      "url": "/media/57b6cd3e5d4624740b059952a376d63e24dc5b867cf467f4e1b4b817b9ded7b3"
    },
    {
      "alt": "银行柜台与工作人员的示意，未显示特定办理项目。",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/bank-service-neutral-2026-12-03/before.zh-Hans.svg",
      "sha256": "92946ffb17960aed546d9c5d78300f9c7c0f7a68bfb408f936c73dde70bf8561",
      "url": "/media/92946ffb17960aed546d9c5d78300f9c7c0f7a68bfb408f936c73dde70bf8561"
    },
    {
      "alt": "银行柜台示意；此例答后说明想开生活费账户。",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/bank-service-neutral-2026-12-03/after.zh-Hans.svg",
      "sha256": "d1ae2b62346b204167d8485f8320375a96b220c5d762e6ff60423d1789b7f851",
      "url": "/media/d1ae2b62346b204167d8485f8320375a96b220c5d762e6ff60423d1789b7f851"
    },
    {
      "alt": "A bank counter and teller; no specific service is shown.",
      "label": "題前 en",
      "path": "scenes-three-audiences/bank-service-neutral-2026-12-03/before.en.svg",
      "sha256": "829e6cf1bd7fe904758b6067563a5d864a08895f22dd6850b354e52eb5c21f07",
      "url": "/media/829e6cf1bd7fe904758b6067563a5d864a08895f22dd6850b354e52eb5c21f07"
    },
    {
      "alt": "A bank counter; after answering, the example is opening an account for living expenses.",
      "label": "答後 en",
      "path": "scenes-three-audiences/bank-service-neutral-2026-12-03/after.en.svg",
      "sha256": "499fcf9af23f72b11048b55215949f7f90158286af26b7e5a6f8b0c98b20bcc9",
      "url": "/media/499fcf9af23f72b11048b55215949f7f90158286af26b7e5a6f8b0c98b20bcc9"
    }
  ],
  "review_text": {
    "三種問法": "本日はどのようなお手続きですか。／今日はどんなお手続きでしょうか。／本日のお手続きをお伺いできますか。",
    "回應": "口座を開きたいです。",
    "答後示範情境（三語）": {
      "en": "In this example, you want to open an account for living expenses.",
      "zh-Hans": "在这个例子中，你想开一个生活费账户。",
      "zh-Hant": "在這個例子中，你想開一個生活費帳戶。"
    },
    "解說": "辦理開戶。／办理开户。／Ask to open an account.",
    "選項": [
      "詢問要辦什麼 / 詢問住哪裡 / 詢問幾點離開",
      "询问要办什么 / 询问住在哪里 / 询问几点离开",
      "Ask what you want to do / Ask where you live / Ask when you leave"
    ]
  },
  "source_path": "scenes-jp-student-01/learner-state-v5.json",
  "source_sha256": "06c075d35239ab82b3518a2ee8256e7e51894cdf7c4d52e46f50dd396203f417",
  "version_sha256": "76c45b274a5c3dc63eb839ded8ca48f20e3bd1cb591819d6afdc2acc1dec4bcd",
  "warning": "題前改為中性情境，答後呈現個案示範；此新版須重新審稿。原音保留；畫面不代表正式 App 時序。"
}
```
## bank-account-opening.documents

```json
{
  "audio": [
    {
      "label": "p1 在留カードと学生証を見せてください。",
      "path": "scenes-three-audiences/pronunciation-review-2026-12-02/audio/bank-account-opening.documents.p1.mp3",
      "sha256": "3f5f2fb04fd8f9905b7eff59cb87b9d5a83368bad17c7efd6797a4b56abdc84f",
      "transcript_verified": "在留カードと学生証を見せてください。",
      "url": "/media/3f5f2fb04fd8f9905b7eff59cb87b9d5a83368bad17c7efd6797a4b56abdc84f"
    },
    {
      "label": "p2 在留カードと学生証をお願いします。",
      "path": "scenes-three-audiences/pronunciation-review-2026-12-02/audio/bank-account-opening.documents.p2.mp3",
      "sha256": "392e750d6ac978c74326f87625d01b2aa8ff883a161003eb4f376ee9ebdf98f7",
      "transcript_verified": "在留カードと学生証をお願いします。",
      "url": "/media/392e750d6ac978c74326f87625d01b2aa8ff883a161003eb4f376ee9ebdf98f7"
    },
    {
      "label": "p3 在留カードと学生証をご提示ください。",
      "path": "scenes-three-audiences/pronunciation-review-2026-12-02/audio/bank-account-opening.documents.p3.mp3",
      "sha256": "57456774df2c3cb36971b4da07a38534cae17af2dc66d37a9a077fc865b98af7",
      "transcript_verified": "在留カードと学生証をご提示ください。",
      "url": "/media/57456774df2c3cb36971b4da07a38534cae17af2dc66d37a9a077fc865b98af7"
    },
    {
      "label": "response こちらです。",
      "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.documents.response.mp3",
      "sha256": "7c99bac01793009e938bed5d63093144da36ec511003523fab2c190a39959549",
      "transcript_verified": "こちらです。",
      "url": "/media/7c99bac01793009e938bed5d63093144da36ec511003523fab2c190a39959549"
    }
  ],
  "batch": "scenes-jp-student-01",
  "candidate_revision": {
    "independent_review_sha256": "f8946ccdb7c44c0401d9712473f50f5590472e385940287abfeb0c3c7ca16b4d",
    "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/candidates.json",
    "sha256": "b3809b950fe45f43fed2c7138de865b0b30c4e4273dd10e618d369a2c1737cf4",
    "source_version_sha256": "60bcf9ae7ce0d862bc984a45922ec814a8b8f5bfdc766ea570e0c4beef3b7d98"
  },
  "context": {
    "en": "You are at a bank counter. The teller begins speaking.",
    "zh-Hans": "你在银行柜台，工作人员开始说话。",
    "zh-Hant": "你在銀行窗口，行員開始說話。"
  },
  "disabled": false,
  "id": "bank-account-opening.documents",
  "images": [
    {
      "alt": "你在銀行窗口，行員開始說話。",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.documents.before.zh-Hant.svg",
      "sha256": "f6f56282c6135c8d473f7e53d538b2d79ff23710670407bf3b96605555fe88d7",
      "url": "/media/f6f56282c6135c8d473f7e53d538b2d79ff23710670407bf3b96605555fe88d7"
    },
    {
      "alt": "你帶著自己的在留卡和學生證。",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.documents.after.zh-Hant.svg",
      "sha256": "88eb113308d168927773aa294f5ff5781c4a7e8619b2ad230f0a3bc05c3c88ed",
      "url": "/media/88eb113308d168927773aa294f5ff5781c4a7e8619b2ad230f0a3bc05c3c88ed"
    },
    {
      "alt": "你在银行柜台，工作人员开始说话。",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.documents.before.zh-Hans.svg",
      "sha256": "4b06c8c2a3deee7c9813f28b1e1f50cf7242b570f1dcbdf6464dad67ea295244",
      "url": "/media/4b06c8c2a3deee7c9813f28b1e1f50cf7242b570f1dcbdf6464dad67ea295244"
    },
    {
      "alt": "你带着自己的在留卡和学生证。",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.documents.after.zh-Hans.svg",
      "sha256": "9926a3197a474b6f359f1ceeff2587eaa8119b3e49b4ce6a19e89d8213b34533",
      "url": "/media/9926a3197a474b6f359f1ceeff2587eaa8119b3e49b4ce6a19e89d8213b34533"
    },
    {
      "alt": "You are at a bank counter. The teller begins speaking.",
      "label": "題前 en",
      "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.documents.before.en.svg",
      "sha256": "7cb1b1160e89075ef468a6bb778897734f3ad95f5f2b3952e23f1fb2a0f33606",
      "url": "/media/7cb1b1160e89075ef468a6bb778897734f3ad95f5f2b3952e23f1fb2a0f33606"
    },
    {
      "alt": "You have your residence card and student ID with you.",
      "label": "答後 en",
      "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.documents.after.en.svg",
      "sha256": "31e1b52dae2e7289e0b83e8e7d08d61d85b983823818c979ce93b05edc503bfe",
      "url": "/media/31e1b52dae2e7289e0b83e8e7d08d61d85b983823818c979ce93b05edc503bfe"
    }
  ],
  "pronunciation_note": "使用者已複聽同意本題指定讀音候選；僅適用對應音檔，題目、畫面與其他素材須各自審查。快速版已含音床，勿重疊。",
  "review_text": {
    "三種問法": [
      "在留カードと学生証を見せてください。",
      "在留カードと学生証をお願いします。",
      "在留カードと学生証をご提示ください。"
    ],
    "原題資料": {
      "三種問法": "在留カードと学生証を見せてください。／在留カードと学生証をお願いします。／在留カードと学生証をご提示ください。",
      "回應": "こちらです。並遞上兩證件",
      "解說": "出示在留卡與學生證。／出示在留卡与学生证。／Show both your residence card and student ID.",
      "選項": [
        "要在留卡和學生證 / 只要護照 / 要房租收據",
        "要在留卡和学生证 / 只要护照 / 要房租收据",
        "Request residence card and student ID / Request only a passport / Request a rent receipt"
      ]
    },
    "答後個案與回應": {
      "en": {
        "action": "Present both documents.",
        "after_example": "You have your residence card and student ID with you.",
        "before": "You are at a bank counter. The teller begins speaking.",
        "correct_feedback": "Show both your residence card and student ID.",
        "original_context": "You have your residence card and student ID with you.",
        "response": "こちらです。"
      },
      "zh-Hans": {
        "action": "出示两张证件。",
        "after_example": "你带着自己的在留卡和学生证。",
        "before": "你在银行柜台，工作人员开始说话。",
        "correct_feedback": "出示在留卡与学生证。",
        "original_context": "你带着自己的在留卡和学生证。",
        "response": "こちらです。"
      },
      "zh-Hant": {
        "action": "出示兩張證件。",
        "after_example": "你帶著自己的在留卡和學生證。",
        "before": "你在銀行窗口，行員開始說話。",
        "correct_feedback": "出示在留卡與學生證。",
        "original_context": "你帶著自己的在留卡和學生證。",
        "response": "こちらです。"
      }
    },
    "解說": {
      "en": "Show both your residence card and student ID.",
      "zh-Hans": "出示在留卡与学生证。",
      "zh-Hant": "出示在留卡與學生證。"
    },
    "選項": [
      "要在留卡和學生證 / 只要護照 / 要房租收據",
      "要在留卡和学生证 / 只要护照 / 要房租收据",
      "Request residence card and student ID / Request only a passport / Request a rent receipt"
    ]
  },
  "source_path": "scenes-jp-student-01/learner-state-v5.json",
  "source_sha256": "06c075d35239ab82b3518a2ee8256e7e51894cdf7c4d52e46f50dd396203f417",
  "version_sha256": "2c6bd17d8bbf886cc2db03c4075eec8eee29009c78246edc6a458b55b1f0038b"
}
```
## bank-account-opening.seal-signature-guidance

```json
{
  "audio": [
    {
      "label": "p1 印鑑をお持ちください。サインについては確認いたします。",
      "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.seal-signature-guidance.p1.mp3",
      "sha256": "07e88b2038c7ca56e992882a38487db87a5d5aa5a40640dd89ca4316ccfdae02",
      "transcript_verified": "印鑑をお持ちください。サインについては確認いたします。",
      "url": "/media/07e88b2038c7ca56e992882a38487db87a5d5aa5a40640dd89ca4316ccfdae02"
    },
    {
      "label": "p2 印鑑をご用意ください。サインが使えるかは確認します。",
      "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.seal-signature-guidance.p2.mp3",
      "sha256": "eea73eeaa65ac3c8dcf686375af7c09cf92553e815954f3990e1a434042acabf",
      "transcript_verified": "印鑑をご用意ください。サインが使えるかは確認します。",
      "url": "/media/eea73eeaa65ac3c8dcf686375af7c09cf92553e815954f3990e1a434042acabf"
    },
    {
      "label": "p3 印鑑をお願いします。署名を使えるかどうかは確認いたします。",
      "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.seal-signature-guidance.p3.mp3",
      "sha256": "1582a9a60fb31f138e674be762482302ffb0810bf866f1d5ed1db5fd71c2650f",
      "transcript_verified": "印鑑をお願いします。署名を使えるかどうかは確認いたします。",
      "url": "/media/1582a9a60fb31f138e674be762482302ffb0810bf866f1d5ed1db5fd71c2650f"
    },
    {
      "label": "response はい、印鑑を持っています。",
      "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.seal-signature-guidance.response.mp3",
      "sha256": "7bf8d9492bf19b1748019228855d63da86d7fb19917c046e0447587f1edea8dd",
      "transcript_verified": "はい、印鑑を持っています。",
      "url": "/media/7bf8d9492bf19b1748019228855d63da86d7fb19917c046e0447587f1edea8dd"
    }
  ],
  "batch": "scenes-jp-student-01",
  "context": {
    "en": {
      "before": "You have a seal and have asked the teller whether a signature can be used.",
      "correct_feedback": "Bring a seal; whether a signature can be used will be checked. This does not mean it has been accepted or refused.",
      "correct_feedback_after_incorrect": "Bring a seal; whether a signature can be used will be checked. This does not mean it has been accepted or refused.",
      "incorrect_prefix": "Not quite.",
      "prompt": "Listen and select the meaning."
    },
    "zh-Hans": {
      "before": "你带着印章，先向柜台询问过签名是否可用。",
      "correct_feedback": "请准备印章，签名是否可用另行确认；不代表已接受或拒绝签名。",
      "correct_feedback_after_incorrect": "请准备印章，签名是否可用另行确认；不代表已接受或拒绝签名。",
      "incorrect_prefix": "这次未答对。",
      "prompt": "听对方的话，选出意思。"
    },
    "zh-Hant": {
      "before": "你帶著印章，先向窗口詢問過簽名是否可用。",
      "correct_feedback": "請備印章，簽名可否另行確認；不代表已接受或拒絕簽名。",
      "correct_feedback_after_incorrect": "請備印章，簽名可否另行確認；不代表已接受或拒絕簽名。",
      "incorrect_prefix": "這次未答對。",
      "prompt": "聽對方的話，選出意思。"
    }
  },
  "disabled": false,
  "id": "bank-account-opening.seal-signature-guidance",
  "images": [
    {
      "label": "題前場景示意",
      "path": "scenes-jp-student-01/media-v1/visuals/bank-account-opening.svg",
      "sha256": "bef39af186f74141c407cf5068bd0cfa7a9bb31b3ec61716793763b8b41deb15",
      "url": "/media/bef39af186f74141c407cf5068bd0cfa7a9bb31b3ec61716793763b8b41deb15"
    },
    {
      "label": "答後 zh-Hant",
      "path": "scenes-jp-student-01/visual-handoff-v2/after/bank-account-opening.seal-signature-guidance.zh-Hant.svg",
      "sha256": "492eeb6b179ffe3a5aef58fbdba22ae4a7ca5ce183694eb3dfef4eb73b126e49",
      "url": "/media/492eeb6b179ffe3a5aef58fbdba22ae4a7ca5ce183694eb3dfef4eb73b126e49"
    },
    {
      "label": "答後 zh-Hans",
      "path": "scenes-jp-student-01/visual-handoff-v2/after/bank-account-opening.seal-signature-guidance.zh-Hans.svg",
      "sha256": "50195870f03fcccc1d2f0f0368c720e13effd9c0c69248cec05153b65e6e9144",
      "url": "/media/50195870f03fcccc1d2f0f0368c720e13effd9c0c69248cec05153b65e6e9144"
    },
    {
      "label": "答後 en",
      "path": "scenes-jp-student-01/visual-handoff-v2/after/bank-account-opening.seal-signature-guidance.en.svg",
      "sha256": "6063560c7c27cf6412e75c65fb6424605d250ce2b78f7ce788ac75ba1543fe5b",
      "url": "/media/6063560c7c27cf6412e75c65fb6424605d250ce2b78f7ce788ac75ba1543fe5b"
    }
  ],
  "review_text": {
    "三種問法": "印鑑をお持ちください。サインについては確認いたします。／印鑑をご用意ください。サインが使えるかは確認します。／印鑑をお願いします。署名を使えるかどうかは確認いたします。",
    "回應": "はい、印鑑を持っています。",
    "解說": "請備印章，簽名可否另行確認；不代表已接受或拒絕簽名。／请准备印章，签名是否可用另行确认；不代表已接受或拒绝签名。／Bring a seal; whether a signature can be used will be checked. This does not mean it has been accepted or refused.",
    "選項": [
      "請備印章，簽名可否待確認 / 請備印章，簽名已被拒絕 / 只要簽名，不需印章",
      "请准备印章，签名是否可用待确认 / 请准备印章，签名已被拒绝 / 只需签名，不需印章",
      "Bring a seal; signature use will be checked / Bring a seal; signature use has been refused / Only a signature is needed; no seal is required"
    ]
  },
  "source_path": "scenes-jp-student-01/learner-state-v5.json",
  "source_sha256": "06c075d35239ab82b3518a2ee8256e7e51894cdf7c4d52e46f50dd396203f417",
  "version_sha256": "b4bcc16255e23ad49da60578f30ffadd7ba03bbe3f366005e5c7d5e3a0fe87bc"
}
```
## bank-account-opening.address

```json
{
  "audio": [
    {
      "label": "p1 こちらに住所と電話番号をご記入ください。",
      "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.address.p1.mp3",
      "sha256": "131780b048c74e41e4924eab4198531332c2834d0b0ffb9a3b7a9261c62d010d",
      "transcript_verified": "こちらに住所と電話番号をご記入ください。",
      "url": "/media/131780b048c74e41e4924eab4198531332c2834d0b0ffb9a3b7a9261c62d010d"
    },
    {
      "label": "p2 ご住所と電話番号をここに書いてください。",
      "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.address.p2.mp3",
      "sha256": "31abaeddfab7b357119abb707b34bb862ff2682ae636b991016f08a40fbcdc88",
      "transcript_verified": "ご住所と電話番号をここに書いてください。",
      "url": "/media/31abaeddfab7b357119abb707b34bb862ff2682ae636b991016f08a40fbcdc88"
    },
    {
      "label": "p3 住所と電話番号をこちらにご記入ください。",
      "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.address.p3.mp3",
      "sha256": "1be47b11df7b4e40a2eee8ea3064df3e6805b1a5d8877212d120de9b114c19e0",
      "transcript_verified": "住所と電話番号をこちらにご記入ください。",
      "url": "/media/1be47b11df7b4e40a2eee8ea3064df3e6805b1a5d8877212d120de9b114c19e0"
    }
  ],
  "batch": "scenes-jp-student-01",
  "candidate_revision": {
    "independent_review_sha256": "914631eb9c501a7b379e6f8b243984b48b8d1063c0f968aa6b89ae444b42482e",
    "path": "scenes-three-audiences/jp-form-clock-referents-2026-12-03/candidates.json",
    "sha256": "e8e5d3868e29f86c71d8bd117d3d59fc40f4ff3a6bc06b446e97feece248793a",
    "source_version_sha256": "5c7bd62ef9631cb00cfd30630e7b1579fef49427add0984b0f5b7ede653ec20b"
  },
  "context": {
    "en": "A fictional form and pen are in front of you.",
    "zh-Hans": "面前有虚构表单与笔。",
    "zh-Hant": "面前有虛構表單與筆。"
  },
  "disabled": false,
  "id": "bank-account-opening.address",
  "images": [
    {
      "alt": "虛構空白表單與筆；沒有顯示個人資料或表單欄位名稱。",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/jp-form-clock-referents-2026-12-03/bank-account-opening.address.before.zh-Hant.svg",
      "sha256": "230b268d42abf0df656191a3bbe5149f168a60fa12413a4d63aae21db796a49d",
      "url": "/media/230b268d42abf0df656191a3bbe5149f168a60fa12413a4d63aae21db796a49d"
    },
    {
      "alt": "虛構空白表單與筆；沒有顯示個人資料或表單欄位名稱。",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/jp-form-clock-referents-2026-12-03/bank-account-opening.address.after.zh-Hant.svg",
      "sha256": "a2a9f3eb848cfb54da73269e83547adc82a9280dcc4222820ce036437b4d65b0",
      "url": "/media/a2a9f3eb848cfb54da73269e83547adc82a9280dcc4222820ce036437b4d65b0"
    },
    {
      "alt": "虚构空白表单与笔；没有显示个人资料或表单字段名称。",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/jp-form-clock-referents-2026-12-03/bank-account-opening.address.before.zh-Hans.svg",
      "sha256": "1930b84357c74b4a00aa2b4fb256aca75e2fef1ac6b81b5866017a17d5133760",
      "url": "/media/1930b84357c74b4a00aa2b4fb256aca75e2fef1ac6b81b5866017a17d5133760"
    },
    {
      "alt": "虚构空白表单与笔；没有显示个人资料或表单字段名称。",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/jp-form-clock-referents-2026-12-03/bank-account-opening.address.after.zh-Hans.svg",
      "sha256": "107e38284273fcf7039f4b0db622d913c3ff0a1b4d8839626d141c8c4b776762",
      "url": "/media/107e38284273fcf7039f4b0db622d913c3ff0a1b4d8839626d141c8c4b776762"
    },
    {
      "alt": "A fictional blank form and pen, with no personal data or field labels.",
      "label": "題前 en",
      "path": "scenes-three-audiences/jp-form-clock-referents-2026-12-03/bank-account-opening.address.before.en.svg",
      "sha256": "26dfd31a2555b1d12a568ab38e647840b60d90f3fa596319b003bd41c9bf3dc3",
      "url": "/media/26dfd31a2555b1d12a568ab38e647840b60d90f3fa596319b003bd41c9bf3dc3"
    },
    {
      "alt": "A fictional blank form and pen, with no personal data or field labels.",
      "label": "答後 en",
      "path": "scenes-three-audiences/jp-form-clock-referents-2026-12-03/bank-account-opening.address.after.en.svg",
      "sha256": "6217fe5786eacb61290449534b408f1cda01f5bcdc5e9960cf06c5a4c5e0c227",
      "url": "/media/6217fe5786eacb61290449534b408f1cda01f5bcdc5e9960cf06c5a4c5e0c227"
    }
  ],
  "review_text": {
    "三種問法": [
      "こちらに住所と電話番号をご記入ください。",
      "ご住所と電話番号をここに書いてください。",
      "住所と電話番号をこちらにご記入ください。"
    ],
    "原題資料": {
      "三種問法": "こちらに住所と電話番号をご記入ください。／ご住所と電話番号をここに書いてください。／住所と電話番号をこちらにご記入ください。",
      "回應": "在虛構表單填住址及電話",
      "解說": "填住址與電話。／填写地址和电话。／Write the address and phone number.",
      "選項": [
        "填住址及電話 / 填學校名稱 / 填護照號碼",
        "填地址及电话 / 填学校名称 / 填护照号码",
        "Write address and phone number / Write school name / Write passport number"
      ]
    },
    "答後個案與回應": {
      "en": {
        "action": "Demonstrate writing an address and phone number with fictional information; do not enter real personal data.",
        "after_example": "A fictional form and pen are in front of you.",
        "before": "A fictional form and pen are in front of you.",
        "correct_feedback": "Write the address and phone number.",
        "original_context": "A fictional form and pen are in front of you.",
        "response": "",
        "response_translation": ""
      },
      "zh-Hans": {
        "action": "以虚构资料示意填写地址和电话，不输入真实个人信息。",
        "after_example": "面前有虚构表单与笔。",
        "before": "面前有虚构表单与笔。",
        "correct_feedback": "填写地址和电话。",
        "original_context": "面前有虚构表格和笔。",
        "response": "",
        "response_translation": ""
      },
      "zh-Hant": {
        "action": "以虛構資料示意填寫住址及電話，不輸入真實個資。",
        "after_example": "面前有虛構表單與筆。",
        "before": "面前有虛構表單與筆。",
        "correct_feedback": "填住址與電話。",
        "original_context": "面前有虛構表單與筆。",
        "response": "",
        "response_translation": ""
      }
    },
    "解說": {
      "en": "Write the address and phone number.",
      "zh-Hans": "填写地址和电话。",
      "zh-Hant": "填住址與電話。"
    },
    "選項": [
      "填住址及電話 / 填學校名稱 / 填護照號碼",
      "填地址及电话 / 填学校名称 / 填护照号码",
      "Write address and phone number / Write school name / Write passport number"
    ]
  },
  "source_path": "scenes-jp-student-01/learner-state-v5.json",
  "source_sha256": "06c075d35239ab82b3518a2ee8256e7e51894cdf7c4d52e46f50dd396203f417",
  "version_sha256": "9e4a7586ed1b7be71065d9fca3706aac04116e81cdec103e7e6712c6d1ee7287"
}
```
## bank-account-opening.purpose

```json
{
  "audio": [
    {
      "label": "p1 口座は何にお使いになりますか。",
      "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.purpose.p1.mp3",
      "sha256": "6adcb371466532142a7f01a2495986a45896a91e2b4a6c84f2dab93d0e4cc1db",
      "transcript_verified": "口座は何にお使いになりますか。",
      "url": "/media/6adcb371466532142a7f01a2495986a45896a91e2b4a6c84f2dab93d0e4cc1db"
    },
    {
      "label": "p2 口座を開く目的を教えてください。",
      "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.purpose.p2.mp3",
      "sha256": "088f244542a8db96ff0e4b17d594864d446b92d8defbbf7abe8adbee81723ce7",
      "transcript_verified": "口座を開く目的を教えてください。",
      "url": "/media/088f244542a8db96ff0e4b17d594864d446b92d8defbbf7abe8adbee81723ce7"
    },
    {
      "label": "p3 この口座のご利用目的は何ですか。",
      "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.purpose.p3.mp3",
      "sha256": "c71b33782f6dc8c6da559e5874b8d8a5e8123da138655d68675d8a8decc13a52",
      "transcript_verified": "この口座のご利用目的は何ですか。",
      "url": "/media/c71b33782f6dc8c6da559e5874b8d8a5e8123da138655d68675d8a8decc13a52"
    },
    {
      "label": "response 生活費のためです。",
      "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.purpose.response.mp3",
      "sha256": "a4eda47078783fbc09fbea8515a80bfd1ba4d1215b94da605b0f7ff492a697dc",
      "transcript_verified": "生活費のためです。",
      "url": "/media/a4eda47078783fbc09fbea8515a80bfd1ba4d1215b94da605b0f7ff492a697dc"
    }
  ],
  "batch": "scenes-jp-student-01",
  "candidate_revision": {
    "independent_review_sha256": "f8946ccdb7c44c0401d9712473f50f5590472e385940287abfeb0c3c7ca16b4d",
    "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/candidates.json",
    "sha256": "b3809b950fe45f43fed2c7138de865b0b30c4e4273dd10e618d369a2c1737cf4",
    "source_version_sha256": "011c59fd126e07b028dbe462a42a0b6e458da4126246a7c76a1c7dcb6e7c357e"
  },
  "context": {
    "en": "You are at a bank counter. The teller begins speaking.",
    "zh-Hans": "你在银行柜台，工作人员开始说话。",
    "zh-Hant": "你在銀行窗口，行員開始說話。"
  },
  "disabled": false,
  "id": "bank-account-opening.purpose",
  "images": [
    {
      "alt": "你在銀行窗口，行員開始說話。",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.purpose.before.zh-Hant.svg",
      "sha256": "f6f56282c6135c8d473f7e53d538b2d79ff23710670407bf3b96605555fe88d7",
      "url": "/media/f6f56282c6135c8d473f7e53d538b2d79ff23710670407bf3b96605555fe88d7"
    },
    {
      "alt": "這個帳戶預定用於生活費。",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.purpose.after.zh-Hant.svg",
      "sha256": "56287bb00397d7ae8dd3490a6c5bcb7682fa3f45eb6cbece0d3ea4a644c9818c",
      "url": "/media/56287bb00397d7ae8dd3490a6c5bcb7682fa3f45eb6cbece0d3ea4a644c9818c"
    },
    {
      "alt": "你在银行柜台，工作人员开始说话。",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.purpose.before.zh-Hans.svg",
      "sha256": "4b06c8c2a3deee7c9813f28b1e1f50cf7242b570f1dcbdf6464dad67ea295244",
      "url": "/media/4b06c8c2a3deee7c9813f28b1e1f50cf7242b570f1dcbdf6464dad67ea295244"
    },
    {
      "alt": "这个账户预备用于生活费。",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.purpose.after.zh-Hans.svg",
      "sha256": "6226ac9fda41fc3d2592490907f6d7726e1a473f182f1aed730288619e3ca859",
      "url": "/media/6226ac9fda41fc3d2592490907f6d7726e1a473f182f1aed730288619e3ca859"
    },
    {
      "alt": "You are at a bank counter. The teller begins speaking.",
      "label": "題前 en",
      "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.purpose.before.en.svg",
      "sha256": "7cb1b1160e89075ef468a6bb778897734f3ad95f5f2b3952e23f1fb2a0f33606",
      "url": "/media/7cb1b1160e89075ef468a6bb778897734f3ad95f5f2b3952e23f1fb2a0f33606"
    },
    {
      "alt": "The account is intended for living expenses.",
      "label": "答後 en",
      "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.purpose.after.en.svg",
      "sha256": "531954930a5f21a889d3e44e1274872763d4f1942012ff0745f033dbd0f65747",
      "url": "/media/531954930a5f21a889d3e44e1274872763d4f1942012ff0745f033dbd0f65747"
    }
  ],
  "review_text": {
    "三種問法": [
      "口座は何にお使いになりますか。",
      "口座を開く目的を教えてください。",
      "この口座のご利用目的は何ですか。"
    ],
    "原題資料": {
      "三種問法": "口座は何にお使いになりますか。／口座を開く目的を教えてください。／この口座のご利用目的は何ですか。",
      "回應": "生活費のためです。",
      "解說": "說明生活費用途。／说明生活费用途。／Say the account is for living expenses.",
      "選項": [
        "問開戶用途 / 問房間格局 / 問下課時間",
        "问开户用途 / 问房间户型 / 问下课时间",
        "Ask the purpose of the account / Ask the room layout / Ask when class ends"
      ]
    },
    "答後個案與回應": {
      "en": {
        "action": "",
        "after_example": "The account is intended for living expenses.",
        "before": "You are at a bank counter. The teller begins speaking.",
        "correct_feedback": "Say the account is for living expenses.",
        "original_context": "The account is intended for living expenses.",
        "response": "生活費のためです。"
      },
      "zh-Hans": {
        "action": "",
        "after_example": "这个账户预备用于生活费。",
        "before": "你在银行柜台，工作人员开始说话。",
        "correct_feedback": "说明生活费用途。",
        "original_context": "这个账户预备用于生活费。",
        "response": "生活費のためです。"
      },
      "zh-Hant": {
        "action": "",
        "after_example": "這個帳戶預定用於生活費。",
        "before": "你在銀行窗口，行員開始說話。",
        "correct_feedback": "說明生活費用途。",
        "original_context": "這個帳戶預定用於生活費。",
        "response": "生活費のためです。"
      }
    },
    "解說": {
      "en": "Say the account is for living expenses.",
      "zh-Hans": "说明生活费用途。",
      "zh-Hant": "說明生活費用途。"
    },
    "選項": [
      "問開戶用途 / 問房間格局 / 問下課時間",
      "问开户用途 / 问房间户型 / 问下课时间",
      "Ask the purpose of the account / Ask the room layout / Ask when class ends"
    ]
  },
  "source_path": "scenes-jp-student-01/learner-state-v5.json",
  "source_sha256": "06c075d35239ab82b3518a2ee8256e7e51894cdf7c4d52e46f50dd396203f417",
  "version_sha256": "0094eb5ac08e4a8ad74b4574a5024456048b89a2fad4ca92dc90b06c83174902"
}
```
## bank-account-opening.card-delivery

```json
{
  "audio": [
    {
      "label": "p1 キャッシュカードはご住所に郵送します。",
      "path": "scenes-jp-student-01/source-followup-audio-v1/bank-account-opening.card-delivery.p1.mp3",
      "sha256": "55c830301c82fd60afe99d842175b9aeeb06256e77f6b913cddbddf7bfccb8e6",
      "transcript_verified": "キャッシュカードはご住所に郵送します。",
      "url": "/media/55c830301c82fd60afe99d842175b9aeeb06256e77f6b913cddbddf7bfccb8e6"
    },
    {
      "label": "p2 カードはご登録の住所へお送りします。",
      "path": "scenes-jp-student-01/source-followup-audio-v1/bank-account-opening.card-delivery.p2.mp3",
      "sha256": "e562b9258d0dbff06c5b1a8336bcdfe5a1e03c9754febeb2e1da5250f4be0864",
      "transcript_verified": "カードはご登録の住所へお送りします。",
      "url": "/media/e562b9258d0dbff06c5b1a8336bcdfe5a1e03c9754febeb2e1da5250f4be0864"
    },
    {
      "label": "p3-fast-mix キャッシュカードはご自宅にお届けします。",
      "path": "scenes-jp-student-01/source-followup-audio-v1/bank-account-opening.card-delivery.p3-fast-mix.mp3",
      "sha256": "bd5933bce8893447dfe090c1ef98dd88a03e22d13941b72c6ab892446a050a2a",
      "transcript_verified": "キャッシュカードはご自宅にお届けします。",
      "url": "/media/bd5933bce8893447dfe090c1ef98dd88a03e22d13941b72c6ab892446a050a2a"
    },
    {
      "label": "response わかりました。",
      "path": "scenes-jp-student-01/source-followup-audio-v1/bank-account-opening.card-delivery.response.mp3",
      "sha256": "d5e1f7f81ff08b2c665c640ff5f7bd1601b0b96a823ce44410afbfe3e6240196",
      "transcript_verified": "わかりました。",
      "url": "/media/d5e1f7f81ff08b2c665c640ff5f7bd1601b0b96a823ce44410afbfe3e6240196"
    }
  ],
  "batch": "scenes-jp-student-01",
  "context": {
    "en": {
      "before": "Your current home address matches your registered address.",
      "correct_feedback": "In this example, the card will be mailed to the registered address; check with your bank for actual arrangements.",
      "correct_feedback_after_incorrect": "In this example, the card will be mailed to the registered address; check with your bank for actual arrangements.",
      "incorrect_prefix": "Not quite.",
      "prompt": "Listen and select the meaning."
    },
    "zh-Hans": {
      "before": "你的现居地址与银行登记地址相同。",
      "correct_feedback": "本例卡片会寄到登记地址；实际以银行通知为准。",
      "correct_feedback_after_incorrect": "本例卡片会寄到登记地址；实际以银行通知为准。",
      "incorrect_prefix": "这次未答对。",
      "prompt": "听对方的话，选出意思。"
    },
    "zh-Hant": {
      "before": "你的現居住址與銀行登記住址相同。",
      "correct_feedback": "本例卡片會寄到登記住址；實際以銀行通知為準。",
      "correct_feedback_after_incorrect": "本例卡片會寄到登記住址；實際以銀行通知為準。",
      "incorrect_prefix": "這次未答對。",
      "prompt": "聽對方的話，選出意思。"
    }
  },
  "disabled": false,
  "id": "bank-account-opening.card-delivery",
  "images": [
    {
      "label": "before zh-Hant",
      "path": "scenes-jp-student-01/source-followup-visual-v2/bank-account-opening.card-delivery.zh-Hant.before.svg",
      "sha256": "b8c5b02dc5d207b7df04d2743a440d75cafa6325c50ba9452bf753f5701faa9d",
      "url": "/media/b8c5b02dc5d207b7df04d2743a440d75cafa6325c50ba9452bf753f5701faa9d"
    },
    {
      "label": "after zh-Hant",
      "path": "scenes-jp-student-01/source-followup-visual-v2/bank-account-opening.card-delivery.zh-Hant.after.svg",
      "sha256": "a34d382c0c20e0d717626fbff08ef315c3a511260ca14f766b76e9bc7ab140d9",
      "url": "/media/a34d382c0c20e0d717626fbff08ef315c3a511260ca14f766b76e9bc7ab140d9"
    },
    {
      "label": "before zh-Hans",
      "path": "scenes-jp-student-01/source-followup-visual-v2/bank-account-opening.card-delivery.zh-Hans.before.svg",
      "sha256": "767e2b928c777d655e958001bf494bffb06ac4ee2f2392b6829970c0800ea6c0",
      "url": "/media/767e2b928c777d655e958001bf494bffb06ac4ee2f2392b6829970c0800ea6c0"
    },
    {
      "label": "after zh-Hans",
      "path": "scenes-jp-student-01/source-followup-visual-v2/bank-account-opening.card-delivery.zh-Hans.after.svg",
      "sha256": "75e3532680b397f0a5485225146ef618dec8b81ff534197057b42a817670fe41",
      "url": "/media/75e3532680b397f0a5485225146ef618dec8b81ff534197057b42a817670fe41"
    },
    {
      "label": "before en",
      "path": "scenes-jp-student-01/source-followup-visual-v2/bank-account-opening.card-delivery.en.before.svg",
      "sha256": "1dc34dce34558c6af9c793c84fff3de85072a5c74bb2e91ee5937acb4e2a82d5",
      "url": "/media/1dc34dce34558c6af9c793c84fff3de85072a5c74bb2e91ee5937acb4e2a82d5"
    },
    {
      "label": "after en",
      "path": "scenes-jp-student-01/source-followup-visual-v2/bank-account-opening.card-delivery.en.after.svg",
      "sha256": "1f6d4e7352883aa508fa7401ad82e5ed37a28124c5b561a1187a610f71693d3e",
      "url": "/media/1f6d4e7352883aa508fa7401ad82e5ed37a28124c5b561a1187a610f71693d3e"
    }
  ],
  "review_text": {
    "三種問法": "キャッシュカードはご住所に郵送します。／カードはご登録の住所へお送りします。／キャッシュカードはご自宅にお届けします。",
    "回應": "わかりました。",
    "解說": "本例卡片會寄到登記住址；實際以銀行通知為準。／本例卡片会寄到登记地址；实际以银行通知为准。／In this example, the card will be mailed to the registered address; check with your bank for actual arrangements.",
    "選項": [
      "卡寄至登記住址 / 當場領卡 / 卡寄至學校",
      "卡寄至登记地址 / 当场领卡 / 卡寄至学校",
      "Card will be mailed to the registered address / Collect it immediately / Card will be mailed to school"
    ]
  },
  "source_override": "scenes-jp-student-01/learner-state-v6.json",
  "source_override_sha256": "c45ae26bc9cfe6616c53e01552b54b77ad0771cc71af636d78075268fecca1b3",
  "source_path": "scenes-jp-student-01/learner-state-v6.json",
  "source_sha256": "c45ae26bc9cfe6616c53e01552b54b77ad0771cc71af636d78075268fecca1b3",
  "version_sha256": "44bb077bc2ca2c54087c3ebea3355b648ac4e44b17fa05ed8ad66ecff41e4251",
  "warning": "限定銀行案例；內容與音訊待審，正式 App 與音訊使用權尚未驗證。"
}
```

## 日本實景：同版題級使用者收件

下列依原始使用者匯出、固定來源頁 data 與 manifest 對齊題目 ID、版本及 source_version，逐筆保留原文字、媒體引用及資產 SHA；收件 SHA `d759898e308be41baaa252de76a6791063d60acc6cb76dd400c6d004c0742083`。此為當時題級可採用，不推定每種語言或音段逐一審查、已複製圖片、UI 或正式整合。答後材料不得提前顯示；如上方另有較新已採用版本，以較新具體決定為準，不能用此歷史實景覆蓋。各場後續候選／決定仍需逐一核對。

```json
[
  {
    "decision": {
      "review_file": "tuji-jp-bank-realistic-v3-review.json",
      "review_sha256": "7a630ebc6ccd0a54bd7624fbfd1422c7fd338280c1cf7c5f249825d73781305a",
      "manifest": "docs/content/scenes-three-audiences/jp-bank-realistic-v3-2026-12-04/manifest.json",
      "manifest_sha256": "0ea259353b611c31d3efed70310ff48597f8693122863a82d4c01d22f87bf26f",
      "question_id": "bank-account-opening.service",
      "version_sha256": "031f85a41f6b99f3329c766378cd2f0f9252db7c540dd1df42058f7b7ee798fc",
      "source_version": "76c45b274a5c3dc63eb839ded8ca48f20e3bd1cb591819d6afdc2acc1dec4bcd",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "bank-account-opening.service",
      "batch": "scenes-jp-student-01",
      "context": {
        "en": {
          "before": "You are at a bank counter. The teller begins speaking.",
          "correct_feedback": "Ask to open an account.",
          "correct_feedback_after_incorrect": "Ask to open an account.",
          "incorrect_prefix": "Not quite.",
          "prompt": "Listen and select the meaning."
        },
        "zh-Hans": {
          "before": "你在银行柜台，工作人员开始说话。",
          "correct_feedback": "办理开户。",
          "correct_feedback_after_incorrect": "办理开户。",
          "incorrect_prefix": "这次未答对。",
          "prompt": "听对方的话，选出意思。"
        },
        "zh-Hant": {
          "before": "你在銀行窗口，行員開始說話。",
          "correct_feedback": "辦理開戶。",
          "correct_feedback_after_incorrect": "辦理開戶。",
          "incorrect_prefix": "這次未答對。",
          "prompt": "聽對方的話，選出意思。"
        }
      },
      "audio": [
        {
          "label": "p1 本日はどのようなお手続きですか。",
          "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.service.p1.mp3",
          "sha256": "dd117adf7557a0ee1c19dc96325d145398a160d058a57796c348e44844f43a18",
          "transcript_verified": "本日はどのようなお手続きですか。",
          "url": "/media/dd117adf7557a0ee1c19dc96325d145398a160d058a57796c348e44844f43a18"
        },
        {
          "label": "p2 今日はどんなお手続きでしょうか。",
          "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.service.p2.mp3",
          "sha256": "ae352772c879d6cca0d4b1d328c5211d6b8ff8bc61a3322e0c8b97752bbf4561",
          "transcript_verified": "今日はどんなお手続きでしょうか。",
          "url": "/media/ae352772c879d6cca0d4b1d328c5211d6b8ff8bc61a3322e0c8b97752bbf4561"
        },
        {
          "label": "p3 本日のお手続きをお伺いできますか。",
          "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.service.p3.mp3",
          "sha256": "87378fc8fc434b689b522e1de85e6bb6971f170655a0462fa5b490da70a2393d",
          "transcript_verified": "本日のお手続きをお伺いできますか。",
          "url": "/media/87378fc8fc434b689b522e1de85e6bb6971f170655a0462fa5b490da70a2393d"
        },
        {
          "label": "response 口座を開きたいです。",
          "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.service.response.mp3",
          "sha256": "61ec5b84ee47e3d9d3b4511eb8ea1086f8b5c30d72a43df7c99d1ffb178dd68f",
          "transcript_verified": "口座を開きたいです。",
          "url": "/media/61ec5b84ee47e3d9d3b4511eb8ea1086f8b5c30d72a43df7c99d1ffb178dd68f"
        }
      ],
      "review_text": {
        "三種問法": "本日はどのようなお手続きですか。／今日はどんなお手続きでしょうか。／本日のお手続きをお伺いできますか。",
        "回應": "口座を開きたいです。",
        "答後示範情境（三語）": {
          "en": "In this example, you want to open an account for living expenses.",
          "zh-Hans": "在这个例子中，你想开一个生活费账户。",
          "zh-Hant": "在這個例子中，你想開一個生活費帳戶。"
        },
        "解說": "辦理開戶。／办理开户。／Ask to open an account.",
        "選項": [
          "詢問要辦什麼 / 詢問住哪裡 / 詢問幾點離開",
          "询问要办什么 / 询问住在哪里 / 询问几点离开",
          "Ask what you want to do / Ask where you live / Ask when you leave"
        ]
      },
      "warning": "題前改為中性情境，答後呈現個案示範；此新版須重新審稿。原音保留；畫面不代表正式 App 時序。",
      "source_version": "76c45b274a5c3dc63eb839ded8ca48f20e3bd1cb591819d6afdc2acc1dec4bcd",
      "version_sha256": "031f85a41f6b99f3329c766378cd2f0f9252db7c540dd1df42058f7b7ee798fc"
    },
    "data_sha256": "68d5f57e8c83114915d3dc05ef7adc7b419ad09e320145d6a1d802a5778ef0b0",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "bfc974d22d51105498edc1d360e1a72925b5d1eca0537103eccca4f72873079d",
      "index.html": "7ea7f63b246ff2406e5a4458a63445b0dbeb874d4fbc21ca68b4c93865b3561b",
      "app.js": "f80955f5f3de06dbef71875bb7f76b0a47ce6c2b44276e098ea399eb979b790f",
      "data.json": "68d5f57e8c83114915d3dc05ef7adc7b419ad09e320145d6a1d802a5778ef0b0"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-bank-realistic-v3-review.json",
      "review_sha256": "7a630ebc6ccd0a54bd7624fbfd1422c7fd338280c1cf7c5f249825d73781305a",
      "manifest": "docs/content/scenes-three-audiences/jp-bank-realistic-v3-2026-12-04/manifest.json",
      "manifest_sha256": "0ea259353b611c31d3efed70310ff48597f8693122863a82d4c01d22f87bf26f",
      "question_id": "bank-account-opening.documents",
      "version_sha256": "b50413d8155eca5ba28c073befd27b8a68f7a49bf93429c7ed367895d3168c19",
      "source_version": "2c6bd17d8bbf886cc2db03c4075eec8eee29009c78246edc6a458b55b1f0038b",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "bank-account-opening.documents",
      "batch": "scenes-jp-student-01",
      "context": {
        "en": "You are at a bank counter. The teller begins speaking.",
        "zh-Hans": "你在银行柜台，工作人员开始说话。",
        "zh-Hant": "你在銀行窗口，行員開始說話。"
      },
      "audio": [
        {
          "label": "p1 在留カードと学生証を見せてください。",
          "path": "scenes-three-audiences/pronunciation-review-2026-12-02/audio/bank-account-opening.documents.p1.mp3",
          "sha256": "3f5f2fb04fd8f9905b7eff59cb87b9d5a83368bad17c7efd6797a4b56abdc84f",
          "transcript_verified": "在留カードと学生証を見せてください。",
          "url": "/media/3f5f2fb04fd8f9905b7eff59cb87b9d5a83368bad17c7efd6797a4b56abdc84f"
        },
        {
          "label": "p2 在留カードと学生証をお願いします。",
          "path": "scenes-three-audiences/pronunciation-review-2026-12-02/audio/bank-account-opening.documents.p2.mp3",
          "sha256": "392e750d6ac978c74326f87625d01b2aa8ff883a161003eb4f376ee9ebdf98f7",
          "transcript_verified": "在留カードと学生証をお願いします。",
          "url": "/media/392e750d6ac978c74326f87625d01b2aa8ff883a161003eb4f376ee9ebdf98f7"
        },
        {
          "label": "p3 在留カードと学生証をご提示ください。",
          "path": "scenes-three-audiences/pronunciation-review-2026-12-02/audio/bank-account-opening.documents.p3.mp3",
          "sha256": "57456774df2c3cb36971b4da07a38534cae17af2dc66d37a9a077fc865b98af7",
          "transcript_verified": "在留カードと学生証をご提示ください。",
          "url": "/media/57456774df2c3cb36971b4da07a38534cae17af2dc66d37a9a077fc865b98af7"
        },
        {
          "label": "response こちらです。",
          "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.documents.response.mp3",
          "sha256": "7c99bac01793009e938bed5d63093144da36ec511003523fab2c190a39959549",
          "transcript_verified": "こちらです。",
          "url": "/media/7c99bac01793009e938bed5d63093144da36ec511003523fab2c190a39959549"
        }
      ],
      "review_text": {
        "三種問法": [
          "在留カードと学生証を見せてください。",
          "在留カードと学生証をお願いします。",
          "在留カードと学生証をご提示ください。"
        ],
        "原題資料": {
          "三種問法": "在留カードと学生証を見せてください。／在留カードと学生証をお願いします。／在留カードと学生証をご提示ください。",
          "回應": "こちらです。並遞上兩證件",
          "解說": "出示在留卡與學生證。／出示在留卡与学生证。／Show both your residence card and student ID.",
          "選項": [
            "要在留卡和學生證 / 只要護照 / 要房租收據",
            "要在留卡和学生证 / 只要护照 / 要房租收据",
            "Request residence card and student ID / Request only a passport / Request a rent receipt"
          ]
        },
        "答後個案與回應": {
          "en": {
            "action": "Present both documents.",
            "after_example": "You have your residence card and student ID with you.",
            "before": "You are at a bank counter. The teller begins speaking.",
            "correct_feedback": "Show both your residence card and student ID.",
            "original_context": "You have your residence card and student ID with you.",
            "response": "こちらです。"
          },
          "zh-Hans": {
            "action": "出示两张证件。",
            "after_example": "你带着自己的在留卡和学生证。",
            "before": "你在银行柜台，工作人员开始说话。",
            "correct_feedback": "出示在留卡与学生证。",
            "original_context": "你带着自己的在留卡和学生证。",
            "response": "こちらです。"
          },
          "zh-Hant": {
            "action": "出示兩張證件。",
            "after_example": "你帶著自己的在留卡和學生證。",
            "before": "你在銀行窗口，行員開始說話。",
            "correct_feedback": "出示在留卡與學生證。",
            "original_context": "你帶著自己的在留卡和學生證。",
            "response": "こちらです。"
          }
        },
        "解說": {
          "en": "Show both your residence card and student ID.",
          "zh-Hans": "出示在留卡与学生证。",
          "zh-Hant": "出示在留卡與學生證。"
        },
        "選項": [
          "要在留卡和學生證 / 只要護照 / 要房租收據",
          "要在留卡和学生证 / 只要护照 / 要房租收据",
          "Request residence card and student ID / Request only a passport / Request a rent receipt"
        ]
      },
      "warning": null,
      "source_version": "2c6bd17d8bbf886cc2db03c4075eec8eee29009c78246edc6a458b55b1f0038b",
      "version_sha256": "b50413d8155eca5ba28c073befd27b8a68f7a49bf93429c7ed367895d3168c19"
    },
    "data_sha256": "68d5f57e8c83114915d3dc05ef7adc7b419ad09e320145d6a1d802a5778ef0b0",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "bfc974d22d51105498edc1d360e1a72925b5d1eca0537103eccca4f72873079d",
      "index.html": "7ea7f63b246ff2406e5a4458a63445b0dbeb874d4fbc21ca68b4c93865b3561b",
      "app.js": "f80955f5f3de06dbef71875bb7f76b0a47ce6c2b44276e098ea399eb979b790f",
      "data.json": "68d5f57e8c83114915d3dc05ef7adc7b419ad09e320145d6a1d802a5778ef0b0"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-bank-realistic-v3-review.json",
      "review_sha256": "7a630ebc6ccd0a54bd7624fbfd1422c7fd338280c1cf7c5f249825d73781305a",
      "manifest": "docs/content/scenes-three-audiences/jp-bank-realistic-v3-2026-12-04/manifest.json",
      "manifest_sha256": "0ea259353b611c31d3efed70310ff48597f8693122863a82d4c01d22f87bf26f",
      "question_id": "bank-account-opening.seal-signature-guidance",
      "version_sha256": "f4557e19f473039441092516a61fd2be7f67f27a86f0bf791eeda343bc395501",
      "source_version": "b4bcc16255e23ad49da60578f30ffadd7ba03bbe3f366005e5c7d5e3a0fe87bc",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "bank-account-opening.seal-signature-guidance",
      "batch": "scenes-jp-student-01",
      "context": {
        "en": {
          "before": "You have a seal and have asked the teller whether a signature can be used.",
          "correct_feedback": "Bring a seal; whether a signature can be used will be checked. This does not mean it has been accepted or refused.",
          "correct_feedback_after_incorrect": "Bring a seal; whether a signature can be used will be checked. This does not mean it has been accepted or refused.",
          "incorrect_prefix": "Not quite.",
          "prompt": "Listen and select the meaning."
        },
        "zh-Hans": {
          "before": "你带着印章，先向柜台询问过签名是否可用。",
          "correct_feedback": "请准备印章，签名是否可用另行确认；不代表已接受或拒绝签名。",
          "correct_feedback_after_incorrect": "请准备印章，签名是否可用另行确认；不代表已接受或拒绝签名。",
          "incorrect_prefix": "这次未答对。",
          "prompt": "听对方的话，选出意思。"
        },
        "zh-Hant": {
          "before": "你帶著印章，先向窗口詢問過簽名是否可用。",
          "correct_feedback": "請備印章，簽名可否另行確認；不代表已接受或拒絕簽名。",
          "correct_feedback_after_incorrect": "請備印章，簽名可否另行確認；不代表已接受或拒絕簽名。",
          "incorrect_prefix": "這次未答對。",
          "prompt": "聽對方的話，選出意思。"
        }
      },
      "audio": [
        {
          "label": "p1 印鑑をお持ちください。サインについては確認いたします。",
          "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.seal-signature-guidance.p1.mp3",
          "sha256": "07e88b2038c7ca56e992882a38487db87a5d5aa5a40640dd89ca4316ccfdae02",
          "transcript_verified": "印鑑をお持ちください。サインについては確認いたします。",
          "url": "/media/07e88b2038c7ca56e992882a38487db87a5d5aa5a40640dd89ca4316ccfdae02"
        },
        {
          "label": "p2 印鑑をご用意ください。サインが使えるかは確認します。",
          "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.seal-signature-guidance.p2.mp3",
          "sha256": "eea73eeaa65ac3c8dcf686375af7c09cf92553e815954f3990e1a434042acabf",
          "transcript_verified": "印鑑をご用意ください。サインが使えるかは確認します。",
          "url": "/media/eea73eeaa65ac3c8dcf686375af7c09cf92553e815954f3990e1a434042acabf"
        },
        {
          "label": "p3 印鑑をお願いします。署名を使えるかどうかは確認いたします。",
          "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.seal-signature-guidance.p3.mp3",
          "sha256": "1582a9a60fb31f138e674be762482302ffb0810bf866f1d5ed1db5fd71c2650f",
          "transcript_verified": "印鑑をお願いします。署名を使えるかどうかは確認いたします。",
          "url": "/media/1582a9a60fb31f138e674be762482302ffb0810bf866f1d5ed1db5fd71c2650f"
        },
        {
          "label": "response はい、印鑑を持っています。",
          "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.seal-signature-guidance.response.mp3",
          "sha256": "7bf8d9492bf19b1748019228855d63da86d7fb19917c046e0447587f1edea8dd",
          "transcript_verified": "はい、印鑑を持っています。",
          "url": "/media/7bf8d9492bf19b1748019228855d63da86d7fb19917c046e0447587f1edea8dd"
        }
      ],
      "review_text": {
        "三種問法": "印鑑をお持ちください。サインについては確認いたします。／印鑑をご用意ください。サインが使えるかは確認します。／印鑑をお願いします。署名を使えるかどうかは確認いたします。",
        "回應": "はい、印鑑を持っています。",
        "解說": "請備印章，簽名可否另行確認；不代表已接受或拒絕簽名。／请准备印章，签名是否可用另行确认；不代表已接受或拒绝签名。／Bring a seal; whether a signature can be used will be checked. This does not mean it has been accepted or refused.",
        "選項": [
          "請備印章，簽名可否待確認 / 請備印章，簽名已被拒絕 / 只要簽名，不需印章",
          "请准备印章，签名是否可用待确认 / 请准备印章，签名已被拒绝 / 只需签名，不需印章",
          "Bring a seal; signature use will be checked / Bring a seal; signature use has been refused / Only a signature is needed; no seal is required"
        ]
      },
      "warning": null,
      "source_version": "b4bcc16255e23ad49da60578f30ffadd7ba03bbe3f366005e5c7d5e3a0fe87bc",
      "version_sha256": "f4557e19f473039441092516a61fd2be7f67f27a86f0bf791eeda343bc395501"
    },
    "data_sha256": "68d5f57e8c83114915d3dc05ef7adc7b419ad09e320145d6a1d802a5778ef0b0",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "bfc974d22d51105498edc1d360e1a72925b5d1eca0537103eccca4f72873079d",
      "index.html": "7ea7f63b246ff2406e5a4458a63445b0dbeb874d4fbc21ca68b4c93865b3561b",
      "app.js": "f80955f5f3de06dbef71875bb7f76b0a47ce6c2b44276e098ea399eb979b790f",
      "data.json": "68d5f57e8c83114915d3dc05ef7adc7b419ad09e320145d6a1d802a5778ef0b0"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-bank-realistic-v3-review.json",
      "review_sha256": "7a630ebc6ccd0a54bd7624fbfd1422c7fd338280c1cf7c5f249825d73781305a",
      "manifest": "docs/content/scenes-three-audiences/jp-bank-realistic-v3-2026-12-04/manifest.json",
      "manifest_sha256": "0ea259353b611c31d3efed70310ff48597f8693122863a82d4c01d22f87bf26f",
      "question_id": "bank-account-opening.address",
      "version_sha256": "33d71dc056beb9c2569853d6c73203e480e34d4bbb7168574225e5925796de46",
      "source_version": "9e4a7586ed1b7be71065d9fca3706aac04116e81cdec103e7e6712c6d1ee7287",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "bank-account-opening.address",
      "batch": "scenes-jp-student-01",
      "context": {
        "en": "A fictional form and pen are in front of you.",
        "zh-Hans": "面前有虚构表单与笔。",
        "zh-Hant": "面前有虛構表單與筆。"
      },
      "audio": [
        {
          "label": "p1 こちらに住所と電話番号をご記入ください。",
          "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.address.p1.mp3",
          "sha256": "131780b048c74e41e4924eab4198531332c2834d0b0ffb9a3b7a9261c62d010d",
          "transcript_verified": "こちらに住所と電話番号をご記入ください。",
          "url": "/media/131780b048c74e41e4924eab4198531332c2834d0b0ffb9a3b7a9261c62d010d"
        },
        {
          "label": "p2 ご住所と電話番号をここに書いてください。",
          "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.address.p2.mp3",
          "sha256": "31abaeddfab7b357119abb707b34bb862ff2682ae636b991016f08a40fbcdc88",
          "transcript_verified": "ご住所と電話番号をここに書いてください。",
          "url": "/media/31abaeddfab7b357119abb707b34bb862ff2682ae636b991016f08a40fbcdc88"
        },
        {
          "label": "p3 住所と電話番号をこちらにご記入ください。",
          "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.address.p3.mp3",
          "sha256": "1be47b11df7b4e40a2eee8ea3064df3e6805b1a5d8877212d120de9b114c19e0",
          "transcript_verified": "住所と電話番号をこちらにご記入ください。",
          "url": "/media/1be47b11df7b4e40a2eee8ea3064df3e6805b1a5d8877212d120de9b114c19e0"
        }
      ],
      "review_text": {
        "三種問法": [
          "こちらに住所と電話番号をご記入ください。",
          "ご住所と電話番号をここに書いてください。",
          "住所と電話番号をこちらにご記入ください。"
        ],
        "原題資料": {
          "三種問法": "こちらに住所と電話番号をご記入ください。／ご住所と電話番号をここに書いてください。／住所と電話番号をこちらにご記入ください。",
          "回應": "在虛構表單填住址及電話",
          "解說": "填住址與電話。／填写地址和电话。／Write the address and phone number.",
          "選項": [
            "填住址及電話 / 填學校名稱 / 填護照號碼",
            "填地址及电话 / 填学校名称 / 填护照号码",
            "Write address and phone number / Write school name / Write passport number"
          ]
        },
        "答後個案與回應": {
          "en": {
            "action": "Demonstrate writing an address and phone number with fictional information; do not enter real personal data.",
            "after_example": "A fictional form and pen are in front of you.",
            "before": "A fictional form and pen are in front of you.",
            "correct_feedback": "Write the address and phone number.",
            "original_context": "A fictional form and pen are in front of you.",
            "response": "",
            "response_translation": ""
          },
          "zh-Hans": {
            "action": "以虚构资料示意填写地址和电话，不输入真实个人信息。",
            "after_example": "面前有虚构表单与笔。",
            "before": "面前有虚构表单与笔。",
            "correct_feedback": "填写地址和电话。",
            "original_context": "面前有虚构表格和笔。",
            "response": "",
            "response_translation": ""
          },
          "zh-Hant": {
            "action": "以虛構資料示意填寫住址及電話，不輸入真實個資。",
            "after_example": "面前有虛構表單與筆。",
            "before": "面前有虛構表單與筆。",
            "correct_feedback": "填住址與電話。",
            "original_context": "面前有虛構表單與筆。",
            "response": "",
            "response_translation": ""
          }
        },
        "解說": {
          "en": "Write the address and phone number.",
          "zh-Hans": "填写地址和电话。",
          "zh-Hant": "填住址與電話。"
        },
        "選項": [
          "填住址及電話 / 填學校名稱 / 填護照號碼",
          "填地址及电话 / 填学校名称 / 填护照号码",
          "Write address and phone number / Write school name / Write passport number"
        ]
      },
      "warning": null,
      "source_version": "9e4a7586ed1b7be71065d9fca3706aac04116e81cdec103e7e6712c6d1ee7287",
      "version_sha256": "33d71dc056beb9c2569853d6c73203e480e34d4bbb7168574225e5925796de46"
    },
    "data_sha256": "68d5f57e8c83114915d3dc05ef7adc7b419ad09e320145d6a1d802a5778ef0b0",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "bfc974d22d51105498edc1d360e1a72925b5d1eca0537103eccca4f72873079d",
      "index.html": "7ea7f63b246ff2406e5a4458a63445b0dbeb874d4fbc21ca68b4c93865b3561b",
      "app.js": "f80955f5f3de06dbef71875bb7f76b0a47ce6c2b44276e098ea399eb979b790f",
      "data.json": "68d5f57e8c83114915d3dc05ef7adc7b419ad09e320145d6a1d802a5778ef0b0"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-bank-realistic-v3-review.json",
      "review_sha256": "7a630ebc6ccd0a54bd7624fbfd1422c7fd338280c1cf7c5f249825d73781305a",
      "manifest": "docs/content/scenes-three-audiences/jp-bank-realistic-v3-2026-12-04/manifest.json",
      "manifest_sha256": "0ea259353b611c31d3efed70310ff48597f8693122863a82d4c01d22f87bf26f",
      "question_id": "bank-account-opening.purpose",
      "version_sha256": "4de1d1d8ec8c460ca85fce290f4d568973d81066fa27f5c138b175ad026a9674",
      "source_version": "0094eb5ac08e4a8ad74b4574a5024456048b89a2fad4ca92dc90b06c83174902",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "bank-account-opening.purpose",
      "batch": "scenes-jp-student-01",
      "context": {
        "en": "You are at a bank counter. The teller begins speaking.",
        "zh-Hans": "你在银行柜台，工作人员开始说话。",
        "zh-Hant": "你在銀行窗口，行員開始說話。"
      },
      "audio": [
        {
          "label": "p1 口座は何にお使いになりますか。",
          "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.purpose.p1.mp3",
          "sha256": "6adcb371466532142a7f01a2495986a45896a91e2b4a6c84f2dab93d0e4cc1db",
          "transcript_verified": "口座は何にお使いになりますか。",
          "url": "/media/6adcb371466532142a7f01a2495986a45896a91e2b4a6c84f2dab93d0e4cc1db"
        },
        {
          "label": "p2 口座を開く目的を教えてください。",
          "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.purpose.p2.mp3",
          "sha256": "088f244542a8db96ff0e4b17d594864d446b92d8defbbf7abe8adbee81723ce7",
          "transcript_verified": "口座を開く目的を教えてください。",
          "url": "/media/088f244542a8db96ff0e4b17d594864d446b92d8defbbf7abe8adbee81723ce7"
        },
        {
          "label": "p3 この口座のご利用目的は何ですか。",
          "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.purpose.p3.mp3",
          "sha256": "c71b33782f6dc8c6da559e5874b8d8a5e8123da138655d68675d8a8decc13a52",
          "transcript_verified": "この口座のご利用目的は何ですか。",
          "url": "/media/c71b33782f6dc8c6da559e5874b8d8a5e8123da138655d68675d8a8decc13a52"
        },
        {
          "label": "response 生活費のためです。",
          "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.purpose.response.mp3",
          "sha256": "a4eda47078783fbc09fbea8515a80bfd1ba4d1215b94da605b0f7ff492a697dc",
          "transcript_verified": "生活費のためです。",
          "url": "/media/a4eda47078783fbc09fbea8515a80bfd1ba4d1215b94da605b0f7ff492a697dc"
        }
      ],
      "review_text": {
        "三種問法": [
          "口座は何にお使いになりますか。",
          "口座を開く目的を教えてください。",
          "この口座のご利用目的は何ですか。"
        ],
        "原題資料": {
          "三種問法": "口座は何にお使いになりますか。／口座を開く目的を教えてください。／この口座のご利用目的は何ですか。",
          "回應": "生活費のためです。",
          "解說": "說明生活費用途。／说明生活费用途。／Say the account is for living expenses.",
          "選項": [
            "問開戶用途 / 問房間格局 / 問下課時間",
            "问开户用途 / 问房间户型 / 问下课时间",
            "Ask the purpose of the account / Ask the room layout / Ask when class ends"
          ]
        },
        "答後個案與回應": {
          "en": {
            "action": "",
            "after_example": "The account is intended for living expenses.",
            "before": "You are at a bank counter. The teller begins speaking.",
            "correct_feedback": "Say the account is for living expenses.",
            "original_context": "The account is intended for living expenses.",
            "response": "生活費のためです。"
          },
          "zh-Hans": {
            "action": "",
            "after_example": "这个账户预备用于生活费。",
            "before": "你在银行柜台，工作人员开始说话。",
            "correct_feedback": "说明生活费用途。",
            "original_context": "这个账户预备用于生活费。",
            "response": "生活費のためです。"
          },
          "zh-Hant": {
            "action": "",
            "after_example": "這個帳戶預定用於生活費。",
            "before": "你在銀行窗口，行員開始說話。",
            "correct_feedback": "說明生活費用途。",
            "original_context": "這個帳戶預定用於生活費。",
            "response": "生活費のためです。"
          }
        },
        "解說": {
          "en": "Say the account is for living expenses.",
          "zh-Hans": "说明生活费用途。",
          "zh-Hant": "說明生活費用途。"
        },
        "選項": [
          "問開戶用途 / 問房間格局 / 問下課時間",
          "问开户用途 / 问房间户型 / 问下课时间",
          "Ask the purpose of the account / Ask the room layout / Ask when class ends"
        ]
      },
      "warning": null,
      "source_version": "0094eb5ac08e4a8ad74b4574a5024456048b89a2fad4ca92dc90b06c83174902",
      "version_sha256": "4de1d1d8ec8c460ca85fce290f4d568973d81066fa27f5c138b175ad026a9674"
    },
    "data_sha256": "68d5f57e8c83114915d3dc05ef7adc7b419ad09e320145d6a1d802a5778ef0b0",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "bfc974d22d51105498edc1d360e1a72925b5d1eca0537103eccca4f72873079d",
      "index.html": "7ea7f63b246ff2406e5a4458a63445b0dbeb874d4fbc21ca68b4c93865b3561b",
      "app.js": "f80955f5f3de06dbef71875bb7f76b0a47ce6c2b44276e098ea399eb979b790f",
      "data.json": "68d5f57e8c83114915d3dc05ef7adc7b419ad09e320145d6a1d802a5778ef0b0"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-bank-realistic-v3-review.json",
      "review_sha256": "7a630ebc6ccd0a54bd7624fbfd1422c7fd338280c1cf7c5f249825d73781305a",
      "manifest": "docs/content/scenes-three-audiences/jp-bank-realistic-v3-2026-12-04/manifest.json",
      "manifest_sha256": "0ea259353b611c31d3efed70310ff48597f8693122863a82d4c01d22f87bf26f",
      "question_id": "bank-account-opening.card-delivery",
      "version_sha256": "90fc9ac0ab6dfff54d457afafd2c53fb873818ef3637dddc6949157e5413e4ca",
      "source_version": "44bb077bc2ca2c54087c3ebea3355b648ac4e44b17fa05ed8ad66ecff41e4251",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "bank-account-opening.card-delivery",
      "batch": "scenes-jp-student-01",
      "context": {
        "en": {
          "before": "Your current home address matches your registered address.",
          "correct_feedback": "In this example, the card will be mailed to the registered address; check with your bank for actual arrangements.",
          "correct_feedback_after_incorrect": "In this example, the card will be mailed to the registered address; check with your bank for actual arrangements.",
          "incorrect_prefix": "Not quite.",
          "prompt": "Listen and select the meaning."
        },
        "zh-Hans": {
          "before": "你的现居地址与银行登记地址相同。",
          "correct_feedback": "本例卡片会寄到登记地址；实际以银行通知为准。",
          "correct_feedback_after_incorrect": "本例卡片会寄到登记地址；实际以银行通知为准。",
          "incorrect_prefix": "这次未答对。",
          "prompt": "听对方的话，选出意思。"
        },
        "zh-Hant": {
          "before": "你的現居住址與銀行登記住址相同。",
          "correct_feedback": "本例卡片會寄到登記住址；實際以銀行通知為準。",
          "correct_feedback_after_incorrect": "本例卡片會寄到登記住址；實際以銀行通知為準。",
          "incorrect_prefix": "這次未答對。",
          "prompt": "聽對方的話，選出意思。"
        }
      },
      "audio": [
        {
          "label": "p1 キャッシュカードはご住所に郵送します。",
          "path": "scenes-jp-student-01/source-followup-audio-v1/bank-account-opening.card-delivery.p1.mp3",
          "sha256": "55c830301c82fd60afe99d842175b9aeeb06256e77f6b913cddbddf7bfccb8e6",
          "transcript_verified": "キャッシュカードはご住所に郵送します。",
          "url": "/media/55c830301c82fd60afe99d842175b9aeeb06256e77f6b913cddbddf7bfccb8e6"
        },
        {
          "label": "p2 カードはご登録の住所へお送りします。",
          "path": "scenes-jp-student-01/source-followup-audio-v1/bank-account-opening.card-delivery.p2.mp3",
          "sha256": "e562b9258d0dbff06c5b1a8336bcdfe5a1e03c9754febeb2e1da5250f4be0864",
          "transcript_verified": "カードはご登録の住所へお送りします。",
          "url": "/media/e562b9258d0dbff06c5b1a8336bcdfe5a1e03c9754febeb2e1da5250f4be0864"
        },
        {
          "label": "p3-fast-mix キャッシュカードはご自宅にお届けします。",
          "path": "scenes-jp-student-01/source-followup-audio-v1/bank-account-opening.card-delivery.p3-fast-mix.mp3",
          "sha256": "bd5933bce8893447dfe090c1ef98dd88a03e22d13941b72c6ab892446a050a2a",
          "transcript_verified": "キャッシュカードはご自宅にお届けします。",
          "url": "/media/bd5933bce8893447dfe090c1ef98dd88a03e22d13941b72c6ab892446a050a2a"
        },
        {
          "label": "response わかりました。",
          "path": "scenes-jp-student-01/source-followup-audio-v1/bank-account-opening.card-delivery.response.mp3",
          "sha256": "d5e1f7f81ff08b2c665c640ff5f7bd1601b0b96a823ce44410afbfe3e6240196",
          "transcript_verified": "わかりました。",
          "url": "/media/d5e1f7f81ff08b2c665c640ff5f7bd1601b0b96a823ce44410afbfe3e6240196"
        }
      ],
      "review_text": {
        "三種問法": "キャッシュカードはご住所に郵送します。／カードはご登録の住所へお送りします。／キャッシュカードはご自宅にお届けします。",
        "回應": "わかりました。",
        "解說": "本例卡片會寄到登記住址；實際以銀行通知為準。／本例卡片会寄到登记地址；实际以银行通知为准。／In this example, the card will be mailed to the registered address; check with your bank for actual arrangements.",
        "選項": [
          "卡寄至登記住址 / 當場領卡 / 卡寄至學校",
          "卡寄至登记地址 / 当场领卡 / 卡寄至学校",
          "Card will be mailed to the registered address / Collect it immediately / Card will be mailed to school"
        ]
      },
      "warning": "限定銀行案例；內容與音訊待審，正式 App 與音訊使用權尚未驗證。",
      "source_version": "44bb077bc2ca2c54087c3ebea3355b648ac4e44b17fa05ed8ad66ecff41e4251",
      "version_sha256": "90fc9ac0ab6dfff54d457afafd2c53fb873818ef3637dddc6949157e5413e4ca"
    },
    "data_sha256": "68d5f57e8c83114915d3dc05ef7adc7b419ad09e320145d6a1d802a5778ef0b0",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "bfc974d22d51105498edc1d360e1a72925b5d1eca0537103eccca4f72873079d",
      "index.html": "7ea7f63b246ff2406e5a4458a63445b0dbeb874d4fbc21ca68b4c93865b3561b",
      "app.js": "f80955f5f3de06dbef71875bb7f76b0a47ce6c2b44276e098ea399eb979b790f",
      "data.json": "68d5f57e8c83114915d3dc05ef7adc7b419ad09e320145d6a1d802a5778ef0b0"
    }
  }
]
```

## 12/03 同版題級原始收件

逐題固定來源、版本、原始匯出及同版狀態；原件 SHA `a712c6d8bfa5a8ce15126dc15db92fc8657193b2a502d2c41eb5cf0d824101c5`、清冊 SHA `6c566afc5df7f5835ad77f1e94d08185a4f93f83109efb5a6eb2ebb0cb19332f`、8766 快照 SHA `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。可採用僅限原題級及該版，未記逐語檢視；僅舊版表示此快照未見同版收件，不代表未審或拒絕。較新收件可覆蓋此歷史狀態，不能倒退套用；引用媒體雜湊不等於新增音訊採用或可重用權利。

```json
[
  {
    "question_id": "bank-account-opening.service",
    "batch": "scenes-jp-student-01",
    "source_path": "scenes-jp-student-01/learner-state-v5.json",
    "source_sha256": "06c075d35239ab82b3518a2ee8256e7e51894cdf7c4d52e46f50dd396203f417",
    "version_sha256": "76c45b274a5c3dc63eb839ded8ca48f20e3bd1cb591819d6afdc2acc1dec4bcd",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-student-01",
        "question_id": "bank-account-opening.service",
        "version_sha256": "76c45b274a5c3dc63eb839ded8ca48f20e3bd1cb591819d6afdc2acc1dec4bcd",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T03:12:04.011Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 本日はどのようなお手続きですか。",
        "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.service.p1.mp3",
        "sha256": "dd117adf7557a0ee1c19dc96325d145398a160d058a57796c348e44844f43a18",
        "actual_sha256": "dd117adf7557a0ee1c19dc96325d145398a160d058a57796c348e44844f43a18",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 今日はどんなお手続きでしょうか。",
        "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.service.p2.mp3",
        "sha256": "ae352772c879d6cca0d4b1d328c5211d6b8ff8bc61a3322e0c8b97752bbf4561",
        "actual_sha256": "ae352772c879d6cca0d4b1d328c5211d6b8ff8bc61a3322e0c8b97752bbf4561",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 本日のお手続きをお伺いできますか。",
        "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.service.p3.mp3",
        "sha256": "87378fc8fc434b689b522e1de85e6bb6971f170655a0462fa5b490da70a2393d",
        "actual_sha256": "87378fc8fc434b689b522e1de85e6bb6971f170655a0462fa5b490da70a2393d",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response 口座を開きたいです。",
        "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.service.response.mp3",
        "sha256": "61ec5b84ee47e3d9d3b4511eb8ea1086f8b5c30d72a43df7c99d1ffb178dd68f",
        "actual_sha256": "61ec5b84ee47e3d9d3b4511eb8ea1086f8b5c30d72a43df7c99d1ffb178dd68f",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/bank-service-neutral-2026-12-03/before.zh-Hant.svg",
        "sha256": "d19b32666fb1fef7e2c4616b6b0d558839d3f09c4840756e265e2dff1470e4ec",
        "actual_sha256": "d19b32666fb1fef7e2c4616b6b0d558839d3f09c4840756e265e2dff1470e4ec",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/bank-service-neutral-2026-12-03/after.zh-Hant.svg",
        "sha256": "57b6cd3e5d4624740b059952a376d63e24dc5b867cf467f4e1b4b817b9ded7b3",
        "actual_sha256": "57b6cd3e5d4624740b059952a376d63e24dc5b867cf467f4e1b4b817b9ded7b3",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/bank-service-neutral-2026-12-03/before.zh-Hans.svg",
        "sha256": "92946ffb17960aed546d9c5d78300f9c7c0f7a68bfb408f936c73dde70bf8561",
        "actual_sha256": "92946ffb17960aed546d9c5d78300f9c7c0f7a68bfb408f936c73dde70bf8561",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/bank-service-neutral-2026-12-03/after.zh-Hans.svg",
        "sha256": "d1ae2b62346b204167d8485f8320375a96b220c5d762e6ff60423d1789b7f851",
        "actual_sha256": "d1ae2b62346b204167d8485f8320375a96b220c5d762e6ff60423d1789b7f851",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 en",
        "path": "scenes-three-audiences/bank-service-neutral-2026-12-03/before.en.svg",
        "sha256": "829e6cf1bd7fe904758b6067563a5d864a08895f22dd6850b354e52eb5c21f07",
        "actual_sha256": "829e6cf1bd7fe904758b6067563a5d864a08895f22dd6850b354e52eb5c21f07",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-three-audiences/bank-service-neutral-2026-12-03/after.en.svg",
        "sha256": "499fcf9af23f72b11048b55215949f7f90158286af26b7e5a6f8b0c98b20bcc9",
        "actual_sha256": "499fcf9af23f72b11048b55215949f7f90158286af26b7e5a6f8b0c98b20bcc9",
        "match": true
      }
    ]
  },
  {
    "question_id": "bank-account-opening.documents",
    "batch": "scenes-jp-student-01",
    "source_path": "scenes-jp-student-01/learner-state-v5.json",
    "source_sha256": "06c075d35239ab82b3518a2ee8256e7e51894cdf7c4d52e46f50dd396203f417",
    "version_sha256": "2c6bd17d8bbf886cc2db03c4075eec8eee29009c78246edc6a458b55b1f0038b",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-student-01",
        "question_id": "bank-account-opening.documents",
        "version_sha256": "2c6bd17d8bbf886cc2db03c4075eec8eee29009c78246edc6a458b55b1f0038b",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T03:12:32.427Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 在留カードと学生証を見せてください。",
        "path": "scenes-three-audiences/pronunciation-review-2026-12-02/audio/bank-account-opening.documents.p1.mp3",
        "sha256": "3f5f2fb04fd8f9905b7eff59cb87b9d5a83368bad17c7efd6797a4b56abdc84f",
        "actual_sha256": "3f5f2fb04fd8f9905b7eff59cb87b9d5a83368bad17c7efd6797a4b56abdc84f",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 在留カードと学生証をお願いします。",
        "path": "scenes-three-audiences/pronunciation-review-2026-12-02/audio/bank-account-opening.documents.p2.mp3",
        "sha256": "392e750d6ac978c74326f87625d01b2aa8ff883a161003eb4f376ee9ebdf98f7",
        "actual_sha256": "392e750d6ac978c74326f87625d01b2aa8ff883a161003eb4f376ee9ebdf98f7",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 在留カードと学生証をご提示ください。",
        "path": "scenes-three-audiences/pronunciation-review-2026-12-02/audio/bank-account-opening.documents.p3.mp3",
        "sha256": "57456774df2c3cb36971b4da07a38534cae17af2dc66d37a9a077fc865b98af7",
        "actual_sha256": "57456774df2c3cb36971b4da07a38534cae17af2dc66d37a9a077fc865b98af7",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response こちらです。",
        "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.documents.response.mp3",
        "sha256": "7c99bac01793009e938bed5d63093144da36ec511003523fab2c190a39959549",
        "actual_sha256": "7c99bac01793009e938bed5d63093144da36ec511003523fab2c190a39959549",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.documents.before.zh-Hant.svg",
        "sha256": "f6f56282c6135c8d473f7e53d538b2d79ff23710670407bf3b96605555fe88d7",
        "actual_sha256": "f6f56282c6135c8d473f7e53d538b2d79ff23710670407bf3b96605555fe88d7",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.documents.after.zh-Hant.svg",
        "sha256": "88eb113308d168927773aa294f5ff5781c4a7e8619b2ad230f0a3bc05c3c88ed",
        "actual_sha256": "88eb113308d168927773aa294f5ff5781c4a7e8619b2ad230f0a3bc05c3c88ed",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.documents.before.zh-Hans.svg",
        "sha256": "4b06c8c2a3deee7c9813f28b1e1f50cf7242b570f1dcbdf6464dad67ea295244",
        "actual_sha256": "4b06c8c2a3deee7c9813f28b1e1f50cf7242b570f1dcbdf6464dad67ea295244",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.documents.after.zh-Hans.svg",
        "sha256": "9926a3197a474b6f359f1ceeff2587eaa8119b3e49b4ce6a19e89d8213b34533",
        "actual_sha256": "9926a3197a474b6f359f1ceeff2587eaa8119b3e49b4ce6a19e89d8213b34533",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 en",
        "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.documents.before.en.svg",
        "sha256": "7cb1b1160e89075ef468a6bb778897734f3ad95f5f2b3952e23f1fb2a0f33606",
        "actual_sha256": "7cb1b1160e89075ef468a6bb778897734f3ad95f5f2b3952e23f1fb2a0f33606",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.documents.after.en.svg",
        "sha256": "31e1b52dae2e7289e0b83e8e7d08d61d85b983823818c979ce93b05edc503bfe",
        "actual_sha256": "31e1b52dae2e7289e0b83e8e7d08d61d85b983823818c979ce93b05edc503bfe",
        "match": true
      }
    ]
  },
  {
    "question_id": "bank-account-opening.seal-signature-guidance",
    "batch": "scenes-jp-student-01",
    "source_path": "scenes-jp-student-01/learner-state-v5.json",
    "source_sha256": "06c075d35239ab82b3518a2ee8256e7e51894cdf7c4d52e46f50dd396203f417",
    "version_sha256": "b4bcc16255e23ad49da60578f30ffadd7ba03bbe3f366005e5c7d5e3a0fe87bc",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-student-01",
        "question_id": "bank-account-opening.seal-signature-guidance",
        "version_sha256": "b4bcc16255e23ad49da60578f30ffadd7ba03bbe3f366005e5c7d5e3a0fe87bc",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-01T13:38:54.994Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 印鑑をお持ちください。サインについては確認いたします。",
        "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.seal-signature-guidance.p1.mp3",
        "sha256": "07e88b2038c7ca56e992882a38487db87a5d5aa5a40640dd89ca4316ccfdae02",
        "actual_sha256": "07e88b2038c7ca56e992882a38487db87a5d5aa5a40640dd89ca4316ccfdae02",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 印鑑をご用意ください。サインが使えるかは確認します。",
        "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.seal-signature-guidance.p2.mp3",
        "sha256": "eea73eeaa65ac3c8dcf686375af7c09cf92553e815954f3990e1a434042acabf",
        "actual_sha256": "eea73eeaa65ac3c8dcf686375af7c09cf92553e815954f3990e1a434042acabf",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 印鑑をお願いします。署名を使えるかどうかは確認いたします。",
        "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.seal-signature-guidance.p3.mp3",
        "sha256": "1582a9a60fb31f138e674be762482302ffb0810bf866f1d5ed1db5fd71c2650f",
        "actual_sha256": "1582a9a60fb31f138e674be762482302ffb0810bf866f1d5ed1db5fd71c2650f",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response はい、印鑑を持っています。",
        "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.seal-signature-guidance.response.mp3",
        "sha256": "7bf8d9492bf19b1748019228855d63da86d7fb19917c046e0447587f1edea8dd",
        "actual_sha256": "7bf8d9492bf19b1748019228855d63da86d7fb19917c046e0447587f1edea8dd",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前場景示意",
        "path": "scenes-jp-student-01/media-v1/visuals/bank-account-opening.svg",
        "sha256": "bef39af186f74141c407cf5068bd0cfa7a9bb31b3ec61716793763b8b41deb15",
        "actual_sha256": "bef39af186f74141c407cf5068bd0cfa7a9bb31b3ec61716793763b8b41deb15",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-jp-student-01/visual-handoff-v2/after/bank-account-opening.seal-signature-guidance.zh-Hant.svg",
        "sha256": "492eeb6b179ffe3a5aef58fbdba22ae4a7ca5ce183694eb3dfef4eb73b126e49",
        "actual_sha256": "492eeb6b179ffe3a5aef58fbdba22ae4a7ca5ce183694eb3dfef4eb73b126e49",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-jp-student-01/visual-handoff-v2/after/bank-account-opening.seal-signature-guidance.zh-Hans.svg",
        "sha256": "50195870f03fcccc1d2f0f0368c720e13effd9c0c69248cec05153b65e6e9144",
        "actual_sha256": "50195870f03fcccc1d2f0f0368c720e13effd9c0c69248cec05153b65e6e9144",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-jp-student-01/visual-handoff-v2/after/bank-account-opening.seal-signature-guidance.en.svg",
        "sha256": "6063560c7c27cf6412e75c65fb6424605d250ce2b78f7ce788ac75ba1543fe5b",
        "actual_sha256": "6063560c7c27cf6412e75c65fb6424605d250ce2b78f7ce788ac75ba1543fe5b",
        "match": true
      }
    ]
  },
  {
    "question_id": "bank-account-opening.address",
    "batch": "scenes-jp-student-01",
    "source_path": "scenes-jp-student-01/learner-state-v5.json",
    "source_sha256": "06c075d35239ab82b3518a2ee8256e7e51894cdf7c4d52e46f50dd396203f417",
    "version_sha256": "9e4a7586ed1b7be71065d9fca3706aac04116e81cdec103e7e6712c6d1ee7287",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-student-01",
        "question_id": "bank-account-opening.address",
        "version_sha256": "9e4a7586ed1b7be71065d9fca3706aac04116e81cdec103e7e6712c6d1ee7287",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T04:46:11.984Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 こちらに住所と電話番号をご記入ください。",
        "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.address.p1.mp3",
        "sha256": "131780b048c74e41e4924eab4198531332c2834d0b0ffb9a3b7a9261c62d010d",
        "actual_sha256": "131780b048c74e41e4924eab4198531332c2834d0b0ffb9a3b7a9261c62d010d",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 ご住所と電話番号をここに書いてください。",
        "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.address.p2.mp3",
        "sha256": "31abaeddfab7b357119abb707b34bb862ff2682ae636b991016f08a40fbcdc88",
        "actual_sha256": "31abaeddfab7b357119abb707b34bb862ff2682ae636b991016f08a40fbcdc88",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 住所と電話番号をこちらにご記入ください。",
        "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.address.p3.mp3",
        "sha256": "1be47b11df7b4e40a2eee8ea3064df3e6805b1a5d8877212d120de9b114c19e0",
        "actual_sha256": "1be47b11df7b4e40a2eee8ea3064df3e6805b1a5d8877212d120de9b114c19e0",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/jp-form-clock-referents-2026-12-03/bank-account-opening.address.before.zh-Hant.svg",
        "sha256": "230b268d42abf0df656191a3bbe5149f168a60fa12413a4d63aae21db796a49d",
        "actual_sha256": "230b268d42abf0df656191a3bbe5149f168a60fa12413a4d63aae21db796a49d",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/jp-form-clock-referents-2026-12-03/bank-account-opening.address.after.zh-Hant.svg",
        "sha256": "a2a9f3eb848cfb54da73269e83547adc82a9280dcc4222820ce036437b4d65b0",
        "actual_sha256": "a2a9f3eb848cfb54da73269e83547adc82a9280dcc4222820ce036437b4d65b0",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/jp-form-clock-referents-2026-12-03/bank-account-opening.address.before.zh-Hans.svg",
        "sha256": "1930b84357c74b4a00aa2b4fb256aca75e2fef1ac6b81b5866017a17d5133760",
        "actual_sha256": "1930b84357c74b4a00aa2b4fb256aca75e2fef1ac6b81b5866017a17d5133760",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/jp-form-clock-referents-2026-12-03/bank-account-opening.address.after.zh-Hans.svg",
        "sha256": "107e38284273fcf7039f4b0db622d913c3ff0a1b4d8839626d141c8c4b776762",
        "actual_sha256": "107e38284273fcf7039f4b0db622d913c3ff0a1b4d8839626d141c8c4b776762",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 en",
        "path": "scenes-three-audiences/jp-form-clock-referents-2026-12-03/bank-account-opening.address.before.en.svg",
        "sha256": "26dfd31a2555b1d12a568ab38e647840b60d90f3fa596319b003bd41c9bf3dc3",
        "actual_sha256": "26dfd31a2555b1d12a568ab38e647840b60d90f3fa596319b003bd41c9bf3dc3",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-three-audiences/jp-form-clock-referents-2026-12-03/bank-account-opening.address.after.en.svg",
        "sha256": "6217fe5786eacb61290449534b408f1cda01f5bcdc5e9960cf06c5a4c5e0c227",
        "actual_sha256": "6217fe5786eacb61290449534b408f1cda01f5bcdc5e9960cf06c5a4c5e0c227",
        "match": true
      }
    ]
  },
  {
    "question_id": "bank-account-opening.purpose",
    "batch": "scenes-jp-student-01",
    "source_path": "scenes-jp-student-01/learner-state-v5.json",
    "source_sha256": "06c075d35239ab82b3518a2ee8256e7e51894cdf7c4d52e46f50dd396203f417",
    "version_sha256": "0094eb5ac08e4a8ad74b4574a5024456048b89a2fad4ca92dc90b06c83174902",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-student-01",
        "question_id": "bank-account-opening.purpose",
        "version_sha256": "0094eb5ac08e4a8ad74b4574a5024456048b89a2fad4ca92dc90b06c83174902",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T04:46:42.384Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 口座は何にお使いになりますか。",
        "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.purpose.p1.mp3",
        "sha256": "6adcb371466532142a7f01a2495986a45896a91e2b4a6c84f2dab93d0e4cc1db",
        "actual_sha256": "6adcb371466532142a7f01a2495986a45896a91e2b4a6c84f2dab93d0e4cc1db",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 口座を開く目的を教えてください。",
        "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.purpose.p2.mp3",
        "sha256": "088f244542a8db96ff0e4b17d594864d446b92d8defbbf7abe8adbee81723ce7",
        "actual_sha256": "088f244542a8db96ff0e4b17d594864d446b92d8defbbf7abe8adbee81723ce7",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 この口座のご利用目的は何ですか。",
        "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.purpose.p3.mp3",
        "sha256": "c71b33782f6dc8c6da559e5874b8d8a5e8123da138655d68675d8a8decc13a52",
        "actual_sha256": "c71b33782f6dc8c6da559e5874b8d8a5e8123da138655d68675d8a8decc13a52",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response 生活費のためです。",
        "path": "scenes-jp-student-01/media-v1/audio/bank-account-opening.purpose.response.mp3",
        "sha256": "a4eda47078783fbc09fbea8515a80bfd1ba4d1215b94da605b0f7ff492a697dc",
        "actual_sha256": "a4eda47078783fbc09fbea8515a80bfd1ba4d1215b94da605b0f7ff492a697dc",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.purpose.before.zh-Hant.svg",
        "sha256": "f6f56282c6135c8d473f7e53d538b2d79ff23710670407bf3b96605555fe88d7",
        "actual_sha256": "f6f56282c6135c8d473f7e53d538b2d79ff23710670407bf3b96605555fe88d7",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.purpose.after.zh-Hant.svg",
        "sha256": "56287bb00397d7ae8dd3490a6c5bcb7682fa3f45eb6cbece0d3ea4a644c9818c",
        "actual_sha256": "56287bb00397d7ae8dd3490a6c5bcb7682fa3f45eb6cbece0d3ea4a644c9818c",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.purpose.before.zh-Hans.svg",
        "sha256": "4b06c8c2a3deee7c9813f28b1e1f50cf7242b570f1dcbdf6464dad67ea295244",
        "actual_sha256": "4b06c8c2a3deee7c9813f28b1e1f50cf7242b570f1dcbdf6464dad67ea295244",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.purpose.after.zh-Hans.svg",
        "sha256": "6226ac9fda41fc3d2592490907f6d7726e1a473f182f1aed730288619e3ca859",
        "actual_sha256": "6226ac9fda41fc3d2592490907f6d7726e1a473f182f1aed730288619e3ca859",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 en",
        "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.purpose.before.en.svg",
        "sha256": "7cb1b1160e89075ef468a6bb778897734f3ad95f5f2b3952e23f1fb2a0f33606",
        "actual_sha256": "7cb1b1160e89075ef468a6bb778897734f3ad95f5f2b3952e23f1fb2a0f33606",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-three-audiences/jp-reveal-student-institutions-2026-12-03/bank-account-opening.purpose.after.en.svg",
        "sha256": "531954930a5f21a889d3e44e1274872763d4f1942012ff0745f033dbd0f65747",
        "actual_sha256": "531954930a5f21a889d3e44e1274872763d4f1942012ff0745f033dbd0f65747",
        "match": true
      }
    ]
  },
  {
    "question_id": "bank-account-opening.card-delivery",
    "batch": "scenes-jp-student-01",
    "source_path": "scenes-jp-student-01/learner-state-v6.json",
    "source_sha256": "c45ae26bc9cfe6616c53e01552b54b77ad0771cc71af636d78075268fecca1b3",
    "version_sha256": "44bb077bc2ca2c54087c3ebea3355b648ac4e44b17fa05ed8ad66ecff41e4251",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-student-01",
        "question_id": "bank-account-opening.card-delivery",
        "version_sha256": "44bb077bc2ca2c54087c3ebea3355b648ac4e44b17fa05ed8ad66ecff41e4251",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-02T06:35:16.071Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 キャッシュカードはご住所に郵送します。",
        "path": "scenes-jp-student-01/source-followup-audio-v1/bank-account-opening.card-delivery.p1.mp3",
        "sha256": "55c830301c82fd60afe99d842175b9aeeb06256e77f6b913cddbddf7bfccb8e6",
        "actual_sha256": "55c830301c82fd60afe99d842175b9aeeb06256e77f6b913cddbddf7bfccb8e6",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 カードはご登録の住所へお送りします。",
        "path": "scenes-jp-student-01/source-followup-audio-v1/bank-account-opening.card-delivery.p2.mp3",
        "sha256": "e562b9258d0dbff06c5b1a8336bcdfe5a1e03c9754febeb2e1da5250f4be0864",
        "actual_sha256": "e562b9258d0dbff06c5b1a8336bcdfe5a1e03c9754febeb2e1da5250f4be0864",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3-fast-mix キャッシュカードはご自宅にお届けします。",
        "path": "scenes-jp-student-01/source-followup-audio-v1/bank-account-opening.card-delivery.p3-fast-mix.mp3",
        "sha256": "bd5933bce8893447dfe090c1ef98dd88a03e22d13941b72c6ab892446a050a2a",
        "actual_sha256": "bd5933bce8893447dfe090c1ef98dd88a03e22d13941b72c6ab892446a050a2a",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response わかりました。",
        "path": "scenes-jp-student-01/source-followup-audio-v1/bank-account-opening.card-delivery.response.mp3",
        "sha256": "d5e1f7f81ff08b2c665c640ff5f7bd1601b0b96a823ce44410afbfe3e6240196",
        "actual_sha256": "d5e1f7f81ff08b2c665c640ff5f7bd1601b0b96a823ce44410afbfe3e6240196",
        "match": true
      },
      {
        "kind": "images",
        "label": "before zh-Hant",
        "path": "scenes-jp-student-01/source-followup-visual-v2/bank-account-opening.card-delivery.zh-Hant.before.svg",
        "sha256": "b8c5b02dc5d207b7df04d2743a440d75cafa6325c50ba9452bf753f5701faa9d",
        "actual_sha256": "b8c5b02dc5d207b7df04d2743a440d75cafa6325c50ba9452bf753f5701faa9d",
        "match": true
      },
      {
        "kind": "images",
        "label": "after zh-Hant",
        "path": "scenes-jp-student-01/source-followup-visual-v2/bank-account-opening.card-delivery.zh-Hant.after.svg",
        "sha256": "a34d382c0c20e0d717626fbff08ef315c3a511260ca14f766b76e9bc7ab140d9",
        "actual_sha256": "a34d382c0c20e0d717626fbff08ef315c3a511260ca14f766b76e9bc7ab140d9",
        "match": true
      },
      {
        "kind": "images",
        "label": "before zh-Hans",
        "path": "scenes-jp-student-01/source-followup-visual-v2/bank-account-opening.card-delivery.zh-Hans.before.svg",
        "sha256": "767e2b928c777d655e958001bf494bffb06ac4ee2f2392b6829970c0800ea6c0",
        "actual_sha256": "767e2b928c777d655e958001bf494bffb06ac4ee2f2392b6829970c0800ea6c0",
        "match": true
      },
      {
        "kind": "images",
        "label": "after zh-Hans",
        "path": "scenes-jp-student-01/source-followup-visual-v2/bank-account-opening.card-delivery.zh-Hans.after.svg",
        "sha256": "75e3532680b397f0a5485225146ef618dec8b81ff534197057b42a817670fe41",
        "actual_sha256": "75e3532680b397f0a5485225146ef618dec8b81ff534197057b42a817670fe41",
        "match": true
      },
      {
        "kind": "images",
        "label": "before en",
        "path": "scenes-jp-student-01/source-followup-visual-v2/bank-account-opening.card-delivery.en.before.svg",
        "sha256": "1dc34dce34558c6af9c793c84fff3de85072a5c74bb2e91ee5937acb4e2a82d5",
        "actual_sha256": "1dc34dce34558c6af9c793c84fff3de85072a5c74bb2e91ee5937acb4e2a82d5",
        "match": true
      },
      {
        "kind": "images",
        "label": "after en",
        "path": "scenes-jp-student-01/source-followup-visual-v2/bank-account-opening.card-delivery.en.after.svg",
        "sha256": "1f6d4e7352883aa508fa7401ad82e5ed37a28124c5b561a1187a610f71693d3e",
        "actual_sha256": "1f6d4e7352883aa508fa7401ad82e5ed37a28124c5b561a1187a610f71693d3e",
        "match": true
      }
    ]
  }
]
```
