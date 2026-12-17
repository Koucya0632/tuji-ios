# au-share-house-inspection：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成的可編輯 schema 3 稿；題前／答後、日文字幕、歷史版本、回應譯文、畫面及動作留在 `review-sidecar.json`，不得把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `b3eb5d5574825c402a5f2a175cf4ab95054a4e46c96c822ddcbd1d81f1910934`、原始題級收件 SHA `a106a32d75d2a7369cb6cc4259948de7ca131d992aed3e17b91539ec057129a8`、隔離候選 SHA `827fab6ce70b89309173b133a9185758a6e4d9fc0b22cd39aeafa3a45cf4bc10`。本包六題依同版來源核對正選及繁簡選項、問法和音軌；tutorial 以已採校準整合 v2 為準，不混為其他 30 場。日文字幕收件僅限各自對應音軌及版本，不擴大為日文選項、介面或視覺採用；候選日文選項與說明保留側車，未填入正式形狀稿。已採四語合租開場原文及交接 SHA 完整保留側車，不塞入 String 欄或聲稱 UI 已接；residents 人數指涉仍待裁決，舊題僅歷史。

`schemaVersion: 3`、`revision: 1` 僅為目標格式與新場初版，不代表可發布。目標客群及權益沿隔離候選，仍需正式核定；title、summary、wordIds 未核定不填。五場以 `tuji-track-sha256` 為內部音軌綁定而非正式問法 ID，未假定其可用作正式 ID，完整綁定留側車／音訊證據；需要產品確認 ID 與進度。原題 ID 不變。舊例及待決內容不得視為產品定案；題前不得提前展示答案或答後個案。

`audio-evidence.json` 固定 24 筆音訊文字、來源、聲線及 SHA；工作檔只核 bytes 並複製，不播放、解碼或生成，不以雜湊冒稱已聽審、授權或擴大免重聽。純動作不造口語。圖像、角色、制度、安全、字幕與動作時序需另核。

## 隔離純資料驗證

臨時目錄以 `au-share-house-inspection.json` 和工作包音檔執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[完整結果](validator.log)有 26 行問題，未通過，涵蓋 title、summary、wordIds，部分問法正式 ID、角色／聲線和無口語回應等；逐項以日誌為準。無效或缺失前置欄位可能使後續檢查未觸發，不代表後續已通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json `544228d938f6d15eaa62ccd25312ceaf79fbb3760d08001bdf2763433f95146f`
- review-sidecar.json `aaf8454d55a6c5d8a07d618f0bb2ded4744807b6a0ca13d3eeff4f81dc09188c`
- audio-evidence.json `f9e3c2e7821db1a46627412dfce813788c672830b98c7e2aff604ddf79a89473`
- validator.log `b1dac240d69325495b1355f09ff54764dc15abf4d110eaaed56505347761a6ff`
