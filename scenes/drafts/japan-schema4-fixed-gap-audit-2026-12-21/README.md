# 日本 18 場固定稿：schema 4 缺欄與整合阻擋

固定分群所指 18 份現行工作稿、113 題，欄位存在性掃描發現：85 題缺 `wordIds`、13 題至少一問缺 `role`（共 39 問）；另有 58 問缺 `speaker`、9 問缺 `speed`、9 問缺 `ambience`、2 問的 text／voice／audio 只有部分欄位。12 場標為 schema 4、6 場為 schema 3。這些是**欄位存在性**計數，不是逐題語義正確、聲音授權、schema 升版可行性或完整 validator 結果；`screen` 無語音的合法情況與 enum、空值、型別、選項等均未由此掃描證實。

**未建立 role 整合候選：** 對尚缺 role 的題，已查閱的既有來源未提供可直接套用、無待裁決語意的完整首練／複習標籤。role 影響實際首練播放而非單純位置補值；原題收件「可採用」或 p1／p2／p3 排列不能自動證明新的 role 已受審。下列是有固定證據的具體阻擋，並非宣稱其他所有可能解法不存在：

- `university-class.roll-call`：原題已有題級收件，但[既有 role 提案證據](../university-class-authoring-work/role-proposal-evidence-2026-12-18.json) SHA `084606875375db283f532c2ebbd0755bc65897f96c2fb241facacead04f9baf6` 明列排除，因在場與出席語用待核；`page` p3 的邀請語氣亦待核。不能只照 p1/p2/p3 填標籤。
- `clinic-reception.wait`：既有 role 提案排除該題；固定稿 p3 已換成新句且未齊音訊欄，不能把原版收件外推為該句與首練安排通過。
- `bank-account-opening.purpose`、`real-estate-agent` 四題、`university-international-office` 兩題與 `ward-office-move-in` 兩題，既有角色提案各自明示用途、前提、語氣、時點或出示／暫收等待核，未在本輪視為新授權。
- `ic-card-top-up.topup-06` 有另一份已獨審的角色**候選**，但其原題前指向旁邊機器可能提示正選，且速度、環境音、詞條及角色排序仍待審；這些未決問題使它不符合本輪「無待裁決語意」條件。未存取此前受阻頁面。

完整逐場 SHA、缺欄 ID 與逐問缺項保存在 `inventory.json`。這是候選選擇的缺口紀錄，沒有填空 `wordIds`、沒有更動 role、文本或音檔；須先取得題級語意／音訊首練順序的明確決策，或找到已明示 role 的同版來源，再製作可逆候選。圖鑑詞應完成語義、權利與時序依賴，不能憑空填 ID 或把 `[]` 當需求已完成。

## 雙端契約的靜態核對與限制

在本輪實際讀到的 iOS 工作樹 `aa374ec0b06e7bb3d7ece047298654922cde4855` 的 `Tuji/Core/Scenes/SceneContent.swift` SHA `7e5c9d1f93586acdb61aa2f62a9b3cac34271a18cb7d3c30cacc2fd4ef4e4544`，`SceneQuestion.wordIds` 為非 optional，`Phrasing` 的 `id, role, speaker, speed, ambience` 由 decoder 必填；說話的 text／voice／audio 必須全有或全無。Android 工作樹 `858a385afde973c83aa1be8128550f7443650864` 的 `core/scenes/src/main/kotlin/app/tuji/android/core/scenes/SceneContent.kt` SHA `61a00a07263ebc2cbb389838fa542168d2df61ba076c77e27ee802850221ae94`，`SceneQuestion.wordIds` 和 `Phrasing` 對應欄位亦無預設值。這是對兩端**指定本機版本原始碼的靜態核對**，不是實機解碼測試或正式發行版本認證。

沒有能在不猜 role／詞條與不處理未決語意下建立的完整候選，因此本輪**未執行候選的 iOS 或 Android 實際解碼**，也不能宣稱雙端解碼通過。待形成有據候選後，應固定其源碼版本、完整媒體與詞條，再分別跑兩端真實 decoder、validator、播放／顯示時序和使用者複審；角色／詞條／圖片與權利及實際發行仍是獨立門檻。

`python3 audit.py` 在本目錄核固定分群 SHA、重算 18 場 presence 清單並與 `inventory.json` 比對；不讀圖、不播放或修改音檔。inventory SHA `b9c34ed26012e4f91c16f95a732b8e44de3597a34a27617dce5f3e42da66a368`，程式 SHA `785bf7afe57f8350bf6d6dd17fa8c8400b9c343a717d75fd4e558023ba2d9b07`。未修改工作稿、正式資料或素材，未訪受阻頁，供獨立複核。
