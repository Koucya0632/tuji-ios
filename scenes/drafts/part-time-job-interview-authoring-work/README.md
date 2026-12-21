# part-time-job-interview：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成的可編輯 schema 3 工作稿；答前／答後、回應譯文、動作、畫面及完整受審資料保存在 `review-sidecar.json`，不得把側車當成題前內容。題級採用不推逐語聽審、正式 UI 或素材權利。

受審資料 SHA `c261004888ca8d26e5dba85ceab2116595dd28838b39f7bf80de469462a22d46`、12/07 原始收件 SHA `ca00ceb1bb0a2c02b8f79c4177b1b07d2fb70c56332cc71e39061cfacf5a2ead`、隔離 staging SHA `b9a791dd33c5e58c9ab33163c8f2f5bb2188278fef9f5a07be3ca6a250abf9b4`；6 題逐題核對題 ID、題版及來源。實景外層三語選項優先，歷史正選與來源證據範圍見側車及工作稿；權益沿隔離候選，仍待正式核定。residence 示在留卡時點 A/B/C 原始選擇未核到，既有來源對是否有後續裁決有衝突；工作稿只保留歷史題版、不可假定選擇或當發布定案。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 工作稿中的待決題欄位是具標示的歷史內容，不能作產品定案；相關決議、衝突及完整後續紀錄見側車內逐題整理稿。`schemaVersion: 3`／`revision: 1` 只是目標格式與新場初始版本。未填待核 title、summary、wordIds；無足夠證據的問法 ID／role／speaker／speed／ambience／voice 不猜，已知文字、選項與答後保留。無口語回應的題目保留空回應；原題 ID 不變。題前不得提前展示答後個案，角色、動作、畫面、制度與 UI 時序仍須核定。

`audio-evidence.json` 固定 24 筆音軌文字、來源、可得聲線與 SHA，複製的工作包音檔以 bytes 核對，無播放、解碼或合成。未證聲線記 null，不以雜湊冒稱已聽審、授權或擴大免重聽。個別音檔若不在 staging，以實際來源路徑及同 SHA 原始檔核對；不改舊素材。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 在臨時目錄以 `part-time-job-interview.json` 和工作包音檔執行既有 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`，[完整日誌](validator.log)有 44 行問題，驗證未通過；缺 title／summary／wordIds，以及部分問法 ID、角色／說話者／速度／音床／聲線或純動作回應等，逐項以日誌為準。不填假值、不改 guard；未驗 UI、音訊聽審／格式、素材權利、母語及盲測。

## 固定 SHA-256

- scene-working.json 歷史版 `4198691c8cc5a837da390569a1046885797445f1e66f91787b67bde4598f59dd`
- review-sidecar.json `fd28b9c116d8bf9d411e7660c9ea83c126b41f3e59cb89aef5c6874f73fe89be`
- audio-evidence.json `a9ae6bb3c8eafd65d14e89ef2a332d2bb0ab4cf01033ba9bc8c170a4972d1385`
- validator.log `cf393033954992d0c7c3d69686d4206ad990c7f408f01a473c89580bdb15668c`

## 同版清冊聲線補齊（待獨審）

本次依逐題同版收件、文字、選用音檔 SHA 與固定製音清冊，補入 15 筆清冊記載聲線；逐筆來源及限制見[批次來源紀錄](../voice-manifest-batch-2026-12-17/README.md)。補欄前本場工作稿 SHA `89ad9d450918f24e373b74e5e89fc20b14ec96361a86700146bcff619efa1692` 為歷史版，先前獨審不自動涵蓋本次更動。重新隔離驗證仍有 44 行問題；輸出與補欄前相同不代表已通過。這一場已知 10 筆複習問法與首問法清冊聲線相同；若角色映射為 clerk／staff，現行規則要求不同聲線，正式角色、後續處理及實際聲音仍待核；未列入日誌者不能稱為已檢出。既有音訊證據檔是補欄前快照，新增證據以批次紀錄為準。未改音檔或題目 ID，未播放／解碼。

### 既有清冊聲線補錄（待獨立複核）

此前四筆缺口以同題逐字、同版題級收件、選用音檔 bytes SHA 與製音清冊核對後，補入 3 筆清冊所記聲線；[逐筆證據](../voice-unmatched-last4-2026-12-17/evidence.json) SHA `bdd216710b60a96eed7d2aee9519e45cc431bd997b484241cd126c2e1b4b6cd2`。修改前場面 SHA `4198691c8cc5a837da390569a1046885797445f1e66f91787b67bde4598f59dd`，前版 `1d1c97c7df00f497f07fd118f8d10ff888206f2e8a7bef9ea7bf487d6069f6bf`。先前各驗證與審查為各自固定的歷史版本；現行[隔離日誌](validator-voice-unmatched-2026-12-17.log) SHA `cf393033954992d0c7c3d69686d4206ad990c7f408f01a473c89580bdb15668c`，exit 1、44 行，仍未通過。

相同首問／複習聲線的已知紀錄逐筆列於證據（本場 12 筆，須依正式角色判定規則適用）；日誌未列不代表已通過。來源清冊候選狀態、音訊聽審及權利未因此變更。海灘及其他待決不受此更動；不可發布。

### 原需求客群加標補齊（待獨立複核）

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 依原需求第 148 行補入加標 `student`；主要客群及免費／永久會員權益未變。[逐場證據](../audience-entitlement-2026-12-17/evidence.json) SHA `ef390832f1540d19ef01846aeabd65d4b51dcdf07c3b0812f1d35587d65bafe5`；工作稿前版 SHA `1d1c97c7df00f497f07fd118f8d10ff888206f2e8a7bef9ea7bf487d6069f6bf`，現行 `9c68c64e0c9804a4b3bd1c6f50d11536a10d76dd72aef715a39ac6e561f63bb2`。此前審核與驗證只適用各自固定的舊版本。現行[隔離驗證](validator-audience-2026-12-17.log) SHA `cf393033954992d0c7c3d69686d4206ad990c7f408f01a473c89580bdb15668c`，exit 1，44 行；原本各內容、音畫、權利與 UI 限制仍在，未發布。

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/ca00ceb1bb0a2c02b8f79c4177b1b07d2fb70c56332cc71e39061cfacf5a2ead.json)原 bytes SHA-256 `ca00ceb1bb0a2c02b8f79c4177b1b07d2fb70c56332cc71e39061cfacf5a2ead`；來源 `docs/content/scenes-three-audiences/jp-realistic-17-reviews-received-2026-12-07/originals/tuji-jp-part-time-interview-realistic-v2-review.json`。側車 6 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `9c68c64e0c9804a4b3bd1c6f50d11536a10d76dd72aef715a39ac6e561f63bb2`，現行 SHA `5b79d70ed83003b155461e7556fd0ac1a136c2658f306207b911275907d693d3`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `4c3acc7c2b63f0d128079bb00354a88e1df9f9875d9f53e58991d22bfe08e8d2`，exit 1。不可發布，仍須獨立複核。

英文標題／摘要線索：側車補記直接對應唯一正選主題的英文詞語、正誤選項及保守題前顯示建議；詞語未必給完整答案，盲測與 App 時序待審。側車前版 SHA `fd28b9c116d8bf9d411e7660c9ea83c126b41f3e59cb89aef5c6874f73fe89be`，現行 SHA `602d85cd5cec1bc2305d89e3e7a0bafd097f1eedf510f6e0371507f163c5525a`；待獨立複核。

2026-12-18：使用者指示先依建議方向推進，residence 依來源建議先評估 B，逐字示意及待重製事項見[逐題工作稿](../part-time-job-interview-normalized-working.md) SHA `e34f3f668bcba4f7af3bf8486a7fe2a55bd47e246c1d5d60e24a2fcb99b75db0`；[側車](review-sidecar.json) SHA `ab92f639503605a04e1af8c5e103a6aa937942b528fe86c4eeaacd62f61d2390`。這是製作方向，不代表用戶已審新聲音、專業／母語或 App 已驗；原題及原音保留。

2026-12-18 B 方向補成[完整新題候選](../jp-interview-oral-residence-question-candidate-2026-12-18.md)，SHA `418cc8f06e1eeb4439e25f2e817fd2d0fb8e4ba77db7a9bf25d880d626f6f85f`；僅隔離草稿，原題及原音不改，新 ID、音訊、使用者／母語／專業及防洩答均待審。

2026-12-18 補充逐語標題／摘要線索：見[側車](review-sidecar.json)；僅記唯一正選主題的靜態建議，盲測與實際時序待驗。前側車 SHA `ab92f639503605a04e1af8c5e103a6aa937942b528fe86c4eeaacd62f61d2390`、本版 SHA `d527bbfc7fb42d6d8077a29a69d8b542d7c4063883b9713016d8ff163962c465`；待獨立審查。既有必要安全與加價顯示不變。

2026-12-18 使用者授權依建議先處理口頭確認新題；[結構化隔離工作稿](residence-oral-working-2026-12-18.json) SHA `ea7a23871095463ded0a44a48f7fdff1b62654a22ce3a184ec4d4253072f33d6`，依固定候選逐字編入，不覆蓋歷史題或音。新版[側車](review-sidecar.json) SHA `e4f1a8d651685e1dc9861969a4114ea26a449f0632eeb3df54dd7a85f7366c16`（前版 `d527bbfc7fb42d6d8077a29a69d8b542d7c4063883b9713016d8ff163962c465`）；新 ID、語音、母語／專業、防洩答與正式 schema／App 待核，不代表逐字聽審或發布。待獨立審查。


2026-12-18 問法 ID 僅為本工作稿提案，未證原有穩定 ID 或跨版本進度相容。面試 residence 為舊示卡題，不可當作口頭確認新題，舊題採用不轉移至新題。詳見 [問法證據](phrasing-id-evidence-2026-12-18.json)；待獨立複核。

2026-12-18 依固定逐題稿 first／review／review-fast 及音軌文字與 SHA，補 15 筆 role（不含 residence 舊題） 和音檔引用，未推定 speaker，原 ID 與原音保留；[證據](role-audio-evidence-2026-12-18.json) SHA `dd918926b9765f55408314ae75a35e84b51b4133c78068a65ffe16d9dbd3f7f2`、場面 SHA `b02cf3d1c61b655db973bffcafddff6e1b0e58d2ed53eb1cb41d76b61919f8f0`。[驗證前](validator-role-audio-before-2026-12-18.log) exit 1、[驗證後](validator-role-audio-after-2026-12-18.log) exit 1；ID 歷史相容、聲音及 App 待驗，不可發布。

2026-12-18 依固定 v4 聲線及 fast-mix-v5 字面、聲線、音床與 bytes 逐題核對，補 5 筆 p3 speed／ambience；[證據](fast-mix-evidence-2026-12-18.json) SHA `1053bff5c9ab990bc83bc0775bf9df221bb49ba9a465d6252c7f33cecd2fd4ae`、scene SHA `ee49f89503204ab923434b8ff491db9d2e19c0f46190a3c303af8796e2317829`。隔離 validator 前後 exit 1／1，仍不可發布；未證聽審、權利、母語或 App。


回應音檔接線（主稿）：5 題以固定清冊同題逐字、聲線及 bytes SHA 綁定；前版 ee49f89503204ab923434b8ff491db9d2e19c0f46190a3c303af8796e2317829，現版 ce57f47b72354ff5381d153ae7300af935a4602d930dfe4e0993f67731a52964。詳見 `response-audio-link-2026-12-18-evidence.json`；前後隔離驗證仍為 exit 1/1。既有版本及其 pin 為歷史；此接線不代表聽審、權利、角色或正式發布通過。

回應接線後版本重綁：`response-audio-final-rebind-2026-12-18.json`（SHA-256 f630660a6d3468358c662ed5062539e20321d912ff712ad75fa5f726bc536009）；側車 `review-sidecar.json` SHA-256 b891aa022d4662819b97cc4dd56d8013063da178362e24ac3acdd097dfac4f47。證據逐版可反向還原至先前 scene SHA；舊證據與側車原 pin 均保留為歷史，主稿與已接受 p2 副本差異詳見該證據。不擴大既有採用。

### 12/20 口頭確認完整場面隔離候選（歷史版本）

當時的 [舊工作稿備份](oral-integrated-2026-12-21/scene-before.json) SHA `ce57f47b72354ff5381d153ae7300af935a4602d930dfe4e0993f67731a52964` 保留舊示卡題 `part-time-job-interview.residence`；現行工作稿已改為下述口頭確認題。使用者授權按建議處理的是不同的口頭確認新題，不將舊題審稿、音檔或進度轉用。完整[隔離場面候選](residence-oral-scene-isolated-2026-12-20/scene-candidate.json) SHA `c16b33a67ec10557fdab7abaa1205809b220155c9311adcf5953cfe2290e358a`；[版本及還原證據](residence-oral-scene-isolated-2026-12-20/evidence.json) SHA `2f4245e39a09493a2da8ca214570a8c6c5600b470bf323e25b27337b179769d6`；[官方來源限定補核](residence-oral-scene-isolated-2026-12-20/official-scope-supplement-2026-12-20.md) SHA `d624397d5058d5e97131529422fe61fd55f55e990831466d85c8ad5b66e13a9f`。該候選尚不可發布：新題/選項 ID、歷史進度、日語母語及專業、四段新聲音與混音、權利、題前防洩答與實際顯示時序和 App 仍待核；入管資料本次僅搜尋摘錄，不能冒稱直接讀到正文。既有側車與舊 pin 保留歷史，不因本入口轉移任何採用範圍。

## 2026-12-21 口頭確認與五題整合至工作稿

現行 [scene-working.json](scene-working.json) SHA `eda167fcfc187ec58cc7148b12f797179a99c219c96a540b913b1528a9013535`；之前 `ce57f47b72354ff5381d153ae7300af935a4602d930dfe4e0993f67731a52964` 與本頁更早 pin 均為歷史。已將使用者授權之新口頭確認題、指定三段已通過乾聲、其餘五題已獨審的說話者與正常乾聲欄位、五題同版三語題前合入；舊示卡題與所有舊音保存在 [scene-before.json](oral-integrated-2026-12-21/scene-before.json) 與原 audio，未覆寫。schema 4 只用於此隔離工作稿；新題、問法／選項 ID 與舊進度相容未核，正式 index、App 與 shelf 均未改。

[可逆差異及來源](oral-integrated-2026-12-21/evidence.json) SHA `249506e0587f2f1973836496b515f11d1963217f0f487d9338557ae47ae6c745`；現行側車 SHA `2314fb6f34191c6a117f421a3d91cb756c4d147a45cc81513e737688874bcf8d`。歷史聲音證據與側車中的舊版 SHA 指向原版本，不能誤認為現行 pin。對原 scene 倒轉口頭題替換、五題新增的題前／speaker／正常乾聲欄及 schema 版本後，與原工作稿完全相同；44 個原有音檔 bytes 保留，另複製三段固定 SHA 的已審乾聲。口頭題 p3 只有乾聲通過，**尚未混音，未接入本稿音軌**。

同一固定驗證器與全部現有音檔在隔離目錄實跑，[前](oral-integrated-2026-12-21/validator-before.log)／[後](oral-integrated-2026-12-21/validator-after.log)皆 exit 1（分別 62／11 條問題），未提供詞表；後版仍缺六題詞條與口頭 p3 混音／音軌。五道既有題首練與 p2 同 Aoede，不同複習聲線尚待完成，即使驗證器未因 manager 角色輸出該問題也不能認為通過。使用者乾聲通過僅限指定原文與 bytes，不代表音床、權利、ID、UI／時序或整體發布已驗。使用者表示母語審查通過；不將其擴大到以上其他項目。

[回應譯文重新綁定](oral-integrated-2026-12-21/response-translations.json) SHA `7d5f50a7b696a42117963bde4aa9760118b4aaf5d46dd6c67f57fd681d682d3d`：五題沿用原先已接受、同文回應的譯文；舊示卡題譯文只保留歷史，新口頭題的譯文來自另行授權之口頭候選，不承接舊題決定。譯文仍為側車，不宣稱 App 已呈現。

[整合驗證器](oral-integrated-2026-12-21/verify.py) 若主稿 SHA 已非本次整合版，會明示只驗保存的歷史 `scene-after.json`，不得將該結果解讀為現行主稿已驗。
