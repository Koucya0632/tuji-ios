# 日本巴士與轉乘圖鑑詞條：隔離文字候選

本批為主圖鑑獨立草稿，非正式詞條，不寫入場面 `wordIds`、資料庫或正式索引。2026-12-21（UTC）以 [公開日語 API 快照](public-zh-ja.json) 1,469／1,469 筆做限定查重；[精確字串、正規化及逐筆結果](dedup.json) 可由 `python3 verify.py` 重算。公開回應不涵蓋所有別名、例句、私有或未發布資料；既有其他草稿僅做可讀檔案檢索，不能宣稱全庫或全部未發布候選不存在。候選 ID 是草稿識別，非已保留的正式 ID。已找到並固定兩份舊未發布候選：[逐項比較與原檔 SHA](prior-comparison.json)。整理券沿用原 key 與概念；轉乘沿用原 `change-trains` 動詞 乗り換える，題目另有名詞形式 乗り換え，非逐字相同。新例句與詞塊只作同詞條修訂，舊版本未自動通過，不能產生兩個重複正式詞。

| 缺口 | 取捨 | 界線 |
| --- | --- | --- |
| city-bus.front-door | `draft-front-door-bus` 前のドア | 指車輛前門；第三問只說前方，語境補足車門。不能推所有巴士皆由前門上車。 |
| city-bus.numbered-ticket | 沿用 `bus-numbered-ticket` 整理券 | 限部分巴士的上車號碼券；不表示所有路線都發券。 |
| city-bus.change-when-stopped | `draft-exchange-money` 両替 | 換錢動作與現有 `change-machine` 両替機不同；詞條本身不表達停車後條件。 |
| station-transfer.transfer-station | 沿用 `change-trains` 乗り換える | 指交通轉乘，與匯款 `bank-transfer-form` 不同；站名與路線由題目承載。 |
| station-transfer.gate | 同一乗り換える轉乘概念亦相關；既有 `ticket-gate` 自動改札機是相關實體 | 閘機非「不出閘轉乘」整句，也不假定題目實際為自動機；`ticket-gate` 已另作題目解決後的場面草稿候選，原版與時序待獨審。 |

前門、整理券、換幣及轉乘是獨立概念，不能以一張器具圖代替動作或時序；候選與場面是否綁定須另核答前洩答和實際 UI。前門與整理券的具體上車方式可因路線不同；停車後換幣是特定營運者安全指引，不作普遍制度承諾；能否不出閘轉乘取決於車站及路線。題目中的虛構站名與顏色只屬練習設定。

## 一手參考（2026-12-21 UTC 查閱）

- [東京都交通局：巴士使用方法](https://www.kotsu.metro.tokyo.jp/bus/kanren/riyo.html)：區分不同巴士路線上車方式及整理券；不將個別路線規則外推。
- [京福巴士：乘車方式](https://bus.keifuku.co.jp/guide/howto/)：其路線的整理券和停車時換錢指引；適用該營運者。
- [東京 Metro：普通券](https://www.tokyometro.jp/ticket/types/regular/index.html)：有些轉乘站可不通過改札機；非所有站或個案皆如此。

[candidates.json](candidates.json) 每詞兩例，含英／日／繁中及英日逐詞片段、三語語境義與日語 kana；CEFR 為待審提案、英文 IPA 尚未查證。`verify.py` 僅核快照、固定場面、檢索重現、句子串接、片段數及欄位，不能證自然度、語義、讀音、詞頭分段或教學難度。這批新內容未經母語及獨立審查；先前其他版本的母語通過不自動延伸至此。未製圖或音，素材權利、聽審、圖像、盲測、例句展示及正式資料整合均未完成；不得發布。未播放、解碼或生成音訊。

## 限定文字複核（2026-12-21 UTC）

獨立審查確認本版四詞的限定文字及既有候選取捨：整理券沿用舊 `bus-numbered-ticket`、轉乘沿用舊動詞 `change-trains`，不新增重複正式詞；整理券定義依複審限定為上車停留所，並與英繁內容一致。受審 [candidates.json](candidates.json) SHA-256 `6a311e78731c7d8c6297000c1083b7b6e207e894edd9aa6d697fb95528377f5b`；兩舊來源與比較見 [prior-comparison.json](prior-comparison.json)。這僅是本版文字的限定複核，不代表正式詞條或場面已核准上線。

本批新文字的母語自然度、英文音標、CEFR、圖像、聲音、素材權利、題前與答後實際時序、盲測及正式資料庫／App 整合仍未驗；未生成圖音，也未進行發布。
