# 澳洲 tutorial 導師角色隔離候選

此稿不可發布，待獨立審查。[候選](candidate-schema4.json) 基於[原稿副本](source-before.json)，僅把 schema 3 改為 4、六題 18 句增加 `speaker: tutor`；沒有把導師當成一般職員或設備。刪除這 18 個 speaker 並還原 schema 後，JSON 結構等於原稿。

[逐句證據](evidence.json) 固定原稿、側車及音訊清冊 SHA；逐題逐句核對同一 ID、文字、聲線、原始來源角色、音檔 bytes SHA 及側車候選。既有題級決定與來源角色各有範圍，不代表使用者逐欄批准此候選，也不代表新聽審或權利通過；未播放、解碼、生成或修改音檔。

[前版驗證](before-validator.log)和[候選驗證](after-validator.log)均 exit 1。內容工作樹的舊 validator 不支援 schema 4 與新角色，且其臨時目錄未放音檔或詞表，故驗證器未檢查音檔或詞條。單獨核對 bytes 並不證明音質、權利、首練／複習的實際聽感、UI、畫面時序或可發布；仍需各自驗證。主稿、索引與素材未改。
