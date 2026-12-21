# au-airport-train：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成 schema 3 稿；題前／答後、原始版本、視覺三版、回應譯文、動作及時序保存在 `review-sidecar.json`，不能把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `b82c894368c07834cfcc3f2aeccefeb2660bed8579405c1a3b1b7cd1f4666c6a`、原始收件／範圍 `見側車逐筆收件及來源 evidence`、隔離候選 SHA `d86e41b9afb39d6410f9a4bcb7922d34dcbff8c3050ab541ff499f12b8c2157a`；本包 6 題及候選來源與版本固定在側車。繁簡文字與穩定正選按可核來源保留；日文字幕採用不擴大到日文選項、介面或畫面。02 題採同一成人卡本週首次機場站進出閘的繁簡前提；日文題前仍為候選。06 是三版無聲閘門，原畫面、穩定 ID 與答後時序保留側車，不將碰卡當已入站。

**以下為 12/18 回覆前歷史紀錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅目標格式及初版，不代表可發布。客群、權益沿隔離來源待正式核定；title、summary、wordIds 不假填，沒有可靠正式問法 ID 或角色時留空而不偷換。無聲畫面完整版本保留側車，未放佔位畫面冒充可操作；原題 ID 不變。舊例與待決文字不得作發布定案，圖片、角色、內容安全、字幕及動作時序待核。

`audio-evidence.json` 固定 18 筆有聲音軌文字、來源及 SHA；工作檔僅核 bytes 並複製，不播放、解碼或生成。無聲題不造音檔；聲線若無充分證據保留未定，不以雜湊冒稱已聽審、授權或擴大免重聽。

## 隔離純資料驗證

**以下為 12/18 回覆前歷史紀錄；現況見下方更新。** 臨時目錄執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[完整日誌](validator.log)有 30 行問題、驗證未通過，涉及 title、summary、wordIds、問法正式 ID、角色、無聲畫面或無口語回應；逐項以日誌為準。前置欄位缺失可能使後續檢查未觸發，不能推為通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json `c95799c12c59a1501d6dbad79a59443c4c8e536b8eeddfdbe2f33e11688a8f8f`
- review-sidecar.json `fc2a3a019017c28d34e834ae244b64acd1ea3c755d690a06f7751b15e7c1cecd`
- audio-evidence.json `1742439d20d193c6f0cab7f40b6924f575cbd9a9764506cb36594ff7c6534c00`
- validator.log `bc4e52783fa2cb28ddd01671b5bf84465353a6a8bdf8f315fa4ca8d03f294dff`

### 機場站費上限來源限定（待獨立複核）

側車 airport-02 補記 2026-12-17 Transport for NSW 官方來源：機場站費有獨立於一般車資的週上限，及同卡／裝置與一般 Opal 週期資料；站費個案與週期交界仍依當時官方資料。未改使用者已採題前、答案、解說或音軌。側車前 SHA `fc2a3a019017c28d34e834ae244b64acd1ea3c755d690a06f7751b15e7c1cecd`，現行 `bf6acb87fc08a7bebf024300304a44ba313a19b90680e1b8219f84db34bfbc9d`；此前審查僅適用所固定版本，不代表新補充已審。

### 校準原始收件與版本界線（待獨立複核）

兩場共用[校準原件](../calibration-original-receipts-2026-12-17/calibration-original.json)與[12/15 使用者補充原件](../calibration-original-receipts-2026-12-17/user-supplement-original.md)各保存一次；本場後續題級原件及逐題版本見[對照](../calibration-original-receipts-2026-12-17/version-map.json)，SHA `26c7522ea8c67953fbd618dac2039febf2c0c2e9f52344e7716259996bcd179e`。校準原件依既有交接與本機保留 originals，最初下載不可得，本輪不能獨立證明最初下載或非測試；12/15 補充與現存 Downloads 附件逐 bytes 相符。原決定不推新版畫面、音訊、權利或 App 採用。

## 2026-12-18 標題摘要

使用者對[固定頁面](../calibration-titles-response-2026-12-18/README.md)回覆「沒有意見」，依頁面逐字填入適用語言；此回覆僅限該候選文案，不涵蓋題前顯示時序、防洩答、題目、素材、權利或 App。區役所與 IC 題前線索仍待驗。此前審查及驗證僅適用各自舊版本；修改前 SHA `c95799c12c59a1501d6dbad79a59443c4c8e536b8eeddfdbe2f33e11688a8f8f`，當時工作稿 SHA `7f1acbbd62efbd31f3032a09c36e3f01d17527b37317a7fdcc6509f60f86a7c2`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `1a6614e24cf05f7c788b2191ecd68e3ec8c019579771c19fa74b1d83940e01bf`，exit 1。不可發布，待獨立複核。


## 2026-12-21 站務、動作及唯讀畫面合入工作稿

現行 [scene-working.json](scene-working.json) SHA `fe6df804b814a5a5894112c68bb01b244506a4a8abb158a68047888ba291df24`；歷史稿 `7f1acbbd62efbd31f3032a09c36e3f01d17527b37317a7fdcc6509f60f86a7c2` 原樣保存在 [scene-before.json](station-actions-readonly-integrated-2026-12-21/scene-before.json)。已把 15 句來源明示的 stationStaff、01／05／06 答後動作提案及 06 三版無聲唯讀畫面合入此工作稿。06 畫面次序以穩定 choice ID 分別為 a/c/b、b/a/c、c/b/a；三版均無聲，未虛構快速音或環境音。使用者同意的無聲唯讀複習例外不等於逐版畫面、動作或 App 已獲批准。

[可逆差異與逐項來源](station-actions-readonly-integrated-2026-12-21/evidence.json) SHA `0d166d7ab506bb3f9cc59a8eb11a777ed2bf1d3a534be08bf69b5cc8f2c29248`；現行側車 SHA `cf3aa209428ec6a9256a6ade9a4b3b48f87200a7f607e6940997535be6b85985`。所有舊側車與 pin 為歷史，33 個既有音檔 bytes 不變。題 02「同一張成人非接觸卡、當週第一次在機場站進出閘」的已採前提原樣保留；題 06 的圖鑑詞候選因答前洩答風險未寫入 wordIds。三個動作僅是教學示意，不表示真實感應、付款或入站成功。

固定驗證器（SHA `02ad8966564292f6b92490cfb8db82a376da37139051d37702125e1b9fcefab6`）在臨時目錄使用全部 33 個既有音檔、未提供詞表，[前](station-actions-readonly-integrated-2026-12-21/validator-before.log)／[後](station-actions-readonly-integrated-2026-12-21/validator-after.log)均 exit 1，分別 28／6 條問題；後版六題均缺 wordIds。來源題級收件、使用者的無聲例外與本內容編製範圍各自保留，不推定新 action 欄位、圖像權利、讀屏、實際時序、App 或進度相容已通過。schema 4 僅工作稿；正式 index、內建資源和 shelf 未改。

[整合驗證器](station-actions-readonly-integrated-2026-12-21/verify.py) 核固定來源、三個動作、站務角色、無聲畫面順序、33 段舊音 bytes 與前後驗證結果；若目前主稿不同，會明示只驗封存歷史稿，不把舊結果冒稱現行。可用 `python3 -O` 執行，檢查不依賴 assert。
