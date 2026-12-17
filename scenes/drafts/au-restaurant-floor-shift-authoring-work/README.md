# au-restaurant-floor-shift：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成的 schema 3 稿；題前／答後、日文字幕、受審版本、回應譯文、畫面及動作留在 `review-sidecar.json`，不能把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `02339ecc5cf18772dae14481dfde8219a3991d80cf4d8b701dd1726817698e8f`、原始收件／範圍 `79b6194caeb8402ac9e32a17cd4ef121afd7919b200fbb073a1aee81f96982e5`、隔離候選 SHA `3a993e0dbf9b5132ca5131dfff7489e818b9b69d8b6393b301a7927cdeac96c7`。本包 7 題依同版來源核對繁簡選項、正選、問法及音軌；咖啡吧台採校準整合 v2 與固定題級證據。日文字幕採用不擴大為日文選項、介面或視覺；候選日文選項保留側車，未填入工作稿。過敏／麩質只表達詢問廚房，不能保證安全；答對及答錯後的原順序與錯答不重試保留側車，未宣稱 UI 實作。

`schemaVersion: 3`、`revision: 1` 僅目標格式及初版。客群及權益沿隔離候選、仍須正式核定；未核定的 title、summary、wordIds 不填。`tuji-track-sha256` 是內部綁定，不當正式問法 ID；現行 enum 不支持的角色不偷換，保留側車。舊例與待決文字不得作發布定案；題前不得提前展示答後個案。

`audio-evidence.json` 固定 28 筆音訊文字、來源、聲線與 SHA；工作檔只核 bytes 並複製，不播放、解碼或生成，不以雜湊冒稱已聽審、授權或擴大免重聽。純動作不造口語。圖片、角色、制度、安全、字幕與動作時序仍需另核。

## 隔離純資料驗證

臨時目錄執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[完整日誌](validator.log)有 30 行問題、驗證未通過，涉及 title、summary、wordIds、問法正式 ID、角色或無口語回應；逐項以日誌為準。前置欄位缺失可能使後續檢查未觸發，不代表後續已通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json `82591a44f8de3412bc5413f3d5c37b5459c4eb1e4340cd18a698972fab20be03`
- review-sidecar.json `ff44cbc85a394103ea2ce5bec7aae5822d05439a2ebf9e21ef05ccc7f434645b`
- audio-evidence.json `cac32eb34aa65cca47acdfb101a98a1412da9e502321e2fceea6cd58be6d1436`
- validator.log `fb39f5e5d3774c8581c011a8b9970e64856f94ef47acb6895eae38f80ab20459`
