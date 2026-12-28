# 展館售票：五題題前情境隔離候選

未發布、待後續流程評估與盲測。五題三語 `beforeQuestion` 逐字複製同題受審並標「可採用」的題前 context；聽辨原 goal 未必在題前顯示，此變更計畫呈現情境並增加確認步驟，需驗真實 UI、讀屏、流程及逐語盲測。售票窗口、入口及大型行李是題目前提，仍可能提供主題線索，是否不當誘導須獨立審核。`show-qr` 因手機票券前提可能提示正選而保守不加入；並不表示全入口已防洩答。

`scene-before.json` 固定原稿；`scene-candidate.json` 除 schema 3→4 與五題題前欄位外可逆還原。側車與 24 段原音 bytes 雜湊及題級版本見 `evidence.json`，`verify.py` 一般及 `-O` 均核對它們；不播放或判斷音質，權利和聽審仍待核。主稿、側車及音檔未變，不代表原題已上線。

`validator.mjs` 取自 Git `3b2ebdb:scripts/scenes/validate-scenes.mjs`，以臨時同樣 index 和既有音檔目錄分別核前後：18 → 19 行，均 exit 1；候選新增 schemaVersion=4 不受該 validator 支援，其餘原有缺詞和聲線錯誤保留。這不是 schema4 validator 或兩端 App 通過。schema4 shelf、發佈、實機時序及依賴仍待驗。

## 後續以 iOS 草稿新版重核

使用 `scene-readonly-screen-ios-20261221` 工作樹 HEAD `29ede83c38608905e349badb92416a32332624b6` 的 `scripts/scenes/validate-scenes.mjs`，此檔最後提交 `e45ca7b91c056863cf03990b95619d5fc88a4544`、SHA `f1a9eab227959eea323fdc691dbbb457b3836357b2d281e63b12c88e5c5face2`；檔案無未提交變更。以相同臨時 index 和原 audio 目錄執行 `--allow-schema4`，前後皆 exit 1、18 個完全相同錯誤，詳見 `validator-e45-before.log` / `validator-e45-candidate.log`（兩檔 SHA `38c1584522ae664478328d9d1c134968443a2426ac2c54fd8d642bf3aa0dd9fb`）：六題各缺 `wordIds`，且各題 p2/p3 的櫃台聲線未符合與首練不同的規則，共 12 項。五個 `beforeQuestion` 無新增格式錯誤；負控將 schema 改回 3 或將繁中改成空白時，分別出現 schema 不允許或空白錯誤。僅驗內容欄位及音檔名稱存在，未播放、解碼或檢驗聲音。`--allow-schema4` 是驗證開關，預設閘門未開，不能據此聲稱發布就緒或實際 UI 已驗。舊版基準及日誌保留於上文。

## 獨立審查結果與處置

獨立審查建議此五題候選暫不合入主稿：每題增加一次確認，連續練習時可能形成五次重複確認；部分既有情境亦可能間接提示主題或答案。是否需要逐題確認、是否造成提示，以及跨端實際呈現和盲測結果尚待流程評估與驗證。這是**未採用的歷史隔離候選**，原題級收件不等於接受此新增互動；不修改主稿、候選或音檔，不表示正式可用。
