# izakaya-floor-shift：結構化內容工作包

**現行狀態：schema 4 工作稿已加入 21 句來源角色及 14 組語速／音床資料；不可發布，詳見文末整合紀錄。**

**以下兩段為角色合流前的歷史說明。**

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為可編輯未完成 schema 3 稿；題前／答後、原版本、回應譯文、畫面與動作保存在 `review-sidecar.json`，不可直接拿整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定同版受審資料 SHA `cadb06fb15a6665cc9d7abe4e43c6ed43405fdf7af0475b8dd62eee4da767073`；隔離來源候選 SHA `f56a11c17b9b277435d3942ebfad820472efd6922b58152164225dd4415ca525`。本包有 7 題，逐題對照原收件及來源版本；外層受審三語選項優先，歷史 ID 和新賦 ID 不混同，題目 ID 不變。bill 為已證同版歷史 ID；顧客／店員與付款、送餐及服務動作不假設真實完成。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅為目標格式及新場初版，不代表可發布。title、summary 尚未填，部分題目補入 wordIds 工作候選，其餘未填；以及無證據的問法 ID／role／speaker／speed／ambience／voice；無聲畫面題完整原資料及版位保留側車而不造可執行畫面。目標客群及權益沿既有隔離候選，仍須核定；畫面、回應與動作時序、素材權利、防洩答和 UI 實測未通過或未驗。

`audio-evidence.json` 固定 28 筆有聲音軌的來源、文字、可得聲線與 SHA；工作檔只核對 bytes 並複製，不播放、解碼或生成。未證聲線記 null，不以雜湊冒稱已聽審、授權或擴大免重聽；無聲題不製造音檔。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 在臨時目錄以 `izakaya-floor-shift.json` 和工作包音檔執行既有 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`，[補錄前歷史日誌](validator.log)有 51 行問題，未通過；包括 title／summary／wordIds，以及部分未證問法欄、無聲畫面、角色或純動作回應等。逐項依日誌，不放寬 guard；因先行欄位缺失而未觸發的檢查不等於通過。母語、權利、盲測和正式 UI 均待核。

## 固定 SHA-256

- scene-working.json 歷史版 `6935ed17d7bb5173d67e20b7858ba25324cbeaf14b7fb17ab8bb8ae1397c81d6`
- review-sidecar.json `5ca4cadd6061ee39d2a266e04de2c0b06f9ba1bccb1710cc4bdad4c15294ad0e`
- audio-evidence.json `55c6b3189fdc1e736176b91c900296e236004ebdd013e971de8162c352e2d9df`
- validator.log（歷史） `7b914000418a379665af36eec6b3af1177b0dba56300e6cfb6058c47a28f6e18`

## 同版清冊聲線補齊（待獨審）

本次依逐題同版收件、文字、選用音檔 SHA 與固定製音清冊，補入 21 筆清冊記載聲線；逐筆來源及限制見[批次來源紀錄](../voice-manifest-batch-2026-12-17/README.md)。補欄前本場工作稿 SHA `bf26a3bf2e07fc466050ff955a88430efca0b974f516fc4df7bec1a00448c10c` 為歷史版，先前獨審不自動涵蓋本次更動。重新隔離驗證仍有 51 行問題；輸出與補欄前相同不代表已通過。這一場已知 14 筆複習問法與首問法清冊聲線相同；若角色映射為 clerk／staff，現行規則要求不同聲線，正式角色、後續處理及實際聲音仍待核；未列入日誌者不能稱為已檢出。既有音訊證據檔是補欄前快照，新增證據以批次紀錄為準。未改音檔或題目 ID，未播放／解碼。

### 圖鑑詞條工作候選（待獨立複核）

本次於 1 題補入既有日本方向詞條；逐筆來源、原句和限制見[批次證據](../jp-wordids-batch-2026-12-17/evidence.json)。本次前 scene SHA `6935ed17d7bb5173d67e20b7858ba25324cbeaf14b7fb17ab8bb8ae1397c81d6`，前版 `a1be08abff91e6988a3d30e6ac9d97d12241c221a58503df14f6b42876496500`。既有日誌與舊審查僅適用歷史版本。以現行工作稿隔離重跑的[驗證日誌](validator-wordids-2026-12-17.log) SHA `ef56497f1463af8204d3296e79272b36213a81bcb96515f34f81fbbea074af83`，exit 1，50 行，仍未通過。

詞義對應不等於用戶採用詞條，也不保證答前可見安全；僅作答後候選，工作包無法保證實際呈現時序，畫面、權利、母語、UI 和防洩答仍待驗。其他題未強配；本包不可發布。

### 原需求客群加標補齊（待獨立複核）

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 依原需求第 152 行補入加標 `student`；主要客群及免費／永久會員權益未變。[逐場證據](../audience-entitlement-2026-12-17/evidence.json) SHA `ef390832f1540d19ef01846aeabd65d4b51dcdf07c3b0812f1d35587d65bafe5`；工作稿前版 SHA `a1be08abff91e6988a3d30e6ac9d97d12241c221a58503df14f6b42876496500`，現行 `6e879a6f69a894afaabc0b1bf04352af5fd3e332c866d4cee3b6b54a0154f8c1`。此前審核與驗證只適用各自固定的舊版本。現行[隔離驗證](validator-audience-2026-12-17.log) SHA `ef56497f1463af8204d3296e79272b36213a81bcb96515f34f81fbbea074af83`，exit 1，50 行；原本各內容、音畫、權利與 UI 限制仍在，未發布。

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/d810ee63f0e7d6e0c75296365962a1718c3a208733449e76d8a150409bd8827d.json)原 bytes SHA-256 `d810ee63f0e7d6e0c75296365962a1718c3a208733449e76d8a150409bd8827d`；來源 `docs/content/scenes-three-audiences/jp-realistic-17-reviews-received-2026-12-07/originals/tuji-jp-izakaya-floor-realistic-v1-review.json`。側車 7 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `6e879a6f69a894afaabc0b1bf04352af5fd3e332c866d4cee3b6b54a0154f8c1`，現行 SHA `5e7307b9774be292f12a8267450d14039a8fd0c6ec2365b71f2abb2e2b29b0c4`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `68fe0a6b042cdeda4db9865834e43ac7ea838584a2aa0d4e0475d9e30a87a53d`，exit 1。不可發布，仍須獨立複核。

## 已接受摘要的答前限制

[側車](review-sidecar.json) 記錄同字直接指向唯一正選的題目及答前不可展示摘要的限制；顯示時點未經使用者決定，仍須防洩答與 UI 驗證。側車修改前 SHA `5ca4cadd6061ee39d2a266e04de2c0b06f9ba1bccb1710cc4bdad4c15294ad0e`，本版 SHA `9a122d6e8fbf283b976040f578e1d9d147f9166931327b76ab495f1ebe2fcf60`；既有審查只適用其固定舊版本。本次待獨立複核。

2026-12-18 補 21 筆問法 role／音軌；draft-p ID 為新稿提案，非歷史 ID；逐筆來源見[證據](role-audio-batch-evidence.json) SHA `4794bad946ccca2cdf8fa5499b1edd417b19b9832968b5959b4fd626d30e0153`，場面 SHA `bdf02d0c478a22e05a874e58fadc87b116d12beafdf01746764305b43a03e68c`。前後隔離 validator exit 1／1（[前](validator-role-audio-batch-before.log)、[後](validator-role-audio-batch-after.log)），權利、母語、進度與 App 待驗，不可發布。

2026-12-18 依固定 v4 聲線及 fast-mix-v5 字面、聲線、音床與 bytes 逐題核對，補 7 筆 p3 speed／ambience；[證據](fast-mix-evidence-2026-12-18.json) SHA `1e9b4819611c82e795ab4ea3822b2be8724e92c06aa9e0392b42e563e6f3806b`、scene SHA `9b543d554a54b1cc3015458022d2741ac0102c868a37b7b7fba87305bd2c6ae5`。隔離 validator 前後 exit 1／1，仍不可發布；未證聽審、權利、母語或 App。


回應音檔接線（主稿）：7 題以固定清冊同題逐字、聲線及 bytes SHA 綁定；前版 9b543d554a54b1cc3015458022d2741ac0102c868a37b7b7fba87305bd2c6ae5，現版 e2c91b62afb5050609e5ea751da3588f7657faa984cbdf7e88f98a61fa03c167。詳見 `response-audio-link-2026-12-18-evidence.json`；前後隔離驗證仍為 exit 1/1。既有版本及其 pin 為歷史；此接線不代表聽審、權利、角色或正式發布通過。

回應接線後版本重綁：`response-audio-final-rebind-2026-12-18.json`（SHA-256 b9a61af46a6dfebd0619eec2b8023006ee538d193785e07b7122c82a4d4b18e6）；側車 `review-sidecar.json` SHA-256 15a06da8d9a6185f20ab51a1d4bea43de772bc4a3797e784137464b512bcf8ff。證據逐版可反向還原至先前 scene SHA；舊證據與側車原 pin 均保留為歷史，主稿與已接受 p2 副本差異詳見該證據。不擴大既有採用。

## 2026-12-21 角色與來源語速資料整合

當時工作稿 SHA `99812944538ddeec1cd3e4781468db45e70e62378d4739b658c44e81d2d69b8a`（現為歷史版本）（歷史 `e2c91b62afb5050609e5ea751da3588f7657faa984cbdf7e88f98a61fa03c167`），schema 4、revision 不變；來源六題客人／一題店長對應 18 customer／3 manager。14 段 p1/p2 補 normal／無音床，依固定製音清冊與產製程式，並非聽感或實測速度；既有 p3 不改。舊稿、側車、README 與 55 個既有音檔 SHA 固定於[證據包](reviewed-roles-metadata-integrated-2026-12-21/evidence.json)（SHA `fd7bdab219c61ecfef825e45b13d35faec3f8f8a5664c4173377800a98186ba7`），側車現行 SHA `ffacf9998c9401c344bf6fd4b174750cb2fc58a2cc116287375b3dc826624158`。歷史題級收件不自動擴及新版角色、聲音或 UI。

固定 e2272e6 驗證器於全部舊音及未提供詞表下，前 55／後 6 項，均 exit 1；此為不可發布工作稿，角色顯示時序、題前洩答、詞條、權利與進度待驗，不表示真實動作完成。原音未播放或解碼。

## 2026-12-21 生啤酒詞條保護與題前情境

當時工作稿 SHA `6c8b88928963191cc75f74bcc998963e9550fdb70a1458ade1739e99fb898c8a`（已封存）；上節標示的 `99812944538ddeec1cd3e4781468db45e70e62378d4739b658c44e81d2d69b8a` 為本次修改前歷史版本。drink 三問法均提 `生ビール`、正選為生啤酒，既有 `draft-beer` 若題前出現會提示答案。新增 `wordReveal: afterResolution`；同時將同題側車已受審、只說「客人點飲料」的繁簡英題前情境逐字填入 `beforeQuestion`，保留問句前背景，不指定生啤或排除水。實際題前顯示及答後揭示仍須 UI／盲測，題級接受不擴至產品時序。

[證據](reviewed-drink-protection-2026-12-21/evidence.json) SHA `4b74a4598bd4aed72e90e014d0438057a735c0ef78a8769ebbee07856f5770c1`；[驗證](reviewed-drink-protection-2026-12-21/verify.py) 核對固定詞庫、題級收件、三語題前、55 段既有音檔 bytes、反向還原與前後日誌。validator 前後均 exit 1、各六項；舊角色驗證器明示只核封存歷史版。詞條圖片與音訊權利、實際素材和介面尚待核；schema4 shelf 未開，不可發布。待獨立複核。

## 2026-12-22 其餘六題題前情境（待獨立審查）

依六份固定題級收件與側車逐題、逐語核對，將原已審且與各題 goal 一致的背景複製至 `beforeQuestion`：extra、plates、water、wrong、bill、deliver。兩端 listening 原本不顯示 goal，此改動會在問句前顯示背景，並增加使用者確認步驟；它不是無互動變更。內容不直接指定正選的菜品、用品或桌號，但部分提示本題主題（如飲料或送菜），須獨立盲測、評估洩答與呈現時序。使用者原先題級採用不擴為新 App 時序及發布通過，drink 既有詞條答後保護不變。

[證據](reviewed-six-before-context-2026-12-22/evidence.json) SHA `881861cd4b1afc8ce09199be7777be301879d044a4d7229120661e198a0da90f`，前稿 SHA `6c8b88928963191cc75f74bcc998963e9550fdb70a1458ade1739e99fb898c8a`，本版 `dbfb7682f46c4267f53bcf184ea3fc292b84123c91081f8c606fd9810b1ee05e`。六欄刪除後可結構還原前稿；固定 e227 validator 前後均 exit 1、各七行含 exit 行。原 drink 驗證器在現稿變動時只核 SHA 符合的封存舊版並明示。55 個原音未更動；圖詞、素材權利、讀屏、UI 與兩端實際時序仍待驗，schema4 載入閘未開，工作稿不可發布。
