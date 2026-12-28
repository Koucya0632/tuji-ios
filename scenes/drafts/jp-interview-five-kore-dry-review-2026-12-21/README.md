# 日本面試五段 Kore 乾聲聽審頁

隔離候選，待獨立審查；[聽審頁](index.html)需從以 `scenes/drafts` 為根的本機 HTTP 服務開啟。五段均未獲使用者聽審或採用，通過只限所選乾聲，不代表正式整合、權利、整場或發布通過。播放器只在使用者點擊後核對檔案大小與 SHA 成功才載入，不自動播放；本次未播放或解碼。

[清單](manifest.json) SHA `f5f87c76e474ef8758cd7c8fbeb47974cce7aa3031a33f1d8465ad56fe2207dd` 固定五段文字、草稿 ID、場面 SHA、音檔大小與 SHA，來源為 [jobs](../jp-interview-five-kore-tts-prep-2026-12-21/jobs.json) SHA `b60e3baf95f85b5bddc53176f6e2f70bebb1ea1db6996c1920db249dc0d1d4d2` 與 [journal](../jp-interview-five-kore-tts-prep-2026-12-21/results/journal.jsonl) SHA `88cd438bb5f3e9a89ba9357d36bede6316642671b7ebb98df2a99645b5f08312`。速度為請求值，成本與權利未驗；舊音不覆蓋。

沿用既有五段審稿頁的儲存邏輯，使用獨立 storage key；存檔使用 Web Locks，損壞、讀取失敗、不支援鎖或多分頁衝突時不覆寫，可匯出標示草稿及下載原始備份。要求修改需填意見，通過前須於本頁此次核對音檔。匯出和備份含輸入文字，不自動傳送。未儲存離頁提示；未實測使用者瀏覽器、下載、播放或無障礙裝置。

無音測試 `node test-bindings.mjs` 和 `node test-storage.mjs` 通過；前者核對清單、日誌、五檔 bytes 與 pass 條件，後者覆蓋損壞、保存競態、衝突、無鎖及讀寫失敗。測試不等於真實瀏覽器 UI 驗證。

- `index.html` SHA `23a82e6da63504bd1d616f5c81d43f8bd85d57f45d38f69cc3c344a05e8d9331`
- `app.js` SHA `4a93813065923449ac0e876f32c548b2cb1650f2be282126ea214c11351de544`
- `storage.js` SHA `f21fe06d1bacea2132f33f97dc87c433c8d667f78f290a13a2bdb5bcff75dbb8`

獨立複查：五段顯示文字、固定清冊、產製日誌與音檔大小及 SHA 均一致；頁面不自動播放，逐項標記通過前會核對該音檔。專用儲存、衝突及匯出功能的離線測試通過；本次未操作實際瀏覽器或使用者儲存，未播放或解碼音訊，實際播放、下載及無障礙仍未驗。
