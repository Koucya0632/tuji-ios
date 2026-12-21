# 澳洲餐廳：顧客與主管角色合併隔離稿

[隔離稿](scene-candidate.json)以同一主稿 SHA `6ba4b773b8e38c3e21fd68df5bcb81feda489a8bc3ea52fba8f8f580a5eeb3c6` 為基準，合併已限定獨審的 18 句 `customer` 與 3 句 `manager`；兩組問法 ID 沒有重疊。來源及逐項連結見[證據](evidence.json)，SHA `6f20b79c648ccda2322c21deadb81574be28a09dcfea015d3cdd1f24c4e29978`。隔離稿 SHA `eca2e37d0898c726ea1684ab53543964302bdd013984fb710503b014d2d18c0d`。

逐筆比對兩份來源隔離稿及其證據、主稿文字和聲線、主稿音檔 bytes SHA；移除合併稿中列出的 21 個新增 `speaker` 欄位，可回復主稿的 JSON 資料，其餘欄位沒有改動。來源角色不擴大為使用者逐欄批准、音訊聽審或素材授權；來源保留各自的固定版本及審查範圍。

[修改前](validator-before.log)及[修改後](validator-after.log)的現行 schema 3 隔離驗證皆 exit 1；修改後仍拒絕 `customer` 和 `manager`，其他缺口也未解除。此稿不可發布，schema 4、實際 UI、音訊權利與播放均未驗。本次沒有修改主稿、音檔或正式索引，也沒有播放或解碼音訊。

[重建程式](build.py) SHA `8010125313d121877c39bd2753272686cd2cdba09dbe5c913d1f056bf9b5f4c0`；以獨立暫存輸出重跑，隔離稿、證據及兩份驗證日誌均逐 bytes 一致。既有輸出存在時程式會拒絕覆寫。
