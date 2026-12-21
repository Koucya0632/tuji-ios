# 機場巴士 p2 版本與發行邊界獨立複核

受審 README SHA `e81266565df1fa348e8194c3484d16e82831782ee16711566a6b4709a1978f86`；前稿 SHA `ff1aca7d1be8aba66043db75175d5b241cc07815eb5483e1843e510ac38f332d`、現稿 `6b32b233db02b793320ddd00d7e7b761edb06e4cc2a563e75c112c14cb16be1f`。獨立逐題把現稿六個 `.p2.accepted-kore` ID 移除後綴，JSON 結構與前稿完全相等。六題依次 destination、departure-time、party-size、one-way、boarding-point、luggage；其他內容未隨此階段改動。

六個新 ID 對應的本機音檔 SHA 與固定聲音採用綁定記錄 `29cf675eaad45c53b7f8c37828e4c69e5dde8e972a3dd75d389b911b1a762044` 一致。該記錄稱使用者接受指定乾聲並引用原收件 SHA `3cce56e38bf73615a64e80c3a09cd3a3eb8d7d6cbcd102b8f8f271154ac11078`；本次未獨立取得或核該原收件 bytes，接受的範圍以二手固定記錄為據，不擴為 ID 命名、p3 混音、正式整合或其他聲音的接受。既有音檔無須由此推定重製或重聽。

2026-12-21 公開目錄快照 SHA `c847b326e2fafe7d3487586aa73ec05c589a185f4ccf4f53ef007dae7b97a529`，獨立計算恰 22 個唯一 ID，無 `airport-bus`（另有不同的 `airport-check-in`）。這只支持該固定時點索引缺席，不證現今狀態、其他來源或用戶的 debug／歷史快取及進度。未重查線上目錄或受阻場面包。

本機 iOS `Tuji/Core/Scenes/SceneProgress.swift:210`、`217` 與 Android `core/scenes/src/main/kotlin/app/tuji/android/core/scenes/SceneProgress.kt:164`、`171` 依 usedPhrasingIds 選擇未使用之問法；如果舊 ID 曾存在進度而未遷移，新 ID 可能視為未聽過、重新選到同一句，具體取決於複習階段與其他已用 ID。這是程式行為風險，未實測舊進度或證明任何用戶受影響；需工程確認兼容與裝置測試。

受審 verifier 在本機正常／`-O` 均通過固定來源、六筆逆向與乾聲綁定及索引缺席；另作獨立結構還原、hash 與索引唯一數量驗算。本次未播放、解碼或修改音檔，也未訪受阻素材；不推定正式發布、權利、母語、UI 或使用者已批准新 ID。
