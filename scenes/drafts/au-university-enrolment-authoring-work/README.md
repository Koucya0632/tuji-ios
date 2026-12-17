# au-university-enrolment：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成的可編輯 schema 3 稿；題前／答後、日文字幕、歷史版本、回應譯文、畫面及動作留在 `review-sidecar.json`，不得把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `1b1c2221ec161ea114045cb577174628353655132172066c74cabb60ec2b63b7`、原始題級收件 SHA `6c9b8726c69728044c8aa421c94c4d3f6d5ac1e7230a9dd6fc1dc2f37fa3efc9`、隔離候選 SHA `788434fb334b9ad01e44825f8626552f737ccb1924582b558dabf5d580decd19`。本包六題依同版來源核對正選及繁簡選項、問法和音軌；tutorial 以已採校準整合 v2 為準，不混為其他 30 場。日文字幕收件僅限各自對應音軌及版本，不擴大為日文選項、介面或視覺採用；候選日文選項與說明保留側車，未填入正式形狀稿。地址題若簽證附有 8533 的條件式說明保留；2026-12-17 現行完整編纂及個別適用仍未核，不由虛構案例推定。

`schemaVersion: 3`、`revision: 1` 僅為目標格式與新場初版，不代表可發布。目標客群及權益沿隔離候選，仍需正式核定；title、summary、wordIds 未核定不填。五場以 `tuji-track-sha256` 為內部音軌綁定而非正式問法 ID，未假定其可用作正式 ID，完整綁定留側車／音訊證據；需要產品確認 ID 與進度。原題 ID 不變。舊例及待決內容不得視為產品定案；題前不得提前展示答案或答後個案。

`audio-evidence.json` 固定 24 筆音訊文字、來源、聲線及 SHA；工作檔只核 bytes 並複製，不播放、解碼或生成，不以雜湊冒稱已聽審、授權或擴大免重聽。純動作不造口語。圖像、角色、制度、安全、字幕與動作時序需另核。

## 隔離純資料驗證

臨時目錄以 `au-university-enrolment.json` 和工作包音檔執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[完整結果](validator.log)有 38 行問題，未通過，涵蓋 title、summary、wordIds，部分問法正式 ID、角色／聲線和無口語回應等；逐項以日誌為準。無效或缺失前置欄位可能使後續檢查未觸發，不代表後續已通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json `8758e8c5f5e4b137d86225e66d8ce0253b30aae7ca9bbbcc9fda446ca1c10cc8`
- review-sidecar.json `eb134d2e4e34f19b1c13884ea2fb3eb9311a9a8a4f1551e67d663793f8db641f`
- audio-evidence.json `9187d2359f2efbe15414fa2c225ee8b4085b01b2caac15a7241fe8b0660fa668`
- validator.log `0a5674f6353afe3724a761d1be00796e7d96970bf3c25f2f96baed0b384b3599`
