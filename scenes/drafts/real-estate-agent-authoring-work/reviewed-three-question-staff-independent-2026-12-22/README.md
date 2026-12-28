# 不動產三題 staff 隔離提案獨立複核

結論：九句依題前不動產店員對話與句子語用映射 `staff` 合理，可供角色候選審閱；這是對來源情境的解讀，非原收件逐句已有 speaker enum，也不證新欄位獲用戶採用、音訊聽審或可發布。沒有重複合併先前 role／normal 提案。

固定 SHA-256：README `acc14ae5d66e78837c04a3273801dd5523774c2ceb5c0f5689d81fa155f78c71`、原場面 `1c0d85325f0fd1f5cb697a22c6bfc62b72388c367ace64fe72ddb25f30594e6e`、候選 `ad0ecbe0558280c60ae62c3de4a7e11349476406403bc8ce2d34ce073c1d439e`、sidecar `b69d65300461fecccc2a7e1e5366b71d019ecc1b7be59b1a50d57c5972345866`、原收件 `79cb8bd464692b6707db75942f7b65122a57a854c85c3dd42c8c1b639d362ed9`、fixed `e441aa87c477895c9b64762c2e365d40982a1e70b433f46914d2b1d935cee93a`、verify `44e47c8e9d1148ddfc06d9929d1821e23a9f5ba1fc4324072809b47bdd832a36`。

三題各自繁簡題前為與不動產店員對話，英文為與 real-estate agent 對話；原三問均缺 speaker、已有 first/review role，原角色安排屬既有提案，非從順序新推：

- move-in 三問分別問何時想入住、希望何時入住、考慮入住時期；店員向顧客發問合理。題版 `573335ed2635a5c00587997738508a644488fa21db6db5e4b6a33e9d63da3403` 可採用。
- layout 三問問希望何種格局、有無希望格局、尋找什麼格局的房間；店員詢問顧客需求合理。題版 `036dfb940423ef5388c5857cead11a144187f2f95f9410420335b4db60ea3597` 可採用。
- viewing 三問問是否去看房、是否去看房間、是否希望看房；前兩句的同行者語意視情境而定，仍可由店員詢問；不應推定原文逐句指定同一真人或音色。題版 `b9057c0590556ef0c268107f0dde1b1ba89c4bf1b3a01cb8b73061fdbee2323f` 可採用。

三題語意和語氣仍需母語者評估；各自收件對應題版，未包含後加 enum 或聲音權利。既有 role-proposal evidence 的排除文字確列 budget 前提待核，station／guarantor／initial-cost-names 問法或版本待核；這些題未被此候選補 speaker，不等於其一定不是店員。

一般與 -O verify 通過；逐三題刪除九個 `speaker: staff` 後 JSON 與固定原稿結構相等，其他題、文字、role、音檔引用均不變。56 是音訊目錄全檔，現行場面引用 28 個唯一檔、另 28 個為其他檔；全目錄 SHA 均符合。臨時副本一般/-O 通過，分別篡改臨時 fixed、候選與音檔副本均被拒；僅讀 bytes，未播放或改原檔。

固定 validator `4839d6f8a01676ebf9cc16e64a0219202224ac91803ab029c70df999c02673e9` 在臨時目錄兩版皆 exit 1：51→48，九條 speaker 缺欄消失，同時暴露六條 review 同 first 聲線錯誤。此為規則因新標籤開始檢查，不是音軌品質判斷；不可因此推定已確認音須重聽或重製。詞條、聲線規則、排除題、素材權利、母語、用戶對新 enum 的接受及雙端實際 decode／UI／讀屏仍待辦。未訪受阻素材，未修改主稿、候選或音檔，不發布。
