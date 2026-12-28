# first-shift：結構化內容工作包

**歷史狀態：當時 schema 4 工作稿已加入 14 句有來源的店長角色及 9 組語速／音床資料；現況見文末，仍不可發布。**

**以下為角色合流前的歷史說明。**

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 是未完成的可編輯 schema 3 工作稿；答前／答後、回應譯文、動作、視覺及完整已審資料保存在 `review-sidecar.json`，不得把全部側車當作題前內容。題級採用不推逐語聽審、正式 UI 或素材權利。

受審資料 SHA `818e7b27d8208fcd3c3e810c89f8667f0b1ae7f239c1aa740d16de5ee2928470`，12/07 原始收件 SHA `38ed6c396bbafb30c5233e60a6eb7681583157f34d002e1041d441489d719f60`，隔離 staging SHA `a2d6ecf9e057f35f43ec424721850df9604a9d47daeed9eaeb7b78c32ea41c51`；本包逐題核對題 ID、來源與題版，7 題對上。逐題選項優先受審外層；實景外層選項的 experiment ID 來自隔離候選，非歷史或使用者審過 ID；打卡、換制服與其他動作僅示意，不推實際完成。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 目標格式 `schemaVersion: 3`、新場面初始 `revision: 1` 不表示可發布；目的地、客群、權益沿既有隔離 staging，待正式來源與權益核定。未填待核 title、summary、wordIds；無足夠證據的問法 ID／role／speaker／speed／ambience／voice 不猜，已知文字、選項、正選及答後解說保留。某些無口語回應題保留空回應，不虛構回應；原題 ID 不變。題前不得展示答案及答後個案，角色、動作、畫面、制度與實際 UI 時序仍須核定。

`audio-evidence.json` 固定 28 筆同版音軌的文字、來源路徑、可得候選聲線與 SHA，複製的工作包音檔以 bytes 核對，無播放、解碼或合成。未證聲線即 null，不以雜湊冒稱已聽審、已授權或擴大免重聽。歷史內部資料、候選與使用者採用範圍不得混用。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 臨時目錄以 `first-shift.json` 和工作包音檔執行既有 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`，[完整日誌](validator.log)有 51 行問題，驗證未通過，涵蓋 title／summary／wordIds、部分問法 ID、角色／說話者／速度／音床／聲線與純動作回應等；逐項以日誌為準。不填假值、不改 guard；未驗 UI、音訊聽審／格式、素材權利、母語及盲測。

## 固定 SHA-256

- scene-working.json 歷史版 `a9f1218d797764840e0e7d5766429d94e55aae45237cc89c375fb76cefbbf841`
- review-sidecar.json `054f2f7e72a4767e5db38863bf1e8a594297ccd52b617b7ccc17155b3ae0ce6e`
- audio-evidence.json `b9ee1d0272b1ed15b021976d9150217597772498c542b9dd3ff49aed416ff7d0`
- validator.log `9bd65ad8d72f3c55ed52f82cc09ddce72986989658e8aa69a69f07b72ad327fe`

## 同版清冊聲線補齊（待獨審）

本次依逐題同版收件、文字、選用音檔 SHA 與固定製音清冊，補入 20 筆清冊記載聲線；逐筆來源及限制見[批次來源紀錄](../voice-manifest-batch-2026-12-17/README.md)。補欄前本場工作稿 SHA `f0ff365faf21c35ff119f213d7b48bc771f5fb870e65ea9dfbeee6f94abc4e9a` 為歷史版，先前獨審不自動涵蓋本次更動。重新隔離驗證仍有 51 行問題；輸出與補欄前相同不代表已通過。這一場已知 13 筆複習問法與首問法清冊聲線相同；若角色映射為 clerk／staff，現行規則要求不同聲線，正式角色、後續處理及實際聲音仍待核；未列入日誌者不能稱為已檢出。既有音訊證據檔是補欄前快照，新增證據以批次紀錄為準。未改音檔或題目 ID，未播放／解碼。

### 既有清冊聲線補錄（待獨立複核）

此前四筆缺口以同題逐字、同版題級收件、選用音檔 bytes SHA 與製音清冊核對後，補入 1 筆清冊所記聲線；[逐筆證據](../voice-unmatched-last4-2026-12-17/evidence.json) SHA `bdd216710b60a96eed7d2aee9519e45cc431bd997b484241cd126c2e1b4b6cd2`。修改前場面 SHA `a9f1218d797764840e0e7d5766429d94e55aae45237cc89c375fb76cefbbf841`，前版 `d2de0d2cecd18837eff9eec124b8dd7728008e49d4a73a91339189658d6bf842`。先前各驗證與審查為各自固定的歷史版本；現行[隔離日誌](validator-voice-unmatched-2026-12-17.log) SHA `9bd65ad8d72f3c55ed52f82cc09ddce72986989658e8aa69a69f07b72ad327fe`，exit 1、51 行，仍未通過。

相同首問／複習聲線的已知紀錄逐筆列於證據（本場 14 筆，須依正式角色判定規則適用）；日誌未列不代表已通過。來源清冊候選狀態、音訊聽審及權利未因此變更。海灘及其他待決不受此更動；不可發布。

### 原需求客群加標補齊（待獨立複核）

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 依原需求第 149 行補入加標 `student`；主要客群及免費／永久會員權益未變。[逐場證據](../audience-entitlement-2026-12-17/evidence.json) SHA `ef390832f1540d19ef01846aeabd65d4b51dcdf07c3b0812f1d35587d65bafe5`；工作稿前版 SHA `d2de0d2cecd18837eff9eec124b8dd7728008e49d4a73a91339189658d6bf842`，現行 `3158e571b99e49129f4235ae49ab2190e9b792ca7cf66f1ee0b8be13a0dfe705`。此前審核與驗證只適用各自固定的舊版本。現行[隔離驗證](validator-audience-2026-12-17.log) SHA `9bd65ad8d72f3c55ed52f82cc09ddce72986989658e8aa69a69f07b72ad327fe`，exit 1，51 行；原本各內容、音畫、權利與 UI 限制仍在，未發布。

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/38ed6c396bbafb30c5233e60a6eb7681583157f34d002e1041d441489d719f60.json)原 bytes SHA-256 `38ed6c396bbafb30c5233e60a6eb7681583157f34d002e1041d441489d719f60`；來源 `docs/content/scenes-three-audiences/jp-realistic-17-reviews-received-2026-12-07/originals/tuji-jp-first-shift-realistic-v1-review.json`。側車 7 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `3158e571b99e49129f4235ae49ab2190e9b792ca7cf66f1ee0b8be13a0dfe705`，現行 SHA `a6e287604d1cfa599b70f1fd890bb7de1e896d66015e7a1276b7361e2e3420b6`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `72be4877aa5c6b2c4b9f648039604c877234ab0222ae6d3199020c42a48be9fe`，exit 1。不可發布，仍須獨立複核。


2026-12-18 問法 ID 僅為本工作稿提案，未證原有穩定 ID 或跨版本進度相容。詳見 [問法證據](phrasing-id-evidence-2026-12-18.json)；待獨立複核。

2026-12-18 依固定逐題稿 first／review／review-fast 及音軌文字與 SHA，補 21 筆 role 和音檔引用，未推定 speaker，原 ID 與原音保留；[證據](role-audio-evidence-2026-12-18.json) SHA `0fd1bac16fe46fac0194791c5ee11258bf40f7d080001bd7b446e452c1821d30`、場面 SHA `2d3e537e3ee9696e77007e8f29bbd30c9498d4dc77cc253b2652ff961979c25d`。[驗證前](validator-role-audio-before-2026-12-18.log) exit 1、[驗證後](validator-role-audio-after-2026-12-18.log) exit 1；ID 歷史相容、聲音及 App 待驗，不可發布。

2026-12-18 依固定 v4 聲線及 fast-mix-v5 字面、聲線、音床與 bytes 逐題核對，補 7 筆 p3 speed／ambience；[證據](fast-mix-evidence-2026-12-18.json) SHA `88fa0332399d7a05bfa81e38fdf085f7428acd9ef6d44fc2be83678c4652d97b`、scene SHA `fe6c2e8e03f19df2c7178fd80a3cce046b1ea875671ad0907a04922162e96c36`。隔離 validator 前後 exit 1／1，仍不可發布；未證聽審、權利、母語或 App。


回應音檔接線（主稿）：7 題以固定清冊同題逐字、聲線及 bytes SHA 綁定；前版 fe6c2e8e03f19df2c7178fd80a3cce046b1ea875671ad0907a04922162e96c36，當時版 5a39bf04d836d4393edc9b0dd7da8a06e0b4b6be71672fb546f0a6543a517971。詳見 `response-audio-link-2026-12-18-evidence.json`；前後隔離驗證仍為 exit 1/1。既有版本及其 pin 為歷史；此接線不代表聽審、權利、角色或正式發布通過。

回應接線後版本重綁：`response-audio-final-rebind-2026-12-18.json`（SHA-256 2b4be0915a958831126da2aea57a3a377b40112f34f32e3e1543bce251b04ca4）；側車 `review-sidecar.json` SHA-256 68115da3d5e916610804025f5289aa6067edfae884be2a37b76e3713fff33911。證據逐版可反向還原至先前 scene SHA；舊證據與側車原 pin 均保留為歷史，主稿與已接受 p2 副本差異詳見該證據。不擴大既有採用。

## 2026-12-21 角色與來源語速資料整合

當時工作稿 SHA `384b624ee11a1b3e3b5f6e8d116a452236cc564554facf1ab589c79a49070fdf`（歷史 `5a39bf04d836d4393edc9b0dd7da8a06e0b4b6be71672fb546f0a6543a517971`），schema 4、revision 不變；來源五題店長中 14 句有直接音檔鏈，標為 manager；locker p2 未找到匹配 v4 成品、兩題前輩角色不能猜，均保留原狀。9 段 p1/p2 補 normal／無音床，依固定製音清冊與產製程式，並非聽感或實測速度；既有 p3 不改。舊稿、側車、README 與 55 個既有音檔 SHA 固定於[證據包](reviewed-roles-metadata-integrated-2026-12-21/evidence.json)（SHA `0f19d418b70bdef4c184d86e23695def217bb3c6b5f60ed5a9069d52d6df2afe`），當時側車 SHA `98491e86671f20a91c590e9b826c225a2df1f39d839bc63780e5abadd1f8d208`。歷史題級收件不自動擴及新版角色、聲音或 UI。

固定 e2272e6 驗證器於全部舊音及未提供詞表下，前 56／後 24 項，均 exit 1；此為不可發布工作稿，角色顯示時序、題前洩答、詞條、權利與進度待驗，不表示真實動作完成。原音未播放或解碼。

已接受回應譯文的 [v6 側車](accepted-response-translations-2026-12-18/response-translation-sidecar-v6.json) SHA `9b50507881db6ea4492f6fc685b06c9398030be1d28c3d985f4a7119fd2d3742` 綁定當時稿；七題 response 逐題未變。v5 與 `response-audio-final-rebind-2026-12-18.json` 等舊來源 pin 僅屬各自歷史版，原收件範圍不擴及本次新增角色、UI、音質或權利。


### 前輩角色合入（2026-12-21）

依同版題級收件、題前及來源說話者「前輩」，observe 與 ask 六句加 `seniorColleague`；只描述虛構場景角色，不推現實職位或逐欄用戶驗收。保留店長、原問法／音檔及 locker p2 未決，答後回應及翻譯不變；詞條、音權、盲測、UI 和進度相容待驗。schema4 shelf 關、不可發布。

[證據](reviewed-senior-colleague-integrated-2026-12-21/evidence.json) SHA `bbf0af61a4b041f193dfc75dda6d89ffde09c9e8fc6a9848ebc5bfae6e36efbf`，scene SHA `d7dfffc985f57c77202bc06f07dade7310cd7c0fc11c55371c38006315bf8d91`，sidecar SHA `7c5c765304352150a8e781d7f9f73d672cbaded24bc66c5be06eff94c7a79e70`。固定 iOS a2f8c9b validator 全部音檔前／後 exit 1／1、24／18 項；舊角色／翻譯記錄及 pin 為歷史、已保留。


前輩角色版本已逐題確認七題完整回應及日文口語不變；[譯文側車 v7](accepted-response-translations-2026-12-18/response-translation-sidecar-v7.json) SHA `dd4e1db3cac8ee67564f954cf79e00ea6bd3a3c4540ce0cb22136af4a645181c` 綁現行 scene，v6 為歷史。譯文僅限答後，原採用範圍不擴至角色、UI、音質、權利或發布。
