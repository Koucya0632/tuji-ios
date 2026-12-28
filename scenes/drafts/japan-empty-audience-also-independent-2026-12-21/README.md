# 日本三場 audience.also 隔離候選獨立複核

結論：固定需求表三場加標均為「—」，在未見相反決策的已檢範圍內，把各稿 `also:null` 明確化成 `[]` 與該表一致，可供使用者審閱；這不是額外客群的新增，也不證全場可解碼、其他缺口完成或已採用。需求副本是當前使用者工作檔 bytes，而非聲稱已提交的原始版本；本次沒有遍查一切對話／外部決策，不能斷言不存在任何未檢衝突。

固定 README SHA-256 `812b924f970e38704e0ca4940717d4f51ccbfaca40a48a21353971542671439c`、evidence `c289d54e15f628f5b3c6f7c2026bf5e3219ec1d0612ce8a8316bee25711413be`、需求副本 `82b4b10d16043c3868ac5d08cf66ca931ec3e8decd3368e92b8f184756e8bbdd`；與根工作區當前需求 bytes 相同，該檔 Git 標為修改。三場原稿／候選 SHA 依序：university-class `80f180642ab17bfe0344813b5375c70c3e5ad8fb4b0ab75eadb3ee7d712cab5c`→`ab3c4fe5afb3602c80cbed8124fe5481687c921208438e1fc4a62f79ee80be40`、university-international-office `45498c4fb545fd9e11d7abfac40571f753aea63e40e6c33f4b313907c68509d8`→`d5662713816a003f7631e82abffb72b1a1280a9edd12fb734678717e139b553c`、resort-housekeeping-shift `1ea69a629ddfaac7b94c57077e56654e8638f4590ac8e2c75394e77299835cab`→`b026fd752dc5094425c565f8c88eaf17e5b04719ca6bc277a1c8d2dad82a5790`。前兩場 primary student／free，第三 working-holiday／lifetime，符合需求分組與權益，原稿及候選均不變。

固定需求列直接核對三個「加標」皆為破折號，沒有在本次已讀該表及候選來源發現相反的加標指示；需求文字未必能代替未來用戶修改。三場候選將 also 還原 null 後整體 JSON 分別與原稿相等；各自 21／23／24 個實際引用音檔集合及 SHA 一致，共 68 個場內引用，未播放或解碼。

iOS 指定工作樹 SceneContent.swift 的 SceneAudiences 使用 `decodeIfPresent` 加空陣列預設：null、缺欄、[] 讀為空；本輪重新執行只含 audience 類型的 Swift 合成 fixture 成功。Android 指定 SceneContent.kt 的 also 是非 nullable List、缺欄預設 empty；SceneCatalog 的 Json 僅配置 ignoreUnknownKeys。包內 Android fixture SHA `68b0119ca3e86bdc1f95c821e64d2f18834a4a2b6860980a8f19c645c4c57d0c` 與 PR #206 提交 1bd97f2 的測試原碼完全一致，該測試以合成完整 scene 斷言 null 拒絕、缺欄與 [] 同為空；此輪未重新執行 Android 測試，接受的是主 agent 已回報之該 fixture 測試結果，非三份實稿完整解碼。兩端完整實稿因其他缺欄仍待處理，不能由單欄語意聲稱通過。

一般/-O verify 成功；於臨時副本正常/-O 重建成功，分別篡改候選、音檔及需求副本 bytes 均被拒絕。固定 validator `f1a9eab227959eea323fdc691dbbb457b3836357b2d281e63b12c88e5c5face2` 於臨時目錄 `--allow-schema4 --format-only` 重跑，原稿與候選均 exit 1，三場分別 17／29／6 個問題且數目不變。這證明該 validator 對此改動未改善其列出的錯誤，並非媒體、完整詞庫、雙端 decoder 或權益驗收。

原稿未修改；未播音或訪受阻素材。三場詞條、問法／角色、素材及權利、聽審、實機／讀屏和用戶對新稿採用仍待完成，未發布。

## SwiftFormat 後續複核

以 Git HEAD `5e3662b` 之原受審版比較：Swift fixture 僅新增空行、陣列逐項換行與縮排，程式 token／字串及控制流程不變；verify.py 僅更新固定 fixture SHA；README 同步更新 fixture／verify SHA 並記格式化說明。新 fixture SHA `ae7d5cb8b105fffc978a1ca75a2be9b03b675b2964a1103b7a8a6594838aa16f`、verify SHA `9c7dac04815c1e7b32c34eaad815f5ff784feee719e36586f8b79ca6b17b67e1`、README SHA `56ea25f6c2f2cc488608db4b35c64354e2356a6b770ea382229dae9dbdc03a85`。重跑 Swift fixture exit 0，其 stdout 與固定 `ios-fixture.log` SHA `835c2289419c79755b96402cc40927d0393590c93c46517f101db3d434ebc34d` bytes 相等；`swiftformat --lint ios-audience-fixture.swift` exit 0、0/1 需格式化；一般及 -O verify 均成功。以上仍是單一 audience 合成 fixture，不代表三個原稿全場解碼、音訊聽審或上線；未改場面或音檔。
