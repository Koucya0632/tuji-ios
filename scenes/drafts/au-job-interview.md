# 打工面試 — au-job-interview

**舊版固定來源，非可發布定稿。** 客群：澳洲打工；來源 `source-8766-snapshot.json` SHA-256 `a5a016fd1cc54e1ed3727b4c173ab374511801629f8c53dadd783b324610fac5`。下列原始欄位完整照錄，包含題前、問法、選項／回應及媒體引用，正選僅以來源可證資料為準；來源若未明示則不得推斷。題前和答後不可互換；視覺、語音、音床、權利、詞條及 App 時序均待核。後續決定高於本基底；逐題未對齊的新決定與待決問題必須合併後才能交付。

## au-job-interview.availability

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-nine-v1/au-job-interview.availability.p1.mp3",
      "sha256": "f050b70a40deb54c77a409a2ad9d74fabb51c39e66c41f67f5f96e4d21adec3a",
      "transcript_verified": "What days are you available to work?",
      "url": "/media/f050b70a40deb54c77a409a2ad9d74fabb51c39e66c41f67f5f96e4d21adec3a"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-nine-v1/au-job-interview.availability.p2.mp3",
      "sha256": "46d4d71eca251493f3271cb0d4236dfe49d3edf478e79c52007bd2a85959b331",
      "transcript_verified": "Which days can you work?",
      "url": "/media/46d4d71eca251493f3271cb0d4236dfe49d3edf478e79c52007bd2a85959b331"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-nine-v1/au-job-interview.availability.p3.mix.mp3",
      "sha256": "953439b8456ebcad8a9b6a392e7d9051e91b2d4d4e9bffc8df7c8cf8ffac19d0",
      "transcript_verified": "What days are you free to work?",
      "url": "/media/953439b8456ebcad8a9b6a392e7d9051e91b2d4d4e9bffc8df7c8cf8ffac19d0"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-nine-v1/au-job-interview.availability.response.mp3",
      "sha256": "4d99680d80e8c6ac9cb190861b8848d0d20dd548cd49c2b438a34698aa455fbd",
      "transcript_verified": "Monday to Wednesday.",
      "url": "/media/4d99680d80e8c6ac9cb190861b8848d0d20dd548cd49c2b438a34698aa455fbd"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你正在虛構餐廳接受面試。",
  "disabled": false,
  "id": "au-job-interview.availability",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-job-interview.availability.before.svg",
      "sha256": "f444c92efacb5acdaf5c3ea72df38071cc52cd8a317cdbefc16d7f53847dec40",
      "url": "/media/f444c92efacb5acdaf5c3ea72df38071cc52cd8a317cdbefc16d7f53847dec40"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-job-interview.availability.after.svg",
      "sha256": "5a3ae87411ba096ee36cb1fc2669803e07bcd5695793bd7542ff51e5cb58bdd1",
      "url": "/media/5a3ae87411ba096ee36cb1fc2669803e07bcd5695793bd7542ff51e5cb58bdd1"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "availability：本機候選英文表格未見日本字樣；非本題虛構本人班表。澳洲／雪梨適用性、正式 CDN 及實機未核准。",
      "learning": "zh-en",
      "missing_or_conditional": "",
      "recommended_candidates": [
        "availability"
      ]
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "哪些日子可上班",
        "zh_hant": "哪些日子可上班"
      },
      {
        "id": "b",
        "zh_hans": "何时领工资",
        "zh_hant": "何時領薪水"
      },
      {
        "id": "c",
        "zh_hans": "有多少工作经验",
        "zh_hant": "有多少工作經驗"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "哪些日子可上班。",
    "feedback_zh_hant": "哪些日子可上班。",
    "id": "au-job-interview.availability",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "候選圖的週一上午／週二下午不是本例週一至週三的設定，不得充當本人班表；答後僅可標示為其他人的示意圖。"
    },
    "meaning_zh_hant": "詢問可上班日",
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
        "id": "au-job-interview.availability.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "What days are you available to work?",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-job-interview.availability.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Which days can you work?",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-job-interview.availability.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "What days are you free to work?",
        "voice": null
      }
    ],
    "pre_zh_hans": "你正在虚构餐厅接受面试。",
    "pre_zh_hant": "你正在虛構餐廳接受面試。",
    "response": "Monday to Wednesday.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "你周一至周三可工作。",
      "zh_hant": "你週一至週三可工作。"
    },
    "response_zh_hans": "周一到周三。",
    "response_zh_hant": "週一到週三。",
    "speaker": "經理",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "a3a749ac2b43102f7d4070255ab81d771bb8cdb8785f12e544614fd3f74a6e29"
}
```
## au-job-interview.weekend

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-nine-v1/au-job-interview.weekend.p1.mp3",
      "sha256": "83ed31fee7ae21a008def15ccf265bc4e0478f86f179a73262a711c74b3a1f2d",
      "transcript_verified": "Can you work on weekends?",
      "url": "/media/83ed31fee7ae21a008def15ccf265bc4e0478f86f179a73262a711c74b3a1f2d"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-nine-v1/au-job-interview.weekend.p2.mp3",
      "sha256": "1352d9be2c5434b175b1aeb0714db49401d1d1158468ec5c463fd483082dffbd",
      "transcript_verified": "Are you available on weekends?",
      "url": "/media/1352d9be2c5434b175b1aeb0714db49401d1d1158468ec5c463fd483082dffbd"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-nine-v1/au-job-interview.weekend.p3.mix.mp3",
      "sha256": "f9cab7d4a62b18252630b34b079d71e31a683bcae19e8de0069b63e5628ac75e",
      "transcript_verified": "Would you be able to work weekends?",
      "url": "/media/f9cab7d4a62b18252630b34b079d71e31a683bcae19e8de0069b63e5628ac75e"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-nine-v1/au-job-interview.weekend.response.mp3",
      "sha256": "60cc18928cd7cf5ce2156daa531ea735b00212dbf9c47442a453abf832a69ec4",
      "transcript_verified": "I can work weekends.",
      "url": "/media/60cc18928cd7cf5ce2156daa531ea735b00212dbf9c47442a453abf832a69ec4"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你正在虛構餐廳接受面試。",
  "disabled": false,
  "id": "au-job-interview.weekend",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-job-interview.weekend.before.svg",
      "sha256": "f444c92efacb5acdaf5c3ea72df38071cc52cd8a317cdbefc16d7f53847dec40",
      "url": "/media/f444c92efacb5acdaf5c3ea72df38071cc52cd8a317cdbefc16d7f53847dec40"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-job-interview.weekend.after.svg",
      "sha256": "1c7bee6bb901c829a21081dfc50014429934b352b6a5ce0a8aee8d2494df8d8f",
      "url": "/media/1c7bee6bb901c829a21081dfc50014429934b352b6a5ce0a8aee8d2494df8d8f"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "本題無已核實候選圖片；澳洲／雪梨適用性及是否誤用日本外觀待取得實圖後確認，缺詞由圖鑑流程查重。",
      "learning": "zh-en",
      "missing_or_conditional": "",
      "recommended_candidates": []
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "周末能否上班",
        "zh_hant": "週末能否上班"
      },
      {
        "id": "b",
        "zh_hans": "工作日能否加班",
        "zh_hant": "平日能否加班"
      },
      {
        "id": "c",
        "zh_hans": "周末想去哪里",
        "zh_hant": "週末想去哪裡"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "周末能否上班。",
    "feedback_zh_hant": "週末能否上班。",
    "id": "au-job-interview.weekend",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "不得洩答或與題目設定衝突；畫面待製作、審查與實測。"
    },
    "meaning_zh_hant": "問週末能否工作",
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
        "id": "au-job-interview.weekend.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Can you work on weekends?",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-job-interview.weekend.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Are you available on weekends?",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-job-interview.weekend.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "Would you be able to work weekends?",
        "voice": null
      }
    ],
    "pre_zh_hans": "你正在虚构餐厅接受面试。",
    "pre_zh_hant": "你正在虛構餐廳接受面試。",
    "response": "I can work weekends.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "你周末可以上班。",
      "zh_hant": "你週末可以上班。"
    },
    "response_zh_hans": "我周末可以上班。",
    "response_zh_hant": "我週末可以上班。",
    "speaker": "經理",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "ce7b312646a5939e1c1a1f53ae7b04bf0ac540f0594414679414168acb85209e"
}
```
## au-job-interview.experience

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-nine-v1/au-job-interview.experience.p1.mp3",
      "sha256": "b019353d3586539e47afd91cc93fbfee1611b092acad063d8c2fc6f37222e0cf",
      "transcript_verified": "Have you worked in a restaurant before?",
      "url": "/media/b019353d3586539e47afd91cc93fbfee1611b092acad063d8c2fc6f37222e0cf"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-nine-v1/au-job-interview.experience.p2.mp3",
      "sha256": "a1f3db0be27331c728f3620056db51bb526de3c0f1eaaa923dcea22c4f672da9",
      "transcript_verified": "Do you have any restaurant experience?",
      "url": "/media/a1f3db0be27331c728f3620056db51bb526de3c0f1eaaa923dcea22c4f672da9"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-nine-v1/au-job-interview.experience.p3.mix.mp3",
      "sha256": "307b860d455787c8dbd4b532026c3cd0b1043c3040d67176c0ff64101332115c",
      "transcript_verified": "Have you got experience working in a restaurant?",
      "url": "/media/307b860d455787c8dbd4b532026c3cd0b1043c3040d67176c0ff64101332115c"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-nine-v1/au-job-interview.experience.response.mp3",
      "sha256": "a1751a27c339452a21aef0952dddf540a6a52c869b41fe2f4121cb231537b101",
      "transcript_verified": "Yes, six months.",
      "url": "/media/a1751a27c339452a21aef0952dddf540a6a52c869b41fe2f4121cb231537b101"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你正在虛構餐廳接受面試。",
  "disabled": false,
  "id": "au-job-interview.experience",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-job-interview.experience.before.svg",
      "sha256": "f444c92efacb5acdaf5c3ea72df38071cc52cd8a317cdbefc16d7f53847dec40",
      "url": "/media/f444c92efacb5acdaf5c3ea72df38071cc52cd8a317cdbefc16d7f53847dec40"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-job-interview.experience.after.svg",
      "sha256": "3912d149ba5728735189a284566de0476c19d4ad5be9f99b029c26c7d80a3e3c",
      "url": "/media/3912d149ba5728735189a284566de0476c19d4ad5be9f99b029c26c7d80a3e3c"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "本題無已核實候選圖片；澳洲／雪梨適用性及是否誤用日本外觀待取得實圖後確認，缺詞由圖鑑流程查重。",
      "learning": "zh-en",
      "missing_or_conditional": "",
      "recommended_candidates": []
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "是否有餐厅工作经验",
        "zh_hant": "是否有餐廳工作經驗"
      },
      {
        "id": "b",
        "zh_hans": "是否要预订餐厅",
        "zh_hant": "是否要預約餐廳"
      },
      {
        "id": "c",
        "zh_hans": "是否喜欢餐厅食物",
        "zh_hant": "是否喜歡餐廳食物"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "是否有餐厅工作经验。",
    "feedback_zh_hant": "是否有餐廳工作經驗。",
    "id": "au-job-interview.experience",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "不得洩答或與題目設定衝突；畫面待製作、審查與實測。"
    },
    "meaning_zh_hant": "問是否有餐飲經驗",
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
        "id": "au-job-interview.experience.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Have you worked in a restaurant before?",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-job-interview.experience.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Do you have any restaurant experience?",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-job-interview.experience.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "Have you got experience working in a restaurant?",
        "voice": null
      }
    ],
    "pre_zh_hans": "你正在虚构餐厅接受面试。",
    "pre_zh_hant": "你正在虛構餐廳接受面試。",
    "response": "Yes, six months.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "你有半年餐厅经验。",
      "zh_hant": "你有半年餐廳經驗。"
    },
    "response_zh_hans": "有，六个月。",
    "response_zh_hant": "有，六個月。",
    "speaker": "經理",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "ccc0197c21ef059b0c4d5df65b5320829e9fc00a375b288b0f56de12cdde93de"
}
```
## au-job-interview.work-rights

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-nine-v1/au-job-interview.work-rights.p1.mp3",
      "sha256": "59acbc47b8e88d96e8631d2e6fa1d72dda77f010edb03595f79e6a9742527009",
      "transcript_verified": "What visa do you hold, and does it allow you to work?",
      "url": "/media/59acbc47b8e88d96e8631d2e6fa1d72dda77f010edb03595f79e6a9742527009"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-nine-v1/au-job-interview.work-rights.p2.mp3",
      "sha256": "c006a67573dc099287c28a230def255f925d2055b51b6099b350c566ec60efcc",
      "transcript_verified": "Which visa are you on, and do you have work rights?",
      "url": "/media/c006a67573dc099287c28a230def255f925d2055b51b6099b350c566ec60efcc"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-nine-v1/au-job-interview.work-rights.p3.mix.mp3",
      "sha256": "bad80f350052c5d509e1f4d30368ffab950530b0a88c6ea8bf9d7e77135b8dad",
      "transcript_verified": "What kind of visa have you got, and can you work on it?",
      "url": "/media/bad80f350052c5d509e1f4d30368ffab950530b0a88c6ea8bf9d7e77135b8dad"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-nine-v1/au-job-interview.work-rights.response.mp3",
      "sha256": "fae04d12989912e61665b8a0eb622516e5e8f9a9f38bf4b5766084438fbcf171",
      "transcript_verified": "A Working Holiday visa. I have work rights.",
      "url": "/media/fae04d12989912e61665b8a0eb622516e5e8f9a9f38bf4b5766084438fbcf171"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你正在虛構餐廳接受面試。",
  "disabled": false,
  "id": "au-job-interview.work-rights",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-job-interview.work-rights.before.svg",
      "sha256": "f444c92efacb5acdaf5c3ea72df38071cc52cd8a317cdbefc16d7f53847dec40",
      "url": "/media/f444c92efacb5acdaf5c3ea72df38071cc52cd8a317cdbefc16d7f53847dec40"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-job-interview.work-rights.after.svg",
      "sha256": "9de08a45605891d275d8be9c203bd401de4bfd1ef5e2d5e0846182bb04b9a7c8",
      "url": "/media/9de08a45605891d275d8be9c203bd401de4bfd1ef5e2d5e0846182bb04b9a7c8"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "本題無已核實候選圖片；澳洲／雪梨適用性及是否誤用日本外觀待取得實圖後確認，缺詞由圖鑑流程查重。",
      "learning": "zh-en",
      "missing_or_conditional": "簽證及工作權詞條需圖鑑查重；僅為虛構個案，不判定資格。",
      "recommended_candidates": []
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "持哪种签证及是否有工作权",
        "zh_hant": "持哪種簽證及是否有工作權"
      },
      {
        "id": "b",
        "zh_hans": "护照何时到期",
        "zh_hant": "護照何時到期"
      },
      {
        "id": "c",
        "zh_hans": "住哪个城市",
        "zh_hant": "住哪個城市"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "持哪种签证及是否有工作权。",
    "feedback_zh_hant": "持哪種簽證及是否有工作權。",
    "id": "au-job-interview.work-rights",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "不得洩答或與題目設定衝突；畫面待製作、審查與實測。"
    },
    "meaning_zh_hant": "問簽證種類與工作權",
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
        "id": "au-job-interview.work-rights.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "What visa do you hold, and does it allow you to work?",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-job-interview.work-rights.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Which visa are you on, and do you have work rights?",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-job-interview.work-rights.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "What kind of visa have you got, and can you work on it?",
        "voice": null
      }
    ],
    "pre_zh_hans": "你正在虚构餐厅接受面试。",
    "pre_zh_hant": "你正在虛構餐廳接受面試。",
    "response": "A Working Holiday visa. I have work rights.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "你持有有效打工度假签证，并已自行确认工作权；签证资料均为虚构。",
      "zh_hant": "你持有有效打工度假簽證，並已自行確認工作權；簽證資料均為虛構。"
    },
    "response_zh_hans": "打工度假签证；我有工作权。",
    "response_zh_hant": "打工度假簽證；我有工作權。",
    "speaker": "經理",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "97eb803673ebcf97db7bbdeb6ad6d2fd55faeafb68e9e87d9506dabc29053643"
}
```
## au-job-interview.start-date

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-nine-v1/au-job-interview.start-date.p1.mp3",
      "sha256": "90ad45f286e078f4d88ce95f643f59f4f3f7fa0947aff4acc9f48c4dfd568082",
      "transcript_verified": "When can you start?",
      "url": "/media/90ad45f286e078f4d88ce95f643f59f4f3f7fa0947aff4acc9f48c4dfd568082"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-nine-v1/au-job-interview.start-date.p2.mp3",
      "sha256": "22995a1e90dbd9846d07dca05932e5cc0a217a8c2bc186cc8a81b772a52a5dc7",
      "transcript_verified": "What is the earliest you can start?",
      "url": "/media/22995a1e90dbd9846d07dca05932e5cc0a217a8c2bc186cc8a81b772a52a5dc7"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-nine-v1/au-job-interview.start-date.p3.mix.mp3",
      "sha256": "6d02001175ae0139972a693c5202d1c9eb0b8e4f71a1689c2dd5d14ece298102",
      "transcript_verified": "How soon can you start work?",
      "url": "/media/6d02001175ae0139972a693c5202d1c9eb0b8e4f71a1689c2dd5d14ece298102"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-nine-v1/au-job-interview.start-date.response.mp3",
      "sha256": "6c4d0b8114739c9efbc37558edd6b69ececde6dbd8c85bd1218609d5b915033a",
      "transcript_verified": "Next Monday.",
      "url": "/media/6c4d0b8114739c9efbc37558edd6b69ececde6dbd8c85bd1218609d5b915033a"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你正在虛構餐廳接受面試。",
  "disabled": false,
  "id": "au-job-interview.start-date",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-job-interview.start-date.before.svg",
      "sha256": "f444c92efacb5acdaf5c3ea72df38071cc52cd8a317cdbefc16d7f53847dec40",
      "url": "/media/f444c92efacb5acdaf5c3ea72df38071cc52cd8a317cdbefc16d7f53847dec40"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-job-interview.start-date.after.svg",
      "sha256": "8d5d2c20afb0a60b6c33767c6d2eec628d1f9aef250d115090e49ae873af703d",
      "url": "/media/8d5d2c20afb0a60b6c33767c6d2eec628d1f9aef250d115090e49ae873af703d"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "本題無已核實候選圖片；澳洲／雪梨適用性及是否誤用日本外觀待取得實圖後確認，缺詞由圖鑑流程查重。",
      "learning": "zh-en",
      "missing_or_conditional": "",
      "recommended_candidates": []
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "最早何时开始上班",
        "zh_hant": "最早何時開始上班"
      },
      {
        "id": "b",
        "zh_hans": "今天几点下班",
        "zh_hant": "今天幾點下班"
      },
      {
        "id": "c",
        "zh_hans": "何时开始面试",
        "zh_hant": "何時開始面試"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "最早何时开始上班。",
    "feedback_zh_hant": "最早何時開始上班。",
    "id": "au-job-interview.start-date",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "不得洩答或與題目設定衝突；畫面待製作、審查與實測。"
    },
    "meaning_zh_hant": "問最早何時開始",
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
        "id": "au-job-interview.start-date.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "When can you start?",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-job-interview.start-date.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "What is the earliest you can start?",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-job-interview.start-date.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "How soon can you start work?",
        "voice": null
      }
    ],
    "pre_zh_hans": "你正在虚构餐厅接受面试。",
    "pre_zh_hant": "你正在虛構餐廳接受面試。",
    "response": "Next Monday.",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "你下周一可以开始。",
      "zh_hant": "你下週一可以開始。"
    },
    "response_zh_hans": "下周一。",
    "response_zh_hant": "下週一。",
    "speaker": "經理",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "3f26b7e356b4849098b9bb08b234dbe5a80005eca324e52ac342342717e5e8b0"
}
```
## au-job-interview.trial

```json
{
  "audio": [
    {
      "label": "1",
      "path": "scenes-au-wh-01/audio-nine-v1/au-job-interview.trial.p1.mp3",
      "sha256": "5d6c2ffd6dbb9180fde3bda06a2741f339af9406cf17b75a47f4b6936f5a0210",
      "transcript_verified": "Would you be able to do a trial shift?",
      "url": "/media/5d6c2ffd6dbb9180fde3bda06a2741f339af9406cf17b75a47f4b6936f5a0210"
    },
    {
      "label": "2",
      "path": "scenes-au-wh-01/audio-nine-v1/au-job-interview.trial.p2.mp3",
      "sha256": "acd1bc5a7e96492b07509cffac6041fe9e0585d163e6e87b1cc7fb8f61fe72e1",
      "transcript_verified": "Could you come in for a trial shift?",
      "url": "/media/acd1bc5a7e96492b07509cffac6041fe9e0585d163e6e87b1cc7fb8f61fe72e1"
    },
    {
      "label": "p3_mix",
      "path": "scenes-au-wh-01/ambient-mix-nine-v1/au-job-interview.trial.p3.mix.mp3",
      "sha256": "2b24dc10e037e4b2a8b7895f9d42df3617636bfee60184e83998b79d60175ea3",
      "transcript_verified": "Are you available for a trial shift?",
      "url": "/media/2b24dc10e037e4b2a8b7895f9d42df3617636bfee60184e83998b79d60175ea3"
    },
    {
      "label": "response",
      "path": "scenes-au-wh-01/audio-nine-v1/au-job-interview.trial.response.mp3",
      "sha256": "aa6ff69f7bb9414a4d58ff491698f8ebf469716bd623ad9fe43de4e85e6abc13",
      "transcript_verified": "Could you tell me the details?",
      "url": "/media/aa6ff69f7bb9414a4d58ff491698f8ebf469716bd623ad9fe43de4e85e6abc13"
    }
  ],
  "batch": "scenes-au-wh-01",
  "context": "你正在虛構餐廳接受面試。",
  "disabled": false,
  "id": "au-job-interview.trial",
  "images": [
    {
      "label": "題前",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-job-interview.trial.before.svg",
      "sha256": "f444c92efacb5acdaf5c3ea72df38071cc52cd8a317cdbefc16d7f53847dec40",
      "url": "/media/f444c92efacb5acdaf5c3ea72df38071cc52cd8a317cdbefc16d7f53847dec40"
    },
    {
      "label": "答後",
      "path": "scenes-au-wh-01/visual-candidates-v5/au-job-interview.trial.after.svg",
      "sha256": "badd3789531dcaa5b4e06b78715ff2889608762b3f5f567429426cfa53b80829",
      "url": "/media/badd3789531dcaa5b4e06b78715ff2889608762b3f5f567429426cfa53b80829"
    }
  ],
  "review_text": {
    "atlas": {
      "image_locality": "trial-shift：本機候選未見日本介面，是咖啡吧台而非題目餐廳；澳洲／雪梨適用性、正式 CDN 及實機未核准。",
      "learning": "zh-en",
      "missing_or_conditional": "報酬與合法性依實際情況；參考 Fair Work，不從題目推定無薪合法。",
      "recommended_candidates": [
        "trial-shift"
      ]
    },
    "choices": [
      {
        "id": "a",
        "zh_hans": "能否来参加一次试工",
        "zh_hant": "能否來參加一次試工"
      },
      {
        "id": "b",
        "zh_hans": "能否现在正式上班",
        "zh_hant": "能否現在正式上班"
      },
      {
        "id": "c",
        "zh_hans": "是否已完成试工",
        "zh_hant": "是否已完成試工"
      }
    ],
    "correct_choice_id_internal": "a",
    "feedback_zh_hans": "能否来参加一次试工。",
    "feedback_zh_hant": "能否來參加一次試工。",
    "id": "au-job-interview.trial",
    "image_timing": {
      "after": "圖鑑僅候選，待核地區及適配後可有條件展示；相關圖不得冒充題目中的同一物件。 標籤與替代文字須準確交代示意或相關詞卡，並通過適用性審查。",
      "before": "不得顯示洩露正解、與虛構前提矛盾或未核准的圖鑑圖；場面圖另製並審查。 圖片標籤、替代文字、畫面文字和操作狀態也不得洩答或矛盾；均待實畫及無障礙測試。",
      "specific": "咖啡吧台候選圖不代表本題餐廳面試場地；答後僅作其他場所相關詞彙示意。"
    },
    "meaning_zh_hant": "問能否參加一次試工",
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
        "id": "au-job-interview.trial.p1",
        "locale": "en-AU",
        "role": "first",
        "speed": "normal",
        "text": "Would you be able to do a trial shift?",
        "voice": null
      },
      {
        "ambience_required": false,
        "audio_file": null,
        "id": "au-job-interview.trial.p2",
        "locale": "en-AU",
        "role": "review",
        "speed": "normal",
        "text": "Could you come in for a trial shift?",
        "voice": null
      },
      {
        "ambience_required": true,
        "audio_file": null,
        "id": "au-job-interview.trial.p3",
        "locale": "en-AU",
        "role": "review",
        "speed": "fast",
        "text": "Are you available for a trial shift?",
        "voice": null
      }
    ],
    "pre_zh_hans": "你正在虚构餐厅接受面试。",
    "pre_zh_hant": "你正在虛構餐廳接受面試。",
    "response": "Could you tell me the details?",
    "response_context": {
      "timing": "聽辨選擇作答完成後、不論正誤，先顯示虛構個人或場面設定，再要求口語回應或顯示／播放示範；聽辨作答前不可顯示。",
      "zh_hans": "面试尚未结束；试工的时长、报酬和安排均未交代。",
      "zh_hant": "面試尚未結束；試工的時長、報酬和安排均未交代。"
    },
    "response_zh_hans": "可以告诉我细节吗？",
    "response_zh_hant": "可以告訴我細節嗎？",
    "speaker": "經理",
    "work_time": {
      "review": "v6 題前防洩與畫面待獨立複審",
      "rework": "未逐題計時",
      "writing": "未逐題計時"
    }
  },
  "source_path": "scenes-au-wh-01/draft-v7.json",
  "source_sha256": "8d27c9a920f261d22419486de7c37a7a83160822fc2999b2ec134cb813a58fb2",
  "version_sha256": "7f23472db9aaa679eaa800befc4affac42029fd3406faa3c9598352daaffd06f"
}
```
