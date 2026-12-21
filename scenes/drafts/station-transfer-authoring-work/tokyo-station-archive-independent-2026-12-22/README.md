# 東京站音訊封存及 metadata 獨立複核

結論：取得的 ZIP 身分、中央目錄和單頁 PDF 與製作者盤點相符；PDF 所列是車站周邊而非明確站內窗口。檔名／表格僅是作者的描述，不足以證明聲音實際內容、無人聲、無可辨識站名／廣播、第三方權利或本題適用，素材尚未採用。

`/Users/rex/Downloads/Tokyo Station.zip` 大小 642,044,016 bytes、SHA-256 `98df59943614f8da2173523666812dc925968dd2c61b94d9a41271d59de490bd`。中央目錄 11 個 WAV 加一份 `Tokyo Station/Tokyo Staton Metadata - Tokyo Station Metadata.pdf`；只讀中央目錄，沒有解壓、播放或解碼 WAV。PDF entry 僅解壓於臨時路徑，34,397 bytes、SHA `c8ac73d96141bd49251d425407c65c414df0dc80b86a46071e0739c49e24500c`，與候選 `metadata.pdf` 一致；Poppler 指出 xref 重建但可渲染一頁，不能由此認定 PDF 完整無缺。

獨立目視單頁表格逐項核對製作者 README：01–06 丸之內出口廣場、07–09 八重洲出口廣場、10 東京站巴士站、11 東京國際論壇；時長依序 3:01、2:40、5:52、4:19、3:44、3:21、3:34、3:51、4:30、2:09、3:18；表列 `48 24`、2 channels、originator Zoom H1n、wav。這些時間與格式是表格記載，沒有讀 WAV 頭或測量。檔名 01–06、09 含 People，03–04、07–09、11 含 Traffic；未標示 People 不代表無人聲。逐項名稱與 ZIP 中央目錄一致。

來源頁先前已核為作者自述東京站周邊、CC BY 4.0；素材內 PDF 及 ZIP 不核實錄音地點或授權者擁有全部權利。CC BY 可在授權人有權授予範圍商用改作，分享時需依授權條款署名、保留適用通知、提供授權及合理可行的來源連結、標明修改並遵守下游限制；廣播、音樂、可辨人聲及隱私等第三方權利仍須依實際選段審查。ZIP 本次只按使用者提供位置讀取；使用者表示正常免費取得，審查者未目擊該流程。

固定研究 README SHA `80293ff795c1511e8c033b7fc6ef2c78f642f1a0ee990559abc580344bf0aacf`、inventory `0ca7d6e4084708d6d57133fdee624eed82b816ebfdf6399327ba254d7c1b78be`、verify `f0c1c091d1cafcc14ef1c0a66b3203aa57bf37d9075af0f6d834a88893f47785`。一般／-O verify 均成功重算 ZIP／PDF hash 及中央目錄；它不解 WAV 或驗 PDF 表格內容，後者由本輪渲染目視。此研究依賴使用者 Downloads 絕對路徑，並非乾淨檢出可重現。未下載、播放、解碼、修改音訊或執行封存內容；混音、聽審、適配、產品授權及用戶採用待決。
