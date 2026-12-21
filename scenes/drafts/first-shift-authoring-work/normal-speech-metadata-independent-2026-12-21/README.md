# 初次上班四問速度／環境音欄獨立複核

結論：四筆清冊的 normal、未要求音床、文本及音檔 bytes 對應有固定證據；只新增四對欄位可機械重建。但 `ambience_required: false` 和 `ambience_path: null` 是製作要求／清冊資訊，不足以獨立證明最終音檔沒有混入音床；把它映射為播放模型 `ambience: false` 是有依據但尚待確認的候選決策，不能當作聲音實況或聽審通過。此版可供使用者審閱，不可直接作已採用或發布。

固定 SHA-256：README `993c07f4b3b89fa66a9139588ef64df2fe45126e29df85bc2275ca792d90b3d0`、scene `f42abafdba2f916daa8f3b1e093666e933c211ea948c058f3e9b6c2c50e15d07`、evidence `9d0df7569ad8f0a0833ad432ca8b4435df807df484f3fa121d7ae93ce26e412b`、build `085f45b468c60ed78465de724f0aa09983094a72774907a905ecbd3758fb432e`、verify `d97af24b1af2e44ec3ada7f3c2dfaf6d624a69cd4e4a9b91b092f56e796126a0`；原場面 `d7dfffc985f57c77202bc06f07dade7310cd7c0fc11c55371c38006315bf8d91`、側車 `7c5c765304352150a8e781d7f9f73d672cbaded24bc66c5be06eff94c7a79e70`。

獨立讀取側車四筆原始 prompts：observe.p1/p2、ask.p1/p2 均有 `speech_rate: normal`、`ambience_required: false`、`ambience_path: null`，其文本和 role 與固定原稿一致，清冊的音檔 SHA 與目前引用的四個音檔 bytes 分別相等；locale 為 ja-JP，只確認 locale，不確認模型、實際速率或實際混音。兩題收件狀態為可採用，但舊題級收件不能擴為此新欄位、聲音權利或聽審批准。既有 iOS 場面工具說明 `ambience: true` 對應混入環境音，模型亦以 speed 與 ambience 判定困難問法；不應把「未要求混音」當成證明成品絕無環境音或已確認此布林值的真實來源。須審來源製作紀錄或授權聽審及產品欄位語意。

一般及 -O 執行 verify.py 成功；候選刪除四問的 speed、ambience 共八欄後與原稿完整結構相等，故 locker、role、speaker、wordIds、文本及引用等不變。全部 28 個唯一引用音檔名稱集合與 evidence 一致、逐一 SHA 相符；只讀 bytes，不播放。locker.p2 未補欄；來源清冊與現行音檔 SHA 不同的情況不能用舊清冊推定現有檔屬性。七題 wordIds 未補，不以空列當完成。

在臨時副本執行一般/-O verify 均通過；分別將候選、其中一段音檔及側車尾加空白，均被 SHA 拒絕。固定 validator `f1a9eab227959eea323fdc691dbbb457b3836357b2d281e63b12c88e5c5face2` 在獨立臨時目錄以 `--allow-schema4 --format-only` 重跑：原稿 exit 1／18 問題，候選 exit 1／10 問題，減去四問八個缺欄；仍有七個 wordIds 與 locker.p2 三欄。format-only 不驗媒體，這不是雙端 decoder 或完整圖鑑、音訊、權利檢驗。

仍須用戶採用、素材及音訊權利、語速／音床聽審、剩餘角色與詞條、母語／防洩答、App／讀屏及完整驗證；未修改受審內容、任何原稿或音檔，未播放音訊或訪受阻素材。
