# real-estate-agent：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成的可編輯 schema 3 工作稿；答前／答後、回應譯文、動作、畫面及完整受審資料保存在 `review-sidecar.json`，不得把側車當成題前內容。題級採用不推逐語聽審、正式 UI 或素材權利。

受審資料 SHA `431044bc122baec07c5f1a08f9929873a8599c9d5837fbb4bf39eba0483eca30`、12/07 原始收件 SHA `79cb8bd464692b6707db75942f7b65122a57a854c85c3dd42c8c1b639d362ed9`、隔離 staging SHA `4ffbe23609ccdb7eac17598f94575c274b3dd4b89abeb5c70852555827526e28`；7 題逐題核對題 ID、題版及來源。實景外層三語選項優先，歷史正選與來源證據範圍見側車及工作稿；權益沿隔離候選，仍待正式核定。guarantor 三語連帯保証人術語修訂待用戶裁決；工作稿中的舊文僅歷史、不是發布定案。初期費用只屬虛構案例，不推固定收費。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 工作稿中的待決題欄位是具標示的歷史內容，不能作產品定案；相關決議、衝突及完整後續紀錄見側車內逐題整理稿。`schemaVersion: 3`／`revision: 1` 只是目標格式與新場初始版本。title、summary 尚未填；部分題目補入 wordIds 工作候選，其餘未填；無足夠證據的問法 ID／role／speaker／speed／ambience／voice 不猜，已知文字、選項與答後保留。無口語回應的題目保留空回應；原題 ID 不變。題前不得提前展示答後個案，角色、動作、畫面、制度與 UI 時序仍須核定。

`audio-evidence.json` 固定 28 筆音軌文字、來源、可得聲線與 SHA，複製的工作包音檔以 bytes 核對，無播放、解碼或合成。未證聲線記 null，不以雜湊冒稱已聽審、授權或擴大免重聽。個別音檔若不在 staging，以實際來源路徑及同 SHA 原始檔核對；不改舊素材。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 在臨時目錄以 `real-estate-agent.json` 和工作包音檔執行既有 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`，[補錄前歷史日誌](validator.log)有 106 行問題，驗證未通過；缺 title／summary／wordIds，以及部分問法 ID、角色／說話者／速度／音床／聲線或純動作回應等，逐項以日誌為準。不填假值、不改 guard；未驗 UI、音訊聽審／格式、素材權利、母語及盲測。

## 固定 SHA-256

- scene-working.json 歷史版 `23f40ea168e926a998306613895791cf52a3ddafd9f52d27b4ee3bdd4ea346d8`
- review-sidecar.json `3e2fc93fc16060c773007b3b56e575a3a3ef566cde80eceeb3cdf8820648be3a`
- audio-evidence.json `cd4d26a6355360eee954534f0110d0b0a970f53a13aaa5fcf5e4894e0800b4f5`
- validator.log（歷史） `b97d9167a6da19ef25011caa476e58bae8ae22b24a6c476e35e6c0e1a9e8d239`

### 圖鑑詞條工作候選（待獨立複核）

本次於 1 題補入既有日本方向詞條；逐筆來源、原句和限制見[批次證據](../jp-wordids-batch-2026-12-17/evidence.json)。本次前 scene SHA `23f40ea168e926a998306613895791cf52a3ddafd9f52d27b4ee3bdd4ea346d8`，現行 `2345b48f30b6adf5f013dcd934456907141b94a59d9f28f10df510029b1025ef`。既有日誌與舊審查僅適用歷史版本。以現行工作稿隔離重跑的[驗證日誌](validator-wordids-2026-12-17.log) SHA `0c72f688111c77001daa963cf190f8aecae054f0d22790599c3b67a311151419`，exit 1，105 行，仍未通過。

詞義對應不等於用戶採用詞條，也不保證答前可見安全；僅作答後候選，工作包無法保證實際呈現時序，畫面、權利、母語、UI 和防洩答仍待驗。其他題未強配；本包不可發布。

### 既有清冊聲線補錄（待獨立複核）

此前缺口以同題逐字、同版題級收件、選用音檔 bytes SHA 與製音清冊核對後，補入 3 筆清冊所記聲線；[逐筆證據](../voice-unmatched-16-2026-12-17/evidence.json) SHA `d203c7f8deb6b0da66a857e4fdaa2d7db5d8856fbc803bc9ead7826d1698a58e`。修改前場面 SHA `2345b48f30b6adf5f013dcd934456907141b94a59d9f28f10df510029b1025ef`，前版 `571a7c00ca4060998094d770b8ca8a87e2f778ad0f27edeab2ef21cf5a7f3dac`。先前各驗證與審查為各自固定的歷史版本；現行[隔離日誌](validator-voice-unmatched-2026-12-17.log) SHA `0c72f688111c77001daa963cf190f8aecae054f0d22790599c3b67a311151419`，exit 1、105 行，仍未通過。

相同首問／複習聲線的已知紀錄逐筆列於證據（本場 14 筆，須依正式角色判定規則適用）；日誌未列不代表已通過。來源清冊候選狀態、音訊聽審及權利未因此變更。海灘及其他待決不受此更動；不可發布。

### 原需求客群加標補齊（待獨立複核）

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 依原需求第 137 行補入加標 `working-holiday`；主要客群及免費／永久會員權益未變。[逐場證據](../audience-entitlement-2026-12-17/evidence.json) SHA `ef390832f1540d19ef01846aeabd65d4b51dcdf07c3b0812f1d35587d65bafe5`；工作稿前版 SHA `571a7c00ca4060998094d770b8ca8a87e2f778ad0f27edeab2ef21cf5a7f3dac`，現行 `8ce2e3fba290e1410a3ac66694f109f53ea241dfbd8390ef3f6f93f6a88090b6`。此前審核與驗證只適用各自固定的舊版本。現行[隔離驗證](validator-audience-2026-12-17.log) SHA `0c72f688111c77001daa963cf190f8aecae054f0d22790599c3b67a311151419`，exit 1，105 行；原本各內容、音畫、權利與 UI 限制仍在，未發布。

### 初期費用三語解說候選（待獨立複核）

`initial-cost-names` 原工作稿缺繁簡英答後解說，現逐字取同題側車既有 `review_text.審稿候選完整內容.after`；來源版本與指標保存在側車 `working_explanation_candidate`。此候選未經用戶或母語者採用，不改原已收件、問句或音軌，僅答後候選且 UI 時序未驗。工作稿前 SHA `8ce2e3fba290e1410a3ac66694f109f53ea241dfbd8390ef3f6f93f6a88090b6`、現行 `ae80257039632df7314fed74535b5469fdc80332741448a98b5eb69c96d75c6e`；側車前 SHA `3e2fc93fc16060c773007b3b56e575a3a3ef566cde80eceeb3cdf8820648be3a`、現行 `41348bbbb51b94a0f3cad3199d75f5d4daafd30d3b1921681fc11b84a1d3f294`。此前審查與驗證僅適用各自固定舊版；現行 [隔離驗證](validator-explanation-2026-12-17.log) SHA `25875bc742ed0301c738ff5d611f543f43e8635a89dc929153db33e3b6c06bd4`、exit 1、104 行，仍未通過，不可發布。

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/79cb8bd464692b6707db75942f7b65122a57a854c85c3dd42c8c1b639d362ed9.json)原 bytes SHA-256 `79cb8bd464692b6707db75942f7b65122a57a854c85c3dd42c8c1b639d362ed9`；來源 `docs/content/scenes-three-audiences/jp-realistic-17-reviews-received-2026-12-07/originals/tuji-jp-real-estate-realistic-v2-review.json`。側車 7 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `ae80257039632df7314fed74535b5469fdc80332741448a98b5eb69c96d75c6e`，當時 SHA `cd0bd96c596c32d3b47632cd26472f349e2d4a2074cde529ac3cdb2a24b7c4b1`（後續 p3 屬性見下）；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `2a5aa81cc8e04a6490348852230f108e4654b8391934844b6555674221a719af`，exit 1。不可發布，仍須獨立複核。

## 已接受摘要的答前限制

[側車](review-sidecar.json) 記錄摘要與選項重疊的題目及建議答前不展示摘要的限制；顯示時點未經使用者決定，仍須防洩答與 UI 驗證。側車修改前 SHA `41348bbbb51b94a0f3cad3199d75f5d4daafd30d3b1921681fc11b84a1d3f294`，本版 SHA `b0b2c00c673e55dd8062e40abcdd1aa5c0bc3083cfae8846f24bd029bea5a6e6`；既有審查只適用其固定舊版本。本次待獨立複核。

找房 move-in／budget 修正：摘要同時對應正選與另一干擾選項，屬可能線索，不可稱整份摘要唯一指向正選；保守題前限制及盲測待審，App 時序未決。側車前版 SHA `b0b2c00c673e55dd8062e40abcdd1aa5c0bc3083cfae8846f24bd029bea5a6e6`，現行 SHA `c8582d4a5d0833354cf05916754199cb0b2ba3454e2a4dc6bdac6c3a9bd512d5`；本版待原審複核。

2026-12-18 補充逐語標題／摘要線索：見[側車](review-sidecar.json)；僅記唯一正選主題的靜態建議，盲測與實際時序待驗。前側車 SHA `c8582d4a5d0833354cf05916754199cb0b2ba3454e2a4dc6bdac6c3a9bd512d5`、本版 SHA `c32c48095c283271d508935a269bb9a31d540f1bf6fe8d56c94ee86a5d38304d`；待獨立審查。既有必要安全與加價顯示不變。

2026-12-18 real-estate-agent-authoring-work 依 media-v1 同題逐字、voice、加速、乾音／音床／混音 bytes 補 6 筆 p3 speed/ambience；證據 `scenes/drafts/real-estate-agent-authoring-work/student-fast-evidence.json` SHA `b869f321245bb635d01dc11e81a06e8730d807277b02ddca7f54115b66a5e5ff`、scene SHA `3c3be5a3462d7dfc5767bc403ae92a91aa4f3e892cb76d46167935a81708b498`；前後 validator exit 1/1。未證聽審／權利或 App，仍不可發布。

2026-12-18 p3 屬性後版本綁定：
- real-estate-agent-authoring-work：scene `3c3be5a3462d7dfc5767bc403ae92a91aa4f3e892cb76d46167935a81708b498`；[可逆綁定](student-fast-rebind-evidence.json) SHA `6db7e8df12027333f5385f1eb558602a4f190238b8cb8450e9e56e9a5fffda0a`。
歷史證據保留原版；獨立 p2 決定不外推其他音訊。母語、權利、盲測及 App 未驗。


## 2026-12-18 原始 p3 混音引用

前版工作稿 SHA `3c3be5a3462d7dfc5767bc403ae92a91aa4f3e892cb76d46167935a81708b498` 為歷史，現行 SHA `c5cf9d36a4589795a7db6192e03e9c31ef1eef1c62ef5f823cbd3d5d1e2d8efc`。[來源證據](p3-source-link-evidence-2026-12-18.json) 與[前版重綁](p3-source-prior-rebinding-2026-12-18.json) 核對文字與清冊及實際音檔；新增 ID 為工作稿提案，不證歷史進度相容。原收件/原音保留，未播放、解碼或生成，聽審、權利及 App 驗證仍待完成。


## 2026-12-18 初期費用 p1/p2 候選引用

前版 SHA `c5cf9d36a4589795a7db6192e03e9c31ef1eef1c62ef5f823cbd3d5d1e2d8efc` 為歷史，現行 SHA `79965ae2cffbc48b630b803f4f7bce89a02a004c9592727739ab9f0ee641189f`。同題逐字比對固定候選清冊、raw 與工作音檔 SHA 後，僅加 p1/p2 ID/audio；[來源](initial-fees-p1p2-link-evidence-2026-12-18.json) 和 [前版重綁](initial-fees-p1p2-prior-rebinding-2026-12-18.json)。候選未聽審，不推用戶採用、權利、歷史 ID 相容或 App 可用；保留原 p3 及其他決定。前後格式驗證均未通過，待獨立複核。

2026-12-18 補[初期費用答後說明候選](initial-cost-explanation-candidate-2026-12-18.json) SHA `00f063a0a4991ee5797dea45ccbd8f149251352c7fd3fb0c5bef0c0fd81daa0c`，針對繁簡「禮金是禮金」未解釋對象而補收受者；原稿、聲音不變，母語／專業／使用者待審。


回應音檔接線（主稿）：6 題以固定清冊同題逐字、聲線及 bytes SHA 綁定；前版 79965ae2cffbc48b630b803f4f7bce89a02a004c9592727739ab9f0ee641189f，現版 8237db9756a7761fa6885f41a787242baf7cad88bfd5dc0a7e70a5fa048e06bb。詳見 `response-audio-link-2026-12-18-evidence.json`；前後隔離驗證仍為 exit 1/1。既有版本及其 pin 為歷史；此接線不代表聽審、權利、角色或正式發布通過。

回應接線後版本重綁：`response-audio-final-rebind-2026-12-18.json`（SHA-256 e8ed263596da7eee5fe037a36e9fcc3cc2da254ad1aba3464bb97016c232af25）；側車 `review-sidecar.json` SHA-256 a6c45ff392049c863caf11d7fe32da962d2174442abc2e1d692b04aebb286d92。證據逐版可反向還原至先前 scene SHA；舊證據與側車原 pin 均保留為歷史，主稿與已接受 p2 副本差異詳見該證據。不擴大既有採用；寄卡 p3 仍待審。


回應音檔接線（主稿）：1 題以固定清冊同題逐字、聲線及 bytes SHA 綁定；前版 8237db9756a7761fa6885f41a787242baf7cad88bfd5dc0a7e70a5fa048e06bb，現版 aee5c9e441a14706fbb2c18e41b10f2329a2d6a6ea0f023a2cf50862fec09020。詳見 `response-audio-extra-2026-12-18-evidence.json`；前後隔離驗證仍為 exit 1/1。既有版本及其 pin 為歷史；此接線不代表聽審、權利、角色或正式發布通過。

回應接線後版本重綁：`response-audio-extra-rebind-2026-12-18.json`（SHA-256 f0bc77cd2c152f9a1e446e4e06fd84dbf8c415cbc9a6a0e8de5f683fdfadb528）；側車 `review-sidecar.json` SHA-256 11037371568e41f4e71d3e0dbf83570b9f5708168061ce281527ee492d291840。證據逐版可反向還原至先前 scene SHA；舊證據與側車原 pin 均保留為歷史，主稿與已接受 p2 副本差異詳見該證據。不擴大既有採用；寄卡 p3 仍待審。

real-estate-agent 三題首練／複習為內容部新提案，不是來源標記，部分題目排除；見 `role-proposal-evidence-2026-12-18.json` SHA-256 a56aed6ffb0cb8cf59de75596e16b995dd3e4b5690071f43ef878ec02e09723f，側車 SHA-256 f941da5197fc7005c1672edae47ddbac268e3f31c84d6fa0ffd1eca8bbe73910。可反向還原，母語、聽審與正式 App 未驗。

p1 實際清晰度與首練適用性未逐段聽審，非原始採用事實；語用與母語待核。

獨立複核後移除 real-estate-agent.budget 的角色提案，相關前提仍待確認；其餘三題保留。

11 題用戶建議決定的當時主稿版本見 `../eleven-decisions-main-integration-2026-12-18/evidence.json` SHA-256 fee2453dd1f499e7c069e459e178252722de29dea8c13bdbf768e110835bc3c8；當時側車 SHA-256 44478464581b37b3c4f67769725ddef02ba82b758ed68f22153c2915efd6a5bd。舊版 pin 為歷史；新問句需新音及驗證，不擴大舊決定。


### 清冊正常音訊資料（2026-12-21）

依固定製音清冊與程式、逐句文字／聲線／檔案 SHA，為七題 p1/p2 共14段補 `normal`／無音床；這是製作設定，不證聲學速度或聽感。初期費用新候選不以舊題級收件外推為使用者已採用；guarantor 待決與原稿、角色、音檔、schema3/revision 均保留。來源未逐句明示說話身分，未填 speaker；題前後／盲測、素材權利、圖鑑及 UI 待驗，不可發布。

[證據](reviewed-normal-integrated-2026-12-21/evidence.json) SHA `a8412b79b196a406301f1958dff1d9cf602d2a341b8871b57d3abe21f2e6ee03`；scene SHA `1c0d85325f0fd1f5cb697a22c6bfc62b72388c367ace64fe72ddb25f30594e6e`；sidecar SHA `b69d65300461fecccc2a7e1e5366b71d019ecc1b7be59b1a50d57c5972345866`。a2f8c9b 固定 validator 全部原音前／後 exit 1／1，79／51 項；先前 pin 與結果為歷史。
