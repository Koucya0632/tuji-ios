# 46 筆音訊來源路徑追查（待獨立審查）

本次只讀既有清冊及音檔位元組計算 SHA，沒有播放、解碼、呼叫 TTS、修改既有音檔或發布。對象是跨批限定獨審指出的 825 筆工作包音訊證據中，未列 `source` 的 46 筆；它們是引用紀錄，不等同 46 個新生成檔。完整逐筆結果與固定來源見 [evidence.json](evidence.json)。

## 結果與證據強度

46 筆均找到可追溯的**選用素材路徑**，現存來源檔 bytes SHA 與各自工作副本一致。這一關聯不是靠檔名或單一 hash 猜配：

- 機場火車 18 筆：以校準整合 v2 的完整題 ID、問法 ID 或回應、逐字及音檔 SHA 對應原 `audio` 路徑；同時以媒體 ID 和文字對上 `audio-selection-v4` 清冊。5 筆 p3 另以完整媒體 ID、逐字及成品 SHA 對到 `final-mix-v1`，保留快音、合成音床及混音參數的清冊紀錄。
- 咖啡 24 筆、超市求助 4 筆：以固定 8766 快照的完整題 ID、逐字、同題音訊 SHA 與 JSON pointer 對應原路徑，再對上同題製音清冊的正確乾聲、回應或 p3 混音及其父問法文字；28 筆均有這項同題清冊對照。咖啡 `order` 的 v5 圖像清冊 source_version 與收件來源版本不同，這次音訊對照不能把舊收件擴大到新版。

上述 46 筆均**未證明最初 TTS 原始回傳、實際生成帳戶或 API 呼叫、商用合約與音床權利**。清冊所記聲線及混音資料不等於實際生成或權利經獨立證實。特別是咖啡 `surcharge-pending` p3：既有獨立追查已指出處理前 TTS 回傳及 SHA 未找到；本次可連到處理後乾聲、快音與混音記錄，不能補稱找到了原始回傳。個別來源記錄的後續人工審音、母語、裝置與正式 UI 仍須各依原流程，既有免重聽範圍不擴大。

來源檔、輸出副本及清冊 SHA、題／問法、文字、JSON pointer 和每筆可證／未證範圍均記入 `evidence.json`。可重跑 `python3 scenes/drafts/audio-46-origin-trace-2026-12-17/build.py`；若現有輸出與重建不同會停止、不覆寫。此方法只重讀固定本機來源與 bytes，不播放或解碼音訊，亦不驗證聲音本身。

- `build.py` SHA-256 `4d6442b5d3c5259fd34e045e7e069ce5580a7a92fae3f66cebb8c380748b297a`
- `evidence.json` SHA-256 `def3c030356b55f3da5726137b09d7c11dc8f91539a2295e45de2f6474b72463`

供不同製作者獨立複核；不得由來源路徑完整推論可發布。

獨審指出 18 筆機場 `source_pointer` 原以場面 ID 代陣列索引，現改為實際 `/scenes/5/…`；修正前 evidence 保留為 `evidence-before-pointer-fix.json`（SHA `b69758a9c807cda6623b3fa8682141620061cb4154e707e83caccea3fdd5a9c2`）。執行 `python3 scenes/drafts/audio-46-origin-trace-2026-12-17/verify-pointers.py`，46 筆來源 pointer、18 選音、5 混音、28 製音及 7 p3 文字 pointer 均可解析且核對內容；此驗證不播放或解碼音訊。`verify-pointers.py` SHA `1d79799d7a426b2e1b1a91503a0fc63b09ab90f81c5edcc2cf84157c01f6c0d8`。
