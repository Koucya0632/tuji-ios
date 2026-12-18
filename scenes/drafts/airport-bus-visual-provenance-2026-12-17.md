# 日本機場巴士：六題視覺來源與權利交接

本紀錄供獨立審查，非正式素材、發布或原生 UI 驗收；不把使用者審稿採用等同商用權利或畫面時序驗收。僅依固定材料逐題對照，未播放或解碼音訊。

來源 `docs/content/scenes-three-audiences/jp-airport-bus-realistic-v3-2026-12-04/`：data.json `5c3ae39033b66ff546c41163c592d8bb8e71d5e073ad7efad1d47941bde0be13`；manifest.json `6904473992b26df3fea60809a10140d756d1cef8c8ff69eac131245e64e41020`；app.js `f5a0e45b140e72b8f3bc65810cc6ce561b7c3cbe5b57cfd79cb00fa167ef80c4`；index.html `b07dbf1628bf8017325ce0c7a9ea42d9985d7b6514dd93caa33947c6e05e13ef`；README.md `6a90bb7685c116b7e799199f045c379b81de1713a5ca28f21e193ee3895c9a1a`。原始用戶收件 `jp-realistic-17-reviews-received-2026-12-07/originals/tuji-jp-airport-bus-realistic-v3-review.json` SHA `b3238df6cc7958a72d5bd425f2f2ce6001da5725ebf409c7e15614ca2443b013`；六筆均為同一 `question_id`、`version_sha256`、`source_version` 的「可採用」，僅限該題及該審稿版本。

圖片 SHA 以下由現存 bytes 實算，與固定 manifest 一致；影像生成與授權為不同問題。來源 README 記三張為 2026-12-04 內建 imagegen 虛構背景，但本次所查材料未找到可綁定每個輸出的專案使用權／生成條款與可正式使用的完整證據。需要提供產生紀錄、帳戶／服務條款或其他可核用權依據、素材修改與發布範圍，以及必要的權利人授權。不要僅憑生成聲稱已獲授權。

| 檔案 | SHA-256 | 作用 |
|---|---|---|
| `counter.png` | `caa73675932d5317a745aa7857b41d343b7f39db29092653d6761791805d132c` | 售票窗口；前五題背景 |
| `curb.png` | `74d58f59fd1b95f9296d0e3c5a4fddbd5e9a5888d7eea9cff9a40cf079218951` | 閉艙巴士車旁；行李題 |
| `compartment.png` | `092700ba03081b999eb58582f274730390f110bc9c67cf834ffe6b1d894036ea` | 開艙背景；行李題 p3 播放時的示意 |

## 逐題映射

三語文字及答後個案在資料中供審稿並列，不是獨立答後圖；下列是該頁視覺配置，不斷言正式 App 有同樣切換。

| 題 ID | 同版收件題版 SHA | source_version | 題前／答後視覺和道具 |
|---|---|---|---|
| `airport-bus.destination` | `23f982196f676090733e36dcf9d342f74e125e23e7780cb1528af6f8293d8206` | `490a11451f0723af591982405f3ca45631f193bc890df99a3d27a280d5cdaa2d` | 售票窗口背景；答後個案為文字，未核到獨立答後圖。 |
| `airport-bus.departure-time` | `6d5b67a18ec3b47be5ad60769a325a6f51c561e6790226ecc16d4c7ba39643ab` | `63ad72fb7f779fa728a91c4fe169e35abc33cf65a3c6d1478e9f26a6497c445b` | 售票窗口背景；答後個案為文字，未核到獨立答後圖。 |
| `airport-bus.party-size` | `1d7f5ea64ede0f462d268c54ff9e870be41362621bbaabfd851dc2e28b08fb30` | `2958891817ce6978d5ebdaad900a2b0646000d377eac5b2009ed309c9b642698` | 售票窗口背景；答後個案為文字，未核到獨立答後圖。 |
| `airport-bus.one-way` | `61494c0186666bcd4bfdfc0110e4e43a784e949405d502f3949b6b308205852c` | `fd41396f6a9e615fcfe94e9761257d093474a67974872c2ed0a15531f254c654` | 售票窗口背景；答後個案為文字，未核到獨立答後圖。 |
| `airport-bus.boarding-point` | `eb541e12e1226c2078c1c85df5bfdfafeb3ec4f32e5cbb96dab1ffa625792a78` | `4157d5cff7f30082e95b5eae25c3d1fd2cc11e4cdeef3e412b08787e89301b20` | 售票窗口背景＋程式內繪無號碼牌及箭頭；本例 3 號不在題前。答後個案為文字，未核到獨立答後圖。 |
| `airport-bus.luggage` | `a1285e6f4b0eb95123c142e20ba0d18738e9ba98db523788950184e2f9352090` | `856a8836ac1ef5bea0512dcdeb1ed20c2cffa48a77220fb8114c857630f1c2d0` | 閉艙背景＋程式內繪行李箱；p3 playing 切開艙背景＋程式內繪箭頭，pause／ended／error／emptied 還原；答後文字另列。實際 App 未驗。 |

## 來源、時序與不可降級範圍

- 售票處指示牌、行李箱、開艙箭頭是 `app.js` 內的 SVG 程式繪製圖層，不是上列三張圖片內已驗證的獨立正式道具。需確認其繪製來源、可用權與必要可及文字，及未來呈現方式；不能把腳本審稿頁直接當正式素材。
- 題前需中性，目的地等個案與答案留在答後。乘車處無號牌與指向、第六題「こちら」音畫對應是原審稿的限定要求；無音盲測、實際手機、讀屏、正式 UI 和同步仍未驗。不能把第六題固定成閉艙圖而丟失 p3 指向，也不能以舊題前圖覆蓋已審版本。
- 原獨審限於 2026-12-04 固定候選及測試；較後 12-07 收件對應六題版本。2026-12-10 schema 5 候選中第五題英文為新增候選、尚待用戶確認；不將它當既有收件採用。
- 本 worktree 的 `scripts/scenes/README.md` 明示新圖片的 `scenes/images/index.json` 每筆 `source` 須寫來源及可用權，背景為 2:3，另需焦點／道具位置等；這三張尺寸、裁切及版面適配本次未驗。`scenes/images/index.json` 目前空物件，未添加任何項目。指定來源 `/Users/rex/Desktop/tuji/docs/adr/0006-scenes-are-published-from-the-server.md` SHA-256 `896a1a5c1c99ae52237a10b17205afa8ea6a7cf13a33bc67053254953f1194e6` 的決議是：新圖片在 `images/index.json` 記授權來源，沒寫就不上傳；音檔都是 TTS，不用寫。
- 素材鏈與收件不能解除 schema 3 缺少的題前／答後、回應翻譯、p3 同步和待決事項；圖鑑條件候選見 [逐題圖鑑交接](airport-bus-atlas-handoff-2026-12-17.md)。未複製圖片、未編輯正式索引或 App。
