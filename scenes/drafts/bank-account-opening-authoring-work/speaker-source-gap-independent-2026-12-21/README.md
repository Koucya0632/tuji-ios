# 銀行三題 speaker 來源缺口獨立複核

受審主稿 SHA `53e449543aad91dbfd221d556a19f4dc17186887f86eacd8c302908233dc5398`，側車 SHA `72b7cafca7f257055cd4c0a52db2893e8feb3cf7d68fa9d15fb481fb308e2711`；直接解析九句，三題各三句均無 speaker 欄。唯讀執行 `../speaker-source-gap-audit-2026-12-21/verify.py`，輸出與 `source-audio-hashes.txt` 逐位元一致。它列出目前九段音檔 SHA，但**未將這九個 SHA 與獨立的已接受音檔清冊逐一比對**；因此可確認目前位元可讀且可重現，不能單憑此 verifier 證明各段已接受、未被替換或應重聽。原有音訊確認及免重聽範圍依各自固定收件保留。

側車三筆題級可採用收件分別為 seal-signature-guidance `f4557e19f473039441092516a61fd2be7f67f27a86f0bf791eeda343bc395501`、address `33d71dc056beb9c2569853d6c73203e480e34d4bbb7168574225e5925796de46`、card-delivery `90fc9ac0ab6dfff54d457afafd2c53fb873818ef3637dddc6949157e5413e4ca`。本次直接讀側車內嵌收件，未獨立比對原收件匯出；收件屬既定題版，不能擴張為未標欄位的新角色批准。

seal 題前英文指曾詢問 teller，後續三句請備印章並確認簽名；該語境使 teller 說話合理，但未見三句逐組明示為該 teller。address 題前只說虛構表單與筆，三句要求填地址電話；卡寄送題前只限定現居與登記地址相同，三句說明郵寄。其語境可推測銀行人員，現有題級文字未直接逐句標說話者；在要求明示來源的判定下，不應把推測當已證實欄位。此結論限此次讀取來源，不證其他證據不存在。

固定 validator log 共 22 個錯誤、exit 1：service 1 個複習同聲與 1 個 wordIds；documents 2 個複習同聲；seal 3 個 speaker；address 3 個 speaker、空 response、缺 wordIds；purpose 3 個 role、首練及複習數、快問法、wordIds；card-delivery 3 個 speaker。這是既有日誌，本次未重新執行 validator 或檢查正式詞庫。九個問法 ID 在固定稿中可識別，並不證明已發布版本或跨裝置 usedPhrasingIds 相容。

結論：資料可用來定位缺口，不足以批准角色補填或發布；制度／母語、逐版本收件、音源權利、圖鑑、圖像、App、防洩答與進度仍待核。未播放／修改主稿或音訊，未訪問受政策阻擋頁面。
