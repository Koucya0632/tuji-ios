# 製音清冊聲線補錄（待獨立複核，不可發布）

限定六份既有製音及選用清冊，對隔離工作包中缺失的 voice 欄逐筆比對題目 ID、問法序號與原文、同版真實受審收件、選用音檔及本地檔案 bytes SHA。僅當清冊鏈可支持聲線時補錄；這是清冊所記聲線，並非證明實際生成、授權或聽審通過。未播放或解碼音訊、未生成音訊，未修改既有音軌或正式資料。

共補 10 場 140 筆：clinic 6、first shift 20、IC card 3、izakaya 21、interview 15、resort 18、shift requests 18、university class 15、international office 6、ward office 18。另 34 筆維持未填：海灘 18 筆缺與當前版本相同的可核收件；其餘 16 筆在本次六份清冊中未找到完整相符鏈。這不代表其他資料必然不存在。

[evidence.json](evidence.json) 固定六份來源 SHA、完整逐筆來源與指標、補錄前後檔案 SHA、未解事項和各場驗證紀錄；SHA-256 `87d80e9973bd8b7623fe54eb78a6404c240f37f7ae4fd5db5c9985641751b670`。各場原有 audio-evidence 保留原始快照，當中的空聲線不表示本批未補；應與本證據一起讀。此前跨場複核固定的是舊 SHA，本批修改須另行獨立複核。

證據列出受影響十場內 111 筆複習問法與首次問法同聲線的情況，包含原本已存在的情況；只有實際映射為 clerk/staff 的問法才適用現行相異聲線規則，不能將全部 111 筆直接稱為 validator 錯誤。本批沒有改音軌，這些限制仍待逐題處理。

十場隔離 validator 重跑後仍未通過，結果與補錄前日誌位元組相同；原日誌副本保留於本目錄。沒有將聲線相同問題稱為 validator 已檢出。其他標題、摘要、詞條、角色、時序、權利、母語和 UI 等缺口仍依各工作包記錄。

[verify.py](verify.py) 可重核固定清冊、收件、題文、140 筆補錄、選用檔 bytes SHA、各場輸入與日誌 SHA；執行 `python3 scenes/drafts/voice-manifest-batch-2026-12-17/verify.py`。目前驗證程式 SHA-256 為 `c25ad9d1a689b113afc414365de20aa03c4036185cffde7149eb633a74cb5090`；舊版 `72ac05ee04acd0b95f656694a5664731f9fd01c2f35092ee880473a421dc9674` 僅為歷史紀錄。[scan.py](scan.py) 是補錄前的搜尋方法紀錄；因欄位現已補入，不應期待重跑後仍找出相同 140 個缺欄。其 SHA-256 為 `1beb6dd60432daec6dbe96aec4b7bc0fee93797e9ddd8e5766cc226e5f368004`。

## 歷史快照與重驗範圍

`historical-sources/` 保存六份原始清冊，以及提交 `683e4f2` 當時十場的 scene、收件側車、音訊證據與 validator 日誌原始 bytes；各 SHA 均由原 evidence 固定。驗證不依賴桌面路徑或 Git 歷史，也不攜帶音床，仍需各工作包既有選用音檔供 SHA 核對。此驗證只證明當時的歷史版本與選用音檔匹配，不代表現行場面、收件或 validator 狀態；音床權利、混音鏈和實際聽感均不由此證實。若缺少選用音檔或快照、SHA 不符，驗證會失敗。一般和 Python 最佳化模式皆執行相同檢查。
