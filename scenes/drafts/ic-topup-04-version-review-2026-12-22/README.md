# IC 卡取卡題版本確認

[index.html](index.html) 對照同一題不同來源：12 月 7 日較中性題前版已有題級「可採用」收件；12 月 15 日補充匯出又對六場 v6 原版逐題採用，其中第四題題前寫卡片在出口且無找零。兩筆決定各限其版本，不能將任一版自動視為使用者解決兩版差異。原版及中性文字的三張原圖皆有出口卡片／無找零線索；改中性文字並不消除圖內線索。使用者可沿用 v6、改中性但保留原圖、選中性並另製減少非必要線索的新圖、暫緩或提供其他意見；新圖尚不存在，須另製及再審。

固定 [manifest.json](manifest.json) 記載兩份原收件、v6 原逐題稿、中性版 data、原圖轉檔評估及三張 PNG SHA；各原件的精確 bytes 於本目錄保留。圖片依來源 viewBox 轉檔，並非真實機台、圖權或實機驗收。第四題圖片與時序風險仍待決。單題決定不擴及其他題，不自動發布。

本頁專用 localStorage key `tuji-ic-topup-04-version-review-2026-12-22-v1`；無預選，可保留未決備註；選其他方向須填說明。儲存於 Web Locks 內比較版本、採取當下輸入，壞暫存禁止覆寫並可備份，離頁提示未保存。匯出包含 manifest SHA 與原文，不自動傳送；分享前請檢查。`NODE_PATH=/Users/rex/Desktop/tuji/tuji-web/node_modules node test.cjs` 使用隔離 jsdom／假鎖測來源 pin、未預選、鎖等待中的必填、匯出、競態及損壞資料；該 jsdom 測試本身未驗真實瀏覽器；另見下方隔離 Chrome 測試。讀屏、觸控和實機下載仍未驗。


`node browser-test.mjs` 以 Node 26、獨立暫存 Chrome profile 與隨機本機網址，使用 Chrome DevTools 在 390px 寬視窗載入頁面，確認三張圖載入、沒有水平溢出、無預選、選 C 暫存並重載、匯出 JSON 的題目與內容。可用 `TUJI_TEST_CHROME` 指定 Chrome 執行檔。測試只使用隔離資料及暫存目錄；不檢查聲音、畫面實機可讀性、螢幕閱讀器或手動點擊體驗。
