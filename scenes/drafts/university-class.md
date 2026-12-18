# 大學課堂 — university-class

**舊版固定來源，非可發布定稿。** 客群：日本留學生；來源 `source-8766-snapshot.json` SHA-256 `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。下列原始欄位完整照錄，包含題前、問法、選項／回應及媒體引用，正選僅以來源可證資料為準；來源若未明示則不得推斷。題前和答後不可互換；視覺、語音、音床、權利、詞條及 App 時序均待核。後續決定高於本基底；逐題未對齊的新決定與待決問題必須合併後才能交付。

## university-class.roll-call

```json
{
  "audio": [
    {
      "label": "p1 林さん、いますか。",
      "path": "scenes-jp-student-01/media-v1/audio/university-class.roll-call.p1.mp3",
      "sha256": "71663369420cf7f3d9465c128800641bf6eff56efa67ceb6c9b28c83ebaba0fb",
      "transcript_verified": "林さん、いますか。",
      "url": "/media/71663369420cf7f3d9465c128800641bf6eff56efa67ceb6c9b28c83ebaba0fb"
    },
    {
      "label": "p2 林さん、出席していますか。",
      "path": "scenes-jp-student-01/media-v1/audio/university-class.roll-call.p2.mp3",
      "sha256": "e3f2f037083576669c49836d03a1d28adbcba3c6927b82299aad1b4c253935e8",
      "transcript_verified": "林さん、出席していますか。",
      "url": "/media/e3f2f037083576669c49836d03a1d28adbcba3c6927b82299aad1b4c253935e8"
    },
    {
      "label": "p3 林さん、来ていますか。",
      "path": "scenes-jp-student-01/media-v1/audio/university-class.roll-call.p3.mp3",
      "sha256": "50f67e441aeabec3edb9e32d4b7cd2dfbec51ab8608491fcdb0b92e29f3ab0cc",
      "transcript_verified": "林さん、来ていますか。",
      "url": "/media/50f67e441aeabec3edb9e32d4b7cd2dfbec51ab8608491fcdb0b92e29f3ab0cc"
    },
    {
      "label": "response はい、います。",
      "path": "scenes-jp-student-01/media-v1/audio/university-class.roll-call.response.mp3",
      "sha256": "3b90e952800f045845f491f420f957a93eb02ccf2ef28ab51c6c5b7e4634c7bf",
      "transcript_verified": "はい、います。",
      "url": "/media/3b90e952800f045845f491f420f957a93eb02ccf2ef28ab51c6c5b7e4634c7bf"
    }
  ],
  "batch": "scenes-jp-student-01",
  "context": {
    "en": {
      "before": "Your name is Lin.",
      "correct_feedback": "Answer when your name is called.",
      "correct_feedback_after_incorrect": "Answer when your name is called.",
      "incorrect_prefix": "Not quite.",
      "prompt": "Listen and select the meaning."
    },
    "zh-Hans": {
      "before": "你是林同学。",
      "correct_feedback": "听到自己名字时回应在。",
      "correct_feedback_after_incorrect": "听到自己名字时回应在。",
      "incorrect_prefix": "这次未答对。",
      "prompt": "听对方的话，选出意思。"
    },
    "zh-Hant": {
      "before": "你是林同學。",
      "correct_feedback": "聽到自己名字時回應在。",
      "correct_feedback_after_incorrect": "聽到自己名字時回應在。",
      "incorrect_prefix": "這次未答對。",
      "prompt": "聽對方的話，選出意思。"
    }
  },
  "disabled": false,
  "id": "university-class.roll-call",
  "images": [
    {
      "label": "題前場景示意",
      "path": "scenes-jp-student-01/media-v1/visuals/university-class.svg",
      "sha256": "f0e965d96bcb6f2cdb7e8289f77b57d62a8500e2471e2e6e7ad3ca7367222e2f",
      "url": "/media/f0e965d96bcb6f2cdb7e8289f77b57d62a8500e2471e2e6e7ad3ca7367222e2f"
    },
    {
      "label": "答後 zh-Hant",
      "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.roll-call.zh-Hant.svg",
      "sha256": "7aafccee84c16b1fc50dde30168300e49415b7d3dd7dcac15d12521b5dda50cf",
      "url": "/media/7aafccee84c16b1fc50dde30168300e49415b7d3dd7dcac15d12521b5dda50cf"
    },
    {
      "label": "答後 zh-Hans",
      "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.roll-call.zh-Hans.svg",
      "sha256": "32008498ee8252858aa8db0ff0e69e49c4e3c3a7e41088f2e77844e7c5dadc98",
      "url": "/media/32008498ee8252858aa8db0ff0e69e49c4e3c3a7e41088f2e77844e7c5dadc98"
    },
    {
      "label": "答後 en",
      "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.roll-call.en.svg",
      "sha256": "e33614f6885674b28636b607a64c61280e3399e018f82c57b0632b22e8874fe4",
      "url": "/media/e33614f6885674b28636b607a64c61280e3399e018f82c57b0632b22e8874fe4"
    }
  ],
  "review_text": {
    "三種問法": "林さん、いますか。／林さん、出席していますか。／林さん、来ていますか。",
    "回應": "はい、います。",
    "解說": "聽到自己名字時回應在。／听到自己名字时回应在。／Answer when your name is called.",
    "選項": [
      "確認林是否在場 / 請林交作業 / 問林住哪裡",
      "确认林是否在场 / 请林交作业 / 问林住在哪里",
      "Check whether Lin is present / Ask Lin to submit homework / Ask where Lin lives"
    ]
  },
  "source_path": "scenes-jp-student-01/learner-state-v5.json",
  "source_sha256": "06c075d35239ab82b3518a2ee8256e7e51894cdf7c4d52e46f50dd396203f417",
  "version_sha256": "871878e8871c55f7f456c0d21c017c231a544701b9cc10166bf7091f708c2542"
}
```
## university-class.handouts

```json
{
  "audio": [
    {
      "label": "p1 プリントを後ろに回してください。",
      "path": "scenes-jp-student-01/media-v1/audio/university-class.handouts.p1.mp3",
      "sha256": "93d0bace95980adfde5e718fc4bf72ad916f8fd10db467ad26e30ed3fb53981c",
      "transcript_verified": "プリントを後ろに回してください。",
      "url": "/media/93d0bace95980adfde5e718fc4bf72ad916f8fd10db467ad26e30ed3fb53981c"
    },
    {
      "label": "p2 このプリントを後ろの人に回してください。",
      "path": "scenes-jp-student-01/media-v1/audio/university-class.handouts.p2.mp3",
      "sha256": "0809d6fbf994cb73b7d75ad919994db16e8bb7bedea6e79b7be96a3eb3f34f08",
      "transcript_verified": "このプリントを後ろの人に回してください。",
      "url": "/media/0809d6fbf994cb73b7d75ad919994db16e8bb7bedea6e79b7be96a3eb3f34f08"
    },
    {
      "label": "p3 講義のプリントを後ろへ回してください。",
      "path": "scenes-jp-student-01/media-v1/audio/university-class.handouts.p3.mp3",
      "sha256": "1d4fc11e50d30184179c014dad16e66f4cf9096b7ffe45863e1cffa3d148b446",
      "transcript_verified": "講義のプリントを後ろへ回してください。",
      "url": "/media/1d4fc11e50d30184179c014dad16e66f4cf9096b7ffe45863e1cffa3d148b446"
    }
  ],
  "batch": "scenes-jp-student-01",
  "candidate_revision": {
    "independent_review_sha256": "80e3bc721fabd3e65d37b9f49c27d63527eb35adf2a98f486e187ba4fa51e87d",
    "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/candidates.json",
    "sha256": "4c448e704b0af7db735c66d906dabe902b53adccbd0d978df75d83d5e0877f63",
    "source_version_sha256": "9213d9e108c55d73d089bcb69feb2adaae2d17c71ca72090fa1e95c9b0a94f17"
  },
  "context": {
    "en": "You sit in the middle of a row, holding handouts.",
    "zh-Hans": "你坐在一排学生中间，手上拿着讲义。",
    "zh-Hant": "你坐在一排學生中間，手上拿著講義。"
  },
  "disabled": false,
  "id": "university-class.handouts",
  "images": [
    {
      "alt": "教室座位。你坐在一排學生中間，手上拿著講義。",
      "label": "題前 zh-Hant",
      "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/university-class.handouts.before.zh-Hant.svg",
      "sha256": "aed0c9c20f93d3b49259e2270e84d5f917c4aa9916d318b6500b1bcabd8cffad",
      "url": "/media/aed0c9c20f93d3b49259e2270e84d5f917c4aa9916d318b6500b1bcabd8cffad"
    },
    {
      "alt": "教室座位。把講義傳給後方的同學。",
      "label": "答後 zh-Hant",
      "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/university-class.handouts.after.zh-Hant.svg",
      "sha256": "f019262a6c6d9d5bebd53de6bfabfeccaba3f9cad12a7166cab92132b1ec6f6f",
      "url": "/media/f019262a6c6d9d5bebd53de6bfabfeccaba3f9cad12a7166cab92132b1ec6f6f"
    },
    {
      "alt": "教室座位。你坐在一排学生中间，手上拿着讲义。",
      "label": "題前 zh-Hans",
      "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/university-class.handouts.before.zh-Hans.svg",
      "sha256": "be52d6d1ceb076f8953dfcca206e85386fb7278f101f05d4b53ecbb713b44f9b",
      "url": "/media/be52d6d1ceb076f8953dfcca206e85386fb7278f101f05d4b53ecbb713b44f9b"
    },
    {
      "alt": "教室座位。把讲义传给后方的同学。",
      "label": "答後 zh-Hans",
      "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/university-class.handouts.after.zh-Hans.svg",
      "sha256": "161e902bc8b15a12063ebca47d4488333874bcb75f0a91543d3abf1ac7811514",
      "url": "/media/161e902bc8b15a12063ebca47d4488333874bcb75f0a91543d3abf1ac7811514"
    },
    {
      "alt": "Classroom seating。You sit in the middle of a row, holding handouts.",
      "label": "題前 en",
      "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/university-class.handouts.before.en.svg",
      "sha256": "266d2a84ed28802f179c9736101ce27696d005cdf62276ebc3ffb43fc1fbe779",
      "url": "/media/266d2a84ed28802f179c9736101ce27696d005cdf62276ebc3ffb43fc1fbe779"
    },
    {
      "alt": "Classroom seating。Pass the handouts to the student behind you.",
      "label": "答後 en",
      "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/university-class.handouts.after.en.svg",
      "sha256": "ddd0f1847a77e63fcc305666641e00c548eb1cd3a2fcad16276002c2047434e1",
      "url": "/media/ddd0f1847a77e63fcc305666641e00c548eb1cd3a2fcad16276002c2047434e1"
    }
  ],
  "review_text": {
    "三種問法": [
      "プリントを後ろに回してください。",
      "このプリントを後ろの人に回してください。",
      "講義のプリントを後ろへ回してください。"
    ],
    "原題資料": {
      "三種問法": "プリントを後ろに回してください。／このプリントを後ろの人に回してください。／講義のプリントを後ろへ回してください。",
      "回應": "將講義傳給後方",
      "解說": "講義往後傳。／讲义向后传。／Pass the handouts to the people behind you.",
      "選項": [
        "講義往後傳 / 講義交回前面 / 把講義收進包裡",
        "讲义往后传 / 讲义交回前面 / 把讲义收进包里",
        "Pass the handouts back / Return them to the front / Put them in your bag"
      ]
    },
    "答後個案與回應": {
      "en": {
        "action": "Pass the handouts to the student behind you.",
        "after_example": "Pass the handouts to the student behind you.",
        "before": "You sit in the middle of a row, holding handouts.",
        "correct_feedback": "Pass the handouts to the people behind you.",
        "original_context": "You are at the front of a row, holding handouts.",
        "response": ""
      },
      "zh-Hans": {
        "action": "把讲义传给后方的同学。",
        "after_example": "把讲义传给后方的同学。",
        "before": "你坐在一排学生中间，手上拿着讲义。",
        "correct_feedback": "讲义向后传。",
        "original_context": "你坐在一排学生的前方，拿着讲义。",
        "response": ""
      },
      "zh-Hant": {
        "action": "把講義傳給後方的同學。",
        "after_example": "把講義傳給後方的同學。",
        "before": "你坐在一排學生中間，手上拿著講義。",
        "correct_feedback": "講義往後傳。",
        "original_context": "你坐在一排學生的前方，拿著講義。",
        "response": ""
      }
    },
    "解說": {
      "en": "Pass the handouts to the people behind you.",
      "zh-Hans": "讲义向后传。",
      "zh-Hant": "講義往後傳。"
    },
    "選項": [
      "講義往後傳 / 講義交回前面 / 把講義收進包裡",
      "讲义往后传 / 讲义交回前面 / 把讲义收进包里",
      "Pass the handouts back / Return them to the front / Put them in your bag"
    ]
  },
  "source_path": "scenes-jp-student-01/learner-state-v5.json",
  "source_sha256": "06c075d35239ab82b3518a2ee8256e7e51894cdf7c4d52e46f50dd396203f417",
  "version_sha256": "695cfc3076c92cfb75a4cc6e3d31d9adcae5f09a3d919e9255bd6f4e4aa75713"
}
```
## university-class.page

```json
{
  "audio": [
    {
      "label": "p1 十二ページを開いてください。",
      "path": "scenes-jp-student-01/media-v1/audio/university-class.page.p1.mp3",
      "sha256": "b24599598bdd47c9db8f0f8540159fa97af6bc9aca4232e34e4d128a3695f72c",
      "transcript_verified": "十二ページを開いてください。",
      "url": "/media/b24599598bdd47c9db8f0f8540159fa97af6bc9aca4232e34e4d128a3695f72c"
    },
    {
      "label": "p2 十二ページを開けてください。",
      "path": "scenes-jp-student-01/media-v1/audio/university-class.page.p2.mp3",
      "sha256": "91ac31682d6b9faff7fa855164ef9c98f70fa1ab778862adc2f9600f43e2cd67",
      "transcript_verified": "十二ページを開けてください。",
      "url": "/media/91ac31682d6b9faff7fa855164ef9c98f70fa1ab778862adc2f9600f43e2cd67"
    },
    {
      "label": "p3 教科書の十二ページを開きましょう。",
      "path": "scenes-jp-student-01/media-v1/audio/university-class.page.p3.mp3",
      "sha256": "c649f94e71d210cfbf041be128bbda73cc0470c6a6fa7a4d429cccf49c238ebf",
      "transcript_verified": "教科書の十二ページを開きましょう。",
      "url": "/media/c649f94e71d210cfbf041be128bbda73cc0470c6a6fa7a4d429cccf49c238ebf"
    }
  ],
  "batch": "scenes-jp-student-01",
  "context": {
    "en": {
      "before": "Your textbook is closed.",
      "correct_feedback": "Open to page twelve.",
      "correct_feedback_after_incorrect": "Open to page twelve.",
      "incorrect_prefix": "Not quite.",
      "prompt": "Listen and select the meaning."
    },
    "zh-Hans": {
      "before": "你的课本合着。",
      "correct_feedback": "翻到第十二页。",
      "correct_feedback_after_incorrect": "翻到第十二页。",
      "incorrect_prefix": "这次未答对。",
      "prompt": "听对方的话，选出意思。"
    },
    "zh-Hant": {
      "before": "你的課本合著。",
      "correct_feedback": "翻到第十二頁。",
      "correct_feedback_after_incorrect": "翻到第十二頁。",
      "incorrect_prefix": "這次未答對。",
      "prompt": "聽對方的話，選出意思。"
    }
  },
  "disabled": false,
  "id": "university-class.page",
  "images": [
    {
      "label": "題前場景示意",
      "path": "scenes-jp-student-01/media-v1/visuals/university-class.svg",
      "sha256": "f0e965d96bcb6f2cdb7e8289f77b57d62a8500e2471e2e6e7ad3ca7367222e2f",
      "url": "/media/f0e965d96bcb6f2cdb7e8289f77b57d62a8500e2471e2e6e7ad3ca7367222e2f"
    },
    {
      "label": "答後 zh-Hant",
      "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.page.zh-Hant.svg",
      "sha256": "7eb7c61657c71d11a41e7759555eeeb4ad4dd9dc44991f65e58a250cc0b842b8",
      "url": "/media/7eb7c61657c71d11a41e7759555eeeb4ad4dd9dc44991f65e58a250cc0b842b8"
    },
    {
      "label": "答後 zh-Hans",
      "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.page.zh-Hans.svg",
      "sha256": "492dd0182c926f3abd88cdd5a531faaa5914190c0ac357b6110bc3dab01f7c63",
      "url": "/media/492dd0182c926f3abd88cdd5a531faaa5914190c0ac357b6110bc3dab01f7c63"
    },
    {
      "label": "答後 en",
      "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.page.en.svg",
      "sha256": "c769c02c7322bf6462f39d68d0ee8cf6f7351a3fce9d4846359585cfa5cee94e",
      "url": "/media/c769c02c7322bf6462f39d68d0ee8cf6f7351a3fce9d4846359585cfa5cee94e"
    }
  ],
  "review_text": {
    "三種問法": "十二ページを開いてください。／十二ページを開けてください。／教科書の十二ページを開きましょう。",
    "回應": "打開第十二頁",
    "解說": "翻到第十二頁。／翻到第十二页。／Open to page twelve.",
    "選項": [
      "翻開第十二頁 / 翻開第二頁 / 翻開第二十頁",
      "打开第十二页 / 打开第二页 / 打开第二十页",
      "Open page twelve / Open page two / Open page twenty"
    ]
  },
  "source_path": "scenes-jp-student-01/learner-state-v5.json",
  "source_sha256": "06c075d35239ab82b3518a2ee8256e7e51894cdf7c4d52e46f50dd396203f417",
  "version_sha256": "75de1dbac65a08c2819c9c405ad194cb205154bcfd735fec7a222c9b541915eb"
}
```
## university-class.pairs

```json
{
  "audio": [
    {
      "label": "p1 二人一組になってください。",
      "path": "scenes-jp-student-01/media-v1/audio/university-class.pairs.p1.mp3",
      "sha256": "9dbd029fbf0c547dce2773457843450a8b6405e8971367655a2f0b9c105ca493",
      "transcript_verified": "二人一組になってください。",
      "url": "/media/9dbd029fbf0c547dce2773457843450a8b6405e8971367655a2f0b9c105ca493"
    },
    {
      "label": "p2 二人ずつ組んでください。",
      "path": "scenes-jp-student-01/media-v1/audio/university-class.pairs.p2.mp3",
      "sha256": "990f78709cae919c0554f30bf790ba07571257a08ccd4b6791420420dc74d8dd",
      "transcript_verified": "二人ずつ組んでください。",
      "url": "/media/990f78709cae919c0554f30bf790ba07571257a08ccd4b6791420420dc74d8dd"
    },
    {
      "label": "p3 二人でペアを作ってください。",
      "path": "scenes-jp-student-01/media-v1/audio/university-class.pairs.p3.mp3",
      "sha256": "7f46432cc3d8af88d5d24da247373be16856d465300e9cbae800b541f9e9d72d",
      "transcript_verified": "二人でペアを作ってください。",
      "url": "/media/7f46432cc3d8af88d5d24da247373be16856d465300e9cbae800b541f9e9d72d"
    }
  ],
  "batch": "scenes-jp-student-01",
  "context": {
    "en": {
      "before": "The teacher is about to arrange an activity.",
      "correct_feedback": "Work in pairs.",
      "correct_feedback_after_incorrect": "Work in pairs.",
      "incorrect_prefix": "Not quite.",
      "prompt": "Listen and select the meaning."
    },
    "zh-Hans": {
      "before": "老师准备安排课堂活动。",
      "correct_feedback": "两人一组。",
      "correct_feedback_after_incorrect": "两人一组。",
      "incorrect_prefix": "这次未答对。",
      "prompt": "听对方的话，选出意思。"
    },
    "zh-Hant": {
      "before": "老師準備安排課堂活動。",
      "correct_feedback": "兩人一組。",
      "correct_feedback_after_incorrect": "兩人一組。",
      "incorrect_prefix": "這次未答對。",
      "prompt": "聽對方的話，選出意思。"
    }
  },
  "disabled": false,
  "id": "university-class.pairs",
  "images": [
    {
      "label": "題前場景示意",
      "path": "scenes-jp-student-01/media-v1/visuals/university-class.svg",
      "sha256": "f0e965d96bcb6f2cdb7e8289f77b57d62a8500e2471e2e6e7ad3ca7367222e2f",
      "url": "/media/f0e965d96bcb6f2cdb7e8289f77b57d62a8500e2471e2e6e7ad3ca7367222e2f"
    },
    {
      "label": "答後 zh-Hant",
      "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.pairs.zh-Hant.svg",
      "sha256": "24dbe8a798a394946454fe8fa4e84fd63bb8f182b51ef5eafcef76b0b7298f23",
      "url": "/media/24dbe8a798a394946454fe8fa4e84fd63bb8f182b51ef5eafcef76b0b7298f23"
    },
    {
      "label": "答後 zh-Hans",
      "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.pairs.zh-Hans.svg",
      "sha256": "9e3fa81c09d954a905b4865abd7895a2fda3f66dd08680c8e800e98ebf61e971",
      "url": "/media/9e3fa81c09d954a905b4865abd7895a2fda3f66dd08680c8e800e98ebf61e971"
    },
    {
      "label": "答後 en",
      "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.pairs.en.svg",
      "sha256": "d55deb665bed890fc3ea53fe671ba0f0f6fc05d5652a9d474a1cd7ef7f65612c",
      "url": "/media/d55deb665bed890fc3ea53fe671ba0f0f6fc05d5652a9d474a1cd7ef7f65612c"
    }
  ],
  "review_text": {
    "三種問法": "二人一組になってください。／二人ずつ組んでください。／二人でペアを作ってください。",
    "回應": "兩人組隊",
    "解說": "兩人一組。／两人一组。／Work in pairs.",
    "選項": [
      "兩人一組 / 三人一組 / 各自完成",
      "两人一组 / 三人一组 / 各自完成",
      "Work in pairs / Work in threes / Work alone"
    ]
  },
  "source_path": "scenes-jp-student-01/learner-state-v5.json",
  "source_sha256": "06c075d35239ab82b3518a2ee8256e7e51894cdf7c4d52e46f50dd396203f417",
  "version_sha256": "f4f727ebec09b0c664a227088c4aeb7d97d9cbc0a0fc98b29b9a00d5014c2902"
}
```
## university-class.submission

```json
{
  "audio": [
    {
      "label": "p1 レポートは金曜日の午後五時までにポータルに出してください。",
      "path": "scenes-jp-student-01/media-v1/audio/university-class.submission.p1.mp3",
      "sha256": "99d5ca653e8faedecba745b582ab4532237c543ba5184dc45104b643b15e1789",
      "transcript_verified": "レポートは金曜日の午後五時までにポータルに出してください。",
      "url": "/media/99d5ca653e8faedecba745b582ab4532237c543ba5184dc45104b643b15e1789"
    },
    {
      "label": "p2 金曜の午後五時までにポータルからレポートを提出してください。",
      "path": "scenes-jp-student-01/media-v1/audio/university-class.submission.p2.mp3",
      "sha256": "23638d5e999d84ea97dd3a0233346ff8ad931b5bcf0dad352c0030c4bf7e2d18",
      "transcript_verified": "金曜の午後五時までにポータルからレポートを提出してください。",
      "url": "/media/23638d5e999d84ea97dd3a0233346ff8ad931b5bcf0dad352c0030c4bf7e2d18"
    },
    {
      "label": "p3 レポートをポータルで金曜日の午後五時までに提出してください。",
      "path": "scenes-jp-student-01/media-v1/audio/university-class.submission.p3.mp3",
      "sha256": "81b39d0b892d9af5d1ba8ffccc2c9d893e5915001b6f6d79f3afdaaec6a91877",
      "transcript_verified": "レポートをポータルで金曜日の午後五時までに提出してください。",
      "url": "/media/81b39d0b892d9af5d1ba8ffccc2c9d893e5915001b6f6d79f3afdaaec6a91877"
    },
    {
      "label": "response 金曜日の午後五時までにポータルですね。",
      "path": "scenes-jp-student-01/media-v1/audio/university-class.submission.response.mp3",
      "sha256": "4b3f228f53684d9abba5b684b04814a0602a04cf4504814c0deab249a0b513eb",
      "transcript_verified": "金曜日の午後五時までにポータルですね。",
      "url": "/media/4b3f228f53684d9abba5b684b04814a0602a04cf4504814c0deab249a0b513eb"
    }
  ],
  "batch": "scenes-jp-student-01",
  "context": {
    "en": {
      "before": "You are preparing to submit a report; listen for the deadline and submission method.",
      "correct_feedback": "Submit the report through the portal by Friday at 5 p.m.",
      "correct_feedback_after_incorrect": "Submit the report through the portal by Friday at 5 p.m.",
      "incorrect_prefix": "Not quite.",
      "prompt": "Listen and select the meaning."
    },
    "zh-Hans": {
      "before": "你准备提交报告；请听截止时间和渠道。",
      "correct_feedback": "在 portal 于周五下午五点前交报告。",
      "correct_feedback_after_incorrect": "在 portal 于周五下午五点前交报告。",
      "incorrect_prefix": "这次未答对。",
      "prompt": "听对方的话，选出意思。"
    },
    "zh-Hant": {
      "before": "你準備提交報告；請聽截止時間與管道。",
      "correct_feedback": "在 portal 於週五下午五點前交報告。",
      "correct_feedback_after_incorrect": "在 portal 於週五下午五點前交報告。",
      "incorrect_prefix": "這次未答對。",
      "prompt": "聽對方的話，選出意思。"
    }
  },
  "disabled": false,
  "id": "university-class.submission",
  "images": [
    {
      "label": "題前場景示意",
      "path": "scenes-jp-student-01/media-v1/visuals/university-class.svg",
      "sha256": "f0e965d96bcb6f2cdb7e8289f77b57d62a8500e2471e2e6e7ad3ca7367222e2f",
      "url": "/media/f0e965d96bcb6f2cdb7e8289f77b57d62a8500e2471e2e6e7ad3ca7367222e2f"
    },
    {
      "label": "答後 zh-Hant",
      "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.submission.zh-Hant.svg",
      "sha256": "8c3b4b06a0e5b0354352b864547c3672f8a2695331ace54644217669f38b9908",
      "url": "/media/8c3b4b06a0e5b0354352b864547c3672f8a2695331ace54644217669f38b9908"
    },
    {
      "label": "答後 zh-Hans",
      "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.submission.zh-Hans.svg",
      "sha256": "c6b5a2bfd82ae4094ef00c639132fbc3f0666e97a2d16e04250025e4d5cdc28d",
      "url": "/media/c6b5a2bfd82ae4094ef00c639132fbc3f0666e97a2d16e04250025e4d5cdc28d"
    },
    {
      "label": "答後 en",
      "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.submission.en.svg",
      "sha256": "fafe575df60846439fdedd7b94a884d188cbf1d6eee7089dd005f8e5b5ac0a7c",
      "url": "/media/fafe575df60846439fdedd7b94a884d188cbf1d6eee7089dd005f8e5b5ac0a7c"
    }
  ],
  "review_text": {
    "三種問法": "レポートは金曜日の午後五時までにポータルに出してください。／金曜の午後五時までにポータルからレポートを提出してください。／レポートをポータルで金曜日の午後五時までに提出してください。",
    "回應": "金曜日の午後五時までにポータルですね。",
    "解說": "在 portal 於週五下午五點前交報告。／在 portal 于周五下午五点前交报告。／Submit the report through the portal by Friday at 5 p.m.",
    "選項": [
      "週五下午五點前交到 portal / 週四下午五點前寄 email / 週五早上五點交紙本",
      "周五下午五点前交到 portal / 周四下午五点前发邮件 / 周五早上五点交纸本",
      "Submit through the portal by Friday 5 p.m. / Email by Thursday 5 p.m. / Hand in paper by Friday 5 a.m."
    ]
  },
  "source_path": "scenes-jp-student-01/learner-state-v5.json",
  "source_sha256": "06c075d35239ab82b3518a2ee8256e7e51894cdf7c4d52e46f50dd396203f417",
  "version_sha256": "de4a13f1e87fe0f4976d97d1686490b4ac8d9315d73a749fcf720ac2cc24539f"
}
```
## university-class.questions

```json
{
  "audio": [
    {
      "label": "p1 質問は授業の後でお願いします。",
      "path": "scenes-jp-student-01/media-v1/audio/university-class.questions.p1.mp3",
      "sha256": "dae762f80dea15e21f394b86232b686c116f4134fbc95bd4e613c8a58b5dd066",
      "transcript_verified": "質問は授業の後でお願いします。",
      "url": "/media/dae762f80dea15e21f394b86232b686c116f4134fbc95bd4e613c8a58b5dd066"
    },
    {
      "label": "p2 質問は授業が終わってから聞いてください。",
      "path": "scenes-jp-student-01/media-v1/audio/university-class.questions.p2.mp3",
      "sha256": "a6c2332c3f0c75b140f9ea82728092787b641640a99ddafb876b2c9999e40dd9",
      "transcript_verified": "質問は授業が終わってから聞いてください。",
      "url": "/media/a6c2332c3f0c75b140f9ea82728092787b641640a99ddafb876b2c9999e40dd9"
    },
    {
      "label": "p3 質問があれば、授業後にお願いします。",
      "path": "scenes-jp-student-01/media-v1/audio/university-class.questions.p3.mp3",
      "sha256": "e6df29b465fd88ac934c11f76035dea459b0300f02bc95166093e9603a153096",
      "transcript_verified": "質問があれば、授業後にお願いします。",
      "url": "/media/e6df29b465fd88ac934c11f76035dea459b0300f02bc95166093e9603a153096"
    },
    {
      "label": "response わかりました。",
      "path": "scenes-jp-student-01/media-v1/audio/university-class.questions.response.mp3",
      "sha256": "37df284abb88e89e15b3680f2ff31338fdcb35aca60f023cf534e93fe67c658f",
      "transcript_verified": "わかりました。",
      "url": "/media/37df284abb88e89e15b3680f2ff31338fdcb35aca60f023cf534e93fe67c658f"
    }
  ],
  "batch": "scenes-jp-student-01",
  "context": {
    "en": {
      "before": "You have a question for the teacher.",
      "correct_feedback": "Ask questions after class.",
      "correct_feedback_after_incorrect": "Ask questions after class.",
      "incorrect_prefix": "Not quite.",
      "prompt": "Listen and select the meaning."
    },
    "zh-Hans": {
      "before": "你有一个想问老师的问题。",
      "correct_feedback": "有问题课后再问。",
      "correct_feedback_after_incorrect": "有问题课后再问。",
      "incorrect_prefix": "这次未答对。",
      "prompt": "听对方的话，选出意思。"
    },
    "zh-Hant": {
      "before": "你有一個想問老師的問題。",
      "correct_feedback": "有問題課後再問。",
      "correct_feedback_after_incorrect": "有問題課後再問。",
      "incorrect_prefix": "這次未答對。",
      "prompt": "聽對方的話，選出意思。"
    }
  },
  "disabled": false,
  "id": "university-class.questions",
  "images": [
    {
      "label": "題前場景示意",
      "path": "scenes-jp-student-01/media-v1/visuals/university-class.svg",
      "sha256": "f0e965d96bcb6f2cdb7e8289f77b57d62a8500e2471e2e6e7ad3ca7367222e2f",
      "url": "/media/f0e965d96bcb6f2cdb7e8289f77b57d62a8500e2471e2e6e7ad3ca7367222e2f"
    },
    {
      "label": "答後 zh-Hant",
      "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.questions.zh-Hant.svg",
      "sha256": "8a72ec733b22f0213f1a1c8384bf48c0dcc95a2527d3553446c0134b65829704",
      "url": "/media/8a72ec733b22f0213f1a1c8384bf48c0dcc95a2527d3553446c0134b65829704"
    },
    {
      "label": "答後 zh-Hans",
      "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.questions.zh-Hans.svg",
      "sha256": "e00a18e648e4d2d4c9c5820744d851bffb50d37f29b0a1ae5183624e11c78606",
      "url": "/media/e00a18e648e4d2d4c9c5820744d851bffb50d37f29b0a1ae5183624e11c78606"
    },
    {
      "label": "答後 en",
      "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.questions.en.svg",
      "sha256": "459f149549e62c6b2a29f04331ebddd78243128aba1f7dab4c8923c23191354d",
      "url": "/media/459f149549e62c6b2a29f04331ebddd78243128aba1f7dab4c8923c23191354d"
    }
  ],
  "review_text": {
    "三種問法": "質問は授業の後でお願いします。／質問は授業が終わってから聞いてください。／質問があれば、授業後にお願いします。",
    "回應": "わかりました。",
    "解說": "有問題課後再問。／有问题课后再问。／Ask questions after class.",
    "選項": [
      "課後提問 / 現在提問 / 不可提問",
      "课后提问 / 现在提问 / 不可提问",
      "Ask after class / Ask now / Do not ask questions"
    ]
  },
  "source_path": "scenes-jp-student-01/learner-state-v5.json",
  "source_sha256": "06c075d35239ab82b3518a2ee8256e7e51894cdf7c4d52e46f50dd396203f417",
  "version_sha256": "f7fd43c7aaefcb4859f4ed114f723ee0247d83515af8c4bf5bcf83c194d63431"
}
```

## 日本實景：同版題級使用者收件

下列依原始使用者匯出、固定來源頁 data 與 manifest 對齊題目 ID、版本及 source_version，逐筆保留原文字、媒體引用及資產 SHA；收件 SHA `d759898e308be41baaa252de76a6791063d60acc6cb76dd400c6d004c0742083`。此為當時題級可採用，不推定每種語言或音段逐一審查、已複製圖片、UI 或正式整合。答後材料不得提前顯示；如上方另有較新已採用版本，以較新具體決定為準，不能用此歷史實景覆蓋。各場後續候選／決定仍需逐一核對。

```json
[
  {
    "decision": {
      "review_file": "tuji-jp-university-class-realistic-v3-review.json",
      "review_sha256": "eaded8975e966162e02ef19b55d88066d054f039a7e53eceda37a8a808f61fb4",
      "manifest": "docs/content/scenes-three-audiences/jp-university-class-realistic-v3-2026-12-04/manifest.json",
      "manifest_sha256": "e9cea344036a1b45b753a26123f77e2dacef8daa62c90c4dfc4cfae77c707f18",
      "question_id": "university-class.roll-call",
      "version_sha256": "5fb8cb80dd6f3f7e09b5762d14733da07ede174473a2459a51bfbc6ee9611c4c",
      "source_version": "871878e8871c55f7f456c0d21c017c231a544701b9cc10166bf7091f708c2542",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "university-class.roll-call",
      "batch": "scenes-jp-student-01",
      "context": {
        "en": {
          "before": "Your name is Lin.",
          "correct_feedback": "Answer when your name is called.",
          "correct_feedback_after_incorrect": "Answer when your name is called.",
          "incorrect_prefix": "Not quite.",
          "prompt": "Listen and select the meaning."
        },
        "zh-Hans": {
          "before": "你是林同学。",
          "correct_feedback": "听到自己名字时回应在。",
          "correct_feedback_after_incorrect": "听到自己名字时回应在。",
          "incorrect_prefix": "这次未答对。",
          "prompt": "听对方的话，选出意思。"
        },
        "zh-Hant": {
          "before": "你是林同學。",
          "correct_feedback": "聽到自己名字時回應在。",
          "correct_feedback_after_incorrect": "聽到自己名字時回應在。",
          "incorrect_prefix": "這次未答對。",
          "prompt": "聽對方的話，選出意思。"
        }
      },
      "audio": [
        {
          "label": "p1 林さん、いますか。",
          "path": "scenes-jp-student-01/media-v1/audio/university-class.roll-call.p1.mp3",
          "sha256": "71663369420cf7f3d9465c128800641bf6eff56efa67ceb6c9b28c83ebaba0fb",
          "transcript_verified": "林さん、いますか。",
          "url": "/media/71663369420cf7f3d9465c128800641bf6eff56efa67ceb6c9b28c83ebaba0fb"
        },
        {
          "label": "p2 林さん、出席していますか。",
          "path": "scenes-jp-student-01/media-v1/audio/university-class.roll-call.p2.mp3",
          "sha256": "e3f2f037083576669c49836d03a1d28adbcba3c6927b82299aad1b4c253935e8",
          "transcript_verified": "林さん、出席していますか。",
          "url": "/media/e3f2f037083576669c49836d03a1d28adbcba3c6927b82299aad1b4c253935e8"
        },
        {
          "label": "p3 林さん、来ていますか。",
          "path": "scenes-jp-student-01/media-v1/audio/university-class.roll-call.p3.mp3",
          "sha256": "50f67e441aeabec3edb9e32d4b7cd2dfbec51ab8608491fcdb0b92e29f3ab0cc",
          "transcript_verified": "林さん、来ていますか。",
          "url": "/media/50f67e441aeabec3edb9e32d4b7cd2dfbec51ab8608491fcdb0b92e29f3ab0cc"
        },
        {
          "label": "response はい、います。",
          "path": "scenes-jp-student-01/media-v1/audio/university-class.roll-call.response.mp3",
          "sha256": "3b90e952800f045845f491f420f957a93eb02ccf2ef28ab51c6c5b7e4634c7bf",
          "transcript_verified": "はい、います。",
          "url": "/media/3b90e952800f045845f491f420f957a93eb02ccf2ef28ab51c6c5b7e4634c7bf"
        }
      ],
      "review_text": {
        "三種問法": "林さん、いますか。／林さん、出席していますか。／林さん、来ていますか。",
        "回應": "はい、います。",
        "解說": "聽到自己名字時回應在。／听到自己名字时回应在。／Answer when your name is called.",
        "選項": [
          "確認林是否在場 / 請林交作業 / 問林住哪裡",
          "确认林是否在场 / 请林交作业 / 问林住在哪里",
          "Check whether Lin is present / Ask Lin to submit homework / Ask where Lin lives"
        ]
      },
      "warning": null,
      "source_version": "871878e8871c55f7f456c0d21c017c231a544701b9cc10166bf7091f708c2542",
      "version_sha256": "5fb8cb80dd6f3f7e09b5762d14733da07ede174473a2459a51bfbc6ee9611c4c"
    },
    "data_sha256": "5bd1c8d079137347ab52b9ba4de3861770301a1e884be928996722e7100b7b0b",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "3bea6c6f1be6e47604ea039ca60429de3490a3361d590e31c02346238d84c885",
      "handouts.png": "1444d8feefeb0e9c2c94e3a2972285d560501bbe08db41588b06bcbb7f2a62d0",
      "index.html": "a22a359ed05aea16e1baccc893a0618104ced5062af9a0ea75ed85283e6278ff",
      "app.js": "e6a049be4c8c06cd15a433bde58426f149504e63bf4afa75a6b17ed313d55811",
      "data.json": "5bd1c8d079137347ab52b9ba4de3861770301a1e884be928996722e7100b7b0b"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-university-class-realistic-v3-review.json",
      "review_sha256": "eaded8975e966162e02ef19b55d88066d054f039a7e53eceda37a8a808f61fb4",
      "manifest": "docs/content/scenes-three-audiences/jp-university-class-realistic-v3-2026-12-04/manifest.json",
      "manifest_sha256": "e9cea344036a1b45b753a26123f77e2dacef8daa62c90c4dfc4cfae77c707f18",
      "question_id": "university-class.handouts",
      "version_sha256": "4443c8656605b86c8d4852359146edee2e2d9300c868391a02f348b83df756f7",
      "source_version": "695cfc3076c92cfb75a4cc6e3d31d9adcae5f09a3d919e9255bd6f4e4aa75713",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "university-class.handouts",
      "batch": "scenes-jp-student-01",
      "context": {
        "en": "You sit in the middle of a row, holding handouts.",
        "zh-Hans": "你坐在一排学生中间，手上拿着讲义。",
        "zh-Hant": "你坐在一排學生中間，手上拿著講義。"
      },
      "audio": [
        {
          "label": "p1 プリントを後ろに回してください。",
          "path": "scenes-jp-student-01/media-v1/audio/university-class.handouts.p1.mp3",
          "sha256": "93d0bace95980adfde5e718fc4bf72ad916f8fd10db467ad26e30ed3fb53981c",
          "transcript_verified": "プリントを後ろに回してください。",
          "url": "/media/93d0bace95980adfde5e718fc4bf72ad916f8fd10db467ad26e30ed3fb53981c"
        },
        {
          "label": "p2 このプリントを後ろの人に回してください。",
          "path": "scenes-jp-student-01/media-v1/audio/university-class.handouts.p2.mp3",
          "sha256": "0809d6fbf994cb73b7d75ad919994db16e8bb7bedea6e79b7be96a3eb3f34f08",
          "transcript_verified": "このプリントを後ろの人に回してください。",
          "url": "/media/0809d6fbf994cb73b7d75ad919994db16e8bb7bedea6e79b7be96a3eb3f34f08"
        },
        {
          "label": "p3 講義のプリントを後ろへ回してください。",
          "path": "scenes-jp-student-01/media-v1/audio/university-class.handouts.p3.mp3",
          "sha256": "1d4fc11e50d30184179c014dad16e66f4cf9096b7ffe45863e1cffa3d148b446",
          "transcript_verified": "講義のプリントを後ろへ回してください。",
          "url": "/media/1d4fc11e50d30184179c014dad16e66f4cf9096b7ffe45863e1cffa3d148b446"
        }
      ],
      "review_text": {
        "三種問法": [
          "プリントを後ろに回してください。",
          "このプリントを後ろの人に回してください。",
          "講義のプリントを後ろへ回してください。"
        ],
        "原題資料": {
          "三種問法": "プリントを後ろに回してください。／このプリントを後ろの人に回してください。／講義のプリントを後ろへ回してください。",
          "回應": "將講義傳給後方",
          "解說": "講義往後傳。／讲义向后传。／Pass the handouts to the people behind you.",
          "選項": [
            "講義往後傳 / 講義交回前面 / 把講義收進包裡",
            "讲义往后传 / 讲义交回前面 / 把讲义收进包里",
            "Pass the handouts back / Return them to the front / Put them in your bag"
          ]
        },
        "答後個案與回應": {
          "en": {
            "action": "Pass the handouts to the student behind you.",
            "after_example": "Pass the handouts to the student behind you.",
            "before": "You sit in the middle of a row, holding handouts.",
            "correct_feedback": "Pass the handouts to the people behind you.",
            "original_context": "You are at the front of a row, holding handouts.",
            "response": ""
          },
          "zh-Hans": {
            "action": "把讲义传给后方的同学。",
            "after_example": "把讲义传给后方的同学。",
            "before": "你坐在一排学生中间，手上拿着讲义。",
            "correct_feedback": "讲义向后传。",
            "original_context": "你坐在一排学生的前方，拿着讲义。",
            "response": ""
          },
          "zh-Hant": {
            "action": "把講義傳給後方的同學。",
            "after_example": "把講義傳給後方的同學。",
            "before": "你坐在一排學生中間，手上拿著講義。",
            "correct_feedback": "講義往後傳。",
            "original_context": "你坐在一排學生的前方，拿著講義。",
            "response": ""
          }
        },
        "解說": {
          "en": "Pass the handouts to the people behind you.",
          "zh-Hans": "讲义向后传。",
          "zh-Hant": "講義往後傳。"
        },
        "選項": [
          "講義往後傳 / 講義交回前面 / 把講義收進包裡",
          "讲义往后传 / 讲义交回前面 / 把讲义收进包里",
          "Pass the handouts back / Return them to the front / Put them in your bag"
        ]
      },
      "warning": null,
      "source_version": "695cfc3076c92cfb75a4cc6e3d31d9adcae5f09a3d919e9255bd6f4e4aa75713",
      "version_sha256": "4443c8656605b86c8d4852359146edee2e2d9300c868391a02f348b83df756f7"
    },
    "data_sha256": "5bd1c8d079137347ab52b9ba4de3861770301a1e884be928996722e7100b7b0b",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "3bea6c6f1be6e47604ea039ca60429de3490a3361d590e31c02346238d84c885",
      "handouts.png": "1444d8feefeb0e9c2c94e3a2972285d560501bbe08db41588b06bcbb7f2a62d0",
      "index.html": "a22a359ed05aea16e1baccc893a0618104ced5062af9a0ea75ed85283e6278ff",
      "app.js": "e6a049be4c8c06cd15a433bde58426f149504e63bf4afa75a6b17ed313d55811",
      "data.json": "5bd1c8d079137347ab52b9ba4de3861770301a1e884be928996722e7100b7b0b"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-university-class-realistic-v3-review.json",
      "review_sha256": "eaded8975e966162e02ef19b55d88066d054f039a7e53eceda37a8a808f61fb4",
      "manifest": "docs/content/scenes-three-audiences/jp-university-class-realistic-v3-2026-12-04/manifest.json",
      "manifest_sha256": "e9cea344036a1b45b753a26123f77e2dacef8daa62c90c4dfc4cfae77c707f18",
      "question_id": "university-class.page",
      "version_sha256": "dd5ea9d377b1f556d5f6ff8733630519af453f5c69a940926cb9aa392e3486c9",
      "source_version": "75de1dbac65a08c2819c9c405ad194cb205154bcfd735fec7a222c9b541915eb",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "university-class.page",
      "batch": "scenes-jp-student-01",
      "context": {
        "en": {
          "before": "Your textbook is closed.",
          "correct_feedback": "Open to page twelve.",
          "correct_feedback_after_incorrect": "Open to page twelve.",
          "incorrect_prefix": "Not quite.",
          "prompt": "Listen and select the meaning."
        },
        "zh-Hans": {
          "before": "你的课本合着。",
          "correct_feedback": "翻到第十二页。",
          "correct_feedback_after_incorrect": "翻到第十二页。",
          "incorrect_prefix": "这次未答对。",
          "prompt": "听对方的话，选出意思。"
        },
        "zh-Hant": {
          "before": "你的課本合著。",
          "correct_feedback": "翻到第十二頁。",
          "correct_feedback_after_incorrect": "翻到第十二頁。",
          "incorrect_prefix": "這次未答對。",
          "prompt": "聽對方的話，選出意思。"
        }
      },
      "audio": [
        {
          "label": "p1 十二ページを開いてください。",
          "path": "scenes-jp-student-01/media-v1/audio/university-class.page.p1.mp3",
          "sha256": "b24599598bdd47c9db8f0f8540159fa97af6bc9aca4232e34e4d128a3695f72c",
          "transcript_verified": "十二ページを開いてください。",
          "url": "/media/b24599598bdd47c9db8f0f8540159fa97af6bc9aca4232e34e4d128a3695f72c"
        },
        {
          "label": "p2 十二ページを開けてください。",
          "path": "scenes-jp-student-01/media-v1/audio/university-class.page.p2.mp3",
          "sha256": "91ac31682d6b9faff7fa855164ef9c98f70fa1ab778862adc2f9600f43e2cd67",
          "transcript_verified": "十二ページを開けてください。",
          "url": "/media/91ac31682d6b9faff7fa855164ef9c98f70fa1ab778862adc2f9600f43e2cd67"
        },
        {
          "label": "p3 教科書の十二ページを開きましょう。",
          "path": "scenes-jp-student-01/media-v1/audio/university-class.page.p3.mp3",
          "sha256": "c649f94e71d210cfbf041be128bbda73cc0470c6a6fa7a4d429cccf49c238ebf",
          "transcript_verified": "教科書の十二ページを開きましょう。",
          "url": "/media/c649f94e71d210cfbf041be128bbda73cc0470c6a6fa7a4d429cccf49c238ebf"
        }
      ],
      "review_text": {
        "三種問法": "十二ページを開いてください。／十二ページを開けてください。／教科書の十二ページを開きましょう。",
        "回應": "打開第十二頁",
        "解說": "翻到第十二頁。／翻到第十二页。／Open to page twelve.",
        "選項": [
          "翻開第十二頁 / 翻開第二頁 / 翻開第二十頁",
          "打开第十二页 / 打开第二页 / 打开第二十页",
          "Open page twelve / Open page two / Open page twenty"
        ]
      },
      "warning": null,
      "source_version": "75de1dbac65a08c2819c9c405ad194cb205154bcfd735fec7a222c9b541915eb",
      "version_sha256": "dd5ea9d377b1f556d5f6ff8733630519af453f5c69a940926cb9aa392e3486c9"
    },
    "data_sha256": "5bd1c8d079137347ab52b9ba4de3861770301a1e884be928996722e7100b7b0b",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "3bea6c6f1be6e47604ea039ca60429de3490a3361d590e31c02346238d84c885",
      "handouts.png": "1444d8feefeb0e9c2c94e3a2972285d560501bbe08db41588b06bcbb7f2a62d0",
      "index.html": "a22a359ed05aea16e1baccc893a0618104ced5062af9a0ea75ed85283e6278ff",
      "app.js": "e6a049be4c8c06cd15a433bde58426f149504e63bf4afa75a6b17ed313d55811",
      "data.json": "5bd1c8d079137347ab52b9ba4de3861770301a1e884be928996722e7100b7b0b"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-university-class-realistic-v3-review.json",
      "review_sha256": "eaded8975e966162e02ef19b55d88066d054f039a7e53eceda37a8a808f61fb4",
      "manifest": "docs/content/scenes-three-audiences/jp-university-class-realistic-v3-2026-12-04/manifest.json",
      "manifest_sha256": "e9cea344036a1b45b753a26123f77e2dacef8daa62c90c4dfc4cfae77c707f18",
      "question_id": "university-class.pairs",
      "version_sha256": "18d5081a216c527d399c5d2df3506897fc72c1ca4087741048dca3e6788a6cb9",
      "source_version": "f4f727ebec09b0c664a227088c4aeb7d97d9cbc0a0fc98b29b9a00d5014c2902",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "university-class.pairs",
      "batch": "scenes-jp-student-01",
      "context": {
        "en": {
          "before": "The teacher is about to arrange an activity.",
          "correct_feedback": "Work in pairs.",
          "correct_feedback_after_incorrect": "Work in pairs.",
          "incorrect_prefix": "Not quite.",
          "prompt": "Listen and select the meaning."
        },
        "zh-Hans": {
          "before": "老师准备安排课堂活动。",
          "correct_feedback": "两人一组。",
          "correct_feedback_after_incorrect": "两人一组。",
          "incorrect_prefix": "这次未答对。",
          "prompt": "听对方的话，选出意思。"
        },
        "zh-Hant": {
          "before": "老師準備安排課堂活動。",
          "correct_feedback": "兩人一組。",
          "correct_feedback_after_incorrect": "兩人一組。",
          "incorrect_prefix": "這次未答對。",
          "prompt": "聽對方的話，選出意思。"
        }
      },
      "audio": [
        {
          "label": "p1 二人一組になってください。",
          "path": "scenes-jp-student-01/media-v1/audio/university-class.pairs.p1.mp3",
          "sha256": "9dbd029fbf0c547dce2773457843450a8b6405e8971367655a2f0b9c105ca493",
          "transcript_verified": "二人一組になってください。",
          "url": "/media/9dbd029fbf0c547dce2773457843450a8b6405e8971367655a2f0b9c105ca493"
        },
        {
          "label": "p2 二人ずつ組んでください。",
          "path": "scenes-jp-student-01/media-v1/audio/university-class.pairs.p2.mp3",
          "sha256": "990f78709cae919c0554f30bf790ba07571257a08ccd4b6791420420dc74d8dd",
          "transcript_verified": "二人ずつ組んでください。",
          "url": "/media/990f78709cae919c0554f30bf790ba07571257a08ccd4b6791420420dc74d8dd"
        },
        {
          "label": "p3 二人でペアを作ってください。",
          "path": "scenes-jp-student-01/media-v1/audio/university-class.pairs.p3.mp3",
          "sha256": "7f46432cc3d8af88d5d24da247373be16856d465300e9cbae800b541f9e9d72d",
          "transcript_verified": "二人でペアを作ってください。",
          "url": "/media/7f46432cc3d8af88d5d24da247373be16856d465300e9cbae800b541f9e9d72d"
        }
      ],
      "review_text": {
        "三種問法": "二人一組になってください。／二人ずつ組んでください。／二人でペアを作ってください。",
        "回應": "兩人組隊",
        "解說": "兩人一組。／两人一组。／Work in pairs.",
        "選項": [
          "兩人一組 / 三人一組 / 各自完成",
          "两人一组 / 三人一组 / 各自完成",
          "Work in pairs / Work in threes / Work alone"
        ]
      },
      "warning": null,
      "source_version": "f4f727ebec09b0c664a227088c4aeb7d97d9cbc0a0fc98b29b9a00d5014c2902",
      "version_sha256": "18d5081a216c527d399c5d2df3506897fc72c1ca4087741048dca3e6788a6cb9"
    },
    "data_sha256": "5bd1c8d079137347ab52b9ba4de3861770301a1e884be928996722e7100b7b0b",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "3bea6c6f1be6e47604ea039ca60429de3490a3361d590e31c02346238d84c885",
      "handouts.png": "1444d8feefeb0e9c2c94e3a2972285d560501bbe08db41588b06bcbb7f2a62d0",
      "index.html": "a22a359ed05aea16e1baccc893a0618104ced5062af9a0ea75ed85283e6278ff",
      "app.js": "e6a049be4c8c06cd15a433bde58426f149504e63bf4afa75a6b17ed313d55811",
      "data.json": "5bd1c8d079137347ab52b9ba4de3861770301a1e884be928996722e7100b7b0b"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-university-class-realistic-v3-review.json",
      "review_sha256": "eaded8975e966162e02ef19b55d88066d054f039a7e53eceda37a8a808f61fb4",
      "manifest": "docs/content/scenes-three-audiences/jp-university-class-realistic-v3-2026-12-04/manifest.json",
      "manifest_sha256": "e9cea344036a1b45b753a26123f77e2dacef8daa62c90c4dfc4cfae77c707f18",
      "question_id": "university-class.submission",
      "version_sha256": "ed7be1045e8cd0e2a1c7d1815216dba6b2e5057195adeac8d4764894c575f0b9",
      "source_version": "de4a13f1e87fe0f4976d97d1686490b4ac8d9315d73a749fcf720ac2cc24539f",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "university-class.submission",
      "batch": "scenes-jp-student-01",
      "context": {
        "en": {
          "before": "You are preparing to submit a report; listen for the deadline and submission method.",
          "correct_feedback": "Submit the report through the portal by Friday at 5 p.m.",
          "correct_feedback_after_incorrect": "Submit the report through the portal by Friday at 5 p.m.",
          "incorrect_prefix": "Not quite.",
          "prompt": "Listen and select the meaning."
        },
        "zh-Hans": {
          "before": "你准备提交报告；请听截止时间和渠道。",
          "correct_feedback": "在 portal 于周五下午五点前交报告。",
          "correct_feedback_after_incorrect": "在 portal 于周五下午五点前交报告。",
          "incorrect_prefix": "这次未答对。",
          "prompt": "听对方的话，选出意思。"
        },
        "zh-Hant": {
          "before": "你準備提交報告；請聽截止時間與管道。",
          "correct_feedback": "在 portal 於週五下午五點前交報告。",
          "correct_feedback_after_incorrect": "在 portal 於週五下午五點前交報告。",
          "incorrect_prefix": "這次未答對。",
          "prompt": "聽對方的話，選出意思。"
        }
      },
      "audio": [
        {
          "label": "p1 レポートは金曜日の午後五時までにポータルに出してください。",
          "path": "scenes-jp-student-01/media-v1/audio/university-class.submission.p1.mp3",
          "sha256": "99d5ca653e8faedecba745b582ab4532237c543ba5184dc45104b643b15e1789",
          "transcript_verified": "レポートは金曜日の午後五時までにポータルに出してください。",
          "url": "/media/99d5ca653e8faedecba745b582ab4532237c543ba5184dc45104b643b15e1789"
        },
        {
          "label": "p2 金曜の午後五時までにポータルからレポートを提出してください。",
          "path": "scenes-jp-student-01/media-v1/audio/university-class.submission.p2.mp3",
          "sha256": "23638d5e999d84ea97dd3a0233346ff8ad931b5bcf0dad352c0030c4bf7e2d18",
          "transcript_verified": "金曜の午後五時までにポータルからレポートを提出してください。",
          "url": "/media/23638d5e999d84ea97dd3a0233346ff8ad931b5bcf0dad352c0030c4bf7e2d18"
        },
        {
          "label": "p3 レポートをポータルで金曜日の午後五時までに提出してください。",
          "path": "scenes-jp-student-01/media-v1/audio/university-class.submission.p3.mp3",
          "sha256": "81b39d0b892d9af5d1ba8ffccc2c9d893e5915001b6f6d79f3afdaaec6a91877",
          "transcript_verified": "レポートをポータルで金曜日の午後五時までに提出してください。",
          "url": "/media/81b39d0b892d9af5d1ba8ffccc2c9d893e5915001b6f6d79f3afdaaec6a91877"
        },
        {
          "label": "response 金曜日の午後五時までにポータルですね。",
          "path": "scenes-jp-student-01/media-v1/audio/university-class.submission.response.mp3",
          "sha256": "4b3f228f53684d9abba5b684b04814a0602a04cf4504814c0deab249a0b513eb",
          "transcript_verified": "金曜日の午後五時までにポータルですね。",
          "url": "/media/4b3f228f53684d9abba5b684b04814a0602a04cf4504814c0deab249a0b513eb"
        }
      ],
      "review_text": {
        "三種問法": "レポートは金曜日の午後五時までにポータルに出してください。／金曜の午後五時までにポータルからレポートを提出してください。／レポートをポータルで金曜日の午後五時までに提出してください。",
        "回應": "金曜日の午後五時までにポータルですね。",
        "解說": "在 portal 於週五下午五點前交報告。／在 portal 于周五下午五点前交报告。／Submit the report through the portal by Friday at 5 p.m.",
        "選項": [
          "週五下午五點前交到 portal / 週四下午五點前寄 email / 週五早上五點交紙本",
          "周五下午五点前交到 portal / 周四下午五点前发邮件 / 周五早上五点交纸本",
          "Submit through the portal by Friday 5 p.m. / Email by Thursday 5 p.m. / Hand in paper by Friday 5 a.m."
        ]
      },
      "warning": null,
      "source_version": "de4a13f1e87fe0f4976d97d1686490b4ac8d9315d73a749fcf720ac2cc24539f",
      "version_sha256": "ed7be1045e8cd0e2a1c7d1815216dba6b2e5057195adeac8d4764894c575f0b9"
    },
    "data_sha256": "5bd1c8d079137347ab52b9ba4de3861770301a1e884be928996722e7100b7b0b",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "3bea6c6f1be6e47604ea039ca60429de3490a3361d590e31c02346238d84c885",
      "handouts.png": "1444d8feefeb0e9c2c94e3a2972285d560501bbe08db41588b06bcbb7f2a62d0",
      "index.html": "a22a359ed05aea16e1baccc893a0618104ced5062af9a0ea75ed85283e6278ff",
      "app.js": "e6a049be4c8c06cd15a433bde58426f149504e63bf4afa75a6b17ed313d55811",
      "data.json": "5bd1c8d079137347ab52b9ba4de3861770301a1e884be928996722e7100b7b0b"
    }
  },
  {
    "decision": {
      "review_file": "tuji-jp-university-class-realistic-v3-review.json",
      "review_sha256": "eaded8975e966162e02ef19b55d88066d054f039a7e53eceda37a8a808f61fb4",
      "manifest": "docs/content/scenes-three-audiences/jp-university-class-realistic-v3-2026-12-04/manifest.json",
      "manifest_sha256": "e9cea344036a1b45b753a26123f77e2dacef8daa62c90c4dfc4cfae77c707f18",
      "question_id": "university-class.questions",
      "version_sha256": "b9acfa3d936421e7352ebce3f0b19863c10c1406d868cc9a9076409bee8a31c6",
      "source_version": "f7fd43c7aaefcb4859f4ed114f723ee0247d83515af8c4bf5bcf83c194d63431",
      "status": "可採用",
      "comment": ""
    },
    "reviewed_question": {
      "id": "university-class.questions",
      "batch": "scenes-jp-student-01",
      "context": {
        "en": {
          "before": "You have a question for the teacher.",
          "correct_feedback": "Ask questions after class.",
          "correct_feedback_after_incorrect": "Ask questions after class.",
          "incorrect_prefix": "Not quite.",
          "prompt": "Listen and select the meaning."
        },
        "zh-Hans": {
          "before": "你有一个想问老师的问题。",
          "correct_feedback": "有问题课后再问。",
          "correct_feedback_after_incorrect": "有问题课后再问。",
          "incorrect_prefix": "这次未答对。",
          "prompt": "听对方的话，选出意思。"
        },
        "zh-Hant": {
          "before": "你有一個想問老師的問題。",
          "correct_feedback": "有問題課後再問。",
          "correct_feedback_after_incorrect": "有問題課後再問。",
          "incorrect_prefix": "這次未答對。",
          "prompt": "聽對方的話，選出意思。"
        }
      },
      "audio": [
        {
          "label": "p1 質問は授業の後でお願いします。",
          "path": "scenes-jp-student-01/media-v1/audio/university-class.questions.p1.mp3",
          "sha256": "dae762f80dea15e21f394b86232b686c116f4134fbc95bd4e613c8a58b5dd066",
          "transcript_verified": "質問は授業の後でお願いします。",
          "url": "/media/dae762f80dea15e21f394b86232b686c116f4134fbc95bd4e613c8a58b5dd066"
        },
        {
          "label": "p2 質問は授業が終わってから聞いてください。",
          "path": "scenes-jp-student-01/media-v1/audio/university-class.questions.p2.mp3",
          "sha256": "a6c2332c3f0c75b140f9ea82728092787b641640a99ddafb876b2c9999e40dd9",
          "transcript_verified": "質問は授業が終わってから聞いてください。",
          "url": "/media/a6c2332c3f0c75b140f9ea82728092787b641640a99ddafb876b2c9999e40dd9"
        },
        {
          "label": "p3 質問があれば、授業後にお願いします。",
          "path": "scenes-jp-student-01/media-v1/audio/university-class.questions.p3.mp3",
          "sha256": "e6df29b465fd88ac934c11f76035dea459b0300f02bc95166093e9603a153096",
          "transcript_verified": "質問があれば、授業後にお願いします。",
          "url": "/media/e6df29b465fd88ac934c11f76035dea459b0300f02bc95166093e9603a153096"
        },
        {
          "label": "response わかりました。",
          "path": "scenes-jp-student-01/media-v1/audio/university-class.questions.response.mp3",
          "sha256": "37df284abb88e89e15b3680f2ff31338fdcb35aca60f023cf534e93fe67c658f",
          "transcript_verified": "わかりました。",
          "url": "/media/37df284abb88e89e15b3680f2ff31338fdcb35aca60f023cf534e93fe67c658f"
        }
      ],
      "review_text": {
        "三種問法": "質問は授業の後でお願いします。／質問は授業が終わってから聞いてください。／質問があれば、授業後にお願いします。",
        "回應": "わかりました。",
        "解說": "有問題課後再問。／有问题课后再问。／Ask questions after class.",
        "選項": [
          "課後提問 / 現在提問 / 不可提問",
          "课后提问 / 现在提问 / 不可提问",
          "Ask after class / Ask now / Do not ask questions"
        ]
      },
      "warning": null,
      "source_version": "f7fd43c7aaefcb4859f4ed114f723ee0247d83515af8c4bf5bcf83c194d63431",
      "version_sha256": "b9acfa3d936421e7352ebce3f0b19863c10c1406d868cc9a9076409bee8a31c6"
    },
    "data_sha256": "5bd1c8d079137347ab52b9ba4de3861770301a1e884be928996722e7100b7b0b",
    "language_scope": "題級收件，未記逐語檢視，不推定其他語言或版本",
    "manifest_files": {
      "background.png": "3bea6c6f1be6e47604ea039ca60429de3490a3361d590e31c02346238d84c885",
      "handouts.png": "1444d8feefeb0e9c2c94e3a2972285d560501bbe08db41588b06bcbb7f2a62d0",
      "index.html": "a22a359ed05aea16e1baccc893a0618104ced5062af9a0ea75ed85283e6278ff",
      "app.js": "e6a049be4c8c06cd15a433bde58426f149504e63bf4afa75a6b17ed313d55811",
      "data.json": "5bd1c8d079137347ab52b9ba4de3861770301a1e884be928996722e7100b7b0b"
    }
  }
]
```

## 12/03 同版題級原始收件

逐題固定來源、版本、原始匯出及同版狀態；原件 SHA `a712c6d8bfa5a8ce15126dc15db92fc8657193b2a502d2c41eb5cf0d824101c5`、清冊 SHA `6c566afc5df7f5835ad77f1e94d08185a4f93f83109efb5a6eb2ebb0cb19332f`、8766 快照 SHA `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。可採用僅限原題級及該版，未記逐語檢視；僅舊版表示此快照未見同版收件，不代表未審或拒絕。較新收件可覆蓋此歷史狀態，不能倒退套用；引用媒體雜湊不等於新增音訊採用或可重用權利。

```json
[
  {
    "question_id": "university-class.roll-call",
    "batch": "scenes-jp-student-01",
    "source_path": "scenes-jp-student-01/learner-state-v5.json",
    "source_sha256": "06c075d35239ab82b3518a2ee8256e7e51894cdf7c4d52e46f50dd396203f417",
    "version_sha256": "871878e8871c55f7f456c0d21c017c231a544701b9cc10166bf7091f708c2542",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-student-01",
        "question_id": "university-class.roll-call",
        "version_sha256": "871878e8871c55f7f456c0d21c017c231a544701b9cc10166bf7091f708c2542",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-01T14:05:44.126Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 林さん、いますか。",
        "path": "scenes-jp-student-01/media-v1/audio/university-class.roll-call.p1.mp3",
        "sha256": "71663369420cf7f3d9465c128800641bf6eff56efa67ceb6c9b28c83ebaba0fb",
        "actual_sha256": "71663369420cf7f3d9465c128800641bf6eff56efa67ceb6c9b28c83ebaba0fb",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 林さん、出席していますか。",
        "path": "scenes-jp-student-01/media-v1/audio/university-class.roll-call.p2.mp3",
        "sha256": "e3f2f037083576669c49836d03a1d28adbcba3c6927b82299aad1b4c253935e8",
        "actual_sha256": "e3f2f037083576669c49836d03a1d28adbcba3c6927b82299aad1b4c253935e8",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 林さん、来ていますか。",
        "path": "scenes-jp-student-01/media-v1/audio/university-class.roll-call.p3.mp3",
        "sha256": "50f67e441aeabec3edb9e32d4b7cd2dfbec51ab8608491fcdb0b92e29f3ab0cc",
        "actual_sha256": "50f67e441aeabec3edb9e32d4b7cd2dfbec51ab8608491fcdb0b92e29f3ab0cc",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response はい、います。",
        "path": "scenes-jp-student-01/media-v1/audio/university-class.roll-call.response.mp3",
        "sha256": "3b90e952800f045845f491f420f957a93eb02ccf2ef28ab51c6c5b7e4634c7bf",
        "actual_sha256": "3b90e952800f045845f491f420f957a93eb02ccf2ef28ab51c6c5b7e4634c7bf",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前場景示意",
        "path": "scenes-jp-student-01/media-v1/visuals/university-class.svg",
        "sha256": "f0e965d96bcb6f2cdb7e8289f77b57d62a8500e2471e2e6e7ad3ca7367222e2f",
        "actual_sha256": "f0e965d96bcb6f2cdb7e8289f77b57d62a8500e2471e2e6e7ad3ca7367222e2f",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.roll-call.zh-Hant.svg",
        "sha256": "7aafccee84c16b1fc50dde30168300e49415b7d3dd7dcac15d12521b5dda50cf",
        "actual_sha256": "7aafccee84c16b1fc50dde30168300e49415b7d3dd7dcac15d12521b5dda50cf",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.roll-call.zh-Hans.svg",
        "sha256": "32008498ee8252858aa8db0ff0e69e49c4e3c3a7e41088f2e77844e7c5dadc98",
        "actual_sha256": "32008498ee8252858aa8db0ff0e69e49c4e3c3a7e41088f2e77844e7c5dadc98",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.roll-call.en.svg",
        "sha256": "e33614f6885674b28636b607a64c61280e3399e018f82c57b0632b22e8874fe4",
        "actual_sha256": "e33614f6885674b28636b607a64c61280e3399e018f82c57b0632b22e8874fe4",
        "match": true
      }
    ]
  },
  {
    "question_id": "university-class.handouts",
    "batch": "scenes-jp-student-01",
    "source_path": "scenes-jp-student-01/learner-state-v5.json",
    "source_sha256": "06c075d35239ab82b3518a2ee8256e7e51894cdf7c4d52e46f50dd396203f417",
    "version_sha256": "695cfc3076c92cfb75a4cc6e3d31d9adcae5f09a3d919e9255bd6f4e4aa75713",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-student-01",
        "question_id": "university-class.handouts",
        "version_sha256": "695cfc3076c92cfb75a4cc6e3d31d9adcae5f09a3d919e9255bd6f4e4aa75713",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-03T04:48:41.565Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 プリントを後ろに回してください。",
        "path": "scenes-jp-student-01/media-v1/audio/university-class.handouts.p1.mp3",
        "sha256": "93d0bace95980adfde5e718fc4bf72ad916f8fd10db467ad26e30ed3fb53981c",
        "actual_sha256": "93d0bace95980adfde5e718fc4bf72ad916f8fd10db467ad26e30ed3fb53981c",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 このプリントを後ろの人に回してください。",
        "path": "scenes-jp-student-01/media-v1/audio/university-class.handouts.p2.mp3",
        "sha256": "0809d6fbf994cb73b7d75ad919994db16e8bb7bedea6e79b7be96a3eb3f34f08",
        "actual_sha256": "0809d6fbf994cb73b7d75ad919994db16e8bb7bedea6e79b7be96a3eb3f34f08",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 講義のプリントを後ろへ回してください。",
        "path": "scenes-jp-student-01/media-v1/audio/university-class.handouts.p3.mp3",
        "sha256": "1d4fc11e50d30184179c014dad16e66f4cf9096b7ffe45863e1cffa3d148b446",
        "actual_sha256": "1d4fc11e50d30184179c014dad16e66f4cf9096b7ffe45863e1cffa3d148b446",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hant",
        "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/university-class.handouts.before.zh-Hant.svg",
        "sha256": "aed0c9c20f93d3b49259e2270e84d5f917c4aa9916d318b6500b1bcabd8cffad",
        "actual_sha256": "aed0c9c20f93d3b49259e2270e84d5f917c4aa9916d318b6500b1bcabd8cffad",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/university-class.handouts.after.zh-Hant.svg",
        "sha256": "f019262a6c6d9d5bebd53de6bfabfeccaba3f9cad12a7166cab92132b1ec6f6f",
        "actual_sha256": "f019262a6c6d9d5bebd53de6bfabfeccaba3f9cad12a7166cab92132b1ec6f6f",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 zh-Hans",
        "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/university-class.handouts.before.zh-Hans.svg",
        "sha256": "be52d6d1ceb076f8953dfcca206e85386fb7278f101f05d4b53ecbb713b44f9b",
        "actual_sha256": "be52d6d1ceb076f8953dfcca206e85386fb7278f101f05d4b53ecbb713b44f9b",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/university-class.handouts.after.zh-Hans.svg",
        "sha256": "161e902bc8b15a12063ebca47d4488333874bcb75f0a91543d3abf1ac7811514",
        "actual_sha256": "161e902bc8b15a12063ebca47d4488333874bcb75f0a91543d3abf1ac7811514",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前 en",
        "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/university-class.handouts.before.en.svg",
        "sha256": "266d2a84ed28802f179c9736101ce27696d005cdf62276ebc3ffb43fc1fbe779",
        "actual_sha256": "266d2a84ed28802f179c9736101ce27696d005cdf62276ebc3ffb43fc1fbe779",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-three-audiences/jp-referent-followup-v2-2026-12-03/university-class.handouts.after.en.svg",
        "sha256": "ddd0f1847a77e63fcc305666641e00c548eb1cd3a2fcad16276002c2047434e1",
        "actual_sha256": "ddd0f1847a77e63fcc305666641e00c548eb1cd3a2fcad16276002c2047434e1",
        "match": true
      }
    ]
  },
  {
    "question_id": "university-class.page",
    "batch": "scenes-jp-student-01",
    "source_path": "scenes-jp-student-01/learner-state-v5.json",
    "source_sha256": "06c075d35239ab82b3518a2ee8256e7e51894cdf7c4d52e46f50dd396203f417",
    "version_sha256": "75de1dbac65a08c2819c9c405ad194cb205154bcfd735fec7a222c9b541915eb",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-student-01",
        "question_id": "university-class.page",
        "version_sha256": "75de1dbac65a08c2819c9c405ad194cb205154bcfd735fec7a222c9b541915eb",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-01T14:06:39.809Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 十二ページを開いてください。",
        "path": "scenes-jp-student-01/media-v1/audio/university-class.page.p1.mp3",
        "sha256": "b24599598bdd47c9db8f0f8540159fa97af6bc9aca4232e34e4d128a3695f72c",
        "actual_sha256": "b24599598bdd47c9db8f0f8540159fa97af6bc9aca4232e34e4d128a3695f72c",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 十二ページを開けてください。",
        "path": "scenes-jp-student-01/media-v1/audio/university-class.page.p2.mp3",
        "sha256": "91ac31682d6b9faff7fa855164ef9c98f70fa1ab778862adc2f9600f43e2cd67",
        "actual_sha256": "91ac31682d6b9faff7fa855164ef9c98f70fa1ab778862adc2f9600f43e2cd67",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 教科書の十二ページを開きましょう。",
        "path": "scenes-jp-student-01/media-v1/audio/university-class.page.p3.mp3",
        "sha256": "c649f94e71d210cfbf041be128bbda73cc0470c6a6fa7a4d429cccf49c238ebf",
        "actual_sha256": "c649f94e71d210cfbf041be128bbda73cc0470c6a6fa7a4d429cccf49c238ebf",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前場景示意",
        "path": "scenes-jp-student-01/media-v1/visuals/university-class.svg",
        "sha256": "f0e965d96bcb6f2cdb7e8289f77b57d62a8500e2471e2e6e7ad3ca7367222e2f",
        "actual_sha256": "f0e965d96bcb6f2cdb7e8289f77b57d62a8500e2471e2e6e7ad3ca7367222e2f",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.page.zh-Hant.svg",
        "sha256": "7eb7c61657c71d11a41e7759555eeeb4ad4dd9dc44991f65e58a250cc0b842b8",
        "actual_sha256": "7eb7c61657c71d11a41e7759555eeeb4ad4dd9dc44991f65e58a250cc0b842b8",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.page.zh-Hans.svg",
        "sha256": "492dd0182c926f3abd88cdd5a531faaa5914190c0ac357b6110bc3dab01f7c63",
        "actual_sha256": "492dd0182c926f3abd88cdd5a531faaa5914190c0ac357b6110bc3dab01f7c63",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.page.en.svg",
        "sha256": "c769c02c7322bf6462f39d68d0ee8cf6f7351a3fce9d4846359585cfa5cee94e",
        "actual_sha256": "c769c02c7322bf6462f39d68d0ee8cf6f7351a3fce9d4846359585cfa5cee94e",
        "match": true
      }
    ]
  },
  {
    "question_id": "university-class.pairs",
    "batch": "scenes-jp-student-01",
    "source_path": "scenes-jp-student-01/learner-state-v5.json",
    "source_sha256": "06c075d35239ab82b3518a2ee8256e7e51894cdf7c4d52e46f50dd396203f417",
    "version_sha256": "f4f727ebec09b0c664a227088c4aeb7d97d9cbc0a0fc98b29b9a00d5014c2902",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-student-01",
        "question_id": "university-class.pairs",
        "version_sha256": "f4f727ebec09b0c664a227088c4aeb7d97d9cbc0a0fc98b29b9a00d5014c2902",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-01T14:06:54.358Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 二人一組になってください。",
        "path": "scenes-jp-student-01/media-v1/audio/university-class.pairs.p1.mp3",
        "sha256": "9dbd029fbf0c547dce2773457843450a8b6405e8971367655a2f0b9c105ca493",
        "actual_sha256": "9dbd029fbf0c547dce2773457843450a8b6405e8971367655a2f0b9c105ca493",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 二人ずつ組んでください。",
        "path": "scenes-jp-student-01/media-v1/audio/university-class.pairs.p2.mp3",
        "sha256": "990f78709cae919c0554f30bf790ba07571257a08ccd4b6791420420dc74d8dd",
        "actual_sha256": "990f78709cae919c0554f30bf790ba07571257a08ccd4b6791420420dc74d8dd",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 二人でペアを作ってください。",
        "path": "scenes-jp-student-01/media-v1/audio/university-class.pairs.p3.mp3",
        "sha256": "7f46432cc3d8af88d5d24da247373be16856d465300e9cbae800b541f9e9d72d",
        "actual_sha256": "7f46432cc3d8af88d5d24da247373be16856d465300e9cbae800b541f9e9d72d",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前場景示意",
        "path": "scenes-jp-student-01/media-v1/visuals/university-class.svg",
        "sha256": "f0e965d96bcb6f2cdb7e8289f77b57d62a8500e2471e2e6e7ad3ca7367222e2f",
        "actual_sha256": "f0e965d96bcb6f2cdb7e8289f77b57d62a8500e2471e2e6e7ad3ca7367222e2f",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.pairs.zh-Hant.svg",
        "sha256": "24dbe8a798a394946454fe8fa4e84fd63bb8f182b51ef5eafcef76b0b7298f23",
        "actual_sha256": "24dbe8a798a394946454fe8fa4e84fd63bb8f182b51ef5eafcef76b0b7298f23",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.pairs.zh-Hans.svg",
        "sha256": "9e3fa81c09d954a905b4865abd7895a2fda3f66dd08680c8e800e98ebf61e971",
        "actual_sha256": "9e3fa81c09d954a905b4865abd7895a2fda3f66dd08680c8e800e98ebf61e971",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.pairs.en.svg",
        "sha256": "d55deb665bed890fc3ea53fe671ba0f0f6fc05d5652a9d474a1cd7ef7f65612c",
        "actual_sha256": "d55deb665bed890fc3ea53fe671ba0f0f6fc05d5652a9d474a1cd7ef7f65612c",
        "match": true
      }
    ]
  },
  {
    "question_id": "university-class.submission",
    "batch": "scenes-jp-student-01",
    "source_path": "scenes-jp-student-01/learner-state-v5.json",
    "source_sha256": "06c075d35239ab82b3518a2ee8256e7e51894cdf7c4d52e46f50dd396203f417",
    "version_sha256": "de4a13f1e87fe0f4976d97d1686490b4ac8d9315d73a749fcf720ac2cc24539f",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-student-01",
        "question_id": "university-class.submission",
        "version_sha256": "de4a13f1e87fe0f4976d97d1686490b4ac8d9315d73a749fcf720ac2cc24539f",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-01T14:08:16.591Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 レポートは金曜日の午後五時までにポータルに出してください。",
        "path": "scenes-jp-student-01/media-v1/audio/university-class.submission.p1.mp3",
        "sha256": "99d5ca653e8faedecba745b582ab4532237c543ba5184dc45104b643b15e1789",
        "actual_sha256": "99d5ca653e8faedecba745b582ab4532237c543ba5184dc45104b643b15e1789",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 金曜の午後五時までにポータルからレポートを提出してください。",
        "path": "scenes-jp-student-01/media-v1/audio/university-class.submission.p2.mp3",
        "sha256": "23638d5e999d84ea97dd3a0233346ff8ad931b5bcf0dad352c0030c4bf7e2d18",
        "actual_sha256": "23638d5e999d84ea97dd3a0233346ff8ad931b5bcf0dad352c0030c4bf7e2d18",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 レポートをポータルで金曜日の午後五時までに提出してください。",
        "path": "scenes-jp-student-01/media-v1/audio/university-class.submission.p3.mp3",
        "sha256": "81b39d0b892d9af5d1ba8ffccc2c9d893e5915001b6f6d79f3afdaaec6a91877",
        "actual_sha256": "81b39d0b892d9af5d1ba8ffccc2c9d893e5915001b6f6d79f3afdaaec6a91877",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response 金曜日の午後五時までにポータルですね。",
        "path": "scenes-jp-student-01/media-v1/audio/university-class.submission.response.mp3",
        "sha256": "4b3f228f53684d9abba5b684b04814a0602a04cf4504814c0deab249a0b513eb",
        "actual_sha256": "4b3f228f53684d9abba5b684b04814a0602a04cf4504814c0deab249a0b513eb",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前場景示意",
        "path": "scenes-jp-student-01/media-v1/visuals/university-class.svg",
        "sha256": "f0e965d96bcb6f2cdb7e8289f77b57d62a8500e2471e2e6e7ad3ca7367222e2f",
        "actual_sha256": "f0e965d96bcb6f2cdb7e8289f77b57d62a8500e2471e2e6e7ad3ca7367222e2f",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.submission.zh-Hant.svg",
        "sha256": "8c3b4b06a0e5b0354352b864547c3672f8a2695331ace54644217669f38b9908",
        "actual_sha256": "8c3b4b06a0e5b0354352b864547c3672f8a2695331ace54644217669f38b9908",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.submission.zh-Hans.svg",
        "sha256": "c6b5a2bfd82ae4094ef00c639132fbc3f0666e97a2d16e04250025e4d5cdc28d",
        "actual_sha256": "c6b5a2bfd82ae4094ef00c639132fbc3f0666e97a2d16e04250025e4d5cdc28d",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.submission.en.svg",
        "sha256": "fafe575df60846439fdedd7b94a884d188cbf1d6eee7089dd005f8e5b5ac0a7c",
        "actual_sha256": "fafe575df60846439fdedd7b94a884d188cbf1d6eee7089dd005f8e5b5ac0a7c",
        "match": true
      }
    ]
  },
  {
    "question_id": "university-class.questions",
    "batch": "scenes-jp-student-01",
    "source_path": "scenes-jp-student-01/learner-state-v5.json",
    "source_sha256": "06c075d35239ab82b3518a2ee8256e7e51894cdf7c4d52e46f50dd396203f417",
    "version_sha256": "f7fd43c7aaefcb4859f4ed114f723ee0247d83515af8c4bf5bcf83c194d63431",
    "same_version_status": "可採用",
    "same_version_original_records": [
      {
        "batch": "scenes-jp-student-01",
        "question_id": "university-class.questions",
        "version_sha256": "f7fd43c7aaefcb4859f4ed114f723ee0247d83515af8c4bf5bcf83c194d63431",
        "status": "可採用",
        "comment": "",
        "updated_at": "2026-12-01T14:08:34.724Z"
      }
    ],
    "language_scope": "題級收件，未記逐語審閱",
    "media_sha_evidence": [
      {
        "kind": "audio",
        "label": "p1 質問は授業の後でお願いします。",
        "path": "scenes-jp-student-01/media-v1/audio/university-class.questions.p1.mp3",
        "sha256": "dae762f80dea15e21f394b86232b686c116f4134fbc95bd4e613c8a58b5dd066",
        "actual_sha256": "dae762f80dea15e21f394b86232b686c116f4134fbc95bd4e613c8a58b5dd066",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p2 質問は授業が終わってから聞いてください。",
        "path": "scenes-jp-student-01/media-v1/audio/university-class.questions.p2.mp3",
        "sha256": "a6c2332c3f0c75b140f9ea82728092787b641640a99ddafb876b2c9999e40dd9",
        "actual_sha256": "a6c2332c3f0c75b140f9ea82728092787b641640a99ddafb876b2c9999e40dd9",
        "match": true
      },
      {
        "kind": "audio",
        "label": "p3 質問があれば、授業後にお願いします。",
        "path": "scenes-jp-student-01/media-v1/audio/university-class.questions.p3.mp3",
        "sha256": "e6df29b465fd88ac934c11f76035dea459b0300f02bc95166093e9603a153096",
        "actual_sha256": "e6df29b465fd88ac934c11f76035dea459b0300f02bc95166093e9603a153096",
        "match": true
      },
      {
        "kind": "audio",
        "label": "response わかりました。",
        "path": "scenes-jp-student-01/media-v1/audio/university-class.questions.response.mp3",
        "sha256": "37df284abb88e89e15b3680f2ff31338fdcb35aca60f023cf534e93fe67c658f",
        "actual_sha256": "37df284abb88e89e15b3680f2ff31338fdcb35aca60f023cf534e93fe67c658f",
        "match": true
      },
      {
        "kind": "images",
        "label": "題前場景示意",
        "path": "scenes-jp-student-01/media-v1/visuals/university-class.svg",
        "sha256": "f0e965d96bcb6f2cdb7e8289f77b57d62a8500e2471e2e6e7ad3ca7367222e2f",
        "actual_sha256": "f0e965d96bcb6f2cdb7e8289f77b57d62a8500e2471e2e6e7ad3ca7367222e2f",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hant",
        "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.questions.zh-Hant.svg",
        "sha256": "8a72ec733b22f0213f1a1c8384bf48c0dcc95a2527d3553446c0134b65829704",
        "actual_sha256": "8a72ec733b22f0213f1a1c8384bf48c0dcc95a2527d3553446c0134b65829704",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 zh-Hans",
        "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.questions.zh-Hans.svg",
        "sha256": "e00a18e648e4d2d4c9c5820744d851bffb50d37f29b0a1ae5183624e11c78606",
        "actual_sha256": "e00a18e648e4d2d4c9c5820744d851bffb50d37f29b0a1ae5183624e11c78606",
        "match": true
      },
      {
        "kind": "images",
        "label": "答後 en",
        "path": "scenes-jp-student-01/visual-handoff-v2/after/university-class.questions.en.svg",
        "sha256": "459f149549e62c6b2a29f04331ebddd78243128aba1f7dab4c8923c23191354d",
        "actual_sha256": "459f149549e62c6b2a29f04331ebddd78243128aba1f7dab4c8923c23191354d",
        "match": true
      }
    ]
  }
]
```
