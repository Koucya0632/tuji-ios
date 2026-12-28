# 不動產複習環境音：隔離方案，未混音

**優先研究既有程序合成室內音床，但尚不能稱權利、情境或新混音已通過。** 此次只核固定檔案、來源文字及雜湊，未播放、下載、修改或混音任何音檔；沒有新的成品或使用者採用。查閱外部頁日期 2026-12-21 UTC。

## 現有音床與來源

日本留學生批 [media-v1 清冊](/Users/rex/Desktop/tuji/docs/content/scenes-jp-student-01/media-v1/manifest.json) SHA `140835cd1cf22148a5d86a2889824b412b0a5f815ab37d884d97f73dc3a2deac` 記錄 move-in、layout、viewing 三段**舊 Aoede p3** 各使用相同 `final-mix-v1/beds/move.wav`。該音床本機 SHA `dc758f99156e9fab1a1700f718da66957a8e38ed7512c4cdc3b0ea2787935d89` 與清冊一致；[產製說明](/Users/rex/Desktop/tuji/docs/content/scenes-three-audiences/final-mix-v1/README.md) SHA `76d035e4a3897c042116daf6cd7df175c571afb911e6121a31fd78091afe22cc` 記由固定種子及數學波形自製，非外部實錄，無錄製人聲或音樂；[留學生批說明](/Users/rex/Desktop/tuji/docs/content/scenes-jp-student-01/media-v1/README.md) SHA `0e1d4a827a5f6549cc1b040698e966a62b3f22091aab0a071baaa195e0d4d079` 明言只是室內聲示意，不可稱為真實房仲收音，場景吻合與可聽性未審。合成腳本 SHA `3fffee7199cec80df480c164b631bfb38c221949a0224e6bd3e412f66a853076`；權利來源記為本工作成果，但要用於付費 App 的權利鏈及實際使用決議仍待確認。

原 2026-12-01 校準批「背景與最終混音不用再審聽」只適用其指定批次，不延伸至這些新 Kore 乾聲、新混音或本留學生批。歷史混音記 -22 dB 相對全段人聲 RMS、前後各 0.3 秒、舊 p3 另行 atempo 1.25；這只是先前製作記錄，不代表本批自動合格。

## 外部選項及限制

- [Fupicat 的 Busy Office No People Loop](https://freesound.org/people/Fupicat/sounds/534123/) 作者自述無聲音人聲，含電話、打字、列印，並列八個自稱 CC0 的第三方來源；頁面標 CC0，顯示登入下載。未登入、下載或播放，也未核八個來源及第三方權利。頁面描述不等於實際無人聲，電話聲亦可能干擾；不證日本房仲實景。[CC0 官方說明](https://creativecommons.org/publicdomain/zero/1.0/) 容許在授權權利範圍商用、修改及散佈，通常不要求署名，但不清除他人權利。
- [Pixabay Office environment](https://pixabay.com/sound-effects/film-special-effects-office-environment-61733/) 頁面標示 Pixabay Content License 與 Oscar de Ávila (Freesound)，非上傳者即必為錄音權利人的證明。使用者提示可能含背景對話；本次頁面文字未證，亦未下載或聽。其[官方摘要](https://pixabay.com/service/license-summary/)允許免費使用、修改且不要求署名，但限制原樣單獨散佈並提醒可能有第三方權利；完整條款、來源授權、內容和具體 App 使用仍需核。因背景對話／答案洩漏可能性未知，不優先。

## 可審執行方案，現在不執行

方案 A：在權利及來源確認、產品接受以虛構室內合成聲為背景後，對三段新 Kore p3（move-in `8e44b76c12cef2d58a7f105d4de8c3d39273d8b04f27ead09206fc60ed2d0f9e`、layout `fc3087bb2b9d04833720172befa57438379b1ec10e6b29c71b1131ad365001b8`、viewing `70d27570e05bc40f389eb33cc12540925412dcf4484bca23ed861957172789f3`）各自生成**全新隔離輸出**；以已記錄 -22 dB RMS／前後 0.3 秒作初始比較參數，固定 bed、每段輸入、輸出 SHA 與參數。新 p3 已請求 speakingRate 1.25，不再套用歷史 atempo，避免疊加加速。這些是待評估的工程設定，不保證人耳相對響度、清晰度或自然度；必須逐段聽審、母語及用戶確認，再做峰值、時長和 App 測試。不要覆蓋乾聲或任何已確認素材，也不要把乾聲接受推成新混音接受。

方案 B：先依授權與正常取得方式取得適配室內錄音，固定來源與權利、逐段確認無可辨識私人內容／廣播與答案提示，再以同樣隔離方式比較。Fupicat 現有登入門檻尚未處理，不繞過；Pixabay 的具體內容與來源權利未核。若需要真實日本房仲現場感，程序合成與上述外國或不明地點錄音皆不能聲稱實地日本錄音。

[新乾聲清冊](../three-question-kore-dry-proposal-2026-12-22/manifest.json) SHA `788193e6ee6a9f489fef9dd1954bf7fe36b5585c35b5d005af52c8404dac78ef`。`python3 verify.py` 正常及 `-O` 核音床、來源、舊混音文字關聯、新 p3 bytes 與舊目錄 56 檔雜湊；該檢查不播放、不產混音，亦不證聲音和權利。所有候選仍需獨立審查及採用決定。
