# topup-05 唯讀畫面獨立複核

受審候選 SHA-256 `5285bd722a24e69fbe67b5d11f100b59b43c1c4123b829c1aa26e91a6cb0e4c8`，來源 `scene-working.json` SHA `9220c7f54bf357d2a5fa6f90fe1a66942ef87620db6fe2ddc86451d9c9ad6ea5`，側車 SHA `d1f983e8f3ff5818c8dc8b8f9d6be6ca997cf7be5ee54636e06e8b9720d9a511` 均直接核對。側車 12/07 的題級可採用為版本 `ae560a673e5843b0bc72706dc54ef7d1e6aa5ebf19e29db0ea1017d2b27647c4`，不自動涵蓋此模型轉換。

對照三份 SVG 的實際 bytes 與側車雜湊均相符；逐個解析所有 SVG 文字座標，機台區皆為四行，候選 heading/detail 按 y 座標保留原有的日文文字及上下次序：p1 原餘額、加值額、殘額；p2 餘額、原餘額、加值額；p3 原餘額、加值後餘額、加值額。三版皆顯示 1,500 円為加值後餘額，其他數字分別是原 500 和加值 1,000；p1「残額」和其餘「残高」在此情境皆可理解為餘額，日文母語及真實機台語用待審。側車外層 A/B/C 映射依序 `b,c,a`、`a,c,b`、`b,a,c`，候選 `choiceOrder` 一致。這是文字與順序核對，非 SVG 圖像位置、顏色或字級重現。

以 JSON 比對候選反向刪除 topup-05 的 beforeQuestion、清除三個新增 phrasing 後，直接在記憶體反向比較確實回到主稿；未執行會寫入候選的 builder。直接看候選，新增的 beforeQuestion 等於原 goal，告知選卡片餘額但沒有明寫數字；機台必須顯示的數字是答題內容，並非題前洩露中文正解。完成狀態與 500+1000 的算式也可能提供間接線索，題意本身要求從畫面選餘額，是否可接受仍需盲測；不能推定使用者已接受新增確認步驟。

靜態檢視 iOS `aa374ec` 的 `screenQuestion` 與 `ScreenMockView`：唯讀題隱藏舊 goal，渲染 heading、detail，空按鈕列表後顯示外層選項；Android `858a385` 的 `ScreenMockView` 同樣顯示 heading/detail 並循空 buttons 輸出，外層選項的完整互動與所有實際畫面本次未實測。候選可表示內容次序與外層 ID 排序，不代表兩端畫面已端到端確認、圖中布局像素一致或 schema4 已上線。beforeQuestion 的確認、返頁、讀屏和小螢幕時序仍待測。

隨附 before/after validator logs 顯示 topup-05 四項問法數量／角色／快速音訊錯誤在候選中消失，兩項 `response.text` 空與 `wordIds` 缺失仍在；日誌並非本複核重新執行，亦不證明模型載入、SVG、音訊或使用者採用。其餘題目與正式 ID／舊進度、語音權利、詞條、母語、跨端驗收仍未完成。未播放或修改音訊、主稿與候選。
