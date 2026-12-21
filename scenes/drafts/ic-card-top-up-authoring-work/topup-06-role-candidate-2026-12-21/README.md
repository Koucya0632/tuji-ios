# IC 加值 topup-06 站務員角色隔離候選

**未審、不可發布。** 相較 01／02 的機台按鈕及 03 的紙鈔口／卡口圖，本題是站務員口語指引，不依賴機台按鈕坐標。三句都是指引使用旁邊機器；依來源三句既有順序提議 first／review／review，因題前明示站務員而映射現有草稿雙端 `stationStaff`，不修改台詞、音檔及回應。排序／角色是內容部新提案，非原收件內已有標記，不代表母語或音訊聽審通過。

`build.py` 固定主稿 SHA `9220c7f54bf357d2a5fa6f90fe1a66942ef87620db6fe2ddc86451d9c9ad6ea5`、側車 SHA `d1f983e8f3ff5818c8dc8b8f9d6be6ca997cf7be5ee54636e06e8b9720d9a511`、題級可採用版 `2dfa0b4cd645c4bfeb85ec8ce812acf8f9887ab39e28639162b670123daf5976`，逐句比對文字及四段音檔 bytes，並刪除提案欄後反向還原。`scene-candidate.json` SHA `746bb0ed67fda861dbd427b129411bacacb37d4bd38c0aefed59d48bfcb13ff3`；原 draft 問法 ID 不變，仍須進度 ID 檢查。未播放或修改聲音，既有免重聽範圍不變。

固定 iOS `aa374ec` validator SHA `f1a9eab227959eea323fdc691dbbb457b3836357b2d281e63b12c88e5c5face2`、同音檔及 `--allow-schema4`，[前](before.log) exit 1、38 行，[後](after.log) exit 1、29 行。p1/p2 的 speed、ambience 未憑印象填，wordIds 缺失；不因角色填入或 validator 行數減少當成完整可用。**三句音色均標 Aoede，validator 的不同聲線規則只檢查 clerk/staff 而未覆蓋 stationStaff；不出錯不代表該角色達到聲線多樣性要求或音訊已審。** 此需工程與內容確認，不可透過改 speaker 繞過同樣的要求。

題前「站務員指向旁邊的機器」可能提前提示正選「使用旁邊機器」，須獨立審查整個畫面與防洩答，不能自行改受審前提；手勢圖／情境保留及時序、母語、權利與雙端首練複習均未驗。04 決議與整場其他題缺口未解，本候選無法使場面上線。未開啟或繞過任何先前被政策阻擋的 topup-04 頁面。
