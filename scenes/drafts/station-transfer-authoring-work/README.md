# station-transfer：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為可編輯的未完成 schema 3 工作稿，非完整上線內容；題前／答後、回應譯文、動作及受審資料原文完整保存在 `review-sidecar.json`，含既有圖片清冊、審稿頁原文與程式供追查，不等於可直接呈現題前。用戶題級採用不推逐語聽審、權利或 UI 採用。

六題受審資料 SHA `356e63ae759d36aac7dd1b85713d1697dd6e5379dae6fc5edffb52bde53cb52b`、12/07 原始收件 SHA `75971737370d5340b9d946d41e1aa344e3555246d7b1be4d13e604b0a2b6d12f`，逐題 ID、版本及來源一對一相符；固定隔離 v5 候選 SHA `44523e1fcf4d5d461691b642658ca08a6a7fa69914eb934909efb1dd71686a9b` 僅為欄位和聲線對照，不代表 schema 3 實作。除後述新賦 ID 外，各題選項文字、歷史 ID 和正選依同版來源對照；有外層審稿選項時優先與之逐語比較。`station-transfer.stops-here` 題前指向唯一進站列車，不暗示停靠；`direction` 問法期間指向右側樓梯，暫停／結束／錯誤或切換清除；實際手機 UI／同步未驗。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 新未發布場面以 `schemaVersion: 3`／`revision: 1` 表示目標格式和初始版本，仍不可發布。題級已採用的中性題前作工作稿 goal，後續候選不自動採用；目的地、客群及權益沿隔離候選，須另核採用範圍。標題及摘要未核定；部分題目補入 wordIds 工作候選，其餘未填。題目 ID 不變。背景／圖片／箭頭為審稿素材，使用權、防洩答、手機、讀屏和實際動作／同步均未證。

24 檔音軌複製自既有固定隔離候選，逐 bytes 雜湊核對對應題／問法，名稱只在工作包依題 ID 調整；文字、聲線、原資料路徑及 SHA 見 `audio-evidence.json`。不播放、解碼或生成；哈希不證語音聽審或權利，也不擴大已採音訊的免重聽範圍。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 以臨時目錄重命名為 `station-transfer.json` 並附該工作包音檔，執行既有 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[補錄前歷史結果](validator.log)為未通過：缺 title／summary、六題 wordIds，以及 12 個 review 與 first 聲線相同。沒有更換音軌或放寬規則；該驗證不代表實際 UI、音訊、權利或盲測通過。

## 固定 SHA-256

- scene-working.json 歷史版 `528010c68706a4ee1d0353ac85f382a5c6524c801f59ea8ed442ec3dc90aae89`
- review-sidecar.json `853af58669574e9117ad761a0777bcf1bf1f4edae87eaa246967160d080492c7`
- audio-evidence.json `ab7e51a5b3fe678a65e8e68648b24e233e42d5d9373d20ee7e4608a468137143`
- validator.log（歷史） `22b2fe1daf95c9ccfa1ff0409493786fafdf21c74baaacd925970c902ab4052d`

### 圖鑑詞條工作候選（待獨立複核）

本次於 1 題補入既有日本方向詞條；逐筆來源、原句和限制見[批次證據](../jp-wordids-batch-2026-12-17/evidence.json)。本次前 scene SHA `528010c68706a4ee1d0353ac85f382a5c6524c801f59ea8ed442ec3dc90aae89`，現行 `537656a3341be10c7c99188339df4611162985e6c1aef4b6b60e6d7de19e1510`。既有日誌與舊審查僅適用歷史版本。以現行工作稿隔離重跑的[驗證日誌](validator-wordids-2026-12-17.log) SHA `d140461526fd34487c8996a1a12cf5a87b3c926db72fa8da09feea9b9f8d28da`，exit 1，19 行，仍未通過。

詞義對應不等於用戶採用詞條，也不保證答前可見安全；僅作答後候選，工作包無法保證實際呈現時序，畫面、權利、母語、UI 和防洩答仍待驗。其他題未強配；本包不可發布。

### 題級原始收件（待獨立複核）

[原始匯出](accepted-question-review-original.json)以原 bytes 保存，SHA-256 `75971737370d5340b9d946d41e1aa344e3555246d7b1be4d13e604b0a2b6d12f`；原來源 `docs/content/scenes-three-audiences/jp-realistic-17-reviews-received-2026-12-07/originals/tuji-jp-station-transfer-realistic-v1-review.json`。六筆均為對應題目、source version 與題版的「可採用」，意見空白；含匯出及決定時間。此題級決定不延伸為圖片、聲音、實際 App 或權利通過。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `537656a3341be10c7c99188339df4611162985e6c1aef4b6b60e6d7de19e1510`，現行 SHA `1543e581c989740215264e67a3c165d1c6c307bf12982f55efa6da680af66809`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `97d47abf2999b70862112406b1815f289112ee19bf7ed958e458f5b3d03a8cda`，exit 1。不可發布，仍須獨立複核。

英文標題／摘要線索：側車補記直接對應唯一正選主題的英文詞語、正誤選項及保守題前顯示建議；詞語未必給完整答案，盲測與 App 時序待審。側車前版 SHA `853af58669574e9117ad761a0777bcf1bf1f4edae87eaa246967160d080492c7`，現行 SHA `ac5e51bc413b92bf8170a006d8b390d86eb78acf9800cf29722c9782a51ea741`；待獨立複核。

2026-12-18 補充逐語標題／摘要線索：見[側車](review-sidecar.json)；僅記唯一正選主題的靜態建議，盲測與實際時序待驗。前側車 SHA `ac5e51bc413b92bf8170a006d8b390d86eb78acf9800cf29722c9782a51ea741`、當時側車 SHA `157506c0db0fb7c8ce4abec844430070668517dccd4a84a349a625c14db2e4e1`（現行版本見下方）；待獨立審查。既有必要安全與加價顯示不變。

2026-12-18 填入既有日本詞庫精確詞頭，逐題來源與使用限制見[證據](wordids-jp-exact-2026-12-18.json) SHA `241c68fc4dd550393216a7ee887560be56d42231d94a6cce6b48b9ea32f6ac62`；工作稿前 SHA `1543e581c989740215264e67a3c165d1c6c307bf12982f55efa6da680af66809`、當時歷史 SHA `e1bd69412bc63976b3acd29b2e20c0fdcbf73304ada639f8a3fb149faa4a7652`。[前驗證](validator-jp-wordids-before-2026-12-18.log) exit 1、[後驗證](validator-jp-wordids-after-2026-12-18.log) exit 1；僅答後候選，防洩答、權利及 App 仍待驗，不可發布。

已將 direction 的既有 station-platform 同步至[五段 p2 隔離版](accepted-p2-isolated-2026-12-18/scene-working.json)，SHA `698e20b0ae6df47823eaec7e781d228474ee6ebc7b1a1b2fce7f95423a614fab`；[整合證據](accepted-p2-isolated-2026-12-18/wordids-integration-evidence-2026-12-18.json) SHA `8373dbea88cab44fae9aed286caedbb10a6d59234ebd38b7e93f688889648989`。音檔逐 bytes 前後一致；隔離 validator exit 1、11 行，仍不可發布，待獨立複核。

2026-12-18 依固定日本詞庫，問句含「電車」之 1 題補入 `train`；只指車輛，不代表時刻／站點或已乘車，僅答後候選，防洩答與 App 時序待驗。主稿及已接受 p2 副本均附 wordids-vehicle-evidence.json 和前後驗證；未改音訊，仍不可發布、待獨審。


## 2026-12-18 已接受 Kore p2 合流候選

當時歷史場面 SHA `f5e102a200dbeedaca9e380b6fb83ac048d82ed6380685f7f20c4f52ccdf59b0`，p2 合流前 `4b3d1544ef72ffcd39ffb5c56ff0a45a9d2cf5e13b553304c2799337969ccb72` 為歷史；[逐筆來源](kore-p2-main-merge-evidence-2026-12-18.json) 與[前版重綁](kore-p2-main-prior-rebinding-2026-12-18.json)保留使用者指定乾聲及原 Aoede bytes。僅變更指定 p2 voice/audio，未變 p3、內容與詞條。新檔名為保留原音的隔離候選，與現行 validator 指定固定檔名不符；尚不可作 App 資源，格式、權利及實機待處理，待獨立複核。


### 已接受 Kore 問法 ID 提案（歷史版本）

前述合流 SHA `f5e102a200dbeedaca9e380b6fb83ac048d82ed6380685f7f20c4f52ccdf59b0` 為歷史；當時 SHA `fbb6ef5722c2181e0ed8c7b78dc2c816777939d0e27714f24d094785895e4422`（現行版本見下方）。為符合現行 validator 音檔須與問法 ID 同名，採獨立 `.p2.accepted-kore` 問法 ID 並保留原 Aoede 檔，使用者接受的 Kore bytes 未變。[反向重綁](kore-p2-id-prior-rebinding-2026-12-18.json)僅修改提案 ID。舊隔離副本為歷史，不可覆蓋現行稿；usedPhrasingIds 與舊進度相容尚待工程處理，不能宣稱向後相容。其他格式及 App、權利、時序仍待驗。


## 2026-12-21 目的站答後詞條候選

在歷史 schema 3 主稿基礎升為隔離 schema 4，對 `station-transfer.destination` 加入既有日本詞庫 `station`（駅／車站）與 `wordReveal: afterResolution`；三問法均明示「駅」，指目的站的車站概念，不標示具體車站、不表示已抵達。答前「車站」仍可能提示正選主詞，故只提案題目解決後展示，實際 UI／跳過時序待驗，並保留先前[洩答審查](../station-destination-wordid-isolated-2026-12-21/README.md)的限制。原題級收件和聲音接受均不擴為詞條、App 呈現或新版本已批准。

[逐項證據及可逆驗證](reviewed-destination-after-resolution-2026-12-21/evidence.json) SHA `9744d5f55c4fce3fad0c10334849015a5a99f3fc4391ec84c1632b6451d1936a`；歷史場面 `fbb6ef5722c2181e0ed8c7b78dc2c816777939d0e27714f24d094785895e4422`，當時版本（歷史） `d5f3552df9bd5166d5824f378a21dee1a21f2d2737418bdbec40206cbe0cfce7`；歷史側車 `157506c0db0fb7c8ce4abec844430070668517dccd4a84a349a625c14db2e4e1`，當時版本（歷史） `b3aa53c15e1a308ed0a1933c617cdab83fd59cb45752272307572bc6f4ea3a72`。原題文字、選項、題目／問法 ID、revision、5 個已接受 Kore p2 與所有 29 原音 bytes 保留；此前審核與來源 pin 只固定其歷史版本，不能推為新稿通過。原 Aoede 音亦保留。

固定 iOS 806df39 驗證器與全部音檔隔離檢查，[前](reviewed-destination-after-resolution-2026-12-21/validator-before.log)／[後](reviewed-destination-after-resolution-2026-12-21/validator-after.log)均 exit 1，10／9 項，尚有兩題缺詞和七個複習聲線問題，無法發布。詞圖原觀察未保存 bytes，現圖內容及權利待核；題前標題、圖片、讀屏、盲測、兩端端到端與後續複習時序均未完成。afterResolution 依賴兩端工作分支對應功能（iOS 草稿 `806df39` 後續格式修訂、Android 草稿 `04be683`；仍須檢查實際合併及正式支援）；schema4 shelf 關，未驗伺服器、舊版或 usedPhrasingIds 的相容性，**不可發布**。未播放或解碼音訊。


## 2026-12-22 閘門答後相關詞

`station-transfer.gate` 三問法均有改札；既有 `ticket-gate` 指相關自動閘機，不等同不出閘轉乘、亦不聲稱題目指定自動閘機。僅候選 `afterResolution`，圖像權利、盲測、兩端 UI／跳過時序待驗。來源及音檔 [證據](reviewed-gate-after-resolution-2026-12-22/evidence.json) SHA `6c47c388f690be5af1dda6b538253124073d08255632483988127a8e9ad819e7`；歷史 scene `d5f3552df9bd5166d5824f378a21dee1a21f2d2737418bdbec40206cbe0cfce7`，現行 `3707a14e1716dc175d0f8df3207c77fc71473549a7e7d2cbe1b131f0e8cfdfe6`；歷史 sidecar `b3aa53c15e1a308ed0a1933c617cdab83fd59cb45752272307572bc6f4ea3a72`，現行 `57fec6ce50d44ecc06a6a0d5fdc1a42ff2f5eebff7774223513562308da7f4b9`。原收件及音檔不改，舊審限歷史。前後 validator 均未通過，不可發布。
