# 使用者乾聲審稿收件：九段

兩份使用者提供的匯出均逐段標記 `pass`，備註均空白。此收件僅記錄各題、文字、版本及 SHA 所指定的乾聲決定；不代表混音、最終音檔、權利、App 或發布已通過。尚待獨立複核，本目錄不可發布，也未修改場面或音檔。

| 批次 | 指定乾聲 | 決定 | 後續混音 |
| --- | --- | --- | --- |
| 五句 | 日本銀行帳戶用途 p2 | pass | 未要求 p3 混音 |
| 五句 | 日本診所等候叫名 p3 | pass | 待混音 |
| 五句 | 澳洲入職退休金 p3 | pass | 待混音 |
| 五句 | 澳洲診所看診費用 p3 | pass | 待混音 |
| 五句 | 澳洲合租住戶人數 p3 | pass | 待混音 |
| 日本面試 | 口頭確認 p1 | pass | 未要求 p3 混音 |
| 日本面試 | 口頭確認 p2 | pass | 未要求 p3 混音 |
| 日本面試 | 口頭確認 p3 | pass | 待混音 |
| 日本面試 | 口頭確認回應 | pass | 未要求 p3 混音 |

原始匯出以位元不變方式保留：[五句](five-dry-review-2026-12-20.json) SHA `f27c2e10d7a8381d039dfc83eb093c4e66a15c639cb53d7d2fb2d91616188332`；[面試](interview-oral-dry-review-2026-12-20.json) SHA `b7af87ad5829d523a849069fb48a97880dceb78c4f773d883a90d03c168285e9`。兩份的 `storage_state` 都是 `unsaved_draft`：依各審稿頁匯出程式，這表示未確認畫面決定與本機暫存一致，可能未儲存，也可能因儲存或鎖無法使用而無法驗證；仍允許通過檔案核對後匯出，不單憑此狀態否定使用者交回的逐項決定。JSON 沒有數位簽章，不能僅憑匯出證明實際播放或聽審過程。

[逐筆收件](receipt.json)列出題目、版本、文字、乾聲路徑、檔案 SHA／大小、指定聲線及請求速率。兩份匯出均與各自固定 manifest 的項目及數量一致，無重複、缺失或額外項；對照產製 jobs、成功 journal、場景 SHA、題目文字與實際九個音檔 bytes 均吻合。五句的 draft 問法 ID 已存在其固定來源場景；面試隔離場景的三個問法與回應尚無來源 ID，收件 ID 是生成清冊中的提案識別，不代表已接入或相容舊進度。生成 journal 的 `unreviewed` 是生成當時歷史狀態，不改寫該紀錄。

在本 repository 根目錄執行 `python3 scenes/drafts/user-dry-audio-receipts-2026-12-21/verify.py` 可唯讀重核九筆；亦已執行兩個審稿頁的 `test-bindings.mjs`。核對只讀取檔案 bytes 與文字資料，未播放、解碼、混音或生成聲音。聲線與速率是清冊／產製紀錄中的請求，不是本次聽感、實測或權利認證。五段 p3 待建立及審查混音；其餘四段即使清冊標記不需 p3 混音，也不等於已成為可發布的最終資產。

2026-12-21 銀行合流時的歷史說明：銀行用途 p2 乾聲接回銀行 authoring 主工作稿後，收件中的銀行 `source_path` 表示歷史版本。驗證腳本只對該精確原路徑及原 SHA `6cd04553e489718651292c9cf739e1987eafdd9658adc02bffadf50fbb7d2b55`，在現行檔不再吻合時改讀 [固定原稿快照](../accepted-unmixed-dry-integration-2026-12-21/bank/source-before.json)，並再次核對該 SHA；當時其他來源未套用此後備；後續另有下述精確歷史版本。原始匯出與 `receipt.json` 均未改寫。銀行接線與限制見[新版本證據](../bank-account-opening-authoring-work/purpose-p2-accepted-dry-2026-12-21/evidence.json)，此變更待獨立複核。


後續場面更新後，驗證器另對診所固定舊路徑及 SHA `eaa4eb6fdc44982a309766a00d6e1c7cd1952dbb7d2e4c2b2ab4f1e6c921ff42` 使用 [診所歷史快照](../clinic-reception-authoring-work/reviewed-roles-metadata-integrated-2026-12-21/scene-before.json)，對澳洲入職固定舊路徑及 SHA `3340f10d6974f53a69993eea4d8ff70a47b6707c77184c2a00d217a4a9a66ca6` 使用 [入職歷史快照](../au-onboarding-paperwork-authoring-work/reviewed-manager-integrated-2026-12-21/scene-before.json)；合租既有後備亦僅限其固定路徑與 SHA。每次均核 bytes SHA 並明示只驗歷史，不代表檢查現行場面。原始匯出與 receipt 均未修改；九段乾聲接受範圍、五段待混音與權利／發布限制不變。
