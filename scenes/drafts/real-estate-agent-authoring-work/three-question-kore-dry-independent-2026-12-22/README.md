# 不動產三題六段乾聲獨立複核

受審 README SHA-256 `366da1d818f77c725a75fec2dd2dc4401e5acd166e6a62bcd3fe1c0e631c2063`；manifest `788193e6ee6a9f489fef9dd1954bf7fe36b5585c35b5d005af52c8404dac78ef`；審閱頁 `7a9de627f482a3ef4ab607852c58ae13db64351a82b6d3aa81803569d152d4c8`；verify `9ba80b420ca1d6fa7c5b4f37a055367ed842ab5fc34490eaeab17796b919796f`；fixed `f1d1b01e97ba7f82e7e7173f424419fbc185b683d3d9b3ae88baf1ee11a7827d`。

固定資料與檔案身分檢查通過，可供待聽審；新音未採用，不可發布。本次未播放、解碼或改動任何音訊，也未執行生成器或重送 TTS。只對新檔以 ffprobe 查容器格式與時長，既有檔僅比對 bytes 雜湊。

固定工作稿 SHA `1c0d85325f0fd1f5cb697a22c6bfc62b72388c367ace64fe72ddb25f30594e6e`、側車 `b69d65300461fecccc2a7e1e5366b71d019ecc1b7be59b1a50d57c5972345866`、題級收件 `79cb8bd464692b6707db75942f7b65122a57a854c85c3dd42c8c1b639d362ed9`。六句逐字與工作稿及同版三問題級「可採用」收件一致；題級收件不涵蓋新音聽審。第一問法記載 Aoede，兩個複習問法紀錄請求 Kore，p2 速率 1.0、p3 1.25；這些是請求設定，非實際聲線或語速的聲學驗證。

| 問法 | 固定原文 | 容器秒數 | 新檔 SHA-256 |
|---|---|---:|---|
| move-in p2 | ご入居はいつごろをご希望ですか。 | 2.328 | `fd35bce337a13aa0acd91305c49de315df7b5e424519fca00bb2e6435a11fd5d` |
| move-in p3 | ご入居の時期はいつごろをお考えですか。 | 2.160 | `8e44b76c12cef2d58a7f105d4de8c3d39273d8b04f27ead09206fc60ed2d0f9e` |
| layout p2 | ご希望の間取りはありますか。 | 1.944 | `79ebd593280bbd9b08016beb5ab78ad395ef239d30c10c45638b70faa1124a8a` |
| layout p3 | どんな間取りのお部屋をお探しですか。 | 1.944 | `fc3087bb2b9d04833720172befa57438379b1ec10e6b29c71b1131ad365001b8` |
| viewing p2 | お部屋を見に行きますか。 | 2.016 | `87297c69af8aa3fe1922144b0c942621a26a720395986cb65022d564a3136d42` |
| viewing p3 | 内見をご希望ですか。 | 1.416 | `70d27570e05bc40f389eb33cc12540925412dcf4484bca23ed861957172789f3` |

原目錄執行 `python3 verify.py` 與 `python3 -O verify.py` 均通過六段固定 bytes、ffprobe 格式／時間、來源／收件及既有 56 檔與歷史清冊 hash 集合；28 檔為現行引用、28 檔為其他歷史檔。於臨時目錄複製 verify 和 fixed，在 fixed 追加空白後執行遭 `ValueError: fixed` 拒絕；此負控只覆蓋固定檔篡改。驗證依賴工作樹固定相對佈局及本地 ffprobe。

生成器原碼記錄 API 請求及保存回應的意圖，manifest 記錄相應參數、時間與輸出 hash；兩者可核一致性，但本次未親見或獨立查驗外部 API 請求、回應、帳單或執行時版本，不能由文件單獨證明交易歷史。p3 記載未另混環境音；並不證明回傳音訊聽感沒有背景聲，也不滿足環境音要求。聽感、發音、聲線、語速、合適音床、權利、母語與用戶聽審均待確認。

審閱頁靜態檢查僅有六個新檔相對路徑、`controls` 與 `preload="none"`，無 autoplay、script 或外部資源；有未採用及 p3 未另混音提示。本次未打開瀏覽器或實測播放及無障礙。

六句 Python 字元計數 89。[Google 官方價目](https://cloud.google.com/text-to-speech/pricing)列 Chirp 3 HD 超出免費額每百萬字 US$30，按此計算 89 × 30 / 1,000,000 = US$0.00267；實際帳單、剩餘免費額、其他請求、幣別和稅未知，不能當成實付。
