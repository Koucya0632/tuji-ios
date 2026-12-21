# 首班 clock-in：雙端無音介面審查支架

此包重跑「題前情境與純示意畫面」的限定測試，不是整場內容驗收或發布證據。它不攜帶場面、音檔、建置產物或使用者資料；執行時請提供本工作樹的 `../au-first-shift-authoring-work/scene-working.json`，或逐 bytes 相同的固定版本。若主稿後續改版，需提供原固定版本；SHA 不符會停止。

- 場面固定 SHA-256：`3c1289cb09fa7aef31a6d5b70be9b053001173da953110649795a1b2f6886293`。
- iOS 程式固定 commit：`3b2ebdb0a45b6019b5f0a35450ebacf13eb7f10b`；Android：`60d74a20b97237e6309ebd4d416a2a11b6d51746`。腳本從所提供的 Git repository 以 `git archive` 提取這些 commit 到臨時目錄，不讀取或修改其工作樹。
- 原 bytes 直接解碼會因其他三題 `wordIds` 缺欄失敗。測試精確核對缺欄題為 `au-first-shift.break`、`au-first-shift.closing`、`au-first-shift.help`，並以額外缺欄負控驗證範圍；**只在記憶體**為它們補空陣列，再逆向移除並核對 JSON 結構等同原稿，供 UI/model 支架使用；clock-in 本身的 `wordIds: ["app"]` 與 `wordReveal` 不修改。不得將此支架視為完整有效場面。
- 首練驗證繁中題前背景、等權三項不可點、錯答不示範、答對才示範與答後動作；複習分別驗簡中 p2 與繁中 p3 沒有示意畫面、題前背景、錯答和答後動作。iOS 另跑真資料模型 gate；Android 另跑真資料 session 模型。各平台使用真 decoder、session 和 practice UI；播放為假函式，未檢聽感或實際聲音品質。
- 題前／答後及防洩答僅證本包具體測試步驟；不代表 TalkBack／VoiceOver 真人驗收、其他題目、舊進度相容、詞圖、音床、權利或正式發布通過。schema4 shelf 保持關閉。

## 執行

以 macOS、Xcode 和 iOS 26.3 Simulator runtime、`xcodegen`，以及 JDK 21、Android SDK、API 36 Google APIs arm64 system image、emulator 和 Gradle 所需依賴為前提。需本機有上述固定 commit 的 Git repositories；Gradle 首次可能下載建置依賴。iOS 會建立並清除全新隔離模擬器；Android 會建立空白臨時 AVD 並使用 `-no-audio`，組裝後只用指定新 emulator 序號的 `adb -s` 安裝與執行 instrumentation，不使用會枚舉設備的 Gradle connected test；驗證三個各自成功的 runner 狀態後，在臨時目錄產生並核查衍生 XML，結束後只關閉自己建立且名稱核對過的模擬器。兩者均使用假播放介面，不播放或解碼場面音檔。

```sh
./run-ios.sh /path/to/tuji-ios ../au-first-shift-authoring-work/scene-working.json
JAVA_HOME=/path/to/jdk21 ANDROID_HOME=/path/to/android-sdk \
  ./run-android.sh /path/to/tuji-android ../au-first-shift-authoring-work/scene-working.json
```

腳本均須從本目錄執行，或調整場面檔相對路徑。請不要改 fixture、繞過 SHA、或把記憶體補欄的測試資料寫回內容。臨時建置、模擬器及其資料在結束時清除；如需保存重新執行的文字日誌，請自行將標準輸出及錯誤導向工作包以外的位置，分享前檢查其中是否包含環境資訊。
