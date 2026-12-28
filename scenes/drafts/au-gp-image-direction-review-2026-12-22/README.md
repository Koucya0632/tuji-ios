# 澳洲診所三詞圖片方向審稿

本地 8768 可開 `http://127.0.0.1:8768/au-gp-image-direction-review-2026-12-22/`。三詞各自顯示 v1/v2、問題、獨立方向、備註、單詞暫存與單詞匯出；亦可全頁保存或匯出。未決及其備註可保留；「提供新方向」必須填內容，坐下等候的「保留 v2 盲測」不代表採用或發布。暫無圖需產品支援。首次就診與既有未發布日本初診候選須合併；本頁不審保險資格或醫囑。

原圖從 web 隔離工作樹 `docs/drafts/au-gp-atlas-candidates-2026-12-22/image-candidates/` 複製、逐 bytes 對照。頁面啟動時檢查固定 manifest 及六圖 SHA，若不符或不可取得禁止匯出；這是檢查當時的 bytes，不證明日後檔案不可改。manifest SHA `bc2c26565288fbb1f5e1a0bab209a9c7c672e49b7739c6bf33970c10719678b4`；三詞文字來源為 web commit `997b56c` 的 `candidates.json` SHA `e15b737951d8498906af1dc1c5b92782efd8cd9fef8bb980d66440fae92848b5`；圖片目視紀錄來源 SHA `af73ecb92fef2c33c705bf16b9deb47600cf89ba8119497ca26fb9816637b5a7`。以上只綁定審稿版本，不代表已通過素材權利、產品盲測或發布。

頁面使用專屬 localStorage key 與 Web Locks；完整驗證後才還原，空字串也視損壞、保留原始資料。偵測到衝突、不支援鎖或存取失敗時不覆寫，仍可匯出標記為未保存或衝突的草稿；可以讀取的原暫存可下載備份。單詞暫存只寫該詞與先前已保存項，其他未保存修改保留在畫面並維持離頁提醒。JSON 含使用者輸入原文，分享前應檢查；不自動傳送。

## 隔離驗證

- `node test-storage.cjs`：鎖等待時編輯、單詞暫存、無效輸入、損壞／空字串、衝突、不支援鎖與儲存失敗，使用純假 storage/locks。
- `NODE_PATH=<含 jsdom 的 node_modules> node test-dom.cjs`：隔離 DOM 檢查圖片篡改拒絕、部分匯出、必填及保存狀態；並非真瀏覽器。
- `python3 test-browser.py`：本機 Chrome、Python websocket-client、臨時 profile 與臨時埠，實跑來源雜湊、單詞保存／匯出及完整保存／匯出；不使用既存瀏覽器資料，結束清理自己的 profile。此測試未證真實使用者所有瀏覽器或素材權利。
