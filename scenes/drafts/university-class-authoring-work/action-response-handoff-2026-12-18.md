# 大學課堂三題動作回應交接（不可發布）

固定場面 `scene-working.json` SHA `7afe6e78deaf508037a426aa4e4fd171f8d01da8cf28498d0b5ec2925a8ae1cd`；`review-sidecar.json` SHA `4d54ac4df8cd113399e785f0e5ad93a13bd3fa34244bd263a9b134566b9b1625`；來源逐題稿 `../university-class-normalized-working.md` SHA `dd27631e315ea82cf03b876469952eef18995a28e8e0eebf825d94fa65269fe5`。題級舊版採用不外推逐語、聲音、動作 UI 或正式發布；問法 ID 為工作稿提案，進度相容待驗。

- `university-class.handouts`：來源動作「把講義傳給後方的同學」，來源口語 response 為空；場稿 response.text 空。
- `university-class.page`：來源動作「打開第十二頁」，場稿 response.text 空；保留目前 p3，不把未採替代問法當既定決定。
- `university-class.pairs`：來源動作「兩人組隊」，場稿 response.text 空。

這三項是待顯示的動作提示，並非可推定的口語台詞或現實操作已完成；目前空字串會被驗證器判錯，不能以虛構台詞、音檔或放寬 guard 掩蓋。工程需決定可表達無聲動作的正式資料契約與回應顯示時序，再在雙端實作及驗證；不可把答後資訊移至題前。前述動作出自逐題稿/側車，不表示現行 App 已呈現。

以臨時隔離目錄執行既有 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`，退出碼 1，共 62 行，三題各有 `response.text is empty`；完整 [日誌](validator-action-handoff-2026-12-18.log) SHA `766d58f5b83b0cbaeccb785700622c36f85d5fb1a1225663822f2a42393c6c65`。這不是唯一錯誤，詳見日誌；無法證明裝置、母語、權利及顯示時序通過。未改場面、音訊、App 或 validator。待獨立複核。
