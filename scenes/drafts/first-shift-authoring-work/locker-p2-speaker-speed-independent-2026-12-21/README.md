# locker.p2 說話者／語速隔離候選獨立複核

結論：`speaker: manager` 有題級原資料「店長」及枚舉映射支持；`speed: normal` 有修正音製作報告的非 p3 八段一般速率記載支持，可作使用者審查的 metadata 候選，不能等同音訊實際語速／聽感、聲音權利或用戶採用通過。`ambience` 保持缺欄，沒有以舊音清冊或一般語速猜測修正版音床。

固定 SHA-256：README `3b61a422bbf6bcb82a7d22836cdef42265cd014bd3392ab4a3104fd66fda7fe2`、scene `e2fd8b842c4716ad5de8680c32d35385bbe1f50bfe3576b4ec2ac0dd43a7d0c3`、evidence `94056120cd62bfb6a9406d66603297c32f2fa91d9e1b7bbe24dfdc459778cce0`、build `7c6cc3b041b58aad44e7f0e8e03a590841aab5f68af25221e161c820da2ce724`、verify `b2e7df2372913b1a6b722952678e1381172fc556c61faa9de11e64e56603e981`；原場面 `d7dfffc985f57c77202bc06f07dade7310cd7c0fc11c55371c38006315bf8d91`、側車 `7c5c765304352150a8e781d7f9f73d672cbaded24bc66c5be06eff94c7a79e70`。

原場面 locker.p2 為 `私物はこのロッカーを使ってください。`、review，無 speaker/speed/ambience；側車題級原資料 speaker `店長`，題級收件 `115f7792bd0dbe1226c2470159fe48e87f343ba5da4b0c1f257c1777b8d062c4` 可採用。這是虛構場景角色來源，不證聲音是真實店長；舊題收件亦不自動批准新 metadata 或修正版音。側車舊音 SHA `d894778f89a57f6fda6645f811787a469b58b6e9ea2b8cb44f3ea0426d66a2b3` 與目前不同，不能搬用其聲學欄位。

發音修正 manifest SHA `ad26aaa82f1eae0ac6eaf261666099fd0dba7ab6a9b7daf270993f5688571636` 的 locker job 記相同顯示文字、review、假名 TTS 輸入、原始 SHA、raw SHA `b6868f182e727f6ce967299e02ad5b4fdcb347ddaafce6e413a66064b1864a95` 與候選 SHA `0e33a140e658936f191c7f1e3ae8772911af0df908e0397047b3c26fe16cefc5`；本次只算 bytes，核得原位置 raw、修正候選及現行場面音檔各與所記 SHA 相符。配套報告明述三段 p3 快、其他八段一般，且本段為 review 非 p3；這是產製標記支持 normal 的推論，不是針對此 bytes 的實際聲學測量或判定產品「normal」閾值。修正清冊另指 review 版本 `dd3bd659dfae75334c91b4825bb31a3ca19dcb82ff8c13cb7090b895ab5ade5d`，與側車題級收件版本不同，狀態 candidate_not_listened，不能混成複聽採用。

固定腳本文字的非 fast 分支反映設計上未添加本機音床，但 manifest 未固定當次執行腳本 SHA，無權據此保證沒有其他處理或 TTS 本身背景聲；未執行此文字腳本。清冊 raw/candidate hash 支持兩個檔案身分，不單獨證明兩者的實際轉換步驟。未播音、解碼或重製，實際聲線及聽感待授權審查。

一般與 -O verify 通過；候選刪去 locker.p2 speaker/speed 兩欄後與原稿完整結構相等，ambience 仍不存在，其餘題目及 28 個引用檔名與 SHA 不變。臨時副本一般／-O 重建成功；分別對臨時候選、locker 音 bytes、修正 manifest 尾加空白，均被 SHA 拒絕。固定 validator `f1a9eab227959eea323fdc691dbbb457b3836357b2d281e63b12c88e5c5face2` 獨立在臨時目錄以 `--allow-schema4 --format-only` 重跑，前後 exit 1，問題 18→16，僅少 speaker／speed 兩項；未合併 observe／ask 候選，ambience、其他缺欄與七題 wordIds 仍在。format-only 不核音檔或雙端 decoder，亦非發布驗收。

權利、音訊聽審、metadata 欄位語意、用戶對修正音／欄位採用、圖片與詞條、App 各入口及讀屏均待完成。未訪受阻素材或修改原稿、候選、音檔。
