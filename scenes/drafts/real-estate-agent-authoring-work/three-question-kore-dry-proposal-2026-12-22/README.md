# 不動產三題六段 Kore 乾聲候選

**未聽審、未採用、不可發布。** [離線審閱頁](review.html) 只引用六段新乾聲，手動播放、不自動播放或連外；聲線及語速是 API 請求值，並非已核實的聲學事實。p3 未另混入環境音，實際聽感待審，不能視為快＋環境音完成。本次未播放、改動或混合任何舊音；沒有把候選接進主稿。音訊內容、自然度、TTS 權利／政策、母語與用戶聽審、環境音素材和新混音均待確認。

三題六句逐句對照固定工作稿及同版題級「可採用」收件；題級採用不擴為新聲音採用。固定稿 SHA `1c0d85325f0fd1f5cb697a22c6bfc62b72388c367ace64fe72ddb25f30594e6e`、側車 `b69d65300461fecccc2a7e1e5366b71d019ecc1b7be59b1a50d57c5972345866`、收件 `79cb8bd464692b6707db75942f7b65122a57a854c85c3dd42c8c1b639d362ed9`；六句、請求參數與輸出逐筆見 [manifest.json](manifest.json)。首練現標 Aoede，這六句請求 Kore，p2 1.0、p3 1.25；是否聲學上符合需求尚未聽審。

2026-12-21T19:15 UTC 使用 Google Cloud Text-to-Speech `v1/text:synthesize`，日語 `ja-JP-Chirp3-HD-Kore`、純文字、MP3；直接保存回傳 bytes，無自動混音。表列時間為 ffprobe 9.0.1 MP3 容器時間，不是實際語速或主觀品質證明：

| 問法 | 原文 | 請求速率 | 秒 | 回傳 SHA-256 |
|---|---|---:|---:|---|
| move-in p2 | ご入居はいつごろをご希望ですか。 | 1.0 | 2.328 | `fd35bce337a13aa0acd91305c49de315df7b5e424519fca00bb2e6435a11fd5d` |
| move-in p3 | ご入居の時期はいつごろをお考えですか。 | 1.25 | 2.160 | `8e44b76c12cef2d58a7f105d4de8c3d39273d8b04f27ead09206fc60ed2d0f9e` |
| layout p2 | ご希望の間取りはありますか。 | 1.0 | 1.944 | `79ebd593280bbd9b08016beb5ab78ad395ef239d30c10c45638b70faa1124a8a` |
| layout p3 | どんな間取りのお部屋をお探しですか。 | 1.25 | 1.944 | `fc3087bb2b9d04833720172befa57438379b1ec10e6b29c71b1131ad365001b8` |
| viewing p2 | お部屋を見に行きますか。 | 1.0 | 2.016 | `87297c69af8aa3fe1922144b0c942621a26a720395986cb65022d564a3136d42` |
| viewing p3 | 内見をご希望ですか。 | 1.25 | 1.416 | `70d27570e05bc40f389eb33cc12540925412dcf4484bca23ed861957172789f3` |

六句共 89 字；[Google 官方價目](https://cloud.google.com/text-to-speech/pricing) Chirp 3 HD 超免費額後每百萬字 US$30，估計 US$0.00267，是否使用免費額、稅及實付未知。勿重新執行生成器：會產生請求，且它拒絕覆蓋輸出。

固定 manifest SHA `788193e6ee6a9f489fef9dd1954bf7fe36b5585c35b5d005af52c8404dac78ef`、生成器 `110cabef1a8ece15afb65d16ac5464d50421c9fda3d78646b9be43509c553a5b`、[fixed.json](fixed.json) `f1d1b01e97ba7f82e7e7173f424419fbc185b683d3d9b3ae88baf1ee11a7827d`。`python3 verify.py` 或 `-O` 只讀核題級收件、六段 bytes、容器時長及舊目錄 56 檔 hash；其中 28 現行引用、28 其他歷史檔。以上不等於聽審或 App 支援。
