# au-supermarket-self-checkout：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成 schema 3 稿；題前／答後、原始版本、視覺三版、回應譯文、動作及時序保存在 `review-sidecar.json`，不能把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `見側車固定來源`、原始收件／範圍 `見側車逐筆收件及來源 evidence`、隔離候選 SHA `eb6b510575f042eee516786977f5c8944428d522be0c788754a3ef9c8eef7a17`；本包 6 題及候選來源與版本固定在側車。繁簡文字與穩定正選按可核來源保留；日文字幕採用不擴大到日文選項、介面或畫面。五題三版繁簡共 30 格原視覺已採；來源画面／stable ID 和答後時序留側車，不能把靜態圖當真付款或可互動。手機新版另待審；01–05 為無聲畫面，不能造音訊。

`schemaVersion: 3`、`revision: 1` 僅目標格式及初版，不代表可發布。客群、權益沿隔離來源待正式核定；title、summary、wordIds 不假填，沒有可靠正式問法 ID 或角色時留空而不偷換。無聲畫面完整版本保留側車，未放佔位畫面冒充可操作；原題 ID 不變。舊例與待決文字不得作發布定案，圖片、角色、內容安全、字幕及動作時序待核。

`audio-evidence.json` 固定 4 筆有聲音軌文字、來源及 SHA；工作檔僅核 bytes 並複製，不播放、解碼或生成。無聲題不造音檔；聲線若無充分證據保留未定，不以雜湊冒稱已聽審、授權或擴大免重聽。

## 隔離純資料驗證

臨時目錄執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[完整日誌](validator.log)有 38 行問題、驗證未通過，涉及 title、summary、wordIds、問法正式 ID、角色、無聲畫面或無口語回應；逐項以日誌為準。前置欄位缺失可能使後續檢查未觸發，不能推為通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json `e2df0f144857f19e22bf9e004f2471b2e9406c66531929bc2d74861fcddf6f8f`
- review-sidecar.json `64eec0cbdd5a949432793fc37e40e4acb5cc97d80f5fc20089c5d7f047bb9431`
- audio-evidence.json `34d8a8a37c7a05bce8f1701c0cb6aebb1ca7f70b47a056d07e2c6ba80f87f67c`
- validator.log `2a88e6b8ac1aa176dd1373162cae414b580847bc3a22509e3f5d53d43348cd1a`
