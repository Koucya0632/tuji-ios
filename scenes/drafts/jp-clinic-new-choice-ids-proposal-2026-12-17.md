# 診所三題：新選項 ID 提案

此稿在已受審題版的三語選項中，依三問法與同版答後說明辨認唯一意圖，再對每一意圖人工賦予全新 ID。**這些 ID 不是歷史 ID、未經使用者或獨立審查，不得用作正式判分或跨版進度綁定。** 正選不得題前顯示；不將先前未受審候選或實驗 ID 當來源。

固定受審資料 SHA `fb2f2f3ec67f4125789b10257e1242e0578aab31104fe5cbc6db24dab4e64dc3`、真實收件 SHA `d759898e308be41baaa252de76a6791063d60acc6cb76dd400c6d004c0742083`、原始匯出 SHA `9d1b038196d2299e64106929ddb0674613c0102a7017d6c3df11c11a2a039f88`、manifest SHA `b8ed712d2840a78bf269fc73ec9f17b72ad39cd57851aaea28a1af8c8cbfd332`。[逐題機械資料](jp-clinic-new-choice-ids-proposal-2026-12-17.json)。

## clinic-reception.form

- 來源版 `df076057ce88afafcae2a0e33b5cc6c46af60513fffe370c0573a40655a87dee`；受審題版 `5956a5800ade39e884bd33f6a4695a2faca588f1abcaad5a0cd91812ef98952e`；原匯出題級可採用，未記逐語審查。
- 三問法：こちらの問診票をご記入ください。／問診票に記入をお願いします。／この問診票をお書きください。
- 同版三語答後說明：{"en": "Fill in the questionnaire; the exercise does not ask for medical information.", "zh-Hans": "填写问诊表；不回答医疗问题。", "zh-Hant": "填寫問診表；不回答醫療問題。"}
- 判斷理由：三句均請填問診票；三語答後均說填寫，另外兩項為保管空白或交回已完成表單。

| 新提案 ID | 繁中 | 簡中 | 英文 | 提議判定 |
| --- | --- | --- | --- | --- |
| `fill-form` | 請填問診表 | 请填问诊表 | Ask you to fill out the questionnaire | 正答 |
| `keep-blank-form` | 請保管空白問診表 | 请保管空白问诊表 | Ask you to keep the blank questionnaire | 干擾 |
| `return-completed-form` | 請交回已填妥的問診表 | 请交回已填妥的问诊表 | Ask you to return the completed questionnaire | 干擾 |

## clinic-reception.temperature

- 來源版 `ef0bdcc6bdbaabc6fa28a7899827dfc9f3e4728189be035e7d483bd5f7331e3d`；受審題版 `24c7e657277945f35b8aab1fc458cc575150dcdada981bad045641090b11db4a`；原匯出題級可採用，未記逐語審查。
- 三問法：体温を測ってください。／こちらで熱を測ってください。／体温測定をお願いします。
- 同版三語答後說明：{"en": "Take your temperature as directed.", "zh-Hans": "按前台指示测体温。", "zh-Hant": "照櫃台指示量溫。"}
- 判斷理由：三句均請測體溫；三語答後均說按指示測量，另外兩項為交還體溫計或詢問電力。

| 新提案 ID | 繁中 | 簡中 | 英文 | 提議判定 |
| --- | --- | --- | --- | --- |
| `take-temperature` | 請量體溫 | 请测量体温 | Ask you to take your temperature | 正答 |
| `hand-thermometer-to-reception` | 請把體溫計交給櫃台 | 请把体温计交给前台 | Ask you to hand the thermometer to reception | 干擾 |
| `ask-thermometer-power` | 請詢問體溫計是否有電 | 请询问体温计是否有电 | Ask whether the thermometer has power | 干擾 |

## clinic-reception.wait

- 來源版 `7c7ffff640653095cf880b500f344ebbd3b252145fa624024fee36cdd5600213`；受審題版 `a75817f36b24a485f53e728f29f45d42705981cad1d806200a247134633d8767`；原匯出題級可採用，未記逐語審查。
- 三問法：お名前をお呼びするまでお待ちください。／名前を呼ばれるまでお待ちください。／お名前をお呼びしますので、お待ちください。
- 同版三語答後說明：{"en": "Wait until your name is called; clinics differ.", "zh-Hans": "等叫名字；各诊所方式不同。", "zh-Hant": "等叫名字；每間診所方式不同。"}
- 判斷理由：三句皆指等候叫名字；三語答後皆說等叫名字，另外兩項為叫號碼或看屏幕號碼。

| 新提案 ID | 繁中 | 簡中 | 英文 | 提議判定 |
| --- | --- | --- | --- | --- |
| `wait-for-name` | 等工作人員叫名字 | 等工作人员叫名字 | Wait for staff to call your name | 正答 |
| `wait-for-number-called` | 等工作人員叫號碼 | 等工作人员叫号码 | Wait for staff to call a number | 干擾 |
| `wait-for-screen-number` | 等螢幕顯示號碼 | 等屏幕显示号码 | Wait for a number to appear on a screen | 干擾 |

## 尚待處理

本稿僅建立內容提案；須獨立核對三語語義、原始收件與對應題版，再由產品／工程處理是否採用新 ID、判分、打亂順序與版本相容。不得將此稿當已發布、母語或設備驗收；不變更原題 ID、音訊或正式資料。
