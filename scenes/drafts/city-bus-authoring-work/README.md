# city-bus：結構化內容工作包

**不可發布、含答案、非盲測；本輪合入待獨立複審。** `scene-working.json` 現為可編輯的未完成 schema 4 工作稿；`stop-button` 已填入三語答後動作，原本 schema 3 空回應為歷史狀態。題前／答後、回應譯文、動作及受審資料原文保存在 `review-sidecar.json`，含既有圖片清冊、審稿頁原文與程式供追查，不等於可直接呈現題前。用戶題級採用不推逐語聽審、權利或 UI 採用。

六題受審資料 SHA `c7035bfd67924a59aa40bf6d6807d4094ca52fe110b9a60ef195f4454cc36e24`、12/07 原始收件 SHA `15e08a459d30d518100f6cd2f5f6c3bcae4377fe8cca14b13e1915462f651457`，逐題 ID、題版及來源版本一對一相符；固定隔離候選 SHA `bcddd6914d8cd0f0bb205be7037e1aea2395fe081e946f1baeee636895087254` 僅為欄位和聲線對照，不代表 schema 3 實作。有外層審稿選項時優先逐語比對，候選新賦 ID 只表明內容工程對應，並非歷史 ID 或使用者審過識別碼；其餘歷史 ID 依來源內部選項和正選記錄。巴士 23 音檔含六題三問法與五段回應；`stop-button` 是純動作、無口語；原先保留空回應為歷史狀態，現行已採同版三語答後動作，見文末記錄。歷史狀態：當時 driver／announcement 不在 enum，工作稿未填 speaker；現行角色合入見文末 2026-12-21 記錄。播放問法時 IC 讀卡機箭頭顯示；前後門不洩答，停車後換零錢、車廂廣播與實際操作的時序均保留側車，不把模擬動作稱已完成。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** `schemaVersion: 3`／`revision: 1` 表示新工作稿目標格式和初始版本，並不解除 blocker。題級已採用的題前作工作稿 goal，後續候選不自動採用；目的地、客群及權益沿隔離候選，須另核採用範圍。標題及摘要未核定；部分題目補入 wordIds 工作候選，其餘未填。題目 ID 不變。背景、圖片與箭頭是審稿素材，使用權、防洩答、手機、讀屏和實際動作／同步均未證。

音軌複製自既有固定隔離候選，逐 bytes 雜湊核對對應題／問法，名稱只在工作包依題 ID 調整；文字、聲線、原資料路徑及 SHA 見 `audio-evidence.json`。不播放、解碼或生成；雜湊不證音訊聽審或權利，也不擴大已採音訊的免重聽範圍。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 以臨時目錄重命名為 `city-bus.json` 並附該工作包音檔，執行既有 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[補錄前歷史結果](validator.log)未通過：缺 title／summary、六題 wordIds、18 個 driver／announcement speaker 欄位及 stop-button 無口語回應；因 speaker 欄缺失，不能以日誌未列同聲線推定該規則通過。 沒有更換音軌或放寬規則；該驗證不代表實際 UI、音訊、權利或盲測通過。

## 固定 SHA-256

- scene-working.json 歷史版 `e24fe9ea099afcca0d3e19164d81c86c3537cb7dd22778caf90c361a0a293083`
- review-sidecar.json `cb98d1d44857d4daac0897bb12c7744001a59641a1c69447806b5f007980cada`
- audio-evidence.json `0597f8a2f69ed4b4dc068dc2768060f4cda79feab8522eecf6e78764daea6dbd`
- validator.log（歷史） `745fb4823b3ff9be60b404764f1d5e3fbdc899694f749118d24a44c7fcefc1fc`

### 圖鑑詞條工作候選（待獨立複核）

本次於 2 題補入既有日本方向詞條；逐筆來源、原句和限制見[批次證據](../jp-wordids-batch-2026-12-17/evidence.json)。本次前 scene SHA `e24fe9ea099afcca0d3e19164d81c86c3537cb7dd22778caf90c361a0a293083`，前版 `b22c774f57f724708650c061e18e3f56adc8d480b3566a3c479b5cd081a054d2`。既有日誌與舊審查僅適用歷史版本。以現行工作稿隔離重跑的[驗證日誌](validator-wordids-2026-12-17.log) SHA `03752e7fde2ec4b4f1451d913bc601f81a71abf7775a7fabdb942cd1f004cd19`，exit 1，25 行，仍未通過。

詞義對應不等於用戶採用詞條，也不保證答前可見安全；僅作答後候選，工作包無法保證實際呈現時序，畫面、權利、母語、UI 和防洩答仍待驗。其他題未強配；本包不可發布。

### 原需求客群加標補齊（待獨立複核）

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 依原需求第 166 行補入加標 `student, working-holiday`；主要客群及免費／永久會員權益未變。[逐場證據](../audience-entitlement-2026-12-17/evidence.json) SHA `ef390832f1540d19ef01846aeabd65d4b51dcdf07c3b0812f1d35587d65bafe5`；工作稿前版 SHA `b22c774f57f724708650c061e18e3f56adc8d480b3566a3c479b5cd081a054d2`，現行 `a281b26623a39476500d5cb0c049db17cf0dd259af77bc235ef99e06a587d936`。此前審核與驗證只適用各自固定的舊版本。現行[隔離驗證](validator-audience-2026-12-17.log) SHA `03752e7fde2ec4b4f1451d913bc601f81a71abf7775a7fabdb942cd1f004cd19`，exit 1，25 行；原本各內容、音畫、權利與 UI 限制仍在，未發布。

### 題級原始收件（待獨立複核）

[原始匯出](accepted-question-review-original.json)以原 bytes 保存，SHA-256 `15e08a459d30d518100f6cd2f5f6c3bcae4377fe8cca14b13e1915462f651457`；原來源 `docs/content/scenes-three-audiences/jp-realistic-17-reviews-received-2026-12-07/originals/tuji-jp-city-bus-realistic-v1-review.json`。六筆均為對應題目、source version 與題版的「可採用」，意見空白；含匯出及決定時間。此題級決定不延伸為圖片、聲音、實際 App 或權利通過。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `a281b26623a39476500d5cb0c049db17cf0dd259af77bc235ef99e06a587d936`，現行 SHA `d3c19fa4d5f6615a73914753c3d2c4989dc527f557b9cc5cd6314c726a8e656f`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `c99df45036d451112cadda8d14458fa72ee9d53396905cbaf6b1b938206ce50e`，exit 1。不可發布，仍須獨立複核。

2026-12-18 補充逐語標題／摘要線索：見[側車](review-sidecar.json)；僅記唯一正選主題的靜態建議，盲測與實際時序待驗。前側車 SHA `cb98d1d44857d4daac0897bb12c7744001a59641a1c69447806b5f007980cada`、本版 SHA `baf68afe59365c8041dd95909deb22db2dfe4df661c50db9d28110d0d5e3cde8`（此為前版，見下方修正）；待獨立審查。既有必要安全與加價顯示不變。

獨審修正：city-bus.stop-button 改列可能主題線索，不能證明唯一揭答；保守題前限制及盲測待驗，並非 App 時序決定。側車前版 SHA `baf68afe59365c8041dd95909deb22db2dfe4df661c50db9d28110d0d5e3cde8`、現行 SHA `ca0900a278311fcd8cc7f4ed6c0c676f7e17c80383f58b6bb671cd4241c171d7`，待原審複核。


### stop-button 答後動作（2026-12-21）

依同版題級收件及答後個案，將空口語回應改為三語動作「按下車按鈕。／按下车按钮。／Press the stop-request button.」，示範動作不代表實際操作；不擴大收件至 UI、圖片或音訊權利。題前不得洩答，顯示時序與盲測待驗；原問法、選項及音檔保留，schema4 草稿不可發布。

[證據](reviewed-stop-action-2026-12-21/evidence.json) SHA `f3039342d5edfb73646a3419ee650d5d22bb7a0b487e7b07881f77d3b2f13352`，scene SHA `45053dfdfc5682a21e59d6412c76268a5a2e427cd81e19cef6d1e993ca95c866`，sidecar SHA `c7a6f395f26b277414cefa15b164d52788c20301a6564330c89ef77122bc4db0`。完整既有音檔驗證前後 exit 1，分別 23／22 項；先前版本與驗證紀錄為歷史。


### 司機與車內廣播角色合入（2026-12-21）

同版固定資料及題級收件逐句核對，12 句司機為 `driver`、6 句車內廣播為 `announcement`；保留 stop-button 答後動作、題目、問法及全部原音。題級收件不等於逐欄角色／音權／App 驗收，圖像與題前後防洩答、盲測及 UI 仍待驗。過去「現行 enum 尚無角色」的敘述為歷史；schema4 shelf 仍關、不可發布。

[證據](reviewed-driver-announcement-integrated-2026-12-21/evidence.json) SHA `386ed1b4b5fb2401c6a5fd9b2735f95d71eecd034784168e10b52db0475bf091`，scene SHA `91ce256a9fd974524924431caafee160f007b29be706711341d20e1c2eb67c89`，sidecar SHA `555f3149d22067f7bbe0467dbf0c492a7f742bb4ab6b9f94a679a706032dc751`；使用 iOS `07424b1` 固定驗證器與所有既有音檔，前／後分別 exit 1／1、22／4 項；歷史日誌保留。


### 三題題前情境合入（2026-12-21，歷史版本）

依同版題級收件，front-door、stop-button、change-when-stopped 原有繁簡英情境逐字填入 schema4 `beforeQuestion`，保留原 goal 與全題文字；此為題前情境，未填入正答，仍須盲測及實際 UI 時序驗證。其他三題未冒然搬入；既有司機／廣播角色、答後動作及全部音檔保留。當時四題尚未填入 wordIds；未證可用精確詞及答前安全，圖片權利及設備驗證仍未完成；schema4 shelf 關，不可發布。

[證據](reviewed-before-context-integrated-2026-12-21/evidence.json) SHA `870cec5230ab37c91dd07c8b9690eeb27f312dffe701e59977b2b0f47dd47522`，scene SHA `43a6be63e1a8b3584840c9e858d98459035f15cdef4b648b03db0a5c37e041ef`，sidecar SHA `2ff8583f1152e4ab66fb21b76f96e219901ea2282a97759789806c2df5985af2`。固定 a2f8c9b validator 全音檔前／後 exit 1／1、4／4 項；既有角色合入版本與驗證日誌為歷史。


## 2026-12-21 下一站答後詞條候選

依完整日本方向公開快照（1,450／1,450）及同題三問法，`city-bus.next-stop` 加入既有詞條 `bus-stop`（バス停／公車站），以 schema 4 `wordReveal: afterResolution` 限答對揭示後使用。第二問法明示停留所；第一、三問法依公車報站情境指下一停留所。詞條不是具體站名，不代表已到站或已下車。原題、三問法、正選、題前設定、角色、原音及 revision 均保留；本場無 stage／route。原題級收件不等於使用者已審核新詞條或顯示時序。

[來源與可逆證據](reviewed-next-stop-after-resolution-2026-12-21/evidence.json) SHA `ceb1f767218ae56e022ed6cb3a9065b90fae7f350615957abdbb80e7abb4ec68`；前 scene `43a6be63e1a8b3584840c9e858d98459035f15cdef4b648b03db0a5c37e041ef`、新 scene `4e701b506c8e6dbc0fd8d19a39b6f3170bf9a7a20e0f60fcf3390ebc3ada738e`，前側車 `2ff8583f1152e4ab66fb21b76f96e219901ea2282a97759789806c2df5985af2`、新側車 `60396e00a1799f4ca5aa907eed11188ccc9436634a0720b6b35326002aa9492d`。前段「scene SHA」與側車均為各自歷史版本；其驗證器只驗封存版，不驗新稿。固定 806df39 validator 與全部 23 個原音 bytes，前後 exit 1，4／3 項，仍未通過。

詞圖 URL 未固定 bytes，尚未目視核對，圖像、權利、詞卡適切性及盲測仍待審；App 的 afterResolution 尚未合併及端到端驗證，讀屏與回顧其他入口均待核。shelf 未開，不可發布。未播放或解碼音訊。

## 2026-12-22 整理券題前情境

依 `city-bus.numbered-ticket` 同版題級收件，將既有繁簡英文情境逐字填入 `beforeQuestion`：此例為非起站上車、下車時付現金且不使用 IC 卡。三個受審選項均指現金乘客，前提沒有寫出整理券、路線圖或時刻表，不能單靠前提選出正答；題前呈現與盲測仍待驗。三種問法、選項、答後、角色和音均不變；該情境只限定這個示意，不推定所有路線規則。

現行 scene SHA `221d4efc9f546624968986e1e55891ffdbcc1b138924c9c5c6c6bcce0d839f67`、sidecar SHA `87e3fab1d9c14f7d60c20b12560c191dbded94ac9fe71e0bb2ed9cc09cf870b8`；[可逆來源與固定驗證](reviewed-numbered-ticket-before-question-2026-12-22/evidence.json) SHA `cb1dd6e465d79ee76f7ecbc28f449c783bb1bee1bd7a2eafb18ab56af398e4f5`。前後以相同 23 個現有音檔及固定 validator 檢查均 exit 1／3 項，仍不可發布。上一節 scene、sidecar 與測試均為歷史；其驗證器遇現稿不同會明示改驗固定歷史副本。

兩端現有程式先顯示題前情境，確認後才進問句與選項；iOS 確認後不持續顯示，Android 確認後仍顯示。這增加確認步驟，尚未以此版本驗證實機、無障礙或實際產品體驗；原題級採用不等同這些驗收。schema4 shelf 仍關，原音未播放或解碼。
