# 機場巴士 p2 穩定 ID：隔離包裝候選

**未採用、不可發布。** 本包在獨立目錄把六個工作稿 `.p2.accepted-kore` 問法 ID 恢復成歷史 `.p2`，並將現稿引用的 Kore bytes 各複製為符合 validator `${id}.mp3` 的候選檔名；六筆每句只改 ID 與 audio 共 12 欄，文字、角色、聲線與其他所有場面資料均不變。原工作包的 Aoede `.p2.mp3` 及 Kore `.p2.accepted-kore.mp3` 全部保留原位，沒有覆寫、重新命名、修改或播放。

| 題目 | 原 ID／候選標準檔 | Kore 來源及候選 SHA-256 |
|---|---|---|
| destination | `airport-bus.destination.p2` | `ee1987dd16dde8dda31446626769879671bee92db84075753ed85a39213a7963` |
| departure-time | `airport-bus.departure-time.p2` | `23f6510b5f428967ba9d14113aed26dd17f1eeef3fd10bba0b196c1f6a93833a` |
| party-size | `airport-bus.party-size.p2` | `08ccc730dbbd80f3b427fa445b14b59a06130f68c8c0eef2d7cfa85ed4c0af4f` |
| one-way | `airport-bus.one-way.p2` | `c5c5e7a7cfd2354e554def2a7507f8e0674c2f613a886467d1f6b37db1396ac0` |
| boarding-point | `airport-bus.boarding-point.p2` | `8a1a7a1a0af5dace6ff1f21b5a8c5eef15a9903dd9c1c608782d76d397c9f5fb` |
| luggage | `airport-bus.luggage.p2` | `5d3eb5d683b16f25b33d4306067ed5e8c717ac7116b94863617111033ce7d669` |

每列標準檔名為 ID 後加 `.mp3`，Kore 來源及輸出檔名、30 個來源／副本 SHA 均在 [evidence.json](evidence.json)。候選 `audio/` 含 30 個獨立副本：六個標準 `.p2.mp3` 的內容是 Kore，其餘檔名的 bytes 與原目錄一致；原 Aoede 同名檔仍在**原工作包**中，並未放到候選內與標準檔碰名。這不覆蓋原素材，但候選同名檔與來源的 Aoede 內容不同，整合前須明確處理包裝及回退，不可直接覆蓋正式資源。

聲音接受以固定的 [指定乾聲次級綁定](../user-voice-acceptance-binding-2026-12-18.json)為據；未獨立確認該紀錄所引用原始收件 bytes。乾聲接受不等於本打包、舊 ID 新音、聲音權利或用戶進度變更已批准。六個問法 ID 重新對回固定前版，僅是資料比對，不證雙端既有進度、usedPhrasingIds、快取或已發布用戶之相容；須工程實測與用戶確認。

固定 [validator](validator.mjs) 對原稿和候選分別檢查，兩份[完整日誌](validator-after.log)完全相同、exit 1、12 錯：六題缺詞及六個 p3 與首練同聲。檔名對應通過不能代替音訊聽審、場景／圖像權利、答前時序、母語、boarding/luggage 三語待決或上線。沒有將此候選接主稿。

來源稿 SHA `6b32b233db02b793320ddd00d7e7b761edb06e4cc2a563e75c112c14cb16be1f`、候選 SHA `13b29d0a2f8e46a6b8f3f9c8674666f257b8cf393b10f089aadd8bae731039b1`、證據 SHA `3d30f31034b5001d4c659b918c8a3062f60e5462a906ed6b585f876d975db152`。`python3 verify.py` 與 `python3 -O verify.py` 核所有來源與候選 bytes、六條 ID 還原、12 欄逆向差異與前後完整 validator；驗證未播放音訊。`build.py` 拒絕覆蓋本包已有輸出，不應直接重跑；如後續另建版本須保持既有資料與來源不變。
