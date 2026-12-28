# resort-housekeeping-shift：結構化內容工作包

**不可發布、含答案、非盲測；本輪合入待獨立複審。** `scene-working.json` 現為可編輯未完成 schema 4 稿，原 schema 3 為歷史版本；題前／答後、原版本、回應譯文、畫面與動作保存在 `review-sidecar.json`，不可直接拿整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定同版受審資料 SHA `65bedaa3a91d893473c46d99f1d075de2970d3741150831b25f729523b4e6a10`；隔離來源候選 SHA `d7f63c1d3881f905f42788a3b4b3bcc825df43bbcb125ffd95241588e763d5ed`。本包有 6 題，逐題對照原收件及來源版本；外層受審三語選項優先，歷史 ID 和新賦 ID 不混同，題目 ID 不變。bath 為已證同版歷史 ID；舊資料中的 23:00 屬歷史／答後個案，不可放題前或當採用題前。房務操作僅模擬。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅為目標格式及新場初版，不代表可發布。title、summary 尚未填，部分題目補入 wordIds 工作候選，其餘未填；以及無證據的問法 ID／role／speaker／speed／ambience／voice；無聲畫面題完整原資料及版位保留側車而不造可執行畫面。目標客群及權益沿既有隔離候選，仍須核定；畫面、回應與動作時序、素材權利、防洩答和 UI 實測未通過或未驗。

`audio-evidence.json` 固定 24 筆有聲音軌的來源、文字、可得聲線與 SHA；工作檔只核對 bytes 並複製，不播放、解碼或生成。未證聲線記 null，不以雜湊冒稱已聽審、授權或擴大免重聽；無聲題不製造音檔。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 在臨時目錄以 `resort-housekeeping-shift.json` 和工作包音檔執行既有 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`，[補錄前歷史日誌](validator.log)有 44 行問題，未通過；包括 title／summary／wordIds，以及部分未證問法欄、無聲畫面、角色或純動作回應等。逐項依日誌，不放寬 guard；因先行欄位缺失而未觸發的檢查不等於通過。母語、權利、盲測和正式 UI 均待核。

## 固定 SHA-256

- scene-working.json 歷史版 `65ac80be89f492cdffafd6d365ada181b6a4d93dc4bc45839bb0cee92b53a97a`
- review-sidecar.json `ead01581b1ae28c136244e1040372c85d1a78278870c3f54392953c276d9bbbe`
- audio-evidence.json `90f5f36b3b0208c7d58cdeaf3a8cd688ed446ff11dbdabd51287d987c6be1c4d`
- validator.log（歷史） `1b2435e28f6753a09675d1ca4203c572a76724361d6b60cd6dad5a3c0092473c`

## 同版清冊聲線補齊（待獨審）

本次依逐題同版收件、文字、選用音檔 SHA 與固定製音清冊，補入 18 筆清冊記載聲線；逐筆來源及限制見[批次來源紀錄](../voice-manifest-batch-2026-12-17/README.md)。補欄前本場工作稿 SHA `0166f1da48a5cbef14837edc5e2341481ebe27d9ea0b63862a1a3c714968304c` 為歷史版，先前獨審不自動涵蓋本次更動。重新隔離驗證仍有 44 行問題；輸出與補欄前相同不代表已通過。這一場已知 12 筆複習問法與首問法清冊聲線相同；若角色映射為 clerk／staff，現行規則要求不同聲線，正式角色、後續處理及實際聲音仍待核；未列入日誌者不能稱為已檢出。既有音訊證據檔是補欄前快照，新增證據以批次紀錄為準。未改音檔或題目 ID，未播放／解碼。

### 圖鑑詞條工作候選（待獨立複核）

本次於 3 題補入既有日本方向詞條；逐筆來源、原句和限制見[批次證據](../jp-wordids-batch-2026-12-17/evidence.json)。本次前 scene SHA `65ac80be89f492cdffafd6d365ada181b6a4d93dc4bc45839bb0cee92b53a97a`，現行 `66519e53dfd81cde6c4d56c27df29c44f101f110551e1c2abdb751d3922ed639`。既有日誌與舊審查僅適用歷史版本。以現行工作稿隔離重跑的[驗證日誌](validator-wordids-2026-12-17.log) SHA `ac05db0df2cecd6ed2ebe3cfbf9e75e25591eb153d4ce4ffbd6a6934cf29ef23`，exit 1，41 行，仍未通過。

詞義對應不等於用戶採用詞條，也不保證答前可見安全；僅作答後候選，工作包無法保證實際呈現時序，畫面、權利、母語、UI 和防洩答仍待驗。其他題未強配；本包不可發布。

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/27e6c9c0054258b43c0bfd6d419272550914d591e71ad0ab72e351c308b4cc45.json)原 bytes SHA-256 `27e6c9c0054258b43c0bfd6d419272550914d591e71ad0ab72e351c308b4cc45`；來源 `docs/content/scenes-three-audiences/jp-realistic-17-reviews-received-2026-12-07/originals/tuji-jp-resort-housekeeping-realistic-v1-review.json`。側車 6 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `66519e53dfd81cde6c4d56c27df29c44f101f110551e1c2abdb751d3922ed639`，現行 SHA `c30523d35bd8fd97f60acbbbc1646730cd72d7088f391bc6c0dbc1208b9ef21d`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `57ca488d673de0d5032f8c0eac5e3d3b7f500dda4eb93bce6e9b2f9d668ee641`，exit 1。不可發布，仍須獨立複核。

2026-12-18 補 18 筆問法 role／音軌；draft-p ID 為新稿提案，非歷史 ID；逐筆來源見[證據](role-audio-batch-evidence.json) SHA `27af1554c30a8bac2d576ae062d9160e64b41a6b985f2742829821289285f25e`，場面 SHA `da922ecd6264aca26080127b227c3d725ee052710001e1663f4928aa9de00cc5`。前後隔離 validator exit 1／1（[前](validator-role-audio-batch-before.log)、[後](validator-role-audio-batch-after.log)），權利、母語、進度與 App 待驗，不可發布。

2026-12-18 依固定 v4 聲線及 fast-mix-v5 字面、聲線、音床與 bytes 逐題核對，補 6 筆 p3 speed／ambience；[證據](fast-mix-evidence-2026-12-18.json) SHA `0ebe98f04bf0ce85c9eb8d477ad0f00d4643cf05472b388826e484bfbd6b83f3`、scene SHA `df6e4d260700f67baa2466f3f0340966f85483023ad4defab8542adefbb27314`。隔離 validator 前後 exit 1／1，仍不可發布；未證聽審、權利、母語或 App。


回應音檔接線（主稿）：6 題以固定清冊同題逐字、聲線及 bytes SHA 綁定；前版 df6e4d260700f67baa2466f3f0340966f85483023ad4defab8542adefbb27314，現版 73b86a58aa844e6ddff15443e7c6eef0b904c7fe12030eec0502de1fe76034b8。詳見 `response-audio-link-2026-12-18-evidence.json`；前後隔離驗證仍為 exit 1/1。既有版本及其 pin 為歷史；此接線不代表聽審、權利、角色或正式發布通過。

回應接線後版本重綁：`response-audio-final-rebind-2026-12-18.json`（SHA-256 1ffffd4c2da31d62d7e2ea5ad79c0f72a994e874b1faff6e7807ae6be24fddb5）；側車 `review-sidecar.json` SHA-256 a8fd1de0d8923c8da1402951b3022a9f13595471b56aeb0faae57d1c69ffc6da。證據逐版可反向還原至先前 scene SHA；舊證據與側車原 pin 均保留為歷史，主稿與已接受 p2 副本差異詳見該證據。不擴大既有採用。


### 房客與正常速度資料合入（2026-12-21）

六題 p1/p2 共 12 段依同題來源文字、音檔 SHA 與清冊補 `normal`／無音床；towel、bath 各三句依同版房客身分補 `guest`。當時其餘四題未填主管類別；後續三題 supervisor 合入見下方，checkout 仍待核。浴場歷史 23:00 不作題前，題前後時序、盲測、音權及 UI 待驗；速度清冊不等於聽審。保留原問法／選項／ID／音檔，schema4 工作稿 shelf 關、不可發布。

[證據](reviewed-guest-normal-integrated-2026-12-21/evidence.json) SHA `c90d9199f7c13665577fa8e666bb6894a266e0da9ae1ed9c911aa92144b88384`，scene SHA `acdfd1ae2f1206f4ef08966a26ab4840b2965e6454547a6abfe26ed6be8515a4`，sidecar SHA `ecbe010f9fbfe9d51ca000d57382f550f599b2f69c50e736d446ef7f93a45bee`。使用 iOS 07424b1 固定驗證器與全部既有音檔，前／後 exit 1／1，45／15 項；舊紀錄為歷史。


### 三題主管角色合入（2026-12-21）

依同版題前英文 your supervisor、繁簡「主管」及來源發話角色，為 stayover、supplies、futon 各三句填入 `supervisor`；僅為虛構場景角色映射，非現實職稱或使用者逐欄指定。checkout 題前未明示 supervisor，三句仍保留未填。原問法／ID／音檔及前次房客與速度合入保留；浴場 23:00 不放題前，音權、時序、盲測與 UI 待驗。schema4 shelf 關、不可發布。

[證據](reviewed-supervisor-integrated-2026-12-21/evidence.json) SHA `7b0bf857803f6a3aec9c79b2b2fab7d194eded3051ceda6cf2c647b6fe3bf382`，scene SHA `1ea69a629ddfaac7b94c57077e56654e8638f4590ac8e2c75394e77299835cab`，sidecar SHA `4c8e8fe916db0e5382d55734f21cccad06297c51afa3da282b0f3b064916b0ac`；固定 iOS 07424b1 validator 與全部既有音檔前／後 exit 1／1，15／6 項。前次角色及速度合入 SHA 與日誌均為歷史版本，保留並可還原。
