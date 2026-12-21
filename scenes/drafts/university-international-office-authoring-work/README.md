# university-international-office：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成的可編輯 schema 3 工作稿；答前／答後、回應譯文、動作、畫面及完整受審資料保存在 `review-sidecar.json`，不得把側車當成題前內容。題級採用不推逐語聽審、正式 UI 或素材權利。

受審資料 SHA `35c73a6ef4e62d0caee7296044c87473722e00bc9a472fa9b6cd1c9aff34b42b`、12/07 原始收件 SHA `8d27a0db2c80cdbe26947bd790c5eac1347f2223cb74f7c032ae96719425a44d`、隔離 staging SHA `a5b8b3be059db7e98174d62a7a47080d3f6197d024fe4858e973d9e3c14f5ed8`；6 題逐題核對題 ID、題版及來源。實景外層三語選項優先，歷史正選與來源證據範圍見側車及工作稿；權益沿隔離候選，仍待正式核定。虛構大學報到、學生證與保險不能推定個案資格或制度。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 工作稿中的待決題欄位是具標示的歷史內容，不能作產品定案；相關決議、衝突及完整後續紀錄見側車內逐題整理稿。`schemaVersion: 3`／`revision: 1` 只是目標格式與新場初始版本。未填待核 title、summary、wordIds；無足夠證據的問法 ID／role／speaker／speed／ambience／voice 不猜，已知文字、選項與答後保留。無口語回應的題目保留空回應；原題 ID 不變。題前不得提前展示答後個案，角色、動作、畫面、制度與 UI 時序仍須核定。

`audio-evidence.json` 固定 23 筆音軌文字、來源、可得聲線與 SHA，複製的工作包音檔以 bytes 核對，無播放、解碼或合成。未證聲線記 null，不以雜湊冒稱已聽審、授權或擴大免重聽。個別音檔若不在 staging，以實際來源路徑及同 SHA 原始檔核對；不改舊素材。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 在臨時目錄以 `university-international-office.json` 和工作包音檔執行既有 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`，[完整日誌](validator.log)有 72 行問題，驗證未通過；缺 title／summary／wordIds，以及部分問法 ID、角色／說話者／速度／音床／聲線或純動作回應等，逐項以日誌為準。不填假值、不改 guard；未驗 UI、音訊聽審／格式、素材權利、母語及盲測。

## 固定 SHA-256

- scene-working.json 歷史版 `10e41f7d3dbe9a6c04a05935338b41481123b4aa33834ce6b88c5b3c9051f01b`
- review-sidecar.json `f4caccd896fedbae105ae5ee1c38d36ea7ff38c50afc68cf2429fa75ca9e7d06`
- audio-evidence.json `e7b023d5d1539183b950fe3f12cd85e74b55987b260c0b5b3e50915c7ee083ac`
- validator.log `4ebca09036e19a9ee96a05fb83025a09461f02b2469c88ba202ec6b172cf3a55`

## 同版清冊聲線補齊（待獨審）

本次依逐題同版收件、文字、選用音檔 SHA 與固定製音清冊，補入 6 筆清冊記載聲線；逐筆來源及限制見[批次來源紀錄](../voice-manifest-batch-2026-12-17/README.md)。補欄前本場工作稿 SHA `8f86c5ecf008338e2c5ba8f80a5c1a97ca48b566c4c02461cc8244c4db4b69c5` 為歷史版，先前獨審不自動涵蓋本次更動。重新隔離驗證仍有 72 行問題；輸出與補欄前相同不代表已通過。這一場已知 10 筆複習問法與首問法清冊聲線相同；若角色映射為 clerk／staff，現行規則要求不同聲線，正式角色、後續處理及實際聲音仍待核；未列入日誌者不能稱為已檢出。既有音訊證據檔是補欄前快照，新增證據以批次紀錄為準。未改音檔或題目 ID，未播放／解碼。

### 既有清冊聲線補錄（待獨立複核）

此前缺口以同題逐字、同版題級收件、選用音檔 bytes SHA 與製音清冊核對後，補入 3 筆清冊所記聲線；[逐筆證據](../voice-unmatched-16-2026-12-17/evidence.json) SHA `d203c7f8deb6b0da66a857e4fdaa2d7db5d8856fbc803bc9ead7826d1698a58e`。修改前場面 SHA `10e41f7d3dbe9a6c04a05935338b41481123b4aa33834ce6b88c5b3c9051f01b`，現行 `7a5985caec58c548c30f233893eac326f68ac6d4f42cbe227ca9ffd57622b478`。先前各驗證與審查為各自固定的歷史版本；現行[隔離日誌](validator-voice-unmatched-2026-12-17.log) SHA `4ebca09036e19a9ee96a05fb83025a09461f02b2469c88ba202ec6b172cf3a55`，exit 1、72 行，仍未通過。

相同首問／複習聲線的已知紀錄逐筆列於證據（本場 12 筆，須依正式角色判定規則適用）；日誌未列不代表已通過。來源清冊候選狀態、音訊聽審及權利未因此變更。海灘及其他待決不受此更動；不可發布。

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/8d27a0db2c80cdbe26947bd790c5eac1347f2223cb74f7c032ae96719425a44d.json)原 bytes SHA-256 `8d27a0db2c80cdbe26947bd790c5eac1347f2223cb74f7c032ae96719425a44d`；來源 `docs/content/scenes-three-audiences/jp-realistic-17-reviews-received-2026-12-07/originals/tuji-jp-university-office-realistic-v2-review.json`。側車 6 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `7a5985caec58c548c30f233893eac326f68ac6d4f42cbe227ca9ffd57622b478`，現行 SHA `62eaa652a0140bddcffa4de6f9c7bfc8f099558400cd04c0f0dcc0bf392c4831`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `a4022e750481b97f24d2e344b2af457cc2e831236ee2740cf79521d4f13554a0`，exit 1。不可發布，仍須獨立複核。

2026-12-18 填入既有日本詞庫精確詞頭，逐題來源與使用限制見[證據](wordids-jp-exact-2026-12-18.json) SHA `ef45dde7d010caae601a2bd121a213c2bde931a0381299b21ce28f5ae6899c88`；工作稿前 SHA `62eaa652a0140bddcffa4de6f9c7bfc8f099558400cd04c0f0dcc0bf392c4831`、現行 SHA `ac960feae5fea12a7ab015d435a52d3242481ef54fb3b3e64dd3ed4b16be234c`。[前驗證](validator-jp-wordids-before-2026-12-18.log) exit 1、[後驗證](validator-jp-wordids-after-2026-12-18.log) exit 1；僅答後候選，防洩答、權利及 App 仍待驗，不可發布。

2026-12-18 university-international-office-authoring-work：依固定製音清冊、逐題稿與選用音檔字詞、聲線、bytes SHA 補 6 個 id/audio，role/speaker 未猜；證據 `scenes/drafts/university-international-office-authoring-work/student-audio-link-evidence.json` SHA `5475107dcca84fa0bd767d7dd88eb881e5713ab302562237abc57fb438147851`；工作稿 SHA `25db15382f0711f906a66ded26f7cfd96933895fce845ce711e6188a0dc9cabe`，前後 validator exit 1/1，待獨審不可發布。

2026-12-18 university-international-office-authoring-work 依 media-v1 同題逐字、voice、加速、乾音／音床／混音 bytes 補 5 筆 p3 speed/ambience；證據 `scenes/drafts/university-international-office-authoring-work/student-fast-evidence.json` SHA `be618f72f26c67bbbde74cd3db195a3192f0a8fc55d20491dbf6a44829e3a4c3`、scene SHA `9e17649e2a530b1d054070c0030ad139edf756b8aece8ad5fcdb926ba4e60a7a`；前後 validator exit 1/1。未證聽審／權利或 App，仍不可發布。

2026-12-18 p3 屬性後版本綁定：
- university-international-office-authoring-work：scene `9e17649e2a530b1d054070c0030ad139edf756b8aece8ad5fcdb926ba4e60a7a`；[可逆綁定](student-fast-rebind-evidence.json) SHA `a3f083be49448cbe22c74f64931f0346fe735be1b47595f81c051c2f3635e969`。
歷史證據保留原版；獨立 p2 決定不外推其他音訊。母語、權利、盲測及 App 未驗。


## 2026-12-18 原始 p3 混音引用

前版工作稿 SHA `9e17649e2a530b1d054070c0030ad139edf756b8aece8ad5fcdb926ba4e60a7a` 為歷史，現行 SHA `fffa42d0d2b51eeccf7ceca105f2f18f747c65ac55b8f30f5ae866019e95d6e4`。[來源證據](p3-source-link-evidence-2026-12-18.json) 與[前版重綁](p3-source-prior-rebinding-2026-12-18.json) 核對文字與清冊及實際音檔；新增 ID 為工作稿提案，不證歷史進度相容。原收件/原音保留，未播放、解碼或生成，聽審、權利及 App 驗證仍待完成。

2026-12-18 university-international-office-authoring-work 根據同題修音清冊逐字／voice／選用 bytes 補 2 段 id/audio，提案 ID 不當歷史 ID，role/speaker 未猜。證據 `scenes/drafts/university-international-office-authoring-work/pronunciation-audio-link-evidence.json` SHA `bbd995996490f88981637c293acb6544f826422416e18687acf133326cce3d2d`，scene SHA `055a7b6461e60dd229fd73535340e82d9d106232a635dc7c9b64f332b5edaba5`；前後 validator exit 1/1，仍不可發布。


回應音檔接線（主稿）：5 題以固定清冊同題逐字、聲線及 bytes SHA 綁定；前版 055a7b6461e60dd229fd73535340e82d9d106232a635dc7c9b64f332b5edaba5，現版 1d24c6c72a3bde079284ac75a046637633b31891f8a7ff7647bc7be84e90e0cb。詳見 `response-audio-link-2026-12-18-evidence.json`；前後隔離驗證仍為 exit 1/1。既有版本及其 pin 為歷史；此接線不代表聽審、權利、角色或正式發布通過。

回應接線後版本重綁：`response-audio-final-rebind-2026-12-18.json`（SHA-256 dcd60c6ec51843c482c1bb90d45fc936cd0e8f8f99de83575934fddfb4a9ca0a）；側車 `review-sidecar.json` SHA-256 ccaea242b70cc0b0ed9911b8a546b773c78f6f1fa9e915416da8e234da5495a5。證據逐版可反向還原至先前 scene SHA；舊證據與側車原 pin 均保留為歷史，主稿與已接受 p2 副本差異詳見該證據。不擴大既有採用。

university-international-office 三題首練／複習為內容部新提案，不是來源標記，部分題目排除；見 `role-proposal-evidence-2026-12-18.json` SHA-256 9db1a8ffbb389425aae7848265db7384685d75ea2663affc2b75e88295f91f57，側車 SHA-256 8ec1ad48c9f2081a3951bd8cc4f9dde5dca21b8293f04d8a2f3dbc9979c5044c。可反向還原，母語、聽審與正式 App 未驗。

p1 實際清晰度與首練適用性未逐段聽審，非原始採用事實；語用與母語待核。

獨立複核後移除 university-international-office.photo 的角色提案，相關前提仍待確認；其餘三題保留。

11 題用戶建議決定的現行主稿版本見 `../eleven-decisions-main-integration-2026-12-18/evidence.json` SHA-256 fee2453dd1f499e7c069e459e178252722de29dea8c13bdbf768e110835bc3c8；側車現行 SHA-256 9cb32db42e43e4f0a0f3b1ca2c68b3ab8b09f0c714636e945853970bcbe33d51。舊版 pin 為歷史；新問句需新音及驗證，不擴大舊決定。

university-international-office 一題首練／複習為內容部新提案，不是來源標記，其他題沿用既有狀態；見 `accepted-content-role-evidence-2026-12-18.json` SHA-256 2a6eeb0c66470698954fa1c1a01bafe197e7e58260ca1340e39ca4c3e9269b68，側車 SHA-256 8ec1ad48c9f2081a3951bd8cc4f9dde5dca21b8293f04d8a2f3dbc9979c5044c。可反向還原，母語、聽審與正式 App 未驗。

三句均請交學生證用照片；p3 禮貌省略動詞，語用待母語核。 p1 清晰及首練適用性未逐段聽審，非用戶指定排序，母語與權利/App 待核。


### 職員角色與來源速度資料（2026-12-21）

四題題前明示職員，12 句填入 `staff`；photo／orientation 前提未明示說話者，保持未填。六題 p1/p2 共 12 段依固定 student-media 或 pronunciation 清冊與產製程式記 `normal`／無音床，為來源記錄而非實際聽感。問法、題目 ID、原音及其他決定不變；schema 3／revision 不變。題級收件不擴及逐欄角色、音權、盲測或 UI，仍不可發布。

[限定證據](reviewed-staff-normal-integrated-2026-12-21/evidence.json) SHA `4e022a01ae84ac40821e60c7040d79ed735495d70fe46d85edc6117ccf276af1`；前 scene `d607cfa745c1982f77c2bb5e976952da2a2048b4a229ca51fb4eedcafcdeeaa1`、現 scene `45498c4fb545fd9e11d7abfac40571f753aea63e40e6c33f4b313907c68509d8`、前側車 `8ec1ad48c9f2081a3951bd8cc4f9dde5dca21b8293f04d8a2f3dbc9979c5044c`、現側車 `e3a5d4bfb84952c2df48e86fec91f12f6882d8ad38ff32b57b2125ac10b4fd52`。固定 07424b1 驗證器、完整現有音檔，前／後均 exit 1，分別 59／29 項；舊審核／日誌僅適用原版本。
