# au-phone-sim：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成的可編輯 schema 4 稿；題前／答後、日文字幕、歷史版本、回應譯文、畫面及動作留在 `review-sidecar.json`，不得把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `ff8e7c45b4a88edceeed145cf26cc145d3a2f1b0d44e74e98acf145796e1b82f`、原始題級收件 SHA `8b92bf847b4e87d1d84979a2c49df333a3d9dfd9693a7f835dc4214a62de0981`、隔離候選 SHA `8fa9bbb0dfeba5812246b9b158d4d46e9b45314f8faeb59b665f9d462ab39d37`。本包六題依同版來源核對正選及繁簡選項、問法和音軌；SIM 場面依固定同版題級資料與 v2 收件核對，不混為其他場面。日文字幕收件僅限各自對應音軌及版本，不擴大為日文選項、介面或視覺採用；候選日文選項與說明保留側車，未填入正式形狀稿。身分證件示意不表示真實交付或核身完成；角色、畫面及字幕時序待核。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅為目標格式與新場初版，不代表可發布。目標客群及權益沿隔離候選，仍需正式核定；title、summary、wordIds 未核定不填。五場以 `tuji-track-sha256` 為內部音軌綁定而非正式問法 ID，未假定其可用作正式 ID，完整綁定留側車／音訊證據；需要產品確認 ID 與進度。原題 ID 不變。舊例及待決內容不得視為產品定案；題前不得提前展示答案或答後個案。

`audio-evidence.json` 固定 24 筆音訊文字、來源、聲線及 SHA；工作檔只核 bytes 並複製，不播放、解碼或生成，不以雜湊冒稱已聽審、授權或擴大免重聽。純動作不造口語。圖像、角色、制度、安全、字幕與動作時序需另核。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 臨時目錄以 `au-phone-sim.json` 和工作包音檔執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[完整結果](validator.log)有 38 行問題，未通過，涵蓋 title、summary、wordIds，部分問法正式 ID、角色／聲線和無口語回應等；逐項以日誌為準。無效或缺失前置欄位可能使後續檢查未觸發，不代表後續已通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json `1fe01784fdff8df9c414a97da5b30974e17713be980ed95734f62b0a54c6affd`
- review-sidecar.json `73760e8edd8aa555a1673193b26213c1bbb5a5f192498666ee458bd988701320`
- audio-evidence.json `faae29ee35cedd4ade51f0f45f4498994a3ac656440ffe87567cfccc61dfaf1b`
- validator.log `1e2c08b83187619f59e1cf55557c53d46769717c106750fed2d905f2b45f0514`

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/8b92bf847b4e87d1d84979a2c49df333a3d9dfd9693a7f835dc4214a62de0981.json)原 bytes SHA-256 `8b92bf847b4e87d1d84979a2c49df333a3d9dfd9693a7f835dc4214a62de0981`；來源 `docs/content/scenes-three-audiences/au-realistic-silent-review-intake-2026-12-07/originals/tuji-au-phone-sim-realistic-v2-review.json`。側車 6 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `1fe01784fdff8df9c414a97da5b30974e17713be980ed95734f62b0a54c6affd`，當時 SHA `a8ab836fcb522262512b11248b02a9197aae06792b0a11c482634e30eb17a24e`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `fa029f2e9d461b6b3a96e76c6f62d8805fcc5bae3393445a4f4610888d2b0870`，exit 1。不可發布，仍須獨立複核。

2026-12-18 補充逐語標題／摘要線索：見[側車](review-sidecar.json)；僅記唯一正選主題的靜態建議，盲測與實際時序待驗。前側車 SHA `73760e8edd8aa555a1673193b26213c1bbb5a5f192498666ee458bd988701320`、本版 SHA `b636ab048b6c838a98c0587db8bfc878e78f0ad69ca911e51f4944b4010ad0ef`；待獨立審查。既有必要安全與加價顯示不變。


## 2026-12-18 詞條與音檔合併

舊 [atlas-binding-isolated 基底](atlas-binding-isolated-2026-12-18/evidence.json) 已因 p1／p2 工作稿更新而過時，保留作歷史證據，不能以舊副本覆蓋現行稿。現行 [scene-working.json](scene-working.json) 已合併 `mobile-data` 與既有 12 筆 p1／p2 音檔引用；[逐項合併證據](atlas-audio-merge-evidence-2026-12-18.json)固定原基底、詞條候選、音檔來源與 SHA。當時合併場面 SHA `a08888c7fc5c82ff97ce52b1a3722ea313f615da4a1c16cb3a68cdb4dd619f8f`。

這是澳洲英語隔離工作稿，英文內容不寫入正式日文場面；不是正式 App 或可發布資料。詞卡限答後的實際時序、圖像與素材權利、母語審查、裝置驗證及未完成格式仍待查。合併前後 validator 均未通過，舊紀錄只適用其固定版本；本次合併仍待獨立複核。


## 2026-12-18 student p3 版本與原證據

p3 引用前工作稿 SHA `a08888c7fc5c82ff97ce52b1a3722ea313f615da4a1c16cb3a68cdb4dd619f8f` 為歷史版本，當時 SHA `0894f339d5724bc1f700641a0bdb98823111f80c96aa8383b54599dc372a78fa`；[版本綁定](student-p3-prior-rebinding-2026-12-18.json) 核對逐題反向移除新 p3 ID/audio 後完全回復前稿、混音 bytes 符合證據。原收件與側車未修改，不擴大採用；混音為 manifest 記述的單次 filtergraph，沒有獨立 fast/bed 雜湊，不證播放、聽審、權利、UI 或 App。待獨立複核。

## 2026-12-21 SIM 詞條及答後保護

當時工作稿 SHA `b7c811c9beab35eea0728a84baf0fe9b342ca749710d7efd148c7376ff85b4af`（已封存）；歷史基底 `0894f339d5724bc1f700641a0bdb98823111f80c96aa8383b54599dc372a78fa` 原 bytes 已保存。activation 三句問法均指 SIM，固定側車的同版內部情境是「這張卡」，因此補入公開詞條 `sim-card`；該詞僅指卡本身、不表示開通動作，也不推廣至 eSIM。既有 data 題 `mobile-data` 指行動數據，不指數量。兩題設 `afterResolution`，預計題目解決後顯示，實際 UI 時序待驗；schema 3 改為隔離 4、revision 不變。

[證據](reviewed-protected-sim-2026-12-21/evidence.json) SHA `83b7b903325448c232bf513b8e5d2dbdbd57a9c50a2384a44cc5aee56c372898`，含固定詞庫與題級收件；[驗證程式](reviewed-protected-sim-2026-12-21/verify.py) 核反向還原及 48 音檔 bytes。固定 validator 前後均 exit 1，分別 17／16 行。原題採用不擴大至新詞或素材；圖像、澳洲適用性、權利、防洩答 UI 與盲測仍待核，schema4 shelf 關閉，不可發布；待獨立複核。

## 2026-12-22 手機儲值題詞條（待獨立審查）

recharge 三句均明確提 `app`，固定題級收件的唯一正選為可用 app 儲值；現將公開詞條 `app` 綁定並設 `wordReveal: afterResolution`，避免此答案線索在題目前出現。詞條僅表示應用程式，不代表儲值功能、任何實際電信業者或本題採用額外功能。其他題、已採音檔、schema 4 和 revision 1 不變；原收件不自動擴大為詞卡、圖片或新顯示時序的採用。

[證據](reviewed-recharge-app-2026-12-22/evidence.json) SHA `5ea0252fd47a35c81d9471162836ac952f5b800ecd9cc4cab59cca3386ab8564`；原稿 `b7c811c9beab35eea0728a84baf0fe9b342ca749710d7efd148c7376ff85b4af`，本版 `a980198ef1b67ad521b3c82e55665dbcbf7345640cb52136c30d8dd15fbb9817`。固定公開詞庫為 2026-12-18 英語 1469 筆，實際發布狀態須重新核。詞圖既有目視記錄是通用手機圖示，日曆元素可能誤導；本輪未重新目視詞圖，亦未單獨盲測本題；圖片澳洲適配與圖片及詞音授權、澳洲適配、答後／跳題／讀屏及跨端入口仍待驗，不能因此稱正式可用。核驗程式驗收件、三問法、唯一正選、詞庫、48 音 SHA、反向還原與固定 validator；前後均 exit 1，17／16 行含 exit 行。舊 SIM 驗證器改為現稿 SHA 不符時明示只核封存歷史版，schema4 載入閘仍關閉，不可發布。未播放或解碼音檔。
