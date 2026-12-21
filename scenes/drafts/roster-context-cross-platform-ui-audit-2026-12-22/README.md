# 首班 roster：雙端無音 UI 限定測試

本包固定場面 SHA-256 `491f20ea22363fa93e5c0125efc6280d5c77faad339c0192dab503bd87729e03`，以及 iOS commit `3b2ebdb0a45b6019b5f0a35450ebacf13eb7f10b`、Android commit `60d74a20b97237e6309ebd4d416a2a11b6d51746`。這是新版獨立測試，不覆蓋先前 `3c1289cb…` 的歷史測試。工作包不包含場面原件、音檔、建置產物或用戶資料：執行時提供同 bytes 場面檔，SHA 不符即停止。

兩端 decoder 對原檔的結果是缺 `wordIds` 而拒載。測試逐題確認缺欄僅 `au-first-shift.break`、`au-first-shift.closing`、`au-first-shift.help`，以額外缺欄作負控，僅於記憶體補空欄，逆向移除後驗證 JSON 結構還原。這是測試支架，**不代表場面可發布**；原稿不被修改。

每端以真實 session 和練習介面執行 4 個測試：既有 clock-in 首練繁中、p2 複習簡中、p3 複習繁中，以及新增 roster 首練。roster 測試檢查已登入虛構 app 的題前確認，並確認錯答後不見詞條、正確揭曉後顯示。clock-in 測試檢查 p1 示意畫面題前等權與不可操作、錯答不示範、正答才示範，p2/p3 不產生畫面。播放均使用假回呼，不播放、解碼或生成場面音檔。

iOS UI 為隔離宿主的真 `ScenePracticeView` 配假詞庫；Android UI 為真 `StagedQuestion`，依真 session 的可揭示狀態注入假詞卡，不涵蓋 `ScenePracticeScreen` 外層載入或導航。假詞卡不代表真實圖片、詞庫載入或素材已驗。未檢查真實聽感、音床、素材權利、螢幕閱讀器真人體驗、其他題目或完整上線流程；schema4 shelf 維持關閉。

## 執行

macOS 環境需 Xcode、iOS 26.3 Simulator runtime、`xcodegen`、JDK 21，以及 Android SDK、API 36 Google APIs arm64 系統映像和 emulator；Git repositories 須包含上述固定 commit。Gradle 首次可能下載建置依賴。

```sh
./run-ios.sh /path/to/tuji-ios ../au-first-shift-authoring-work/scene-working.json
JAVA_HOME=/path/to/jdk21 ANDROID_HOME=/path/to/android-sdk \
  ./run-android.sh /path/to/tuji-android ../au-first-shift-authoring-work/scene-working.json
```

範例從本工作包目錄執行；若現行場面已更新，請提供固定 SHA 的歷史原件。腳本從指定 Git commit 以 `git archive` 建臨時程式樹，不使用工作樹未提交內容。iOS 建立並刪除新 simulator；Android 建空白暫存 AVD、以 `-no-audio` 啟動，核對唯一名稱後僅以 `adb -s` 安裝及測試，逐項核 runner 成功狀態並生成檢查用衍生 XML；不枚舉並執行其他裝置。兩端 model 只刪自己建立的進度暫存目錄。腳本結束後清除臨時建置、測試報告和模擬器；如需保留文字日誌請自行導向工作包以外的位置，分享前檢查環境資訊。
