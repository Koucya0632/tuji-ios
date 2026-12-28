# door 本機 Git 授權追查獨立複核

結論：受審調查對有限本機 Git 範圍的缺證結論成立；三次路徑映射及一般 AI 圖製作規範不構成這張 door 圖的創作者、生成來源、授權或目前圖片 bytes 的證明。沒有找到證據不等於權利不存在。需素材負責人提供與確切圖片版本對應的來源與使用許可。

固定受審 README SHA-256 `9e6210aa6cf3cd8f33c3430add75a581ee6269b6d592eb886a1176807194080b`、git-evidence `d3aac6535246eaa9f7dc7ea92cb60a3608d35c4fa75922268ddc0665d03310c2`；受檢本機 tuji-web HEAD `f6e5481673ae6141c6039836d25990d208f7637a`。本輪未發現受審目錄有 verify.py，故直接以 Git 及文字自行複核，沒有聲稱固定驗證程式通過。

重跑 `git log --all -G '"door"[[:space:]]*:' -- lib/image-urls.json` 得三筆，提交 SHA、日期和訊息與清冊一致：`96863d8b84f683589ed018aef0c6bb726fbd8246` 本機 PNG 上傳與 Storage PNG 映射；`e574863aa523b19d00be7ec3c3a58e13a872c845` 改指 Storage WebP；`eb91fe944b6df681147a7b89f1fbdf872f69d6b1` 改指 R2 WebP。自行讀取三版 Git JSON 文字後比對 door 值、整份 mapping SHA 和每次 diff-tree 變更檔清單，均與清冊一致。提交訊息聲稱批次遷移及資料庫更新，是歷史文字，不是本輪驗證當時或現時遠端狀態或檔案相同的證據。

`96863d8:WORD_IMPORT.md` SHA `e291b7ea4d83749d1d9eae1744d98cbd9d9b1dfc62e1a19d67f92631c679df0f`；其第 9 節描述一般 AI 生成教育插圖規範與範例提示詞，沒有記載 door 單張的模型、生成者、來源檔或具體授權。`96863d8:scripts/upload-local-images.ts` SHA `23393bcb9aa499abfa31fcc6f9174fa9307570a32c197fcbc97cd438424be04f`；腳本表達從本機 PNG 上傳及更新記錄，且有 `image_license = COALESCE(image_license, 'local-upload')` 標籤；該操作標籤不是許可條款，腳本亦不能證明特定素材合法來源或成功上傳。提交者、批次遷移訊息及網址均不能替代授權。

重跑初始映射提交父樹的 `door.png`、`door.webp`、`door.jpg` 路徑篩選、全本機 refs 同名圖路徑歷史及排除映射檔的 `door.png` 字串歷史，均無結果。這些是限定路徑／字串、現有本機 refs 和已追蹤內容的負面結果；不涵蓋其他檔名、失去的 refs、Git 外部儲存、未追蹤檔、供應商或人員紀錄。三版映射文件 hash 不等於圖片 hash，不能證 PNG、WebP 及現行物件為同一內容。

本輪只讀本機 Git 和文字，未開啟、下載、尋找替代來源或繞過任何受拒圖片，亦未播放或修改音檔或原資料；未作使用者採用、素材授權及發布判定。
