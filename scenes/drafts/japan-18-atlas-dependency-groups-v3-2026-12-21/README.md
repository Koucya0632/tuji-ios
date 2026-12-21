# 日本 18 場、85 題圖鑑相依研究 v3

**未獨審、未採用、不可發布。** 相對[固定 v2](../japan-18-atlas-dependency-groups-v2-2026-12-21/README.md)，只依 [v2 獨審](../japan-18-atlas-dependency-groups-v2-independent-2026-12-21/README.md) 修正 [relations.json](relations.json) 兩條 reason：

- 「時間相關詞」：排班題是**週五該班 17 時**，不是每天的固定開始時刻；與面試可開始工作的時期／日期、巴士班次和景點入場時段仍分別比較、不合併。
- 「休息與請假」：第一班三句說休憩時長，排班題說請假前通知；`休み` 是搜尋詞，不能說兩題原句均使用該字，也不能將休憩與請假當同義。

其他九組關聯的名稱、成員、狀態和其餘七條原因不變；82 群、85 題、場景 SHA、原問句／題前／選項、搜尋詞與命中均逐 bytes 保留 v2。[groups.json](groups.json) 仍是研究入口，既有國保、人數和班表開始時間的概念關聯不是已批准詞條共用；複合內容不可用單一詞冒充完整相依。

`python3 scenes/drafts/japan-18-atlas-dependency-groups-v3-2026-12-21/verify.py` 固定 v2 的 groups、relations、assignments、builder 與 test SHA，核查 v3 其餘四檔逐 bytes 相同、兩條 reason 反向還原後整份關聯相等、成員均在 85 題內。`python3 scenes/drafts/japan-18-atlas-dependency-groups-v3-2026-12-21/test.py` 用固定 18 場 scene、盤點及 2026-12-21 公開快照隔離重建；相同 bytes、重複分派負控與修改快照負控均通過。固定稿四題無結構化畫面仍標未核；以上機械檢查不是來源語意、圖片、詞義、權利、讀屏或盲測通過。

完整公開回應、所有字面命中與範圍限制見 v2；沒有自動配詞、填空 ID 或聲稱用戶已採用。日語母語、主圖鑑全庫及同義詞查重、制度、圖像／聲音權利與雙端驗證仍待完成。未改 v1/v2、場面主稿、詞庫或音檔，未播放聲音，未訪受阻頁。
