# au-job-interview：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成的 schema 3 稿；題前／答後、日文字幕、受審版本、回應譯文、畫面及動作留在 `review-sidecar.json`，不能把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `9184ee8ecc23e9bb2920b7a79c4bad2c00abe682cd92bf61d10d99b460e13926`、原始收件／範圍 `96dab2059cf490ebcabaec14798e9c564babc153cce59175a4a6f19bd73da83a`、隔離候選 SHA `e160f475c5b4dcded890aa34d478df9d223835401ec297756f8c1cb7f536439e`。本包 6 題依同版來源核對繁簡選項、正選、問法及音軌；咖啡吧台採校準整合 v2 與固定題級證據。日文字幕採用不擴大為日文選項、介面或視覺；候選日文選項保留側車，未填入工作稿。start-date「最早／多快」和例答適配仍待使用者及母語審查；舊題僅歷史，不推下週一是最早。

`schemaVersion: 3`、`revision: 1` 僅目標格式及初版。客群及權益沿隔離候選、仍須正式核定；未核定的 title、summary、wordIds 不填。`tuji-track-sha256` 是內部綁定，不當正式問法 ID；現行 enum 不支持的角色不偷換，保留側車。舊例與待決文字不得作發布定案；題前不得提前展示答後個案。

`audio-evidence.json` 固定 24 筆音訊文字、來源、聲線與 SHA；工作檔只核 bytes 並複製，不播放、解碼或生成，不以雜湊冒稱已聽審、授權或擴大免重聽。純動作不造口語。圖片、角色、制度、安全、字幕與動作時序仍需另核。

## 隔離純資料驗證

臨時目錄執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[完整日誌](validator.log)有 26 行問題、驗證未通過，涉及 title、summary、wordIds、問法正式 ID、角色或無口語回應；逐項以日誌為準。前置欄位缺失可能使後續檢查未觸發，不代表後續已通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json `def0057976aaf105b063813ea24e1e78b665a717c8e6ce6d87f2b973dd93cdbe`
- review-sidecar.json `b0eabbc1968efdbb8bf207476573b05e30223aa0e6763b577683420b885b6c9a`
- audio-evidence.json `2b1b6412b2a2a9c7d10c46c7beb668d533f4d46bfe7453fd218079b44145802e`
- validator.log `f0825a009a358d19e6bfde061d4b5b0d864a808b99c99a503ccfb27206be7dc2`
