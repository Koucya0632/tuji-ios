# au-first-shift：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成的 schema 3 稿；題前／答後、日文字幕、受審版本、回應譯文、畫面及動作留在 `review-sidecar.json`，不能把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `622dbef30421f5170e2ff2189f2f5f932da0b239608a30da35c8abf189b97f89`、原始收件／範圍 `7d23e105a3981d30d023da0b739c6fda6902a75b1381ba49764a612ccc3da1f3`、隔離候選 SHA `133b533f27671881d9b18e8be22f8a2ed8fcfbcf753c44609069ce46e0fd4c9b`。本包 6 題依同版來源核對繁簡選項、正選、問法及音軌；咖啡吧台採校準整合 v2 與固定題級證據。日文字幕採用不擴大為日文選項、介面或視覺；候選日文選項保留側車，未填入工作稿。clock-in 為虛構 app 模擬，無口語回應，不得假稱真打卡；主管／同事角色保留側車。

`schemaVersion: 3`、`revision: 1` 僅目標格式及初版。客群及權益沿隔離候選、仍須正式核定；未核定的 title、summary、wordIds 不填。`tuji-track-sha256` 是內部綁定，不當正式問法 ID；現行 enum 不支持的角色不偷換，保留側車。舊例與待決文字不得作發布定案；題前不得提前展示答後個案。

`audio-evidence.json` 固定 23 筆音訊文字、來源、聲線與 SHA；工作檔只核 bytes 並複製，不播放、解碼或生成，不以雜湊冒稱已聽審、授權或擴大免重聽。純動作不造口語。圖片、角色、制度、安全、字幕與動作時序仍需另核。

## 隔離純資料驗證

臨時目錄執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[完整日誌](validator.log)有 28 行問題、驗證未通過，涉及 title、summary、wordIds、問法正式 ID、角色或無口語回應；逐項以日誌為準。前置欄位缺失可能使後續檢查未觸發，不代表後續已通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json `a7fb795130b703a5c53dd92083d59d474c821293f3c7ac9b00c0f60064f9a5cd`
- review-sidecar.json `3702ca66ad3aeb9583656f9788b4514aeaa56fe56a4bff76f9fa74b0c54c727b`
- audio-evidence.json `7e5867c935748ecdacc322626b1a849ab58517872525336799d90e6e7d06deb4`
- validator.log `f19b2ba001d5bb952fdcb6318ba22caec315ea77facdd138187c48bce7d77ad7`
