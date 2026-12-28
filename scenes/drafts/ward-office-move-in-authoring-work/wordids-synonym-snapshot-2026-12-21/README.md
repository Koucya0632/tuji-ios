# 日本區役所四題：2026-12-18 快照概念初篩

未修改主稿或圖鑑，不代表完整查重、可空列或正式連結。`search.py` 對 2026-12-18 公開日文詞庫快照固定 SHA-256 `aac41c8976b798ee22bd9cce8e4d98910fff780844cc0c7f1f4662d912e636ed`，核對 total／筆數 1,450 和目標語言，依題在 `id`、`word`、`chinese`、`reading`、`pronunciation` 搜尋下列字串（不區分大小寫），列出全部命中。快照無獨立 aliases 欄與簡中翻譯欄；`readingSegments` 是讀音切分，未當別名，API 未提供的同義詞不可由此排除。執行 `python3 search.py` 可重現命中。

| 題與搜尋詞 | 命中 ID；初步取捨 |
|---|---|
| move-01：転入、転居、引越、搬入、申報、登記、住民票、residence、move-in | `samurai-residence` 是武士宅邸、`residence-certificate` 是住民票謄本、`residence-card` 是在留卡；均不等於轉入申報，不作直接詞義連結。 |
| move-03：住所、住址、地址、address、住民票、申込書、書類 | `residence-certificate` 是謄本；`document` 是泛稱文件、`document-tray` 是文件盤，均非新住址。`document` 僅保留為可能的情境詞待獨立審查，須核對卡圖、實際題意及答前提示風險，並不能代替住所。 |
| move-04：世帯主、戶長、户长、家長、家庭、household、世帯 | `home-economics-room` 是家政教室，`household-mailbox` 是住家信箱，`household-goods-section` 是日用品區，均不是戶長；排除直接連結。 |
| move-05：国民健康保険、国保、健康保険、保険証、保険、保險、保险、insurance | `health-insurance-eligibility-certificate` 是資格確認書，非國民健康保險制度或加入手續；不可替代。題意 A/B 仍待定。 |

範圍僅限列出的中日英 ID 搜尋字串和當時公開欄位；不同詞形、概念、同義詞或更新後資料可能漏掉。字面命中及人工排除只是待獨審候選，不能宣稱完整無詞或證明資料庫不存在。原先 12/01 的精確詞頭審查及「可否空列」相依仍有效，不因這輪搜尋自動解決；`document` 不代表本題已獲准使用，不建議在未核對時直接寫入場面。圖片、版權、介面時序及防洩答均未驗。
