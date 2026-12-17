# 澳洲打工度假六場：圖鑑逐題語義交接

2026-12-17 唯讀公開 zh-en API：1,469 筆，原回應 SHA `ced1b18942c9ae89afb2059438357cc5e948a516ca1e0b31d4c847614790adcd`；[有界詞頭證據](au-work-atlas-evidence-2026-12-17.json) SHA `122aad66958c598e7acd33b49fb6e4576d5065e67448592882233d06ad98e1e7`。英語方向不自動證明澳洲變體或口音；圖像、詞義、權利、母語與實際呈現須另核，未命中不代表不存在。條件候選非正式 wordIds。

用戶題級收件與逐題來源見各工作稿；不得推成逐語音／畫面／新版本已通過。詞卡可能洩答，僅考慮答後並待 UI／讀屏／盲測。工作權、稅務、退休金、薪資與食品安全不由虛構例子或詞卡判定個案。

| 題目 | 語義候選／限制 |
| --- | --- |
| `au-job-interview.availability` | 可工作日期是個人可用時間，不等於已排班的 roster。 |
| `au-job-interview.weekend` | 週末可用性不等於一律需加班。 |
| `au-job-interview.experience` | 工作經驗不等於履歷表；未確認精確詞。 |
| `au-job-interview.work-rights` | 簽證類型與工作權屬不同問題；護照不等於簽證或工作資格，不判個案。 |
| `au-job-interview.start-date` | 最早／可開始時間語義待審；不得用日曆假定下週一為最早。 |
| `au-job-interview.trial` | `trial-shift` 詞頭條件候選指試工班；是否應付薪及合法性依個案官方資料，不由詞卡判斷。 |
| `au-onboarding-paperwork.tfn` | `tax-file-number` 條件候選對應 TFN 稅號，不是宣告表或銀行帳號；個人稅務不推定。 |
| `au-onboarding-paperwork.declaration` | TFN declaration 是申報文件／行為，不等於稅號本身，未確認精確表單詞。 |
| `au-onboarding-paperwork.super` | `superannuation` 是退休金制度概念，問題問是否有 super fund；制度不等於特定 fund 帳戶，僅條件待核。 |
| `au-onboarding-paperwork.bank-details` | BSB 與帳號是資料，不等於銀行櫃台。 |
| `au-onboarding-paperwork.emergency` | 緊急聯絡人是人物與聯絡資料，不等於緊急聯絡卡。 |
| `au-onboarding-paperwork.pay-cycle` | 虛構每兩週薪資週期不是所有雇主通則，也不是實際已付款。 |
| `au-first-shift.clock-in` | app Clock in 為動作，不等於時鐘或真實打卡成功。 |
| `au-first-shift.roster` | `roster` 條件候選與班表相符；表的位置與請查動作仍不同。 |
| `au-first-shift.break` | 本班 30 分休息非普遍法定安排；時鐘不等同休息權利。 |
| `au-first-shift.register` | `cash-register` 條件候選對應收銀機；接手指示不等於已完成交接。 |
| `au-first-shift.closing` | 擦桌是動作，不等於桌子或已完成打烊。 |
| `au-first-shift.help` | give a shout／call out／let me know 語氣待母語判斷，不能以擴音器代替求助行為。 |
| `au-cafe-barista-shift.cafe-01` | 虛構 large flat white，杯量及飲品需同時保留；咖啡機不是已製好的飲品。 |
| `au-cafe-barista-shift.cafe-02` | oat milk 不等同一般牛奶；未確認精確詞，不代稱乳製品。 |
| `au-cafe-barista-shift.cafe-03` | extra hot 程度不得弱化為普通熱，未確認可用精確詞。 |
| `au-cafe-barista-shift.cafe-04` | takeaway 是取用方式，不等同杯子或已交付。 |
| `au-cafe-barista-shift.cafe-05` | 虛構姓名是個案，不能以名牌代替姓名內容。 |
| `au-cafe-barista-shift.cafe-06` | 卡片付款不等於交易已完成；提款卡不必然等於付款卡。 |
| `au-restaurant-floor-shift.party-size` | 顧客人數是問題，菜單不是人數。 |
| `au-restaurant-floor-shift.menu` | `menu` 條件候選指顧客要的菜單；不表示已遞交。 |
| `au-restaurant-floor-shift.ready` | ready 語義與意願／準備待審，菜單不是已點餐。 |
| `au-restaurant-floor-shift.tap-water` | 自來水不是任意水瓶或保證免收費。 |
| `au-restaurant-floor-shift.split-bill` | 分開付款涉及逐人安排，帳單物件不等於付款完成；語義待審。 |
| `au-restaurant-floor-shift.gluten` | 顧客問菜是否含 gluten；只教向廚房確認，不保證安全，allergy-medicine 不等同麩質或過敏資訊。 |
| `au-restaurant-floor-shift.table-ready` | 桌號是虛構個案，不推店員已完成服務。 |
| `au-hotel-housekeeping-shift.checkout-first` | 退房客房是狀態，hotel-housekeeper 是工作者，不等於房間已清潔。 |
| `au-hotel-housekeeping-shift.stayover` | 續住房清潔需按虛構事先同意／實際程序；不能推已進房。 |
| `au-hotel-housekeeping-shift.dnd` | 勿擾標示與 for now／skip 時間範圍需核；未確認精確卡。 |
| `au-hotel-housekeeping-shift.broken` | 要求回報損壞不是已修復；不以工具替代。 |
| `au-hotel-housekeeping-shift.towel` | `towel` 條件候選對應毛巾；不推浴巾類型或已遞交。 |
| `au-hotel-housekeeping-shift.later` | 客人請稍後再來是時序與請求，不代表已同意進房。 |

## 固定來源與限制

逐題 source_version、同版收件、問法及畫面／音軌識別見各場稿；以下為來源候選 scene SHA，不代表正式 schema：

- [au-job-interview](au-job-interview-normalized-working.md)：`native-au-job-interview-real-candidate-2026-12-10/DO-NOT-SHIP-candidate/scene.json` SHA `e160f475c5b4dcded890aa34d478df9d223835401ec297756f8c1cb7f536439e`。
- [au-onboarding-paperwork](au-onboarding-paperwork-normalized-working.md)：`native-au-onboarding-real-candidate-2026-12-10/DO-NOT-SHIP-candidate/scene.json` SHA `191731cfa851f68c28f574ccd28de7de0c95800078657d338678e2a8d586f161`。
- [au-first-shift](au-first-shift-normalized-working.md)：`native-au-first-shift-full-candidate-2026-12-11/DO-NOT-SHIP-candidate/scene.json` SHA `133b533f27671881d9b18e8be22f8a2ed8fcfbcf753c44609069ce46e0fd4c9b`。
- [au-cafe-barista-shift](au-cafe-barista-shift-normalized-working.md)：`native-au-barista-real-candidate-2026-12-11/DO-NOT-SHIP-candidate/scene.json` SHA `02b19d392ff22e45c2069548c181a924fc82582256e543d1c4631dc2ec966f1d`。
- [au-restaurant-floor-shift](au-restaurant-floor-shift-normalized-working.md)：`native-au-restaurant-real-candidate-v4-2026-12-11/DO-NOT-SHIP-candidate/scene.json` SHA `3a993e0dbf9b5132ca5131dfff7489e818b9b69d8b6393b301a7927cdeac96c7`。
- [au-hotel-housekeeping-shift](au-hotel-housekeeping-shift-normalized-working.md)：`native-au-hotel-real-candidate-2026-12-10/DO-NOT-SHIP-candidate/scene.json` SHA `fe9cc15154d1c8f7d5349695f07b55a430b3e47721217d2e7f33535d90f10439`。

適用地區為澳洲；NSW／雇主／虛構店家限制沿各場原稿，不能將 roster 與 shift、super 與 fund、TFN 與 declaration、簽證與工作資格混同。澳洲語音與圖片權利尚待驗，不播放或解碼；未寫正式 wordIds、App 或正式資料，待獨立審查。
