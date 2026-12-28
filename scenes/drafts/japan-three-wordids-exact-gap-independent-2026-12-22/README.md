# 日本三題既有詞缺口獨立複核

受審 README SHA `6290ca16de2afa29d64e2a6265a4a19c4cf25b1e1fcc36ec7ec725b1ed10cb1a`，evidence `69376285b76b5cc4ce3cd9a5d166b6980c7837e3daa4495d1c8f4adef6c5621c`。判斷：本輪已查字面命中不足以支持三題安全的直接詞綁定；這不是已查遍正式詞庫或全面證明無可用詞。題目前均無 wordIds，不能以空列當採用。

| 題目／固定場面 SHA | 逐題意圖與查核 | 答前風險 |
|---|---|---|
| clinic-reception.next `975f09c13cb58ea5026886fe2a10a267d9b1a0e406407c961bff9632b4718a5f` | 三問次回預約；正選問下次預約，干擾選項為初診、收據。五欄字面 予約、よやく、appointment 均無命中。 | 預約詞若答前可見會直接提示正選，未有實際綁定／入口測試。 |
| timed-entry-tickets.ticket-count `dd7c854237524978966e280a3b95c6f45f3382986953a9831469998bd512e053` | p1、p3 問チケット何枚，p2 問何枚；正選問票數，其他為時段／金額。チケット命中 concert-ticket（演唱會票）和 ticket-holder（收納套），均非泛展館票數；ticket 命中的七項另含號碼牌、車票與設備，不能逕以部分字串作等義。 | 票圖未必自動提示數量；含特定張數或數量語意的圖文可能提示，應逐張及各入口實測。 |
| part-time-job-interview.commute `eda167fcfc187ec58cc7148b12f797179a99c219c96a540b913b1528a9013535` | 三問如何前往／通勤，正選通勤方式；通勤／commute 命中 commuter-pass，詞面是定期券而非通勤方法，つうきん無命中。 | 特定交通圖文可能讓選項更易排除，未檢實圖或盲測，不可斷言實際洩答。 |

公開快照 SHA `72d288baeed0575f0d4918cec41009c9b97a54b4cab5e04200c22b4919185319`，1,469 筆。依原始 `id / word / chinese / reading / pronunciation` 五欄、逐字 casefold 子字串重算查詢與 evidence 全部命中一致；查詢清單及逐題完整來源見固定 evidence，涵蓋並不等於所有別名、語義、資料表或現今正式版本。亦沒有查驗各候選的實際圖片／素材權利、App 何時顯示、讀屏或盲測。場面目標文字本身可見；未證其它入口不額外提示。

`python3 verify.py` 及 `python3 -O verify.py` 在目前工作樹均通過來源整題、快照查詢與三個 audio 目錄共 127 檔 hash；這是目錄檔案集合，並非所有現行引用皆經涵蓋。臨時複製 verify 與 evidence、對 evidence 加空白，固定雜湊檢查如預期拒絕。負控只測 evidence 篡改；驗證依賴相對工作樹目錄。本次未訪圖片、播放或改動音檔，亦未修改場面或正式詞庫。
