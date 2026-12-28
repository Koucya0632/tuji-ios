# 餐廳候位：圖鑑概念初稿（不可發布）

本稿供獨立內容複核，不寫正式 wordIds。對應 [五題既有圖鑑交接](../jp-hospitality-transit-atlas-handoff-2026-12-17.md)：`party-size`、`reservation`、`write-name`、`estimated-wait`、`stay-nearby`。前次 API 日本方向快照 1,450 筆，但留存的是 13 筆有界詞頭，不足證明下列概念不存在；不得以此命名正式 ID 或直接新增。概念詞卡必須答後顯示，且不能代替題目的動作、等待時序或個別前提。音圖、詞頭查重、各語例句分段與逐段點擊釋義、CEFR、母語及圖片權利尚待完成。以下例句為自擬日常例句，非引用之來源原文。

## party-size：人数（にんずう）／number of people

繁中：人數。

人數指某一群體包含多少人；不等同座位數或已入座。建議只在題後作概念延伸，不能以單一詞卡回答具體人數。

- 人数を教えてください。／Please tell me the number of people.／請告訴我人數。
- 人数が変わったら、店に連絡してください。／If the number of people changes, please contact the restaurant.／如果人數改變，請聯絡餐廳。

## reservation：予約（よやく）／reservation

事先保留餐位等安排；候位和預約不同，不表示已到店或已安排入座。[Cambridge：reservation](https://dictionary.cambridge.org/dictionary/english/reservation) 支持保留座位或餐桌的詞義。

- 予約があります。／I have a reservation.／我有預約。
- 予約の時間に遅れそうなので、店に電話します。／I might be late for my reservation, so I'll call the restaurant.／我可能會晚於預約時間抵達，所以會打電話給餐廳。

## write-name：名前（なまえ）／name

名字是識別個人的稱呼，不等同填寫或完成提交。此題的動作另由題目解釋；使用虛構資料。以下例句必須答後才可見。

- 名前を書いてください。／Please write your name.／請寫下名字。
- 名前を書いたら、この紙を店員に渡してください。／After writing your name, please give this paper to the staff member.／寫好名字後，請把這張紙交給店員。

## estimated-wait：待ち時間（まちじかん）／waiting time

等待所花或預計要花的時間；預估可能改變，不推論特定分鐘數或已安排入座。保留已決的中性題前及原 A 音。

- 待ち時間はどのくらいですか。／How long is the wait?／大約要等多久？
- 待ち時間が長ければ、別の店に行きます。／If the wait is long, we'll go to another restaurant.／如果等待時間很長，我們會去別家餐廳。

## stay-nearby：近く（ちかく）／nearby

附近表示距離不遠，具體範圍依情境；不等於入口或等候動作。以下例句必須答後才可見。[Cambridge：nearby](https://dictionary.cambridge.org/dictionary/english/nearby) 說明其表示距離不遠。

- 近くでお待ちください。／Please wait nearby.／請在附近等候。
- 順番が来たら呼びますので、入口の近くでお待ちください。／We'll call you when it's your turn, so please wait near the entrance.／輪到您時我們會叫您，請在入口附近等候。

此為概念與例句初稿，不能視為符合完整圖鑑資料契約或精確去重結果；動詞、抽象詞與圖鑑收錄政策是否適用仍需產品／內容判定。

## 2026-12-18 公開詞庫去重

已重新取得兩個公開 API 全列表：日語學習方向 1,450／1,450 筆、英語學習方向 1,469／1,469 筆；[查詢條件、逐項結果及回應 SHA](public-api-dedup-2026-12-18.json)。逐項檢索 ID、日文／英文詞頭、繁中詞頭與可見讀音；結果只限公開回應欄位，不含資料庫其他狀態、別名與例句。

| 題目 | 本次結果與安全綁定判斷 |
| --- | --- |
| 人數 | 指定日文、繁中及英文詞頭沒有命中；不以餐具或座位數代替人數。 |
| 預約 | `予約`、`預約`、reservation／booking 等未命中；現有 `queue-ticket` 是號碼牌，並非預約，不能安全綁定。 |
| 名字 | 對應詞頭未命中；英語方向 `shachihoko roof ornament` 因 ornament 包含字串 name 而誤命中，與名字無關，不綁定。 |
| 等待時間 | 指定三語詞頭未命中；號碼牌不是等待時間，不綁定。 |
| 附近 | 指定三語詞頭未命中；入口位置不等於附近或等候，不綁定。 |

這些結果不代表整個資料庫不存在詞義相同的項目。無具體適合既有 ID 的證據，暫不改寫正式 `wordIds`；仍需查別名與語義、裁決是否收錄抽象概念、完成圖鑑契約及獨立複核。

### 可重現的查找方式

兩份公開 API 回應原 bytes 已固定為 `public-api-zh-ja-2026-12-18.json`、`public-api-zh-en-2026-12-18.json`；SHA 與前述證據一致。執行 `python3 verify-dedup.py`：先核對兩份檔案 SHA 和 total 與 words 數量，再重做五組比對並與證據逐項比較；一般及 `python3 -O` 模式均通過。

比對欄位為 `id`、`word`、`chinese`、`reading`、`pronunciation`；Python `str.casefold()` 後做子字串比對，未做 Unicode NFKC 或同義詞展開。精確搜尋字串如下：

- 人數：`人数`、`人數`、`にんずう`、`number of people`、`party size`。
- 預約：`予約`、`よやく`、`預約`、`預訂`、`訂位`、`reservation`、`booking`。
- 名字：`名前`、`なまえ`、`名字`、`姓名`、`name`。
- 等待時間：`待ち時間`、`まちじかん`、`等待時間`、`候位時間`、`waiting time`、`wait time`。
- 附近：`近く`、`ちかく`、`附近`、`nearby`。

規則有意保留英文字串子字串假陽性 `ornament`；結果非完整語義、別名或私有資料庫去重。先前的 wait、queue、entrance 近義線索未經本輪可重現查詢驗證，不能作為本輪查重覆蓋證據。
