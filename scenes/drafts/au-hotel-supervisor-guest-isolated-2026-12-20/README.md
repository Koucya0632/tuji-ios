# 澳洲飯店房務角色合併隔離稿

此稿不可發布，待獨立審查。[候選](candidate-schema4.json) 基於[已獨審 supervisor 隔離稿](../au-hotel-supervisor-schema4-isolated-2026-12-20/candidate-schema4.json)，保留原有 12 句 supervisor，並為 towel、later 兩題各三句補 guest，共 18 句。房客與主管、餐飲 customer 保持不同角色，不代表用戶逐欄批准或雙端已整合。

[逐句證據](evidence.json) 固定兩份來源與 SHA：每句依題 ID、逐字、聲線、原 track、側車 speaker 和實際檔案 bytes 核對；12 句 supervisor 來源保留[原獨審證據](../au-hotel-supervisor-schema4-isolated-2026-12-20/evidence.json)。去除新加六個 guest 後結構等於 supervisor 版；再去除 supervisor 並還原 schema 版本後等於原稿。主稿、音檔與索引未修改，未播放或解碼音訊。

[合併前](before-validator.log)與[合併後](after-validator.log)均 exit 1；本工作樹既有 validator 只認 schema 3 和舊 speaker。驗證臨時目錄未放音檔與詞表，故並未由 validator 檢驗音檔或詞條。音檔 bytes 已另行核對；音訊權利、聲音聽審、詞條、UI、顯示時序及發布仍需另驗，不能由此稿推定通過。
