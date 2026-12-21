# konbini-cashier-shift：結構化內容工作包

**現行狀態：schema 4 工作稿已加入 18 句 customer；不可發布，詳見文末整合紀錄。校準最終混音與免重聽維持原採用範圍。**

**以下兩段為角色合流前的歷史說明。**

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為可編輯未完成 schema 3 稿；題前／答後、原版本、回應譯文、畫面與動作保存在 `review-sidecar.json`，不可直接拿整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定同版受審資料 SHA `b82c894368c07834cfcc3f2aeccefeb2660bed8579405c1a3b1b7cd1f4666c6a`；隔離來源候選 SHA `7a2166d5a2d8f0a0e9f9ac02538330b700e20472a23071908c488c58b90848e5`。本包有 6 題，逐題對照原收件及來源版本；便利商店以獨立校準整合 v2 和其題級受審交接對照，不混為其他 30 場收件。外層受審三語選項優先，歷史 ID 和新賦 ID 不混同，題目 ID 不變。使用已獨審校準整合 v2；顧客說話角色不在現行 enum，因此未填 speaker。校準已確認最終混音與免重聽範圍保留，不由題級採用推定其他音檔審聽。

**以下為 12/18 回覆前歷史紀錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅為目標格式及新場初版，不代表可發布。title、summary 尚未填，部分題目補入 wordIds 工作候選，其餘未填；以及無證據的問法 ID／role／speaker／speed／ambience／voice；無聲畫面題完整原資料及版位保留側車而不造可執行畫面。目標客群及權益沿既有隔離候選，仍須核定；畫面、回應與動作時序、素材權利、防洩答和 UI 實測未通過或未驗。

`audio-evidence.json` 固定 24 筆有聲音軌的來源、文字、可得聲線與 SHA；工作檔只核對 bytes 並複製，不播放、解碼或生成。未證聲線記 null，不以雜湊冒稱已聽審、授權或擴大免重聽；無聲題不製造音檔。

## 隔離純資料驗證

**以下為 12/18 回覆前歷史紀錄；現況見下方更新。** 在臨時目錄以 `konbini-cashier-shift.json` 和工作包音檔執行既有 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`，[補錄前歷史日誌](validator.log)有 26 行問題，未通過；包括 title／summary／wordIds，以及部分未證問法欄、無聲畫面、角色或純動作回應等。逐項依日誌，不放寬 guard；因先行欄位缺失而未觸發的檢查不等於通過。母語、權利、盲測和正式 UI 均待核。

## 固定 SHA-256

- scene-working.json 歷史版 `219215673242a98f4eeb4ab4e186ec8d9eeed1d3310c4cbd1ca0dc4670995ef7`
- review-sidecar.json `72f9eab590de22fd7738087793994a7922c06c04b3ffb83f1cf22c151aacf81c`
- audio-evidence.json `9627867d60d95e2fcbbbddea8cf58a1c22032f1ac6138aef81b2975744070e07`
- validator.log（歷史） `dd1f3ec7a022b012cb53c83a3332a8766ecbedcad712ea62c9722dc4c5f37f0c`

### 圖鑑詞條工作候選（待獨立複核）

本次於 2 題補入既有日本方向詞條；逐筆來源、原句和限制見[批次證據](../jp-wordids-batch-2026-12-17/evidence.json)。本次前 scene SHA `219215673242a98f4eeb4ab4e186ec8d9eeed1d3310c4cbd1ca0dc4670995ef7`，現行 `bd984bb36765016f14aa276da7bbf625a1f78abcfa2e1443c30b5caae589a83f`。既有日誌與舊審查僅適用歷史版本。以現行工作稿隔離重跑的[驗證日誌](validator-wordids-2026-12-17.log) SHA `8b5b78e9992ed1ba256ab9f398b9339865375e732e9dfc199b4791590816bbbb`，exit 1，24 行，仍未通過。

詞義對應不等於用戶採用詞條，也不保證答前可見安全；僅作答後候選，工作包無法保證實際呈現時序，畫面、權利、母語、UI 和防洩答仍待驗。其他題未強配；本包不可發布。

### 校準原始收件與版本界線（待獨立複核）

兩場共用[校準原件](../calibration-original-receipts-2026-12-17/calibration-original.json)與[12/15 使用者補充原件](../calibration-original-receipts-2026-12-17/user-supplement-original.md)各保存一次；本場後續題級原件及逐題版本見[對照](../calibration-original-receipts-2026-12-17/version-map.json)，SHA `26c7522ea8c67953fbd618dac2039febf2c0c2e9f52344e7716259996bcd179e`。校準原件依既有交接與本機保留 originals，最初下載不可得，本輪不能獨立證明最初下載或非測試；12/15 補充與現存 Downloads 附件逐 bytes 相符。原決定不推新版畫面、音訊、權利或 App 採用。

## 2026-12-18 標題摘要

使用者對[固定頁面](../calibration-titles-response-2026-12-18/README.md)回覆「沒有意見」，依頁面逐字填入適用語言；此回覆僅限該候選文案，不涵蓋題前顯示時序、防洩答、題目、素材、權利或 App。區役所與 IC 題前線索仍待驗。此前審查及驗證僅適用各自舊版本；修改前 SHA `bd984bb36765016f14aa276da7bbf625a1f78abcfa2e1443c30b5caae589a83f`，現行 SHA `99d48aa62d76f748f23e0526fab1f235af8ca4fcdc86d74c2fe31ab3bfae80d7`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `c44cc92f7f09f0fe072d00ffe9424c5e42ac30c8c82f120751bc2c794256b3d8`，exit 1。不可發布，待獨立複核。

## 2026-12-21 顧客角色整合至工作稿

主稿從歷史 `99d48aa62d76f748f23e0526fab1f235af8ca4fcdc86d74c2fe31ab3bfae80d7` 更新為 `113c3649e70903dda28b7059b0dc0b3840df20b1ee557d35dc1987cc41b1bc73`，schema 3→4、revision 不變；18 句依來源加入 customer，去除角色並還原 schema 後等於舊稿。舊稿、側車及 README 保存於 [證據目錄](reviewed-customer-integrated-2026-12-21/)，24 個舊音 bytes 保留；原題級收件只適用各自版本，不推定新角色或聲音獲採用。

[逐句證據](reviewed-customer-integrated-2026-12-21/evidence.json) SHA `89601c06a54ff8a8474e8b623e7c9e211a0fab62e084958bd698f2504fc87a3d`；現行 sidecar SHA `1ff4c080ea3e8421a33b4c71f6bcd610590150fa694c6752c7b657ce8c65281d`，先前 pin 為歷史。固定 e2272e6 驗證器以全部 24 段音及未提供詞表在臨時目錄執行，前 22／後 4 項，均 exit 1。角色為內容提案，仍待獨立審查、素材權利、App 時序與進度相容驗證；未播或解碼音訊，不得發布。
