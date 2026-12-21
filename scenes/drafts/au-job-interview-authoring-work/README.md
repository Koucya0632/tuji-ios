# au-job-interview：結構化內容工作包

**不可發布、含答案、非盲測；本輪合入待獨立複審。** `scene-working.json` 為未完成的 schema 4 稿，先前 schema 3 為歷史版本；題前／答後、日文字幕、受審版本、回應譯文、畫面及動作留在 `review-sidecar.json`，不能把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `9184ee8ecc23e9bb2920b7a79c4bad2c00abe682cd92bf61d10d99b460e13926`、原始收件／範圍 `96dab2059cf490ebcabaec14798e9c564babc153cce59175a4a6f19bd73da83a`、隔離候選 SHA `e160f475c5b4dcded890aa34d478df9d223835401ec297756f8c1cb7f536439e`。本包 6 題依同版來源核對繁簡選項、正選、問法及音軌；日文字幕採用不擴大為日文選項、介面或視覺；候選日文選項保留側車，未填入工作稿。歷史狀態：start-date「最早／多快」曾待使用者審查；後續使用者決定見下方，舊題保留歷史，不推下週一是最早。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅目標格式及初版。客群及權益沿隔離候選、仍須正式核定；title、summary 尚未填；一題已有 wordIds 工作候選，其餘未填。`tuji-track-sha256` 是內部綁定，不當正式問法 ID；現行 enum 不支持的角色不偷換，保留側車。舊例與待決文字不得作發布定案；題前不得提前展示答後個案。

`audio-evidence.json` 固定 24 筆音訊文字、來源、聲線與 SHA；工作檔只核 bytes 並複製，不播放、解碼或生成，不以雜湊冒稱已聽審、授權或擴大免重聽。純動作不造口語。圖片、角色、制度、安全、字幕與動作時序仍需另核。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 臨時目錄執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[補錄前歷史日誌](validator.log)有 26 行問題、驗證未通過，涉及 title、summary、wordIds、問法正式 ID、角色或無口語回應；逐項以日誌為準。前置欄位缺失可能使後續檢查未觸發，不代表後續已通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json 歷史版 `def0057976aaf105b063813ea24e1e78b665a717c8e6ce6d87f2b973dd93cdbe`
- review-sidecar.json `b0eabbc1968efdbb8bf207476573b05e30223aa0e6763b577683420b885b6c9a`
- audio-evidence.json `2b1b6412b2a2a9c7d10c46c7beb668d533f4d46bfe7453fd218079b44145802e`
- validator.log（歷史） `f0825a009a358d19e6bfde061d4b5b0d864a808b99c99a503ccfb27206be7dc2`

### 圖鑑詞條工作候選（待獨立複核）

本次於 1 題補入既有 zh-en 英文詞頭工作候選；逐筆來源、原句和限制見[批次證據](../au-wordids-batch-2026-12-17/evidence.json)，SHA-256 `910a0cca6da7bc87ffd5dca93340a777eb3509a684a5295aa4828579e987b0b1`。詞義相符不證澳洲變體、口音或素材已核。本次前 scene SHA `def0057976aaf105b063813ea24e1e78b665a717c8e6ce6d87f2b973dd93cdbe`，當時版 `885e7f9ba7bca87cd8d220ff68dcd7c2c1872932c686fb6abdd2cb4c55e95b73`。既有日誌與舊審查僅適用歷史版本。以當時工作稿隔離重跑的[驗證日誌](validator-wordids-2026-12-17.log) SHA `242b0788e16965d35031890f1baa11564568eee884437dd39f34750c390c025d`，exit 1，25 行，仍未通過。

詞義對應不等於用戶採用詞條，也不保證答前可見安全；僅作答後候選，工作包無法保證實際呈現時序，畫面、權利、母語、UI 和防洩答仍待驗。其他題未強配；本包不可發布。

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/96dab2059cf490ebcabaec14798e9c564babc153cce59175a4a6f19bd73da83a.json)原 bytes SHA-256 `96dab2059cf490ebcabaec14798e9c564babc153cce59175a4a6f19bd73da83a`；來源 `docs/content/scenes-three-audiences/au-realistic-silent-review-intake-2026-12-07/originals/tuji-au-job-interview-realistic-v2-review.json`。側車 6 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `885e7f9ba7bca87cd8d220ff68dcd7c2c1872932c686fb6abdd2cb4c55e95b73`，當時版 SHA `249c94344976559a4175aa12a953228a90b5a0ce8f8c55855efa9444f72ce5cf`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `7314815c2476b11a550fb14fe7b5a55afb38ce9ae9c7fcc736d914cf20f5d4d8`，exit 1。不可發布，仍須獨立複核。

## 已接受摘要的答前限制

[側車](review-sidecar.json) 記錄同字直接指向唯一正選的題目及答前不可展示摘要的限制；顯示時點未經使用者決定，仍須防洩答與 UI 驗證。側車修改前 SHA `b0eabbc1968efdbb8bf207476573b05e30223aa0e6763b577683420b885b6c9a`，本版 SHA `bb7713c9404bd88ee6ab1024ae05506334df9900dd78bafa8e1a19e0b84e9913`；既有審查只適用其固定舊版本。本次待獨立複核。

2026-12-18 補充逐語標題／摘要線索：見[側車](review-sidecar.json)；僅記唯一正選主題的靜態建議，盲測與實際時序待驗。前側車 SHA `bb7713c9404bd88ee6ab1024ae05506334df9900dd78bafa8e1a19e0b84e9913`、本版 SHA `c1253b73082de688d18db9522dd1ee9a600a7d2bdfe0b47e519980b2719afae5`（此為前版，見下方修正）；待獨立審查。既有必要安全與加價顯示不變。

獨審修正：au-job-interview.availability 改列可能主題線索，不能證明唯一揭答；保守題前限制及盲測待驗，並非 App 時序決定。側車前版 SHA `c1253b73082de688d18db9522dd1ee9a600a7d2bdfe0b47e519980b2719afae5`、當時版 SHA `363406c506d7e1e839056aec60359e0a9a3a55d2caa0c5d605c5d39998bad627`，待原審複核。


## 2026-12-18 p3 引用與既有證據

本次 p3 前版場面 SHA `d48928cb58112182f37384c967ed60be1a0a0aabf6834096bfdff9eb0e57e5a6` 為歷史版本，當時版 SHA `d28f3dede4fd87e81f35089c9a853f1ecc18f1c7a20f80b6346ffcce31dcf417`；[p3 與既有證據版本綁定](p3-prior-evidence-rebinding-2026-12-18.json) 核對移除新 p3 ID/audio 後逐題與前版完全一致，原證據及收件均保留。此為隔離工作稿；來源、聲音權利、母語、App 播放／時序及格式驗證仍未完成。 到職日 A 決定仍依原始收件；p2 的 earliest 與 p3 的 how soon 和 p1 不保證完全等義，須母語／內容複核。


## 2026-12-18 面試經驗圖鑑候選

前場面 SHA `d28f3dede4fd87e81f35089c9a853f1ecc18f1c7a20f80b6346ffcce31dcf417` 為歷史，當時版 SHA `9b05de5b10866a26a7fbeb1b420b723aa114b567908845e829dfbfc48fe9af81`；面試經驗題的三句問法均提 restaurant，題前與三個選項亦都已提餐廳，不以地點暗示有無工作經驗。固定公開英語詞庫的 `restaurant`（餐廳）已加為詞條候選，非工作經驗本身。[語義及範圍](experience-word-candidate-evidence-2026-12-18.json)、[原決定重綁](experience-word-prior-rebinding-2026-12-18.json)。圖片、地區、權利、可及性與實際題前時序未驗；到職日 A 及原音保持，待獨立複核。

11 題用戶建議決定的歷史主稿版本見 `../eleven-decisions-main-integration-2026-12-18/evidence.json` SHA-256 fee2453dd1f499e7c069e459e178252722de29dea8c13bdbf768e110835bc3c8；當時側車 SHA-256 5838bf6eb2adbd6885c34960450ceadb9f666d82f7d24a802df0de0afe6b0a45。舊版 pin 為歷史；新問句需新音及驗證，不擴大舊決定。


### 主管角色合入（2026-12-21）

將同版逐句證據核實的 18 句 `manager` 合入 schema4 工作稿；原問法、用戶改寫、題目及音檔保留。保留面試開始日期等既有決定與限制，不以此擴大聲音採用。音權、顯示時序、素材與 UI 待驗，schema4 shelf 關、不可發布。

[證據](reviewed-manager-integrated-2026-12-21/evidence.json) SHA `f8fc47903d3cbcc13fd0199e4afa37ae7a0db165de6d623f537cb19bbd8b7700`，scene SHA `d0a41874a5ced7ede2a6c6e3057db2c25d605397fab56c18ecab4b6d2aba6f9a`，sidecar SHA `6ef20376a85a6e210189565e3195b525c3bac8c8a7e144f5b0bd96709f6e7d33`。固定 iOS 07424b1 validator 與全部原音前／後 exit 1／1，22／4 項；先前版本與驗證均為歷史。


### 答後詞條（2026-12-21）

依固定公開英文詞庫與三問法，availability、weekend 題各加 `availability`（可上班時段；週末是其具體範圍），並與既有 trial 題 `trial-shift` 一同加 `wordReveal=afterResolution`。只處理答案型詞條，不能把可上班時間說成已排班或把試工說成已完成／一定合法。既有已採摘要含可上班時間主題，先前側車仍標可能線索、須盲測；詞圖/音權、兩端實際 UI、詳情/反向/回顧與版本兼容待驗，schema4 shelf 關，不可發布。

[逐題證據](reviewed-protected-wordids-2026-12-21/evidence.json) SHA `26c0f2e7756af75c2c54a571b4e6f64fdd99db572d8846db8eb0f0a053db9526`，scene SHA `2150ef3c5083c7c347daad5dfbfb6a2879f61a72182cbe10a2abcb99c66b9d71`，sidecar SHA `3fcf098373486248c8252e3c3b593ec4ed4264bff00934410d11221e6d9f913e`。固定 806df39 validator 全音前／後 exit 1／1、4／2 項；舊 manager 合流與 SHA 為歷史、原資料不改。
