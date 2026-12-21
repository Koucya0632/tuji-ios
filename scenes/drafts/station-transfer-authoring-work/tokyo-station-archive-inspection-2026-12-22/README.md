# 東京站錄音 ZIP：來源清單與場景適配

**未採用；不能僅根據清單把它判為站務窗口聲。** 使用者表示從 [創作者原頁](https://makotohiramatsu.itch.io/tokyo-station) 正常免費流程取得 ZIP，未登入、未付款、未繞過；本次未親自觀察取得流程。使用者提供的 `/Users/rex/Downloads/Tokyo Station.zip` 642,044,016 bytes、SHA-256 `98df59943614f8da2173523666812dc925968dd2c61b94d9a41271d59de490bd` 本次只讀重算一致。ZIP 中央目錄列 11 個 WAV 與一個 PDF；完整原始檔名、未壓縮長度、CRC32 見 [inventory.json](inventory.json)。CRC32 僅標識 ZIP 記錄而非密碼學完整性證明；未解壓、播放或解碼 WAV，未驗各 WAV 內容與清冊的聽覺描述。

ZIP 中 PDF entry 解壓成記憶體後與使用者提供的檔案 bytes 完全相同，另存小型 [metadata.pdf](metadata.pdf)，SHA `c8ac73d96141bd49251d425407c65c414df0dc80b86a46071e0739c49e24500c`。以 Poppler 渲染單頁作視覺核對；`pdfinfo` 曾提示 xref 重建，頁面可渲染，不能以此推定 PDF 完全無瑕疵。表列格式 `48 24`、channels 2、originator `Zoom H1n`、wav；作者頁另述 48 kHz／24-bit。以下時長是 PDF 作者表列、不是本次探測 WAV 的實測值：

| 編號 | 作者表列地點 | 表列時長 | 原檔名中的情境字眼 |
|---|---|---:|---|
| 01 | 丸之內出口廣場 | 3:01 | evening、summer、windy、people |
| 02 | 丸之內出口廣場 | 2:40 | evening、summer、people |
| 03 | 丸之內出口廣場 | 5:52 | evening、summer、people、traffic |
| 04 | 丸之內出口廣場 | 4:19 | evening、summer、people、traffic |
| 05 | 丸之內出口廣場 | 3:44 | evening、summer、people |
| 06 | 丸之內出口廣場 | 3:21 | evening、summer、people |
| 07 | 八重洲出口廣場 | 3:34 | roof、evening、summer、insect chirping、traffic |
| 08 | 八重洲出口廣場 | 3:51 | roof、evening、summer、traffic |
| 09 | 八重洲出口廣場 | 4:30 | evening、summer、insect chirping、traffic、people |
| 10 | 東京站巴士站 | 2:09 | bus、night、summer |
| 11 | 東京國際論壇 | 3:18 | international forum、night、traffic、train |

標籤含 `people` 的項目尤其不能被當成無人聲；未標 people 的項目也不能反向證明無人聲。作者描述地點均非明確站內站務窗口，故適合性需實際選段、遮蔽和防洩答審查。是否含站名、廣播、音樂、能辨認的人聲、敏感內容或洩露題目答案均未知。不得把文件、檔名或清單當作實際聽感、無人聲或第三方權利清除的證據。

創作者原頁標示 CC BY 4.0；[官方條款](https://creativecommons.org/licenses/by/4.0/) 容許授權範圍內商用、修改和散佈，但須適當署名、授權連結與標明修改，並遵守其他條件。授權僅及授權人有權授出的權利；第三方廣播、音樂、人聲與隱私等仍需依實際內容確認，付費 App、離線包及署名實作仍需工程與權利審查。[既有來源研究](../tokyo-station-ambience-source-2026-12-22/README.md) 保留其他條件與合成音床比較；本次未將其視為可使用批准。

`python3 verify.py` 只讀重算 ZIP 長度與 SHA、中央目錄及 PDF entry，並比對本機 PDF bytes；不開 WAV 或執行壓縮包內容。`inventory.json` SHA `0ca7d6e4084708d6d57133fdee624eed82b816ebfdf6399327ba254d7c1b78be`；PDF 表格逐行是目視轉記，需獨立對照 PDF。ZIP／WAV 均留在使用者下載資料夾，未加入 Git。取得、素材內容權利、場景選段、聽審與產品採用均為分開的待辦。
