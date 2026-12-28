# 初次上班：四問速度與環境音欄位隔離候選

**未獨審、未採用、不可發布。** 僅對 `first-shift.observe.p1/p2` 與 `first-shift.ask.p1/p2` 各新增 `speed: normal`、`ambience: false`；合共 8 個欄位。這是依固定清冊 `speech_rate: normal`、`ambience_required: false` 的欄位映射候選：後者表示清冊未要求音床，**不以此證明音檔實際完全無背景聲**；實際聽感、聲線、音訊權利與映射語義仍須審查。其他題目、role、speaker、wordIds、文字、引用、聲音和音檔均不變。

固定原稿 SHA `d7dfffc985f57c77202bc06f07dade7310cd7c0fc11c55371c38006315bf8d91`；側車 SHA `7c5c765304352150a8e781d7f9f73d672cbaded24bc66c5be06eff94c7a79e70`。`observe` 題級收件版 `a97ee64c99a715ee96a1ac1852ed7b80c504b397e76ed3035c870d7dfdcced02`、`ask` `cc8f980746c315b214deb7f877b2c670d90bac5f4436b73e825d2e99e0bbc889` 的狀態為可採用，但不擴大成新增 metadata 或聽審已批准。逐筆來源見 `evidence.json`；四個問法 ID、原文、role、語音 locale、清冊 normal／未要求音床及當前音檔 bytes SHA 一致。聲音 locale 一致不獨立證實 voice 模型或語速聽感。

`locker.p2` 清冊早期音檔 SHA 與現行檔不同，未將該清冊的速度、環境音或 speaker 推到現行檔。七題 `wordIds` 保留缺欄，沒有憑空填詞或空陣列；locker.p2 的 speaker/speed/ambience 亦仍缺。四問現有 role、speaker 與其他內容沒有改動；待詞條、role／speaker、素材權利、防洩答、聽審、使用者採用及雙端實際行為審查。

## 可重現檢查

本目錄執行 `python3 verify.py` 及 `python3 -O verify.py`。它固定原稿、側車、候選、資料與建構器；逐問核清冊及原文、語速和音床欄位、各對應 bytes；比對完整場面 **28 個音檔引用的檔名集合與 SHA**；移除 8 個新增欄位後候選結構與原稿完全相等，並一般／-O 重建原候選。檢查只讀音檔 bytes、不播放或重製。

以固定 iOS 工具快照 `validator-f1a9eab.mjs`、臨時目錄及 `--allow-schema4 --format-only` 分別檢查原稿和候選：兩者均 exit 1，問題由 18 減為 10（各自另有一行 format-only 提示）；消除四問各兩個欄位錯誤，保留 7 個 wordIds 及 locker.p2 三個 metadata 錯誤。`format-only` 不檢音訊檔，本報告另以 SHA 核對 28 個引用，仍不驗聽感、權利或聲音語意。這不是 iOS／Android 原生 decoder 測試，也不是完整詞庫驗證或發布許可。

SHA-256：scene-candidate `f42abafdba2f916daa8f3b1e093666e933c211ea948c058f3e9b6c2c50e15d07`；evidence `9d0df7569ad8f0a0833ad432ca8b4435df807df484f3fa121d7ae93ce26e412b`；build `085f45b468c60ed78465de724f0aa09983094a72774907a905ecbd3758fb432e`；verify `d97af24b1af2e44ec3ada7f3c2dfaf6d624a69cd4e4a9b91b092f56e796126a0`；validator `f1a9eab227959eea323fdc691dbbb457b3836357b2d281e63b12c88e5c5face2`；before log `bcf8486cbd31197392943b75b9bff2d49dc627c46201b454edd7e6620aafa74c`、after log `8d0a0b44cc0f44999d1704775472911775031dc7fa3b243037ed5be71ab0c871`。本候選只在新目錄產生，未改主稿、其他候選或音檔，不訪受阻素材。
