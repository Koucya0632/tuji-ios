# konbini-cashier-shift：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為可編輯未完成 schema 3 稿；題前／答後、原版本、回應譯文、畫面與動作保存在 `review-sidecar.json`，不可直接拿整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定同版受審資料 SHA `b82c894368c07834cfcc3f2aeccefeb2660bed8579405c1a3b1b7cd1f4666c6a`；隔離來源候選 SHA `7a2166d5a2d8f0a0e9f9ac02538330b700e20472a23071908c488c58b90848e5`。本包有 6 題，逐題對照原收件及來源版本；便利商店以獨立校準整合 v2 和其題級受審交接對照，不混為其他 30 場收件。外層受審三語選項優先，歷史 ID 和新賦 ID 不混同，題目 ID 不變。使用已獨審校準整合 v2；顧客說話角色不在現行 enum，因此未填 speaker。校準已確認最終混音與免重聽範圍保留，不由題級採用推定其他音檔審聽。

`schemaVersion: 3`、`revision: 1` 僅為目標格式及新場初版，不代表可發布。未填 title、summary、wordIds 與無證據的問法 ID／role／speaker／speed／ambience／voice；無聲畫面題完整原資料及版位保留側車而不造可執行畫面。目標客群及權益沿既有隔離候選，仍須核定；畫面、回應與動作時序、素材權利、防洩答和 UI 實測未通過或未驗。

`audio-evidence.json` 固定 24 筆有聲音軌的來源、文字、可得聲線與 SHA；工作檔只核對 bytes 並複製，不播放、解碼或生成。未證聲線記 null，不以雜湊冒稱已聽審、授權或擴大免重聽；無聲題不製造音檔。

## 隔離純資料驗證

在臨時目錄以 `konbini-cashier-shift.json` 和工作包音檔執行既有 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`，[完整日誌](validator.log)有 26 行問題，未通過；包括 title／summary／wordIds，以及部分未證問法欄、無聲畫面、角色或純動作回應等。逐項依日誌，不放寬 guard；因先行欄位缺失而未觸發的檢查不等於通過。母語、權利、盲測和正式 UI 均待核。

## 固定 SHA-256

- scene-working.json `219215673242a98f4eeb4ab4e186ec8d9eeed1d3310c4cbd1ca0dc4670995ef7`
- review-sidecar.json `72f9eab590de22fd7738087793994a7922c06c04b3ffb83f1cf22c151aacf81c`
- audio-evidence.json `9627867d60d95e2fcbbbddea8cf58a1c22032f1ac6138aef81b2975744070e07`
- validator.log `dd1f3ec7a022b012cb53c83a3332a8766ecbedcad712ea62c9722dc4c5f37f0c`
