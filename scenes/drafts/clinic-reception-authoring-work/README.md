# clinic-reception：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 是未完成的可編輯 schema 3 工作稿；答前／答後、回應譯文、動作、視覺及完整已審資料保存在 `review-sidecar.json`，不得把全部側車當作題前內容。題級採用不推逐語聽審、正式 UI 或素材權利。

受審資料 SHA `fb2f2f3ec67f4125789b10257e1242e0578aab31104fe5cbc6db24dab4e64dc3`，12/07 原始收件 SHA `9d1b038196d2299e64106929ddb0674613c0102a7017d6c3df11c11a2a039f88`，隔離 staging SHA `a88e667bbe5a588b86dc692cc7930228592811b4ddc56fbef2cc8dd4d1cb62d6`；本包逐題核對題 ID、來源與題版，7 題對上。逐題選項優先受審外層；銀行、診所及課堂的歷史正選採 `jp-student-correct-id-evidence-2026-12-17.json` 的有限來源對照，診所三題例外依新賦提案。form、temperature、wait 三題選項 ID 為內容部按受審文字新賦，非歷史 ID 或用戶審過 ID；保險資格及結果不得推個人。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 目標格式 `schemaVersion: 3`、新場面初始 `revision: 1` 不表示可發布；目的地、客群、權益沿既有隔離 staging，待正式來源與權益核定。title、summary 尚未填；部分題目有 wordIds 工作候選，其餘未填；無足夠證據的問法 ID／role／speaker／speed／ambience／voice 不猜，已知文字、選項、正選及答後解說保留。某些無口語回應題保留空回應，不虛構回應；原題 ID 不變。題前不得展示答案及答後個案，角色、動作、畫面、制度與實際 UI 時序仍須核定。

`audio-evidence.json` 固定 27 筆同版音軌的文字、來源路徑、可得候選聲線與 SHA，複製的工作包音檔以 bytes 核對，無播放、解碼或合成。未證聲線即 null，不以雜湊冒稱已聽審、已授權或擴大免重聽。歷史內部資料、候選與使用者採用範圍不得混用。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 臨時目錄以 `clinic-reception.json` 和工作包音檔執行既有 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`，[補錄前歷史日誌](validator.log)有 97 行問題，驗證未通過，涵蓋 title／summary／wordIds、部分問法 ID、角色／說話者／速度／音床／聲線與純動作回應等；逐項以日誌為準。不填假值、不改 guard；未驗 UI、音訊聽審／格式、素材權利、母語及盲測。

## 固定 SHA-256

- scene-working.json 歷史版 `097aac07fe93d29e698991ab01ecea95e9f82113e673ba12e1ca2024dcec1290`
- review-sidecar.json `15469f5301788d347f8d3b6bdc148f6a8ef9fb7e0d1d6b3ec1f45f4f731fe4ca`
- audio-evidence.json `afe4f5b5c6ceafc454df7d3e70a8cc92e4755538b1d689a868f5f71a6002633f`
- validator.log `a6487ed44c5168b8cf7f6bb702702663e81999e83d82011565c6f542559fdac6`

## 同版清冊聲線補齊（待獨審）

本次依逐題同版收件、文字、選用音檔 SHA 與固定製音清冊，補入 6 筆清冊記載聲線；逐筆來源及限制見[批次來源紀錄](../voice-manifest-batch-2026-12-17/README.md)。補欄前本場工作稿 SHA `5f97948bb71a980d2e4ec6b415c3a730a498c2246ddd31c6f9c21ef0d7eeb981` 為歷史版，先前獨審不自動涵蓋本次更動。重新隔離驗證仍有 97 行問題；輸出與補欄前相同不代表已通過。這一場已知 14 筆複習問法與首問法清冊聲線相同；若角色映射為 clerk／staff，現行規則要求不同聲線，正式角色、後續處理及實際聲音仍待核；未列入日誌者不能稱為已檢出。既有音訊證據檔是補欄前快照，新增證據以批次紀錄為準。未改音檔或題目 ID，未播放／解碼。

### 題意支持的圖鑑工作候選（待獨立複核）

本次新增 1 筆；[逐筆證據](../remaining-wordids-36-2026-12-17/evidence.json) SHA `46fc0be472067dcfe30811f8ddf6acb02f2d090f7b4bf4733f809f61733e72f9`。修改前場面 SHA `097aac07fe93d29e698991ab01ecea95e9f82113e673ba12e1ca2024dcec1290`，前版 `fdce9b4bd9d73401710dad443ac30fc55367abc9db88957f860c3a818637a87d`；此前審查及日誌均屬歷史版本。當時歷史[隔離驗證](validator-remaining-wordids-2026-12-17.log) SHA `bbed8c84d9a2ffbc9561113b0adfeb55eae9505afe8fdf0beaef3a044f7d8b46`，exit 1，96 行，仍未通過。

詞條僅答後候選，實際時序、防洩答、圖片及音訊權利與 UI 均待驗；英文公開詞不證澳洲變體或口音，不代表用戶採用或可發布。

### 原需求客群加標補齊（待獨立複核）

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 依原需求第 138 行補入加標 `working-holiday`；主要客群及免費／永久會員權益未變。[逐場證據](../audience-entitlement-2026-12-17/evidence.json) SHA `ef390832f1540d19ef01846aeabd65d4b51dcdf07c3b0812f1d35587d65bafe5`；工作稿前版 SHA `fdce9b4bd9d73401710dad443ac30fc55367abc9db88957f860c3a818637a87d`，現行 `c0f32175990e5b8f22a4676ca21ba3f3115eb9d33561c59b27f98a33b79ea231`。此前審核與驗證只適用各自固定的舊版本。現行[隔離驗證](validator-audience-2026-12-17.log) SHA `bbed8c84d9a2ffbc9561113b0adfeb55eae9505afe8fdf0beaef3a044f7d8b46`，exit 1，96 行；原本各內容、音畫、權利與 UI 限制仍在，未發布。

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/9d1b038196d2299e64106929ddb0674613c0102a7017d6c3df11c11a2a039f88.json)原 bytes SHA-256 `9d1b038196d2299e64106929ddb0674613c0102a7017d6c3df11c11a2a039f88`；來源 `docs/content/scenes-three-audiences/jp-realistic-17-reviews-received-2026-12-07/originals/tuji-jp-clinic-realistic-v2-review.json`。側車 7 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `c0f32175990e5b8f22a4676ca21ba3f3115eb9d33561c59b27f98a33b79ea231`，當時歷史 SHA `2132e65b126295ec7bb6be6babff450b5d4445889e5fc799123e5587114b71fc`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `9d15cfc6b699b1e0d76bdfc58662eb242497933e7961d4c5775e7d1bd07e3bc7`，exit 1。不可發布，仍須獨立複核。

英文標題／摘要線索：側車補記直接對應唯一正選主題的英文詞語、正誤選項及保守題前顯示建議；詞語未必給完整答案，盲測與 App 時序待審。側車前版 SHA `15469f5301788d347f8d3b6bdc148f6a8ef9fb7e0d1d6b3ec1f45f4f731fe4ca`，當時歷史 SHA `e1a227fe8fe0ec8dbef6374f4d0f5b489ed5e462ad4a7b7c5d3551f94ef85d8b`；待獨立複核。

2026-12-18 題前摘要語義線索見[側車](review-sidecar.json)，僅為保守內容建議，盲測與實際時序待驗；前側車 SHA `e1a227fe8fe0ec8dbef6374f4d0f5b489ed5e462ad4a7b7c5d3551f94ef85d8b`、本版 SHA `5b5638987084d54415502542b17d4a3d7948b4a00d396c987e5359d25faca5d1`。

2026-12-18：insurance 題三問法均為「資格確認書」，依固定日本詞庫填 `health-insurance-eligibility-certificate`；[原工作稿證據](wordids-eligibility-evidence-2026-12-18.json)與[已接受 p2 隔離版證據](accepted-p2-isolated-2026-12-18/wordids-eligibility-evidence-2026-12-18.json)分別固定前後版本和驗證。兩版 validator 均由 94 行降至 93 行、exit 1，仍不可發布。詞條只指文件，不表示資格確認或文件已出示；僅答後候選，防洩答與 App 時序待驗。音檔均未修改。

2026-12-18 clinic-reception-authoring-work：依固定製音清冊、逐題稿與選用音檔字詞、聲線、bytes SHA 補 6 個 id/audio，role/speaker 未猜；證據 `scenes/drafts/clinic-reception-authoring-work/student-audio-link-evidence.json` SHA `cc2827f34c7bd73321f1918cd110746a7d02ee38a85c94a31b0fad4f5a974706`；工作稿 SHA `61519c2229ad5e487e13b861eba7c353f7a6c7475809c51d1094dd83a87ba3c6`，前後 validator exit 1/1，待獨審不可發布。

2026-12-18 accepted-p2-isolated-2026-12-18：依固定製音清冊、逐題稿與選用音檔字詞、聲線、bytes SHA 補 6 個 id/audio，role/speaker 未猜；證據 `scenes/drafts/clinic-reception-authoring-work/accepted-p2-isolated-2026-12-18/student-audio-link-evidence.json` SHA `d6bc250eef6dd6cdf2560a78e626698518f9c44a747afd2cfc14b268fbacdd94`；工作稿 SHA `f767a9cf97e9897de247c5922537f5ab49a9a9f1ebd8d389aad148bc60b6c127`，前後 validator exit 1/1，待獨審不可發布。

2026-12-18 主稿與已接受 p2 副本重新綁定：[可逆證據](scene-p2-rebind-evidence-2026-12-18.json) SHA `c269f52731ca834a4dca20f1e7ba963b93a53680477de3f09fc22e005411c183`；除兩題 p2 聲線及音檔 bytes 外，其餘場面欄位一致。各自本輪 id/audio 逆向還原至固定前版；既有詞條與用戶決議保留。僅限已審 p2 範圍，p3／母語／權利／App 仍待驗。

2026-12-18 clinic-reception-authoring-work 依 media-v1 同題逐字、voice、加速、乾音／音床／混音 bytes 補 7 筆 p3 speed/ambience；證據 `scenes/drafts/clinic-reception-authoring-work/student-fast-evidence.json` SHA `0bd7e64b2161ce84a6880e73d85f1c146f3d1b132e93eb53ef4f2c7ead72fe31`、scene SHA `e05cc6503def8549e6b68c9ed36b2cd6b9d4eed2ebfe8d07a756a045e240fbbb`；前後 validator exit 1/1。未證聽審／權利或 App，仍不可發布。

2026-12-18 accepted-p2-isolated-2026-12-18 依 media-v1 同題逐字、voice、加速、乾音／音床／混音 bytes 補 7 筆 p3 speed/ambience；證據 `scenes/drafts/clinic-reception-authoring-work/accepted-p2-isolated-2026-12-18/student-fast-evidence.json` SHA `4aa8984ad73ba47ec84aee2f40ce0cd25ec5da927f1f5be367a5133c8e4595d3`、scene SHA `81e6d9cd8c5ca6159ff88559224e60efdb85f1313560c6effba2f5e0749371c5`；前後 validator exit 1/1。未證聽審／權利或 App，仍不可發布。

2026-12-18 p3 屬性後版本綁定：
- clinic-reception-authoring-work：scene `e05cc6503def8549e6b68c9ed36b2cd6b9d4eed2ebfe8d07a756a045e240fbbb`；[可逆綁定](student-fast-rebind-evidence.json) SHA `aeb9bc315b907704cdd915162994bf53864be759be70d9aa3d7e8e19800ad00d`。
- accepted-p2-isolated-2026-12-18：scene `81e6d9cd8c5ca6159ff88559224e60efdb85f1313560c6effba2f5e0749371c5`；[可逆綁定](accepted-p2-isolated-2026-12-18/student-fast-rebind-evidence.json) SHA `a1eb90dcf5040fc0cb566c0fb2ca550d9aef34be3a7fb94439750ebc755ffe53`。
歷史證據保留原版；獨立 p2 決定不外推其他音訊。母語、權利、盲測及 App 未驗。

2026-12-18 合入已接受 2 段 Kore p2 至主稿，保留原 Aoede 音檔及 p3；新 ID 為提案，進度相容待驗。[證據](kore-p2-main-merge-evidence.json) SHA `fcf8d3292e288203a533d42c5c8eb02c7e1b9645b2842b5a52eeb5176659ccba`、scene SHA `0876074b2c47922ccaa067fd99977062da23bae063a59265c0866219d1adf2f2`，移回 evidence 所列原 phrasing 可逐 bytes 還原前版；隔離 validator 前後 exit 1/1，仍不可發布。

合流後側車版本綁定：[可逆證據](kore-p2-sidecar-rebind.json) SHA `3f2543d39f8e47ac83b3553badf69d308af1265a3212d53922b6d35979b45ba0`；當時歷史 scene `0876074b2c47922ccaa067fd99977062da23bae063a59265c0866219d1adf2f2`、側車 `84ccac2643ae22ccfb24759edd8b39f633e46ca39ec0efdaffd5f2b39528d09e`。此前各 pin／receipt 均為固定歷史版本，使用者決議範圍不擴張；題前答後及其他已決未改。

2026-12-18 官方一手來源核對：資格確認書與マイナ保険証並非必然互斥；[三語答後修訂候選](insurance-explanation-overlap-candidate-2026-12-18.json) SHA `8fece59bbc220f2a3d353057cd9a4bb42ec6a9f910da9ad9152d9195afbfbacf` 避免「其他人」排他暗示，原已審文字與音訊不改。限日本相關條件，專業、使用者及母語仍待審。


回應音檔接線（主稿）：6 題以固定清冊同題逐字、聲線及 bytes SHA 綁定；前版 0876074b2c47922ccaa067fd99977062da23bae063a59265c0866219d1adf2f2，當時歷史版 d4b40839e41ed977ebbcd9c756c45496be5e677bd31a8b03bcc485861f7d0ad6。詳見 `response-audio-link-2026-12-18-evidence.json`；前後隔離驗證仍為 exit 1/1。既有版本及其 pin 為歷史；此接線不代表聽審、權利、角色或正式發布通過。


回應音檔接線（已接受 p2 隔離副本）：6 題以固定清冊同題逐字、聲線及 bytes SHA 綁定；前版 81e6d9cd8c5ca6159ff88559224e60efdb85f1313560c6effba2f5e0749371c5，當時歷史版 b3326ab7383d2a9edb17995df37d852bfe56757e31380ecb7cc2ad5584916733。詳見 `accepted-p2-isolated-2026-12-18/response-audio-link-2026-12-18-evidence.json`；前後隔離驗證仍為 exit 1/1。既有版本及其 pin 為歷史；此接線不代表聽審、權利、角色或正式發布通過。

以下回應接線的側車 SHA 均為各自歷史版本；現行側車 SHA 見文末。

回應接線後版本重綁：`response-audio-final-rebind-2026-12-18.json`（SHA-256 1a5b46774b2ba15f17a3b450c24f936074695bedbb0c44d349e41c9ce76561f5）；側車 `review-sidecar.json` SHA-256 4efc7c6cf2af63530be3fa6aa8df3e5b96b7ce0d68a6210add9237b5574144f6。證據逐版可反向還原至先前 scene SHA；舊證據與側車原 pin 均保留為歷史，主稿與已接受 p2 副本差異詳見該證據。不擴大既有採用；寄卡 p3 仍待審。

診所六題首練／複習為內容部新提案，不是來源標記，wait 排除；見 `role-proposal-evidence-2026-12-18.json` SHA-256 8f30c781e740142d47bec7c8581c43a67d30a39648d4d310b90c986f5b8b7940，側車 SHA-256 16d8d6b80ad2af44446eac702f7e44eacba3ae36f2869b09d052a083182ff5e5。兩版均可反向還原，母語、聽審與正式 App 未驗。

p1 音檔實際清晰度及是否適合首練尚未經逐段聽審；此安排不是原始採用事實。

11 題用戶建議決定的當時歷史主稿版本見 `../eleven-decisions-main-integration-2026-12-18/evidence.json` SHA-256 fee2453dd1f499e7c069e459e178252722de29dea8c13bdbf768e110835bc3c8；當時歷史側車 SHA-256 66d2b45ff54f3d3cfe029e41a24a5f15d53babf18fd10197e91cd0b66dc3b0f4。舊版 pin 為歷史；新問句需新音及驗證，不擴大舊決定。

### 12/20 新問法草稿 ID 與當時版本綁定（歷史）

四句的[整合及反向還原證據](../four-phrasing-draft-id-integration-2026-12-20/evidence.json) SHA `bd7e66d100ce484b66b6cd173d4f1fda3de6850c136e1ec79e8b5b9b587d73c1`；此前各工作稿及側車 pin 均屬各自歷史版本，保留原證據，不自動擴大審稿範圍。

本輪前主工作稿 SHA `eaa4eb6fdc44982a309766a00d6e1c7cd1952dbb7d2e4c2b2ab4f1e6c921ff42`；本輪新增 `clinic-reception.wait.draft-new-1d1fd0bca17a`，移除該 ID 可還原原版 JSON。

已接受 p2 旁支現行 SHA `fba5210550cc0db35b056c64f6ae28924dce91bcd0e00c59f33c1b274f4988e9`；本輪新增 `clinic-reception.wait.draft-new-1d1fd0bca17a`，移除該 ID 可還原原版 JSON。

當時歷史 review-sidecar.json SHA `53abfb17144530d1a453b311bdd3cbf5e762d7b16d3fcaad2d280d907a5639cf`；原審稿紀錄保留，側車僅追加版本提示，其內既有 scene pin 為歷史；本輪版本關係見上述獨立證據。此為不可發布草稿，新音、母語、權利、伺服器 ID 唯一性、usedPhrasingIds、既有及跨裝置進度均待工程與相關審查；不能宣稱相容。隔離 validator 前後均未通過，新增 ID 後觸發的其他缺項見證據日誌。

## 2026-12-21 固定來源角色與語速資料

當時歷史主稿 SHA `7c479720330930671c347ba615ae50aea4cc53ae671eb02baf4fdc7589d28e27`（現行版本見下方）（前版 `eaa4eb6fdc44982a309766a00d6e1c7cd1952dbb7d2e4c2b2ab4f1e6c921ff42`）；schema 3/revision 不變。首診與下次預約兩題來源明示櫃台職員，六句加 staff；其餘不推定職員。七題 p1/p2 共14句依固定清冊加 normal／無音床，其中兩段是使用者已接受的 Kore p2，1.0 為合成請求值、非聲學實測；所有 p3 原樣保留。wait 新 p3 仍無音、未把乾聲冒充混音；最新保險文案及提案選項 ID 不變。

[逐筆證據](reviewed-roles-metadata-integrated-2026-12-21/evidence.json) SHA `4ae295fbe5995340dc3ad9fc0479f63fc77eac1d539d06436551cdcab82430e2`；當時歷史側車 SHA `19ef5c63bcb652d414b20a433739d5f38715eba5a7f59c5e0824070e294d7b44`（現行版本見下方）。歷史稿、側車、README 與 56 個原音 bytes 均保留；歷史收件不擴為新角色、UI 或音權審核。固定 e2272e6 validator 使用原音、無詞表，前 65／後 34 項均 exit 1；本稿不可發布，題前角色顯示／盲測、音權、ID與進度、App 均待驗；未播放或解碼。

既有 11 題整合、Kore 旁支與 wait 草稿 ID 的各自來源 pin 保留歷史；本次移除新增欄位可完整還原前版 `eaa4eb6fdc44982a309766a00d6e1c7cd1952dbb7d2e4c2b2ab4f1e6c921ff42`，不將原收件延伸為新欄位審核，也未將旁支當成現行主稿。


## 2026-12-21 資格確認書詞卡顯示限制

三種問法均明示 `資格確認書`；此題唯一正選也包含同一證件名稱，其他選項為學生證或填地址。既有詞卡主詞 `資格確認書`／繁中「健保資格確認書」直接提供可辨正選的資訊，因此保留既有 `health-insurance-eligibility-certificate`，新增 `wordReveal: afterResolution`，提案題目解決後顯示；實際 UI／跳過時序仍待驗。此提案不把題級原收件、既有詞條或使用者母語審核擴為新顯示時序已通過，不判定個人的保險資格。

主稿從歷史 schema 3 `7c479720330930671c347ba615ae50aea4cc53ae671eb02baf4fdc7589d28e27` 更新為隔離 schema 4 `975f09c13cb58ea5026886fe2a10a267d9b1a0e406407c961bff9632b4718a5f`；側車從 `19ef5c63bcb652d414b20a433739d5f38715eba5a7f59c5e0824070e294d7b44` 更新為 `38f7931292c549ae34f655cbb61436c0ad056bf670892d17dbe72a905c79bd7d`。所有題目前提、原醫療解說、選項與 ID、56 段原音、revision 均不變；歷史 p2 副本及各 receipt/pin 保留。逐項來源、1452／1452 公開日語快照、反向比對及驗證見[證據](reviewed-insurance-after-resolution-2026-12-21/evidence.json)，SHA `4e2e1f24f654b5e8ccf4df01fbd3463cf98e1d870a2d66bf50f8ea8fec8d763a`。

固定 806df39 驗證器及 56 原音前／後均 exit 1、各 34 項；錯誤訊息中的允許角色清單隨 schema 改變，不能宣稱日誌完全相同。歷史角色驗證器只驗封存舊 scene/sidecar。詞圖原 bytes、圖片權利、讀屏／盲測、兩端完整流程及進度相容均未驗；wait 改寫 p3 尚無混音，其他題目詞條和來源問題仍在。afterResolution 依賴兩端草稿功能，schema4 shelf 關，**不可發布**；未播放或解碼音訊。
