# station-transfer 七筆聲線錯誤：來源與決策缺口

**結論：現有證據不足以安全放寬正式規則。** 此場目前六題的 first 均標 `staff / Aoede`；destination、platform、stops-here、transfer-station、gate 的 p2 標 Kore、p3 標 Aoede，因此五筆 p3 不符；direction 的 p2、p3 均標 Aoede，因此另兩筆不符。逐問法角色、聲線、速度、環境音、引用音檔及 SHA 見固定 [inventory.json](inventory.json)。此處僅比對資料與 bytes，不代表實際聽感、速度、混音、權利或完整採用均已核。

## 產品需求、工具規則與測試

- 原需求 [第 32 行](/Users/rex/Desktop/tuji/docs/content/scenes-three-audiences-request.md:32) 要求至少三問法、至少一段複習加速並疊環境音；未明寫每段複習都換聲。SHA `82b4b10d16043c3868ac5d08cf66ca931ec3e8decd3368e92b8f184756e8bbdd`。
- 場面計畫 [第 11、33、49、160 行](/Users/rex/Desktop/tuji/docs/SCENE_PRACTICE_PLAN.md:160) 描述問法可換聲音及複習音訊換聲音／語速／環境音；概述不明定是否每段都必須換聲。SHA `790e56fd431817f703b058958e72730dd1c17c9b2d74e1e75987fe80f4db822d`。不能把概述解讀為允許同聲或禁止現有工具的更強約束。
- 固定 validator [第 195–207 行](../reviewed-gate-after-resolution-2026-12-22/validator.mjs) 對每一個 `clerk` 或 `staff` 的 review 比較 first 聲線，相同即報錯；同時另要求至少一個 fast + ambience。SHA `be15c59d38d2c05209da909e8ac7650feff6e6efacc1f537e709882cdf607138`。Git `22a4087`（2026-11-08）已對每個 clerk review 檢查；`11470c326bbfe5a85887e6bb542ea5d0e38cc5e1`（2026-11-09）加入 staff。
- iOS 目前工作樹 HEAD `ee1623848a4d0ebb010264aacf10614fef3485a5` 的 [SceneContentTests.swift 第 177–184 行](/Users/rex/.codex/worktrees/three-audiences-content-20261217/tuji-ios/TujiTests/SceneContentTests.swift:177) 同樣逐一檢查 clerk/staff review 不同於 first；HEAD 檔案與工作樹 SHA 均 `e9844e70c410782ebf681531fd830c2ce5e9f726f92b901a8f5dd89149304002`。單改 validator 不能解決此測試。此項僅靜態核對，未把整套測試稱通過。

## 已有接受範圍

原始六題收件 SHA `75971737370d5340b9d946d41e1aa344e3555246d7b1be4d13e604b0a2b6d12f` 屬題級內容，不能擴張為聲音、權利或新顯示時序的接受。固定 [聲音綁定](../user-voice-acceptance-binding-2026-12-18.json) SHA `769180b1e75a2b83aae5ba6827bc9dc8fe74d5a55a83c58cce6b66d32c37d56e` 記錄五題 p2 和五題 p3 的指定 Kore **乾聲候選**獲用戶接受，並明列 p3 混音 pending；它引述收件 SHA `3cce56e38bf73615a64e80c3a09cd3a3eb8d7d6cbcd102b8f8f271154ac11078`，本次未獨立核實原收件 bytes，故接受範圍依此固定次級紀錄陳述。五筆現用 Kore p2 bytes 與該綁定一致；五筆現用 Aoede p3 bytes 與已接受的 Kore p3 乾聲不同，不能把已接受乾聲當成已接受的新混音或完成快速與環境音。direction 的兩個 review 不在這十筆綁定中；此不代表原有聲音決議無效或未曾獲確認，其範圍須依原紀錄確認。

五題 p2 的新 ID／音檔是已有工作稿整合，歷史綁定 SHA `66c03b0f3e1ead711a0bd772063556ca6a17d633571d65337c46a7e43c46a4c6`；新 ID 與舊進度相容未證。原已確認音檔不因新增畫面要求重聽，這不等於未製作或新混音自動免審。保留現有已確認 bytes 和決議。

## 後續具體依賴

1. 由產品與內容明確裁定是否維持「每個 review 不同於 first」，而非僅要求整題至少一個不同聲；若擬改，需同步評估 validator、iOS 內容測試、所有受影響場面及正負控（包括全部同聲不得誤過、角色適用範圍及 fast+ambience 獨立要求）。目前沒有足夠決議提供可直接採用的修補。
2. 若維持規則，五題 p3 可評估已接受 Kore 乾聲的後續快速環境音版本，須明確製作權限、音床權利、產製鏈、差異與新混音審查；不可把乾聲接受推為混音通過。direction 另需可接受的不同聲複習版本和明確收件。此處沒有製作、混音或替換。
3. 缺失的 transfer-station wordIds、詞義、防洩答、雙端場面完整解碼、權利和實機均仍阻擋發布。

執行 `python3 verify.py`，固定題稿、需求、計畫、測試與收件的 SHA、18 段引用 bytes 及七個規則命中；inventory SHA `31161f8f355924625578d960a05f7b14ff75da02611b30773ec73cb486c9a5e4`。腳本需本工作樹與根工作區既有來源，不播放或修改音檔。

補充：`verify.py` 已固定 inventory 自身 SHA；正常及 `-O` 均通過，臨時副本篡改 inventory 時兩種模式均拒絕。來源仍依賴本機工作樹及根工作區固定路徑，尚非任意檢出可攜驗證；此補強不擴大聲音接受範圍。
