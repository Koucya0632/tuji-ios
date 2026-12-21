# 澳洲診所三詞：內容工作樹可攜副本

此包原五份文字檔來自 web 隔離工作樹 commit `997b56c` 的 `docs/drafts/au-gp-atlas-candidates-2026-12-22/`，逐 bytes 保留；獨審文字 `candidates.json` SHA `e15b737951d8498906af1dc1c5b92782efd8cd9fef8bb980d66440fae92848b5`，原句、詞塊及限定複審記錄不變。原 README「未產生圖音」為原文字複審時的歷史狀態；後續圖片方向頁另存，本包不含圖片或音檔、不以原文字複審擴及素材。

新增固定場面 `scene-source.json` SHA `10964dea73dbcb27c143dd8160e1c9ff76620ee97e3621549694a7d627e3852b`，與複製時現行工作稿一致；附固定側車和題級原收件。三題的各自題版、來源版、九句問法與收件已逐一核對。固定時點不證明之後的場面仍同版，亦不代表用戶採用了新詞或詞圖。

新增 [prior-jp-first-visit.json](prior-jp-first-visit.json) SHA `ac00d623aed3f21d57073af3770ee660352c9e78e7514e278970ce3844c3f198`，保留既有未發布 `first-medical-visit`／初診；澳洲詞的「這間診所首次就診」與其「特定醫療機構首次就診」為相鄰重疊概念，需共同合併審核，不能各自建立正式詞。

新增 [dedup-scan.json](dedup-scan.json) SHA `8214ec26afe8e81273cfdf21daff96a3a7afaced6332ea6c3c381fb954cae2d3`，在固定 1,488／1,469 英日公開詞庫檢索有限詞形、ID 及繁中欄；命中記入台與牙科診所，非三個候選。此掃描不是完整語義去重，也不證目前線上正式詞庫及所有未發布候選。

`python3 verify-portable.py` 及 `python3 -O verify-portable.py` 只依本目錄離線執行，核候選與來源 SHA、原結構驗證、三筆題級收件和九句問法、舊初診候選及有限搜尋。圖片、音訊、素材權利、完整查重、IPA、CEFR、App 與所有入口防洩／盲測仍未通過；候選不得填正式 wordIds 或發布。未播放或解碼音訊。
