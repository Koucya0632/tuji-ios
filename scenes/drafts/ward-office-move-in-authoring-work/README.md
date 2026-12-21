# ward-office-move-in：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成的可編輯 schema 4 工作稿（下文記錄本輪升版）；答前／答後、回應譯文、動作、畫面及完整受審資料保存在 `review-sidecar.json`，不得把側車當成題前內容。題級採用不推逐語聽審、正式 UI 或素材權利。

受審資料 SHA `9f7ed3338951a0bb50ac4b67657c0a2d4dc732428491228477c3c6498aee5f09`、12/07 原始收件 SHA `1295bbd3bafc52f40efa287b2f19369e398ec6fda2d72b2e422ff3c6d17331f6`、隔離 staging SHA `906d589403cdca5470241659524712319e70dda7f7af4b5880b1e6c14a900865`；6 題逐題核對題 ID、題版及來源。實景外層三語選項優先，歷史正選與來源證據範圍見側車及工作稿；權益沿隔離候選，仍待正式核定。move-05 國民健康保險三語說明修訂待用戶裁決；工作稿舊文僅歷史，不推定已加入或個人資格。

**以下為 12/18 回覆前歷史紀錄；現況見下方更新。** 工作稿中的待決題欄位是具標示的歷史內容，不能作產品定案；相關決議、衝突及完整後續紀錄見側車內逐題整理稿。`schemaVersion: 3`／`revision: 1` 只是目標格式與新場初始版本。title、summary 尚未填；部分題目補入 wordIds 工作候選，其餘未填；無足夠證據的問法 ID／role／speaker／speed／ambience／voice 不猜，已知文字、選項與答後保留。無口語回應的題目保留空回應；原題 ID 不變。題前不得提前展示答後個案，角色、動作、畫面、制度與 UI 時序仍須核定。

`audio-evidence.json` 固定 23 筆音軌文字、來源、可得聲線與 SHA，複製的工作包音檔以 bytes 核對，無播放、解碼或合成。未證聲線記 null，不以雜湊冒稱已聽審、授權或擴大免重聽。個別音檔若不在 staging，以實際來源路徑及同 SHA 原始檔核對；不改舊素材。

## 隔離純資料驗證

**以下為 12/18 回覆前歷史紀錄；現況見下方更新。** 在臨時目錄以 `ward-office-move-in.json` 和工作包音檔執行既有 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`，[補錄前歷史日誌](validator.log)有 45 行問題，驗證未通過；缺 title／summary／wordIds，以及部分問法 ID、角色／說話者／速度／音床／聲線或純動作回應等，逐項以日誌為準。不填假值、不改 guard；未驗 UI、音訊聽審／格式、素材權利、母語及盲測。

## 固定 SHA-256

- scene-working.json 歷史版 `94f95e389376fc00fff539eefe09f9f83e546275fe73e10f3bfc78f02e56f6bf`
- review-sidecar.json `3c0efcfd260ec0bf8b03bd9364fbaf16f954f0f65757ec0df4f81bc8a9d8750b`
- audio-evidence.json `f5727b43f09f270bcd985274a755233b149408a259aedc63f3a28c2add0799a4`
- validator.log（歷史） `41749a4128b90fcf290620830c077002e20d90020e75f68abf9456e27db13e66`

## 同版清冊聲線補齊（待獨審）

本次依逐題同版收件、文字、選用音檔 SHA 與固定製音清冊，補入 18 筆清冊記載聲線；逐筆來源及限制見[批次來源紀錄](../voice-manifest-batch-2026-12-17/README.md)。補欄前本場工作稿 SHA `82cf0019d8434a3fca53275cf56b09fa0da84865bebb5f5c853c414bf049223f` 為歷史版，先前獨審不自動涵蓋本次更動。重新隔離驗證仍有 45 行問題；輸出與補欄前相同不代表已通過。這一場已知 12 筆複習問法與首問法清冊聲線相同；若角色映射為 clerk／staff，現行規則要求不同聲線，正式角色、後續處理及實際聲音仍待核；未列入日誌者不能稱為已檢出。既有音訊證據檔是補欄前快照，新增證據以批次紀錄為準。未改音檔或題目 ID，未播放／解碼。

### 圖鑑詞條工作候選（待獨立複核）

本次於 2 題補入既有日本方向詞條；逐筆來源、原句和限制見[批次證據](../jp-wordids-batch-2026-12-17/evidence.json)。本次前 scene SHA `94f95e389376fc00fff539eefe09f9f83e546275fe73e10f3bfc78f02e56f6bf`，前版 `579962c9a8295d4fbe7073193a10b9b26c4818050e9f8cd0d1e5ad7cc3af485c`。既有日誌與舊審查僅適用歷史版本。以現行工作稿隔離重跑的[驗證日誌](validator-wordids-2026-12-17.log) SHA `bf9487afc68c2ed70f59e30c8469aa2d85ef7b95aa734667bbc6577756a5e27c`，exit 1，43 行，仍未通過。

詞義對應不等於用戶採用詞條，也不保證答前可見安全；僅作答後候選，工作包無法保證實際呈現時序，畫面、權利、母語、UI 和防洩答仍待驗。其他題未強配；本包不可發布。

### 原需求客群加標補齊（待獨立複核）

**以下為 12/18 回覆前歷史紀錄；現況見下方更新。** 依原需求第 133 行補入加標 `working-holiday`；主要客群及免費／永久會員權益未變。[逐場證據](../audience-entitlement-2026-12-17/evidence.json) SHA `ef390832f1540d19ef01846aeabd65d4b51dcdf07c3b0812f1d35587d65bafe5`；工作稿前版 SHA `579962c9a8295d4fbe7073193a10b9b26c4818050e9f8cd0d1e5ad7cc3af485c`，現行 `c3296890a04ca1347cd17ced23ca8bd880f8edd979141411c9dcb1d58c814513`。此前審核與驗證只適用各自固定的舊版本。現行[隔離驗證](validator-audience-2026-12-17.log) SHA `bf9487afc68c2ed70f59e30c8469aa2d85ef7b95aa734667bbc6577756a5e27c`，exit 1，43 行；原本各內容、音畫、權利與 UI 限制仍在，未發布。

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/1295bbd3bafc52f40efa287b2f19369e398ec6fda2d72b2e422ff3c6d17331f6.json)原 bytes SHA-256 `1295bbd3bafc52f40efa287b2f19369e398ec6fda2d72b2e422ff3c6d17331f6`；來源 `docs/content/scenes-three-audiences/jp-realistic-17-reviews-received-2026-12-07/originals/tuji-jp-ward-realistic-v3-review.json`。側車 6 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題摘要

使用者對[固定頁面](../calibration-titles-response-2026-12-18/README.md)回覆「沒有意見」，依頁面逐字填入適用語言；此回覆僅限該候選文案，不涵蓋題前顯示時序、防洩答、題目、素材、權利或 App。區役所與 IC 題前線索仍待驗。此前審查及驗證僅適用各自舊版本；修改前 SHA `c3296890a04ca1347cd17ced23ca8bd880f8edd979141411c9dcb1d58c814513`，當時 SHA `c9475ba4262597d502582f3e1ef45f1736a0a072b70c268e816c617f6902d328`（後續 p3 屬性更新見下文）；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `5a1e9ed109e3434e9cf07cb1db64f5a89abc5769a1eff70c1c75f395a123d902`，exit 1。不可發布，待獨立複核。

2026-12-18 核定混音與快速來源後補 6 段 p3 屬性；[證據](fast-calibration-evidence.json) SHA `8db6664c4b9ed14ecd136a16714d9e8365c9c0e0c13342caa440c5e09666055b`、場面 SHA `491162b2e8681f5708a83ce513828a894454edb5a7cddd381b417f477c5d5e52`；隔離 validator 前後 exit 1／1，仍不可發布。舊音與免重聽範圍保留，未播放或新增聽審。

版本綁定補核：當時 scene SHA `491162b2e8681f5708a83ce513828a894454edb5a7cddd381b417f477c5d5e52`（後續 p3 引用見下文）。移除固定證據所列 6 筆 p3 speed/ambience 可逐 bytes 還原先前 scene SHA `c9475ba4262597d502582f3e1ef45f1736a0a072b70c268e816c617f6902d328`；標題、用戶決議、詞條及其他欄位未變。p3 audio 欄仍未接，不代表播放或 App 可用。待獨立複核。

2026-12-18 補 6 段 p3 音檔引用，draft-p3 為新稿 ID 提案，role／speaker 未猜；[證據](cal-p3-audio-link-evidence.json) SHA `6b88bd7b3490905a355f5619bf376ae227a43f36a394bc43922abaa4691afb7b`，scene SHA `82b2b1c90d8dc55d24f2d42fe3e530af9dad4738acea11bd6541fb6a041285da`。移除本輪 p3 id/audio 可逐 bytes 還原前版；[驗證前](validator-cal-p3-before.log) exit 1、[驗證後](validator-cal-p3-after.log) exit 1；仍不可發布，盲測／權利／進度與 App 待驗。

2026-12-18 依固定選用清冊逐題逐字／聲線／bytes 核對，補 12 段 p1/p2 提案 ID 與 audio，role/speaker 未猜；[證據](p12-audio-selection-evidence.json) SHA `eb76c4f10a6a2621b49f3d6334f97247bc95877fa4fffaf21dfb1263c579e654`，場面 SHA `2b669c45b867aebae9122f79a11de8c67535b111941d08ce4449ba9fc6fc8685`。移除本輪 id/audio 可逐 bytes 還原前版；驗證前後 exit 1／1，仍不可發布。原音與用戶決議保留。

### 12/18 五段回應音源候選

當時工作稿 SHA `f28aa17c1fd364cee287d71d794815f12dbd3d5d22c40c5224a122af2ecc52c2`：move-01、02、04、05、06 的回應文字與固定原生候選和原始 audio-v3 清冊同題逐字一致，依已記錄聲線及音檔 SHA 補入回應引用；原檔保留，move-03 空回應不猜。[逐題來源與版本證據](response-links-evidence-2026-12-18.json)記錄前稿 SHA `2b669c45b867aebae9122f79a11de8c67535b111941d08ce4449ba9fc6fc8685`，移除五題新增的 audio／voice 可還原備份，其餘欄位與決議不變。原側車的 staging SHA 指歷史來源而非現行場面 pin，側車保留原樣；不擴大既有題級與標題摘要決議。

隔離 validator 前後均 exit 1、83 行輸出相同，未完成問題仍待處理。此為待獨立複核候選，音訊最終選用、聽感、母語、權利、回應時序與 App 均未驗；本次未播放或生成音訊。

區役所三題首練／複習為內容部新提案，不是來源標記，其他題目排除；見 `role-proposal-evidence-2026-12-18.json` SHA-256 a76eeb29f9acc3dbecf65c5cb06f991e19412c64548a8e4b8431042076924e17，側車 SHA-256 3a87b6a5d5602e2bc1d885ce1a85c9a2390080edfffc0766ba040bb0b97ce1e7。可反向還原，母語、聽審與正式 App 未驗。

p1 清晰度與首練適用性未逐段聽審；安排非原始採用事實，語用與母語待核。

11 題用戶建議決定的當時主稿版本見 `../eleven-decisions-main-integration-2026-12-18/evidence.json` SHA-256 fee2453dd1f499e7c069e459e178252722de29dea8c13bdbf768e110835bc3c8；當時側車 SHA-256 f0f0e0ef4db59a7b17ff3cc10298a19a7fef74d06a5a4eade643b490d043f67e。舊版 pin 為歷史；新問句需新音及驗證，不擴大舊決定。

ward-office-move-in 一題首練／複習為內容部新提案，不是來源標記，其他題沿用既有狀態；見 `accepted-content-role-evidence-2026-12-18.json` SHA-256 96fa5087a411bdd2eebff032dbbc788711e0fd647d3708fea903e36fbf86b2b3，側車 SHA-256 3a87b6a5d5602e2bc1d885ce1a85c9a2390080edfffc0766ba040bb0b97ce1e7。可反向還原，母語、聽審與正式 App 未驗。

題前已指定新宿，三句均指轉入；p2 明說新宿而其他兩句未重述，語用待母語核。 p1 清晰及首練適用性未逐段聽審，非用戶指定排序，母語與權利/App 待核。

## 2026-12-21 區役所窗口角色及正常音訊資料

當時工作稿 SHA `7f2d5c625385c50930e87f6cfb0b2820023c7e1a1cff5a7998e8a5eb73714128`（歷史 `2846cc6b6f48ca3482297675b6b3c9a59ab73393e52905eae7ecdc096ca190fd`），schema 3/revision 不變；同版來源六題皆為區役所窗口，18句標既有 staff。12段 p1/p2 依固定清冊記載補 normal／無音床，move-02 兩句為已採讀音修訂乾聲；p3 原樣，move-02/05 的首練／複習角色未猜。來源文字、最新制度說明與選項 ID 不改；音訊請求與製作紀錄非新聽審或聲學測量。

[逐句證據](reviewed-staff-normal-integrated-2026-12-21/evidence.json) SHA `ff03faffd853dbce4cb8e3604712a071b471759e2ff0ba448885a2e462e4b682`；側車現行 SHA `e85f45bad7213ff99a421a0b7941087f57387924c9736abae3650d6691d628ab`。舊稿、側車、README、46 音檔 bytes 均保留；原題級收件不擴為角色、聲音、UI 或權利採用。固定 e227 validator 全部音檔、無詞表前 59／後 25 項，均 exit 1；仍不可發布，時序、ID/進度、權利及 App 均待審，未播或解碼音訊。

## 2026-12-22 新住址題答後動作（待獨立審查）

move-03 的三語 `response.action` 逐字取同版受審唯一正選「填寫新住址／填写新住址／Write your new address」；原場面其他欄位、46 個音檔與側車未改，schema 由 3 升至 4、revision 保持 1。動作是答後呈現的描述，不表示實際填寫或提交；原側車中的虛構地址、表格及答後例子沒有因此自動實作。不可於題前顯示動作；雙端實際時序、讀屏、跳題及整合尚待驗，schema4 載入閘仍關閉。使用者題級原收件不因此擴大為 UI、素材權利或發布通過。

[證據與驗證](reviewed-address-action-2026-12-22/evidence.json) SHA `52d99ad68d5b1db05509ae17d2f2a1fff5d1b72b4018577928383e9d6990b7cf`，前稿 SHA `7f2d5c625385c50930e87f6cfb0b2820023c7e1a1cff5a7998e8a5eb73714128`，本版 `aa2739e492f83eb2adb873d87d5ef93e14de2d8bd2ded6a0675f10bba1ada1e8`；此前側車、validator 與 verifier 固定舊版，非本版審核。固定 e227 validator 的前後結果皆 exit 1，日誌分別 26／25 行（含 exit 行），仍不可發布。`verify.py` 以固定歷史收件、唯一正選、三語、反向還原及音檔 SHA 核對，並重跑 validator；不播放或解碼音檔。
