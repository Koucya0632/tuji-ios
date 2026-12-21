# au-university-enrolment：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成的可編輯 schema 4 稿；題前／答後、日文字幕、歷史版本、回應譯文、畫面及動作留在 `review-sidecar.json`，不得把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `1b1c2221ec161ea114045cb577174628353655132172066c74cabb60ec2b63b7`、原始題級收件 SHA `6c9b8726c69728044c8aa421c94c4d3f6d5ac1e7230a9dd6fc1dc2f37fa3efc9`、隔離候選 SHA `788434fb334b9ad01e44825f8626552f737ccb1924582b558dabf5d580decd19`。本包六題依同版來源核對正選及繁簡選項、問法和音軌；入學場面依本包固定的 v3 同版題級來源與收件核對，不混為其他場面。日文字幕收件僅限各自對應音軌及版本，不擴大為日文選項、介面或視覺採用；候選日文選項與說明保留側車，未填入正式形狀稿。地址題若簽證附有 8533 的條件式說明保留；2026-12-17 現行完整編纂及個別適用仍未核，不由虛構案例推定。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅為目標格式與新場初版，不代表可發布。目標客群及權益沿隔離候選，仍需正式核定；title、summary 尚未填；一題已有 wordIds 工作候選，其餘未填。五場以 `tuji-track-sha256` 為內部音軌綁定而非正式問法 ID，未假定其可用作正式 ID，完整綁定留側車／音訊證據；需要產品確認 ID 與進度。原題 ID 不變。舊例及待決內容不得視為產品定案；題前不得提前展示答案或答後個案。

`audio-evidence.json` 固定 24 筆音訊文字、來源、聲線及 SHA；工作檔只核 bytes 並複製，不播放、解碼或生成，不以雜湊冒稱已聽審、授權或擴大免重聽。純動作不造口語。圖像、角色、制度、安全、字幕與動作時序需另核。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 臨時目錄以 `au-university-enrolment.json` 和工作包音檔執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[補錄前歷史結果](validator.log)有 38 行問題，未通過，涵蓋 title、summary、wordIds，部分問法正式 ID、角色／聲線和無口語回應等；逐項以日誌為準。無效或缺失前置欄位可能使後續檢查未觸發，不代表後續已通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json 歷史版 `8758e8c5f5e4b137d86225e66d8ce0253b30aae7ca9bbbcc9fda446ca1c10cc8`
- review-sidecar.json `eb134d2e4e34f19b1c13884ea2fb3eb9311a9a8a4f1551e67d663793f8db641f`
- audio-evidence.json `9187d2359f2efbe15414fa2c225ee8b4085b01b2caac15a7241fe8b0660fa668`
- validator.log（歷史） `0a5674f6353afe3724a761d1be00796e7d96970bf3c25f2f96baed0b384b3599`

### 圖鑑詞條工作候選（待獨立複核）

本次於 1 題補入既有 zh-en 英文詞頭工作候選；逐筆來源、原句和限制見[批次證據](../au-wordids-batch-2026-12-17/evidence.json)，SHA-256 `910a0cca6da7bc87ffd5dca93340a777eb3509a684a5295aa4828579e987b0b1`。詞義相符不證澳洲變體、口音或素材已核。本次前 scene SHA `8758e8c5f5e4b137d86225e66d8ce0253b30aae7ca9bbbcc9fda446ca1c10cc8`，當時 `7d8ce422151adaef188bbfeb71d115427bd3c170b9533c3bfb5edfc3b5a462cc`。既有日誌與舊審查僅適用歷史版本。以現行工作稿隔離重跑的[驗證日誌](validator-wordids-2026-12-17.log) SHA `016d0dd7c74c2f69e1f82afaabe549a85c062eebe5b8ae4903cff5a883feaad3`，exit 1，37 行，仍未通過。

詞義對應不等於用戶採用詞條，也不保證答前可見安全；僅作答後候選，工作包無法保證實際呈現時序，畫面、權利、母語、UI 和防洩答仍待驗。其他題未強配；本包不可發布。

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/6c9b8726c69728044c8aa421c94c4d3f6d5ac1e7230a9dd6fc1dc2f37fa3efc9.json)原 bytes SHA-256 `6c9b8726c69728044c8aa421c94c4d3f6d5ac1e7230a9dd6fc1dc2f37fa3efc9`；來源 `docs/content/scenes-three-audiences/au-realistic-silent-review-intake-2026-12-07/originals/tuji-au-university-enrolment-realistic-v3-review.json`。側車 6 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `7d8ce422151adaef188bbfeb71d115427bd3c170b9533c3bfb5edfc3b5a462cc`，當時 SHA `99e3cf4228ec9722ab163a66eacc14055b57d73498eb922e1493dc05a80e137f`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `220bb437132c1562902a2e6ee0b4d68403832521a4d4d1b388be155e0f9e95a3`，exit 1。不可發布，仍須獨立複核。

## 已接受摘要的答前限制

[側車](review-sidecar.json) 記錄同字直接指向唯一正選的題目及答前不可展示摘要的限制；顯示時點未經使用者決定，仍須防洩答與 UI 驗證。側車修改前 SHA `eb134d2e4e34f19b1c13884ea2fb3eb9311a9a8a4f1551e67d663793f8db641f`，本版 SHA `f64a5b0bce9be5c433611f3022c55431204a40990eb607d177eb759a9257c642`；既有審查只適用其固定舊版本。本次待獨立複核。

2026-12-18 補充逐語標題／摘要線索：見[側車](review-sidecar.json)；僅記唯一正選主題的靜態建議，盲測與實際時序待驗。前側車 SHA `f64a5b0bce9be5c433611f3022c55431204a40990eb607d177eb759a9257c642`、本版 SHA `5cc5aa5c37c82e0b75e8ce81d2fa9a3a90c839a304c2fd515d70f75ef2b5fe2e`；待獨立審查。既有必要安全與加價顯示不變。


## 2026-12-18 詞條與音檔合併

舊 [atlas-binding-isolated](atlas-binding-isolated-2026-12-18/evidence.json) 因 p1/p2 更新而過時，保留歷史證據，不可覆蓋現行稿。現行 [scene-working.json](scene-working.json) 已合併 orientation 與 12 筆 p1/p2 引用；[合併證據](atlas-audio-merge-evidence-2026-12-18.json) 固定原基底、候選和音檔 SHA。澳洲英語內容僅為隔離稿，不寫入正式日文場面。p3 與原音未改；圖像、權利、母語、UI 時序及裝置仍未驗，前後 validator 均未通過，待獨立複核。


## 2026-12-18 student p3 版本與原證據

p3 引用前工作稿 SHA `644dc562fdbed20b32d665f4a336e75bd537a81d84b879e42cc2ab537701625e` 為歷史版本，當時 SHA `5a4346e6d7a1089a7e6cf20b859ca571fbd555e95a72ecae05417c1328f2ad04`；[版本綁定](student-p3-prior-rebinding-2026-12-18.json) 核對逐題反向移除新 p3 ID/audio 後完全回復前稿、混音 bytes 符合證據。原收件與側車未修改，不擴大採用；混音為 manifest 記述的單次 filtergraph，沒有獨立 fast/bed 雜湊，不證播放、聽審、權利、UI 或 App。待獨立複核。

## 2026-12-21 學生證詞條與答後保護

本版 [scene-working.json](scene-working.json) SHA `77e6d90f16425f2dbbfda136f9dd911195d831d9f95d21c2a995ecc230f5c80c`；[來源和逐筆音檔 bytes 證據](reviewed-protected-student-card-2026-12-21/evidence.json) SHA `1b235b6881ea58b04926a2b83b9ca2b52d04c12ab8d824d6d5fa0966b127f1e0`，舊場面原 bytes 固定保存。photo 三問法均提學生證照片，新增公開英文詞條 `student-id-card` 僅對應學生證，並不代表拍照動作；photo 及既有 enrolment-proof 答案詞均採 `afterResolution`。schema 由 3 改為隔離 4、revision 保留，其他題文、選項及音檔不變。

固定驗證器前後均 exit 1（16／15 行）；其餘缺詞及格式依[前](reviewed-protected-student-card-2026-12-21/validator-before.log)、[後](reviewed-protected-student-card-2026-12-21/validator-after.log)日誌。圖片、澳洲詞條素材、權利、防洩答 UI 與盲測仍未核；舊採用不擴至新詞或素材，schema4 shelf 未開，不可發布。歷史側車與先前收件仍限各自版本。待獨立複核。
