# bank-account-opening：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 是未完成的可編輯 schema 3 工作稿；答前／答後、回應譯文、動作、視覺及完整已審資料保存在 `review-sidecar.json`，不得把全部側車當作題前內容。題級採用不推逐語聽審、正式 UI 或素材權利。

受審資料 SHA `68d5f57e8c83114915d3dc05ef7adc7b419ad09e320145d6a1d802a5778ef0b0`，12/07 原始收件 SHA `7a630ebc6ccd0a54bd7624fbfd1422c7fd338280c1cf7c5f249825d73781305a`，隔離 staging SHA `db297d04cca13f7288d70e700efb5d6445e6067054c8a17b390eaf13e3e688dd`；本包逐題核對題 ID、來源與題版，6 題對上。逐題選項優先受審外層；銀行、診所及課堂的歷史正選採 `jp-student-correct-id-evidence-2026-12-17.json` 的有限來源對照，診所三題例外依新賦提案。銀行介面日文工作候選尚未採用；印章／簽名及寄卡僅限所核銀行與個案，不能推定開戶成功。

目標格式 `schemaVersion: 3`、新場面初始 `revision: 1` 不表示可發布；目的地、客群、權益沿既有隔離 staging，待正式來源與權益核定。未填待核 title、summary、wordIds；無足夠證據的問法 ID／role／speaker／speed／ambience／voice 不猜，已知文字、選項、正選及答後解說保留。某些無口語回應題保留空回應，不虛構回應；原題 ID 不變。題前不得展示答案及答後個案，角色、動作、畫面、制度與實際 UI 時序仍須核定。

`audio-evidence.json` 固定 23 筆同版音軌的文字、來源路徑、可得候選聲線與 SHA，複製的工作包音檔以 bytes 核對，無播放、解碼或合成。未證聲線即 null，不以雜湊冒稱已聽審、已授權或擴大免重聽。歷史內部資料、候選與使用者採用範圍不得混用。

## 隔離純資料驗證

臨時目錄以 `bank-account-opening.json` 和工作包音檔執行既有 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`，[完整日誌](validator.log)有 63 行問題，驗證未通過，涵蓋 title／summary／wordIds、部分問法 ID、角色／說話者／速度／音床／聲線與純動作回應等；逐項以日誌為準。不填假值、不改 guard；未驗 UI、音訊聽審／格式、素材權利、母語及盲測。

## 固定 SHA-256

- scene-working.json `62fb919cb5b5613f6c854993773cd6e0df7fdab7ad021824c50194b6b1f3b4e6`
- review-sidecar.json `18338ee843e5cb428dabf8c9069617e5de0ca5eb64318e7aaf84f3a2a7d65179`
- audio-evidence.json `6633d1abf298dfd57dd6b6cd98a40f71f379fa77348d5803b938bfa2d3e7469b`
- validator.log `951a4f38e8c79c99494848bca2a36e6d32a73ecf4fc139bc28c494def6c3056c`

## 六筆聲線來源補齊（待獨立審查）

銀行 service 與 seal-signature-guidance 各三個問法，以同版使用者收件、題 ID、逐字、選定音檔 SHA 與固定製音清冊 job 對照，將清冊所記 Aoede 聲線寫入工作稿；逐筆指標、來源 SHA 與範圍見 [voice-provenance-six-2026-12-17.json](voice-provenance-six-2026-12-17.json)，SHA `5883dbbe0b50b55114fc1bc930f5b242ec6e2537a1d637c394903f5e8c0afc54`。這只表示來源清冊所記，不證明實際 TTS 帳戶、正式問法 ID、權利或聽審；未改題文、音檔或其他欄位。前次跨批複核的工作稿 SHA `c31335923b3d55baeff2d4b89e538081c63433b566cd59de95500286cc78c9c3` 是補欄前歷史版本，不能視為已核本次變更。重新執行隔離驗證仍有 63 行問題，輸出與原版相同；缺 ID 等欄位可能阻止聲線檢查繼續，並不代表已通過。未播放或解碼音訊。

兩題的 p1、p2、p3 在清冊中均記為 Aoede：`bank-account-opening.service.p2`、`bank-account-opening.service.p3`、`bank-account-opening.seal-signature-guidance.p2`、`bank-account-opening.seal-signature-guidance.p3` 四段複習問法與各自首問法聲線相同，不符合現行 clerk／staff 複習問法須異聲線的規則；正式角色映射與替代方案仍待處理。由於問法 ID 等前置欄位尚缺，這次 validator 日誌**未檢出此四項**，上述是依固定來源另外確認的已知缺口，不代表驗證已通過。維持原音，未生成新聲音。
