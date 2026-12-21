# 日本 IC 加值及景點入場：圖鑑逐題交接

非正式 wordIds，未新增詞條。2026-12-17 唯讀日本學習方向公開 API；原回應 SHA `aac41c8976b798ee22bd9cce8e4d98910fff780844cc0c7f1f4662d912e636ed`、1,450 筆；[有界詞頭證據](jp-ic-entry-atlas-evidence-2026-12-17.json) SHA `655566c3ca8ac267f851418bc50463d4c0ec478e9e6fecd1860b0f63db4f4054`。公開詞頭可見不等於 DB 全量、圖片權利或 App 驗收；未命中不證不存在。答題線索不得藉詞條提前顯示，實際時序、讀屏及盲測待驗。

| 題目 | 受審版本 | 語義及待核 |
| --- | --- | --- |
| `ic-card-top-up.topup-01` | `3de501b2a8d58de01a23cd0b257d70e09b93354b0a8ec0d831ab1edecfa51b00` | `transit-ic-card` 對應虛構交通卡，為條件候選；卡片不等於加值機或已加值成功。 |
| `ic-card-top-up.topup-02` | `831098604c832eec2658844794b28cacc5b20cddd9b51d502edc34e518f10d31` | 1,000 日圓為本例加值金額，並非餘額；沒有證據以卡片或券賣機取代金額。 |
| `ic-card-top-up.topup-03` | `00240ab8fe35084665a46d87a3041fcfa414099c06dacc6fe79c422e81c35cac` | 投入紙幣是動作，不等於付款已完成；不把提款卡當紙幣。 |
| `ic-card-top-up.topup-04` | `41954bf40e816a34641fbcee4ee713d8dd85f07379eba4175d4b8f614308daf9` | 卡片詞可候選，但原畫面疑有額外視覺線索，後續中性畫面仍待決；取回是提示，不表示真已取卡。 |
| `ic-card-top-up.topup-05` | `ae560a673e5843b0bc72706dc54ef7d1e6aa5ebf19e29db0ea1017d2b27647c4` | 顯示的是本例加值後餘額 1,500 円，不能與前題投入／加值金額混同；數值不得由詞卡提前洩答。 |
| `ic-card-top-up.topup-06` | `2dfa0b4cd645c4bfeb85ec8ce812acf8f9887ab39e28639162b670123daf5976` | 站務員指向旁邊機器；`ticket-machine` 為券売機，未證該加值機與詞圖是同一種機器，暫不綁定。 |
| `timed-entry-tickets.time-slot` | `68d98f30a939ca37fb4610d73f3531d773cc6b49d3d6528898fc780f086bca0a` | 問入場時段，既有演唱會票不等於時段或景點票。 |
| `timed-entry-tickets.ticket-count` | `ff3f75e7e2f9a6cc39d87f4a692ae1f70f525a1f928f04078e2a2ea1b496852d` | 問票數；`concert-ticket` 專指演唱會票，不能泛化為此景點票。 |
| `timed-entry-tickets.ticket-type` | `037c7e5043ca0bd0785008067137d64c21c3f8bfcc1dcef3011aaeea8f076a24` | 問成人與學生各幾張；學生證不等於票種或購票資格。 |
| `timed-entry-tickets.show-qr` | `6eb54fc17ced735b04056667f3a832d6c636c5cc95b4496677c62cecefef9a71` | 要求出示 QR 是指示，非已完成查驗／入場；未確認精確 QR 詞。 |
| `timed-entry-tickets.no-reentry` | `f72dd17ced54727f8e51d00ffc337d9ec916d2afe6f9050f1fffb2e736b5e791` | 此虛構場館不可再入場的規則非票券物件，不推通則或已出場。 |
| `timed-entry-tickets.large-luggage` | `00ba28b442aa5c07cd17b23430b902319258ff50b4c95ee5eac775e53b6e4944` | `coin-locker` 指投幣置物櫃；若場景確為此形式才作條件候選，不等同任何寄物櫃或已寄存成功。 |

## 固定來源與後續

- [IC 逐題稿](ic-card-top-up-normalized-working.md)：`jp-ic-topup-realistic-2026-12-04/data.json` SHA `1df6298903acc57c7a2855542098483a7c00271ff4ddfb2531c696d9ff6d1fbb`；歷史題級與畫面收件有各自語言／版次。04 的中性機台候選未因歷史採用而通過，不能用舊畫面覆蓋。
- [景點入場逐題稿](timed-entry-tickets-normalized-working.md)：`jp-timed-entry-realistic-v2-2026-12-04/data.json` SHA `ad78bf2b1623cd2d252db97c560b3d57b4092de9e4fd136bb8b4b462af5efddb`。票券、QR、時間均屬虛構個案，不能推場館通則。
- 實際圖像、素材權利、版本、母語及 UI／無障礙均未驗；澳洲交通卡與日本機器不可只憑近似名稱互推。沒有新建詞條或改正式 wordIds，未播放或解碼音訊。待獨立審查。
