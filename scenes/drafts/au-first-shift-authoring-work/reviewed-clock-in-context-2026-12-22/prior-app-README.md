# 隔離候選：clock-in 共通詞

此候選不合流、不發布；登入／按鈕情境未顯示，p1 畫面格式不合，須另行處理。


[隔離候選](scene-candidate.json) SHA `2b49e50a6030f7e34804f4c9f7a4bad1191f9e66e7b89c0c3162ce4c6cfd95ea`；上節 `e670f73111f8e912d1a989aa259898e316d3e737d61f042b90eeba58ae8209d6` 為修改前歷史版。三句問法及全部選項均涉及 app，候選補入公開英文詞條 `app`；此詞僅代表應用程式，不等於打卡動作或唯一正選。保守設為 `afterResolution`，同版受審繁簡情境仍在 goal 資料中，未加入 `beforeQuestion`；不能據此聲稱題前已顯示。既有問句、虛構畫面、動作、用戶決定及 41 音檔不變。

[證據](evidence.json) SHA `e7ab05967c2040db1de1f3e6e88edda9965c741d21b7ce30a672b83e767682d3`；[驗證](verify.py) 核固定詞庫、收件、逐字、反向還原及音檔 bytes。固定 validator 前後 exit 1、8／7 條；舊角色驗證器僅核封存歷史。畫面與現行 schema 的不相容未由詞條解決，仍不得假稱打卡成功；詞庫快照未列 en-AU 發音，圖片、權利、時序及 UI 亦未核。schema4 shelf 關閉，不可發布，待獨立複核。

**題前情境限制：** 截至 iOS `9179c809` 與 Android `04be683` 檢視的聽辨練習畫面，沒有 `beforeQuestion` 時不會在該題聽辨區顯示 goal；iOS 受保護題也會隱藏舊式畫面 goal。場面標題「第一班」不能交代已登入虛構 app 及 Clock in／Roster／Help；練習中的頂欄也未顯示場面標題。此題 p1 畫面本身仍不符現行 schema，不能用它保證情境可見。不中斷練習、保留必要情境且不洩答的顯示方式需產品／兩端 UI 驗證；額外確認不是自動等價的修法。本稿不可發布。
