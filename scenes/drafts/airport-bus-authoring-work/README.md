# 機場巴士：結構化內容工作包

**不可發布、不可載入正式 App；含答案，非盲測。待獨立審查。** `scene-working.json` 是未完成的可編輯欄位集合，不宣稱是有效 schema 3 場面。原題前／答後、內部背景、回應譯文、動作及受審資料原文保存在 `review-sidecar.json`；來源的 `原題資料` 為歷史材料，不能取代其外層已受審選項。`candidate_reviewed_context` 是後續候選，特別是第五題新英文尚未採用。工作包不在正式 index。

## 來源與映射

- 受審 v3 `jp-airport-bus-realistic-v3-2026-12-04/data.json` SHA `5c3ae39033b66ff546c41163c592d8bb8e71d5e073ad7efad1d47941bde0be13`；2026-12-07 原始收件 SHA `b3238df6cc7958a72d5bd425f2f2ce6001da5725ebf409c7e15614ca2443b013`。每題 receipt 的題目及來源版本與資料相同；逐題收件及三語上下文見 sidecar。
- 文字、正選及聲線參考已獨審隔離候選 `native-airport-bus-v5-candidate-v2-2026-12-10/DO-NOT-SHIP-candidate/DO-NOT-SHIP-airport-bus.json` SHA `55be47a29d117d2c526b221d5918d8a2bf530a11c419dbad6e37cc3bf9253f76`，不是 schema 3 接線或較新候選獲用戶採用。逐語三語選項均比對 v3 的外層 `review_text.選項`。前五題的選項 ID 對應同版內層文字及內部正選；第六題三個 `experiment-…` 是隔離候選的新賦識別，不是受審歷史 ID，正選文字仍需以內容證據獨立複核。題目 ID 沒改。
- 第六題原整理稿誤用了舊內層兩個干擾選項；現已改為 v3 實際受審外層選項，舊版只列歷史。修正後工作稿待重新獨審，舊審查不自動涵蓋新版本。
- `audio-evidence.json` 按每題三問法及回應保留文字、候選聲線、原資料相對路徑、原候選檔名、工作檔名與 SHA。24 檔逐 bytes 核對後複製至工作包；僅改工作包中的檔名以符合 schema 命名，內容不變，未播放／解碼。雜湊或複製均不證聽審或音訊權利。
- 背景、指示牌、行李箱、箭頭與 12/07 收件的映射、使用權與 p3 時序見[視覺來源交接](../airport-bus-visual-provenance-2026-12-17.md)。副檔中的資料與原審稿一致，不能直接當題前畫面。

## 刻意保留的缺口

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 此新場面不在目前或 origin/main 的正式索引，依現行格式及首次版本慣例填入 `schemaVersion: 3`、`revision: 1`；這只是隔離內容的目標格式與初始版本，不代表已完整實作或可發布。候選的 title／summary 和權益資料須確認實際來源及採用範圍，未證的 title／summary 未寫入；destination／audience／access 是隔離候選資料，並非正式採用證據。每題 `wordIds` 未填，條件候選見[圖鑑交接](../airport-bus-atlas-handoff-2026-12-17.md)，不以空列推定允許空圖鑑。沒有將側車的答後個案及回應翻譯塞入不支援的欄位；亦未用未採用的第五題新版英文替換已審文本。

現行格式／正式 UI 對答前、答後、角色和行李 p3 指向的完整呈現及時序未獲驗證；新圖片使用權、裁切、設備、無障礙、真人盲測與母語／內容審核仍待核。既有聲音音軌涉及使用者已確認範圍，不能以本工作另要求重聽。

## 純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 在 `/tmp` 隔離目錄把 `scene-working.json` 命名為 `airport-bus.json` 並複製本工作包 audio 後，執行現有 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[結果](validator.log)如實失敗：缺 title、summary、六題 wordIds，以及十二個 review 問法與 first 使用相同候選聲線。沒有自行替換已固定音軌或放寬驗證，聲線需內容與工程另行處理，逐項查找結果見[聲線來源差額](review-voice-trace.md)； [新聲音隔離候選](review-voice-candidates-2026-12-17/README.md)仍待審音及 p3 音床；validator 未證明內容、權利、UI、格式解碼或盲測。此驗證無音訊播放或解碼。

## 固定 SHA-256

- scene-working.json `1e145716e672b1c4d9a41db8148a2c15858f74e0a0f371ec039c33eecf0f4699`
- review-sidecar.json `ce35897297776f388031a647d5e46ff336c15729773b5f4383fb98a330553302`
- audio-evidence.json `c81ad0dd1881138a15102e200ee1d84ea6942b3329892cf9039d833fa3d8fab5`
- validator.log `115aa47c0badf3a6388666cc197edf03f011232bece8c9d402f54df0e47bbbb6`

### 票券虛構資料要求（待獨立複核）

側車補記原需求第 51 行制度類段落的虛構資料原則，並保守套用於本旅遊場面票券；原文沒有直接把本場歸為制度類。本場票券或相關道具若使用，須依此確認；現有素材逐一內容及權利仍待核，不宣稱已符合。未改原題或圖片。側車前版 SHA `ce35897297776f388031a647d5e46ff336c15729773b5f4383fb98a330553302`，前版 `8194b20a691b6142ca21f92dfc0506e71973ce8e16b35c8bca5a68c655425bba`；釐清後現行 `345de33a760f3fc01cc01c84815d55d8b2dbf479e67c6a434aa7f81dfd217ec9`；既有審查僅適用各自固定舊版。

### 題級原始收件（待獨立複核）

[原始匯出](accepted-question-review-original.json)以原 bytes 保存，SHA-256 `b3238df6cc7958a72d5bd425f2f2ce6001da5725ebf409c7e15614ca2443b013`；原來源 `docs/content/scenes-three-audiences/jp-realistic-17-reviews-received-2026-12-07/originals/tuji-jp-airport-bus-realistic-v3-review.json`。六筆均為對應題目、source version 與題版的「可採用」，意見空白；含匯出及決定時間。此題級決定不延伸為圖片、聲音、實際 App 或權利通過。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `1e145716e672b1c4d9a41db8148a2c15858f74e0a0f371ec039c33eecf0f4699`，現行 SHA `974dc67de51324576b624dea922f65c016b543ace943e1b1a282d2b73ddacfaf`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `db9c4be3b0e3524705e350686809a1b076646d74e6cd64fea79a23d97d191611`，exit 1。不可發布，仍須獨立複核。

英文標題／摘要線索：側車補記直接對應唯一正選主題的英文詞語、正誤選項及保守題前顯示建議；詞語未必給完整答案，盲測與 App 時序待審。側車前版 SHA `345de33a760f3fc01cc01c84815d55d8b2dbf479e67c6a434aa7f81dfd217ec9`，現行 SHA `84bbbb173d47797b18aedb1e939d9f81102256cebabed06a59a558b99069fe2d`；待獨立複核。

2026-12-18 題前摘要語義線索見[側車](review-sidecar.json)，僅為保守內容建議，盲測與實際時序待驗；前側車 SHA `84bbbb173d47797b18aedb1e939d9f81102256cebabed06a59a558b99069fe2d`、本版 SHA `bd071ba24f9feb9e267f308fbc63fb53fd01272049d19513e5077adbac3ed9b3`。


## 2026-12-18 已接受 Kore p2 合流候選

現行場面 SHA `ff1aca7d1be8aba66043db75175d5b241cc07815eb5483e1843e510ac38f332d`，p2 合流前 `974dc67de51324576b624dea922f65c016b543ace943e1b1a282d2b73ddacfaf` 為歷史；[逐筆來源](kore-p2-main-merge-evidence-2026-12-18.json) 與[前版重綁](kore-p2-main-prior-rebinding-2026-12-18.json)保留使用者指定乾聲及原 Aoede bytes。僅變更指定 p2 voice/audio，未變 p3、內容與詞條。新檔名為保留原音的隔離候選，與現行 validator 指定固定檔名不符；尚不可作 App 資源，格式、權利及實機待處理，待獨立複核。


### 已接受 Kore 問法 ID 提案

前述合流 SHA `ff1aca7d1be8aba66043db75175d5b241cc07815eb5483e1843e510ac38f332d` 為歷史；現行 SHA `6b32b233db02b793320ddd00d7e7b761edb06e4cc2a563e75c112c14cb16be1f`。為符合現行 validator 音檔須與問法 ID 同名，採獨立 `.p2.accepted-kore` 問法 ID 並保留原 Aoede 檔，使用者接受的 Kore bytes 未變。[反向重綁](kore-p2-id-prior-rebinding-2026-12-18.json)僅修改提案 ID。舊隔離副本為歷史，不可覆蓋現行稿；usedPhrasingIds 與舊進度相容尚待工程處理，不能宣稱向後相容。其他格式及 App、權利、時序仍待驗。
