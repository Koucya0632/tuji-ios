# 離線場面模型測試

在儲存庫根目錄執行 `scripts/scenes/model-tests/run.sh`。測試直接編譯正式 SceneContent、SceneStage、SceneMachines、SceneProgress、SceneProgressStore、ScenePracticeSession 與 ScreenMock，使用合成文字及臨時目錄，不啟動 Tuji.app、播放或解碼音訊。

`Stubs.swift` 僅替代 UILanguage、Destination、SceneMedia 及 SceneCatalog 以隔離 App 外殼；SceneCatalog 的 `scene` 固定回 nil，因此本測試**不涵蓋舊版數字游標遷移**，也不涵蓋原生 UI、裝置、真音訊、帳號服務或實際圖像。store 與 session 均為正式實作，並測試檔案寫入失敗、同帳號接管、A→B→A 與逐位元保護。
