# au-hostel-check-in：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成 schema 4 稿；題前／答後、原始版本、視覺三版、回應譯文、動作及時序保存在 `review-sidecar.json`，不能把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `47017730205fbb89f01e06d3125ad4a4b10a27a5b708a5a3c459e38353b72161`、原始收件／範圍 `b4c2860e43e5dfb43fe623940754956fed7101e1f3cd44bd4d5580eba9657a55`、隔離候選 SHA `946a29924179012910111f200e42bc08d3091322ca598633da3e0247bc57260e`；本包 6 題及候選來源與版本固定在側車。繁簡文字與穩定正選按可核來源保留；日文字幕採用不擴大到日文選項、介面或畫面。checkout at／by 語意待母語與使用者審查；證件展示與交付不代表真實核身成功。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅目標格式及初版，不代表可發布。客群、權益沿隔離來源待正式核定；title、summary 尚未填；一題已有 wordIds 工作候選，其餘未填，沒有可靠正式問法 ID 或角色時留空而不偷換。無聲畫面完整版本保留側車，未放佔位畫面冒充可操作；原題 ID 不變。舊例與待決文字不得作發布定案，圖片、角色、內容安全、字幕及動作時序待核。

`audio-evidence.json` 固定 24 筆有聲音軌文字、來源及 SHA；工作檔僅核 bytes 並複製，不播放、解碼或生成。無聲題不造音檔；聲線若無充分證據保留未定，不以雜湊冒稱已聽審、授權或擴大免重聽。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 臨時目錄執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[補錄前歷史日誌](validator.log)有 38 行問題、驗證未通過，涉及 title、summary、wordIds、問法正式 ID、角色、無聲畫面或無口語回應；逐項以日誌為準。前置欄位缺失可能使後續檢查未觸發，不能推為通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json 歷史版 `cb4ee2b91150001a4ac429a24d69a52812e9fc098f8abfac8c9f32170019bde3`
- review-sidecar.json `21e7c0809aab41dee06d133b413db4625937782782a320932272a196b43a259d`
- audio-evidence.json `3865f8ec3fe2a865153307084a16f5c15f26caa9a5d48eaf36e65a79c9bf9965`
- validator.log（歷史） `b311f2483982230842f333df655c3a9745f3d5574feca1e985f65e0aac6a924a`

### 圖鑑詞條工作候選（待獨立複核）

本次於 1 題補入既有 zh-en 英文詞頭工作候選；逐筆來源、原句和限制見[批次證據](../au-wordids-batch-2026-12-17/evidence.json)，SHA-256 `910a0cca6da7bc87ffd5dca93340a777eb3509a684a5295aa4828579e987b0b1`。詞義相符不證澳洲變體、口音或素材已核。本次前 scene SHA `cb4ee2b91150001a4ac429a24d69a52812e9fc098f8abfac8c9f32170019bde3`，現行 `287ca98f2e8215418ea748d20d0fa0d2b5e6b91771aa37905c722abacef2ba02`。既有日誌與舊審查僅適用歷史版本。以現行工作稿隔離重跑的[驗證日誌](validator-wordids-2026-12-17.log) SHA `29a36b2c7f05f68b98329289b9d44be43139e60c488472dfb274161f125efb9c`，exit 1，37 行，仍未通過。

詞義對應不等於用戶採用詞條，也不保證答前可見安全；僅作答後候選，工作包無法保證實際呈現時序，畫面、權利、母語、UI 和防洩答仍待驗。其他題未強配；本包不可發布。

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/b4c2860e43e5dfb43fe623940754956fed7101e1f3cd44bd4d5580eba9657a55.json)原 bytes SHA-256 `b4c2860e43e5dfb43fe623940754956fed7101e1f3cd44bd4d5580eba9657a55`；來源 `docs/content/scenes-three-audiences/au-realistic-silent-review-intake-2026-12-07/originals/tuji-au-hostel-realistic-v3-review.json`。側車 12 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `287ca98f2e8215418ea748d20d0fa0d2b5e6b91771aa37905c722abacef2ba02`，當時 SHA `512376f71a1899a90d1d1d1123a2e7a1ce05bc278aa01e3e2790efc91b34d8fb`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `2d9fbb5964d2df26130da6647014e51908085baba99950ad5276d44b3dddbd4c`，exit 1。不可發布，仍須獨立複核。


## 2026-12-18 Wi-Fi 詞條候選

原工作稿 SHA `35ff8b2ba033f2a5405dd6ec359c87a727a1b21f7266852c9f4136925a0183ea` 為歷史版本，當時 SHA `0227469c1ddb3c93a7c28a909bd8ca13c6a40c3d78a516fe4bc1991151f4f7cc`。Wi-Fi 題三段問法均提及 password，公開英語方向相同詞頭及「密碼」語義；新增 `password` 作答後候選，不代表知道密碼位置或已連線。[來源與限制](wifi-word-candidate-evidence-2026-12-18.json)、[前版證據重綁](wifi-word-prior-rebinding-2026-12-18.json)；圖片、口音、權利與 App 時序未驗，獨立審查待完成。

## 2026-12-21 護照題詞條保護

[現行工作稿](scene-working.json) SHA `96f10efde1f9dd9f15092e2b687f1f288207f7a416610f047f6c47e0f01a5f1c`；修改前 `0227469c1ddb3c93a7c28a909bd8ca13c6a40c3d78a516fe4bc1991151f4f7cc` 原 bytes 留存。passport 三問法均詢問護照，既有 `passport` 詞條直接提示正選，設 `wordReveal: afterResolution`；將同版受審的繁簡中性櫃台情境逐字恢復至 `beforeQuestion`。schema 3 升為隔離 4、revision 保留；題文、選項及 48 段音檔不變。

[證據](reviewed-passport-protection-2026-12-21/evidence.json) SHA `3e84d6e05a17b0dbb65d74e5109762beaaebb4ee8b8d5893bbc2dbcd5efbd732`；[驗證](reviewed-passport-protection-2026-12-21/verify.py) 核對收件、詞庫、題前、反向與音檔 bytes，固定 validator 前後均 exit 1／16 行。Wi-Fi 的 password 是所有選項共同主題，圖片尚未核，不推定它直接洩露地點，現行保留原設定；checkout at／by 差異也未改。既有摘要「證件」可能構成提示，仍需盲測及實際 UI 核對；圖片、素材權利與顯示時序未驗，schema4 shelf 關閉，不可發布。待獨立複核。

**題前情境限制：** 截至 iOS `9179c809` 與 Android `04be683` 檢視的聽辨練習畫面，沒有 `beforeQuestion` 時不會在該題聽辨區顯示 goal；iOS 受保護題也會隱藏舊式畫面 goal。場面標題「青年旅館入住」只能概述主題，不能證明使用者知道自己是預訂房客、位於虛構櫃台；練習中的頂欄也未顯示場面標題。為提供必要情境，現已恢復 `beforeQuestion`；依目前兩端設計會新增答前確認步驟，不等同原體驗。實機顯示、無障礙、產品接受與防洩答仍須驗證。本稿不可發布。
