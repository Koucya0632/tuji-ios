# 排班畫面選擇：預覽版 v2

本頁展示固定來源的三張原 SVG，以及使用頁面視窗形成的可逆裁切預覽。原始素材與來源 `manifest.json` 不變；manifest 內的 v1 是來源清冊版本，並非此互動審稿版本。預覽並非正式採用，手機與無障礙仍待驗證。

互動版本及匯出 `version` 為 `shift-roster-display-review-2026-12-22-preview-v2`，使用全新獨立 key `tuji-shift-roster-display-review-2026-12-22-preview-v2`。先前 v1 key 中可能已有資料，這版不讀、不修改或遷移該資料。匯出檔名含 `preview-v2`，並固定原來源清冊 SHA。意見需自行匯出交回，不會自動傳送。

`node test.cjs` 使用模擬瀏覽器儲存與鎖檢查，非真瀏覽器或讀屏實測。

`node browser-test.mjs` 以獨立 Chrome profile 和隨機本機網址，檢查 390px 視窗六張 SVG 載入、無水平溢出、正式選項未預選、C 暫存及重載、JSON 匯出的題目與內容；可用 `TUJI_TEST_CHROME` 指定 Chrome。測試以 DOM/CDP 操作，不接觸既有使用者儲存；不代表真機觸控、字體可讀性或讀屏通過。
