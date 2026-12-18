# 校準批音訊來源與供應商文件核對（待獨立複核）

核查日：2026-12-18；本紀錄不是法律意見、正式使用授權或發布核准。未播放、解碼、產生音訊，未查詢憑證或帳戶。

固定資料：原校準批 `calibration-audio-exact-links-2026-12-16/links.json` SHA-256 `13209151e8799c59a115db3cd0ac4a1567c8adedc46cd47e6de7bc67e3f3294c`，包括 83 個 selection_v4 和 30 個 p3_mix；原權利頁獨審 `calibration-rights-review-2026-12-16/independent-review.md` SHA `c913f2cf3f982e40199a4cdda538c001c83de36c41995d2842cd6814d4e50502`。兩者是原版 113 項來源鏈，不自動涵蓋後續替換或新增音。`assets/audio-v3-manifest.json` SHA `41686fff823cb208826684fc212a5eaad750df19b66248155ffa0ae6a430ea2f` 記錄 local draft TTS、Chirp3 聲線及合成佔位音床；這些標記不是供應商帳戶、實際合約或用途授權證明，不能假定全部 113 段均由此單一清冊生成。

[Google Cloud Text-to-Speech basics](https://docs.cloud.google.com/text-to-speech/docs/basics?hl=en) 說明以 Cloud Text-to-Speech 製作的音訊可用於應用或媒體，須遵守 Google Cloud Platform 服務條款及適用法律。這是有條件的供應商一般文件，並非針對本批音檔、帳戶或第三方素材的授權憑證。Chirp3 標記與文件可能相關，但尚需確認實際產品、生成時及目前適用的客戶合約、帳戶訂約主體及發布用途；若透過第三方取得，也要核第三方條款。不要僅依 Gemini 或其他產品的條款替代確認。 獨立複核本次無法讀取 Google Service Specific Terms 正文，故未核實該條款的具體內容或其對本批適用性。

尚需素材提供方提供不含密鑰的佐證：每批生成產品/供應商與時間、可連到逐檔 SHA 的產製紀錄、訂約主體及適用合約或可供核查的授權摘要、預計商業/地區/平台用途是否涵蓋；30 混音中各音床來源、創作者及可再製/混合/發布之授權；其他未覆蓋來源與後續替換版本分別核實。若為自製音床仍需確認創作者與權利歸屬。來源可用不含帳號秘密的證明或合約摘錄，勿提供金鑰。

使用者既有校準背景與最終混音免再次聽審決定維持其原適用範圍；這不構成權利驗證。原獨審已核逐項 hash 對應，但不證商業授權、母語或 App 驗收；本輪僅補官方文件與精確缺口，不將任何項標為權利通過。

## 產製腳本與 30 段混音之補充核對

`assets/generate_preview.py` SHA `5adb5b838ed75a03b8d7db3b57e13f8de72f7ea2c6618ddf55fbca3fa2bab88e` 含 Google Cloud Text-to-Speech 的 `text:synthesize` 端點及清冊文字、語言、聲線參數；`assets/scene_beds.py` SHA `842417751272b71437d914a8f5e3eb796a3ffdb1571973c87c79ae1b4d555dac` 也記有該端點。這是腳本設計的直接證據，仍不能證明每次實際請求的產品、帳戶、執行紀錄或合約；尤其不能將 v3 預覽腳本自動推及所有後續替代乾聲。

`final-mix-v1/manifest.json` SHA `d6e235bc6f26af82043bd5495a5d8a9baacaf4e06b21f036bc2ab86cf5f9d8c0` 對 30 筆 p3 記載合成音效與室內底噪由同批 `build.py` 產生、未使用錄音、音樂或第三方素材；腳本 SHA `3fffee7199cec80df480c164b631bfb38c221949a0224e6bd3e412f66a853076` 中可見以種子亂數程序合成音床的實作。本次唯讀核對 6 個音床檔各自的 bytes SHA 均與 manifest 相符，30 筆混音各自記載的音床、語音來源及成品三項 SHA 均相符；無須播放或解碼。這把原 30 筆的音床來源缺口縮小為確認該製作記錄與實際執行一致、腳本/合成素材作者及權利歸屬；它不證明製作者身分、契約、可發布權利或未列出的後續音床來源。6 個 bed 及 30 筆 hash 一致不等於獨立重現生成或確認完整供應鏈。原 [獨立複核](/Users/rex/Desktop/tuji/docs/content/scenes-three-audiences/final-mix-v1/independent-review.md) SHA `b8c6f3e56d50e808f4610614020464f527af9e8f000957fb472902f461afe8a9` 可作歷史檢查參照；本次新事實待獨立複核。
