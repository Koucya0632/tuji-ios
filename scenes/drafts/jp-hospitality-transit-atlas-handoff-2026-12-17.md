# 日本餐飲、房務與交通五場：圖鑑逐題交接

內容候選，非正式 wordIds 或發布。2026-12-17 唯讀日本方向公開 API 1,450 筆，原回應 SHA `aac41c8976b798ee22bd9cce8e4d98910fff780844cc0c7f1f4662d912e636ed`；[有界詞頭證據](jp-hospitality-transit-atlas-evidence-2026-12-17.json) SHA `1c3ee603e716ec6df2ead416b1d02ef6551d7964a8cd5576282005ad1959232e`。詞頭可見非圖片、權利、DB 全量或 App 驗收；未命中不證不存在。候選顯示需防洩答，只作答後方向待 UI／讀屏／盲測。

| 題目 | 受審題版 | 逐題判斷與限制 |
| --- | --- | --- |
| `izakaya-floor-shift.drink` | `d6fd91ce02d7db877a51219b8a275f265121b0294529f0c6300f2a9b559399d2` | `draft-beer` 條件候選：生ビール物件與問句相符；不表示已供應。 |
| `izakaya-floor-shift.extra` | `7d2e66cd6f5761f78f436c9bd98a3eb784c1a59baf211cd7bf60aeec0b6244e1` | 枝豆追加；未確認精確枝豆主詞，不用生啤代替。 |
| `izakaya-floor-shift.plates` | `b031d60923c375b5ce14d17dcaf9c22d5071019032a58088dce0da63aab7c5e2` | `plate` 條件候選：取皿屬盤子，惟一般盤子是否足夠表達分食用途待核。 |
| `izakaya-floor-shift.water` | `d967e93c17cc758a6bfe35e9aa82d891fc95b75acf8b559f1452a60da8025f51` | 水中有冰的個案需保留；水差不是冰水，未確認精確詞。 |
| `izakaya-floor-shift.wrong` | `093e096e405ea7762cb6e9846d178b00be7266d4bc6f1727c72ef0d0e8499890` | 顧客說沒點此物，屬否定語義，不能以餐具代替。 |
| `izakaya-floor-shift.bill` | `f3046c53c103e906a77ee648e9916d365b29ba12a221102e064f20b7e8be5b57` | `restaurant-bill` 是會計傳票，可作帳單物件條件候選；問結帳的行為不等同傳票或完成付款。 |
| `izakaya-floor-shift.deliver` | `bee3d4908006444bf408adf0975fae5dee0fd260223fea08da97a79062ee2cd5` | 指示送料理到虛構三號桌，不能推已送達或以桌號詞卡提前洩答。 |
| `resort-housekeeping-shift.checkout` | `fdcf3bc5a9e09191a5961378428b6f64fa1f3e45134b2bd444544cbb8ee94f62` | 先清已退房客房；客房物件不等於已退房狀態。 |
| `resort-housekeeping-shift.stayover` | `8fc5c1d74addd92c6ea61e53f95e414b86ca229afd899fde1922f9daffcfa97b` | 連住客房簡單整理；非已取得進房同意，不能以退房客房代替。 |
| `resort-housekeeping-shift.supplies` | `e009f1ec3c3c663f280af030ff53ed95eb4ecd61d630046c1119e9534e651a02` | アメニティ／備品範圍需母語判斷，單一物件不能代表所有備品。 |
| `resort-housekeeping-shift.futon` | `b0c994b448462472f35b7d040f67caa171c0649504e8d07833fe801923cdf65b` | `futon` 條件候選對應布団；動作為鋪，不表示已鋪好。 |
| `resort-housekeeping-shift.towel` | `eb9a2ca19ec48066debb39f33c79594787522313612f0816d3c344aeea2d78c4` | `towel` 條件候選對應タオル；不要推成特定浴巾或已交付。 |
| `resort-housekeeping-shift.bath` | `6b578aad139128179eb1c9126a085c0f1fae4eb8453a4e66c4b69f5ea4496526` | `communal-bath` 條件候選對應大浴場；歷史 23:00 個案不得題前揭示。 |
| `restaurant-waitlist.party-size` | `546be03cf4490b3057a8da8e90a9eeb84d0fb96da0fe50f8fbbd2ba0e4a41ff9` | 詢問人數，不以座位物件代替人數。 |
| `restaurant-waitlist.reservation` | `534cdeadb40edbf594cb3294c79d3786e3d3a6c6f1799dcf26685becb1a77164` | 問是否預約，不能把號碼牌當預約。 |
| `restaurant-waitlist.write-name` | `07f2ac6dd201ebcd3f8fe1fed2d987b81c6eb8353d7c7bb6d25b67163fb07d03` | 寫姓名是行為，虛構表單非真實提交。 |
| `restaurant-waitlist.estimated-wait` | `8ff03bff9ee055989e9f5ae9566d5a5d282ae49a5dd133c859a2f40de17e32a5` | 已採用中性三語題前及原 A 音訊；等待時間個案僅答後，不以時鐘或詞卡提前揭示。 |
| `restaurant-waitlist.stay-nearby` | `7867d63580feb61d2e8e840e6ea451bd0c7cf3816b052799a9c3ae79675a9a29` | 在入口附近等候的地點／時序，未確認與單一接待櫃台同義。 |
| `restaurant-waitlist.counter-seat` | `152ef94c870c8081a1cd83c4f137b2862aa8bd2dd7a1abb85658cc18fd579426` | `counter-seat` 條件候選對應カウンター席；不推已安排入座。 |
| `station-transfer.destination` | `b88c362861078b538acf6eb75073b738d077f34e8255be6bfdd8e18ba4a86026` | 詢問目的地車站；車站物件不是目的地資訊。 |
| `station-transfer.platform` | `f4d1602147284251489b75dfb49fe8f5916ddd6c577c17592e22e9b9d01a53ae` | `station-platform` 條件候選對應ホーム；虛構二號為個案，不先揭示。 |
| `station-transfer.stops-here` | `e668587c8624f58e768ba48fe33faf96a24f17c7722ae31c970e09d13a372778` | 詢問指定列車是否停某虛構站，車站物件不能代替停車事實。 |
| `station-transfer.transfer-station` | `575dc829fb3d2e7555472def5c4d639e27c2d8f2e35674bf984b3b1b142e99b9` | 換乘地點與路線依虛構例，站牌不等於換乘。 |
| `station-transfer.gate` | `a488216ca76532a43c7cfb8fda1aed53ddaa6bf2616599c3651199849ffbf4ec` | `ticket-gate` 是自動改札機；題目指改札區域，不證具體機器，僅條件待核。 |
| `station-transfer.direction` | `f4cf3687358227dd2cb53a8a90e19a643f5a9087523a68e0cf68cce3e4249d3c` | 往月台方向須保留右側與階梯及同步箭頭；不可用圖鑑卡代替方向。 |
| `city-bus.front-door` | `6fb447fd539c72a212f8082333776be435a332193665f44d01fbe7a7c6100db0` | 前門上車的門與方向必須可辨，不把車站替代前門。 |
| `city-bus.numbered-ticket` | `1561a7820f870294f0a77fa40de12081d33a3dcfe954a0029c12e1179d368918` | 整理券是車內乘車整理票，`queue-ticket` 號碼牌未證相同，不強綁。 |
| `city-bus.ic-reader` | `83d417a69b4b949a7d296889a036a10947fec03e6c36107e80facfe639c03d74` | `transit-ic-card` 條件候選是交通卡；卡片不等於讀取機或已成功感應。 |
| `city-bus.next-stop` | `cf2340a50640278f9efafa457a5a65b34682d38b673b336b75472a27c3909ecd` | 廣播下站為虛構站名，不能以站牌代替站名或時序。 |
| `city-bus.stop-button` | `d13c7214477043574d5100678f547760941490aba10dae4b7316b0eeac701752` | `bus-stop-button` 條件候選與降車按鈕同詞；不代表已按下或車已停。 |
| `city-bus.change-when-stopped` | `ff9d99903170e26a298205c4723c8323ee26c7ac4bea50c6464611df7ad65309` | `change-machine` 是兌幣機，不等於找零或換幣行為；停車後安全條件須保留。 |

## 固定題目來源

逐題問法／題前／答後、原始用戶題級收件與音畫來源見各場工作稿；以下為受審資料 SHA：

- [izakaya-floor-shift](izakaya-floor-shift-normalized-working.md)：`jp-izakaya-floor-realistic-2026-12-04/data.json` SHA `cadb06fb15a6665cc9d7abe4e43c6ed43405fdf7af0475b8dd62eee4da767073`。
- [resort-housekeeping-shift](resort-housekeeping-shift-normalized-working.md)：`jp-resort-housekeeping-realistic-2026-12-04/data.json` SHA `65bedaa3a91d893473c46d99f1d075de2970d3741150831b25f729523b4e6a10`。
- [restaurant-waitlist](restaurant-waitlist-normalized-working.md)：`jp-restaurant-waitlist-realistic-v2-2026-12-04/data.json` SHA `b93946fd1cca60ad0f1016675fd55c760e75032293d40f75aea511baeadeca04`。
- [station-transfer](station-transfer-normalized-working.md)：`jp-station-transfer-realistic-2026-12-04/data.json` SHA `356e63ae759d36aac7dd1b85713d1697dd6e5379dae6fc5edffb52bde53cb52b`。
- [city-bus](city-bus-normalized-working.md)：`jp-city-bus-realistic-2026-12-04/data.json` SHA `c7035bfd67924a59aa40bf6d6807d4094ca52fe110b9a60ef195f4454cc36e24`。

候位 estimated-wait 的三語中性題前為後續已採用版本，舊題前不得回填；實景、箭頭／播放同步、交通實際動作均須依原版本與安全時序，不能讓詞卡提前暴露。日本及澳洲交通、餐飲術語與圖像不能跨地區直接套用。沒有新增詞條或修改正式 wordIds，也未播放或解碼音訊；待獨立審查。
