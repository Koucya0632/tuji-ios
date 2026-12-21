# au-hotel-housekeeping-shift：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成的 schema 3 稿；題前／答後、日文字幕、受審版本、回應譯文、畫面及動作留在 `review-sidecar.json`，不能把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `8ffe1067d9abb7e143ee9442e8490f166cec64bedabaeea79cf8f71111ce0370`、原始收件／範圍 `5eb93af5be81edf5a6776734cdab82a2628017acfb334f0a1ec4db4f7ec3987e`、隔離候選 SHA `fe9cc15154d1c8f7d5349695f07b55a430b3e47721217d2e7f33535d90f10439`。本包 6 題依同版來源核對繁簡選項、正選、問法及音軌；咖啡吧台採校準整合 v2 與固定題級證據。日文字幕採用不擴大為日文選項、介面或視覺；候選日文選項保留側車，未填入工作稿。前四題主管、後兩題房客，角色不可偷換；勿擾、進房及房務不當已完成。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅目標格式及初版。客群及權益沿隔離候選、仍須正式核定；title、summary 尚未填；一題已有 wordIds 工作候選，其餘未填。`tuji-track-sha256` 是內部綁定，不當正式問法 ID；現行 enum 不支持的角色不偷換，保留側車。舊例與待決文字不得作發布定案；題前不得提前展示答後個案。

`audio-evidence.json` 固定 24 筆音訊文字、來源、聲線與 SHA；工作檔只核 bytes 並複製，不播放、解碼或生成，不以雜湊冒稱已聽審、授權或擴大免重聽。純動作不造口語。圖片、角色、制度、安全、字幕與動作時序仍需另核。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 臨時目錄執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[補錄前歷史日誌](validator.log)有 26 行問題、驗證未通過，涉及 title、summary、wordIds、問法正式 ID、角色或無口語回應；逐項以日誌為準。前置欄位缺失可能使後續檢查未觸發，不代表後續已通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json 歷史版 `9adcdfdb0b483d118ab51ed085c471e28897557aaaadd57f6bb0f978cb8fffe7`
- review-sidecar.json `6c3fc580212058dc15ab6e3f73e154564dec4b4a5069d43597fbc7fec74e7984`
- audio-evidence.json `93d77f588aadcbb4733525d11583745eea8974b785f6c15e0293d460dbdb0157`
- validator.log（歷史） `e1b950f747c538e2129432aa63165a2c5b9be43c1cad70c817984396ad4a3098`

### 圖鑑詞條工作候選（待獨立複核）

本次於 1 題補入既有 zh-en 英文詞頭工作候選；逐筆來源、原句和限制見[批次證據](../au-wordids-batch-2026-12-17/evidence.json)，SHA-256 `910a0cca6da7bc87ffd5dca93340a777eb3509a684a5295aa4828579e987b0b1`。詞義相符不證澳洲變體、口音或素材已核。本次前 scene SHA `9adcdfdb0b483d118ab51ed085c471e28897557aaaadd57f6bb0f978cb8fffe7`，現行 `ab9a9444315edd082df50e90e9932d920b6836d6b167ee7f735e1b9d56529354`。既有日誌與舊審查僅適用歷史版本。以現行工作稿隔離重跑的[驗證日誌](validator-wordids-2026-12-17.log) SHA `4a98fa6ef6d3acee9f23e0959749e7a442ecdf5478749a0387ceef7a2ed21c7c`，exit 1，25 行，仍未通過。

詞義對應不等於用戶採用詞條，也不保證答前可見安全；僅作答後候選，工作包無法保證實際呈現時序，畫面、權利、母語、UI 和防洩答仍待驗。其他題未強配；本包不可發布。

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/5eb93af5be81edf5a6776734cdab82a2628017acfb334f0a1ec4db4f7ec3987e.json)原 bytes SHA-256 `5eb93af5be81edf5a6776734cdab82a2628017acfb334f0a1ec4db4f7ec3987e`；來源 `docs/content/scenes-three-audiences/au-realistic-review-intake-2026-12-07/originals/tuji-au-hotel-housekeeping-realistic-v3-review.json`。側車 6 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `ab9a9444315edd082df50e90e9932d920b6836d6b167ee7f735e1b9d56529354`，現行 SHA `1bc10fe8bdd529084ce5594918bb89e5843dd622ef17fc8b9e89bc3c12939c22`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `7c018c870fcf9270e7a0cfc6eee2e594b6bc89a998ccfca7d9ae613d036899e8`，exit 1。不可發布，仍須獨立複核。


## 2026-12-18 p3 引用與既有證據

本次 p3 前版場面 SHA `d2e890b1f530d9cd43cfa36968a4adb1b96a23e875badb0c0708ac3aea17da8d` 為歷史版本，現行 SHA `7da5e9c4d0f4f3788cad5edae1a9e5143e74e795ef88ad650346e5982f48e888`；[p3 與既有證據版本綁定](p3-prior-evidence-rebinding-2026-12-18.json) 核對移除新 p3 ID/audio 後逐題與前版完全一致，原證據及收件均保留。此為隔離工作稿；來源、聲音權利、母語、App 播放／時序及格式驗證仍未完成。


## 2026-12-21 已審說話者合入工作稿

現行 [scene-working.json](scene-working.json) SHA `ce8627663c5c9f9e7991430f557588548c535b8191b09d86216d1a76b8b53284`，先前 `7da5e9c4d0f4f3788cad5edae1a9e5143e74e795ef88ad650346e5982f48e888` 與本頁舊 pin 均為各自歷史版本；舊稿逐 bytes 保存在 [scene-before.json](reviewed-roles-integrated-2026-12-21/scene-before.json)。已依逐句同題、文字、聲線、原始角色及音檔 SHA 加入 12 supervisor、6 guest；題目 ID、revision、文字、選項及原音不變。移除所列 speaker 並還原 schema 3 後等於舊稿。schema 4 只用於隔離工作稿，不代表正式 index、App 或 shelf 已接。

[逐句證據](reviewed-roles-integrated-2026-12-21/evidence.json) SHA `88b4961ece2e1b79ed9206056cae35f4eba6355a13a17d8913eae9c943fc8768`，現行側車 SHA `b68af56f214f8d74bc481195aa1d13bb45e33c0238d4bf3beaaa9ce9aede650b`；既有側車與證據 pin 保留歷史，不擴大用戶對角色 enum、聲音、UI 或時序的採用。42 個舊音檔均核 bytes 且未修改，未播放或解碼。使用者已表示母語審查通過，仍不代表聲音權利、最終素材或 App 驗收。

固定驗證器（SHA `02ad8966564292f6b92490cfb8db82a376da37139051d37702125e1b9fcefab6`）在臨時目錄放入全部現有音檔、未提供詞表，[前](reviewed-roles-integrated-2026-12-21/validator-before.log)／[後](reviewed-roles-integrated-2026-12-21/validator-after.log)皆 exit 1，分別 23／5 條問題；後版尚缺 5 題 wordIds。結果不代表詞條實際存在、音質、權利或發布已驗。

[可重跑驗證器](reviewed-roles-integrated-2026-12-21/verify.py) 核對逐句來源、音檔 bytes、歷史側車及前後 validator；若現行主稿已不同，會明示只驗本次封存版，不能將結果冒稱適用現行主稿。可用 `python3 -O` 執行，驗證不依賴 assert。
