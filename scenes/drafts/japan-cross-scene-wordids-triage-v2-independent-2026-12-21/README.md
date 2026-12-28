# 跨場詞條篩查 v2 獨立複審

結論：v2 去除舊 survey 的兩項非必要輸入後，可使用五項固定追蹤來源在不含 survey 的暫存匯出重現；篩查結果本身未改，仍只是研究，不能視為圖片、權利、答前安全或採用通過。

受審 README SHA-256 `109f684d50d70159d6cb2c94b2ba190c4b883e39e224d7cef51103fffb13e6cc`；build `88ca6e202a0b172d4a9d1cf86d9481f116d0158706b0c14348b869c1f351c734`；results `b138f7441071ea28d8384282d39fce10a2d9488dfda595d6f9bcd2f77de60078`。比較 v1/v2 build，僅 sources 移除 survey 和 survey_inventory 並移除兩次 load；v1 results 刪除這兩個 source SHA 後與 v2 JSON 結構完全一致。README、build 與結果 SHA 因此改變；其他篩查、問法與結論未改。

於 iOS worktree HEAD `44613127852c0088a53486d15d37f766a1ac55ef`，逐一 `git show HEAD:<path>` 證實五項均存在於 HEAD 且與工作樹 bytes 完全一致：groups `bdb6555018fe9599ae96504e4955aa7d098bb328f28c977b2690bb5daa97bab2`、其獨審 `3ac9a5290b534612e0c38e3741c376b324e8abbc9f3fc3b121ece3e41d954333`、日本公開快照 `72d288baeed0575f0d4918cec41009c9b97a54b4cab5e04200c22b4919185319`、city-bus 場稿 `221d4efc9f546624968986e1e55891ffdbcc1b138924c9c5c6c6bcce0d839f67`、airport-bus 場稿 `6b32b233db02b793320ddd00d7e7b761edb06e4cc2a563e75c112c14cb16be1f`。本 v2 本身當時仍是未追蹤研究檔，五項依賴已追蹤不等於 v2 已被提交。

將這五項從 HEAD 原始 bytes 寫入臨時目錄，加複本 v2 build/results，完全不放 survey；一般與 `-O` 均成功重算固定結果。僅對臨時 groups 尾加空白後兩模式均非零退出並報 `source changed groups`，沒有修改原來源。機械測試只證這些固定輸入及有限字串算法；其不直接檢驗其他 16 場當下檔案、不證語義或展示安全。v1 獨審另以 18 個現行工作稿逐一比對 v3 groups 的 85 題唯一 ID、來源 SHA 與三問，當時一致。

舊 survey inventory 內七場日本稿 SHA 已落後於當時現行稿：city-bus、clinic-reception、ic-card-top-up、izakaya-floor-shift、station-transfer、university-class、ward-office-move-in。v2 不再依賴它，不能把其舊時結論套作新稿證明。boarding-point 的繁簡 goal 明說售票員指向標示牌，英文僅說指出上車處；v2 README 以單一句概括「指向標示牌」不能當三語逐字等義，完整原文在 results，需後續審查。該差異與 bus 候選無法表達 3 號上車處或答前安全的限制仍存在。

篩查只以日本公開快照日文 word 字面比對問法，不涵蓋同義詞、其他語言、所有詞庫或圖片；bus 是語境詞，不表各題核心，telephone 設備不等於號碼或通話動作，soba 蕎麥麵不等於附近。實圖／權利、雙端時序、使用者採用與讀屏盲測待核。未開受阻頁或圖片、播放或修改音檔、候選及正式資料，未發布。
