# 機場巴士 Kore p2：版本與發行證據界線

六題各有一個 `.p2.accepted-kore` 問法 ID，是為新音檔命名作的工作稿提案；原 p2 ID 保留在前版，原 Aoede 檔保留。固定 [ID 修訂證據](../kore-p2-id-revision-evidence-2026-12-18.json) SHA `74d6b99000f95fdabc9992d761fdbd335cf416fb47e10a69b9758305d90c8065` 對應六筆及各音檔 SHA；六個 ID 逆向還原後資料結構與前版 `ff1aca7d1be8aba66043db75175d5b241cc07815eb5483e1843e510ac38f332d` 完全一致，現稿 `6b32b233db02b793320ddd00d7e7b761edb06e4cc2a563e75c112c14cb16be1f`。這是 ID 提案，不能說使用者已明確核准新 ID、`usedPhrasingIds` 或舊進度相容。

[聲音綁定紀錄](../user-voice-acceptance-binding-2026-12-18.json) SHA `29cf675eaad45c53b7f8c37828e4c69e5dde8e972a3dd75d389b911b1a762044` 記使用者接受指定乾聲，且明列 p3 混音、母語、權利與整合未完成；它引用原收件 SHA，本次未重新獨立確認原收件 bytes，因此對接受範圍的陳述以此固定次級記錄為據。六個當前 p2 的聲線及音檔 SHA 與該紀錄及 ID 提案一致；不推及新混音或其他音檔。

現稿六題各缺 wordIds，六個 p3 與 first 標相同聲線，固定完整 validator 12 錯見[角色盤點](../current-role-speaker-gap-audit-2026-12-22/README.md)；另外 boarding-point、luggage 的三語前提候選均待用戶決定。

2026-12-21 公開目錄 GET 快照 SHA `c847b326e2fafe7d3487586aa73ec05c589a185f4ccf4f53ef007dae7b97a529` 含 22 個 ID，沒有 `airport-bus`；[快照紀錄](/Users/rex/Desktop/tuji/docs/content/scenes-three-audiences/existing-audience-live-index-2026-12-21/README.md)僅證當次索引，不證現在、裝置快取、後端場面檔、素材、權益或正式發布狀態。本次未重讀受阻場面包或素材；不得以本地候選已存在、資料校驗或快照缺席推斷現在線上狀態。

`python3 verify.py` 對固定兩版、六條 ID 差異、乾聲次級綁定及公開目錄快照做只讀核對，不播放音訊或連網；正式素材、母語、視覺及用戶對新 ID 的確認依舊待辦。
