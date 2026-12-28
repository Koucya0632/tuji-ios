# topup-05 明確結果欄位：跨端契約提案

**僅工程與內容審查提案，不是現有支援格式，不可發布或整合。** 相對固定唯讀候選 `5285bd722a24e69fbe67b5d11f100b59b43c1c4123b829c1aa26e91a6cb0e4c8`，僅將空 response 改為 `response.answer`（繁中 `1,500 円`、簡中 `1,500 日元`、英文 `¥1,500`，逐字取原題唯一正選），並提出 `wordReveal: afterResolution`；保留既有 `beforeQuestion` 與其他欄位。答案代表本題所選餘額，不是要說的話或真機操作，不含 voice/audio/action。

`response.answer` 尚未被目前 iOS／Android 場面契約、validator 或發布程式接納；提出它是為了讓工程能明確區分答案顯示、語音回應與動作，**不是宣稱已實作或可安全解碼**。`wordReveal` 是現有草稿支援的防洩答標記，但本題 `wordIds` 本身尚缺，僅加標記不能證明詞卡及所有入口安全。雙端在正確作答後、錯答／跳題時、詳情及走一遍、讀屏、後退、帳號切換與過期事件下的顯示和連結時序都要驗；也須確保答案欄與 action/text 互斥、按地區檢查必需語言、舊版相容與版本閘、發布驗證及同步測試。建議新標籤「正確答案／正确答案／Correct answer／正解」是待工程及母語確認的四語新文案，並非既有標籤或使用者決議。

`python3 build.py` 核對固定來源、唯一正選與原有題前欄位，反向去掉新欄後比對整份檔案；[候選](scene-proposal.json) SHA `445caeed20a4e0c8ce58f3ee0cae225df0b43a4e8e56e3d07a2e46df51796141`。原來源題級收件 `ae560a673e5843b0bc72706dc54ef7d1e6aa5ebf19e29db0ea1017d2b27647c4` 固定選項，但不等於批准新增結果欄、畫面重排、額外確認或四語標籤。

固定 iOS `aa374ec` validator SHA `f1a9eab227959eea323fdc691dbbb457b3836357b2d281e63b12c88e5c5face2`，同音檔、`--allow-schema4`，[前](before.log)／[後](after.log)均 exit 1、34 行；本題錯誤從 `response.text is empty` 變為 `response.text missing`，詞條缺欄不變。這是**現有契約尚不支持新欄的預期證據，不是驗證通過**。場面其他題、04 視覺裁決、圖鑑與素材權利、母語、App 實測及使用者確認仍待處理；舊候選、主稿、音檔未動，未播放任何音訊。
