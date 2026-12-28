# 澳洲銀行場面：地址與帳戶類型詞條候選

兩個未發布候選以 `candidates.json` 保存：`address-general` 指可用於聯絡、寄送或記錄的實體地址（兩句只以居住地址為例）、`account-type` 指帳戶類型（本場景及例句為銀行口座），均是草稿識別，不是正式圖鑑 ID。三語釋義、日文讀音、兩句英日繁例句、英日逐段與三語語境 gloss 已寫入；IPA 與 CEFR 僅待確認，不視為已核。`Please ` 為不可點禮貌語，`update` 為獨立實詞詞塊。例句不索取真實地址，不提供帳號或金融規則。

固定場面 `scene-source.json` SHA `c96b3f3ccfd5b807a333a1b079cf430465a91117aa5ef479361cdc102ba17ed4`：address 三問法均詢問澳洲地址；account-type 三問法均詢問開戶種類。原題收件 `receipt.json` SHA `eec6cfb2fb800da47455be3eee0ebfcd3baaf44b5c4d0f405204ddaa96b0d650`，兩題各自可採用；這不代表使用者已採新詞條或圖音。側車與題版原件一同保存，供逐題核驗。兩個詞皆直接指正選，僅能考慮答後 `afterResolution`，並須確認詳情、推薦、詞圖、無障礙及所有答前入口不洩答；目前沒有圖片，亦未聲稱防洩答已驗。

公開快照 `snapshot-zh-en.json` SHA `e5926dc052dc052c934082f0acb5d6e76e485f8d53c7aab5fee5c544539e134f`（1,488 筆）、`snapshot-zh-ja.json` SHA `72d288baeed0575f0d4918cec41009c9b97a54b4cab5e04200c22b4919185319`（1,469 筆）均為既有固定資料，僅核完整數量、精確詞頭及 id／英日詞頭／繁中詞義的有限關鍵詞掃描；掃描結果見 `dedup-scan.json` SHA `8b11b147f8715a29b93cf294a61223ad8e0a8c15a1a45dc884bc837fafbca486`。命中武士居所、住民票副本及在留卡，均非本兩詞；這項有限掃描不等於完整語義去重，同義、詞形、其他候選與目前正式庫仍待查。`type of account` 作為英語片語與日文口座の種類、場面「account／kind／sort」的關聯需內容獨立複核。既有原題與音軌完全不改。第三題 debit card 需要額外檢索既有候選，本輪未製作，避免重複。兩詞均不可填入正式 wordIds，須待完整查重、素材和所有入口防洩及盲測。

`python3 verify.py` 及 `python3 -O verify.py` 檢固定 bytes、題版收件、詞頭精確比對、讀音重組、四例英日分段重組及 gloss／kana 非空；並不證明自然度、完整語義查重、正式 ID、媒體、授權或產品已支援。待獨立語意審查、IPA、澳洲情境和素材審查；未生成或播放音訊，未修改正式詞庫、App 或場面，未發布或推送。
