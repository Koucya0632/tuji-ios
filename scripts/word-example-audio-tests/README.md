# 無音例句選音測試

在專案根目錄執行 `python3 scripts/word-example-audio-tests/run.py`。工具從當前 production Swift 原始碼擷取 `WordExample`、`SpeechService.Voice`、`SpeechService.PlaybackState` 與 `PronunciationButton.shouldShowFailure`，並直接編譯完整 `SpokenWord.swift`；其他依賴以本目錄的無音替身提供。測試以合成 JSON 與假播放 closure 核對各例句／語系、口音切換、舊資料缺欄、缺澳音、詞頭目錄不可被例句使用、所有未經版本與 bytes 驗證的例句 URL 均不選用、空白文字回退或隱藏，以及失敗狀態只通知對應請求。

不初始化真 `SpeechService`、音訊設備、播放器或合成器，不讀取憑證、網路或任何音訊檔。目前 URL 不帶可驗證的文字版本與 bytes 綁定，因此例句只走合成；文字一致不代表音檔已驗證。此測試不是 AVFoundation、快取、裝置語音、SwiftUI 導覽或實際音質測試；App 單元測試另有同類斷言。程式擷取 Swift 宣告是為編譯實際資料與選擇邏輯，未測真實音訊管線或服務回應。
