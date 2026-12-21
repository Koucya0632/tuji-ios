# shift-requests：結構化內容工作包

**現行狀態：schema 4 工作稿已加入 18 句來源主管角色及 12 組語速／音床資料；無聲畫面題未完成，詳見文末。**

**以下兩段為角色合流前的歷史說明。**

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為可編輯未完成 schema 3 稿；題前／答後、原版本、回應譯文、畫面與動作保存在 `review-sidecar.json`，不可直接拿整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定同版受審資料 SHA `d868a49d09462e05fbbb817fbffddd818ba9113a2f91513997c5de5a8666c9a0`；隔離來源候選 SHA `e17fa3e07def37b6c515adca26579f596d3caff7fa23139317c2621921162768`。本包有 7 題，逐題對照原收件及來源版本；外層受審三語選項優先，歷史 ID 和新賦 ID 不混同，題目 ID 不變。submit、cover、phone 為內容部新賦 ID，非歷史 ID 或用戶審過 ID；read-roster 無聲畫面各版與穩定位置留側車，不假設真實提交或改班完成。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅為目標格式及新場初版，不代表可發布。未填 title、summary、wordIds 與無證據的問法 ID／role／speaker／speed／ambience／voice；無聲畫面題完整原資料及版位保留側車而不造可執行畫面。目標客群及權益沿既有隔離候選，仍須核定；畫面、回應與動作時序、素材權利、防洩答和 UI 實測未通過或未驗。

`audio-evidence.json` 固定 24 筆有聲音軌的來源、文字、可得聲線與 SHA；工作檔只核對 bytes 並複製，不播放、解碼或生成。未證聲線記 null，不以雜湊冒稱已聽審、授權或擴大免重聽；無聲題不製造音檔。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 在臨時目錄以 `shift-requests.json` 和工作包音檔執行既有 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`，[完整日誌](validator.log)有 50 行問題，未通過；包括 title／summary／wordIds，以及部分未證問法欄、無聲畫面、角色或純動作回應等。逐項依日誌，不放寬 guard；因先行欄位缺失而未觸發的檢查不等於通過。母語、權利、盲測和正式 UI 均待核。

## 固定 SHA-256

- scene-working.json `ba446a170bdfd345a7658880beedb9309623362befbaae0caae930e462aa93a3`
- review-sidecar.json `e62e362addc09b3180798dee378dc670f0ccb71c3b24f797659c70b9e4b758ca`
- audio-evidence.json `6249093c9fbda36e8d82f05bd5c23e8e747b8adbdb465b28d3cbd834ebdb78fd`
- validator.log `86ab54cca27db16cadcd9ba16db86a99c6ab624fc5a80d0acd2f15d49e1abe98`

## 同版清冊聲線補齊（待獨審）

本次依逐題同版收件、文字、選用音檔 SHA 與固定製音清冊，補入 18 筆清冊記載聲線；逐筆來源及限制見[批次來源紀錄](../voice-manifest-batch-2026-12-17/README.md)。補欄前本場工作稿 SHA `59c2f261bd0b440942dbc1d4049b628ca8466bf255e988dae361f03b347ceab5` 為歷史版，先前獨審不自動涵蓋本次更動。重新隔離驗證仍有 50 行問題；輸出與補欄前相同不代表已通過。這一場已知 12 筆複習問法與首問法清冊聲線相同；若角色映射為 clerk／staff，現行規則要求不同聲線，正式角色、後續處理及實際聲音仍待核；未列入日誌者不能稱為已檢出。既有音訊證據檔是補欄前快照，新增證據以批次紀錄為準。未改音檔或題目 ID，未播放／解碼。

### 原需求客群加標補齊（待獨立複核）

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 依原需求第 150 行補入加標 `student`；主要客群及免費／永久會員權益未變。[逐場證據](../audience-entitlement-2026-12-17/evidence.json) SHA `ef390832f1540d19ef01846aeabd65d4b51dcdf07c3b0812f1d35587d65bafe5`；工作稿前版 SHA `ba446a170bdfd345a7658880beedb9309623362befbaae0caae930e462aa93a3`，現行 `c353cf5275ec89dde42ceda86d6767d133c27f8682c0bab36e943d638583194e`。此前審核與驗證只適用各自固定的舊版本。現行[隔離驗證](validator-audience-2026-12-17.log) SHA `86ab54cca27db16cadcd9ba16db86a99c6ab624fc5a80d0acd2f15d49e1abe98`，exit 1，50 行；原本各內容、音畫、權利與 UI 限制仍在，未發布。

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/96eedce7cea5adb8946e9338c43387149f8cab52f08f3c79a24bfa87c7c1e324.json)原 bytes SHA-256 `96eedce7cea5adb8946e9338c43387149f8cab52f08f3c79a24bfa87c7c1e324`；來源 `docs/content/scenes-three-audiences/jp-realistic-17-reviews-received-2026-12-07/originals/tuji-jp-shift-requests-realistic-v1-review.json`。側車 7 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `c353cf5275ec89dde42ceda86d6767d133c27f8682c0bab36e943d638583194e`，現行 SHA `f84fd78a5686af62f36675936707273a3df58152e3c47306499fa6e0f6a7d8cb`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `f0f8adbacbd0f3e4b36936b2063c9fd7a2a19101aecd817e66fb0805e6d8c1d0`，exit 1。不可發布，仍須獨立複核。

2026-12-18 補充逐語標題／摘要線索：見[側車](review-sidecar.json)；僅記唯一正選主題的靜態建議，盲測與實際時序待驗。前側車 SHA `e62e362addc09b3180798dee378dc670f0ccb71c3b24f797659c70b9e4b758ca`、本版 SHA `c29bc4aa173652026eb55d6f05a482024a7390b56fe37f10202ba5f173b8d705`（此為前版，見下方修正）；待獨立審查。既有必要安全與加價顯示不變。

獨審修正：shift-requests.advance 改列可能主題線索，不能證明唯一揭答；保守題前限制及盲測待驗，並非 App 時序決定。側車前版 SHA `c29bc4aa173652026eb55d6f05a482024a7390b56fe37f10202ba5f173b8d705`、現行 SHA `fa11822553eacb5746d131319364db49d72e9e3a4a52d86f8a2af08dd4d723b9`，待原審複核。

2026-12-18 補 18 筆問法 role／音軌；draft-p ID 為新稿提案，非歷史 ID；逐筆來源見[證據](role-audio-batch-evidence.json) SHA `bd382a6793eb0bb804afc79c6ed089c6be57d090bc52da9f678010a1ccc15ec3`，場面 SHA `d91924d0134df671df202150b9f4709ecf2748ffdbd12c53a3775cd5e56a8349`。前後隔離 validator exit 1／1（[前](validator-role-audio-batch-before.log)、[後](validator-role-audio-batch-after.log)），權利、母語、進度與 App 待驗，不可發布。

2026-12-18 依固定 v4 聲線及 fast-mix-v5 字面、聲線、音床與 bytes 逐題核對，補 6 筆 p3 speed／ambience；[證據](fast-mix-evidence-2026-12-18.json) SHA `6bbdbe6a7d668ab4f2124926ec38891b9cce3298bea859ec786591b7a90d838b`、scene SHA `ac4e5b77a89d0b359452b62aebc244dc567072c2c247b0f14eb416fb8cef53e7`。隔離 validator 前後 exit 1／1，仍不可發布；未證聽審、權利、母語或 App。

2026-12-18 為 phone 題另製[電話聯絡詞條文字候選](contact-by-phone-atlas-text-candidate-2026-12-18.json)，SHA `32cfd38b1216eb151c418cb097201fa968e35c7ff9534fdb35e3196726713ad4`；對應電話聯絡行為而非電話機，僅答後候選。有限快照詞形查重、母語／程度／圖音／權利及 App 均待核，未發布。


回應音檔接線（主稿）：6 題以固定清冊同題逐字、聲線及 bytes SHA 綁定；前版 ac4e5b77a89d0b359452b62aebc244dc567072c2c247b0f14eb416fb8cef53e7，現版 c80fc83ed1506963eb37979d44429b868132ac0252e9cb5a21d8b17171a49cc6。詳見 `response-audio-link-2026-12-18-evidence.json`；前後隔離驗證仍為 exit 1/1。既有版本及其 pin 為歷史；此接線不代表聽審、權利、角色或正式發布通過。

回應接線後版本重綁：`response-audio-final-rebind-2026-12-18.json`（SHA-256 2750fd609c14ecdd7c9b9e42e2a16fde7dc8dd141ad0fb3bcc14ae3a65a0a78a）；側車 `review-sidecar.json` SHA-256 e22ef5f8e90ac0010c558e8b88dcee50955099366961c50a1f0e3365314aab8a。證據逐版可反向還原至先前 scene SHA；舊證據與側車原 pin 均保留為歷史，主稿與已接受 p2 副本差異詳見該證據。不擴大既有採用。

## 2026-12-21 角色與來源語速資料整合

現行工作稿 SHA `1395016560b413dbb51e72a9a43eeb9e43cb0144177272fe87cc2cf04c5ef6ab`（歷史 `c80fc83ed1506963eb37979d44429b868132ac0252e9cb5a21d8b17171a49cc6`），schema 4、revision 不變；來源六題主管對應 18 manager；第七題無問法的畫面資料原樣保留。12 段 p1/p2 補 normal／無音床，依固定製音清冊與產製程式，並非聽感或實測速度；既有 p3 不改。舊稿、側車、README 與 48 個既有音檔 SHA 固定於[證據包](reviewed-roles-metadata-integrated-2026-12-21/evidence.json)（SHA `5be7ce79a317d790058da461c9c1906b0a84cd6880b76c9e4effb711e84540ef`），側車現行 SHA `20d60a90d454db07b686222694bb3169f9ad2ef3b6532a594b974fd116c5c1ba`。歷史題級收件不自動擴及新版角色、聲音或 UI。

固定 e2272e6 驗證器於全部舊音及未提供詞表下，前 54／後 12 項，均 exit 1；此為不可發布工作稿，角色顯示時序、題前洩答、詞條、權利與進度待驗，不表示真實動作完成。原音未播放或解碼。
