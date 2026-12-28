# 澳洲第一班：三個圖鑑相依候選（未發布）

本包只作主圖鑑流程的可審草稿，不是既有圖鑑詞條，也不將候選 ID 寫入場面 `wordIds`。固定[歷史場面原稿](source-scene.json) SHA `3c1289cb09fa7aef31a6d5b70be9b053001173da953110649795a1b2f6886293`；這是舊固定版本，非現行主稿。後續主稿版本仍須重新綁定與逐題核對；此來源本身仍待獨審、不可發布。`break`、`closing`、`help` 三題的三種問法與正選分別核對，原場面、音圖和索引未改。以下只是最小概念候選，並不聲稱詞卡單獨解決完整題目。

- **break（工作或活動中的休息）**：三句均有 break 和三十分鐘；候選解釋休息概念，不表示時長固定、一定是餐休，亦不判定任何人權益。正選的「三十分鐘」仍須聽懂數量，不能由詞卡補猜。
- **wipe down（擦拭表面）**：前兩句是 wipe down，第三句是 wipe；此題語境都指擦桌，但不是逐字相同。詞條不等於桌子、清潔劑、打烊或特定消毒規則。
- **help（協助，名詞）**：第一句用 help，後兩句的 a hand 在此是尋求幫忙；不是字面上的手。詞條不包含是否需要幫忙的條件，也不包含告知同事的動作。

所有詞均可能在題前提示答案或干擾聽辨；只建議題目解決後候選呈現，實際正答／錯答／跳過／讀屏／搜尋入口與盲測未驗。原使用者題級收件不自動接受本批詞條、詞圖或時序。

## 公開詞庫查重

2026-12-21 UTC 只讀取得完整公開 API：[英語](snapshots/zh-en.json) 1488／1488，SHA `e5926dc052dc052c934082f0acb5d6e76e485f8d53c7aab5fee5c544539e134f`；[日語](snapshots/zh-ja.json) 1469／1469，SHA `72d288baeed0575f0d4918cec41009c9b97a54b4cab5e04200c22b4919185319`。原來源分別為 `https://tuji.nexflow.team/api/words?lang=zh-Hant&learning=zh-en` 及 `learning=zh-ja`。檔名中的日期標籤不代表查閱日期。

[逐字結果](dedup-results.json) 對 `id`、`word`、`chinese`、`reading`、`pronunciation` 各欄用 Unicode NFKC、casefold、strip 後子字串比對；可執行 `python3 verify.py` 或 `python3 -O verify.py`（在本目錄）。每個概念的字串組分別為 `break/rest/休憩/休息`、`wipe/clean/拭く/擦拭`、`help/assist/hand/手伝い/協助/幫忙`。完整結果中的 restaurant、forest、清潔用品、身體用品、交班等只是子字串或相鄰概念，並不適合表達本題核心；不可硬配。此結論只限公開 API 的上述欄位，不包括私有資料、未發布候選或所有近義詞；正式製作前須重查與做語義審核。

## 詞義與素材界線

[Fair Work 工作休息說明](https://www.fairwork.gov.au/employment-conditions/hours-of-work-breaks-and-rosters/breaks) 區分休息與用餐時間，具體條件依個案適用；本包只引用作詞義與範圍參考，不推定本題三十分鐘為普遍規定。[Cambridge wipe down](https://dictionary.cambridge.org/dictionary/english/wipe-down)、[help 名詞](https://dictionary.cambridge.org/dictionary/english/help) 與 [hand 的協助義](https://dictionary.cambridge.org/dictionary/english/hand) 的搜尋摘錄分別涉及擦拭表面、協助與 hand 的協助義；本輪直接開啟三個詞典頁均失敗，未能核讀正文，故僅作待覆核線索，不能稱詞典正文已核。Fair Work 官方頁正文可讀；查閱時間同上。澳洲拼字與用語、母語自然度、例句難度與 CEFR 均待獨立審查。IPA 留空待查，不能把一般英美音標當澳洲口音認證。

[candidates.json](candidates.json) SHA `79d81bc05ccabdb97b7c9f2c67f6b6b06a23352e9bf8fd9b614c3daa05a22656`，每詞兩句三語草稿及英文／日文可點詞塊；結構驗證只查逐字重組、2–8 個可點片段及 gloss／假名，不證自然度或語義正確。圖片、主詞及例句音檔尚未製作，素材權利、圖片能否區分動作和物件、跨端 UI 均待完成；尤其抽象 help 與 break 不應用與詞義不符的圖充數。未上傳、未修改正式資料庫或場面、未發布、未推送。

## 文字候選限定複審

原審回報：候選 `79d81bc05ccabdb97b7c9f2c67f6b6b06a23352e9bf8fd9b614c3daa05a22656` 的例句中英文 I 可點、`take a break` 詞塊、六句英日重組及日語假名經限定複核通過；`verify.py` 正常與 `-O` 均通過。此結果僅限本次草稿文字的上述範圍，並不代表整批詞條、素材、產品或發布通過。

來源場面 `3c1289cb09fa7aef31a6d5b70be9b053001173da953110649795a1b2f6886293` 是歷史固定版本，並非現行主稿；未來綁定須重新逐題對照。圖片和音訊均未產製，母語自然度、澳洲發音、IPA、CEFR、素材權利、答後與跳題時序、讀屏及正式整合均未驗；不得寫入正式 `wordIds` 或宣稱可以上線。Cambridge 頁面仍只有搜尋摘錄，未核讀正文。
