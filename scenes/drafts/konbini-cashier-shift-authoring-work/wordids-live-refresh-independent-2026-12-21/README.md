# 便利商店公開詞庫更新獨立複核

直接再次唯讀 GET [公開日文方向詞庫](https://tuji.nexflow.team/api/words?lang=zh-Hant&learning=zh-ja)，取得回應 SHA `72d288baeed0575f0d4918cec41009c9b97a54b4cab5e04200c22b4919185319`，與受審原始 bytes 相符；這只證本次讀取結果一致，不能單獨驗證製作者紀錄的精確擷取時間或歷史 headers。以獨立 Python 解析：舊快照 SHA `aac41c8976b798ee22bd9cce8e4d98910fff780844cc0c7f1f4662d912e636ed`，total、數量及唯一 ID 各 1450；新快照上述 SHA，三者各 1469；共同 ID 的完整 JSON 物件相等、新增 19、刪除 0。方向檢查由受審 audit.py 對每項 targetLanguage=ja 核對。

獨立正常及 `-O` 執行 audit.py，輸出均與 results.txt 完全一致；在臨時複本對新快照追加空白，兩模式均以 hash mismatch 拒絕，未修改原檔。逐題查詢詞與輸出確認：四組舊查詢均無新增匹配；延伸查詢 01 有六個不同的加熱／保溫器具、03 無字面命中、04 命中 parcel／shipping-label／delivery-truck 及四項英文子串誤中、06 命中 card-reader／payment-slip／cash-envelope 及三項子串誤中。各項不能直接替代其題目動作或付款方式；可能的語境詞仍須實圖與前提核對。

新增 19 ID 逐項比對日文及繁中描述：海灘傘、紅型、苦瓜、洞窟、登り窯、潛水員、福木、魟魚、赤瓦屋頂、三線、沖繩炸甜點、海葡萄、炙燒鰹魚、鯊魚、伊勢海老、甘蔗、水牛、波浪、濕式潛水衣。它們均非四題待查的便利商店便當加熱／煙品／寄件／卡付款直接概念；陶窯與食物等有寬泛加熱或食物關係，不等於微波便當，排除直接替代合理。

上述是兩次公開回應的 id、word、chinese、reading、pronunciation 字串搜尋，非資料庫全量、隱藏別名、未列同義詞、未來資料或逐張圖片審查；不能據此批准空列、權利、日本外觀或跨端防洩答。01 microwave 僅為器具／情境候選；04 parcel 條件式候選，03/06 仍需主圖鑑查重。未修改主稿、候選、音檔或正式資料，未訪問受阻頁。
