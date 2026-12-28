# 便利商店店員 customer 角色獨立複核

現行工作稿 SHA-256 `113c3649e70903dda28b7059b0dc0b3840df20b1ee557d35dc1987cc41b1bc73` 與封存 after 相符；before SHA `99d48aa62d76f748f23e0526fab1f235af8ca4fcdc86d74c2fe31ab3bfae80d7`。在記憶體移除六題共 18 句新增 `customer` speaker，並把 schemaVersion 還原後，整份 JSON 與 before 完全相等。逐句核對側車來源指標和音訊來源紀錄，18 句的顧客角色、原文及 voice 均一致；直接比對 24 個既有音檔 SHA，24/24 符固定清冊。沒有播放或更動音檔。

側車來源及原題級收件保留原版本與原授權範圍；不能以角色一致或聲音位元一致推定使用者已接受新 schema、App 映射或新版本。獨立重跑封存唯讀 verifier 成功，並另以 iOS `aa374ec` 最新 validator 對現行稿及相同音檔在臨時目錄執行 `--allow-schema4`，exit 1：konbini-01、03、04、06 均缺 `wordIds`；未提供詞表，不能推斷已列 ID 的存在或正確性。

額外限制：六題各三句 voice 都標 `ja-JP-Chirp3-HD-Aoede`；現行 validator 不同聲線檢查僅覆蓋 review speaker `clerk`／`staff`，不包含 `customer`。角色改成 customer 後沒有聲線錯誤不能證明符合原換聲音需求；須確認規範適用與已確認音檔的處置，不得因此要求重聽或修改已確認音檔。缺詞查重與空列決定、素材權利、角色顯示與雙端音訊／無障礙實測及發布尚待完成。本次未改主稿、側車或音訊，也未訪問受政策阻擋頁面。
