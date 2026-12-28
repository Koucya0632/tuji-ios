# locker.p2：說話者及語速欄位隔離候選

**未獨審、未採用、不可發布。** 此候選只替 `first-shift.locker.p2` 補 `speaker: manager`、`speed: normal`，不填 `ambience`，不變更 role、wordIds、任何文字或音檔。這是來源標記到產品欄位的映射候選，不等於實際聽感、聲線、音床、權利或用戶對新 metadata 的核准。

## 逐欄來源與限制

- `speaker: manager`：題級原稿的 `speaker` 是「店長」，該題的三問均屬該說話者，p2 文字與現稿一致；將店長映射成兩端 enum 的 `manager`。這是內容角色，不依聲音猜真人身份。
- `speed: normal`：本次固定**讀音修正**製作 manifest 的該筆為 `role: review`、顯示文字 `私物はこのロッカーを使ってください。`，candidate SHA `0e33a140e658936f191c7f1e3ae8772911af0df908e0397047b3c26fe16cefc5` 與現行音檔一致；配套製作報告明述三段 p3 為快，其餘八段為一般速率。這支持以來源製作標籤映射 `normal`，不證語速的客觀數值或實際主觀聽感。
- `ambience`：保持缺欄。固定腳本文字顯示非 fast 分支對 raw 語音做音量及編碼處理，並沒有該分支添加本機音床；但 manifest 不綁當次腳本 SHA、沒有聲學聽審證明，也不能排除原始 TTS 中已有背景聲或其他未記錄處理。不得把原稿舊音的 `ambience_required: false` 推定為本版成品無音床。

題級 sidecar 原收件版 `115f7792bd0dbe1226c2470159fe48e87f343ba5da4b0c1f257c1777b8d062c4` 記「可採用」；其清冊對應的**舊音** SHA `d894778f89a57f6fda6645f811787a469b58b6e9ea2b8cb44f3ea0426d66a2b3` 不同於現音，沒有用舊音的音訊參數作現音證據。讀音修正清冊另記來源審稿題版 `dd3bd659dfae75334c91b4825bb31a3ca19dcb82ff8c13cb7090b895ab5ade5d`，source role review、TTS 輸入以假名標示「私物」，候選狀態 `candidate_not_listened`。兩個題版與各自收件不應混為同一授權，尤其不代表修正音已獲複聽採用。

固定製作 manifest `source-manifest.json` SHA `ad26aaa82f1eae0ac6eaf261666099fd0dba7ab6a9b7daf270993f5688571636`，記 raw SHA `b6868f182e727f6ce967299e02ad5b4fdcb347ddaafce6e413a66064b1864a95` 與 candidate SHA `0e33…`。本次分別以 bytes SHA 核對原目錄 raw、原候選及當前檔，與清冊一致；**沒有複製、播放、解碼或重製音檔**。`source-independent-review.md` SHA `2faf5bfb9bb36d1433690b0ec487053e4c302d6f3175fd90bf3967eff0cef77d` 為當時的獨立版本／檔案機械核查，明說非真人聽審及仍需用戶複聽。四份短文字來源固定在本目錄；`source-build.py.txt` 僅供閱讀，含讀取憑證環境的程式碼但無憑證值，**不得執行**。常見 key、Bearer、私鑰與密碼模式掃描無命中，非全面隱私審查；歷史文件中舊相對連結不作本包依賴。

## 驗證及剩餘門檻

原稿 SHA `d7dfffc985f57c77202bc06f07dade7310cd7c0fc11c55371c38006315bf8d91`；sidecar `7c5c765304352150a8e781d7f9f73d672cbaded24bc66c5be06eff94c7a79e70`。`evidence.json` 含題級收件、舊 prompt、讀音修正 job 及原場面 28 個音檔引用 SHA。`python3 verify.py` 和 `python3 -O verify.py` 離線重建、核固定來源與現行 28 個音檔引用集合及 SHA；移除新增 speaker/speed 後與原稿完整結構相等，且 `ambience` 仍缺。驗證不重製或聆聽，也不檢查隱藏處理或授權。

固定 validator `f1a9eab` 以 `--allow-schema4 --format-only` 檢查，前後皆 exit 1，問題 18→16，僅移除 locker.p2 的 speaker/speed 缺欄；`ambience`、其他四問 speed/ambience 及七題 `wordIds` 等仍待處理。format-only 不檢音檔或音訊權利，本輪未做兩端原生 decoder、UI、聽審或詞庫驗證，不能宣稱發布就緒。這個獨立候選**未合併**另一份 observe/ask metadata 候選。

SHA-256：scene-candidate `e2fd8b842c4716ad5de8680c32d35385bbe1f50bfe3576b4ec2ac0dd43a7d0c3`；evidence `94056120cd62bfb6a9406d66603297c32f2fa91d9e1b7bbe24dfdc459778cce0`；build `7c6cc3b041b58aad44e7f0e8e03a590841aab5f68af25221e161c820da2ce724`；verify `b2e7df2372913b1a6b722952678e1381172fc556c61faa9de11e64e56603e981`；validator `f1a9eab227959eea323fdc691dbbb457b3836357b2d281e63b12c88e5c5face2`；before log `bcf8486cbd31197392943b75b9bff2d49dc627c46201b454edd7e6620aafa74c`；after log `710736ce91013b6a0d8af1ac8037d8412e304db479d770d14719326695c125a1`。本候選供另一 reviewer 複核；未改任何主稿、既有候選或音檔，未訪受阻素材。
