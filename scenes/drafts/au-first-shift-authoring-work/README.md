# au-first-shift：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** 下兩段為初始版本歷史記錄，非現況；當時 `scene-working.json` 為未完成的 schema 3 稿；題前／答後、日文字幕、受審版本、回應譯文、畫面及動作留在 `review-sidecar.json`，不能把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `622dbef30421f5170e2ff2189f2f5f932da0b239608a30da35c8abf189b97f89`、原始收件／範圍 `7d23e105a3981d30d023da0b739c6fda6902a75b1381ba49764a612ccc3da1f3`、隔離候選 SHA `133b533f27671881d9b18e8be22f8a2ed8fcfbcf753c44609069ce46e0fd4c9b`。本包 6 題依同版來源核對繁簡選項、正選、問法及音軌；原始文字誤植「咖啡吧台採校準整合 v2」，與本場無關，不作本場證據。日文字幕採用不擴大為日文選項、介面或視覺；候選日文選項保留側車，未填入工作稿。clock-in 為虛構 app 模擬，無口語回應，不得假稱真打卡；主管／同事角色保留側車。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅目標格式及初版。客群及權益沿隔離候選、仍須正式核定；title、summary 尚未填；兩題已有 wordIds 工作候選，其餘未填。`tuji-track-sha256` 是內部綁定，不當正式問法 ID；現行 enum 不支持的角色不偷換，保留側車。舊例與待決文字不得作發布定案；題前不得提前展示答後個案。

`audio-evidence.json` 固定 23 筆音訊文字、來源、聲線與 SHA；工作檔只核 bytes 並複製，不播放、解碼或生成，不以雜湊冒稱已聽審、授權或擴大免重聽。純動作不造口語。圖片、角色、制度、安全、字幕與動作時序仍需另核。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 臨時目錄執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[補錄前歷史日誌](validator.log)有 28 行問題、驗證未通過，涉及 title、summary、wordIds、問法正式 ID、角色或無口語回應；逐項以日誌為準。前置欄位缺失可能使後續檢查未觸發，不代表後續已通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json 歷史版 `a7fb795130b703a5c53dd92083d59d474c821293f3c7ac9b00c0f60064f9a5cd`
- review-sidecar.json `3702ca66ad3aeb9583656f9788b4514aeaa56fe56a4bff76f9fa74b0c54c727b`
- audio-evidence.json `7e5867c935748ecdacc322626b1a849ab58517872525336799d90e6e7d06deb4`
- validator.log（歷史） `f19b2ba001d5bb952fdcb6318ba22caec315ea77facdd138187c48bce7d77ad7`

### 圖鑑詞條工作候選（待獨立複核）

本次於 1 題補入既有 zh-en 英文詞頭工作候選；逐筆來源、原句和限制見[批次證據](../au-wordids-batch-2026-12-17/evidence.json)，SHA-256 `910a0cca6da7bc87ffd5dca93340a777eb3509a684a5295aa4828579e987b0b1`。詞義相符不證澳洲變體、口音或素材已核。本次前 scene SHA `a7fb795130b703a5c53dd92083d59d474c821293f3c7ac9b00c0f60064f9a5cd`，現行 `407e31070593875f1562daf64f40624bcfa3a908d2ae440e1aecfbe77e2b8913`。既有日誌與舊審查僅適用歷史版本。以現行工作稿隔離重跑的[驗證日誌](validator-wordids-2026-12-17.log) SHA `4e83bfd9a3e1573c3a6b6a16e075d02303a9d214f431535ef1d7ee864d6e4cbd`，exit 1，27 行，仍未通過。

詞義對應不等於用戶採用詞條，也不保證答前可見安全；僅作答後候選，工作包無法保證實際呈現時序，畫面、權利、母語、UI 和防洩答仍待驗。其他題未強配；本包不可發布。

### 題意支持的圖鑑工作候選（待獨立複核）

本次新增 1 筆；[逐筆證據](../remaining-wordids-36-2026-12-17/evidence.json) SHA `46fc0be472067dcfe30811f8ddf6acb02f2d090f7b4bf4733f809f61733e72f9`。修改前場面 SHA `407e31070593875f1562daf64f40624bcfa3a908d2ae440e1aecfbe77e2b8913`，現行 `7d93a0091bd24306ae48dd0fa4994901e67033f2e58d88effd403193b4d1cef8`；此前審查及日誌均屬歷史版本。現行[隔離驗證](validator-remaining-wordids-2026-12-17.log) SHA `d915d2a541def0ad9f11e7e3fb8c3a03b2099d67a6e691351e13c0173c17f276`，exit 1，26 行，仍未通過。

詞條僅答後候選，實際時序、防洩答、圖片及音訊權利與 UI 均待驗；英文公開詞不證澳洲變體或口音，不代表用戶採用或可發布。

本批直接前版的詞條驗證日誌為 [validator-wordids-2026-12-17.log](validator-wordids-2026-12-17.log)，SHA `4e83bfd9a3e1573c3a6b6a16e075d02303a9d214f431535ef1d7ee864d6e4cbd`、27 行；更早的 28 行 validator.log 仍保留，並非直接前版。

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/7d23e105a3981d30d023da0b739c6fda6902a75b1381ba49764a612ccc3da1f3.json)原 bytes SHA-256 `7d23e105a3981d30d023da0b739c6fda6902a75b1381ba49764a612ccc3da1f3`；來源 `docs/content/scenes-three-audiences/au-realistic-review-intake-2026-12-07/originals/tuji-au-first-shift-realistic-v2-review.json`。側車 6 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `7d93a0091bd24306ae48dd0fa4994901e67033f2e58d88effd403193b4d1cef8`，現行 SHA `0da606288d7fa01cea5c50dadef099a5f5ae79ed7777a65f9b0eeacf2a734739`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `655ce1fe1cf23d0ee08f3cea57c585dec21320c4d9f293fa2a886fe9feaad802`，exit 1。不可發布，仍須獨立複核。

2026-12-18 補充逐語標題／摘要線索：見[側車](review-sidecar.json)；僅記唯一正選主題的靜態建議，盲測與實際時序待驗。前側車 SHA `3702ca66ad3aeb9583656f9788b4514aeaa56fe56a4bff76f9fa74b0c54c727b`、本版 SHA `00c8fff5ad425ec95437f45117ab90563efbc02fbb86a983097b80a61ef0bb28`（此為前版，見下方修正）；待獨立審查。既有必要安全與加價顯示不變。

獨審修正：au-first-shift.clock-in、au-first-shift.roster 改列可能主題線索，不能證明唯一揭答；保守題前限制及盲測待驗，並非 App 時序決定。側車前版 SHA `00c8fff5ad425ec95437f45117ab90563efbc02fbb86a983097b80a61ef0bb28`、現行 SHA `7f042f061794544e0c476b20a480474cd05bfe380ca3ac02cec456a31884b388`，待原審複核。


## 2026-12-21 已審說話者合入工作稿

當時工作稿 SHA `698a2dcb552dae0823e4eeb7188ddaafb156aa75f6a8be0d5c8d36c00125746f`（歷史），先前 `0da606288d7fa01cea5c50dadef099a5f5ae79ed7777a65f9b0eeacf2a734739` 與本頁舊 pin 均為各自歷史版本；舊稿逐 bytes 保存在 [scene-before.json](reviewed-roles-integrated-2026-12-21/scene-before.json)。已依逐句同題、文字、聲線、原始角色及音檔 SHA 加入 9 manager、9 coworker；題目 ID、revision、文字、選項及原音不變。移除所列 speaker 並還原 schema 3 後等於舊稿。schema 4 只用於隔離工作稿，不代表正式 index、App 或 shelf 已接。

[逐句證據](reviewed-roles-integrated-2026-12-21/evidence.json) SHA `ab3822a304eef4048320d5fe274c84c31086a9965bfddf381887488ebcf24d97`，現行側車 SHA `cbdec5163bf04fec5ea85e330e8ea950b8f0c5af4f26a0003de2cd6e3dec55dd`；既有側車與證據 pin 保留歷史，不擴大用戶對角色 enum、聲音、UI 或時序的採用。41 個舊音檔均核 bytes 且未修改，未播放或解碼。使用者已表示母語審查通過，仍不代表聲音權利、最終素材或 App 驗收。

固定驗證器（SHA `02ad8966564292f6b92490cfb8db82a376da37139051d37702125e1b9fcefab6`）在臨時目錄放入全部現有音檔、未提供詞表，[前](reviewed-roles-integrated-2026-12-21/validator-before.log)／[後](reviewed-roles-integrated-2026-12-21/validator-after.log)皆 exit 1，分別 28／9 條問題；後版仍有 clock-in 既有 screen 類型／choiceOrder 不合與空回應，以及 4 題 wordIds；打卡僅為模擬。結果不代表詞條實際存在、音質、權利或發布已驗。

[可重跑驗證器](reviewed-roles-integrated-2026-12-21/verify.py) 核對逐句來源、音檔 bytes、歷史側車及前後 validator；若現行主稿已不同，會明示只驗本次封存版，不能將結果冒稱適用現行主稿。可用 `python3 -O` 執行，驗證不依賴 assert。


### clock-in 答後動作（2026-12-21）

依同版題級收件與繁簡回應，將空回應改為 schema4 動作「點選 Clock in。／点击 Clock in。」；這只示範操作，不表示真實打卡。原 p1 示意畫面不符合唯讀契約（含按鈕、題型及 choiceOrder），p2/p3 亦無畫面，故原樣保留而未強行接入。題前不得提示正解，答後呈現、盲測及實際 UI 待驗。原有角色和音檔未變；舊角色合流驗證 pin 為歷史。

本次 [證據](reviewed-clock-in-action-2026-12-21/evidence.json) SHA `9ac2a127cb7d6c7c2401eec401483758f557f49f7939f29c8b4ca96a20e36fc5`；scene SHA `e670f73111f8e912d1a989aa259898e316d3e737d61f042b90eeba58ae8209d6`；sidecar SHA `e12b7b098ac52a6aade9374b8c76dac8561c88dd40fb7a276e88f1e6396c923d`。固定驗證器完整音檔前後均 exit 1，9／8 項；仍有畫面契約與四題 wordIds 缺口。不可發布。

## 2026-12-22 打卡題情境示意及詞條（待獨立複審）

依同版可採用收件、原審稿頁及既有隔離詞條候選，clock-in p1 的原三項示意保留 Clock in／Roster／Help 與 a／b／c，將原不合法的 `read-only` 標為 schema4 listening 的 `context-only`。原頁題前三項等權、沒有選中狀態；答對後可示範 Clock in，並不代表實際打卡。p2/p3 原無示意畫面，維持 null，不改三段問句、聲音、選項、動作及原音檔。

已審繁簡題前「你已登入虛構 app；可選 Clock in、Roster 或 Help。／你已登录虚构 app；可选 Clock in、Roster 或 Help。」逐字加入本題 `beforeQuestion`，使三問法前都有虛構登入背景；**此欄會增加題前確認步驟**，原題級決定不等於已驗 App 互動。三項等權不得以顏色、位置、預選或讀屏標示正確；答錯、跳過及切題的實際效果與兩端 UI/無障礙仍須測試。

既有獨立詞條候選中的 `app` 僅指應用程式，三問法及所有選項均提及；本次按保守時序設定 `wordReveal: afterResolution`。此為內容候選，不代表使用者已批准該詞圖；圖像的日曆元素可能誘導班表，題前圖鑑入口、防洩答、盲測、權利、澳洲適用性與正式詞庫即時狀態均待驗。原音檔 41 份 bytes 未變，未播放或解碼；p3 混音的原驗證範圍不變。

[固定證據](reviewed-clock-in-context-2026-12-22/evidence.json) SHA `513a4093260f8759673a52dfe5bb1d39a7ab00b38c02a04f1eb222ea08b259c2`；前稿 `e670f73111f8e912d1a989aa259898e316d3e737d61f042b90eeba58ae8209d6`，當時後版 `3c1289cb09fa7aef31a6d5b70be9b053001173da953110649795a1b2f6886293`（現行版本見下）。證據包保留原審稿頁 JS 與詞條候選文字原件，驗原題收件、選項 ID、顯示時序、詞庫快照、41 音 SHA 和可逆還原。以 iOS `3b2ebdb` 固定 validator 前後均 exit 1、9／4 行（含 exit 行）；後版仍非通過。Android `60d74a20` 的 context-only wire 規則已逐欄對照，非兩端實際場面播放或完整解碼測試；兩端 PR、shelf、權利、讀屏、盲測與跳題仍未完成，**不可發布**。舊驗證只核各自歷史版本。

### roster 題前登入前提（2026-12-22）

依原同版收件 roster `a895ee956e1886c03d11da22f0f821d2e233e3c752dcf1f59022bb6292a276dc` 與側車 `reviewedContext.before`，將已採繁簡「你已登入虛構 app。／你已登录虚构 app。」逐字加入 `beforeQuestion`。此欄會新增題前確認，不代表已完成 App 互動／無障礙或產品驗收；非真實登入操作。其餘 break、register、closing、help 的虛構餐廳情境是否需要逐題確認，仍待產品與 UI 評估，未推定決定。

[可重跑證據](reviewed-roster-context-2026-12-22/evidence.json) SHA `8693d74f6838fd7a876ff068ed13e5c35bf67bfd9938daa9f983585b46c32c9c`；前版 `3c1289cb09fa7aef31a6d5b70be9b053001173da953110649795a1b2f6886293`，只加前提的中間版 `295f4234bf2f8f0bb74c801df9c431f44d1d5c24a7baf84cc6a561972a881e66`，現稿 `491f20ea22363fa93e5c0125efc6280d5c77faad339c0192dab503bd87729e03`。固定 validator 前後均 exit 1，尚有 break、closing、help 詞欄缺失；不得發布。題文、聲音、既有 wordIds 及舊決定均未變，舊 clock-in verifier 僅核其固定歷史版，不能冒稱核本稿。

roster 的三問法均含 roster，既有公開詞庫快照對應「班表」；這正是唯一正選的具體內容，因此保留既有 `wordIds: ["roster"]` 並加 `wordReveal: afterResolution` 作答後保護。該快照僅固定圖片網址，本輪未檢視圖片 bytes、實際詞卡呈現或權利，須再確認題前防洩與顯示時序。先前兩端固定場面無音測試僅適用歷史 SHA `3c1289cb09fa7aef31a6d5b70be9b053001173da953110649795a1b2f6886293`，未以本次新稿測試 roster 的題前確認及詞條揭示；不能將該結果延伸至現稿。
