# 日本打工面試：五題題前情境整合候選

**隔離、待獨立審查，不可發布。** [場面稿](scene-candidate.json) SHA `eda167fcfc187ec58cc7148b12f797179a99c219c96a540b913b1528a9013535`，基於[五題問法整合候選](../jp-interview-five-phrasing-merge-2026-12-21/README.md) SHA `b682f639833d51dd3032cac11419a3ea5a9225d81f527dcb5967a417bf776ffe`。五個既有題目的繁中、簡中及英文題前，逐字取自同版受審資料 `context`，並與現有 `goal` 完全一致；僅新增 schema 4 `beforeQuestion`，不改問句、選項、正答、音訊或口頭確認題。題前只交代虛構餐飲店與店長說話，不寫特定答案。

[逐題證據](evidence.json) SHA `13236190cd93a8eb7ba58c332677e415bc5197b3a7a63ba04ad615328b872794` 列原始資料指標、五題題版、來源版與收件；[原始受審資料](source-data.json) SHA `c261004888ca8d26e5dba85ceab2116595dd28838b39f7bf80de469462a22d46`，原使用者收件[逐 bytes 保留](../portable-review-receipts-2026-12-17/ca00ceb1bb0a2c02b8f79c4177b1b07d2fb70c56332cc71e39061cfacf5a2ead.json)。依既有收件記錄及本機保存原件核對；最初 Downloads 不可得，本次不能直接重比當時下載或單憑此證非測試。題級可採用不延伸到 schema 4 App、具體顯示時序、音訊或權利。

前後以相同 23 個引用音檔和固定 `e2272e6` 驗證器（SHA `02ad8966564292f6b92490cfb8db82a376da37139051d37702125e1b9fcefab6`）在臨時目錄實跑，未提供詞表；[前](validator-before.log)與[後](validator-after.log)完全相同，均 exit 1。六題仍缺詞條，口頭確認 p3 仍缺混音及音檔；其餘五題 p1／p2 同 Aoede，不同複習聲線仍需處理。此包未生成、播放、解碼或修改聲音，固定音檔僅複製核對 bytes。

使用者表示母語審查通過；正式 ID／舊進度、答前顯示與盲測、最終音／權利及 App／設備仍待驗。schema 4 shelf 未開，未改主稿、正式索引或 App。

獨立複查：五題繁中、簡中與英文題前逐字對應固定受審資料及相應收件，均只交代虛構餐飲店面試與店長發話，未見直接提示唯一正解。移除這五個欄位後與前版結構一致，23 段引用音檔雜湊均相符；固定驗證器前後結果相同且均未通過。此複查不代表 App 實際時序、盲測、素材權利或發布驗收完成。
