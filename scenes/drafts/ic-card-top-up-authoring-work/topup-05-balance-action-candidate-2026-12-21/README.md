# topup-05 餘額選擇答後動作：隔離候選

**未獨審、未採用、不可發布。** 此候選以相鄰 `topup-05-readonly-candidate-2026-12-21/scene-candidate.json` SHA `5285bd722a24e69fbe67b5d11f100b59b43c1c4123b829c1aa26e91a6cb0e4c8` 作固定輸入，僅將 topup-05 空的 response 改為本地化 action：繁中「選擇 1,500 円」、簡中「选择 1,500 日元」、英文「Select ¥1,500」。數字逐字來自同版唯一正選 a，選擇是原題前「選出／选择／choose」指示；前加的動作詞及組合是**本次新提案**，並非使用者已逐字採用的句子。說明仍為餘額是 1,500 圓，不稱實際已做動作或讀出了口語。

來源 `../review-sidecar.json` SHA `d1f983e8f3ff5818c8dc8b8f9d6be6ca997cf7be5ee54636e06e8b9720d9a511` 的 topup-05 題級可採用版 `ae560a673e5843b0bc72706dc54ef7d1e6aa5ebf19e29db0ea1017d2b27647c4` 含三語題前及唯一正選；題級審核不擴為此新 response、前一輪唯讀轉換或 UI 採用。iOS 答後以「你可以做」呈現 action，Android 使用「動作／动作／Action」標籤；兩端 action 均不顯示語音播放按鈕。答後「選擇」可能被理解成真機的下一步操作，實際畫面、讀屏、時序與語意是否恰當仍待審核。

執行 `python3 build.py` 固定來源 SHA、核對題級狀態、三語正選與輸入、檢查還原原空 response 後完全相同，生成候選 SHA `0ea96023f1817dabbada762bad13ff5f271455ff54059aa1be3687828365eeb7`。未播放或修改音訊，未更動受審候選、主稿或側車。

固定 iOS `aa374ec` 的 validator SHA `f1a9eab227959eea323fdc691dbbb457b3836357b2d281e63b12c88e5c5face2`、`--allow-schema4` 與同一音檔複本： [前](before.log) exit 1、34 行；[後](after.log) exit 1、33 行。候選消除 topup-05 空 response 驗證錯誤，該題 `wordIds` 仍缺；整場 01–04 及 06 的未完成項、04 視覺裁決、原候選額外確認與圖片轉換、詞條依賴、素材權利、母語及雙端真機測試全部仍在。既有音訊的免重聽範圍不變。
