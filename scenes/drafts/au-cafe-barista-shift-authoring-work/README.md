# au-cafe-barista-shift：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成的 schema 3 稿；題前／答後、日文字幕、受審版本、回應譯文、畫面及動作留在 `review-sidecar.json`，不能把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `b82c894368c07834cfcc3f2aeccefeb2660bed8579405c1a3b1b7cd1f4666c6a`、原始收件／範圍 `校準整合題級收件範圍見側車及歸一稿`、隔離候選 SHA `02b19d392ff22e45c2069548c181a924fc82582256e543d1c4631dc2ec966f1d`。本包 6 題依同版來源核對繁簡選項、正選、問法及音軌；咖啡吧台採校準整合 v2 與固定題級證據。日文字幕採用不擴大為日文選項、介面或視覺；候選日文選項保留側車，未填入工作稿。校準場景學習者為店員、顧客說話；展示終端不代表付款完成；校準免重聽僅限原範圍。

**以下為 12/18 回覆前歷史紀錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅目標格式及初版。客群及權益沿隔離候選、仍須正式核定；未核定的 title、summary、wordIds 不填。`tuji-track-sha256` 是內部綁定，不當正式問法 ID；現行 enum 不支持的角色不偷換，保留側車。舊例與待決文字不得作發布定案；題前不得提前展示答後個案。

`audio-evidence.json` 固定 24 筆音訊文字、來源、聲線與 SHA；工作檔只核 bytes 並複製，不播放、解碼或生成，不以雜湊冒稱已聽審、授權或擴大免重聽。純動作不造口語。圖片、角色、制度、安全、字幕與動作時序仍需另核。

## 隔離純資料驗證

**以下為 12/18 回覆前歷史紀錄；現況見下方更新。** 臨時目錄執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[完整日誌](validator.log)有 26 行問題、驗證未通過，涉及 title、summary、wordIds、問法正式 ID、角色或無口語回應；逐項以日誌為準。前置欄位缺失可能使後續檢查未觸發，不代表後續已通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json `39993e100521e5e930b413013150c8643a88745f53aabe1ec734e2f06602bdc9`
- review-sidecar.json `b11644f913b6c265f4aca01354d49f3c0c37b74bfebe5c7273bc2a9b5f87fb5e`
- audio-evidence.json `f9b35ef414ab22076dc3eacb4dcfb80e33e5dad0ca53596fa28a65081ce541fc`
- validator.log `792c20a8d5a22413b6db6edef98ecbc6e1925c76b3cfd58f26c114c4833aacff`

### 咖啡雙場共用內容依賴（待獨立複核）

側車補入原需求所定的共用菜單、杯量與背景，以及特定 small／large 候選的答後時序和題級收件範圍。原題、音軌及實際素材未改；候選不代表圖像、權利或 UI 已採用／接線。側車前版 SHA `b11644f913b6c265f4aca01354d49f3c0c37b74bfebe5c7273bc2a9b5f87fb5e`，現行 `c011998c7e0784be9dda347681530ae2d0b7f0f09f4a4076b0522f931154a144`；既往審查僅適用各自固定的舊版。場面工作稿未變，先前驗證結果不因此變成通過。

### 咖啡雙場原始題級收件（待獨立複核）

[兩場合用的 v5 原始匯出](../au-cafe-order-authoring-work/cafe-v5-accepted-original.json)保留原 bytes，SHA-256 `0c63fc9e985bcc1bcd08912388d9318693a85341c2bcf11780ed72379025705d`；依既有 12/07 收件記錄，12 筆題級可採用、意見空白；本次僅與本機保存 originals 逐 bytes 比對，最初 Downloads 資料夾目前不可得，不能單靠本輪證明最初下載或非測試。[逐題版本對照](../au-cafe-order-authoring-work/cafe-v5-receipt-version-map.json) SHA `a1c2f86f809e121fc53acbd6871890d8d30c946419a22fb39155cb12abde5652`。吧台工作證據使用校準整合來源，不能把 v5 來源版本視為相同；點餐 order 的音軌綁定來源與 v5 題級來源不同，其餘逐題依對照，不推定不同版本獲採用。收件只限各自題目和版本，不延伸聲音、圖片、權利或 App。

## 2026-12-18 標題摘要

使用者對[固定頁面](../calibration-titles-response-2026-12-18/README.md)回覆「沒有意見」，依頁面逐字填入適用語言；此回覆僅限該候選文案，不涵蓋題前顯示時序、防洩答、題目、素材、權利或 App。區役所與 IC 題前線索仍待驗。此前審查及驗證僅適用各自舊版本；修改前 SHA `39993e100521e5e930b413013150c8643a88745f53aabe1ec734e2f06602bdc9`，現行 SHA `204bd7a043f996cd65f0455f566800dd6907c2a05b5a007e57a245df089d76ac`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `01360213bace521191e463f6c1a3685924cdfccabcd370da0bcb39ec8d98f50f`，exit 1。不可發布，待獨立複核。


## 2026-12-18 p3 最終混音版本

前版場面 SHA `bd7d5a0b56531483529ef618f9474b51e72ed3cb5245c0d3e50c9053faaee05f` 為歷史，現行 SHA `c77cf9a095239455ae8ce3b2a3a9bfcc9c5b0750a842154baeb3be2d492a6776`；[既有證據重綁](p3-calibration-prior-rebinding-2026-12-18.json) 核對逐題反向移除新增 ID/audio 可還原前稿，保留原收件與原音。依使用者既有決定，最終混音不需再聽；來源權利、母語、App 及實際播放未驗。待獨立複核。

## 2026-12-21 顧客角色整合至工作稿

主工作稿從歷史 `c77cf9a095239455ae8ce3b2a3a9bfcc9c5b0750a842154baeb3be2d492a6776` 更新為 `a4cdda791b0735ea5140699331720daa5a8c4a7128ac6c3ef11d590aed256867`，schema 3→4、revision 不變；18 句依來源逐句加入 customer，去除角色並還原 schema 後等於舊稿。舊稿、舊側車及原 README 保存在 [證據目錄](reviewed-customer-integrated-2026-12-21/)，42 個舊音 bytes 保留。原題級收件只適用各自版本，v5 與校準來源不同，不推定新角色或聲音獲採用。

[逐句證據](reviewed-customer-integrated-2026-12-21/evidence.json) SHA `1dcd51a89d424931054d430c272729a6c9211ee45906dc22712ae89eb4d5bc0d`；現行 sidecar SHA `0bf29e6acd940c7db40e28a8cf087c0d6bcf8b85365122ec113de9154df261e6`，先前 pin 為歷史。固定驗證器以全部 42 段音及未提供詞表在臨時目錄執行，前 24／後 6 項，均 exit 1；不代表詞條、音質、權利或 UI 通過。來源角色只為內容提案，仍需獨立審查、素材權利、App 時序與進度相容驗證；未播或解碼音訊，不得發布。
