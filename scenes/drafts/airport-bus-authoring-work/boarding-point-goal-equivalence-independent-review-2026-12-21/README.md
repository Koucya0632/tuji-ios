# 機場巴士乘車處三語前提獨立複審

結論：候選可供使用者比較，不能認定已採用或畫面已具備標示牌。原英文 points out where to board 可指出或告知地點，繁簡明指標示牌與指向，屬細節不對等，不必然語意矛盾。英文加入 sign 與 tells 對齊中文的具體情境；保留原英文並刪除繁簡標牌細節是另一方向，會減少原中文資訊。決策須結合實際畫面、教學和用戶確認；兩者皆未證優於另一者。

固定原稿 `6b32b233db02b793320ddd00d7e7b761edb06e4cc2a563e75c112c14cb16be1f`、sidecar `bd071ba24f9feb9e267f308fbc63fb53fd01272049d19513e5077adbac3ed9b3`、原收件 `b3238df6cc7958a72d5bd425f2f2ce6001da5725ebf409c7e15614ca2443b013`；候選 `742e455bfb634f1a7963ebcdf73ec8d9b44dd0c61ead6f8874678bf1993b5552`、README `a53c42221ef7d41ead3bf68d560ae908d0da6680516179045fed1f0ab1bfae34`、verify.py `6243a01c347a09246689a2ca609379dd1a1c3aa5d0b780c028d7cb29ea5879ce`。獨立結構比對透過 verifier 的反向還原：僅 goal.en 從 `You have your ticket; the clerk points out where to board.` 變成 `You have your ticket; the clerk points to a sign and tells you where to board.`；三問、選項、解說、回應及音檔引用不變。sidecar 的 candidate_reviewed_context before/after 英文均與候選相同，但其欄位本身不能證明該句獲批准；sidecar context 和題級收件則記原英文。2026-12-07 題級收件版 `eb541e12e1226c2078c1c85df5bfdfafeb3ec4f32e5cbb96dab1ffa625792a78` 為可採用、空評語，只能認定該版狀態，不能推定新版或新圖片被採用。

三句問話表達三號乘車處，正選是三號乘車處，干擾為二號及三點；加入沒有數字的 sign 敘述未明示正確號碼，但真圖若呈現 3 或足以辨識位置，可能讓正選突出。sidecar visual_brief 指示呈前提及說話者、不得於聽音前突出正解，`required_pointer: false`、狀態待製作或既有素材審核；三個 screen 均 null。它們不是實際圖片的證據，也不能證明不存在標示牌。本次未找到可作此題實際圖片及畫面適配的固定證據，未檢視素材，因此無法回答現有圖片是否有標牌或指向；不從 null 推論無圖。實際圖及授權、指示動作、跨入口時序、讀屏和盲測均待核。

執行 `python3 verify.py` 與 `python3 -O verify.py` 均成功：固定來源、收件、sidecar、候選與 24 段原稿引用音檔 SHA 一致；這不證明音質、既有或新素材權利、母語自然度、用戶接受或正式發布。僅讀音檔 bytes 計 hash，未播放、修改音訊或受審內容；未訪問先前受阻素材。
