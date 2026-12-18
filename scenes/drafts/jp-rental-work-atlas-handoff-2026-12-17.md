# 日本找房與打工五場：圖鑑逐題交接

僅內容候選，非正式 wordIds／發布。2026-12-17 唯讀日本學習方向公開 API，回應 1,450 筆 SHA `aac41c8976b798ee22bd9cce8e4d98910fff780844cc0c7f1f4662d912e636ed`；[有界命中](jp-rental-work-atlas-evidence-2026-12-17.json) SHA `223b0ec01509be0a9b48bfa71673b83ae20eb0a6d6f5d994ce5ec43e9c9dd78c`。API 可見不代表資料庫全量、圖片／權利或 App 已驗；沒命中不證不存在。候選卡可能提示答案，僅作答後方向並待實際 UI、讀屏與盲測。

| 題目 | 受審題版 | 語義及待核 |
| --- | --- | --- |
| `real-estate-agent.move-in` | `573335ed2635a5c00587997738508a644488fa21db6db5e4b6a33e9d63da3403` | 入住日期／搬入，日期工具不等於行為；無明確 ID。 |
| `real-estate-agent.budget` | `0be1e9ebb289cd20b5b6ec8c8778ecc2655a3ad2a9d60406062be67f1c04b9ef` | 家賃預算；貨幣或銀行不等於月租。家賃圖鑑候選與圖片方向未定，非已發布。 |
| `real-estate-agent.station` | `d963be95517c56e3e8fd7ce2678e3b68b5efa66ab10fb990d93bd3b88bce4949` | 條件候選 `station` 對應駅，不表示距離或站名；答後防洩答。 |
| `real-estate-agent.layout` | `036dfb940423ef5388c5857cead11a144187f2f95f9410420335b4db60ea3597` | 間取り為房屋配置；本機候選未發布，房間家具非格局。 |
| `real-estate-agent.guarantor` | `2665a24340a1d222b2be7c878c8328e6d00ee3a51aad1cbb2a51ab9054f8c2ea` | 本題的個人連帶保證人與保証会社是不同概念，均不可用押金或一般人物替代；連帯保証人不普遍限定個人，公司亦可能提供連帶保證。場面術語待用戶裁決，相關詞稿非已發布。 |
| `real-estate-agent.viewing` | `b9057c0590556ef0c268107f0dde1b1ba89c4bf1b3a01cb8b73061fdbee2323f` | 內見是看房行為；澳洲 view-a-room 不因近義自動出現在日本方向，地區映射待核。 |
| `real-estate-agent.initial-cost-names` | `454c0e7cb636637bfe8100c394dcc194084f22930dce720ca07947092dbc4a97` | 敷金、礼金、仲介手数料各不同；澳洲 rental-bond 與日本敷金制度不同，日本候選尚未發布，不能用一個 ID 代三項。 |
| `part-time-job-interview.start` | `82b0c3ef60d7ebebe0b472ece011f0b7517af54a2edd5f2268e44fe6a5165a02` | 詢問可上班時間不是日曆物件，未確認適合 ID。 |
| `part-time-job-interview.availability` | `183069fabe725d8f20a172859b52ea1f6d1086ed39c59f1abeacf47db0e9024b` | 問可工作日；不把班表或加班等同可用時間。 |
| `part-time-job-interview.japanese` | `8146be4ae5fa2fba3a8815068ff3f30703a205db31d30df1ac301832ced08f18` | 問日本語會話能力，教科書非能力。 |
| `part-time-job-interview.experience` | `44777bb3d119b050b96b28740cac0306be6c2a85b8901213fc9785014d72ec62` | 問工作經驗，履歷表不等同已具經驗。 |
| `part-time-job-interview.residence` | `ed7afb8c317c113a5759b30cf90a8f6b04fc34a6319f5e883a07419fdb3aa09b` | 歷史示卡題可考慮 `residence-card` 的證件概念；選考／內定時序方案待用戶及專業裁決，不先綁定新版。 |
| `part-time-job-interview.commute` | `5084c9a2a8938c34c1b7f8bd85c15c2df9950b57f827e1521e7c4b4ab2cf10d0` | 問交通方式，單一交通工具不能代替問題。 |
| `first-shift.clockin` | `7590784b4434dd28bbad72720633e3bd400e2f1e905477b77de6a72c12313d75` | `employee-id-card` 條件候選：虛構員工卡感應，非已完成打卡；答後時序待核。 |
| `first-shift.uniform` | `d68bf45efb1c86e049c8eb107d540b876606f08a12c4831485131acea4e6245b` | 更換工作制服；已見 `school-uniform` 專指學校制服，不等同工作制服。 |
| `first-shift.locker` | `115f7792bd0dbe1226c2470159fe48e87f343ba5da4b0c1f257c1777b8d062c4` | 員工櫃與 `coin-locker` 投幣式公共置物櫃不同；不可直接等同。 |
| `first-shift.break` | `cebc31b5c7cc5f0d99f597e6f0dd06596ba8464a15b81ac162d0133eadd2a1a6` | 休息時長／安排不等於時鐘或加班制度。 |
| `first-shift.observe` | `a97ee64c99a715ee96a1ac1852ed7b80c504b397e76ed3035c870d7dfdcced02` | 觀察工作是行為，收銀機不是觀察。 |
| `first-shift.ask` | `cc8f980746c315b214deb7f877b2c670d90bac5f4436b73e825d2e99e0bbc889` | 向同事詢問是溝通行為；電話不等同詢問。 |
| `first-shift.leaving` | `11dbb5605287ea0cd8c63631fe7d58f5759e725a1fb7bda087932dc46d8d2507` | 主管告知結束勤務；不等於已離場或打卡。 |
| `shift-requests.submit` | `ee0b5d688a5c294ce035609ff0ea40080f32302b81e86374c0e6c59cc5e18080` | 提交希望班次是行為，不等於已核定班表或加班。 |
| `shift-requests.day` | `760a14dce4f015d1ad215afa320135598daee3ff3e8fbc14245228740dc69f90` | 詢問週六能否工作是可用性，不等於核定排班。 |
| `shift-requests.cover` | `2c7abf1869f97bc2fd2137d9febc71b09475637fc45a1b4ef8f01f5bb66d730b` | 週三代班非一般加班或請假；未確認精確詞。 |
| `shift-requests.advance` | `cffdbefe864095c0a12b5a658c3453b45567243f9f41902e0cc9a4a6018888d3` | 提早告知休假是流程，非已獲准。 |
| `shift-requests.phone` | `d8dde73c24fca3df5fd3bcbc9b0889ff927f98820f0aab312887841def8f0a51` | 電話聯絡行為與 `telephone` 實體話機不同；不以物件替代整個動作。 |
| `shift-requests.roster` | `a86076695796c1f6ca4dbb503bd831832cbb804197d18344a9295fb047098f5a` | 主管告知週五班次時間；不是泛指加班或日曆。 |
| `shift-requests.read-roster` | `f764752b4ee80b5474075ade122065783f149225ae89a739ed4f853b907d1e39` | 閱讀虛構班表的無聲畫面，穩定選項 ID 與版次待保留；沒有可證的班表物件詞。 |
| `konbini-cashier-shift.konbini-01` | 校準整合 v2 `b82c894368c07834cfcc3f2aeccefeb2660bed8579405c1a3b1b7cd1f4666c6a` | 請加熱便當是動作，微波爐本身不等於加熱要求。 |
| `konbini-cashier-shift.konbini-02` | 校準整合 v2 `b82c894368c07834cfcc3f2aeccefeb2660bed8579405c1a3b1b7cd1f4666c6a` | 條件候選 `bag` 為袋子物件；否定「不需要袋子」不可被詞卡倒轉，答後呈現待核。 |
| `konbini-cashier-shift.konbini-03` | 校準整合 v2 `b82c894368c07834cfcc3f2aeccefeb2660bed8579405c1a3b1b7cd1f4666c6a` | 顧客要指定號碼香菸；未核精確主詞，不能以架子代替商品。 |
| `konbini-cashier-shift.konbini-04` | 校準整合 v2 `b82c894368c07834cfcc3f2aeccefeb2660bed8579405c1a3b1b7cd1f4666c6a` | 顧客要寄包裹；`parcel-counter` 是寄件櫃台，不等於包裹或已寄出。 |
| `konbini-cashier-shift.konbini-05` | 校準整合 v2 `b82c894368c07834cfcc3f2aeccefeb2660bed8579405c1a3b1b7cd1f4666c6a` | 條件候選 `chopsticks` 對應箸；題文未限定免洗，不擅用 disposable-chopsticks，數量亦不可遺失。 |
| `konbini-cashier-shift.konbini-06` | 校準整合 v2 `b82c894368c07834cfcc3f2aeccefeb2660bed8579405c1a3b1b7cd1f4666c6a` | 問卡片付款；`cash-card` 提款卡不等同任一付款卡或付款完成。 |

## 來源及限制

- 找房依既有逐題圖鑑判斷 `native-rental-atlas-review-2026-12-05/DECISIONS.md`；候選及待決後續保持各自版本，不能因本表聲稱使用者已選。
- 實景題版及原始題級收件、音畫 SHA 見各場逐題工作稿；便利店依校準整合 v2 和 12/03 共用頁同版收件。
- 日本／澳洲在地詞義及產品顯示範圍不可互推；既有圖像實際像素、聲音、母語及可重用權利均未驗。
- 欠缺精確詞時交主圖鑑獨立查重；間取り、保証会社、敷金、礼金及連帯保証人等本地候選不是發布資料。
- 沒有修改正式 wordIds 或 App，未播放或解碼音訊；待獨立審查。

固定題目資料來源 SHA（題級收件及完整畫面版另見各場工作稿）：

- [real-estate-agent](real-estate-agent-normalized-working.md)：`jp-real-estate-realistic-v2-2026-12-04/data.json` SHA `431044bc122baec07c5f1a08f9929873a8599c9d5837fbb4bf39eba0483eca30`。
- [part-time-job-interview](part-time-job-interview-normalized-working.md)：`jp-part-time-interview-realistic-v2-2026-12-04/data.json` SHA `c261004888ca8d26e5dba85ceab2116595dd28838b39f7bf80de469462a22d46`。
- [first-shift](first-shift-normalized-working.md)：`jp-first-shift-realistic-2026-12-04/data.json` SHA `818e7b27d8208fcd3c3e810c89f8667f0b1ae7f239c1aa740d16de5ee2928470`。
- [shift-requests](shift-requests-normalized-working.md)：`jp-shift-requests-realistic-2026-12-04/data.json` SHA `d868a49d09462e05fbbb817fbffddd818ba9113a2f91513997c5de5a8666c9a0`。
