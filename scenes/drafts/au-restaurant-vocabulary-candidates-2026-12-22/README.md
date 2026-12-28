# 澳洲餐飲服務：兩個詞條內容候選

本目錄只供審查，不是正式詞庫或正式 ID。[candidates.json](candidates.json) SHA `537c95a5f697133b5f7ee88f9d9598879c8d3a051040172caa25f8d92a14ab02` 含 `ready-to-order`（準備好點餐）與 `gluten`（麩質），各有英日繁釋義、日文讀音與分段、兩個英日繁例句及英日詞塊、三語語境 gloss 和日文讀音。CEFR 為待核建議、IPA 尚未確認。兩詞皆可能直接提示正選，僅建議答後 `afterResolution`；正式 wordIds、所有預覽入口、防洩答、詞圖及盲測未完成，**不可接入正式圖鑑或宣稱安全**。

`ready-to-order` 對應同一已採场面中的 `ready` 與 `table-ready`：顧客已準備點餐，而後者是主管告知某桌狀態，兩題說話者與三問法保留各自來源；不將客人的用語冒作主管原話。`gluten` 對應 `gluten` 三句，皆詢問菜餚是否含麩質，不將詢問、文字或圖片當作適合個人食用的保證。固定 scene SHA `d279f50b352aeda7594e88b7f444f11018684673644907a068aa215cbae1830c`、原題收件 SHA `79b6194caeb8402ac9e32a17cd4ef121afd7919b200fbb073a1aee81f96982e5`；各題原決定僅涵蓋各自題版，不等於用戶接受新詞、圖片或 UI。現有題文、選項及音源未改。

澳洲／紐西蘭食品標準局的[消費者過敏原標示資訊](https://www.foodstandards.gov.au/consumer/labelling/allergen-labelling)說明 gluten 與穀物標示及可能非刻意帶入；[官方技術文件](https://www.foodstandards.gov.au/sites/default/files/publications/Documents/Review%20of%20the%20regulatory%20management%20of%20food%20allergens.pdf)第 29 頁說明 gluten 蛋白概念。資料查閱於 2026-12-22，不能憑例句推定某道菜、標示、交叉接觸或個人安全；實際成分需由餐廳確認，專業使用仍待審。

[有限去重掃描](dedup-scan.json) SHA `369b96f24e541a7e793e3fb89e5752e0b699b33a7cbb7b1d408fa58a2b7b8809`：對固定 1,488 英文、1,469 日文公開詞條的 ID、詞頭及繁中欄搜尋 gluten／order 和相關中日詞；命中 recorder（直笛，子字串誤命中）及 ordering tablet（點餐平板，為設備而非準備點餐）。先前餐飲 `tap water` 已有隔離候選，故不重做。此有限搜尋不證全部同義詞、其他工作區候選或目前正式庫已完整去重；正式發布前需重新核對。

執行 `python3 verify.py` 或 `python3 -O verify.py`，可離線核對固定來源、三筆收件、搜尋結果、日文讀音及四句分段重組／詞塊數與 gloss；自然度、語義去重、IPA、CEFR、材料權利和 UI 不因此通過。未生成、播放或解碼聲音；未變更正式 App、詞庫或既有場面，未提交推送。
