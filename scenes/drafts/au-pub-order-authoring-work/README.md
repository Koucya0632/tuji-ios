# au-pub-order：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成 schema 3 稿；題前／答後、原始版本、視覺三版、回應譯文、動作及時序保存在 `review-sidecar.json`，不能把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `a96e158dc6df8193330839388e950cb3f6f3c622899a96ad910198f9dc7f7f34`、原始收件／範圍 `f3c0030ecf265e962c4eb5cfd56fa5917cb4e84d3b46681138f5900baa294dcc`、隔離候選 SHA `79dff59f5afc91dee6ca0027ccde2f16c65cc1da0749354a2e1f86610ec0a02d`；本包 6 題及候選來源與版本固定在側車。繁簡文字與穩定正選按可核來源保留；日文字幕採用不擴大到日文選項、介面或畫面。虛構週末 15% 附加費告示必須預先顯示；接受不等於付款。兩語收件依各自題版及語言保留。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅目標格式及初版，不代表可發布。客群、權益沿隔離來源待正式核定；title、summary、wordIds 不假填，沒有可靠正式問法 ID 或角色時留空而不偷換。無聲畫面完整版本保留側車，未放佔位畫面冒充可操作；原題 ID 不變。舊例與待決文字不得作發布定案，圖片、角色、內容安全、字幕及動作時序待核。

`audio-evidence.json` 固定 24 筆有聲音軌文字、來源及 SHA；工作檔僅核 bytes 並複製，不播放、解碼或生成。無聲題不造音檔；聲線若無充分證據保留未定，不以雜湊冒稱已聽審、授權或擴大免重聽。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 臨時目錄執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[完整日誌](validator.log)有 38 行問題、驗證未通過，涉及 title、summary、wordIds、問法正式 ID、角色、無聲畫面或無口語回應；逐項以日誌為準。前置欄位缺失可能使後續檢查未觸發，不能推為通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json `2f0b37749df96a10a1ea562dadc8bcb1e06038aab7869b0ff1d0df9a33a92884`
- review-sidecar.json `a505b6725cf41dd6a88541339834b886bf4bf52cea8bfc500e1473fe9aab14e3`
- audio-evidence.json `b126f42f60c69b27e6d71a9987940694660d7c81e56d37b0f06d545707860f0e`
- validator.log `cecae63f8c81620f9332b55a64ef385831c23f3b5afe6822c76fddd3bcefa84d`

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/f3c0030ecf265e962c4eb5cfd56fa5917cb4e84d3b46681138f5900baa294dcc.json)原 bytes SHA-256 `f3c0030ecf265e962c4eb5cfd56fa5917cb4e84d3b46681138f5900baa294dcc`；來源 `docs/content/scenes-three-audiences/au-realistic-silent-review-intake-2026-12-07/originals/tuji-au-pub-realistic-v3-review.json`。側車 12 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `2f0b37749df96a10a1ea562dadc8bcb1e06038aab7869b0ff1d0df9a33a92884`，現行 SHA `79cc520dbda0becfb79e15eb9733be805290c020af7b6ee9011b3e65e34d62e1`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `4b205d2b183c1ce1d47feec082bf15dd54d4a48f820987785423cd5dfe649234`，exit 1。不可發布，仍須獨立複核。

## 已接受摘要的答前限制

[側車](review-sidecar.json) 記錄同字直接指向唯一正選的題目及答前不可展示摘要的限制；顯示時點未經使用者決定，仍須防洩答與 UI 驗證。側車修改前 SHA `a505b6725cf41dd6a88541339834b886bf4bf52cea8bfc500e1473fe9aab14e3`，本版 SHA `c49782d652dc567435195cfd79c8dd088f17328dd7f6757ffd0a051d237b48a8`；既有審查只適用其固定舊版本。本次待獨立複核。

2026-12-18 補充逐語標題／摘要線索：見[側車](review-sidecar.json)；僅記唯一正選主題的靜態建議，盲測與實際時序待驗。前側車 SHA `c49782d652dc567435195cfd79c8dd088f17328dd7f6757ffd0a051d237b48a8`、本版 SHA `644311af76dba0a71088595a205b2870ce4d1f491556f9ce14ad0760876e1958`；待獨立審查。既有必要安全與加價顯示不變。
