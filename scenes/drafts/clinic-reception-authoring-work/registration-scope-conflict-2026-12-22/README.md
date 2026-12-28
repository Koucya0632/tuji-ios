# 診所範圍：掛號櫃台與診後行政的待決張力

**有明確時間範圍張力，不能自行把診後段視為已解決，也不能忽略題級收件。** 原需求 [第 52 行](/Users/rex/Desktop/tuji/docs/content/scenes-three-audiences-request.md:52) 寫「診所只做到掛號櫃台，不含看診」；[第 138 行](/Users/rex/Desktop/tuji/docs/content/scenes-three-audiences-request.md:138) 同時列入「結帳與下次預約」並寫「只到掛號，不含看診」。這兩處均須保留，不能單憑一處刪掉另一項。

固定稿 `clinic-reception.payment` 題前明寫「時間跳轉至診後行政櫃台；診療不在練習內」；`clinic-reception.next` 明寫「診後的行政櫃台片段；職員開始說話」。兩題分別教虛構金額結帳與是否預約下次，而非展示看診或要求醫療判斷。**不呈現診療**符合「不含看診」的一種內容解讀；但題前時間確實越過掛號及看診，是否符合「只做到掛號」的時間界線並未由這一做法自動證明。不能說已明確禁止所有診後行政，也不能說原需求已明確批准時間跳轉。

## 已有資料與決議的界線

- [原需求](/Users/rex/Desktop/tuji/docs/content/scenes-three-audiences-request.md) SHA `82b4b10d16043c3868ac5d08cf66ca931ec3e8decd3368e92b8f184756e8bbdd`。除不含看診外，同表明列結帳及下次預約。
- [既有草稿](/Users/rex/Desktop/tuji/docs/content/scenes-jp-student-01/draft-v5.md:71) SHA `78a7c44dd4b78c6d2378ae4fcf1173063c8479165c811f0c434bde5c345351d7` 把兩題寫成診後獨立行政場景，不呈現診療；這是製作方案，非單獨證明原需求對時間界線的決議。
- [既有獨審](/Users/rex/Desktop/tuji/docs/content/scenes-jp-student-01/independent-review-v1.md:56) SHA `7f080ea4105161b153d64d83e9db4aa7c526d4bcb43ee64ae3ecad68bb2ea799` 對兩題條件式可續製，且明記需求張力及不可稱只存在掛號前流程；這是審查判斷，不是使用者就矛盾所作明確裁決。
- 固定 [工作稿](../scene-working.json) SHA `975f09c13cb58ea5026886fe2a10a267d9b1a0e406407c961bff9632b4718a5f`、[側車](../review-sidecar.json) SHA `38f7931292c549ae34f655cbb61436c0ad056bf670892d17dbe72a905c79bd7d`。原始收件 SHA `9d1b038196d2299e64106929ddb0674613c0102a7017d6c3df11c11a2a039f88`；payment 題版 `27625e4a8a3e60ccd4a533cbdc0c5751c93c5d2c0d1c3ebcf2998183fd1d7e51`、next 題版 `7ccc6bcd2f2c76183c7c2d7b30b2b9406cb22c3bfa938db895e5a7e2c9f8afda` 均為「可採用」，固定側車同版呈現診後題前。這是需尊重的題級接受證據；收件本身沒有附文字說明是否就原需求的時間界線作出例外或總體裁決。

## 需決定的方向

1. 保留已收件的診後行政時間跳轉：保留結帳及下次預約，明確不呈現診療；須確認原需求「只到掛號」允許此時間跳轉。
2. 嚴格限定在掛號前／當下：需要重新設計結帳及下次預約如何在合理前提下表達，或由使用者裁定這兩項的取捨；不可虛構診所一定預付、憑空暗示已看診或默改已採用音檔。

目前不選擇、不改題文或音檔，不推斷使用者已裁決。此問題也影響「診察の予約」圖鑑候選與該題的適用連結：可繼續研究詞義，但是否代表此場預約內容、是否應綁定及顯示時序均須等場面範圍與母語審核。其他詞庫、制度、音訊、UI及權利缺口仍獨立存在。

`python3 verify.py` 與 `python3 -O verify.py` 固定原需求、歷史草稿／獨審、原收件及當前稿／側車 SHA，核兩題診後題前及同版可採用收件；不修改或播放音檔。這些機械核對不替代使用者決策。
