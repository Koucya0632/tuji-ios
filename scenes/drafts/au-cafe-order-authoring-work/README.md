# au-cafe-order：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成 schema 4 稿；題前／答後、原始版本、視覺三版、回應譯文、動作及時序保存在 `review-sidecar.json`，不能把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `見側車固定來源`、原始收件／範圍 `0c63fc9e985bcc1bcd08912388d9318693a85341c2bcf11780ed72379025705d`、隔離候選 SHA `c5a4c410609226e1cf8b2ee8980548bcae421ec82b30c28ec880020b656a3195`；本包 6 題及候選來源與版本固定在側車。繁簡文字與穩定正選按可核來源保留；日文字幕採用不擴大到日文選項、介面或畫面。虛構週末 10% 附加費告示必須預先顯示；不得把接受等同付款。milk 等差異待審。order 題 v5 manifest 的來源版本與原收件不同，保留兩者並待獨審核定，不推跨版採用；其餘五題來源版本相符。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅目標格式及初版，不代表可發布。客群、權益沿隔離來源待正式核定；title、summary、wordIds 不假填，沒有可靠正式問法 ID 或角色時留空而不偷換。無聲畫面完整版本保留側車，未放佔位畫面冒充可操作；原題 ID 不變。舊例與待決文字不得作發布定案，圖片、角色、內容安全、字幕及動作時序待核。

`audio-evidence.json` 固定 24 筆有聲音軌文字、來源及 SHA；工作檔僅核 bytes 並複製，不播放、解碼或生成。無聲題不造音檔；聲線若無充分證據保留未定，不以雜湊冒稱已聽審、授權或擴大免重聽。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 臨時目錄執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[完整日誌](validator.log)有 38 行問題、驗證未通過，涉及 title、summary、wordIds、問法正式 ID、角色、無聲畫面或無口語回應；逐項以日誌為準。前置欄位缺失可能使後續檢查未觸發，不能推為通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json `160deefb1c55c8d55fc531ea7eba50c7250b11c18a561db88896acf8b2ccc15e`
- review-sidecar.json `239d2055c07426be3414441c3911e00cdef5ad400dbb2cd8817d229dddb830a2`
- audio-evidence.json `58e0ca300a3f6b6cdae45658c4edd58eea738bf0fc3e96d63e75cccb35a6f2c7`
- validator.log `ff8e92cbf98d9435b00b0ac35867f9836d93b66efbc48e11b3e3881f3fccb710`

### 咖啡雙場共用內容依賴（待獨立複核）

側車補入原需求所定的共用菜單、杯量與背景，以及特定 small／large 候選的答後時序和題級收件範圍。原題、音軌及實際素材未改；候選不代表圖像、權利或 UI 已採用／接線。側車前版 SHA `239d2055c07426be3414441c3911e00cdef5ad400dbb2cd8817d229dddb830a2`，現行 `ddb26a30c0af331de34f569a860f96144b149651a37a5c8c23a9f617176c4690`；既往審查僅適用各自固定的舊版。場面工作稿未變，先前驗證結果不因此變成通過。

### 咖啡雙場原始題級收件（待獨立複核）

[兩場合用的 v5 原始匯出](../au-cafe-order-authoring-work/cafe-v5-accepted-original.json)保留原 bytes，SHA-256 `0c63fc9e985bcc1bcd08912388d9318693a85341c2bcf11780ed72379025705d`；依既有 12/07 收件記錄，12 筆題級可採用、意見空白；本次僅與本機保存 originals 逐 bytes 比對，最初 Downloads 資料夾目前不可得，不能單靠本輪證明最初下載或非測試。[逐題版本對照](../au-cafe-order-authoring-work/cafe-v5-receipt-version-map.json) SHA `a1c2f86f809e121fc53acbd6871890d8d30c946419a22fb39155cb12abde5652`。吧台工作證據使用校準整合來源，不能把 v5 來源版本視為相同；點餐 order 的音軌綁定來源與 v5 題級來源不同，其餘逐題依對照，不推定不同版本獲採用。收件只限各自題目和版本，不延伸聲音、圖片、權利或 App。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `160deefb1c55c8d55fc531ea7eba50c7250b11c18a561db88896acf8b2ccc15e`，當時 SHA `f4b933f69715f80dcd2b9c1f25fe33e2a9f447615ff39deafb6acd81d2c5b924`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `631e604680e92a32c2c42e4502e0b39d315c729a9090b4394ffb6ee353b49d18`，exit 1。不可發布，仍須獨立複核。

2026-12-18 補充逐語標題／摘要線索：見[側車](review-sidecar.json)；僅記唯一正選主題的靜態建議，盲測與實際時序待驗。前側車 SHA `ddb26a30c0af331de34f569a860f96144b149651a37a5c8c23a9f617176c4690`、本版 SHA `0277475aba79f1e92b81c2362f9feae8ad7d8c9e1e81a953ba41c418bab81eca`；待獨立審查。既有必要安全與加價顯示不變。


## 2026-12-18 側車與新版工作稿綁定

[新版綁定記錄](sidecar-scene-rebinding-2026-12-18.json) 保存原側車與新舊工作稿 SHA；逐題比較僅新增指定 p1/p2 ID 與同 bytes 音檔引用，題文、選項及既有用戶決定均未改。原側車保留原 pin 供追溯，本綁定不代表 App、音訊播放、權利或顯示時序通過，尚待獨立複核。


### p3 混音引用後的側車版本

先前 `sidecar-scene-rebinding-2026-12-18.json` 綁定的工作稿 SHA 為 p3 引用前版本；原側車及使用者收件均保留。[p3 後版本綁定](sidecar-scene-rebinding-p3-2026-12-18.json) 逐題反向移除本次 p3 ID/audio 後與前版完全一致，並逐檔核對混音 SHA。題文、選項、既有用戶決定未變；這不擴大任何採用範圍，App、播放、權利及時序仍未驗，待獨立複核。

## 2026-12-21 surcharge 題的題前告示

[當時工作稿](scene-working.json) SHA `4935d5964a81fae169ad7bb03aff98cde6b151cc5085b4018c46d45b6e663a0e`（現為歷史版本）；修改前 `22abf6fc5c539d1809af46ce9cbdc2488f031e791c41144f194b77491ea80509` 逐 bytes 留存。surcharge-pending 使用同題既有中性題前，加上側車固定英文告示全文「Weekend surcharge: 10% / Applies regardless of payment method」及同題既有繁簡說明首句，組成 schema4 `beforeQuestion`；題目問的是是否接受附加費，告示本身不提供正選。題目、選項、回應及 42 段既有音檔不變。

[來源與逐筆證據](reviewed-surcharge-notice-before-2026-12-21/evidence.json) SHA `199f7e60d50b05ec90804cc304db016f2064139578433922938af67c2a429a32`；同題收件與來源版本一致，原告示 SVG SHA `759622cf79e1d7ffb4658b4771ed748fb95ba60bb499ba06f3f307a120fd44` 經唯讀核對，未以該圖片當 App 資產。[驗證](reviewed-surcharge-notice-before-2026-12-21/verify.py) 核對收件、文字組合、反向還原及 42 段音檔 bytes；固定 validator 前後均 exit 1、各 18 行。

該版僅處理 surcharge-pending；當時獨立 order 題及其音訊版本仍待另核，後續見下節。原題接受不代表此新組合、顯示時序、圖片權利或 UI 已獲驗；舊 p3 原始來源鏈限制保留。schema4 shelf 仍關閉，不可發布，待獨立複核。

## 2026-12-21 獨立點餐題的題前告示

[現行工作稿](scene-working.json) SHA `2864ac53e3b2ee6635bae35baf95271a2198698f7092624567b5165af54be56b`；前版 `4935d5964a81fae169ad7bb03aff98cde6b151cc5085b4018c46d45b6e663a0e` 留存為歷史。order 題保留同版已受審中性前提，將上一題同一英文完整告示及既有繁簡說明逐字帶入 `beforeQuestion`，讓獨立進題亦可看到告示；沒有改問句、選項或音檔。原告示及翻譯的使用不表示使用者已審此新 UI 組合。

[逐題證據](reviewed-order-notice-before-2026-12-21/evidence.json) SHA `49de3d58cd0e0f71ef540b1baa8fcadb2b95c26070e1a35de137f1babbcd6771`；[驗證](reviewed-order-notice-before-2026-12-21/verify.py) 核同版題前／收件、與來源版本不同的音訊綁定、告示組合、反向還原及 42 段音檔 bytes。固定 validator 前後均 exit 1、各 18 行；前一項 verifier 在主稿更新後只驗固定歷史版。原題級收件不外推新版音訊接受；實際跨題與 UI 告示顯示、圖像及權利仍待核。schema4 shelf 關閉，不可發布；待獨立複核。
