# ic-card-top-up：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為可編輯未完成 schema 3 稿；題前／答後、原版本、回應譯文、畫面與動作保存在 `review-sidecar.json`，不可直接拿整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定同版受審資料 SHA `1df6298903acc57c7a2855542098483a7c00271ff4ddfb2531c696d9ff6d1fbb`；隔離來源候選 SHA `b97c71726636c15d76334fae80edb7ded5e0d733ffe5e010ba08858f6cbd2a6d`。本包有 6 題，逐題對照原收件及來源版本；便利商店以獨立校準整合 v2 和其題級受審交接對照，不混為其他 30 場收件。外層受審三語選項優先，歷史 ID 和新賦 ID 不混同，題目 ID 不變。題目 01–05 為無聲機台畫面，各題三版與 stable ID 位置保存在側車；04 舊畫面可能洩答，中性方案待用戶裁決，不推採用或刪去必需日文。

**以下為 12/18 回覆前歷史紀錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅為目標格式及新場初版，不代表可發布。未填 title、summary、wordIds 與無證據的問法 ID／role／speaker／speed／ambience／voice；無聲畫面題完整原資料及版位保留側車而不造可執行畫面。目標客群及權益沿既有隔離候選，仍須核定；畫面、回應與動作時序、素材權利、防洩答和 UI 實測未通過或未驗。

`audio-evidence.json` 固定 4 筆有聲音軌的來源、文字、可得聲線與 SHA；工作檔只核對 bytes 並複製，不播放、解碼或生成。未證聲線記 null，不以雜湊冒稱已聽審、授權或擴大免重聽；無聲題不製造音檔。

## 隔離純資料驗證

**以下為 12/18 回覆前歷史紀錄；現況見下方更新。** 在臨時目錄以 `ic-card-top-up.json` 和工作包音檔執行既有 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`，[完整日誌](validator.log)有 39 行問題，未通過；包括 title／summary／wordIds，以及部分未證問法欄、無聲畫面、角色或純動作回應等。逐項依日誌，不放寬 guard；因先行欄位缺失而未觸發的檢查不等於通過。母語、權利、盲測和正式 UI 均待核。

## 固定 SHA-256

- scene-working.json `455387672a2fd7bd98667e516021534231b3501f16ca5c66c517b05540f4379a`
- review-sidecar.json `622a1375c14a6c55129fc1f294589c5d0b4e49debd8adb6f407cd8ab32de0a79`
- audio-evidence.json `fe2c58e5e12a4ff8651e42b8ab25fa75b71993d60aa5c2ed1ec82d5ccc045328`
- validator.log `01984e856951440a87b050c8f35c40e5c6264533864d6f7b48ebec2d16434ad8`

## 同版清冊聲線補齊（待獨審）

本次依逐題同版收件、文字、選用音檔 SHA 與固定製音清冊，補入 3 筆清冊記載聲線；逐筆來源及限制見[批次來源紀錄](../voice-manifest-batch-2026-12-17/README.md)。補欄前本場工作稿 SHA `1d4f877a3f263800b9c537ca1a5d3acba5df4d972cd619e437b6f6519f763f23` 為歷史版，先前獨審不自動涵蓋本次更動。重新隔離驗證仍有 39 行問題；輸出與補欄前相同不代表已通過。這一場已知 2 筆複習問法與首問法清冊聲線相同；若角色映射為 clerk／staff，現行規則要求不同聲線，正式角色、後續處理及實際聲音仍待核；未列入日誌者不能稱為已檢出。既有音訊證據檔是補欄前快照，新增證據以批次紀錄為準。未改音檔或題目 ID，未播放／解碼。

### 原需求客群加標補齊（待獨立複核）

**以下為 12/18 回覆前歷史紀錄；現況見下方更新。** 依原需求第 164 行補入加標 `student, working-holiday`；主要客群及免費／永久會員權益未變。[逐場證據](../audience-entitlement-2026-12-17/evidence.json) SHA `ef390832f1540d19ef01846aeabd65d4b51dcdf07c3b0812f1d35587d65bafe5`；工作稿前版 SHA `455387672a2fd7bd98667e516021534231b3501f16ca5c66c517b05540f4379a`，現行 `797d2266a76fa31b83aefab0aec3e908af7c754fbf9d2becdbf140a9cf2ea007`。此前審核與驗證只適用各自固定的舊版本。現行[隔離驗證](validator-audience-2026-12-17.log) SHA `01984e856951440a87b050c8f35c40e5c6264533864d6f7b48ebec2d16434ad8`，exit 1，39 行；原本各內容、音畫、權利與 UI 限制仍在，未發布。

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/0b58a6be95f7c6403f2352f4dcda1a78db0dac11cc248730f1d4aae288fe1522.json)原 bytes SHA-256 `0b58a6be95f7c6403f2352f4dcda1a78db0dac11cc248730f1d4aae288fe1522`；來源 `docs/content/scenes-three-audiences/jp-realistic-17-reviews-received-2026-12-07/originals/tuji-jp-ic-topup-realistic-v1-review.json`。側車 6 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題摘要

使用者對[固定頁面](../calibration-titles-response-2026-12-18/README.md)回覆「沒有意見」，依頁面逐字填入適用語言；此回覆僅限該候選文案，不涵蓋題前顯示時序、防洩答、題目、素材、權利或 App。區役所與 IC 題前線索仍待驗。此前審查及驗證僅適用各自舊版本；修改前 SHA `797d2266a76fa31b83aefab0aec3e908af7c754fbf9d2becdbf140a9cf2ea007`，當時 SHA `316f0732b0d7bf4ccf12c65461ff8052f126db84e4203f192479f053d6755945`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `62895f05a71d37b16e10a3a1b7905713da54fdf1be55828ddfc9072899b17a6f`，exit 1。不可發布，待獨立複核。

IC topup-01（繁簡英）及 topup-06（繁簡）標題線索依[側車](review-sidecar.json)逐字對照正誤選項；建議答前不顯示該標題，保留機台必要文字，盲測與 App 時序待審。側車前版 SHA `622a1375c14a6c55129fc1f294589c5d0b4e49debd8adb6f407cd8ab32de0a79`，當時歷史 SHA `80b9f5aec54aae9f0c9093a5e5d0f85e46316d9fe4433cdad058e4079130d020`，待獨立複核。

2026-12-18 依日本詞庫既有「交通系ICカード」為 topup-01、topup-04 填入 `transit-ic-card`，僅指卡片，非機台或真實操作完成；僅答後候選，04 題前畫面與防洩答仍待驗。[證據](wordids-ic-evidence-2026-12-18.json) SHA `76ddd7ffd74cd9387c785067eb95625edae7cbb0c20a53152db7ef553002454f`；工作稿前 SHA `316f0732b0d7bf4ccf12c65461ff8052f126db84e4203f192479f053d6755945`、當時 SHA `0dd92f7d7265e236f16b5235651ba7f498a7e6f805170d1b4bc45d4784b1388e`（後續 p3 屬性更新見下文）。隔離 validator 前 exit 1、後 exit 1（[前](validator-wordids-ic-before-2026-12-18.log)、[後](validator-wordids-ic-after-2026-12-18.log)）；仍不可發布，待獨立審查。

2026-12-18 核定混音與快速來源後補 1 段 p3 屬性；[證據](fast-calibration-evidence.json) SHA `346315dd5c42748bb23ee9f11a7798b526589b7dcc5b90e63c428320b6d2d5cb`、場面 SHA `4780c61ad2cdde28343008c99550e898bead106a240ae64b4bdb6a27461830b3`；隔離 validator 前後 exit 1／1，仍不可發布。舊音與免重聽範圍保留，未播放或新增聽審。

版本綁定補核：詞條新版綁定 [wordids-ic-evidence-v2-2026-12-18.json](wordids-ic-evidence-v2-2026-12-18.json) SHA `d45f81682e033a9765ba62c449fdec2dd543470372e2130e37061607aa5718a6`；當時 scene SHA `4780c61ad2cdde28343008c99550e898bead106a240ae64b4bdb6a27461830b3`（後續 p3 引用見下文）。移除固定證據所列 1 筆 p3 speed/ambience 可逐 bytes 還原先前 scene SHA `0dd92f7d7265e236f16b5235651ba7f498a7e6f805170d1b4bc45d4784b1388e`；標題、用戶決議、詞條及其他欄位未變。p3 audio 欄仍未接，不代表播放或 App 可用。待獨立複核。

2026-12-18 補 1 段 p3 音檔引用，draft-p3 為新稿 ID 提案，role／speaker 未猜；[證據](cal-p3-audio-link-evidence.json) SHA `d869677e98986acb1a7f2f5c3a3c7c967605fc9cb5c13f783f3397970cc2dff2`，scene SHA `3c7994bef5add3c3a156c6473ac2db9519fb834ce0163b3b9e126915e4ebc82d`。詞條重新綁定 wordids-ic-evidence-v3-2026-12-18.json SHA `5e01b501892bdf5fa031cd4424e2ade5d20e5a37a40de3d10feadcfe258e2a68`。移除本輪 p3 id/audio 可逐 bytes 還原前版；[驗證前](validator-cal-p3-before.log) exit 1、[驗證後](validator-cal-p3-after.log) exit 1；仍不可發布，盲測／權利／進度與 App 待驗。

2026-12-18 依固定選用清冊逐題逐字／聲線／bytes 核對，補 2 段 p1/p2 提案 ID 與 audio，role/speaker 未猜；[證據](p12-audio-selection-evidence.json) SHA `702f28bb1d12b426612640e815b681914ed841bef6e267be807591ae08b46deb`，場面 SHA `b65e4991fdaf4f80382e8dedf159af9c379bb568a3a857eea5a08485b4b10d3d`。移除本輪 id/audio 可逐 bytes 還原前版；驗證前後 exit 1／1，仍不可發布。原音與用戶決議保留。

### 12/18 第 6 題回應音源候選

當時歷史工作稿 SHA `8057591727bb14b4c6f93c2673cd28fc366b29ac0f7f2d4e9d9211d6b1f2d985`：`topup-06` 原回應文字不變，依固定原生候選與原始 audio-v3 清冊逐字比對，補入 Orus 聲線及同 bytes 的 `ic-card-top-up.topup-06.response.mp3`；原音檔保留。[來源、SHA 與可逆綁定](response-link-evidence-2026-12-18.json)連結修改前工作稿 SHA `b65e4991fdaf4f80382e8dedf159af9c379bb568a3a857eea5a08485b4b10d3d` 和既有詞條證據；刪除新增的兩個 response 欄位即可還原修改前資料。舊側車及其 SHA 均屬歷史紀錄，不擴大既有審稿範圍。

隔離 validator 前後均 exit 1，42 行輸出一致；現存缺項仍待處理，不能解讀為驗證通過。此為待獨立複核候選；來源對應不代表已確認最終選音，聽感、母語、權利、回應時序及 App 均未驗。本次未播放或產生音訊。

原側車兩筆標題防洩答記錄直接固定舊工作稿 `316f0732…`；逐筆核對當前標題、摘要、選項與原記錄一致，且 topup-01／04 的既有 `transit-ic-card` 綁定不變。[新舊版關聯與反向還原核對](response-sidecar-rebind-2026-12-18.json)保留各階段證據與原側車；使用者「沒有意見」僅限固定候選文案，顯示時序、盲測、音訊、權利及 App 未獲此決議涵蓋。


## 2026-12-22 加值畫面答後示意

依逐題已採用的同版正選，01–04 原 `screen` 題分別加入三語 `response.action`；只呈現選擇的示意操作，不代表真實按下、投錢、取卡或成功。05 是餘額讀數而非動作，保持未補。各題仍缺三版機台畫面及位置映射，不能改視為聽力或聲稱場面完成；UI／讀屏／跳題／舊進度及音權待驗。

[來源與可逆證據](reviewed-action-answers-2026-12-22/evidence.json) SHA `38637300d39749bdf621a0620d6229bb49080719c9a5a30d4c65358eae670d26`；歷史 scene `8057591727bb14b4c6f93c2673cd28fc366b29ac0f7f2d4e9d9211d6b1f2d985`、現行候選 `9220c7f54bf357d2a5fa6f90fe1a66942ef87620db6fe2ddc86451d9c9ad6ea5`；歷史 sidecar `80b9f5aec54aae9f0c9093a5e5d0f85e46316d9fe4433cdad058e4079130d020`、現行 sidecar `d1f983e8f3ff5818c8dc8b8f9d6be6ca997cf7be5ee54636e06e8b9720d9a511`。原收件與音檔保留，未把舊審擴為新整場批准；schema4 為不可發布草稿，固定 validator 前後均未過。
