# 便利商店四題：日本公開詞庫重新查重

2026-12-21 13:28:14 UTC 唯讀 GET [公開詞庫](https://tuji.nexflow.team/api/words?lang=zh-Hant&learning=zh-ja)；[原始回應](public-words.json) SHA `72d288baeed0575f0d4918cec41009c9b97a54b4cab5e04200c22b4919185319`，total／實際各 1,469，回應 `Cache-Control: no-store`；[擷取紀錄](retrieval.json)有時間與標頭。此回應是該時點的公開資料，不證資料庫、權限受限或隱藏內容、圖片、權利與未來即時狀態。

`python3 audit.py` 固定本次 SHA 與 2026-12-18 日本快照 SHA `aac41c8976b798ee22bd9cce8e4d98910fff780844cc0c7f1f4662d912e636ed`、1,450 筆；檢查方向、筆數及 ID 唯一。新增 19 ID、刪除 0；對共同 ID 的完整回應物件比對，變更 0。這是兩份公開回應的比較，不是資料庫歷史。查 `id`、`word`、`chinese`、`reading`、`pronunciation`；公開回應未提供獨立別名欄，不等於查完所有同義詞。[完整結果](results.txt)列四題原查詢與新增匹配、延伸查詢與所有命中。

19 筆新增逐一對照 01 加熱、03 香菸、04 寄件、06 卡付款的四個概念：

| 新增 ID | 內容 | 四題取捨 |
|---|---|---|
| beach-umbrella | 海灘遮陽傘 | 無直接對應四概念 |
| bingata | 沖繩染布 | 無直接對應四概念 |
| bitter-melon | 苦瓜 | 食材，非便當加熱或其他三題 |
| cave | 洞窟 | 無直接對應四概念 |
| climbing-kiln | 陶窯 | 加熱器具但非便利商店微波爐／便當加熱，不替代 01 |
| diver | 潛水員 | 無直接對應四概念 |
| fukugi-tree | 福木 | 無直接對應四概念 |
| manta-ray | 魟魚 | 無直接對應四概念 |
| red-tile-roof | 紅瓦屋頂 | 無直接對應四概念 |
| sanshin | 三線樂器 | 無直接對應四概念 |
| sata-andagi | 沖繩炸甜點 | 食品，非該題加熱動作或便當 |
| sea-grapes | 海葡萄 | 食物，非該題加熱動作或便當 |
| seared-bonito | 炙燒鰹魚 | 烹調食物，非該題微波便當請求 |
| shark | 鯊魚 | 無直接對應四概念 |
| spiny-lobster | 伊勢海老 | 食材，非該題加熱動作或便當 |
| sugarcane | 甘蔗 | 食材，非該題加熱動作或便當 |
| water-buffalo | 水牛 | 無直接對應四概念 |
| wave | 波浪 | 無直接對應四概念 |
| wetsuit | 濕式防寒衣 | 無直接對應四概念 |

四題舊查詢的匹配集合均無新增。延伸查詢中，01 的六個保溫／取暖器具（`beverage-warmer`、`disposable-heat-pack`、`heater`、`oden-warmer`、`steamed-bun-warmer`、`water-heater`）不是本題微波爐；03 無延伸字面命中，不證不存在；04 的 `parcel` 和 `shipping-label` 分別是包裹與標籤，`delivery-truck` 是車，其他 `airship`、`cruise-ship`、`membership-card`、`shrine-worship-hall` 是英文子串誤命中；06 的 `card-reader` 泛指讀卡機未證為付款終端、`payment-slip` 是繳費單、`cash-envelope` 是現金封筒，`airport-terminal`、`ferry-terminal`、`papaya` 是英文子串誤命中。無需因這次公開快照變化更改既有 `microwave` 候選或把其他詞填入場面。

既有 01 `microwave` 仍屬器具／p3 語境詞而非加熱動詞，答前圖卡防洩答與新確認步驟未驗；04 `parcel` 可作條件式情境詞，但原題前已可能洩答；03 菸品和 06 刷卡的合適詞／替代方案仍待主圖鑑查重。既有候選及本次判斷須獨立複審、圖片目視／日本適配／權利與雙端驗證；沒有更改任何候選、主稿、音檔或正式詞庫，也未播放聲音或訪問受阻頁。
