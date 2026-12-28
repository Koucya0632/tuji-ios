# 五句改寫問法：乾聲製作準備

這是供獨立審查的作業工具與固定清單；本次沒有呼叫服務、讀取憑證或產生任何音檔。五句新聲音均未採用，不可發布；既有用戶接受與免重聽不擴及新音。聲音來源及使用權待核，實際費用未知。各 p3 還需要混合環境音，所有新音須逐段聽審、核對文字與權利。

清單 [jobs.json](jobs.json) SHA-256 `2a9bc423f0cd61b1ee207d379b5e9fda4f79b950d9a3aa4c32002edb743e1347` 固定五個場面 SHA、逐字文本、草稿問法 ID、建議語系、聲線和請求速率。澳洲合租最新版為 `5c9bfdc2675ebccd72e7756c734b34540294aa2a84e7771982b1c50384ccdf4a`；新問法 ID 是草稿，正式 ID 與進度相容尚未驗證。

日文參考同場 Kore 候選（[銀行清冊](../bank-account-opening-authoring-work/review-voice-candidates-2026-12-17/manifest.json) SHA `14c68b6208c8f4107cf064f176b192bd370419c2a6e6ffe82db1d4bc0d323232`；[診所清冊](../clinic-reception-authoring-work/review-voice-candidates-2026-12-17/manifest.json) SHA `39dd552f0467fdb0a1ceca40c7a1ba10037ee82c413105be051803db713a4e47`）。澳洲 Orus 只作有既有素材證據的候選，不代表新句已聽審或該聲線獲指定採用。`1.25` 是候選 API 請求值，不證實際速度，也不等同舊有後製加速方式。

[工具](generate.mjs) SHA `fb2be5f80d3b0c1f291d258acbaba5451a4b63185d8d9fd5e23b8225ba8af6ae` 僅在明確使用 `--run` 時才會讀取 `GOOGLE_TTS_API_KEY` 環境變數並請求服務，不讀本機憑證檔。它先核對清單與每個場面的 SHA、文字及 ID，最多依序請求五次，禁止跟隨重新導向；任何來源不符、輸出已存在或請求／寫入錯誤均停止，不覆寫、不自動重試。每次請求前後會在獨立 `results/journal.jsonl` 記錄狀態、來源與文字 SHA、請求值及成功的成品 bytes SHA，不記載金鑰、回應本文或錯誤詳細資訊。中斷後保留既有目錄與日誌；若日誌寫入本身失敗，可能只留下最後一筆嘗試紀錄，須人工釐清，不可據此假定請求未發生。

## 無音測試

執行 `node scenes/drafts/five-rewrite-tts-dry-prep-2026-12-20/test-offline.mjs` 僅使用注入的假服務與系統暫存目錄、假 bytes，不呼叫網路或音訊系統；測試後清除該臨時目錄。本次測試通過：五筆精確請求、既有輸出阻止重跑、第三筆失敗即停且保留紀錄、錯誤與金鑰不進日誌、無效回應、3xx 停止及來源 SHA 不符。測試檔 SHA `1cf16470051fceda4edfc305adbdcf287f7db0d1102833447d34bb2c41125d3b`。假測不證實服務可用、音檔格式、實際語速或聲音品質。
