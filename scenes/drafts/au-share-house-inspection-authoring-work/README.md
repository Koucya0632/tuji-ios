# au-share-house-inspection：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成的可編輯 schema 4 稿；題前／答後、日文字幕、歷史版本、回應譯文、畫面及動作留在 `review-sidecar.json`，不得把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `b3eb5d5574825c402a5f2a175cf4ab95054a4e46c96c822ddcbd1d81f1910934`、原始題級收件 SHA `a106a32d75d2a7369cb6cc4259948de7ca131d992aed3e17b91539ec057129a8`、隔離候選 SHA `827fab6ce70b89309173b133a9185758a6e4d9fc0b22cd39aeafa3a45cf4bc10`。本包六題依同版來源核對正選及繁簡選項、問法和音軌；合租看房依本包固定 v3 題級來源與收件核對，不混為其他場面。日文字幕收件僅限各自對應音軌及版本，不擴大為日文選項、介面或視覺採用；候選日文選項與說明保留側車，未填入正式形狀稿。已採四語合租開場原文及交接 SHA 完整保留側車，不塞入 String 欄或聲稱 UI 已接；原版 residents 人數指涉當時待裁決；使用者後續已選 A，現行見下方，舊題僅歷史。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅為目標格式與新場初版，不代表可發布。目標客群及權益沿隔離候選，仍需正式核定；title、summary 尚未填；一題已有 wordIds 工作候選，其餘未填。五場以 `tuji-track-sha256` 為內部音軌綁定而非正式問法 ID，未假定其可用作正式 ID，完整綁定留側車／音訊證據；需要產品確認 ID 與進度。原題 ID 不變。舊例及待決內容不得視為產品定案；題前不得提前展示答案或答後個案。

`audio-evidence.json` 固定 24 筆音訊文字、來源、聲線及 SHA；工作檔只核 bytes 並複製，不播放、解碼或生成，不以雜湊冒稱已聽審、授權或擴大免重聽。純動作不造口語。圖像、角色、制度、安全、字幕與動作時序需另核。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 臨時目錄以 `au-share-house-inspection.json` 和工作包音檔執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[補錄前歷史結果](validator.log)有 26 行問題，未通過，涵蓋 title、summary、wordIds，部分問法正式 ID、角色／聲線和無口語回應等；逐項以日誌為準。無效或缺失前置欄位可能使後續檢查未觸發，不代表後續已通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json 歷史版 `544228d938f6d15eaa62ccd25312ceaf79fbb3760d08001bdf2763433f95146f`
- review-sidecar.json `aaf8454d55a6c5d8a07d618f0bb2ded4744807b6a0ca13d3eeff4f81dc09188c`
- audio-evidence.json `f9e3c2e7821db1a46627412dfce813788c672830b98c7e2aff604ddf79a89473`
- validator.log（歷史） `b1dac240d69325495b1355f09ff54764dc15abf4d110eaaed56505347761a6ff`

### 圖鑑詞條工作候選（待獨立複核）

本次於 1 題補入既有 zh-en 英文詞頭工作候選；逐筆來源、原句和限制見[批次證據](../au-wordids-batch-2026-12-17/evidence.json)，SHA-256 `910a0cca6da7bc87ffd5dca93340a777eb3509a684a5295aa4828579e987b0b1`。詞義相符不證澳洲變體、口音或素材已核。本次前 scene SHA `544228d938f6d15eaa62ccd25312ceaf79fbb3760d08001bdf2763433f95146f`，當時 `79ad82b33214e4f138ccb82ceabfc051c507fc063b887db39f0a6d96a973fb3b`。既有日誌與舊審查僅適用歷史版本。以當時工作稿隔離重跑的[驗證日誌](validator-wordids-2026-12-17.log) SHA `2874ed8646eb214ce3c504abe86914505464f5c2b9f2771443490af2bd9cc575`，exit 1，25 行，仍未通過。

詞義對應不等於用戶採用詞條，也不保證答前可見安全；僅作答後候選，工作包無法保證實際呈現時序，畫面、權利、母語、UI 和防洩答仍待驗。其他題未強配；本包不可發布。

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/a106a32d75d2a7369cb6cc4259948de7ca131d992aed3e17b91539ec057129a8.json)原 bytes SHA-256 `a106a32d75d2a7369cb6cc4259948de7ca131d992aed3e17b91539ec057129a8`；來源 `docs/content/scenes-three-audiences/au-realistic-silent-review-intake-2026-12-07/originals/tuji-au-share-house-realistic-v2-review.json`。側車 6 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

### 角色文案原始收件（待獨立複核）

[共用原件及四項版本對照](../role-copy-original-2026-12-17/README.md)保留附件與候選 bytes；僅限所列角色或開場文案，不擴及 speaker schema、其他題、音訊、權利或 App。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `79ad82b33214e4f138ccb82ceabfc051c507fc063b887db39f0a6d96a973fb3b`，當時 SHA `aae33732dbcc7976cf0d7c5c66dfc57e65ce21e1cbdc1dd0e913746e57e6f1af`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `851d915672f809d8d3304af1576258eed075a8147de5f14b047422092e45ae6b`，exit 1。不可發布，仍須獨立複核。

2026-12-18 使用者選擇 residents 方案 A，已在工作稿寫入虛構前提、繁簡正誤選項與答後，保留 p1/p2 及回應；p3 改為方案文字且移除舊聲線欄，須新快語音／混音，不將舊音綁新文。原題完整資料見[證據](residents-a-evidence-2026-12-18.json) SHA `c1b1401c907e2fba4c1be05c5ee2062de5d38389443580f7ab81e38c11cc5ab5`；工作稿 SHA `fd8154336b95c6ba8d454513e39d6645de5a601556cb86da123f1a1074d0fd40`。隔離 validator 前後均未通過（exit 1／1），見 `validator-residents-a-before.log`／`validator-residents-a-after.log`；候選仍需母語、防洩答、視覺與 App 複核，不可發布。

獨審修正：題前繁簡補「主租客回答」，英文審稿輔助同步；選項及音訊不變。[v2 證據](residents-a-evidence-v2-2026-12-18.json) SHA `556e9e51871881befe6e2a78b3922990360931a579782df1aa483961767d90ea`、工作稿 SHA `c43d815f31c059814441984aa853e4a45e28442986df01067843c237fbfeea9e`；[隔離驗證](validator-residents-a-v2.log) exit 1，仍不可發布，待複核。


## 2026-12-18 student p3 版本與原證據

p3 引用前工作稿 SHA `c43d815f31c059814441984aa853e4a45e28442986df01067843c237fbfeea9e` 為歷史版本，當時 SHA `da295fdf140caba3899e93c9dc6ee59553b544016efa82f12f347664215331f5`；[版本綁定](student-p3-prior-rebinding-2026-12-18.json) 核對逐題反向移除新 p3 ID/audio 後完全回復前稿、混音 bytes 符合證據。原收件與側車未修改，不擴大採用；混音為 manifest 記述的單次 filtergraph，沒有獨立 fast/bed 雜湊，不證播放、聽審、權利、UI 或 App。待獨立複核。 residents 使用者 A 前提與改寫保留，p3 新文字未接回舊音，仍須新聲及混音。

## residents p3 草稿問法 ID（待獨立審查）

使用者已選 A 的新句以 `au-share-house-inspection.residents.draft-new-583293f995dc` 作新稿提案，不沿用舊句或舊音。前稿 SHA `da295fdf140caba3899e93c9dc6ee59553b544016efa82f12f347664215331f5`，本稿 `5c9bfdc2675ebccd72e7756c734b34540294aa2a84e7771982b1c50384ccdf4a`；[逐字與 36 場主稿碰撞範圍](residents-draft-id-evidence-2026-12-20.json) SHA `4f903ff74d1c70d1b95159ad78f5b47097d3d360009c3498f6c504562abbace9`。此前記作「現行」的 SHA 均為各次歷史版本。前後隔離驗證均 exit 1（[前](validator-residents-draft-id-before.log)、[後](validator-residents-draft-id-after.log)）；新 ID 不代表可發布；後續用戶已通過指定新句乾聲，但可接工作稿的混音尚未完成，正式 ID 及舊進度／跨裝置相容未驗。


## 2026-12-21 主租客角色合入工作稿

當時 [scene-working.json](scene-working.json) SHA `d230e3f8702fe5d896d5de7eccdc7b0d55ce606bf3d4aa04a58be81a3769da8f`；先前 `5c9bfdc2675ebccd72e7756c734b34540294aa2a84e7771982b1c50384ccdf4a` 與本頁較早 pin 均是歷史，[舊稿](reviewed-speaker-integrated-2026-12-21/scene-before.json)逐 bytes 保留。依固定同題、原文、voice、原始 head-tenant 角色及 audio SHA，17 句標為 schema 4 `headTenant`；該稱呼只描述虛構情境，不推定法律身分或是否同住。

[逐句與可逆證據](reviewed-speaker-integrated-2026-12-21/evidence.json) SHA `b229c0ffeea41b194ebff8eb6dcbbca99335956217eb9c2345c8fb46e13e9106`；當時側車 SHA `655f655557deb3ba6c5d8d3907ad67ee19e53f00f3e3ac32c87c2f2ed2899db1`。47 個既有音檔 bytes 不變；原四語開場與用戶方案 A 題前、選項、回應及歷史決定均保留。residents 新 p3 沒有附舊音、speaker、voice 或 ambience；用戶已通過其指定乾聲，但混音尚未完成，不將乾聲冒充成最終混音或擴大既有用戶音訊決定。

固定驗證器在臨時目錄使用全部 47 個原音、未提供詞表，[前](reviewed-speaker-integrated-2026-12-21/validator-before.log)／[後](reviewed-speaker-integrated-2026-12-21/validator-after.log)均 exit 1，分別 27／10 條問題；後版仍缺五題 wordIds，以及 residents p3 的 speaker／音訊／音床等。使用者表示母語審查通過；素材權利、最終混音、UI、正式 ID／進度與跨裝置相容仍待驗。schema 4 僅工作稿，未改正式 index、內建或 shelf，不可發布。

[整合驗證器](reviewed-speaker-integrated-2026-12-21/verify.py) 核對逐句角色、舊音、residents 新 p3 未接音與前後 validator；如主稿已改，只明示驗封存歷史版。`python3 -O` 亦執行完整檢查。

## 2026-12-21 帳單包含詞條與答後保護

當時 [scene-working.json](scene-working.json) SHA `c97a30570581975463c28c250e690027900aaea53239fff539c5eb2f2620be9f`，以已合入 headTenant 的歷史版 `d230e3f8702fe5d896d5de7eccdc7b0d55ce606bf3d4aa04a58be81a3769da8f` 為基底。included 三問法均說水、電、網路包含於租金，補入公開英文詞頭 `bills-included`；詞義僅為帳單已包含，並不指定是哪幾項，設 `afterResolution` 避免題前提示。原題、選項、使用者決定與音檔不變，當時側車為 `655f655557deb3ba6c5d8d3907ad67ee19e53f00f3e3ac32c87c2f2ed2899db1`。

[逐項來源、收件與音檔 SHA](reviewed-protected-bills-2026-12-21/evidence.json) SHA `013ea5c0e2b367d5b4d38a6a93e7626a1dba4546decdb47557b20e99901bda5a`；[可重現檢查](reviewed-protected-bills-2026-12-21/verify.py) 包含反向還原與 47 段音檔 bytes。固定驗證器前後均未通過（10／9 條），見[前](reviewed-protected-bills-2026-12-21/validator-before.log)、[後](reviewed-protected-bills-2026-12-21/validator-after.log)。舊角色驗證器改引用同 SHA 已保存的固定驗證器；當主稿改動時僅驗其封存歷史版本。詞條圖片、澳洲素材、權利、UI 和答後時序待驗；原題接受不擴大至詞條或素材。residents 新 p3 混音尚未完成，schema4 shelf 關閉，不可發布；待獨立複核。

## 2026-12-22 residents 題前情境

使用者選 A 後，既有同版經獨審消歧的題前文字逐字移入 `beforeQuestion`：主租客住在此處，問的是除主租客之外的住戶，並由主租客回答。三個選項都以主租客為共同參照，題前沒有一、二、三的人數，不宣稱可由詞面判出正選；盲測仍待驗。兩端實作會先顯示情境、確認後才播放；這增加確認步驟，不代表用戶另行批准產品時序或實機驗收。

前稿 SHA `c97a30570581975463c28c250e690027900aaea53239fff539c5eb2f2620be9f`、現稿 SHA `4ba5d2d3b9a345cae0e38bc4e794c572e5529432dd96294a58517273c63f87a4`、現側車 SHA `8709e335f48a9dddc060a907e0f44ab5e63242bd3b51f79dd3a7f535cdc9b98f`；[固定及反向證據](reviewed-residents-before-question-2026-12-22/evidence.json) SHA `2faaf5f23e09276003dac1904e1700853b6d21f634581a5e1b96f43fa2b67cb9`。47 個既有音檔 bytes、問法、選項、詞條與舊決定不變；舊 bills 驗證器對精確固定歷史版回退，不能冒稱驗證現稿。validator 前後均 exit 1、各 9 行；原 p3 新乾聲已獲通過，但混音及實際時序、權利、ID 和進度相容性仍未驗，不可發布。
