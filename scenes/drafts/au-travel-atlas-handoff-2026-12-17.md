# 澳洲旅遊六場：圖鑑逐題語義交接

2026-12-17 唯讀公開 zh-en API：1,469 筆，原回應 SHA `ced1b18942c9ae89afb2059438357cc5e948a516ca1e0b31d4c847614790adcd`；[有界詞頭證據](au-travel-atlas-evidence-2026-12-17.json) SHA `3aa031c22ad17dc9fc68c386a547ae40b98c971784e03bb7918f6d41c3c81d93`。英語方向不自動代表每項澳洲變體；圖片、地區語義、權利與 App 仍待核，未見不證不存在。條件候選不是正式 wordIds。

用戶題級或畫面收件僅限各場稿所記版本及語言，字幕／音軌必須按 SHA；詞卡不應提前洩答，答後呈現仍待 UI、讀屏及盲測。10%／15% 告示先顯示；海灘已採用安全補充不因詞卡時序延後。

| 題目 | 語義候選與限制 |
| --- | --- |
| `au-airport-train.airport-01` | `transit-ic-card` 英語詞頭為 Opal card；僅實際顯示為 Opal 卡時條件候選，不涵蓋所有非接觸信用卡。卡片不等於閘門或成功進站。 |
| `au-airport-train.airport-02` | 站費與車資是不同費用，不用車票或卡片代替；採用的同一成人卡本週首次進出機場站前提必須保留。 |
| `au-airport-train.airport-03` | 目的地資訊不等於車站建築。 |
| `au-airport-train.airport-04` | 虛構 Central 轉乘指示不等於已轉乘；不得提前揭站名。 |
| `au-airport-train.airport-05` | `transit-ic-card` 僅實際為 Opal 卡時可作條件候選；tap off 是操作，非已出站。 |
| `au-airport-train.airport-06` | `ticket-gate` 僅當畫面設備確為閘門時條件候選，三版按 stable ID 對照；畫面選擇不證入站。 |
| `au-cafe-order.surcharge-pending` | 10% 週末附加費告示先顯示；接受與否不等於付款，付款設備不代替附加費。 |
| `au-cafe-order.order` | 點餐問題是意圖，菜單不等於已下單。 |
| `au-cafe-order.size` | size 語義待母語／用戶審查，杯子不等於特定容量。 |
| `au-cafe-order.milk` | milk／oat milk 差異待審，不把燕麥奶強歸乳製品。 |
| `au-cafe-order.takeaway` | 內用／外帶為方式，包裝不等於已交付。 |
| `au-cafe-order.name` | 姓名為虛構個案，名牌不等於姓名確認。 |
| `au-pub-order.surcharge-pending` | 15% 週末附加費告示先顯示；問是否接受不等於付款，否定回答保留。 |
| `au-pub-order.at-bar` | 到吧台點餐的 can／指示強度待審，吧台不是點餐完成。 |
| `au-pub-order.table-number` | 虛構桌號是資訊，不等同桌子實物或實際落座。 |
| `au-pub-order.tab` | 開 tab／當次付款為結算安排，不等同帳單或已付款。 |
| `au-pub-order.id` | 證件不限護照，`passport` 不應替代一般 ID；出示不證年齡核驗成功。 |
| `au-pub-order.deliver` | it／order 指涉待審，口頭送餐承諾不證已送達。 |
| `au-supermarket-self-checkout.loyalty` | `point-card` 英語 loyalty card 條件候選；掃卡或 Skip 均保留，並非已付款。 |
| `au-supermarket-self-checkout.bagging` | 裝袋區是空間，`bag` 袋子與 `bagging-counter` 櫃台不保證等同機器 bagging area，待核。 |
| `au-supermarket-self-checkout.unexpected` | 錯誤提示及等待協助不等同 bagging-counter；不表示問題已解決。 |
| `au-supermarket-self-checkout.bags` | `bag` 是袋子條件候選；已使用數量是本例，不推已付款。 |
| `au-supermarket-self-checkout.payment` | `payment-terminal` 為付款終端，不等於機台的付款方式選擇或已扣款，需核畫面。 |
| `au-supermarket-self-checkout.help` | 問需否協助是口語請求，不表示維修完成。 |
| `au-hostel-check-in.passport` | `passport` 條件候選對應護照；出示不等於已完成身分核實。 |
| `au-hostel-check-in.key-deposit` | `access-card` 是門禁卡，與旅館 key card 是否同義／同形待核；押金與卡片不同，退款依個案。 |
| `au-hostel-check-in.checkout` | at／by 十點語義待母語審查；不推通則或已退房。 |
| `au-hostel-check-in.bed` | `bed` 是床，不足以表達 bunk 的上下舖及虛構房號。 |
| `au-hostel-check-in.wifi` | 密碼在卡上是資訊；不等於已連 Wi-Fi。 |
| `au-hostel-check-in.kitchen` | 本例廚房關閉時間是虛構規定，不推通則。 |
| `au-beach-lifeguard.between-flags` | 紅黃旗巡邏區為安全場景；未核旗幟詞及圖像，不以海灘詞代替安全指示。 |
| `au-beach-lifeguard.rip-warning` | 離岸流是危險水流概念，海灘或救生員不等同 rip；不推缺詞不存在。 |
| `au-beach-lifeguard.closed` | 海灘關閉／禁止入水為狀態與指示，`beach` 場所不等於安全狀態。 |
| `au-beach-lifeguard.help` | `lifeguard` 是角色條件候選，不等於舉手呼救的動作或保證救援。 |
| `au-beach-lifeguard.return-flags` | 回紅黃旗間為本例救生員指示；已採用安全補充答對／錯／跳後立即顯示，不因詞卡防洩答延遲。 |
| `au-beach-lifeguard.safety-signs` | 安全標示的實際內容與權利待核，不以一般海灘圖片代替。 |

## 固定場面來源

逐題 source_version、真實收件、問法、圖像及音檔識別見各稿；以下 scene SHA 是本機候選，不是正式 schema：

- [au-airport-train](au-airport-train-normalized-working.md)：`native-au-airport-full-candidate-v2-2026-12-13/DO-NOT-SHIP-candidate/scene.json` SHA `fa1017ee3dc3b2e75fb4508b4fcc8b4b730d16427ab09317f7893b51ab904a7e`。
- [au-cafe-order](au-cafe-order-normalized-working.md)：`native-au-cafe-order-real-candidate-2026-12-11/DO-NOT-SHIP-candidate/scene.json` SHA `c5a4c410609226e1cf8b2ee8980548bcae421ec82b30c28ec880020b656a3195`。
- [au-pub-order](au-pub-order-normalized-working.md)：`native-au-pub-real-candidate-2026-12-11/DO-NOT-SHIP-candidate/scene.json` SHA `79dff59f5afc91dee6ca0027ccde2f16c65cc1da0749354a2e1f86610ec0a02d`。
- [au-supermarket-self-checkout](au-supermarket-self-checkout-normalized-working.md)：`native-au-supermarket-six-prototype-2026-12-13/DO-NOT-SHIP-candidate/scene.json` SHA `eb6b510575f042eee516786977f5c8944428d522be0c788754a3ef9c8eef7a17`。
- [au-hostel-check-in](au-hostel-check-in-normalized-working.md)：`native-au-hostel-real-candidate-2026-12-10/DO-NOT-SHIP-candidate/scene.json` SHA `946a29924179012910111f200e42bc08d3091322ca598633da3e0247bc57260e`。
- [au-beach-lifeguard](au-beach-lifeguard-normalized-working.md)：繁簡安全整合 `data.json` SHA `f661f7f78a204dc72b4ded81f201bcaf388bd737c35a4f55f8ae02c90b9ac343`；安全補充答對、答錯、跳過後立即顯示，跨題及跳過進度仍待決。

機場第二題同一成人卡本週首次進出機場站的已採用前提、超市原版五題三版繁簡 30 格採用及手機新版另審，均依各場稿保留。實際素材、權利、地區外觀、母語、視覺時序及正式 UI 均未驗；不以日本交通或其他國家制度取代澳洲版本。未修改正式 wordIds／App，未播放或解碼音訊；待獨立審查。
