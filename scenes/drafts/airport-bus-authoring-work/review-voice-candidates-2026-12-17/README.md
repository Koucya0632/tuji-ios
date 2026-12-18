# 機場巴士複習問法：隔離新聲音候選

**12 段均待審、不可發布；未播放或解碼。** 此批只新增候選，沒有替換任何原音、題稿或正式資源；既有採用和免重聽不自動適用於新聲音。需由使用者及日語母語審查者依適用流程審核。

來源工作稿 `scene-working.json` SHA-256 `1e145716e672b1c4d9a41db8148a2c15858f74e0a0f371ec039c33eecf0f4699`，六題各取 p2、p3 的原日文逐字，各保留問法 ID。12 筆文字、聲線、指定速率、檔名、位元組長度及 SHA 見 [manifest.json](manifest.json)。逐筆機械核對原文、ID、指定速率、與 first 不同的聲線及輸出 bytes SHA，未驗 MP3 frame、解碼、實際聲音、發音或口音。

2026-12-17 使用既有 Tuji 本機 TTS 設定與 Google Cloud Text-to-Speech 同一服務執行 12 次成功請求；憑證未輸出或保存。使用專案既有設定來源，不以此聲稱獨立核實雲端帳號或實際費用；實際成本未知。日文 `ja-JP-Chirp3-HD-Kore` 曾見於既有日本素材清冊，與 first 的 Aoede 不同；[Google 官方聲線文件](https://docs.cloud.google.com/text-to-speech/docs/chirp3-hd)列日文與 Kore，並說明同步請求支援速率控制。此資訊不等於權利或聲音品質驗收。

p2 指定 `speakingRate=1.0`，p3 指定 `speakingRate=1.25`；這次是服務端生成速率，與舊音先生成再以 atempo 加速的製程不同，且 **p3 目前只有乾聲，尚未混音床，因此不符合既有快速環境音需求**。速率為請求設定，未透過音訊分析驗證實際速度。要完成候選仍須合法可用的音床與混音、母語／使用者審音、內容安全、權利、UI 及時序核對；尤其行李題 p3 的指向同步未驗。數字、地名的送讀與實際發音仍須聽審，不能由文字或 SHA 推定。

- `manifest.json` SHA-256 `07a968053dc19e8b9cf91e8191e17018986cf5f9bdc566545243ddbd35b22fad`
- `generate.mjs` SHA-256 `9108ec7b0a7563d6101352053a83353ab9ecf5fbc0ec1df28354d6be0dc90c9b`

此資料僅供獨立核對與後續人工審查，不可當作已採用、已通過現行 validator 或可載入的場面。
