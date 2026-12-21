# au-beach-lifeguard：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成 schema 3 稿；題前／答後、原始版本、視覺三版、回應譯文、動作及時序保存在 `review-sidecar.json`，不能把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `f661f7f78a204dc72b4ded81f201bcaf388bd737c35a4f55f8ae02c90b9ac343`、原始收件／範圍 `見側車逐筆收件及來源 evidence`、隔離候選 SHA `不使用原生候選，見整合來源`；本包 6 題及候選來源與版本固定在側車。繁簡文字與穩定正選按可核來源保留；日文字幕採用不擴大到日文選項、介面或畫面。return-flags 繁簡安全補充完整留側車，答對、答錯、跳過後立即顯示，不得刪除或延後；使用者已選跳過題目下次練習再處理、不將場面標完成；跨題顯示待決，安全跳題流程尚未實作。v4 原收件題版與較新安全整合版不同，source_version 相同不構成同版採用；已採安全補充另依實際決定。救生員角色不能偷換。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅目標格式及初版，不代表可發布。客群、權益沿隔離來源待正式核定；title、summary、wordIds 不假填，沒有可靠正式問法 ID 或角色時留空而不偷換。無聲畫面完整版本保留側車，未放佔位畫面冒充可操作；原題 ID 不變。舊例與待決文字不得作發布定案，圖片、角色、內容安全、字幕及動作時序待核。

`audio-evidence.json` 固定 24 筆有聲音軌文字、來源及 SHA；工作檔僅核 bytes 並複製，不播放、解碼或生成。無聲題不造音檔；聲線若無充分證據保留未定，不以雜湊冒稱已聽審、授權或擴大免重聽。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 臨時目錄執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[完整日誌](validator.log)有 44 行問題、驗證未通過，涉及 title、summary、wordIds、問法正式 ID、角色、無聲畫面或無口語回應；逐項以日誌為準。前置欄位缺失可能使後續檢查未觸發，不能推為通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json `0cc2375867bea151d4baf7416a6eba1a3cf88b1be34fc8194cad29f2a894d4ed`
- review-sidecar.json `505d9583b8686bf415af052712d79fd95a0416df143b2072929c9e0a3f7d7f6b`
- audio-evidence.json `32201e0c5760d7085212ab3d6cf28d82d8b623db983ba33b1badd24f43ab157a`
- validator.log `930c89f06d0936174ee516a2942d338af79a8fe2b728aa95f3dc4c3af1821052`

### 原需求客群加標補齊（待獨立複核）

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 依原需求第 213 行補入加標 `student, working-holiday`；主要客群及免費／永久會員權益未變。[逐場證據](../audience-entitlement-2026-12-17/evidence.json) SHA `ef390832f1540d19ef01846aeabd65d4b51dcdf07c3b0812f1d35587d65bafe5`；工作稿前版 SHA `0cc2375867bea151d4baf7416a6eba1a3cf88b1be34fc8194cad29f2a894d4ed`，現行 `47173c44373b4d17c5914039f2c823bac3ca3ca863cc88d0405b08518fb56cd7`。此前審核與驗證只適用各自固定的舊版本。現行[隔離驗證](validator-audience-2026-12-17.log) SHA `930c89f06d0936174ee516a2942d338af79a8fe2b728aa95f3dc4c3af1821052`，exit 1，44 行；原本各內容、音畫、權利與 UI 限制仍在，未發布。

### 既有海灘安全版本原始收件（待獨立複核）

[使用者附件原件](beach-safety-accepted-original.json)以原 bytes 保存，SHA-256 `a178ea7c67af8eced9ba5aec2898b90392c4743038e795bcb2b339854713d4ad`。六題繁簡各一筆，共 12 筆「可採用」且意見空白；各筆題 ID、來源／題版與側車已固定的安全整合版本相符。此收件限該畫面版本及語言，不代表整場、音訊、安全專業、權利或 App 採用。`return-flags` 該版繁簡含側車記載的離岸流安全補充；答對、答錯、跳過後立即顯示為另有記錄的既定要求，不由此匯出推定跳過進度或跨題行為；使用者後續已選跳過題目下次練習再處理、不將場面標完成，安全跳題流程未實作，跨題時序仍待決。未更改題稿或音訊。

### 角色文案原始收件（待獨立複核）

[共用原件及四項版本對照](../role-copy-original-2026-12-17/README.md)保留附件與候選 bytes；僅限所列角色或開場文案，不擴及 speaker schema、其他題、音訊、權利或 App。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `47173c44373b4d17c5914039f2c823bac3ca3ca863cc88d0405b08518fb56cd7`，當時版本 SHA `3ff04213e081aed7fc6f653283b7d6624be7cef1ef3dfa6d6b40c16dd4757eb5`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `e2a91ccace0cbbdf51179b7606313cd25b8e2cdb8881d251f34537dafe660f56`，exit 1。不可發布，仍須獨立複核。


## 2026-12-18 p1/p2 聲線來源補齊

p1/p2 補入後當時 scene-working SHA `ea60857a5b763b889a9ad6b3bf1dbdb4fb400db5e9292456032c8c2fa1fea077`；[來源證據](voice-links-evidence-2026-12-18.json) 固定清冊及逐筆 SHA。逐題反向移除 12 筆新增問法 ID、voice 和音檔引用後，與上列當時版本完全一致，音檔引用逐筆核對 bytes；所有其他題文、選項、決議與原安全資料不變。新增 ID 僅工作稿提案，不證歷史 ID 或進度相容；來源聲線不代表聽審或權利完成。

原 review-sidecar SHA `505d9583b8686bf415af052712d79fd95a0416df143b2072929c9e0a3f7d7f6b` 及原安全收件 SHA `a178ea7c67af8eced9ba5aec2898b90392c4743038e795bcb2b339854713d4ad` 均保留；其記錄各自的原始內容及題版，並無此 scene-working SHA 的直接 pin，不改寫或重綁原收件。側車仍要求 return-flags 繁簡安全補充答對、答錯、跳過後立即顯示；此為交接要求，實際 App 顯示與時間仍未驗，使用者後續已選跳過題目下次練習再處理、不將場面標完成；安全跳題流程尚未實作，跨題時序待決。待獨立複核。


## 2026-12-18 p3 快速混音引用

當時工作稿 SHA `9f7b7e05f6e300582443db8c76672ed8ab28c1ec0fcd56477144e61c98749b31`；六題 p3 依固定製音清冊核對文字、乾聲、加速來源、環境音床、混音與工作音檔 SHA，補入工作稿提案 ID、聲線、fast 與 ambience。詳見 [p3 混音證據](p3-mix-link-evidence-2026-12-18.json)；原音、原題與安全側車保留。未播放、解碼或生成聲音，主觀聽審、角色映射、權利、實際 App 播放及安全提示時序仍未驗；前後格式驗證未通過，待獨立複核。


## 2026-12-18 問法角色來源

前版 SHA `9f7b7e05f6e300582443db8c76672ed8ab28c1ec0fcd56477144e61c98749b31` 為歷史，當時工作稿 `f5a625c2101c01060c35e652a9d24ddd8a8c8a7d957e0e5332f8ee227a7480b2`。依固定未發布 candidate，逐題對照問句、聲線及音檔 SHA 後，補入 18 個問法的 first/review role 及來源記載的速度、環境音欄位；[證據](beach-role-source-evidence-2026-12-18.json) 與 [前版重綁](beach-role-prior-rebinding-2026-12-18.json)。來源 speaker 為 lifeguard，現行正式映射尚未證實，未填 speaker；不把 source 候選推為用戶新採用或 App 可用。安全補充在答對、答錯、跳過後立即顯示仍為既有要求，實際 UI 未驗。


## 2026-12-18 回應音訊候選引用

前場面 SHA `f5a625c2101c01060c35e652a9d24ddd8a8c8a7d957e0e5332f8ee227a7480b2` 為歷史，當時工作稿 SHA `408d78037ab7620fd4484ee68db5692ff818c56f86efa81da6b0478ab875d3de`。六題回應逐筆對應未發布 native candidate、v1/v2 清冊的文字、聲線及實際音檔 SHA；[來源](response-link-evidence-2026-12-18.json)、[前版重綁](response-link-prior-rebinding-2026-12-18.json)。原問法、題文、答案、舊收件與安全補充未變；不推定新增聽審、用戶採用、權利或 App。答對、答錯、跳過後立即顯示安全補充仍是既有要求，實際時序未驗；role speaker、格式與獨立複核待完成。

## 2026-12-21 救生員角色與安全補充合入工作稿

現行 [scene-working.json](scene-working.json) SHA `d41af2b266d6ff0768d1df06533c06a0b200f8941571179f38e0d54ebb7349ac`；`408d78037ab7620fd4484ee68db5692ff818c56f86efa81da6b0478ab875d3de` 與本頁較早 pin 均為歷史，舊稿保存在 [scene-before.json](reviewed-speaker-integrated-2026-12-21/scene-before.json)。18 句角色依已複核逐句來源標為 `lifeguard`；return-flags 的 `safetyAfterAttempt` 繁簡逐字取同題同版受審資料和用戶兩筆收件，不增加新文案或將決定外推。

[可逆證據](reviewed-speaker-integrated-2026-12-21/evidence.json) SHA `bd56905ce3a5cf23e51d2774810f94ea96b4ffcdf7955056349a51fb22a64423`；現行側車 SHA `d72ab73057520c976e4c8720b607df81b183cc6a96ec3e6936932b92801ccaff`，48 個既有音檔 bytes 均保留。原收件與歷史來源不變，並保留 [安全來源資料原件](reviewed-speaker-integrated-2026-12-21/beach-safety-source-data.json)。此稿為 schema 4 工作稿，不表示 App shelf、正式 index、畫面、素材權利或發布已通過。

[實際場面無音模型測試](reviewed-speaker-integrated-2026-12-21/safety-model-test.swift) SHA `8e9387fc1d1e3fda0dfc952a320d367ee6665b42652a76a3215397be903aae1e`，以固定 iOS `d3ec6e33edb1d13c317162ac1ee7f67da9264fd6` 的真 decoder／session／store 測試：原 JSON 因六題缺 wordIds 不能解碼，僅在測試記憶體補空陣列後，安全文字答前隱藏、答錯及答對立即可讀、離題後清除；亦測先答錯重試及首次答對。測試未載入 App 或音訊，沒有驗真 UI、無障礙或跳過。上列 iOS commit 的 session 檔 SHA 為 `adac9436331f74856ddca90ccc4cd00964c98fcddfb9b172452b09088ab0d5f8`；[執行腳本](reviewed-speaker-integrated-2026-12-21/run-safety-model-test.sh) SHA `e7223369aba7ba7ae7cf1b86877a5dea7f1362305c62360abd946db5f41eb878`。

固定內容驗證器在臨時目錄使用全部 48 個原音、未提供詞表，[前](reviewed-speaker-integrated-2026-12-21/validator-before.log)／[後](reviewed-speaker-integrated-2026-12-21/validator-after.log)均 exit 1，分別 24／6 條問題；後版六題均缺 wordIds。使用者已決定跳過題目下次練習再處理且不標場面完成；安全補充也須於跳過後立即顯示，現有安全保存／跳題流程尚未完成，**不得發布或聲稱跳過時序已通過**。跨題時序、權利與實際設備仍待驗。

側車原 `required_safety_timing` 中「skip 進度待決」保留為較早歷史文字；本次新增欄位另固定[後續使用者 A 決定](../skip-progress-review-2026-12-20/README.md) SHA `305088c37ff7924246f999dd7e92e2d9a255e2e53acdecb235fa227f2b1803e6`：略過題目下次再練、不將場面標完成。此決定不等於跳題安全保存或跳過後安全提示已實作，跨題時序仍待決。[整合驗證器](reviewed-speaker-integrated-2026-12-21/verify.py) 核對兩筆安全收件、原字、後續決定、原音及前後 validator；如主稿已改，只明示驗封存歷史版。`python3 -O` 亦執行完整檢查。
