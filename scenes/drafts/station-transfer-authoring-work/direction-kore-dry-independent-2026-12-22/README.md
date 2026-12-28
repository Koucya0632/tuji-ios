# station-transfer.direction Kore 乾聲獨立複核

結論：兩段隔離候選的記錄文字與原題一致、MP3 容器及固定雜湊可核，適合後續受授權審聽與決策；**未聽審、未採用、不可發布**。p3 為標記快速的乾聲候選，未有已驗證可用環境音混音，不能解決既有 fast+ambience 要求或宣稱聲線規則已正式通過。

固定 SHA-256：README `02ec927868a06192411f8e015776cbcacf00371793e38c62347ef46a38fff463`、manifest `89de7bc798f2942f50d9784d793fa70f20cabd3aca06061e705ddbd888304ba4`、generate.mjs `1bfe769c33e4c1ebf71fa9b937efcf0c55bd2625a31fa0f80a6593cc64bfa181`、verify `2365a205dc112b59621315c6895e5b7999ca73861bd9e6fc0934017910c1c965`；固定原場面 `3707a14e1716dc175d0f8df3207c77fc71473549a7e7d2cbe1b131f0e8cfdfe6`、側車 `57fec6ce50d44ecc06a6a0d5fdc1a42ff2f5eebff7774223513562308da7f4b9`、原題收件 `75971737370d5340b9d946d41e1aa344e3555246d7b1be4d13e604b0a2b6d12f`。

p2 文字「右の階段を上がると２番ホームです。」、p3「２番ホームへは右の階段をお上がりください。」與場稿及題級側車三問對應，題版 `f4cf3687358227dd2cb53a8a90e19a643f5a9087523a68e0cf68cce3e4249d3c` 狀態可採用；題意收件不代表新音或聲線已獲接受。manifest 記載 ja-JP-Chirp3-HD-Kore，p2 speakingRate 1.0、p3 1.25，分別與正常／快的請求意圖對應；兩者聲線標籤不同原稿 first 的 Aoede，但 API 音訊內容與主觀語速未經聽審，不能只憑標籤斷言聽感。

新 p2 SHA `1997c104b6d2a48e470e2683a7a8208fbb4113b99631e7735b3432529f9b133f`（14,016 bytes），p3 `c2d77133fc300f874bd9f087f40a64474b247c359c98d859803b4e6ef9554de7`（12,096 bytes）；與 manifest 相同。只對新檔執行 ffprobe，兩者辨識 MP3 格式／MP3 音軌、24 kHz 單聲道，容器時間分別 3.504／3.024 秒；時間不是語速或發音審核。程式文字顯示請求指定這些文本、Kore 和 rates，並將回應 audioContent 直接寫檔，但本輪未執行產生器、未直接見 API 交易或獨立保留回應簽章；固定 manifest／檔案可確認記錄一致，不能獨立確證當時服務回應、供應商實際聲線或完全無背景音。p3 未有混音產物及權利證據；即使程式未加入音床也不是聲學證明絕無其他聲音。

原音目錄 29 個檔案 SHA 與此前固定清冊一致；包含現行 direction p2 `40842d26fa2e7319cb29858cf42bfc1039699a78e7624e18667c42616e6cc9a1`、p3 `f1e787fa29b9eb82e26bacfdd8d2fe39c818448df6944448b20834ddac33386d`。另獨立核二級已接受綁定的十段 Kore 乾聲 bytes 與綁定 SHA 全符；這不擴張原始用戶收件範圍。原音僅計 hash、不播放或修改。

一般／-O verify 通過；臨時副本兩模式均可重現，分別對臨時 manifest、新音檔及舊音檔副本追加空白均被拒絕。驗證器固定 manifest，但未固定 generate.mjs 自身 hash，也未重跑 TTS；本報告以外部 SHA 記錄程式版本。題文、容器與 hash 通過不代表語音品質、實際聲線、音訊／音床權利、母語或用戶採用、正式 UI／完整 validator 已通過。未訪受阻素材、執行 TTS、播放、改原稿或音檔。

## 離線審閱頁文字檢查

新增 `review.html` SHA `09c3ea0c91b24edd04e822e240411160a6405396410172a5012339ac7717f462`；僅以文字讀取，含兩段正確題文及相對路徑音訊 controls、`preload="none"`，無自動播放、腳本或外部請求。這是靜態代碼核對，未開啟頁面、實測瀏覽器、播放或審聽。頁面寫「無環境音」而證據僅支持未另混入音床，不足以排除 TTS 或其他處理帶背景聲；建議改「未另混入環境音，聽感待審」，聲線與語速亦宜標示為請求／記錄值而非已聽驗事實。頁面未提供採用／拒絕記錄功能，後續用戶裁決仍須獨立紀錄，不因頁面存在推定採用。

## 審閱措辭修訂複核

新版 review.html SHA `9c7dbe3aca6e0fd640254de6593e6e98d4f06701d7991dba8a52fe064b7e4630`、README SHA `0223df16462779150c3ecd0d78f6e2a6b1305ee3bb8cbeda491bfebcc4543a8a`。靜態文字核對，頁面改為未採用、聲線／語速為請求值、p3「未另混入環境音，實際聽感待審」；僅兩個新音相對路徑、controls 與 preload none，無 autoplay、腳本或外部資源。README 同樣區分請求值與聽感；其中 API 提交／原始回傳仍是製作者記錄，不能僅由程式和 manifest 獨立證明外部交易。未開啟頁面或播放音檔。

manifest `89de7bc798f2942f50d9784d793fa70f20cabd3aca06061e705ddbd888304ba4`、generate `1bfe769c33e4c1ebf71fa9b937efcf0c55bd2625a31fa0f80a6593cc64bfa181`、verify `2365a205dc112b59621315c6895e5b7999ca73861bd9e6fc0934017910c1c965`、兩新音 SHA 均與本次先前審查一致；一般/-O verify 重跑通過原音目錄 29 個 SHA，另核十段原接受乾聲與綁定 SHA 相同。此是 bytes 核對，不代表新音聽審或採用；未修改原音。

更正紀錄：初稿原場面 SHA 字串誤植，已以實際 `scene-working.json` bytes 重算更正為 `3707a14e1716dc175d0f8df3207c77fc71473549a7e7d2cbe1b131f0e8cfdfe6`；不影響原檔或驗證。
