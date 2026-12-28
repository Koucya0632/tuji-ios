# 日本 18 場 schema 4 缺欄盤點獨立複核

結論：固定稿欄位存在性數字可重現，且 13 題缺 role 不可由 p1／p2／p3 猜填。這不是雙端 decoder、validator、內容／素材或發布驗收，也不證每個存在欄值合法。

固定 SHA-256：README `dd89eccd1d01dac9cad937497a8b0da9ad138cc10ebe634c204cebb82ce1da81`、audit.py `785bf7afe57f8350bf6d6dd17fa8c8400b9c343a717d75fd4e558023ba2d9b07`、inventory `b9c34ed26012e4f91c16f95a732b8e44de3597a34a27617dce5f3e42da66a368`、分群 `bdb6555018fe9599ae96504e4955aa7d098bb328f28c977b2690bb5daa97bab2`。內容 worktree HEAD `57550c81f6b398448b286b4a3b853a788f877ccb` 逐一用 `git show HEAD:<path>` 比對 18 份工作稿與本地 bytes、inventory 內 source SHA，均相符且受追蹤。

獨立由 18 場直接計算：113 題；85 題無 wordIds key；13 題至少一問無 role，共 39 問；58 問無 speaker、9 問無 speed、9 問無 ambience、2 問 text／voice／audio 有部分非 null；12 場 schemaVersion 4、6 場 3。role 13 題是 bank-account-opening.purpose、clinic-reception.wait、ic-card-top-up.topup-06、real-estate-agent 的 budget／station／guarantor／initial-cost-names、university-class 的 roll-call／page、university-international-office 的 health-insurance／orientation、ward-office-move-in 的 move-02／move-05。university 原 role 證據明列 roll-call 在場／出席及 page 邀請語氣待核；clinic 原 role 證據排除 wait p3 未明說叫名，不能把舊版核可推及新句；topup-06 角色候選亦不等於已採用或答前安全。其餘題目須逐項核對來源及用戶決策，不從 ID 順序填值。

iOS 工作樹 HEAD `aa374ec0b06e7bb3d7ece047298654922cde4855` 的 `Tuji/Core/Scenes/SceneContent.swift` SHA `7e5c9d1f93586acdb61aa2f62a9b3cac34271a18cb7d3c30cacc2fd4ef4e4544`，與 HEAD 追蹤原碼一致；第 473、518、585–603 行分別顯示 wordIds 非 optional、首練取 first、各 role/speaker/speed/ambience 必填及語音三欄全有或全無。Android 工作樹 HEAD `858a385afde973c83aa1be8128550f7443650864` 的 `core/scenes/src/main/kotlin/app/tuji/android/core/scenes/SceneContent.kt` SHA `61a00a07263ebc2cbb389838fa542168d2df61ba076c77e27ee802850221ae94`，與 HEAD 追蹤原碼一致；第 200、228、258–263 行的 wordIds 及角色等欄無預設，首練查 first。此為指定開發樹靜態閱讀，未跑實際 decoder 或驗已部署版本。

一般／-O audit.py 均重現固定 inventory。再在臨時目錄從內容 HEAD 匯出分群及 18 稿、加 audit 與 inventory 複本，兩模式通過；臨時一個 scene 末尾加空白後兩模式均因固定輸出不同拒絕。此負控靠結果中的原稿 hash 改變被拒，而不是逐份源稿在讀取前以既定 hash 拒絕。盤點目錄當時是否提交不影響這個臨時複本測試，但乾淨檢出須提供 audit／inventory。presence 掃描把 key 存在但 null／空值也算存在；非 null 部分語音才算 incomplete，不檢 enum、型別、資料實際有效性、合法 screen-only、音檔存在或聽感，也不驗完整 validator。

母語、制度、圖片音訊權利、聲線與聽審、實機播放與無障礙、詞條和使用者採用均待辦。未訪受阻素材或播放音檔，未修改場面或正式資料。

補充計數單位：逐筆 phrasing 物件算缺 key，無另按題去重：58 筆缺 speaker 對應 20 個唯一題 ID／58 個唯一 phrasing ID；speed 缺 9 筆對應 6 題／9 個唯一 phrasing ID，ambience 同為 9 筆、6 題／9 個唯一 phrasing ID。語音三欄以 `z.get(k) is not None` 逐問計數，三欄恰有一至兩個非 null 才算不全；兩筆分別是 clinic-reception.wait 的 `clinic-reception.wait.draft-new-1d1fd0bca17a` 和 part-time-job-interview.residence-oral-confirmation 的 `part-time-job-interview.residence-oral-confirmation.draft-new-638b5417ba95`，均僅 text 非 null、各屬不同題。所有數字是 presence／非 null 檢查，並非兩端實際解碼結論，也不推斷應補何值。
