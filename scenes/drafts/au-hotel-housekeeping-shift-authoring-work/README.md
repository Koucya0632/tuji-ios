# au-hotel-housekeeping-shift：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成的 schema 3 稿；題前／答後、日文字幕、受審版本、回應譯文、畫面及動作留在 `review-sidecar.json`，不能把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `8ffe1067d9abb7e143ee9442e8490f166cec64bedabaeea79cf8f71111ce0370`、原始收件／範圍 `5eb93af5be81edf5a6776734cdab82a2628017acfb334f0a1ec4db4f7ec3987e`、隔離候選 SHA `fe9cc15154d1c8f7d5349695f07b55a430b3e47721217d2e7f33535d90f10439`。本包 6 題依同版來源核對繁簡選項、正選、問法及音軌；咖啡吧台採校準整合 v2 與固定題級證據。日文字幕採用不擴大為日文選項、介面或視覺；候選日文選項保留側車，未填入工作稿。前四題主管、後兩題房客，角色不可偷換；勿擾、進房及房務不當已完成。

`schemaVersion: 3`、`revision: 1` 僅目標格式及初版。客群及權益沿隔離候選、仍須正式核定；未核定的 title、summary、wordIds 不填。`tuji-track-sha256` 是內部綁定，不當正式問法 ID；現行 enum 不支持的角色不偷換，保留側車。舊例與待決文字不得作發布定案；題前不得提前展示答後個案。

`audio-evidence.json` 固定 24 筆音訊文字、來源、聲線與 SHA；工作檔只核 bytes 並複製，不播放、解碼或生成，不以雜湊冒稱已聽審、授權或擴大免重聽。純動作不造口語。圖片、角色、制度、安全、字幕與動作時序仍需另核。

## 隔離純資料驗證

臨時目錄執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[完整日誌](validator.log)有 26 行問題、驗證未通過，涉及 title、summary、wordIds、問法正式 ID、角色或無口語回應；逐項以日誌為準。前置欄位缺失可能使後續檢查未觸發，不代表後續已通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json `9adcdfdb0b483d118ab51ed085c471e28897557aaaadd57f6bb0f978cb8fffe7`
- review-sidecar.json `6c3fc580212058dc15ab6e3f73e154564dec4b4a5069d43597fbc7fec74e7984`
- audio-evidence.json `93d77f588aadcbb4733525d11583745eea8974b785f6c15e0293d460dbdb0157`
- validator.log `e1b950f747c538e2129432aa63165a2c5b9be43c1cad70c817984396ad4a3098`
