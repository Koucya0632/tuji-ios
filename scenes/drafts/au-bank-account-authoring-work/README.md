# au-bank-account：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成的可編輯 schema 3 稿；題前／答後、日文字幕、歷史版本、回應譯文、畫面及動作留在 `review-sidecar.json`，不得把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `52f874d63e9c3e91b21489ada6de13d589bf3543c761024f85f57c791442eced`、原始題級收件 SHA `eec6cfb2fb800da47455be3eee0ebfcd3baaf44b5c4d0f405204ddaa96b0d650`、隔離候選 SHA `cc05d81ad6a362f80d362c3ad0d7371b06ffb782df6d7c32fa8a0e2fe3f02c99`。本包六題依同版來源核對正選及繁簡選項、問法和音軌；tutorial 以已採校準整合 v2 為準，不混為其他 30 場。日文字幕收件僅限各自對應音軌及版本，不擴大為日文選項、介面或視覺採用；候選日文選項與說明保留側車，未填入正式形狀稿。地址題指向虛構表單的互動方案待決，不推定實際指向或完成；TFN、銀行制度按個案限定。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅為目標格式與新場初版，不代表可發布。目標客群及權益沿隔離候選，仍需正式核定；title、summary 尚未填；一題已有 wordIds 工作候選，其餘未填。五場以 `tuji-track-sha256` 為內部音軌綁定而非正式問法 ID，未假定其可用作正式 ID，完整綁定留側車／音訊證據；需要產品確認 ID 與進度。原題 ID 不變。舊例及待決內容不得視為產品定案；題前不得提前展示答案或答後個案。

`audio-evidence.json` 固定 24 筆音訊文字、來源、聲線及 SHA；工作檔只核 bytes 並複製，不播放、解碼或生成，不以雜湊冒稱已聽審、授權或擴大免重聽。純動作不造口語。圖像、角色、制度、安全、字幕與動作時序需另核。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 臨時目錄以 `au-bank-account.json` 和工作包音檔執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[補錄前歷史結果](validator.log)有 38 行問題，未通過，涵蓋 title、summary、wordIds，部分問法正式 ID、角色／聲線和無口語回應等；逐項以日誌為準。無效或缺失前置欄位可能使後續檢查未觸發，不代表後續已通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json 歷史版 `7dac51e487b68a2e4a4a107dca1077c1347a91fa99c44eaae89ef38e43ba9be6`
- review-sidecar.json `cd03865c3a3210789d823e32e9ad9d26df0c007714bf04d33b30dd21b705aa56`
- audio-evidence.json `814cdf7421122276b6435e23079be2101c075134e25bd65c1f7f60661bd3fb2a`
- validator.log（歷史） `043f882118ed7b32262f7b60a5372745a8be13a3484274530a38cfeb533a27d2`

### 圖鑑詞條工作候選（待獨立複核）

本次於 1 題補入既有 zh-en 英文詞頭工作候選；逐筆來源、原句和限制見[批次證據](../au-wordids-batch-2026-12-17/evidence.json)，SHA-256 `910a0cca6da7bc87ffd5dca93340a777eb3509a684a5295aa4828579e987b0b1`。詞義相符不證澳洲變體、口音或素材已核。本次前 scene SHA `7dac51e487b68a2e4a4a107dca1077c1347a91fa99c44eaae89ef38e43ba9be6`，當時版本（歷史） `64a15c5b104f1d7c779c1cfaa0209b60b8ad5b86a1b68632878f9e124758e06e`。既有日誌與舊審查僅適用歷史版本。以當時工作稿隔離重跑的[驗證日誌](validator-wordids-2026-12-17.log) SHA `1eae4d797a564dd586dc987c0c9858a3fd154560b4fafbafb73bcaac50494db8`，exit 1，37 行，仍未通過。

詞義對應不等於用戶採用詞條，也不保證答前可見安全；僅作答後候選，工作包無法保證實際呈現時序，畫面、權利、母語、UI 和防洩答仍待驗。其他題未強配；本包不可發布。

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/eec6cfb2fb800da47455be3eee0ebfcd3baaf44b5c4d0f405204ddaa96b0d650.json)原 bytes SHA-256 `eec6cfb2fb800da47455be3eee0ebfcd3baaf44b5c4d0f405204ddaa96b0d650`；來源 `docs/content/scenes-three-audiences/au-realistic-silent-review-intake-2026-12-07/originals/tuji-au-bank-account-realistic-v2-review.json`。側車 6 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `64a15c5b104f1d7c779c1cfaa0209b60b8ad5b86a1b68632878f9e124758e06e`，當時版本（歷史） SHA `dc93124a00a8214112ceea25e2c26602ec83af35f690090b2c40a3f84d157322`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `c959c2d0fd4f0bc245d3a3041b4ddc7e6ccc256c8b1aeaf1a825fd0b5bef55db`，exit 1。不可發布，仍須獨立複核。

2026-12-18 補充逐語標題／摘要線索：見[側車](review-sidecar.json)；僅記唯一正選主題的靜態建議，盲測與實際時序待驗。前側車 SHA `cd03865c3a3210789d823e32e9ad9d26df0c007714bf04d33b30dd21b705aa56`、本版 SHA `195523f9273956721f456ac80d6049d140d20ffce8966e7ed2bb40ea4cdb25e1`；待獨立審查。既有必要安全與加價顯示不變。


## 2026-12-18 詞條與音檔合併

舊 [atlas-binding-isolated 基底](atlas-binding-isolated-2026-12-18/evidence.json) 已因 p1／p2 工作稿更新而過時，保留作歷史證據，不能以舊副本覆蓋現行稿。當時 [scene-working.json](scene-working.json) 已合併 `tax-file-number` 與既有 12 筆 p1／p2 音檔引用；[逐項合併證據](atlas-audio-merge-evidence-2026-12-18.json)固定原基底、詞條候選、音檔來源與 SHA。當時合併場面 SHA `cf5feb51c4aee9dac9c5f285cc4f46b835a38a3c25a0e2be30e5f6433be7c351`。

這是澳洲英語隔離工作稿，英文內容不寫入正式日文場面；不是正式 App 或可發布資料。詞卡限答後的實際時序、圖像與素材權利、母語審查、裝置驗證及未完成格式仍待查。合併前後 validator 均未通過，舊紀錄只適用其固定版本；本次合併仍待獨立複核。


## 2026-12-18 student p3 版本與原證據

p3 引用前工作稿 SHA `cf5feb51c4aee9dac9c5f285cc4f46b835a38a3c25a0e2be30e5f6433be7c351` 為歷史版本，當時版本（歷史） SHA `77abaa8f9326ea35d230ff7ffeb41b66acb33e4ed8fdfefe19c68a3a26aa77c9`；[版本綁定](student-p3-prior-rebinding-2026-12-18.json) 核對逐題反向移除新 p3 ID/audio 後完全回復前稿、混音 bytes 符合證據。原收件與側車未修改，不擴大採用；混音為 manifest 記述的單次 filtergraph，沒有獨立 fast/bed 雜湊，不證播放、聽審、權利、UI 或 App。待獨立複核。


## 2026-12-18 補查 p3 followup

前版工作稿 SHA `77abaa8f9326ea35d230ff7ffeb41b66acb33e4ed8fdfefe19c68a3a26aa77c9` 為歷史版本，當時版本（歷史） SHA `17b942a4407ec5aac7c441f341b171c1dc46febe6a58d6fdf6ca524c8b638cfa`。[followup 音訊證據](p3-followup-link-evidence-2026-12-18.json) 逐題固定同一 manifest 的文字、聲線、乾聲與最終混音 SHA；製作註記描述 1.25 倍及合成背景，沒有獨立中間音檔 SHA 或另行 verification pin。[前版證據版本綁定](p3-followup-prior-rebinding-2026-12-18.json) 可反向還原前版。原音、決議及題文保留；未播放或生成，母語、聽審、權利、App 與時序仍待驗。


## 2026-12-22 銀行 app 詞條

最新公開英語詞庫完整快照 1,488／1,488 筆，`app` 三問法均明示，繁簡三選項均含 app；[逐題收件、版本、詞條與音檔證據](reviewed-bank-app-word-2026-12-22/evidence.json)。圖片含齒輪，可能提示設定；詞條僅以 schema4 `afterResolution` 提案，題目解決後才應可見，實際 UI／跳過時序、盲測、圖片版權與兩端支持尚待核。schema3 歷史工作稿 SHA `17b942a4407ec5aac7c441f341b171c1dc46febe6a58d6fdf6ca524c8b638cfa`，schema4 候選工作稿 SHA `c96b3f3ccfd5b807a333a1b079cf430465a91117aa5ef479361cdc102ba17ed4`；舊側車與收件保持原版，不擴大用戶採用。前後驗證均未通過，請見證據與日誌；不可發布。
