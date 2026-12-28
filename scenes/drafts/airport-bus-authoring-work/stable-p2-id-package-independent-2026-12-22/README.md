# 機場巴士穩定 p2 ID 隔離包獨立複核

受審 README SHA `b8243a11e2813dc9025da569460ab375ca338520b821a1bdd4a0a145e2b1d198`、候選 `13b29d0a2f8e46a6b8f3f9c8674666f257b8cf393b10f089aadd8bae731039b1`、evidence `3d30f31034b5001d4c659b918c8a3062f60e5462a906ed6b585f876d975db152`。結論：固定資料比對與隔離複製通過；包裝、權利、App 整合及採用仍待決，不能發布。

現稿 SHA `6b32b233db02b793320ddd00d7e7b761edb06e4cc2a563e75c112c14cb16be1f`。候選六題 destination、departure-time、party-size、one-way、boarding-point、luggage 各將 `.p2.accepted-kore` 的 ID 與音檔路徑改回 `.p2`，共 12 欄；逆向變更後完整結構等於現稿，六問 ID 與更早前版一致。其餘文字、角色、聲線和欄位未改。

| 題目 | Kore 來源及隔離標準名副本 SHA-256 |
|---|---|
| destination | `ee1987dd16dde8dda31446626769879671bee92db84075753ed85a39213a7963` |
| departure-time | `23f6510b5f428967ba9d14113aed26dd17f1eeef3fd10bba0b196c1f6a93833a` |
| party-size | `08ccc730dbbd80f3b427fa445b14b59a06130f68c8c0eef2d7cfa85ed4c0af4f` |
| one-way | `c5c5e7a7cfd2354e554def2a7507f8e0674c2f613a886467d1f6b37db1396ac0` |
| boarding-point | `8a1a7a1a0af5dace6ff1f21b5a8c5eef15a9903dd9c1c608782d76d397c9f5fb` |
| luggage | `5d3eb5d683b16f25b33d4306067ed5e8c717ac7116b94863617111033ce7d669` |

獨立計算六個 Kore 來源、副本與指定乾聲次級採用綁定記錄 hash 均相符，來源和副本 inode 不同；六個原工作目錄中同名 Aoede 檔仍存在且 hash 不同。受審 verifier 核原與副本各 30 檔清冊、候選僅六個標準 p2 檔名的 bytes 不同；所以原 Aoede 保留在原工作目錄，候選目錄的同名位置是 Kore，整合不可直接覆蓋舊檔而忽略回退。來源比對僅證位元組，不證聲學、權利或聲線演出。

次級綁定記錄 SHA `29cf675eaad45c53b7f8c37828e4c69e5dde8e972a3dd75d389b911b1a762044` 指向原聲音收件 SHA `3cce56e38bf73615a64e80c3a09cd3a3eb8d7d6cbcd102b8f8f271154ac11078`；本次未獨立取得原收件 bytes，故接受範圍以二手固定記錄為據，不能推及本新打包或新混音。既有接受音檔不因標籤變更推定需要重製或重聽。

正常與 `-O` 受審 verify 均通過 12 欄逆向、檔案及 validator 完整日誌核對；兩版 validator 均 exit 1，六題缺 wordIds、六個 p3 同首練聲線，共 12 錯。ID 恢復改善資料比對基礎，但未驗證雙端實際進度、緩存、上線歷史或裝置使用；boarding／luggage 三語、圖像／權利、母語及答前時序亦待處理。本次未播放、解碼、修改或生成音檔，未訪受阻資源。
