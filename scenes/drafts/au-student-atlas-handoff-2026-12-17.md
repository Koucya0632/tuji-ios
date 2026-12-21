# 澳洲留學生六場：圖鑑逐題語義交接

2026-12-17 唯讀公開 `zh-en` API：1,469 筆，回應 SHA `ced1b18942c9ae89afb2059438357cc5e948a516ca1e0b31d4c847614790adcd`；[有界詞頭證據](au-student-atlas-evidence-2026-12-17.json) SHA `af26fca4f50c8172282a8171707dd1f2f5d82b4135dc969b5ff8ebefdb27b614`。英語方向不自動證明各詞有澳洲變體；本表條件候選仍須核澳洲版本、圖像、權利、詞條入口與實機。未命中不代表不存在，未發布本地詞稿不是正式 ID。

各場使用者收件與來源見現有逐題稿；同版題級接受不等於逐語音、所有圖片或字幕時序已驗。候選詞卡可能提示答案，僅作答後方向且須另驗防洩答／讀屏；已確認音訊及免重聽範圍保留。NSW 合租適用安排與保險／稅務／簽證不得由虛構例子推論個案。

| 題目 | 語義候選及限制 |
| --- | --- |
| `au-university-enrolment.student-number` | 學生號碼是資料，student ID card 不等於號碼；未確認精確詞。 |
| `au-university-enrolment.enrolment-proof` | `proof-of-enrolment` 條件候選與在學證明對象相符；具體文件、圖像及時序待核。 |
| `au-university-enrolment.photo` | `student-id-card` 是學生證，拍照是程序；不表示卡片已製發。 |
| `au-university-enrolment.oshc` | OSHC 保險資料不等同日本資格確認書或 Medicare；未確認精確詞，不推保險資格。 |
| `au-university-enrolment.address` | 澳洲地址是資料；8533 條文適用及期限不能以本例推定。 |
| `au-university-enrolment.orientation` | orientation 活動／時間不等於學生櫃台或校園建物。 |
| `au-bank-account.id-documents` | `passport` 條件候選對應護照；簽證資料與工作資格不同，不推證件已核驗。 |
| `au-bank-account.address` | 地址是資料非匯款申請書；指向虛構表單的動作方案待決。 |
| `au-bank-account.account-type` | 交易／儲蓄帳戶種類不等於銀行建物；未確認精確詞。 |
| `au-bank-account.tfn` | TFN 是稅號，不等同銀行帳號；給號與扣繳依個案，未確認精確詞。 |
| `au-bank-account.card-delivery` | debit card 不自動等同 cash-card 提款卡；不推已收到。 |
| `au-bank-account.app` | `mobile-phone` 條件候選為手機實物，不代表銀行 app 已設定。 |
| `au-phone-sim.plan` | prepaid／monthly 為方案類型，SIM 實物不等於資費。 |
| `au-phone-sim.data` | 流量額度與手機或 SIM 實物不同。 |
| `au-phone-sim.identity` | 證件種類依業者與個案；不假設唯一護照或已驗證。 |
| `au-phone-sim.number` | 保留／轉移號碼是流程，手機不等於號碼。 |
| `au-phone-sim.recharge` | app 加值是行為；手機不等於已充值。 |
| `au-phone-sim.activation` | `sim-card` 僅當本場確有 SIM 物件時為條件候選；不代表已啟用。 |
| `au-share-house-inspection.move-in` | 搬入日期／意願與房屋物件不同；四語開場依已採用版本。 |
| `au-share-house-inspection.stay-length` | 居住期間與租約文件不同，無固定期限通則。 |
| `au-share-house-inspection.weekly-rent` | 虛構每週房租非押金；不得以 rental-bond 代替。 |
| `au-share-house-inspection.included` | 包含水電網路是具體安排，不以單一 Wi-Fi 裝置代整體費用。 |
| `au-share-house-inspection.bond` | `rental-bond` 條件候選對應此例租屋押金；不是房租或保証会社，NSW／租住安排限制及權利待核。 |
| `au-share-house-inspection.residents` | 人數參照未決，不由 share-house 圖卡推主租客是否同住。 |
| `au-gp-reception.first-visit` | 首次就診為情境；reception-desk 僅櫃台背景、非初診。 |
| `au-gp-reception.insurance` | OSHC／Medicare 的持有與涵蓋不同；日本 health-insurance-eligibility-certificate 非二者，不強配。 |
| `au-gp-reception.new-patient-form` | 新病人表為表單，不等於填單桌或已提交；動作示意待決。 |
| `au-gp-reception.delay` | 約 20 分延誤為虛構診所個案，不等於固定候診時長。 |
| `au-gp-reception.fees` | 本例先付款及申請理賠，不等於保證獲賠或保費；不強配收據。 |
| `au-gp-reception.wait` | 請坐等候是指示，不等於已坐下或已就診。 |
| `au-tutorial.tutorial-01` | 三人分組是行為，不等於教室或人數圖卡。 |
| `au-tutorial.tutorial-02` | 第四張投影片不等同書頁；未確認精確詞。 |
| `au-tutorial.tutorial-03` | `student-portal` 條件候選指本例提交入口；不代表已提交。 |
| `au-tutorial.tutorial-04` | 虛構星期五五點的期限不等同日曆物件，亦不推固定日期。 |
| `au-tutorial.tutorial-05` | `student-portal` 指本例申請入口，不等於延期已獲准。 |
| `au-tutorial.tutorial-06` | 點名是確認人在場，不等同學生證或已簽到。 |

## 固定場面來源及版本

逐題版號、問法及真實收件與題前／答後的原始資料見各連結。以下為所用隔離候選 scene SHA；不是正式 App schema 或新發布：

- [au-university-enrolment](au-university-enrolment-normalized-working.md)：`native-au-university-real-candidate-2026-12-10/DO-NOT-SHIP-candidate/scene.json` SHA `788434fb334b9ad01e44825f8626552f737ccb1924582b558dabf5d580decd19`。
- [au-bank-account](au-bank-account-normalized-working.md)：`native-au-bank-real-candidate-2026-12-10/DO-NOT-SHIP-candidate/scene.json` SHA `cc05d81ad6a362f80d362c3ad0d7371b06ffb782df6d7c32fa8a0e2fe3f02c99`。
- [au-phone-sim](au-phone-sim-normalized-working.md)：`native-au-phone-sim-real-candidate-2026-12-10/DO-NOT-SHIP-candidate/scene.json` SHA `8fa9bbb0dfeba5812246b9b158d4d46e9b45314f8faeb59b665f9d462ab39d37`。
- [au-share-house-inspection](au-share-house-inspection-normalized-working.md)：`native-au-share-house-real-candidate-2026-12-11/DO-NOT-SHIP-candidate/scene.json` SHA `827fab6ce70b89309173b133a9185758a6e4d9fc0b22cd39aeafa3a45cf4bc10`。
- [au-gp-reception](au-gp-reception-normalized-working.md)：`native-au-gp-real-candidate-2026-12-10/DO-NOT-SHIP-candidate/scene.json` SHA `c64b6789bd50b3fea6a90340c9248632e2445ce332b49243ce7cb8463dd479da`。
- [au-tutorial](au-tutorial-normalized-working.md)：已採用內容整合 v2 SHA `b82c894368c07834cfcc3f2aeccefeb2660bed8579405c1a3b1b7cd1f4666c6a`；題級來源、字幕及時序以稿內逐題證據為準。

來源涉及澳洲英語、雪梨及 NSW 的題目前提；不得把日本保險、押金規則或其他國家發音直接轉用。字幕是否同一音檔／版次需按收件 SHA 核，不可將日文文字候選本身當實際音訊或 UI。此交接不寫正式 wordIds、未播放或解碼音訊，待獨立審查。
