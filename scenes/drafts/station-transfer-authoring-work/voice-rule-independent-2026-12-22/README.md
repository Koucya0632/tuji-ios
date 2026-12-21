# station-transfer 七項聲線規則獨立複核

結論：在不改已確認音檔、未獲產品對聲線規則的明確決議、也未完成新混音／direction 收件的現有條件下，沒有可直接採用且已證能通過全部既有規則的修復。規則調整和新混音都是待決方向，不自動視為用戶授權；舊音訊的既有接受應保留，不以新畫面或 validator 報錯推定必須重聽或重製。

受審 README SHA-256 `1be14fa79a9f4aab8e7ee585f07d91ff8318606b865e0b3d7d032d58eaa3a48d`、inventory `31161f8f355924625578d960a05f7b14ff75da02611b30773ec73cb486c9a5e4`、verify `314a265a5345225b43241b77d57ee465223dadf37dadc2f1994a3b41669288a6`；場稿 `3707a14e1716dc175d0f8df3207c77fc71473549a7e7b761edb06e4cc2a563e75c112c14cb16be1f`、固定 validator `be15c59d38d2c05209da909e8ac7650feff6e6efacc1f537e709882cdf607138`。普通及 -O verify 均重算 18 個問法音檔 SHA 及七筆同聲線規則錯誤；另由原場面獨立逐條計算相同七筆：destination／platform／stops-here／transfer-station／gate 的 p3，及 direction 的 p2／p3。前六題 first 均 staff Aoede；前五題 p2 為 Kore、p3 為 Aoede，direction p2/p3 均 Aoede。六筆 p3 的資料標記 fast／ambience=true、direction p2 normal／false；這些是資料標籤與 bytes 身分，不是聽審聲學驗收。

原需求文件 SHA `82b4b10d16043c3868ac5d08cf66ca931ec3e8decd3368e92b8f184756e8bbdd` 第 32 行要求每題至少三問、複習至少兩問及至少一段快速加環境音，未明說每個複習皆需不同聲線；但不能由沉默推定允許放寬現有契約。固定 validator 第 195–207 行獨立檢每個 clerk/staff review 的 voice 不得等於 first，並另要求至少一個 fast+ambience；Git `22a4087` 的逐 clerk 規則及 `11470c326bbfe5a85887e6bb542ea5d0e38cc5e1` 加 staff 均核得。iOS HEAD `ee1623848a4d0ebb010264aacf10614fef3485a5` 的 `TujiTests/SceneContentTests.swift` SHA `e9844e70c410782ebf681531fd830c2ce5e9f726f92b901a8f5dd89149304002` 與 HEAD bytes 一致，第 177–184 行對每個 clerk/staff review 同樣要求不同於 first；單修改 validator 不可使既有測試通過。此次靜態檢查，未跑完整測試或聲稱部署狀態。

題級六題原收件是題意接受，不自動擴及音訊及權利。固定二級綁定 `769180b1e75a2b83aae5ba6827bc9dc8fe74d5a55a83c58cce6b66d32c37d56e` 自述五題 p2 和 p3 Kore 乾聲候選獲接受、p3 混音 pending，並引用原聲音收件 SHA `3cce56e38bf73615a64e80c3a09cd3a3eb8d7d6cbcd102b8f8f271154ac11078`；本次在本機 docs/content JSON 範圍未找到該 SHA 的原收件，因此不把二級記載當成已獨立驗原始收件。十段綁定所指乾聲檔皆存在且 bytes SHA 符；五個現用 Kore p2 bytes 分別與綁定相同，五個現用 Aoede p3 bytes 與綁定的 Kore p3 乾聲不同。差異不能證現用 Aoede p3 從未獲原有使用者確認，也不能把 Kore 乾聲接受擴張為新 fast+環境音混音接受。direction p2/p3 不在此十筆綁定；不代表該兩段沒有其他接受或授權，需查原始決議。

若維持正式逐 review 換聲規則，五題已記錄 Kore 乾聲與 direction 的不同聲複習版本仍需依授權確認能否加工／產製，並完成 fast+ambience 所需的混音來源權利與新版本審查；不能改既有已接受 bytes 來湊結果。若產品考慮改規則，必須先明確決議並同步評估 validator、正式測試、全部受影響場面與負控；不得只為此場偷偷放寬。兩方向都仍有題級 wordIds、詞條、時序、聲音權利、雙端完整解碼與用戶採用缺口。

受審 verify.py 從 inventory 讀取來源 SHA 而未把 inventory 自身 SHA 硬編；本報告以外部 SHA 固定受審版本，故重跑成功不單獨防止 inventory 與預期一起被改。根工作區需求與計畫是絕對路徑，乾淨檢出可攜性未證。本輪僅讀文字及音檔 bytes 雜湊，未播放、修改或重製任何音訊，未訪受阻素材、改規則或發布。

## inventory 固定補核

受審 verify.py 新 SHA `dd4f13c3b67b60457243a18d6c34d583c86075162b70a240556269864098a57d`，現先硬編檢查 inventory SHA `31161f8f355924625578d960a05f7b14ff75da02611b30773ec73cb486c9a5e4`。將三行還原直接讀取可精確重得原 verify SHA `314a265a5345225b43241b77d57ee465223dadf37dadc2f1994a3b41669288a6`；README 新 SHA `6166910eee77204f8a5ff188bf39d34d911f08ab133bc1b2404026f58f360817`，移去追加補充可精確重得原 `1be14fa79a9f4aab8e7ee585f07d91ff8318606b865e0b3d7d032d58eaa3a48d`。inventory bytes 不變；普通／-O 重跑仍得到同七筆和 18 段 bytes，臨時副本 inventory 加空白兩模式均在讀其他依賴前拒絕。這消除原「驗證器未固定 inventory」缺口，但仍使用固定根工作區／iOS 工作樹路徑，未證任意檢出可重現。聲音接受界線及未訪、未播放音訊不變。
