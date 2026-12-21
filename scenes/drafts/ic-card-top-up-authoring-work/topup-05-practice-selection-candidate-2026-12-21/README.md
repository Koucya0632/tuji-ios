# topup-05 題內選擇答後文案：隔離候選

**新提案，未獨審、未採用、不可發布。** 受固定輸入 `../topup-05-balance-action-candidate-2026-12-21/scene-candidate.json` SHA `0ea96023f1817dabbada762bad13ff5f271455ff54059aa1be3687828365eeb7`；只替換 topup-05 `response.action` 三語：

| | 原候選 | 新候選 |
|---|---|---|
| 繁中 | 選擇 1,500 円 | 本題選擇：1,500 円 |
| 簡中 | 选择 1,500 日元 | 本题选择：1,500 日元 |
| 英文 | Select ¥1,500 | Practice selection: ¥1,500 |

文案保留受審唯一正選金額，以「本題／Practice」限定是練習內選擇，避免表述成真機下一步，也沒有聲稱真實卡片已操作。句子是結果標記而非要重做的命令，仍須對答後畫面與讀屏獨立審查。iOS 的既有標籤「你可以做」與結果標記搭配有時態或語氣不自然風險，英文標籤亦可能與名詞片語不搭；Android 為「動作／动作／Action」，語氣較像分類，仍待實測。此文案無法單獨修正 App 標籤或證明使用者不會誤讀；必要時應在 App 提供適合已選結果的標籤，不能用驗證器通過冒稱介面可接受。

`python3 build.py` 驗固定輸入 SHA、完整舊 response，反向復原後比對全部 scene；產生 `scene-candidate.json` SHA `e211eca8b19ee602e8c34ba2b71dca1aab65038be7ca41dab07da0de3ea9d628`。固定 iOS `aa374ec` validator SHA `f1a9eab227959eea323fdc691dbbb457b3836357b2d281e63b12c88e5c5face2`，同一音檔複本及 `--allow-schema4`；[前](before.log)／[後](after.log)皆 exit 1、33 行，並非整場通過。topup-05 詞條缺口、題前額外確認與畫面轉換、04 視覺裁決、權利、母語、盲測和雙端實測仍待處理。兩份固定舊候選、主稿、側車和聲音未修改；原音免重聽範圍不變。
