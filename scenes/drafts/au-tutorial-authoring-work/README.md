# au-tutorial：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成的可編輯 schema 4 稿；題前／答後、日文字幕、歷史版本、回應譯文、畫面及動作留在 `review-sidecar.json`，不得把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `b82c894368c07834cfcc3f2aeccefeb2660bed8579405c1a3b1b7cd1f4666c6a`、原始題級收件 SHA `40e57e89305d204bedc8c8fb1f86f730e2fc67fb3697f3b945dd2e9cba7a9f21`、隔離候選 SHA `f86ed1fb708374defb54c6b013831398f433df681a5151997a660a0ada66bcaf`。本包六題依同版來源核對正選及繁簡選項、問法和音軌；tutorial 以已採校準整合 v2 為準，不混為其他 30 場。日文字幕收件僅限各自對應音軌及版本，不擴大為日文選項、介面或視覺採用；候選日文選項與說明保留側車，未填入正式形狀稿。以校準整合 v2 為基準，04 僅星期五下午五點（雪梨時間）且不帶舊具體日期；四題為動作，無口語回應不得捏造；tutor 已按下述來源作工作稿角色整合。

**以下為 12/18 回覆前歷史紀錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅為目標格式與新場初版，不代表可發布。目標客群及權益沿隔離候選，仍需正式核定；title、summary 尚未填；一題已有 wordIds 工作候選，其餘未填。五場以 `tuji-track-sha256` 為內部音軌綁定而非正式問法 ID，未假定其可用作正式 ID，完整綁定留側車／音訊證據；需要產品確認 ID 與進度。原題 ID 不變。舊例及待決內容不得視為產品定案；題前不得提前展示答案或答後個案。

`audio-evidence.json` 固定 20 筆音訊文字、來源、聲線及 SHA；工作檔只核 bytes 並複製，不播放、解碼或生成，不以雜湊冒稱已聽審、授權或擴大免重聽。純動作不造口語。圖像、角色、制度、安全、字幕與動作時序需另核。

## 隔離純資料驗證

**以下為 12/18 回覆前歷史紀錄；現況見下方更新。** 臨時目錄以 `au-tutorial.json` 和工作包音檔執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[補錄前歷史結果](validator.log)有 30 行問題，未通過，涵蓋 title、summary、wordIds，部分問法正式 ID、角色／聲線和無口語回應等；逐項以日誌為準。無效或缺失前置欄位可能使後續檢查未觸發，不代表後續已通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json 歷史版 `077dedd94c2cc6e67efaa77eeb70b12d37f80ea6abf93ed5e11804e03ece5cbb`
- review-sidecar.json `7144bdfa62b63a6ecc345f9df71f73194b51e4e827d285ecf158f94e96b959ee`
- audio-evidence.json `7f12cb1106ee7eb461abd788698514c325dfbc47e604e024d15bbe11eab897d4`
- validator.log（歷史） `ed7f57418b01f7c65f95c4fdfa59a7d27240f213cd045136569e4543e10d1f27`

### 圖鑑詞條工作候選（待獨立複核）

本次於 1 題補入既有 zh-en 英文詞頭工作候選；逐筆來源、原句和限制見[批次證據](../au-wordids-batch-2026-12-17/evidence.json)，SHA-256 `910a0cca6da7bc87ffd5dca93340a777eb3509a684a5295aa4828579e987b0b1`。詞義相符不證澳洲變體、口音或素材已核。本次前 scene SHA `077dedd94c2cc6e67efaa77eeb70b12d37f80ea6abf93ed5e11804e03ece5cbb`，當時版本 `8d92c4ee3c4863a35286e0dee0dd33d3a5f46f8fe703c3d5468a4caca14887d5`。既有日誌與舊審查僅適用歷史版本。以當時工作稿隔離重跑的[驗證日誌](validator-wordids-2026-12-17.log) SHA `77a62e9d508adfa52311e8bbe40af2711351622749f531a0676245750cfccc5c`，exit 1，29 行，仍未通過。

詞義對應不等於用戶採用詞條，也不保證答前可見安全；僅作答後候選，工作包無法保證實際呈現時序，畫面、權利、母語、UI 和防洩答仍待驗。其他題未強配；本包不可發布。

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/40e57e89305d204bedc8c8fb1f86f730e2fc67fb3697f3b945dd2e9cba7a9f21.json)原 bytes SHA-256 `40e57e89305d204bedc8c8fb1f86f730e2fc67fb3697f3b945dd2e9cba7a9f21`；來源 `docs/content/scenes-three-audiences/au-realistic-review-intake-2026-12-07/originals/tuji-au-tutorial-realistic-v1-review.json`。側車 6 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題摘要

使用者對[固定頁面](../calibration-titles-response-2026-12-18/README.md)回覆「沒有意見」，依頁面逐字填入適用語言；此回覆僅限該候選文案，不涵蓋題前顯示時序、防洩答、題目、素材、權利或 App。區役所與 IC 題前線索仍待驗。此前審查及驗證僅適用各自舊版本；修改前 SHA `8d92c4ee3c4863a35286e0dee0dd33d3a5f46f8fe703c3d5468a4caca14887d5`，當時 SHA `3d291fbb70b4a848f0fa45ebd052a49b35781daacccefc345437becb49c3d4d7`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `7b8365da62c38b6351fffcebe20a1cfab2c0117eb54072f488c91791863856c3`，exit 1。不可發布，待獨立複核。

## 2026-12-21 導師角色及動作整合至工作稿

當時 [scene-after.json](tutor-actions-integrated-2026-12-21/scene-after.json) SHA `8ea87f98dd950a44001d2a407c0132a8146ec451a7ce69e34c6fe02b602efc53`，與兩端測試使用的[固定候選](../au-tutorial-tutor-actions-isolated-2026-12-20/candidate-schema4.json) bytes 相同；較早 `3d291fbb70b4a848f0fa45ebd052a49b35781daacccefc345437becb49c3d4d7` 及此前工作稿 pin 為歷史，原稿保存在 [scene-before.json](tutor-actions-integrated-2026-12-21/scene-before.json)。schema 4 僅是工作稿，正式 index、內建內容及 App shelf 未動。

18 句 `tutor` 對應原始逐句文字、聲線及音檔 SHA；01、02、03、05 四個動作提示取同版已收件正選的繁簡原文，是內容編製安排，不表示用戶另行核准新欄位、App 時序或實際動作成功。04／06 保留原口說；沒有虛構動作音訊或英文文案。使用者已表示母語審查通過，既有音訊接受／免重聽仍按原範圍，不擴為新整合版的聲音權利、UI、設備或發布驗收。

[可逆差異與來源](tutor-actions-integrated-2026-12-21/evidence.json) SHA `8243df9373b89ddbe616889c7c3cd37705634c9a6c224144ea13156ee453162d`；當時側車 SHA `04a71ce7f36a2d414e9960dd05eed9e4d36d5d7c4d00bfdf92f282a72fd32002`，舊證據與 pin 皆為各自歷史版本。反向移除 18 個 speaker、還原四個空口說及 schema 3 後等於舊稿；38 個既有音檔 bytes 均保留。固定驗證器在相同全部可用音檔、未提供詞表的臨時環境實跑，[前](tutor-actions-integrated-2026-12-21/validator-before.log)／[後](tutor-actions-integrated-2026-12-21/validator-after.log)均 exit 1，分別 27／5 條問題；後版仍缺 01、02、04、05、06 的詞條，03 的既有 `student-portal` 保留。此結果不驗詞條內容、權利、實際音質或發布。

## 2026-12-22 截止時間題前情境

當時工作稿 SHA `31e6e109dcb81370b94e119303b63a0b23900fcba4c37899728e262d97358c2f`；當時側車 SHA `4291be4fc5499c4bb992687f5dd7ab8e67971c195810b856a31dea9968596022`。04 題 `beforeQuestion` 逐字承接已採題版的繁簡題前情境，交代雪梨當地時間；三句皆問截止時間，三個選項均依此時區，前提不含星期或時刻，不能由此直接判定正選。原題、問法、音、詞條和其他內容不變。

[固定來源與可逆驗證](reviewed-deadline-before-question-2026-12-22/evidence.json) 保留原題收件、舊稿與音檔 hash；`verify.py` 可驗原件、三句、前提、反向差異與 38 檔 bytes。使用固定驗證器及所有現有音檔前後驗證均未通過，日誌見同目錄；仍缺五題 wordIds，未聲稱可發布。舊 `8ea87…` 及兩端測試只證歷史版本。

靜態程式顯示兩端皆先顯題前情境、明確確認後才進入問句與選項；iOS 確認後不持續顯示，Android 確認後仍顯示。這是新增確認步驟，實際裝置、無障礙與操作體驗尚待驗證，不能視為使用者已驗收 UI；不擴大音訊與權利決議。schema 4 shelf 仍關，正式索引和內建資源未改。

## 2026-12-22 點名題前情境

現行 scene SHA `00ae45a3fb7609ac9710aff2306f018d02532e37c67c8824a971ccd45c45460a`、側車 SHA `3ed042ac6cf3d2db6ba16592f6fc28fe156dc0483dc7961ba609575fc6ecae16`。06 題將原同版採用的繁簡「你的虛構名字為 Lin／你的虚构名字是 Lin」逐字放入 `beforeQuestion`，讓三種點名問法均有聽者身分；題前不含 Here、I'm absent 或 Later，不直接寫出應選回答；實際推知程度待盲測。這是虛構名字，不要求輸入個資。原音、三問法、選項與其他題不變；原題級決定不表示新增 UI 已驗收。

[證據與可逆檢查](reviewed-roll-call-before-question-2026-12-22/evidence.json) SHA `2698f82d9c9e1cf31d728287c64a587fd6e3bcee3ad10cbf30c5f674fa06e1d1`；固定 validator 前後各 5 項問題，均 exit 1；五題仍缺詞，不可發布。38 段現有音檔 bytes 不變；上一節及先前跨端測試為歷史，舊 verifier 固定歷史版本回退。兩端依程式先顯示情境、確認後進入問句；iOS 確認後不持續顯示，Android 持續顯示。此新增確認及防洩答、實機、無障礙尚待驗；schema4 shelf 仍關，未聲稱音訊或權利通過。
