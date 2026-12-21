# topup-06 中性題前與英文選項：待獨審候選

**未採用、不可發布。** 此候選基於[角色候選](../topup-06-role-candidate-2026-12-21/README.md) SHA `746bb0ed67fda861dbd427b129411bacacb37d4bd38c0aefed59d48bfcb13ff3`，更改的只有此題三語 `goal` 和正選英文；其他選項、三句日文、聲音、角色、ID、回應與其餘題均不變。

| | 原題級可採用版 | 新提案 |
|---|---|---|
| 繁中題前 | 站務員在畫面指著旁邊的機器 | 你在車站想為交通卡加值，站務員準備說明下一步。 |
| 簡中題前 | 站务员指向旁边的机器。 | 你在车站想为交通卡充值，站务员准备说明下一步。 |
| 英文題前 | A staff member points to the machine next to you. | At the station, you want to top up your travel card. A station staff member is about to explain what to do. |
| 英文正選 a | Use the machine next to you | Use the machine next to you to top up |

新前提保留車站加值與站務員指示，不事先展示手指所指的方位；英文正選補明加值，和繁簡正選及答後解說一致。這是對原已收件題前的實質改寫，不假稱原用戶題級採用涵蓋新句。英文文案、三語語用、移除手勢後對無障礙與理解的影響、答前圖片及其他入口是否仍顯示手勢，都須獨審和使用者確認；未實測不能宣稱防洩答已解決。原日文聽力本來就提及旁邊機器，這是要被聽出的內容，題前不應提前給出。

聲線：`docs/SCENE_PRACTICE_PLAN.md` 第 160 行把複習列為包含換聲音、語速與環境音；現有 validator 對同題複習與首練同聲線的具體檢查僅覆蓋 `clerk`／`staff`，未涵蓋 `stationStaff`。三問法資料目前均標 Aoede，不能因新角色少報錯就稱免適用或聲線多樣性通過；如何符合需工程及內容確認，既有已確認音檔與免重聽範圍保留。本候選未產生新聲音、未播放、未要求重聽。

`python3 build.py` 鎖定來源 SHA、核對原唯一正選，反向還原題前與英文選項後核整份資料；候選 SHA `c2ca3d4005b49997296a298a94ff4041939271339d3837fa84b38eeadfc99545`。固定 iOS `aa374ec` validator SHA `f1a9eab227959eea323fdc691dbbb457b3836357b2d281e63b12c88e5c5face2`、同音檔和 `--allow-schema4`：[前](before.log)／[後](after.log)均 exit 1、29 行。p1/p2 speed／ambience、wordIds、聲線、圖片權利、ID 與雙端首練／複習均待驗；不因日誌不變宣稱內容完成。

來源主稿、角色候選、音檔、側車與原使用者決定未改；未存取先前遭瀏覽器政策阻擋的 topup-04 頁面。
