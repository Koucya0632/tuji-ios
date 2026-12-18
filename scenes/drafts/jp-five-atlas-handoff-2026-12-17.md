# 日本五場圖鑑依賴：逐題語義交接

非正式 wordIds，不新增或發布圖鑑詞。2026-12-17 只讀日本學習方向公開 API；[命中詞記錄](jp-five-atlas-evidence-2026-12-17.json) SHA `4799746a96500541b337119b7d2849e07d4825813613f11aeb3b6a441a77a330`，原始回應 SHA `aac41c8976b798ee22bd9cce8e4d98910fff780844cc0c7f1f4662d912e636ed`、1,450 筆。這證明該時公開 API 日本方向可見，不代替資料庫、圖片、音訊、權益、地區或授權驗收；未命中不代表不存在。

候選表示詞頭／具體對象相符，尚未授權綁定；可能與答案重疊的詞條限答後候選，實際時序、防洩答、盲測與讀屏仍待驗。所有缺詞先由主圖鑑流程做完整查重，不宣稱需要的新詞已發布。澳洲詞或制度不直接轉用日本；日本制度和個人資格以各場既有官方核對與受審限定為準。

| 題目 | 同版受審版本 | 語義判斷／限制 |
| --- | --- | --- |
| `ward-office-move-in.move-01` | `e161fb3e62502a281b1bd4b586e580c2bf4982cb38d2aadcad8f4a1ca4faee12` | 轉入申報：未確認對應詞；住民票非申報。 |
| `ward-office-move-in.move-02` | `5700164bc88a806eab11241609ff9c6c29093e89057c5229878ae336d1883328` | 候選 `residence-card`：題目證件與在留カード相同；需答後入口防洩答。 |
| `ward-office-move-in.move-03` | `bea2048638b9dac26d2a1f2ea9702ca134a5c091e1f04d0062de18eb459ff795` | 新地址：未確認地址詞；表單不等同地址。 |
| `ward-office-move-in.move-04` | `4e06e12e709cd8f11a6aba76a39bcbdc6c48cf2b36a87f304886ebabff92d693` | 戶長：未確認同義詞；住民票非戶長。 |
| `ward-office-move-in.move-05` | `9b2ff70ee64543643a9022caa6574bb7b44b9536c5be6162c72a1d8c7a53e570` | 國保手續：未確認制度主詞；資格確認書不等同國保。 |
| `ward-office-move-in.move-06` | `0bbf77636b62d66672e106f812007b3ca9e732774980191c6bbc967db7610a3e` | 候選 `my-number-card`：討論的卡片是個人編號卡；不等於申請表或已核發，答後防洩答。 |
| `bank-account-opening.service` | `031f85a41f6b99f3329c766378cd2f0f9252db7c540dd1df42058f7b7ee798fc` | 銀行櫃台是背景，`bank-counter` 為場景物件候選，非「辦理開戶」概念。 |
| `bank-account-opening.documents` | `b50413d8155eca5ba28c073befd27b8a68f7a49bf93429c7ed367895d3168c19` | 候選 `residence-card`、`student-id-card`：問句指明兩證件；需答後防洩答。 |
| `bank-account-opening.seal-signature-guidance` | `f4557e19f473039441092516a61fd2be7f67f27a86f0bf791eeda343bc395501` | 候選 `personal-seal` 對應印鑑；不表示一定接受簽名或印章要求為通則。 |
| `bank-account-opening.address` | `33d71dc056beb9c2569853d6c73203e480e34d4bbb7168574225e5925796de46` | 地址與電話號碼屬資料，`telephone` 電話裝置不等於號碼；不綁定。 |
| `bank-account-opening.purpose` | `4de1d1d8ec8c460ca85fce290f4d568973d81066fa27f5c138b175ad026a9674` | 口座用途是意圖，銀行建物或櫃台不能代替用途；未確認詞。 |
| `bank-account-opening.card-delivery` | `90fc9ac0ab6dfff54d457afafd2c53fb873818ef3637dddc6949157e5413e4ca` | 候選 `cash-card` 對應キャッシュカード；卡片郵寄不等於立即收卡，答後防洩答。 |
| `university-international-office.residence-copy` | `e36423c41b7e920cb1811742b2bf98848ebb34a8cede5cfb4df0b497a516fafc` | `residence-card` 為證件本身的條件候選；影本並非原卡，不能把該詞等同影本或提交。 |
| `university-international-office.photo` | `aefa95e8fbe6491bf13aba3228828a510320de172fd3b945d4a24e14e0d3cbcd` | 學生證照片為照片，`student-id-card` 是證件本身；不代替照片。 |
| `university-international-office.address` | `258ee778fe3e82fb65e31e209781dd00c8ecc606272c8974faee3d35531ae052` | 地址登記是資料／行為，校園物件不等於住址。 |
| `university-international-office.health-insurance` | `6533b57562adb8f134b8e6993aa6a3b3eebe9d280f868ff95119ee0ddc038da6` | 國保制度與資格確認書、學生保險不等同；未確認制度主詞。 |
| `university-international-office.student-insurance` | `f539a2359c1d7b9dce6e5192c64d8d9fd969cd740463f23009bf6343f59984c1` | 學生保險與國保不同，未確認同一詞條；個人資格不推定。 |
| `university-international-office.orientation` | `a3c01529a2fab3784267a3a7d35dbd28e6712323e922b739bf04ecf83a0b286e` | 說明會／時程是活動概念，不以教室或校園物件替代。 |
| `university-class.roll-call` | `5fb8cb80dd6f3f7e09b5762d14733da07ede174473a2459a51bfbc6ee9611c4c` | 點名確認人是否在場；`classroom` 是背景、非點名概念。 |
| `university-class.handouts` | `4443c8656605b86c8d4852359146edee2e2d9300c868391a02f348b83df756f7` | 講義／發放材料未證等於 `textbook` 教科書；不綁定。 |
| `university-class.page` | `dd5ea9d377b1f556d5f6ff8733630519af453f5c69a940926cb9aa392e3486c9` | 候選 `textbook`：問句明示教科書頁，詞條指書本而非頁碼；是否顯示須防洩答。 |
| `university-class.pairs` | `18d5081a216c527d399c5d2df3506897fc72c1ca4087741048dca3e6788a6cb9` | 兩人組隊是互動，教室物件不能替代。 |
| `university-class.submission` | `ed7be1045e8cd0e2a1c7d1815216dba6b2e5057195adeac8d4764894c575f0b9` | 報告提交至 portal；筆記本不等於報告或上傳。 |
| `university-class.questions` | `b9acfa3d936421e7352ebce3f0b19863c10c1406d868cc9a9076409bee8a31c6` | 課後提問是時序與行為，教室不等於問題。 |
| `clinic-reception.first-visit` | `e862fa21b4f280365e7bb4a61a7ba63bae88e0a4379e189e7608df38f5e7b322` | 初診提問是情境而非診所建築；未確認合適詞。 |
| `clinic-reception.insurance` | `1987fdd75741c63bf7a51dea5c40101f6aeb78242029db7b85e395d57b34ae17` | 資格確認書是具體證件，不可用國保、一般健保卡或マイナ保険証替代；未確認精確詞。 |
| `clinic-reception.form` | `5956a5800ade39e884bd33f6a4695a2faca588f1abcaad5a0cd91812ef98952e` | 問診票是表單，不能以一般保險卡替代；未確認精確詞。 |
| `clinic-reception.temperature` | `24c7e657277945f35b8aab1fc458cc575150dcdada981bad045641090b11db4a` | 候選 `thermometer`：題意及虛構情境可指體溫計；需確認題前物件時序，不等於已量體溫。 |
| `clinic-reception.wait` | `a75817f36b24a485f53e728f29f45d42705981cad1d806200a247134633d8767` | 等叫姓名為時序與行為，無合適具象詞已確認。 |
| `clinic-reception.payment` | `27625e4a8a3e60ccd4a533cbdc0c5751c93c5d2c0d1c3ebcf2998183fd1d7e51` | 虛構 1,000 日圓為個案例，不以收據或錢包假裝費用概念。 |
| `clinic-reception.next` | `7ccc6bcd2f2c76183c7c2d7b30b2b9406cb22c3bfa938db895e5a7e2c9f8afda` | 下次預約是行為與時程，不能以診所建物替代。 |

逐場來源：
- [ward-office-move-in 逐題稿](ward-office-move-in-normalized-working.md)：受審資料 `jp-ward-realistic-v3-2026-12-04/data.json` SHA `9f7ed3338951a0bb50ac4b67657c0a2d4dc732428491228477c3c6498aee5f09`；原匯出及完整素材證據見逐題稿。
- [bank-account-opening 逐題稿](bank-account-opening-normalized-working.md)：受審資料 `jp-bank-realistic-v3-2026-12-04/data.json` SHA `68d5f57e8c83114915d3dc05ef7adc7b419ad09e320145d6a1d802a5778ef0b0`；原匯出及完整素材證據見逐題稿。
- [university-international-office 逐題稿](university-international-office-normalized-working.md)：受審資料 `jp-university-office-realistic-v2-2026-12-04/data.json` SHA `35c73a6ef4e62d0caee7296044c87473722e00bc9a472fa9b6cd1c9aff34b42b`；原匯出及完整素材證據見逐題稿。
- [university-class 逐題稿](university-class-normalized-working.md)：受審資料 `jp-university-class-realistic-v3-2026-12-04/data.json` SHA `5bd1c8d079137347ab52b9ba4de3861770301a1e884be928996722e7100b7b0b`；原匯出及完整素材證據見逐題稿。
- [clinic-reception 逐題稿](clinic-reception-normalized-working.md)：受審資料 `jp-clinic-realistic-v2-2026-12-04/data.json` SHA `fb2f2f3ec67f4125789b10257e1242e0578aab31104fe5cbc6db24dab4e64dc3`；原匯出及完整素材證據見逐題稿。

已對 `residence-card`、`student-id-card`、`my-number-card`、`personal-seal`、`cash-card`、`bank-counter`、`classroom`、`textbook`、`thermometer` 做 API ID／詞頭有界比對；卡片、書本、櫃台、體溫計的圖片像素、例句、母語及權利未驗。`residence-card`／`my-number-card` 的早期 12/15 限定核查另保留原時點的圖片存取限制，不將其當成本次結果。

本稿不寫入 App 或正式資料、不操作聲音，待獨立審查。
