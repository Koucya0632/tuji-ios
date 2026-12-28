# 第一班圖鑑詞條：36 段乾聲聽審

[本地審稿頁](index.html)供使用者逐段聽審，需以 `scenes/drafts` 為根的本機 HTTP 開啟。三個詞、四個語系，各有詞頭與兩句，總共 36 段；27 段為 en-US／en-GB／ja-JP，另 9 段 en-AU 為澳洲候選，其 API 與雙端支援未證。每段未決、通過、需修改或稍後獨立記錄；選通過前須在當次頁面核對該音檔 SHA／大小，再由使用者手動播放。沒有自動播放、傳送或全批一鍵通過。匯出包括 36 筆狀態與原樣備註，未決保留為未決，不代表整批採用。

兩批由 web 圖鑑工作包固定工具各執行一次；本包將已生成 bytes 原樣攜入，無覆寫舊音，便於內容 PR #373 與本機審核。詞頭、例句及語系各有獨立 owner 類別；候選 key 與例句 slot **不是正式資料庫 owner ID**。這些都是新乾聲，速率 1.0 僅請求值、實際速率與費用未知；用戶及母語聽審、真實品質、授權與正式發布均未完成，通過只限各個受審乾聲。音檔未混音，非 App 或正式圖鑑已整合的證據。

[manifest.json](manifest.json) SHA `c1e84f67285ffcf400f0434b5fcd30ac3ddaa54f12aa8ceab7ca03bcf05e287c` 逐筆固定原文、候選 key／owner／例句位置、locale、voice、請求速率、檔案大小與 SHA；原始候選 SHA `79d81bc05ccabdb97b7c9f2c67f6b6b06a23352e9bf8fd9b614c3daa05a22656`、jobs SHA `090fc83934c2f8982fa8780421a15ab9d87a8745bf8af13cbc4d385bb0a64448`、歷史場面 SHA `3c1289cb09fa7aef31a6d5b70be9b053001173da953110649795a1b2f6886293`。該場面是歷史固定版本，不是對目前場面採用範圍的擴大。

[base journal](provenance/journal-base.jsonl) SHA `3b3f9a1ddca8bb13bc0ec2cdeb41c7dd261c8657542f928dfcc9182c3ba253fc`、[en-AU journal](provenance/journal-au.jsonl) SHA `55a180e33acaff9443dbb8450d971a0e8099c3d554737bf110805eb19d56a867`；[原始候選](provenance/candidates.json)、[jobs](provenance/jobs.json) 與 36 段音檔均為原 bytes，逐筆与 journal 核對。來源 web 工作包保留原有資料，無新呼叫 TTS；本次未播放或解碼音檔。

本頁使用專屬 localStorage key，不覆寫其他頁資料；沿用獨立受審儲存邏輯，對損壞資料、跨分頁衝突、無 Web Locks 或儲存失敗保留原值，匯出標示未存草稿，並可下載原始暫存備份。未存內容離頁提示；匯出與備份包含使用者輸入文字，分享前請檢查。實際用戶瀏覽器播放、下載與無障礙仍須人工確認。

無音離線測試 `node test-bindings.mjs`、`node test-storage.mjs`、`node test-form.mjs` 通過：核全部來源／36 個 bytes 身分、分組和獨立決定、未決備註、驗檔守門、假 DOM 保存／匯出與儲存衝突；不等於真實瀏覽器或音訊驗收。本機服務 `127.0.0.1:8768` 在建立當時對頁面及 36 音檔 HEAD 回應 200 且長度相符，服務可用性可能變化。

- `index.html` SHA `0c9c0a9a0f287bf37db7da15764fecc909b39098f1a544c8696296197fc102cd`
- `app.js` SHA `788dc03abb44ffd00b6b1d1697aa0d53420add57e352b7ba9aa1bac412448c11`
- `storage.js` SHA `f21fe06d1bacea2132f33f97dc87c433c8d667f78f290a13a2bdb5bcff75dbb8`
