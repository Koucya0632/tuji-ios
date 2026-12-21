# 澳洲飯店房務 supervisor 隔離候選

**不可發布；待獨立審查。** 地區澳洲、學習語言澳洲英語；不代表 App 已支援或使用者已就新版本通過。

[source-before.json](source-before.json) 保留最新工作稿原 bytes；[candidate-schema4.json](candidate-schema4.json) 只把 schema 3 改為 4，並對前四題 12 句補 `speaker: supervisor`。六句房客 `guest` 未標記，沒有把 supervisor 映射為 manager 或其他角色。刪除新增的 12 個 speaker 並還原 schema 後，JSON 結構與原稿完全相同。

[逐句 evidence](evidence.json) 固定源檔、側車和清冊 SHA，以及題 ID、逐字台詞、voice、實際音檔 bytes SHA、原始 track ID 和 speaker；每筆同時核對側車候選及音訊清冊。來源角色與既有使用者題級決定各有範圍，不能推定角色、音檔或本版本的新聽審與權利通過；未播放、解碼、生成或修改音檔。

[原稿驗證](before-validator.log)與[候選驗證](after-validator.log)均失敗：既有 validator 只認 schema 3 和舊角色，不支援此 schema4/supervisor；執行時臨時目錄沒有音檔及詞表，故 validator 並未檢查音檔或詞條。除本次單獨核對 bytes 外，格式/盲測、素材權利、雙端 UI、聲線聽審、進度與正式發布均需另驗。不得修改主稿、索引或將此候選當正式資源。
