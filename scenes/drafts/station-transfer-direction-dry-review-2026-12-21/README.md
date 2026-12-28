# 車站轉乘方向兩段乾聲審稿

[聽審頁](index.html)從以 `scenes/drafts` 為根的本機 HTTP 服務開啟。兩段皆為新 Kore 乾聲、未經使用者聽審；p3 尚缺環境音，1.0／1.25 為請求速率而非實測。各自通過只適用該乾聲，不代表混音、素材權利、正式場面或發布通過。播放器僅在人手點擊核對後載入，不自動播放；此工作未播放、解碼或混音。

[清冊](manifest.json) SHA `a8a044f6a4d55343a961f23ead6a6672427bc1f21e7376d4d9a961b527d1b9cd`；已與[工作單](../station-transfer-direction-tts-prep-2026-12-21/jobs.json)、[產製日誌](../station-transfer-direction-tts-prep-2026-12-21/results/journal.jsonl)、固定場面、逐字、檔案大小及 SHA 逐段核對。音檔引用原候選路徑，不另複製或覆寫。成本與音權仍待核；原音、原有免重聽與已通過的其他乾聲不受影響。

選項與意見逐段記錄，未決可匯出；需要修改須填意見，通過前須在本頁核對該音檔。此頁使用專屬 storage key 和 Web Locks，衝突、損壞或不支援時不覆寫，仍可匯出標明未儲存的草稿及下載原始備份；未存離頁有提示。不自動傳送資料，備份／匯出包含使用者原文。

無音離線檢查：`node test-bindings.mjs` 核來源、兩音 bytes 與逐段綁定；`node test-storage.mjs` 核儲存與競態；`test-form.cjs` 使用既有 jsdom 在隔離模擬 DOM 驗證逐段選擇、必填意見、匯出及不自動播放。此測試不證實真實瀏覽器播放、下載與無障礙表現。


2026-12-22 版本註記：[原完整場面封存](../station-transfer-authoring-work/reviewed-gate-after-resolution-2026-12-22/scene-before.json) SHA `d5f3552df9bd5166d5824f378a21dee1a21f2d2737418bdbec40206cbe0cfce7` 為產製時歷史來源，與現行整場版本不同。`test-bindings.mjs` 嚴格核原 bytes，並僅逐欄比較現稿 direction 整題與該歷史題；不將其他題目或整場舊採用決定套至現稿。歷史缺失／污染及現稿 direction 改動必須失敗，其他題差異可存在；不改音檔、使用者決定或頁面儲存。
