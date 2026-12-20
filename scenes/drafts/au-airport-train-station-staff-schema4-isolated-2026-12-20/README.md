# 澳洲機場火車站務員角色隔離候選

此稿不可發布，待獨立審查。[候選](candidate-schema4.json) 基於[原稿副本](source-before.json)，僅把 schema 3 改為 4，並將前五題 15 句固定來源 `station-staff` 標為 `stationStaff`。第六題是無聲畫面，保持原樣；不把畫面或廣播稱為站務員。

[逐句證據](evidence.json) 固定原稿、側車及音訊清冊 SHA；每句依同題、逐字、voice、原始角色、畫面狀態和實際音檔 bytes SHA 核對。去除 15 個標記並還原 schema 可得原稿。主稿、索引及音檔未改；來源角色與原題採用各有範圍，不代表用戶逐欄審過本稿或音權／聽審已完成。

[原稿驗證](before-validator.log)與[候選驗證](after-validator.log)均 exit 1：內容樹舊 validator 不支援 schema4/新角色；臨時目錄未提供音檔或詞表，故未由驗證器核對它們。缺詞、無聲畫面接線、音訊權利與聽感、UI、時序及發布仍待驗；未播放或解碼音訊。
