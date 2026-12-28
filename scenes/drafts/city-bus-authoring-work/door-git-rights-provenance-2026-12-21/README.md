# door 圖：本機 Git 來源與授權追查

結論：本次限定的本機 Git 歷史與已追蹤文件**未找到 door 圖的作者、原始生成／取得紀錄、素材授權或可證使用權的明示文件**。映射歷史能追蹤網址如何變化，不能證明各網址的圖片 bytes、外觀、作者或權利相同。這是所查範圍的缺證，不等於證明沒有授權；圖像來源與權利仍 pending。

研究對象為 `/Users/rex/.codex/worktrees/jp-cashier-atlas-research-20261221/tuji-web`，檢查時 HEAD `f6e5481673ae6141c6039836d25990d208f7637a`。對所有本機 refs，以 `git log --all -G '"door"[[:space:]]*:' -- lib/image-urls.json` 查出以下三次映射變更：

| 提交與日期 | 已追蹤檔案與可支持範圍 |
| --- | --- |
| `96863d8b84f683589ed018aef0c6bb726fbd8246`，2026-06-03 20:48:58 +09 | `lib/image-urls.json` 首次加入 door 的 Storage PNG 路徑；同提交的 `scripts/upload-local-images.ts` 描述將本機 `public/word-images/*.png` 上傳並更新對應詞條。提交訊息表示本機 PNG 批次已上傳，但沒有 door 單張原始來源、個別創作者或權利憑證。`WORD_IMPORT.md` 描述以乾淨教育插圖、AI 生成圖為一般流程；這是工作流程說明，**不證明此單張由何人何工具生成或具何授權**。 |
| `e574863aa523b19d00be7ec3c3a58e13a872c845`，2026-08-23 01:19:24 +09 | 僅更新 `lib/image-urls.json`，door 路徑由 Storage PNG 改為 Storage WebP；提交描述一批詞圖改用 WebP。映射與提交訊息不能證實具體單張內容或其版權。 |
| `eb91fe944b6df681147a7b89f1fbdf872f69d6b1`，2026-09-06 22:38:31 +09 | `lib/image-urls.json` 中 door WebP 網址由 Storage 主機改為目前的 R2 映射；提交訊息說明版控映射配合資料庫遷移。這不是素材原始創作或權利證明，也不證明目前線上 bytes 仍同當時。 |

以 `git ls-tree -r --name-only 96863d8^` 對 `door.png`、`door.webp`、`door.jpg` 路徑做後綴篩選，該提交的父版樹未找到匹配；另 `git log --all -- '**/door.png' '**/door.webp' '**/door.jpg'` 無同名已追蹤圖像歷史。這不排除不同檔名、其他儲存或未追蹤紀錄；本次沒有讀取圖片 bytes。`git log --all -S 'door.png' -- . ':(exclude)lib/image-urls.json'` 未見其他直接字串提交，亦不能當全域權利查盡。

固定 `96863d8:WORD_IMPORT.md` SHA-256 `e291b7ea4d83749d1d9eae1744d98cbd9d9b1dfc62e1a19d67f92631c679df0f`；`96863d8:scripts/upload-local-images.ts` SHA `23393bcb9aa499abfa31fcc6f9174fa9307570a32c197fcbc97cd438424be04f`。同目錄 `git-evidence.json` SHA `d3aac6535246eaa9f7dc7ea92cb60a3608d35c4fa75922268ddc0665d03310c2` 固定本次三次提交完整 SHA、日期、訊息、映射與該版映射文件 SHA。可在上述本機 repository 以 `git show <commit>:lib/image-urls.json`、`git show 96863d8:WORD_IMPORT.md`、`git show 96863d8:scripts/upload-local-images.ts` 複查文字及映射；不要開啟其中歷史資產網址。

獨審已指出原圖網址不可存取；本次沒有重新開啟、下載或透過其他路徑取得任何圖片，也未取音訊或連網，未修改正式內容。前次的目視觀察不代表現在可存取，更不建立圖像 byte 身分或授權。若需解除權利缺口，須由素材權利負責人提供可審查的來源、適用授權和對應圖像版本證明；不可從網址映射、提交者或一般 AI 圖流程推定。
