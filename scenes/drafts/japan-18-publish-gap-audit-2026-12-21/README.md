# 日本 18 場工作稿發布缺口盤點

2026-12-21；iOS 內容草稿 PR #373 遠端及本地 HEAD `6862fd7cdd7a0d50f2f5deb90b72a26d06094886`。實際讀本機各 authoring-work `scene-working.json`，逐檔 SHA 與完整逐題 validator 錯誤在 [results.json](results.json)；這是工作稿快照，不代表正式清單或該 PR 全部受審。執行 `python3 scenes/drafts/japan-18-publish-gap-audit-2026-12-21/audit.py` 可重跑；固定 iOS validator SHA `f1a9eab227959eea323fdc691dbbb457b3836357b2d281e63b12c88e5c5face2`、`--allow-schema4`，在臨時目錄複製每場既有音檔，不播放、不提供圖鑑詞表。預設 validator 路徑僅適用本機；其他環境可加 `--validator <path>` 指定相同 SHA 的驗證器，SHA 不符會拒絕執行。缺 role/speaker 等欄位以原始 JSON 判定；其他錯誤逐條保留 JSON。

| 場面 | 主客群／權益 | 題數 | 缺 wordIds 題尾 | 空 wordIds 題數 | 缺問法欄位筆數 | validator 錯誤數 | SHA-256 |
| --- | --- | ---: | --- | ---: | ---: | ---: | --- |
| ward-office-move-in | student／free | 6 | move-01, move-03, move-04, move-05 | 0 | 6 | 24 | `aa2739e492f83eb2adb873d87d5ef93e14de2d8bd2ded6a0675f10bba1ada1e8` |
| bank-account-opening | student／free | 6 | service, address, purpose | 0 | 12 | 22 | `53e449543aad91dbfd221d556a19f4dc17186887f86eacd8c302908233dc5398` |
| university-international-office | student／free | 6 | address, health-insurance, student-insurance, orientation | 0 | 9 | 29 | `45498c4fb545fd9e11d7abfac40571f753aea63e40e6c33f4b313907c68509d8` |
| university-class | student／free | 6 | roll-call, handouts, pairs, submission, questions | 0 | 6 | 17 | `80f180642ab17bfe0344813b5375c70c3e5ad8fb4b0ab75eadb3ee7d712cab5c` |
| real-estate-agent | student／free | 7 | move-in, budget, layout, guarantor, viewing, initial-cost-names | 0 | 21 | 51 | `1c0d85325f0fd1f5cb697a22c6bfc62b72388c367ace64fe72ddb25f30594e6e` |
| clinic-reception | student／free | 7 | first-visit, form, wait, payment, next | 0 | 15 | 34 | `975f09c13cb58ea5026886fe2a10a267d9b1a0e406407c961bff9632b4718a5f` |
| part-time-job-interview | working-holiday／lifetime | 6 | start, availability, japanese, experience, residence-oral-confirmation, commute | 0 | 1 | 11 | `eda167fcfc187ec58cc7148b12f797179a99c219c96a540b913b1528a9013535` |
| first-shift | working-holiday／lifetime | 7 | clockin, uniform, locker, break, observe, ask, leaving | 0 | 5 | 18 | `d7dfffc985f57c77202bc06f07dade7310cd7c0fc11c55371c38006315bf8d91` |
| shift-requests | working-holiday／lifetime | 7 | submit, day, cover, advance, phone, roster, read-roster | 0 | 0 | 12 | `1395016560b413dbb51e72a9a43eeb9e43cb0144177272fe87cc2cf04c5ef6ab` |
| konbini-cashier-shift | working-holiday／lifetime | 6 | konbini-01, konbini-03, konbini-04, konbini-06 | 0 | 0 | 4 | `113c3649e70903dda28b7059b0dc0b3840df20b1ee557d35dc1987cc41b1bc73` |
| izakaya-floor-shift | working-holiday／lifetime | 7 | extra, plates, water, wrong, bill, deliver | 0 | 0 | 6 | `dbfb7682f46c4267f53bcf184ea3fc292b84123c91081f8c606fd9810b1ee05e` |
| resort-housekeeping-shift | working-holiday／lifetime | 6 | checkout, stayover, supplies | 0 | 3 | 6 | `1ea69a629ddfaac7b94c57077e56654e8638f4590ac8e2c75394e77299835cab` |
| airport-bus | travel／lifetime | 6 | destination, departure-time, party-size, one-way, boarding-point, luggage | 0 | 0 | 12 | `6b32b233db02b793320ddd00d7e7b761edb06e4cc2a563e75c112c14cb16be1f` |
| ic-card-top-up | travel／lifetime | 6 | topup-02, topup-03, topup-05, topup-06 | 0 | 3 | 38 | `9220c7f54bf357d2a5fa6f90fe1a66942ef87620db6fe2ddc86451d9c9ad6ea5` |
| station-transfer | travel／lifetime | 6 | transfer-station | 0 | 0 | 8 | `3707a14e1716dc175d0f8df3207c77fc71473549a7e7d2cbe1b131f0e8cfdfe6` |
| city-bus | travel／lifetime | 6 | front-door, numbered-ticket, change-when-stopped | 0 | 0 | 3 | `221d4efc9f546624968986e1e55891ffdbcc1b138924c9c5c6c6bcce0d839f67` |
| restaurant-waitlist | travel／lifetime | 6 | party-size, reservation, write-name, estimated-wait, stay-nearby | 0 | 0 | 14 | `41dab73b7daef96e6e89262a87a1b03609173c22c98cc738705fb8f94380bb64` |
| timed-entry-tickets | travel／lifetime | 6 | time-slot, ticket-count, ticket-type, show-qr, no-reentry, large-luggage | 0 | 0 | 18 | `dd7c854237524978966e280a3b95c6f45f3382986953a9831469998bd512e053` |

18 場 ID、主要受眾與免費／永久會員權益均符合原需求組別，題數 6 或 7（需求約 6 題）。所有 validator exit 1；六場 schema 3、其餘 schema 4，版本本身不能證明現行 App 或資料可發布。每場的錯誤逐條見 JSON；上述缺欄統計只計欄位不存在，不涵蓋空白或語意錯誤。沒有空 wordIds 陣列不代表已選 ID 有效或獲准；快照未向正式詞庫檢查詞條、圖片或地區權利。

此機械盤點不能證明三個問法同意圖、原始及新題級收件適用、母語文字／聽審、制度事實與時間、素材權利與可見內容、快語速、首練及複習、跨入口防洩答、舊進度或雙端裝置驗收。使用者既有接受／免重聽僅維持其固定版本及範圍，不因本盤點失效或擴大。需逐題另核相關人工證據；現行 schema4 清單關閉，伺服器新格式亦未開放。本結果不代表 18 場可發布，也不標記內容完成。
