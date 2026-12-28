# 澳洲餐廳面試：restaurant 詞圖在地化交接 v3（獨立複核受阻）

**具體缺口：** 澳洲工作稿 `au-job-interview.experience` 引用英文圖鑑 `restaurant`，但這張圖未列入 12/02 澳洲 26 詞圖片矩陣的逐圖地域判斷。本次目視發現入口白色分幅短門簾類似日本暖簾；它能示意餐廳，但對虛構澳洲一般餐廳情境有日本樣式聯想。**建議在澳洲場面暫不把它當作澳洲通用或實景圖；交內容及在地審查決定是否採通用、取得合適澳洲示意或製作地區版本。** 這不是正式撤詞、換圖或發布決議。

## 固定素材與可重驗觀察

固定 2026-12-18 公開中文→英文方向快照 `public-api-zh-en-2026-12-18.json` SHA `ced1b18942c9ae89afb2059438357cc5e948a516ca1e0b31d4c847614790adcd`，唯一 `restaurant` row 為英文 restaurant／繁中餐廳，指向 [restaurant-ai-19c8ad4b85a3.webp](https://img.nexflow.team/word-images/restaurant-ai-19c8ad4b85a3.webp)。完整 row 固定在 `inventory.json`，該 URL 的檔名識別尾碼**不能當作已驗證圖片內容 SHA**。

2026-12-21 約 16:00 UTC 使用 Chrome 直接開啟原 URL，正常顯示，標題顯示 1200×1200。目視：白底、木框深色屋簷的餐廳立面，室內可見桌椅及暖光；入口上方掛一幅分成多片的白色短門簾，旁有展示牌但未見可辨文字。未見可辨日本文字或可辨地名。日本政府 [Noren: The Face of a Shop](https://www.gov-online.go.jp/eng/publicity/book/hlj/html/202009/202009_05_en.html) 說明暖簾用於日本餐館等店入口，可支持「類似日本暖簾」的視覺聯想；這不足以判定圖片是日本實景、全部日本店都如此、或澳洲不會有日式餐廳。上述文化說明來自 2026-12-21 搜尋結果摘要，非逐頁取得的原文；獨立 reviewer 未能打開原頁，該來源未獲獨立核對，亦不是圖像來源或授權。

本次未另存原始圖片 bytes，因而**沒有圖片 SHA 或固定 bytes 證據**；檔名與清單 SHA 只能固定 URL 引用，不能排除遠端內容變動。其後獨立 reviewer 嘗試開啟原圖與文化來源均失敗並已停止，因此上述視覺觀察與官方文化來源**未能獨立複核**；不可重試或改用任何其他途徑取得這兩項。目視記錄不證圖片國別、正式使用權或所有裝置呈現。

## 題意及答前風險

固定 `au-job-interview` 工作稿 SHA `2150ef3c5083c7c347daad5dfbfb6a2879f61a72182cbe10a2abcb99c66b9d71`。`experience` 題前「你正在虛構餐廳接受面試」，三問依次為 `Have you worked in a restaurant before?`、`Do you have any restaurant experience?`、`Have you got experience working in a restaurant?`；正選是否有餐廳工作經驗，另兩項為預約餐廳或喜歡餐廳食物。`restaurant` 表示場景／字面對象，不能當作「工作經驗」。三個選項都含餐廳，單看詞頭不能區分正選；圖像、附文、輔助文字及產品顯示時機仍須盲測，不可判定防洩答通過。該工作稿此題目前沒有 `wordReveal`，不能假設雙端已限制答後。

圖像創作者、原始來源、素材和可能商標的權利均未核；URL 可顯示、檔名含 `ai` 或詞條已引用，均不是授權證據。題目稿引用並不代表用戶同意採用此圖或對本題／場景已完成審查。音檔未播放、生成或修改；未改正式場面、圖鑑或圖片。

## 盤點與驗證範圍

在現有內容工作樹固定 18 個 `au-*-authoring-work/scene-working.json`，提取題目 `wordIds` 得 22 個不同 ID，與舊矩陣 26 個不同候選 ID 比較：`app`、`bag`、`doctor`、`password`、`restaurant`、`student-id-card` 未列在該矩陣。這只是矩陣差集，**不等於這六項均沒有其他審查**；例如 bag 另有補充審查，而 student-id-card 在 12/18 公開列標記 `textPromptOnly`，不可直接視為學生證實物圖。未逐一訪問以上其他圖，也不把不可見或未知權利記為通過。

本包 `inventory.json` 固定 18 場各稿 SHA、ID 對題與英文快照 restaurant row。`matrix-minimal.json` 是由舊矩陣 `items[].id` 衍生的 26 ID 最小清單，記錄原矩陣 SHA `7dcc928e4fa6885fa61aace1560616fc86e423916993dcd80a74da8b866d1259`；單憑最小清單無法獨立證明它等於舊矩陣。本包不依賴根工作區未追蹤矩陣的絕對路徑：必要場面與快照均依內容工作樹相對路徑查找。

`python3 verify.py` 實際讀取並逐一核對 18 個場面 SHA、重算全部引用 ID 和相對最小清單的差集、核對快照 row，並明示預設**未驗原矩陣 bytes**。可選 `python3 verify.py --matrix <本機原矩陣路徑>` 只在合法已有原矩陣時核對其完整 SHA 與萃取 ID；不是預設依賴。本次以原本機檔作可選查核通過，沒有修改該檔。普通／`-O` 均通過；將 HEAD `1b138af2e90ac568e8a2d0fbb39760007ae67743` 的 18 場和快照匯出到無原矩陣的臨時乾淨目錄，再加入本包三份驗證檔，同樣通過。本包自身尚未提交，其他檢出須先帶入這些檔案。

SHA-256：inventory `31e120e428773fbeef950ee55479753ba4d5f9e1249c058973a5ce65506ed534`；最小矩陣 `3b3ae12a64537e4cb58a5bd8daad0a0a347bc677fc29dd8e78290de138f36988`；驗證器 `f0c7798f0eb55d6b8eb146cefe5e0d7f673b7278d6d9fb7332908a4157739420`。圖片 bytes、視覺與文化來源獨審、權利和實際 UI 仍未驗證；此研究不可視為已採用或上線。前版 v1 受審稿的 README SHA `8ae64a739084075d3d879dff8407bbabed9ef3ca5843fda65885bd394d970d33`，本機原樣保留、不納入本包；其「官方文化來源於當日查閱」容易誤導，實際僅見搜尋結果摘要，以上已更正。前版 v2 README SHA `1ebecc38027025ed06a36a2dec33cca1fcaec7cad06f9e790e34ced3998471ab`，同樣不納入本包。以 SHA 留存歷史但不提供指向未隨包提交檔案的連結；不讀取先前受阻素材或修改音檔。
