# restaurant-waitlist：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為可編輯的未完成 schema 3 工作稿，非正式內容；題前／答後、回應譯文、動作及受審資料原文完整保存在 `review-sidecar.json`，含既有圖片清冊、審稿頁原文與程式供追查，不等於可直接呈現題前。用戶題級採用不推逐語聽審、權利或 UI 採用。

六題受審資料 SHA `b93946fd1cca60ad0f1016675fd55c760e75032293d40f75aea511baeadeca04`、12/07 原始收件 SHA `f5c466fb1405ca8fe8a2974ee966d118b7341baa16816057b3bd23640c99f579`，逐題 ID、題版及來源版本一對一相符；固定隔離候選 SHA `9fa7cb5a4ff41afad7b9f8cc2a14d7bb53fd8a1a2870fea9c7119a6a2d196098` 僅為欄位和聲線對照，不代表 schema 3 實作。有外層審稿選項時優先逐語比對，候選新賦 ID 只表明內容工程對應，並非歷史 ID 或使用者審過識別碼；其餘歷史 ID 依來源內部選項和正選記錄。候位 24 音檔含六題三問法及回應；`estimated-wait` 的 goal 採 12/16 使用者同意三語中性題前，原題前僅歷史；此決定只涵蓋題前，A 音段既定採用不變、不要求重聽。`write-name`、`stay-nearby` 的 `review-v1-…` 為候選新賦 ID，非歷史或使用者審定 ID。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** `schemaVersion: 3`／`revision: 1` 表示新工作稿目標格式和初始版本，並不解除 blocker。題級已採用的題前作工作稿 goal，後續候選不自動採用；目的地、客群及權益沿隔離候選，須另核採用範圍。標題及摘要未核定；部分題目補入 wordIds 工作候選，其餘未填。題目 ID 不變。背景、圖片與箭頭是審稿素材，使用權、防洩答、手機、讀屏和實際動作／同步均未證。

音軌複製自既有固定隔離候選，逐 bytes 雜湊核對對應題／問法，名稱只在工作包依題 ID 調整；文字、聲線、原資料路徑及 SHA 見 `audio-evidence.json`。不播放、解碼或生成；雜湊不證音訊聽審或權利，也不擴大已採音訊的免重聽範圍。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 以臨時目錄重命名為 `restaurant-waitlist.json` 並附該工作包音檔，執行既有 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[補錄前歷史結果](validator.log)未通過：缺 title／summary、六題 wordIds，以及 12 個 review 問法與 first 聲線相同。 沒有更換音軌或放寬規則；該驗證不代表實際 UI、音訊、權利或盲測通過。

## 固定 SHA-256

- scene-working.json 歷史版 `fd5046c387afb18bb652e2d08fbe8a3fe0a62c397de37f57ab2b913873942b9a`
- review-sidecar.json `421f57dc169d4409e90fc3cf7570401a9c3e255ac56f1bc942df0d6e1aab2f45`
- audio-evidence.json `f537e1bde6c44333c9927988eaf2b101ae326272e310a1bab931b18635cbdef0`
- validator.log（歷史） `34789a8780d7bcadb85c67e7c01e718ac8784b7cc5ef9190fb460ce9048073e1`

### 圖鑑詞條工作候選（待獨立複核）

本次於 1 題補入既有日本方向詞條；逐筆來源、原句和限制見[批次證據](../jp-wordids-batch-2026-12-17/evidence.json)。本次前 scene SHA `fd5046c387afb18bb652e2d08fbe8a3fe0a62c397de37f57ab2b913873942b9a`，現行 `f559f2ccca61e1d0c4b898478e5d666689b7412a682e47cac68821eee2d4aca0`。既有日誌與舊審查僅適用歷史版本。以現行工作稿隔離重跑的[驗證日誌](validator-wordids-2026-12-17.log) SHA `5f8e9ad399d75db7903346b3287167cf1206f4a2e9d8689f0e282d3593b6c979`，exit 1，19 行，仍未通過。

詞義對應不等於用戶採用詞條，也不保證答前可見安全；僅作答後候選，工作包無法保證實際呈現時序，畫面、權利、母語、UI 和防洩答仍待驗。其他題未強配；本包不可發布。

### 候位背景來源補充（待獨立複核）

側車補入兩圖限定來源及 SVG 文字／字型實查；生成服務和帳戶、適用契約、輸入與字型權利仍待確認，未複製或發布圖片。OpenAI 官方條款僅列為可能參考，尚無證據確定適用該 PNG。側車前 SHA `421f57dc169d4409e90fc3cf7570401a9c3e255ac56f1bc942df0d6e1aab2f45`，現行 `33501e59a90b157997f888c6be4f6aa74036cfbe87fbf8840767ca1c664fe636`；既有審核僅適用固定舊版。

### 題級原始收件（待獨立複核）

[原始匯出](accepted-question-review-original.json)以原 bytes 保存，SHA-256 `f5c466fb1405ca8fe8a2974ee966d118b7341baa16816057b3bd23640c99f579`；原來源 `docs/content/scenes-three-audiences/jp-realistic-17-reviews-received-2026-12-07/originals/tuji-jp-restaurant-waitlist-realistic-v2-review.json`。六筆均為對應題目、source version 與題版的「可採用」，意見空白；含匯出及決定時間。此題級決定不延伸為圖片、聲音、實際 App 或權利通過。

[估時題前三語中性候選的後續原始收件](estimated-wait-before-accepted-original.md) SHA-256 `b5f84218ee4fd2bc23a0ea2abd6a0e4403d3beffe82aef1aaeabc3ee721ffea5`；該收件明示完整現行題目版本未綁定，套用前須重新核對。僅限該候選決定，不擴及其他畫面、音訊或 App。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `f559f2ccca61e1d0c4b898478e5d666689b7412a682e47cac68821eee2d4aca0`，現行 SHA `bc7bc26c620d55be180ca2c2166696bb97c69b063bfa7c8ce6a2fa3c6a47c773`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `d4918b631ac6acfcfe4010da9e05647cf57a12e9d87cd971cefc4c008bde4c61`，exit 1。不可發布，仍須獨立複核。

## 已接受摘要的答前限制

[側車](review-sidecar.json) 記錄同字直接指向唯一正選的題目及答前不可展示摘要的限制；顯示時點未經使用者決定，仍須防洩答與 UI 驗證。側車修改前 SHA `33501e59a90b157997f888c6be4f6aa74036cfbe87fbf8840767ca1c664fe636`，本版 SHA `16cc7278abe67fe6c3599696b7143a576c3888899e5bca4119cdd0b28d239699`；既有審查只適用其固定舊版本。本次待獨立複核。

英文標題／摘要線索：側車補記直接對應唯一正選主題的英文詞語、正誤選項及保守題前顯示建議；詞語未必給完整答案，盲測與 App 時序待審。側車前版 SHA `16cc7278abe67fe6c3599696b7143a576c3888899e5bca4119cdd0b28d239699`，現行 SHA `4de40e2f840f5336c31ba3c1640e443946f7d1eb690c7460567f285b65b6f789`；待獨立複核。

2026-12-18 內容建議：候位 party-size、reservation 的已採簡中摘要與唯一正選分別同字，建議兩題答前不顯示摘要；保留原文、既有中性題前及原音，時序與盲測待驗。[側車](review-sidecar.json) 更新前 SHA `4de40e2f840f5336c31ba3c1640e443946f7d1eb690c7460567f285b65b6f789`、前版 SHA `357657ef0531fbae0686ffd88816db3c623b693cf812e234d7c509e0b60cc56b`（其後補英文線索）；待獨立審查。

補記 party-size 英文摘要同義線索：現行側車 SHA `29540cc738eeae71100f910c6c399317d6b77544b72c107c9f43cf27d53b1557`；僅內容建議，盲測與實際時序待驗。

2026-12-18 合入已接受 3 段 Kore p2 至主稿，保留原 Aoede 音檔及 p3；新 ID 為提案，進度相容待驗。[證據](kore-p2-main-merge-evidence.json) SHA `dd6a2588121e1ecdd8b6520adac182ad76d96814566c68eecc3d6fc97e8b7f5e`、scene SHA `41dab73b7daef96e6e89262a87a1b03609173c22c98cc738705fb8f94380bb64`，移回 evidence 所列原 phrasing 可逐 bytes 還原前版；隔離 validator 前後 exit 1/1，仍不可發布。

合流後側車版本綁定：[可逆證據](kore-p2-sidecar-rebind.json) SHA `2957dcc0607cc94a30dee70b9a9f24f37f86c34bfaf892ff614f9c19941f2018`；現行 scene `41dab73b7daef96e6e89262a87a1b03609173c22c98cc738705fb8f94380bb64`、側車 `f581560d38f17556f61cb7af8801e6096d41c35a54094bba95e5d7630fd04f0f`。此前各 pin／receipt 均為固定歷史版本，使用者決議範圍不擴張；題前答後及其他已決未改。
