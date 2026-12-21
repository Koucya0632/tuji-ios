# au-restaurant-floor-shift：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成的 schema 3 稿；題前／答後、日文字幕、受審版本、回應譯文、畫面及動作留在 `review-sidecar.json`，不能把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `02339ecc5cf18772dae14481dfde8219a3991d80cf4d8b701dd1726817698e8f`、原始收件／範圍 `79b6194caeb8402ac9e32a17cd4ef121afd7919b200fbb073a1aee81f96982e5`、隔離候選 SHA `3a993e0dbf9b5132ca5131dfff7489e818b9b69d8b6393b301a7927cdeac96c7`。本包 7 題依同版來源核對繁簡選項、正選、問法及音軌；咖啡吧台採校準整合 v2 與固定題級證據。日文字幕採用不擴大為日文選項、介面或視覺；候選日文選項保留側車，未填入工作稿。過敏／麩質只表達詢問廚房，不能保證安全；答對及答錯後的原順序與錯答不重試保留側車，未宣稱 UI 實作。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅目標格式及初版。客群及權益沿隔離候選、仍須正式核定；title、summary 尚未填；一題已有 wordIds 工作候選，其餘未填。`tuji-track-sha256` 是內部綁定，不當正式問法 ID；現行 enum 不支持的角色不偷換，保留側車。舊例與待決文字不得作發布定案；題前不得提前展示答後個案。

`audio-evidence.json` 固定 28 筆音訊文字、來源、聲線與 SHA；工作檔只核 bytes 並複製，不播放、解碼或生成，不以雜湊冒稱已聽審、授權或擴大免重聽。純動作不造口語。圖片、角色、制度、安全、字幕與動作時序仍需另核。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 臨時目錄執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[補錄前歷史日誌](validator.log)有 30 行問題、驗證未通過，涉及 title、summary、wordIds、問法正式 ID、角色或無口語回應；逐項以日誌為準。前置欄位缺失可能使後續檢查未觸發，不代表後續已通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json 歷史版 `82591a44f8de3412bc5413f3d5c37b5459c4eb1e4340cd18a698972fab20be03`
- review-sidecar.json `ff44cbc85a394103ea2ce5bec7aae5822d05439a2ebf9e21ef05ccc7f434645b`
- audio-evidence.json `cac32eb34aa65cca47acdfb101a98a1412da9e502321e2fceea6cd58be6d1436`
- validator.log（歷史） `fb39f5e5d3774c8581c011a8b9970e64856f94ef47acb6895eae38f80ab20459`

### 圖鑑詞條工作候選（待獨立複核）

本次於 1 題補入既有 zh-en 英文詞頭工作候選；逐筆來源、原句和限制見[批次證據](../au-wordids-batch-2026-12-17/evidence.json)，SHA-256 `910a0cca6da7bc87ffd5dca93340a777eb3509a684a5295aa4828579e987b0b1`。詞義相符不證澳洲變體、口音或素材已核。本次前 scene SHA `82591a44f8de3412bc5413f3d5c37b5459c4eb1e4340cd18a698972fab20be03`，現行 `1f9b48342852ea589db56cbdde45f4259aecf227bada591eab1548e96138e27d`。既有日誌與舊審查僅適用歷史版本。以現行工作稿隔離重跑的[驗證日誌](validator-wordids-2026-12-17.log) SHA `41242b8fe62ae18dc8dfe826c06a6dcb15defc329ab33d8f22ea8031d9aef751`，exit 1，29 行，仍未通過。

詞義對應不等於用戶採用詞條，也不保證答前可見安全；僅作答後候選，工作包無法保證實際呈現時序，畫面、權利、母語、UI 和防洩答仍待驗。其他題未強配；本包不可發布。

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/79b6194caeb8402ac9e32a17cd4ef121afd7919b200fbb073a1aee81f96982e5.json)原 bytes SHA-256 `79b6194caeb8402ac9e32a17cd4ef121afd7919b200fbb073a1aee81f96982e5`；來源 `docs/content/scenes-three-audiences/au-realistic-review-intake-2026-12-07/originals/tuji-au-restaurant-floor-realistic-v3-review.json`。側車 7 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

### 角色文案原始收件（待獨立複核）

[共用原件及四項版本對照](../role-copy-original-2026-12-17/README.md)保留附件與候選 bytes；僅限所列角色或開場文案，不擴及 speaker schema、其他題、音訊、權利或 App。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `1f9b48342852ea589db56cbdde45f4259aecf227bada591eab1548e96138e27d`，現行 SHA `4d10d4d70bdc5683c75caab340fdf271e635450a1598d59486d75485278acec3`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `68aa02d5afd00000e03f7f24a5e2f4f2910377732654b6847e327f8f96dc3f36`，exit 1。不可發布，仍須獨立複核。


## 2026-12-18 p3 引用與既有證據

本次 p3 前版場面 SHA `f93c04263697c725e53829c0ee7f3823f3142e69356877c9973b030098a2852a` 為歷史版本，現行 SHA `6ba4b773b8e38c3e21fd68df5bcb81feda489a8bc3ea52fba8f8f580a5eeb3c6`；[p3 與既有證據版本綁定](p3-prior-evidence-rebinding-2026-12-18.json) 核對移除新 p3 ID/audio 後逐題與前版完全一致，原證據及收件均保留。此為隔離工作稿；來源、聲音權利、母語、App 播放／時序及格式驗證仍未完成。


## 2026-12-21 已審說話者合入工作稿

現行 [scene-working.json](scene-working.json) SHA `d279f50b352aeda7594e88b7f444f11018684673644907a068aa215cbae1830c`，先前 `6ba4b773b8e38c3e21fd68df5bcb81feda489a8bc3ea52fba8f8f580a5eeb3c6` 與本頁舊 pin 均為各自歷史版本；舊稿逐 bytes 保存在 [scene-before.json](reviewed-roles-integrated-2026-12-21/scene-before.json)。已依逐句同題、文字、聲線、原始角色及音檔 SHA 加入 18 customer、3 manager；題目 ID、revision、文字、選項及原音不變。移除所列 speaker 並還原 schema 3 後等於舊稿。schema 4 只用於隔離工作稿，不代表正式 index、App 或 shelf 已接。

[逐句證據](reviewed-roles-integrated-2026-12-21/evidence.json) SHA `8ecc753fa582249e753908367bd54a22652ca0a112d21a6c4bfa10346b380b6f`，現行側車 SHA `af215be562b79af02213f1543dfc03eb0cd7484d24fe43e978e28fd0f1b06b13`；既有側車與證據 pin 保留歷史，不擴大用戶對角色 enum、聲音、UI 或時序的採用。49 個舊音檔均核 bytes 且未修改，未播放或解碼。使用者已表示母語審查通過，仍不代表聲音權利、最終素材或 App 驗收。

固定驗證器（SHA `02ad8966564292f6b92490cfb8db82a376da37139051d37702125e1b9fcefab6`）在臨時目錄放入全部現有音檔、未提供詞表，[前](reviewed-roles-integrated-2026-12-21/validator-before.log)／[後](reviewed-roles-integrated-2026-12-21/validator-after.log)皆 exit 1，分別 27／6 條問題；後版尚缺 6 題 wordIds；過敏題仍僅教詢問廚房，不保證安全。結果不代表詞條實際存在、音質、權利或發布已驗。

[可重跑驗證器](reviewed-roles-integrated-2026-12-21/verify.py) 核對逐句來源、音檔 bytes、歷史側車及前後 validator；若現行主稿已不同，會明示只驗本次封存版，不能將結果冒稱適用現行主稿。可用 `python3 -O` 執行，驗證不依賴 assert。
