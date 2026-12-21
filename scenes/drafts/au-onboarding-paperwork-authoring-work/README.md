# au-onboarding-paperwork：結構化內容工作包

**不可發布、含答案、非盲測；本輪合入待獨立複審。** `scene-working.json` 為未完成的 schema 4 稿，先前 schema 3 為歷史版本；題前／答後、日文字幕、受審版本、回應譯文、畫面及動作留在 `review-sidecar.json`，不能把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `d547da41cb50ec045c2fdd68fc706fad09ed9f8e1b5e601cd921bd5d9880c550`、原始收件／範圍 `631a7d30fbe8f45b9099ead3ef221af036965bdb9611952502feef8e84e6c77d`、隔離候選 SHA `191731cfa851f68c28f574ccd28de7de0c95800078657d338678e2a8d586f161`。本包 6 題依同版來源核對繁簡選項、正選、問法及音軌；日文字幕採用不擴大為日文選項、介面或視覺；候選日文選項保留側車，未填入工作稿。TFN、退休金及付款為虛構雇主情境，不能推個人資格或普遍條件。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅目標格式及初版。客群及權益沿隔離候選、仍須正式核定；title、summary 尚未填；一題已有 wordIds 工作候選，其餘未填。`tuji-track-sha256` 是內部綁定，不當正式問法 ID；現行 enum 不支持的角色不偷換，保留側車。舊例與待決文字不得作發布定案；題前不得提前展示答後個案。

`audio-evidence.json` 固定 24 筆音訊文字、來源、聲線與 SHA；工作檔只核 bytes 並複製，不播放、解碼或生成，不以雜湊冒稱已聽審、授權或擴大免重聽。純動作不造口語。圖片、角色、制度、安全、字幕與動作時序仍需另核。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 臨時目錄執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[補錄前歷史日誌](validator.log)有 26 行問題、驗證未通過，涉及 title、summary、wordIds、問法正式 ID、角色或無口語回應；逐項以日誌為準。前置欄位缺失可能使後續檢查未觸發，不代表後續已通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json 歷史版 `414824bee805bb159df4768143a437def5dc396369c77b8b01ae05029455eac8`
- review-sidecar.json `fb88ceed0fb26a5a890b294d03ae30c84ac6be05d7177d6518d0be7c1c3e767d`
- audio-evidence.json `594d8d0e002ec34fb5d59f5608bfa659225ad805196a9e060a36b66332aa0868`
- validator.log（歷史） `c1ca0c7f76def234d24565e97f9dc5214c25a806111fa5552c578e445f9cae87`

### 圖鑑詞條工作候選（待獨立複核）

本次於 1 題補入既有 zh-en 英文詞頭工作候選；逐筆來源、原句和限制見[批次證據](../au-wordids-batch-2026-12-17/evidence.json)，SHA-256 `910a0cca6da7bc87ffd5dca93340a777eb3509a684a5295aa4828579e987b0b1`。詞義相符不證澳洲變體、口音或素材已核。本次前 scene SHA `414824bee805bb159df4768143a437def5dc396369c77b8b01ae05029455eac8`，該輪歷史版 `7d9d8b208a068e09a117be81139f26f0d7e8c1d5f29688dfebf9435b8dd19313`。既有日誌與舊審查僅適用歷史版本。以該輪工作稿隔離重跑的[驗證日誌](validator-wordids-2026-12-17.log) SHA `d685d37f2775741bcc78aaa1791f7399039851e880913f985b2c85b8483897e9`，exit 1，25 行，仍未通過。

詞義對應不等於用戶採用詞條，也不保證答前可見安全；僅作答後候選，工作包無法保證實際呈現時序，畫面、權利、母語、UI 和防洩答仍待驗。其他題未強配；本包不可發布。

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/631a7d30fbe8f45b9099ead3ef221af036965bdb9611952502feef8e84e6c77d.json)原 bytes SHA-256 `631a7d30fbe8f45b9099ead3ef221af036965bdb9611952502feef8e84e6c77d`；來源 `docs/content/scenes-three-audiences/au-realistic-review-intake-2026-12-07/originals/tuji-au-onboarding-paperwork-realistic-v3-review.json`。側車 6 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `7d9d8b208a068e09a117be81139f26f0d7e8c1d5f29688dfebf9435b8dd19313`，該輪歷史 SHA `e24355cf48578afb10fb9d97f2e80fd767ed13623b6e11a8fec303143daec1f2`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `2277c58e49928cd99f411f1f02bf1be47b15a2edf3548e26119b38572c234849`，exit 1。不可發布，仍須獨立複核。

2026-12-18 補充逐語標題／摘要線索：見[側車](review-sidecar.json)；僅記唯一正選主題的靜態建議，盲測與實際時序待驗。前側車 SHA `fb88ceed0fb26a5a890b294d03ae30c84ac6be05d7177d6518d0be7c1c3e767d`、本版 SHA `dd87848b68d3f0c2d48cc71386474b119ae9377eaf0a756d9e144215e915c59d`；待獨立審查。既有必要安全與加價顯示不變。


## 2026-12-18 p3 引用與既有證據

本次 p3 前版場面 SHA `48f3a95920b3b3048dd7df9400947594f1ed765c1ca3d96173dea28be84d9ced` 為歷史版本，該輪歷史 SHA `6d8c2c261e2bbf62ddd767e6210fb44918121f9200323b7675717cb05b9aa112`；[p3 與既有證據版本綁定](p3-prior-evidence-rebinding-2026-12-18.json) 核對移除新 p3 ID/audio 後逐題與前版完全一致，原證據及收件均保留。此為隔離工作稿；來源、聲音權利、母語、App 播放／時序及格式驗證仍未完成。


## 2026-12-18 補查 p3 followup

前版工作稿 SHA `6d8c2c261e2bbf62ddd767e6210fb44918121f9200323b7675717cb05b9aa112` 為歷史版本，該輪歷史 SHA `e6e548701a21be984b8bd2a89cafa58f43c8f4ed93ed7848642fb498371ecf0e`。[followup 音訊證據](p3-followup-link-evidence-2026-12-18.json) 逐題固定同一 manifest 的文字、聲線、乾聲與最終混音 SHA；製作註記描述 1.25 倍及合成背景，沒有獨立中間音檔 SHA 或另行 verification pin。[前版證據版本綁定](p3-followup-prior-rebinding-2026-12-18.json) 可反向還原前版。原音、決議及題文保留；未播放或生成，母語、聽審、權利、App 與時序仍待驗。

11 題用戶建議決定的當時主稿版本見 `../eleven-decisions-main-integration-2026-12-18/evidence.json` SHA-256 fee2453dd1f499e7c069e459e178252722de29dea8c13bdbf768e110835bc3c8；當時側車 SHA-256 939ddc58e971e98b30abcc07410d7663f0c4c19921be825df81bce73aa5bfe10。舊版 pin 為歷史；新問句需新音及驗證，不擴大舊決定。

### 12/20 新問法草稿 ID 與現版綁定

四句的[整合及反向還原證據](../four-phrasing-draft-id-integration-2026-12-20/evidence.json) SHA `bd7e66d100ce484b66b6cd173d4f1fda3de6850c136e1ec79e8b5b9b587d73c1`；此前各工作稿及側車 pin 均屬各自歷史版本，保留原證據，不自動擴大審稿範圍。

該輪歷史主工作稿 SHA `3340f10d6974f53a69993eea4d8ff70a47b6707c77184c2a00d217a4a9a66ca6`；本輪新增 `au-onboarding-paperwork.super.draft-new-228e92cf37b1`，移除該 ID 可還原原版 JSON。

該輪歷史側車 SHA `b7159fb5657cdc33da6897207a139455d99e8f8fb6624d9f5f4e48cdace5d804`；原審稿紀錄保留，側車僅追加版本提示，其內既有 scene pin 為歷史；本輪版本關係見上述獨立證據。此為不可發布草稿，新音、母語、權利、伺服器 ID 唯一性、usedPhrasingIds、既有及跨裝置進度均待工程與相關審查；不能宣稱相容。隔離 validator 前後均未通過，新增 ID 後觸發的其他缺項見證據日誌。


### 主管角色合入（2026-12-21）

將同版逐句證據核實的 17 句 `manager` 合入 schema4 工作稿；原問法、用戶改寫、題目及音檔保留。super 新 p3 未有同版已整合混音，未填 speaker／voice／audio／ambience；不以此擴大聲音採用。TFN 題前隔離版本不以本次角色合流聲稱已接。音權、顯示時序、素材與 UI 待驗，schema4 shelf 關、不可發布。

[證據](reviewed-manager-integrated-2026-12-21/evidence.json) SHA `70c3b8ea2da4656a04dc589dc56d952a6cec13368b1ca16df129c6b7154d7eff`，scene SHA `2eb2abf35e8f5074a353eef994f41064a171700dd2121b772cae655fceb341bb`，sidecar SHA `ab797863cf0b4df491502ff7f7e0f9dc0c7368a8a12ca61ab50633fdba67989c`。固定 iOS 07424b1 validator 與全部原音前／後 exit 1／1，30／13 項；先前版本與驗證均為歷史。

## TFN 已採用前提合入（2026-12-22）

依用戶對 11 題的明確決定及[隔離候選](../tfn-before-question-schema4-isolated-2026-12-20/README.md)，把 TFN 已開始工作及已準備可安全提供資料的繁簡前提逐字放入 `beforeQuestion`；三問法、正選、題目／問句 ID 與音訊欄位不變。此為一道題的新確認步驟，可能提供情境線索；虛構前提不等於法律結論，顯示、防洩答、讀屏及盲測仍待驗。

[反向版本與證據](reviewed-tfn-before-integrated-2026-12-22/evidence.json) 固定現行場面 SHA `6189278b34eca1dfeeb44af4187634c43ba573a12e04f39e2f9fdfb8c4cd32d0`、側車 SHA `ba5287e416f907847ac2f8a5968d76d610301b557abe4fbe2aef9259f1415458`；前版場面 `2eb2abf35e8f5074a353eef994f41064a171700dd2121b772cae655fceb341bb` 與側車 `ab797863cf0b4df491502ff7f7e0f9dc0c7368a8a12ca61ab50633fdba67989c` 為歷史。舊收件、音檔與題目 ID 不擴大使用範圍。使用新版 validator 的 format-only 前後各 13 項、均失敗，未核音檔；schema4 shelf 關閉，不可發布。
