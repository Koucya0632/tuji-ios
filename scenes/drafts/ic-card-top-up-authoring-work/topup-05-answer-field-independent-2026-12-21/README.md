# topup-05 明確結果欄位提案獨立複核

受審 `scene-proposal.json` SHA `445caeed20a4e0c8ce58f3ee0cae225df0b43a4e8e56e3d07a2e46df51796141`，來源唯讀候選 SHA `5285bd722a24e69fbe67b5d11f100b59b43c1c4123b829c1aa26e91a6cb0e4c8`。逐語比較 `response.answer` 繁中 `1,500 円`、簡中 `1,500 日元`、英文 `¥1,500`，皆與唯一正選 a 完全相同。將該 response 在記憶體還原空文字並移除 `wordReveal` 後，整份 JSON 與來源相等：只有結果欄及保護標記兩項改動。原 beforeQuestion 保留「完成加值、選餘額」，沒有提供具體正確金額。

這是尚未支援的契約，不是可交由現有 App 解碼的場面：iOS `aa374ec` 的 `SceneResponse` 僅解 text/action/audio/voice，無 action 且缺 text 時會拒絕解碼；不能因 JSON 有 answer 就認為 App 將顯示它。建議結果欄要與 text/action/音檔互斥，定義各目的地所需語言、答對後顯示、錯答與跳題及舊版 fallback；標籤與讀屏亦須正式實作和測試。

`wordReveal: afterResolution` 是題目關聯詞條的防洩答意圖，不是 response.answer 的顯示授權。此題仍缺 `wordIds`，即使補上標記也未證明答前詳情、走一遍、其他入口、錯答重試、過期事件或輔助技術無洩答。原題前情境與確認仍要核實各平台在隱藏舊 goal 時可見及不提前提供正確金額；題目前往詳情或其他路徑是否提前顯示 answer，必須由將來的契約與跨端測試保證。

附帶 validator 前／後日誌分別顯示 `response.text is empty`／`response.text missing`，且都報 `wordIds must be an array`；符合 README 尚不支持的界線，不能視為驗證通過。本次未重新執行工具，也未修改主稿、候選或音訊。結果欄和標籤尚無產品支援或使用者採用；素材、圖鑑、母語與雙端驗收仍待處理。
