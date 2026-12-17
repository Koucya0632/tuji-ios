# au-hostel-check-in：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成 schema 3 稿；題前／答後、原始版本、視覺三版、回應譯文、動作及時序保存在 `review-sidecar.json`，不能把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `47017730205fbb89f01e06d3125ad4a4b10a27a5b708a5a3c459e38353b72161`、原始收件／範圍 `b4c2860e43e5dfb43fe623940754956fed7101e1f3cd44bd4d5580eba9657a55`、隔離候選 SHA `946a29924179012910111f200e42bc08d3091322ca598633da3e0247bc57260e`；本包 6 題及候選來源與版本固定在側車。繁簡文字與穩定正選按可核來源保留；日文字幕採用不擴大到日文選項、介面或畫面。checkout at／by 語意待母語與使用者審查；證件展示與交付不代表真實核身成功。

`schemaVersion: 3`、`revision: 1` 僅目標格式及初版，不代表可發布。客群、權益沿隔離來源待正式核定；title、summary、wordIds 不假填，沒有可靠正式問法 ID 或角色時留空而不偷換。無聲畫面完整版本保留側車，未放佔位畫面冒充可操作；原題 ID 不變。舊例與待決文字不得作發布定案，圖片、角色、內容安全、字幕及動作時序待核。

`audio-evidence.json` 固定 24 筆有聲音軌文字、來源及 SHA；工作檔僅核 bytes 並複製，不播放、解碼或生成。無聲題不造音檔；聲線若無充分證據保留未定，不以雜湊冒稱已聽審、授權或擴大免重聽。

## 隔離純資料驗證

臨時目錄執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[完整日誌](validator.log)有 38 行問題、驗證未通過，涉及 title、summary、wordIds、問法正式 ID、角色、無聲畫面或無口語回應；逐項以日誌為準。前置欄位缺失可能使後續檢查未觸發，不能推為通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json `cb4ee2b91150001a4ac429a24d69a52812e9fc098f8abfac8c9f32170019bde3`
- review-sidecar.json `21e7c0809aab41dee06d133b413db4625937782782a320932272a196b43a259d`
- audio-evidence.json `3865f8ec3fe2a865153307084a16f5c15f26caa9a5d48eaf36e65a79c9bf9965`
- validator.log `b311f2483982230842f333df655c3a9745f3d5574feca1e985f65e0aac6a924a`
