# direction 複習問法 Kore 乾聲候選

僅供隔離審查；**未聽審、未採用、不可發布**。未修改、覆蓋或播放原音；未混入或處理任何既有音訊。兩段回傳 bytes 直接寫入新檔。聲線與語速均為請求值，不代表已驗證實際聲學結果。p3 請求快速乾聲，未另混入環境音，實際聽感待審，不能宣稱滿足快速＋有權環境音的要求。兩端整合、聲音權利、Google TTS 政策、母語及用戶聽審與採用均待核。

題稿 SHA `3707a14e1716dc175d0f8df3207c77fc71473549a7e7d2cbe1b131f0e8cfdfe6`；固定側車 SHA `57fec6ce50d44ecc06a6a0d5fdc1a42ff2f5eebff7774223513562308da7f4b9`；原題收件 SHA `75971737370d5340b9d946d41e1aa344e3555246d7b1be4d13e604b0a2b6d12f`，direction 題版 `f4cf3687358227dd2cb53a8a90e19a643f5a9087523a68e0cf68cce3e4249d3c`、狀態「可採用」，只確認相應題文，非新語音接受。

2026-12-21 18:39 UTC 以 Google Cloud Text-to-Speech `v1/text:synthesize`、`languageCode=ja-JP`、`name=ja-JP-Chirp3-HD-Kore`、`audioEncoding=MP3`，逐句提交純文字；不傳入音軌或 SSML。不公開金鑰。請求與回傳檔記錄在 [manifest.json](manifest.json)，SHA `89de7bc798f2942f50d9784d793fa70f20cabd3aca06061e705ddbd888304ba4`；產生器 SHA `1bfe769c33e4c1ebf71fa9b937efcf0c55bd2625a31fa0f80a6593cc64bfa181`。勿重跑產生器：會產生新計費請求，且它會拒絕覆蓋現有輸出。

| 問法 | 送出原文 | speakingRate | 原始回傳 SHA-256 | MP3 容器時間 |
|---|---|---:|---|---:|
| p2 | 右の階段を上がると２番ホームです。 | 1.0 | `1997c104b6d2a48e470e2683a7a8208fbb4113b99631e7735b3432529f9b133f` | 3.504 秒 |
| p3 | ２番ホームへは右の階段をお上がりください。 | 1.25 | `c2d77133fc300f874bd9f087f40a64474b247c359c98d859803b4e6ef9554de7` | 3.024 秒 |

時間是 `ffprobe` 9.0.1 讀取容器欄位，非聽感或語速審查。成本以 [Google 官方價格](https://cloud.google.com/text-to-speech/pricing) 於 2026-12-21 查得 Chirp 3 HD 免費額後每百萬字 US$30；本次 38 字約 US$0.00114（不含稅或其他費用），是否使用免費額及實付未知。

執行 `python3 verify.py` 只讀核對題版、兩筆候選 SHA／檔長、ffprobe 容器時間和原有 29 檔全集 SHA；正常及 `-O` 均通過。不播放音訊或發送網路請求。舊音與已接受的其他乾聲保留；五題 p3 另有已接受乾聲但混音待完成，本批沒有更動。

## 審閱措辭修正

依獨立複核，頁面與本文將聲線／語速標為請求值，將環境音描述改為「未另混入環境音，實際聽感待審」。此為文字修正，manifest、生成器、驗證器及新舊音檔均未變；不構成聽審。
