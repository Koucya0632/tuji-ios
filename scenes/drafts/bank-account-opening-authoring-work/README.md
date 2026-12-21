# bank-account-opening：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 是未完成的可編輯 schema 3 工作稿；答前／答後、回應譯文、動作、視覺及完整已審資料保存在 `review-sidecar.json`，不得把全部側車當作題前內容。題級採用不推逐語聽審、正式 UI 或素材權利。

受審資料 SHA `68d5f57e8c83114915d3dc05ef7adc7b419ad09e320145d6a1d802a5778ef0b0`，12/07 原始收件 SHA `7a630ebc6ccd0a54bd7624fbfd1422c7fd338280c1cf7c5f249825d73781305a`，隔離 staging SHA `db297d04cca13f7288d70e700efb5d6445e6067054c8a17b390eaf13e3e688dd`；本包逐題核對題 ID、來源與題版，6 題對上。逐題選項優先受審外層；銀行、診所及課堂的歷史正選採 `jp-student-correct-id-evidence-2026-12-17.json` 的有限來源對照，診所三題例外依新賦提案。銀行介面日文早期候選的採用狀態屬歷史，後續採用與隔離版本見下方；印章／簽名及寄卡僅限所核銀行與個案，不能推定開戶成功。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 目標格式 `schemaVersion: 3`、新場面初始 `revision: 1` 不表示可發布；目的地、客群、權益沿既有隔離 staging，待正式來源與權益核定。title、summary 尚未填；六題中三題已有四筆 wordIds 工作候選，另三題未填；無足夠證據的問法 ID／role／speaker／speed／ambience／voice 不猜，已知文字、選項、正選及答後解說保留。某些無口語回應題保留空回應，不虛構回應；原題 ID 不變。題前不得展示答案及答後個案，角色、動作、畫面、制度與實際 UI 時序仍須核定。

`audio-evidence.json` 固定 23 筆同版音軌的文字、來源路徑、可得候選聲線與 SHA，複製的工作包音檔以 bytes 核對，無播放、解碼或合成。未證聲線即 null，不以雜湊冒稱已聽審、已授權或擴大免重聽。歷史內部資料、候選與使用者採用範圍不得混用。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 臨時目錄以 `bank-account-opening.json` 和工作包音檔執行既有 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`。補錄詞條前的[歷史日誌](validator.log)為 63 行；以目前工作稿重跑的[日誌](validator-wordids-2026-12-17.log)為 60 行、exit 1，仍未通過。結果涵蓋 title／summary／剩餘 wordIds、部分問法 ID、角色／說話者／速度／音床／聲線與純動作回應等；逐項以日誌為準。不填假值、不改 guard；未驗 UI、音訊聽審／格式、素材權利、母語及盲測。

## 固定 SHA-256

- scene-working.json 先前版本 `9c24e617adea1a9e22588e18f30fdecd51eae9c19788471b21f7f28c974409a9`；補錄詞條前歷史版 `62fb919cb5b5613f6c854993773cd6e0df7fdab7ad021824c50194b6b1f3b4e6`
- review-sidecar.json `18338ee843e5cb428dabf8c9069617e5de0ca5eb64318e7aaf84f3a2a7d65179`
- audio-evidence.json `6633d1abf298dfd57dd6b6cd98a40f71f379fa77348d5803b938bfa2d3e7469b`
- validator.log（歷史）`951a4f38e8c79c99494848bca2a36e6d32a73ecf4fc139bc28c494def6c3056c`
- validator-wordids-2026-12-17.log（詞條補錄時歷史版）`dd04ace8f320bf1b647c53004779ff5726ac691dd25a6a3921ba66a383fe065a`

## 六筆聲線來源補齊（待獨立審查）

銀行 service 與 seal-signature-guidance 各三個問法，以同版使用者收件、題 ID、逐字、選定音檔 SHA 與固定製音清冊 job 對照，將清冊所記 Aoede 聲線寫入工作稿；逐筆指標、來源 SHA 與範圍見 [voice-provenance-six-2026-12-17.json](voice-provenance-six-2026-12-17.json)，SHA `5883dbbe0b50b55114fc1bc930f5b242ec6e2537a1d637c394903f5e8c0afc54`。這只表示來源清冊所記，不證明實際 TTS 帳戶、正式問法 ID、權利或聽審；未改題文、音檔或其他欄位。前次跨批複核的工作稿 SHA `c31335923b3d55baeff2d4b89e538081c63433b566cd59de95500286cc78c9c3` 是補欄前歷史版本，不能視為已核本次變更。當時重新執行隔離驗證仍有 63 行問題，輸出與當時原版相同；缺 ID 等欄位可能阻止聲線檢查繼續，並不代表已通過。未播放或解碼音訊。

兩題的 p1、p2、p3 在清冊中均記為 Aoede：`bank-account-opening.service.p2`、`bank-account-opening.service.p3`、`bank-account-opening.seal-signature-guidance.p2`、`bank-account-opening.seal-signature-guidance.p3` 四段複習問法與各自首問法聲線相同，不符合現行 clerk／staff 複習問法須異聲線的規則；正式角色映射與替代方案仍待處理。由於問法 ID 等前置欄位尚缺，這次 validator 日誌**未檢出此四項**，上述是依固定來源另外確認的已知缺口，不代表驗證已通過。維持原音，未生成新聲音。

### 圖鑑詞條工作稿補錄（待獨立複核）

本工作包在 documents、seal-signature-guidance、card-delivery 三題補入四個有固定日本方向公開詞頭及同題問法依據的 `wordIds` 草稿；[逐筆證據](wordids-evidence-2026-12-17.json) SHA-256 `8fded1d0bf58cbce133c3d732a603acce2193c6f4c5e9d2554ae8b9d61d9bf5f`。`scene-working.json` 本次前 SHA-256 `62fb919cb5b5613f6c854993773cd6e0df7fdab7ad021824c50194b6b1f3b4e6`，本次後 `9c24e617adea1a9e22588e18f30fdecd51eae9c19788471b21f7f28c974409a9`；先前審查與驗證僅適用此前固定版本；詞條補錄版本當時另行執行隔離驗證，仍未通過；最新驗證見下方聲線補錄。

此為內容部工作候選，不是使用者對詞條綁定的採用。詞義與問句相符不等於答前可見：候選須限答後，而現工作包尚不能表達該顯示時序，防洩答、實際 UI、圖片、權利與母語均待驗。其餘三題未湊詞，原因見證據；本包仍不可發布。

### 既有清冊聲線補錄（待獨立複核）

此前缺口以同題逐字、同版題級收件、選用音檔 bytes SHA 與製音清冊核對後，補入 6 筆清冊所記聲線；[逐筆證據](../voice-unmatched-16-2026-12-17/evidence.json) SHA `d203c7f8deb6b0da66a857e4fdaa2d7db5d8856fbc803bc9ead7826d1698a58e`。修改前場面 SHA `9c24e617adea1a9e22588e18f30fdecd51eae9c19788471b21f7f28c974409a9`，前版 `bed0b2b8a3ca5bfe96b41aaabe9c45e6945b18e15ebe048bd77e6d9b1e8aa0d9`。先前各驗證與審查為各自固定的歷史版本；現行[隔離日誌](validator-voice-unmatched-2026-12-17.log) SHA `dd04ace8f320bf1b647c53004779ff5726ac691dd25a6a3921ba66a383fe065a`，exit 1、60 行，仍未通過。

相同首問／複習聲線的已知紀錄逐筆列於證據（本場 12 筆，須依正式角色判定規則適用）；日誌未列不代表已通過。來源清冊候選狀態、音訊聽審及權利未因此變更。海灘及其他待決不受此更動；不可發布。

### 原需求客群加標補齊（待獨立複核）

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 依原需求第 134 行補入加標 `working-holiday`；主要客群及免費／永久會員權益未變。[逐場證據](../audience-entitlement-2026-12-17/evidence.json) SHA `ef390832f1540d19ef01846aeabd65d4b51dcdf07c3b0812f1d35587d65bafe5`；工作稿前版 SHA `bed0b2b8a3ca5bfe96b41aaabe9c45e6945b18e15ebe048bd77e6d9b1e8aa0d9`，現行 `0d5350bf5808d94fd3e22d53f11b45843b9a95da0413b70fb89c84833c8300b7`。此前審核與驗證只適用各自固定的舊版本。現行[隔離驗證](validator-audience-2026-12-17.log) SHA `dd04ace8f320bf1b647c53004779ff5726ac691dd25a6a3921ba66a383fe065a`，exit 1，60 行；原本各內容、音畫、權利與 UI 限制仍在，未發布。

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/7a630ebc6ccd0a54bd7624fbfd1422c7fd338280c1cf7c5f249825d73781305a.json)原 bytes SHA-256 `7a630ebc6ccd0a54bd7624fbfd1422c7fd338280c1cf7c5f249825d73781305a`；來源 `docs/content/scenes-three-audiences/jp-realistic-17-reviews-received-2026-12-07/originals/tuji-jp-bank-realistic-v3-review.json`。側車 6 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `0d5350bf5808d94fd3e22d53f11b45843b9a95da0413b70fb89c84833c8300b7`，當時 SHA `9decdc4ab094567439bcc178351451348cd6d709d886cc5155e6c72061f4006b`（後續版本見下）；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `2649f9a3ea5a985a269170f7f5fd011536ff48af64f0e8ac5a3f22145d940c6b`，exit 1。不可發布，仍須獨立複核。

2026-12-18 使用者於對話確認銀行日文介面六項通過；逐題候選原文已放[側車](review-sidecar.json)，保留[來源原件](accepted-ja-interface-source-2026-12-18.json) SHA `6face8a50a7a83e1bfd2bd2d059772df63e0615e7d87b28312f6609a725095f8`。側車前 SHA `18338ee843e5cb428dabf8c9069617e5de0ca5eb64318e7aaf84f3a2a7d65179`，現行 SHA `a0fca76a865d063e49e55cc32aa41e56c9a2df600ecfd289695c56a7be231979`。schema3 不支援將該六題日文介面及題前／答後完整分離，本次不偷塞欄位或聲稱 App 接入；舊題與音訊未改，時序、母語／專業與權利保留原有範圍。待獨立複核。

2026-12-18 已接受兩段 p2 於隔離版依逐字、voice、收件與音檔 SHA 補 draft-p2 ID/audio；[證據](accepted-p2-isolated-2026-12-18/p2-link-evidence.json) SHA `68e938141b7eb6111f376005104852f71b2447cd6a4d98757fece9f20700ce82`，scene SHA `850744b72ba7bf3eee4c951f924a5b200e694c1edfe5e75c252cf4ccdf3870e9`。role/speaker 未猜，原音保留；validator 前後 exit 1／1，仍不可發布。

2026-12-18 bank-account-opening-authoring-work：依固定製音清冊、逐題稿與選用音檔字詞、聲線、bytes SHA 補 6 個 id/audio，role/speaker 未猜；證據 `scenes/drafts/bank-account-opening-authoring-work/student-audio-link-evidence.json` SHA `d266ecf51cb2b3495278866d78bb9cd8834605208f8fcaa5960b133c1661c670`；工作稿 SHA `713aa5a41ab2d1649309ea6a4f32019f5b323778aecbe7f7f184f99b4e4ca65c`，前後 validator exit 1/1，待獨審不可發布。

2026-12-18 accepted-p2-isolated-2026-12-18：依固定製音清冊、逐題稿與選用音檔字詞、聲線、bytes SHA 補 4 個 id/audio，role/speaker 未猜；證據 `scenes/drafts/bank-account-opening-authoring-work/accepted-p2-isolated-2026-12-18/student-audio-link-evidence.json` SHA `78819050111b7376c0eafe7f36a8fc5c64e90b043369179afc73d8d1e292413f`；工作稿 SHA `af7ea463cddf48521ce0e926d40cde5b15156aac39d0cf3a4be58aa0a8477bd4`，前後 validator exit 1/1，待獨審不可發布。

2026-12-18 主稿與已接受 p2 副本重新綁定：[可逆證據](scene-p2-rebind-evidence-2026-12-18.json) SHA `c4f5e3754d1dde5dbd5dbb1d74af94aed7a213f832dec5bc4533c603b58b0f0a`；除兩題 p2 聲線及音檔 bytes 外，其餘場面欄位一致。各自本輪 id/audio 逆向還原至固定前版；既有詞條與用戶決議保留。僅限已審 p2 範圍，p3／母語／權利／App 仍待驗。

2026-12-18 bank-account-opening-authoring-work 依 media-v1 同題逐字、voice、加速、乾音／音床／混音 bytes 補 4 筆 p3 speed/ambience；證據 `scenes/drafts/bank-account-opening-authoring-work/student-fast-evidence.json` SHA `b12ebc3559d7339d0b92b4ea99a94cc09c21a485bbd2c03653cfd507ef1585ec`、scene SHA `a455c689592437ac8e1c3d204008a8b12173cb4b7351d4d61d9a8d83a0da00f2`；前後 validator exit 1/1。未證聽審／權利或 App，仍不可發布。

2026-12-18 accepted-p2-isolated-2026-12-18 依 media-v1 同題逐字、voice、加速、乾音／音床／混音 bytes 補 4 筆 p3 speed/ambience；證據 `scenes/drafts/bank-account-opening-authoring-work/accepted-p2-isolated-2026-12-18/student-fast-evidence.json` SHA `fe0c9f826839f3ec152f6a5cfb90b68be60daaac7710845da60fd78798b3a1b2`、scene SHA `3c315a6e30a3d267cee94f2ac3d774a16370c7bb029070cf0a1a2720812d6d27`；前後 validator exit 1/1。未證聽審／權利或 App，仍不可發布。

2026-12-18 p3 屬性後版本綁定：
- bank-account-opening-authoring-work：scene `a455c689592437ac8e1c3d204008a8b12173cb4b7351d4d61d9a8d83a0da00f2`；[可逆綁定](student-fast-rebind-evidence.json) SHA `2a104d57059ecbe22bcecb11d7b4522ebe6313f4cf0fdc6f3c19088570b2dd55`。
- accepted-p2-isolated-2026-12-18：scene `3c315a6e30a3d267cee94f2ac3d774a16370c7bb029070cf0a1a2720812d6d27`；[可逆綁定](accepted-p2-isolated-2026-12-18/student-fast-rebind-evidence.json) SHA `544bdc9785562d00885e25b16b540a6d3fd56979b05ce778c6fd8f0fee138a77`。
歷史證據保留原版；獨立 p2 決定不外推其他音訊。母語、權利、盲測及 App 未驗。


## 2026-12-18 原始 p3 混音引用

前版工作稿 SHA `a455c689592437ac8e1c3d204008a8b12173cb4b7351d4d61d9a8d83a0da00f2` 與包含後來撤回之寄卡 p3 的 `b93be1690891f644c3276a47fcf92cdddd47e02a3bd75a21d5060e6ccbeedbde` 均為歷史版本。[來源證據](p3-source-link-evidence-2026-12-18.json) 與[前版重綁](p3-source-prior-rebinding-2026-12-18.json) 核對文字與清冊及實際音檔；新增 ID 為工作稿提案，不證歷史進度相容。原收件/原音保留，未播放、解碼或生成，聽審、權利及 App 驗證仍待完成。


## 2026-12-18 documents p3 與旁支同步

現行主工作稿 SHA `947d1702d94f29578afaf446ac39621120c515751b54da26887d645c3eb6aa47`；獨立審查指出 card-delivery p3 直接混製鏈不足，其 ID/audio/speed/ambience 已撤回，不採用此引用，原音與歷史證據保留。documents p3 經固定清冊佐證，主稿及接受 p2 的隔離旁支均已接入；旁支兩段 Kore 聲音保留，反向移除 documents 新欄後與旁支前版完全相同。[同步證據](documents-p3-branch-rebinding-2026-12-18.json)；前後驗證仍待檢視，來源權利、聽審與 App 未驗。

2026-12-18 bank-account-opening-authoring-work 根據同題修音清冊逐字／voice／選用 bytes 補 2 段 id/audio，提案 ID 不當歷史 ID，role/speaker 未猜。證據 `scenes/drafts/bank-account-opening-authoring-work/pronunciation-audio-link-evidence.json` SHA `980682edfb69c3ea2008609fc14c6c27f04f78f3232dde2f8c9ea48b7ea8e832`，當時 scene SHA `e87dcb6578cc894bdf357d5ad2e8e0f0f8b5f00414107bd344487d4016d3c2e6`（後續 card p3 綁定見文末）；前後 validator exit 1/1，仍不可發布。

2026-12-18 accepted-p2-isolated-2026-12-18 根據同題修音清冊逐字／voice／選用 bytes 補 2 段 id/audio，提案 ID 不當歷史 ID，role/speaker 未猜。證據 `scenes/drafts/bank-account-opening-authoring-work/accepted-p2-isolated-2026-12-18/pronunciation-audio-link-evidence.json` SHA `09492add2f6695ff4a960a7d61bf0044c4d854f67c8b13de693e6444e64dbdaa`，當時 scene SHA `6ed3a96dab787c09dec94f0d00a29ae27068cd485feafc0869251407978f82d7`（後續 card p3 綁定見文末）；前後 validator exit 1/1，仍不可發布。


## 2026-12-18 寄卡 p3 清冊復查

經獨立查核清冊同題 dry→mix 直接指向，寄卡 p3 作未審候選重新接入主稿和已接受 p2 旁支；此步之前的撤回與原始證據保留歷史。主稿目前 SHA `14bdc39b023bc454412ab49dfb14cbde80235d24c83b2fd3a6a99713b7ecf07c`，旁支 SHA `3593efe9d5183267593ef4e80a763d8c6fb2e8aa34a95a6ec6fc78669e4da9e2`；[來源及限制](card-delivery-p3-relink-evidence-2026-12-18.json)、[前版證據重綁](card-delivery-p3-prior-rebinding-2026-12-18.json)。清冊記 reviewer approval pending，最終混音免重聽是否適用本候選未知；無獨立 fast/bed 檔雜湊，聲音聽感、權利及 App 均未驗，未擴展任何既有採用。

2026-12-18 最終版綁定：[可逆證據](final-student-audio-rebind-2026-12-18.json) SHA `3d27becfd94a7b7b465219f5ed6e1aa2ea8d17cc2171e655435b9b37d9a96669`；主 scene `14bdc39b023bc454412ab49dfb14cbde80235d24c83b2fd3a6a99713b7ecf07c`、已接受 p2 旁支 `3593efe9d5183267593ef4e80a763d8c6fb2e8aa34a95a6ec6fc78669e4da9e2`。documents p1/p2 保留，card-delivery p3 仍待審，不擴張免重聽；母語／權利／App 待驗。

2026-12-18 bank-account-opening-authoring-work 依同題固定來源逐字、voice 及 bytes 補 2 段 id/audio，role/speaker 未猜；[證據](followup-audio-link-evidence.json) SHA `ed121653a4e5e6924a4b42c601c4a1835abc0ea3fbc4c48347fdac685e107bae`，scene SHA `128c758cf57448ec127620fab301b342ca01ed0a54859b59abe460f8e81ec393`。逆向移除本輪 id/audio 逐 bytes 還原前版；validator 前後 exit 1/1，仍不可發布。

2026-12-18 accepted-p2-isolated-2026-12-18 依同題固定來源逐字、voice 及 bytes 補 2 段 id/audio，role/speaker 未猜；[證據](accepted-p2-isolated-2026-12-18/followup-audio-link-evidence.json) SHA `eaa5f04eedf3efc75429df94e582a854be53329599c616791b328c8c4feff89b`，scene SHA `24f371c63c63e794e87142ae8c9a20ee91be9a16c3326dfbcce330a21dda1781`。逆向移除本輪 id/audio 逐 bytes 還原前版；validator 前後 exit 1/1，仍不可發布。

card-delivery p1/p2 加入後，[最終主／p2 副本綁定](followup-final-rebind-evidence.json) SHA `517359e48b90e4a6f37f6e2e422cc23994b3a26725f46ed23a1b9a2ffef666a7`，主稿 `128c758cf57448ec127620fab301b342ca01ed0a54859b59abe460f8e81ec393`、副本 `24f371c63c63e794e87142ae8c9a20ee91be9a16c3326dfbcce330a21dda1781`；僅兩段 Kore p2 有聲線差異，原審範圍與 p3 待審不變。

2026-12-18 合入已接受 2 段 Kore p2 至主稿，保留原 Aoede 音檔及 p3；新 ID 為提案，進度相容待驗。[證據](kore-p2-main-merge-evidence.json) SHA `4471a251b3377602c0f912d03b9495305a89c34d1977401692dfd84d58909ef9`、scene SHA `fa96bcc4ab8632901097c852f8302a704db7317b5c390b95d780653be821f000`，移回 evidence 所列原 phrasing 可逐 bytes 還原前版；隔離 validator 前後 exit 1/1，仍不可發布。


回應音檔接線（主稿）：4 題以固定清冊同題逐字、聲線及 bytes SHA 綁定；前版 fa96bcc4ab8632901097c852f8302a704db7317b5c390b95d780653be821f000，現版 0d7d73f2ea5db302e22ebf0634b77f9c4566ef1aaa37d9fa6c6f6066ea8398fd。詳見 `response-audio-link-2026-12-18-evidence.json`；前後隔離驗證仍為 exit 1/1。既有版本及其 pin 為歷史；此接線不代表聽審、權利、角色或正式發布通過。


回應音檔接線（已接受 p2 隔離副本）：4 題以固定清冊同題逐字、聲線及 bytes SHA 綁定；前版 24f371c63c63e794e87142ae8c9a20ee91be9a16c3326dfbcce330a21dda1781，現版 0e7d990ed7fa755240fe35b7de73490e02d944151b97037280e1779bcb6934f7。詳見 `accepted-p2-isolated-2026-12-18/response-audio-link-2026-12-18-evidence.json`；前後隔離驗證仍為 exit 1/1。既有版本及其 pin 為歷史；此接線不代表聽審、權利、角色或正式發布通過。

回應接線後版本重綁：`response-audio-final-rebind-2026-12-18.json`（SHA-256 d89c2aae726dcde4ebeda6bab78ce415a241925adfbe18fe05c5cfdde93c4db5）；側車 `review-sidecar.json` SHA-256 f3864b700c23d8ccbbdd8a3ef990465ca8b51610cc56c1bf7ce9f82b5de453b1。證據逐版可反向還原至先前 scene SHA；舊證據與側車原 pin 均保留為歷史，主稿與已接受 p2 副本差異詳見該證據。不擴大既有採用；寄卡 p3 仍待審。


回應音檔接線（主稿）：1 題以固定清冊同題逐字、聲線及 bytes SHA 綁定；前版 0d7d73f2ea5db302e22ebf0634b77f9c4566ef1aaa37d9fa6c6f6066ea8398fd，現版 9a15631a971d5be9a65cf8be363eea1fc0b64ef1de9e13592c44b95b1c20d974。詳見 `response-audio-extra-2026-12-18-evidence.json`；前後隔離驗證仍為 exit 1/1。既有版本及其 pin 為歷史；此接線不代表聽審、權利、角色或正式發布通過。


回應音檔接線（已接受 p2 隔離副本）：1 題以固定清冊同題逐字、聲線及 bytes SHA 綁定；前版 0e7d990ed7fa755240fe35b7de73490e02d944151b97037280e1779bcb6934f7，現版 3e85b57b893518d3f6531df7d0dcb36ffda3965a11865413c5701839c050b013。詳見 `accepted-p2-isolated-2026-12-18/response-audio-extra-2026-12-18-evidence.json`；前後隔離驗證仍為 exit 1/1。既有版本及其 pin 為歷史；此接線不代表聽審、權利、角色或正式發布通過。

回應接線後版本重綁：`response-audio-extra-rebind-2026-12-18.json`（SHA-256 a810254ff3b06f0c51a5b858aa553b7b52147c4062f9a555ae8426ac9b5b440e）；側車 `review-sidecar.json` SHA-256 d8951014a86cc4dd3233a1f6f1c695826cef07e50e5e5c3158343bdc4b2879bb。證據逐版可反向還原至先前 scene SHA；舊證據與側車原 pin 均保留為歷史，主稿與已接受 p2 副本差異詳見該證據。不擴大既有採用；寄卡 p3 仍待審。

銀行四題首練／複習為內容部新提案，不是來源標記，其他題目排除；見 `role-proposal-evidence-2026-12-18.json` SHA-256 88535951e78314c1f3edb7f4b54b9f0987ade57ee9fd21485431d83d22e357fb，側車 SHA-256 b15e520863268c7ffd77bffa6bf8e674ff83917a83077d86ac99e2bf78b73853。兩版均可反向還原，母語、聽審與正式 App 未驗。

p1 實際清晰度與首練適用性未逐段聽審，非原始採用事實；語用與母語待核。寄卡 p3 仍待審。

獨立複核後撤回 purpose 角色提案；開戶與使用目的語用仍待核。

service／seal 保留原句並增加內容排序提案；限定獨審可共同支持正選，母語語用及音訊實際清晰度仍待核。purpose 與寄卡維持待審。

11 題用戶建議決定的現行主稿版本見 `../eleven-decisions-main-integration-2026-12-18/evidence.json` SHA-256 fee2453dd1f499e7c069e459e178252722de29dea8c13bdbf768e110835bc3c8；側車現行 SHA-256 c68d43bddcb193b1bb3562382f877679f8f70bb1bac4f81b070bb1a5a49fbd92。舊版 pin 為歷史；新問句需新音及驗證，不擴大舊決定。

寄卡 p3 使用者已接受指定音檔，收件見 `../bank-card-audio-accepted-intake/README.md`，收件 SHA-256 4c9150368516cd3bc183687c90b5c3c50ddeedf78185ad7afca446c7f93914f6；僅限該問句與音檔，不延伸母語、權利或 App。歷史「待審」為舊狀態。

寄卡收件補記後側車現行 SHA-256 7a26c7f05d0111c3d8d8ae102eb96d33c9fed720b9eb4b753c2e8eedfa86ce50；前述側車 SHA 為寄卡補記前歷史值。

寄卡送達用語依使用者本次決定落入主稿及 p2 副本，證據 `card-delivery-adopted-2026-12-18/evidence.json` SHA-256 0d447b1930003f1f7695f76e092b00b2767e3abfd7f5f8c06f079c53fb5bcb17；側車現行 SHA-256 5f6ecc32436b156e3f3a634763d55dbff18ef803deda3ba46c73ab024b7e7a9f。舊 pin 為歷史，日文新版本尚未接 UI；p1 清晰度未逐段聽審，排序僅內容提案。

### 12/20 新問法草稿 ID 與現版綁定

四句的[整合及反向還原證據](../four-phrasing-draft-id-integration-2026-12-20/evidence.json) SHA `bd7e66d100ce484b66b6cd173d4f1fda3de6850c136e1ec79e8b5b9b587d73c1`；此前各工作稿及側車 pin 均屬各自歷史版本，保留原證據，不自動擴大審稿範圍。

主工作稿現行 SHA `475c89ab879fb4dac116f017a2cf06d8345ed0f237e45d53977e61377e58417f`；本輪新增 `bank-account-opening.purpose.draft-new-0d07b7517296`，移除該 ID 可還原原版 JSON。

已接受 p2 旁支現行 SHA `91b7c8af9d9391ae726d06ff3d787d408d25d4f5045bafe188e7a9d4f966474b`；本輪新增 `bank-account-opening.purpose.draft-new-0d07b7517296`，移除該 ID 可還原原版 JSON。

現行 [review-sidecar.json](review-sidecar.json) SHA `9c229aa6903a46c9611b36c741e102da0535e210dc4dca69a959b8de0afa2bf5`；原審稿紀錄保留，側車僅追加版本提示，其內既有 scene pin 為歷史；本輪版本關係見上述獨立證據。此為不可發布草稿，新音、母語、權利、伺服器 ID 唯一性、usedPhrasingIds、既有及跨裝置進度均待工程與相關審查；不能宣稱相容。隔離 validator 前後均未通過，新增 ID 後觸發的其他缺項見證據日誌。

**以下為 2026-12-18 歷史狀態；purpose p2 現行接線見後文。**

銀行 service/documents 的 staff 為內容提案（非來源 enum 或使用者指定）；需工程與語用核查。p1 清晰、母語、聲音權利/App 未驗；purpose 新 p2 已有 draft-new-0d07b7517296 草稿 ID、尚無新音，正式與進度相容未驗。證據 `staff-speaker-proposal-2026-12-18/evidence.json` SHA-256 8dc020db1912b729ff618b7e928e8b7866f048c3b8a3e1d690ef435cf34be2b0，側車 SHA-256 700a103c51cc687f7e505ab6e609d99c2aec7f3a85c2fe6178f28b1b0ebde954；舊 pin 保留歷史。


## 2026-12-21 用途 p2 已審乾聲接回主工作稿

主工作稿由歷史 `6cd04553e489718651292c9cf739e1987eafdd9658adc02bffadf50fbb7d2b55` 更新為 `4611c0c0673f6777f7abdd86733ccc537c07b268a814ac42bfa0274613ee8c11`；僅加入已審乾聲的 audio／voice，既有提案 ID、文字、選項與其他音訊均不變。舊工作稿、旁支與前述 sidecar pin 均是各自歷史版本。逐筆及反向證據見 [purpose-p2 接線紀錄](purpose-p2-accepted-dry-2026-12-21/evidence.json)，SHA `cd5210da18bf7b39e303bf2d85243e370f80fd0508d4ac313fc5a27472927dfb`；現行 sidecar SHA `543ab82784bc750292567094f8e777148aeebfcdf45b8cc31edb05e5b1adf6b4`。此場仍不可發布，user pass 僅限指定乾聲，不表示權利、App、ID／進度相容或其他素材通過；舊及待混音音檔不變。隔離 validator 用既有音檔加本次 p2、未提供詞表，前 51／後 49 條、均 exit 1。

候選 README 的 `45e074ddff68ce639ad69bc9697ab3dc7d918d5b9a9b3fe97e550c127592081d` 固定於提交 `a790cc0f577517a732900cddd822d30a310de3bd` 的 `scenes/drafts/accepted-unmixed-dry-integration-2026-12-21/README.md`；[固定副本](purpose-p2-accepted-dry-2026-12-21/candidate-readme-historical.md) 可離線驗證。原 evidence `b2fbb8e4d7cd03970434746f12b9edb113fa362c4305c714563e05ece950be49` 保留於 [歷史副本](purpose-p2-accepted-dry-2026-12-21/evidence-before-readme-rebind.json)，現行 evidence 與 sidecar 只補歷史來源綁定，原意見不變。


### 正常速度與用途題角色（2026-12-21）

依固定製音清冊、製作設定及已採 p2 乾聲來源，12 段 p1/p2 補 `normal`、無音床；速度代表設定，不證實際聽審或相對速度。用途題三問法題前明示銀行行員說話，填 `staff` 作內容提案，非用戶逐欄指定；其餘 seal/address/card 角色未足證仍不填。現行主稿保留所有已接受 Kore 聲音和寄卡音，舊 accepted-p2 副本是歷史，不覆寫。音權、UI、時序、盲測及進度相容仍待驗。

[證據](reviewed-normal-purpose-speaker-2026-12-21/evidence.json) SHA `739f936df6150b598969eec2146dc9932bcf01bf2acabe77580802027dcbea10`；scene SHA `53e449543aad91dbfd221d556a19f4dc17186887f86eacd8c302908233dc5398`；sidecar SHA `72b7cafca7f257055cd4c0a52db2893e8feb3cf7d68fa9d15fb481fb308e2711`。固定 validator 全音檔前後 exit 1／1，49／22 項，仍不可發布。
