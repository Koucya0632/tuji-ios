# 轉乘題答後時序隔離候選獨立複核

結論：候選只為尚未有 wordIds 的轉乘題新增 `wordReveal: afterResolution`，可作未來保護時序審查，**不代表目前已防洩答、用戶採用或可供 App 解碼**。現階段沒有已綁詞條，但未來詞條、題前資訊、圖片與其他入口均需檢查，不能以此推定安全。候選只預置欄位，並未處理缺詞及聲線規則。

固定 SHA-256：README `0ac0b37e4ded3809cf7595821a0309e082e4a76c68a8cd1017b3a9b66f36bfb9`、前稿 `3707a14e1716dc175d0f8df3207c77fc71473549a7e7d2cbe1b131f0e8cfdfe6`、候選 scene-after `d1551457f9a71478274a4836491318fd38a28b35ab4b424f891f277c484d6418`、fixed.json `c5481de77f1a7e151d4007a3723281a77da65979fe1fdce111035d18c8ebf5b8`、verify `7f9ab242e2a717ee0ec10884df635a635144d974657ea2940caf523c6417181b`。刪去新增欄後 JSON 全部與原稿結構相等；原題本來沒有 wordIds、wordReveal 或 beforeQuestion。現稿的 destination 和 gate 已有 afterResolution 及詞條；不是 transfer 題已有保護，也不能僅由設定宣稱所有 UI 入口生效。

題前說目的地みどり台、站務員說明換乘地，三問要求在桜町換綠線，正選同義；其他選項在みどり台換青線或桜町出站。側車 visual_brief 要求聽音前不得突出正解，但素材狀態待製作或審核，並非實圖或盲測通過；題前已透露需換乘，但不直接告知桜町與綠線，其他圖片、文字和讀屏仍可能露出這些資訊。題級收件 `575dc829fb3d2e7555472def5c4d639e27c2d8f2e35674bf984b3b1b142e99b9` 狀態可採用，不能延伸為新欄位、將來詞條或圖權採用。

一般及 -O verify 均通過：側車／收件與題文一致，29 個 audio 目錄檔案名稱及 SHA 固定。額外核對實際場面引用是 **24 個唯一檔名**，另外五個是未引用的舊 p2 檔；29 為整個音檔目錄數，不是 29 個當前引用，24 個引用均包含於被驗的 29 檔。未播放或解碼。臨時副本一般／-O 均通過，分別修改臨時候選、音檔與收件 bytes 後均被拒。verify.py 從同目錄 fixed.json 讀取待比對 hash，自身沒有硬編 fixed.json 的 SHA；因此可重現性與版本固定仍須外部固定上述 fixed.json SHA，不能單靠同可改的清冊證版本真實。

固定 validator `be15c59d38d2c05209da909e8ac7650feff6e6efacc1f537e709882cdf607138` 由 verifier 在臨時目錄重跑原稿／候選，兩者均 exit 1 且輸出相同：transfer 題缺 wordIds 一項，另七項不同題 p2/p3 的 review clerk 聲線與首練相同；這是既有 validator 規則報錯，不代表已確認音檔被重新審聽或必須重製。不得由此改動已接受聲音。此非兩端 decoder、實際顯示、完整權利或盲測。

保留母語、詞條決策、使用者接受、圖音權利、所有入口／答錯／複習時序、實機／讀屏與盲測。未修改原稿、候選或音檔，未播放、訪受阻來源或發布。

## 清冊固定補核

後續 verifier 已將 `fixed.json` SHA `c5481de77f1a7e151d4007a3723281a77da65979fe1fdce111035d18c8ebf5b8` 硬編後才解析；新 verify SHA `2d65043db0279d878da5684f792ec3198bccec5d233fb3da4372ec23ce53c249`。將該三行變回原直接讀取後精確還原原 verify SHA `7f9ab242e2a717ee0ec10884df635a635144d974657ea2940caf523c6417181b`，故變更限清冊固定。README 新 SHA `62231ca0740b658eea91cbb7c4a9fb6fb5a06a834f649f01cce3f0265544ce10`，刪去追加說明後精確還原原 README SHA `0ac0b37e4ded3809cf7595821a0309e082e4a76c68a8cd1017b3a9b66f36bfb9`；新增說明正確區分 24 現行引用與 5 個舊 p2。候選 scene SHA 仍 `d1551457f9a71478274a4836491318fd38a28b35ab4b424f891f277c484d6418`。

正常及 -O verify 均通過；臨時目錄僅複製 verifier 與 fixed.json 後將清冊 bytes 尾加空白，兩模式均在讀其他依賴前以 `fixed manifest` 拒絕。上述加強消除本報告原先「verifier 未自固定清冊」的缺口；原有內容、權利、聲線與 UI 限制不變。未播放音檔。
