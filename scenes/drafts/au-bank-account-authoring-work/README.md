# au-bank-account：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成的可編輯 schema 3 稿；題前／答後、日文字幕、歷史版本、回應譯文、畫面及動作留在 `review-sidecar.json`，不得把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `52f874d63e9c3e91b21489ada6de13d589bf3543c761024f85f57c791442eced`、原始題級收件 SHA `eec6cfb2fb800da47455be3eee0ebfcd3baaf44b5c4d0f405204ddaa96b0d650`、隔離候選 SHA `cc05d81ad6a362f80d362c3ad0d7371b06ffb782df6d7c32fa8a0e2fe3f02c99`。本包六題依同版來源核對正選及繁簡選項、問法和音軌；tutorial 以已採校準整合 v2 為準，不混為其他 30 場。日文字幕收件僅限各自對應音軌及版本，不擴大為日文選項、介面或視覺採用；候選日文選項與說明保留側車，未填入正式形狀稿。地址題指向虛構表單的互動方案待決，不推定實際指向或完成；TFN、銀行制度按個案限定。

`schemaVersion: 3`、`revision: 1` 僅為目標格式與新場初版，不代表可發布。目標客群及權益沿隔離候選，仍需正式核定；title、summary、wordIds 未核定不填。五場以 `tuji-track-sha256` 為內部音軌綁定而非正式問法 ID，未假定其可用作正式 ID，完整綁定留側車／音訊證據；需要產品確認 ID 與進度。原題 ID 不變。舊例及待決內容不得視為產品定案；題前不得提前展示答案或答後個案。

`audio-evidence.json` 固定 24 筆音訊文字、來源、聲線及 SHA；工作檔只核 bytes 並複製，不播放、解碼或生成，不以雜湊冒稱已聽審、授權或擴大免重聽。純動作不造口語。圖像、角色、制度、安全、字幕與動作時序需另核。

## 隔離純資料驗證

臨時目錄以 `au-bank-account.json` 和工作包音檔執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[完整結果](validator.log)有 38 行問題，未通過，涵蓋 title、summary、wordIds，部分問法正式 ID、角色／聲線和無口語回應等；逐項以日誌為準。無效或缺失前置欄位可能使後續檢查未觸發，不代表後續已通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json `7dac51e487b68a2e4a4a107dca1077c1347a91fa99c44eaae89ef38e43ba9be6`
- review-sidecar.json `cd03865c3a3210789d823e32e9ad9d26df0c007714bf04d33b30dd21b705aa56`
- audio-evidence.json `814cdf7421122276b6435e23079be2101c075134e25bd65c1f7f60661bd3fb2a`
- validator.log `043f882118ed7b32262f7b60a5372745a8be13a3484274530a38cfeb533a27d2`
