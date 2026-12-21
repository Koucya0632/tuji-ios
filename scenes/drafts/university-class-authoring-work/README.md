# university-class：結構化內容工作包

**現行狀態：schema 4 工作稿含講義、翻頁和兩人一組答後動作；仍不可發布，詳見文末。**

**以下為合流前的歷史說明。**

**不可發布、含答案、非盲測；待獨立審查。** 早期 `scene-working.json` 為未完成的 schema 3 工作稿；現為 schema 4，見文末。答前／答後、回應譯文、動作、視覺及完整已審資料保存在 `review-sidecar.json`，不得把全部側車當作題前內容。題級採用不推逐語聽審、正式 UI 或素材權利。

受審資料 SHA `5bd1c8d079137347ab52b9ba4de3861770301a1e884be928996722e7100b7b0b`，12/07 原始收件 SHA `eaded8975e966162e02ef19b55d88066d054f039a7e53eceda37a8a808f61fb4`，隔離 staging SHA `feda9dadb363d055b261070cc0f66068bad825965201125ae58a129d678ac91d`；本包逐題核對題 ID、來源與題版，6 題對上。逐題選項優先受審外層；銀行、診所及課堂的歷史正選採 `jp-student-correct-id-evidence-2026-12-17.json` 的有限來源對照，診所三題例外依新賦提案。教師角色與分組／繳交等行動待 UI 契約核實，不推定實際操作完成。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 目標格式 `schemaVersion: 3`、新場面初始 `revision: 1` 不表示可發布；目的地、客群、權益沿既有隔離 staging，待正式來源與權益核定。title、summary 尚未填；部分題目補入 wordIds 工作候選，其餘未填；無足夠證據的問法 ID／role／speaker／speed／ambience／voice 不猜，已知文字、選項、正選及答後解說保留。某些無口語回應題保留空回應，不虛構回應；原題 ID 不變。題前不得展示答案及答後個案，角色、動作、畫面、制度與實際 UI 時序仍須核定。

`audio-evidence.json` 固定 21 筆同版音軌的文字、來源路徑、可得候選聲線與 SHA，複製的工作包音檔以 bytes 核對，無播放、解碼或合成。未證聲線即 null，不以雜湊冒稱已聽審、已授權或擴大免重聽。歷史內部資料、候選與使用者採用範圍不得混用。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 臨時目錄以 `university-class.json` 和工作包音檔執行既有 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`，[補錄前歷史日誌](validator.log)有 56 行問題，驗證未通過，涵蓋 title／summary／wordIds、部分問法 ID、角色／說話者／速度／音床／聲線與純動作回應等；逐項以日誌為準。不填假值、不改 guard；未驗 UI、音訊聽審／格式、素材權利、母語及盲測。

## 固定 SHA-256

- scene-working.json 歷史版 `ca31fe82ea7e7c4d93092f9103ade00b96001d1b3d79174b70e9457c98e801d7`
- review-sidecar.json `46c29dc8c82c0458024c18a884e7dbd8ed793892af6f18ba196b867967cd4326`
- audio-evidence.json `fbe0640461afda0255eb98a934d11428639044b10b5177009a6be880f3b278a9`
- validator.log（歷史） `6b8969689b338218e7943915de0e87ad2dbe8e56b0193b512ab60302481dbfb6`

## 同版清冊聲線補齊（待獨審）

本次依逐題同版收件、文字、選用音檔 SHA 與固定製音清冊，補入 15 筆清冊記載聲線；逐筆來源及限制見[批次來源紀錄](../voice-manifest-batch-2026-12-17/README.md)。補欄前本場工作稿 SHA `0207d7f7b1b152e8c7cd88296292b756c1db615f9e5d51505c3ca3de8abc40dc` 為歷史版，先前獨審不自動涵蓋本次更動。重新隔離驗證仍有 56 行問題；輸出與補欄前相同不代表已通過。這一場已知 12 筆複習問法與首問法清冊聲線相同；若角色映射為 clerk／staff，現行規則要求不同聲線，正式角色、後續處理及實際聲音仍待核；未列入日誌者不能稱為已檢出。既有音訊證據檔是補欄前快照，新增證據以批次紀錄為準。未改音檔或題目 ID，未播放／解碼。

### 圖鑑詞條工作候選（待獨立複核）

本次於 1 題補入既有日本方向詞條；逐筆來源、原句和限制見[批次證據](../jp-wordids-batch-2026-12-17/evidence.json)。本次前 scene SHA `ca31fe82ea7e7c4d93092f9103ade00b96001d1b3d79174b70e9457c98e801d7`，該輪歷史版 `579fbf27a1588de6261c0fee326071583abf7172605ffbe4bd1e2063d8539d38`。既有日誌與舊審查僅適用歷史版本。以該輪工作稿隔離重跑的[驗證日誌](validator-wordids-2026-12-17.log) SHA `d4a7fd86df213605fc849325920fa5a1ec040d1894cdb10663008776b54ae7e8`，exit 1，55 行，仍未通過。

詞義對應不等於用戶採用詞條，也不保證答前可見安全；僅作答後候選，工作包無法保證實際呈現時序，畫面、權利、母語、UI 和防洩答仍待驗。其他題未強配；本包不可發布。

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/eaded8975e966162e02ef19b55d88066d054f039a7e53eceda37a8a808f61fb4.json)原 bytes SHA-256 `eaded8975e966162e02ef19b55d88066d054f039a7e53eceda37a8a808f61fb4`；來源 `docs/content/scenes-three-audiences/jp-realistic-17-reviews-received-2026-12-07/originals/tuji-jp-university-class-realistic-v3-review.json`。側車 6 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `579fbf27a1588de6261c0fee326071583abf7172605ffbe4bd1e2063d8539d38`，該輪歷史 SHA `6bddc53abf013cedc31ec4ce7eaa1082f08411372a7c547332f46e62a1a1f4f6`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `9bb2dc255e55dcc96c796ea45dfec79cdea1b954bd590290de09d497e3ff0617`，exit 1。不可發布，仍須獨立複核。

2026-12-18 依使用者授權按內容建議處理：page 第三句保留「教科書の十二ページを開きましょう。」，[替代候選](page-phrasing-alternative-2026-12-18.json) SHA `7446dd73410f93e31b9be54ab210e3c05be6087fce33c7d89eba680dfe44353b` 未採用。課堂邀請語氣與正選未證矛盾，母語及情境仍待審；原稿及原音不變，未擴大音訊或 App 驗收。

2026-12-18 university-class-authoring-work：依固定製音清冊、逐題稿與選用音檔字詞、聲線、bytes SHA 補 15 個 id/audio，role/speaker 未猜；證據 `scenes/drafts/university-class-authoring-work/student-audio-link-evidence.json` SHA `bf1b394c27721d624cefcd1303c9239e3db8265d15ec43644afa836554635f32`；工作稿 SHA `cca21845c18c75d01a17a44a6f478d6e4a311754471d6d9d6d28cf4ce823e1fd`，前後 validator exit 1/1，待獨審不可發布。

2026-12-18 university-class-authoring-work 依 media-v1 同題逐字、voice、加速、乾音／音床／混音 bytes 補 6 筆 p3 speed/ambience；證據 `scenes/drafts/university-class-authoring-work/student-fast-evidence.json` SHA `e666c745097b52fc7b1f421eca6066eb1b3915af04e704d81229411ba0bfe1d6`、scene SHA `17b5b8a9fdb907042900e1794f8350b05771c1e1748ce30c383cbab41befdf05`；前後 validator exit 1/1。未證聽審／權利或 App，仍不可發布。

2026-12-18 p3 屬性後版本綁定：
- university-class-authoring-work：scene `17b5b8a9fdb907042900e1794f8350b05771c1e1748ce30c383cbab41befdf05`；[可逆綁定](student-fast-rebind-evidence.json) SHA `6559bacc3a3d680e2ed9ddb3595963d880f9efd57f427f8335f27a838555f7d2`。
歷史證據保留原版；獨立 p2 決定不外推其他音訊。母語、權利、盲測及 App 未驗。


回應音檔接線（主稿）：3 題以固定清冊同題逐字、聲線及 bytes SHA 綁定；前版 17b5b8a9fdb907042900e1794f8350b05771c1e1748ce30c383cbab41befdf05，現版 781ea7ba4da1f04fdacab47a6b5b4cd13dd7f2c521d762ef90b19d7a6739cb55。詳見 `response-audio-link-2026-12-18-evidence.json`；前後隔離驗證仍為 exit 1/1。既有版本及其 pin 為歷史；此接線不代表聽審、權利、角色或正式發布通過。

回應接線後版本重綁：`response-audio-final-rebind-2026-12-18.json`（SHA-256 eb0a347a9bb17382a0a2c48b04ff4773b090d3bffedb0eef8e897b86d2a42356）；側車 `review-sidecar.json` SHA-256 14998ad0a4dc01af219640f353927ac590ca9a587094f4b1d2d35cabdbd83968。證據逐版可反向還原至先前 scene SHA；舊證據與側車原 pin 均保留為歷史，主稿與已接受 p2 副本差異詳見該證據。不擴大既有採用。

大學課堂四題首練／複習為內容部新提案，不是來源標記，page 與 roll-call 排除；見 `role-proposal-evidence-2026-12-18.json` SHA-256 084606875375db283f532c2ebbd0755bc65897f96c2fb241facacead04f9baf6，側車 SHA-256 4d54ac4df8cd113399e785f0e5ad93a13bd3fa34244bd263a9b134566b9b1625。可反向還原，母語、聽審與正式 App 未驗。

p1 音檔實際清晰度及是否適合首練尚未逐段聽審，非原始採用事實；語用與母語仍待核。


### handouts 答後動作（2026-12-21）

依同版題級收件與答後個案，將空口語回應改為繁簡英動作「把講義傳給後方的同學。／把讲义传给后方的同学。／Pass the handouts to the student behind you.」；示範不代表現實操作完成。題前不得洩答，顯示時序、盲測、實際 UI 與素材權利待驗。原問法、選項及音檔保留；schema4 草稿不可發布。

[證據](reviewed-handouts-action-2026-12-21/evidence.json) SHA `fd1ae5c7f8feae8600bdec074812e989b92417ac46432acec1774986425b4aae`，scene SHA `5f73eee47917d57ee32ad47cd4d5626f5b877da7947c4058b53518efba1c6227`，sidecar SHA `eb19015d5f81fb4eb80317b67bbf7a555bcb33c557908000bff5548697eaabe7`。完整既有音檔驗證前後 exit 1，分別 62／61 項；先前版本與驗證紀錄為歷史。

## 2026-12-21 一般語速來源資料整合（歷史版本）

當時場面 SHA `28f20ab323bbf958a3bf2e0847a0f982bdb53ecf330cab635d38cf4107a1492e`（前版 `5f73eee47917d57ee32ad47cd4d5626f5b877da7947c4058b53518efba1c6227`），schema 4、revision 未變；依固定 student-media 清冊與產製腳本，6 題 12 段 p1/p2 補 normal／無音床，並非實測速度或聽審。當時教師角色與 roll-call/page 未決角色不猜；後續教師角色見下文。既有 handouts action、原文及 p3 未改。42 個既有音檔 SHA 與歷史稿、側車及 README 保存於[證據包](reviewed-normal-audio-integrated-2026-12-21/evidence.json)，SHA `01d2dff149d0fe1d05393b008fd409ee1f1a6e040664ee9e49c535250277eed9`；當時側車 SHA `95e709af05232b12363f82f3b99866f075654f88414ba89dbddc98a665fca4eb`。題級收件只限原版本，未擴大為新 metadata、聲音或 UI 採用。

固定 e2272e6 驗證器使用原音及未提供詞表，前 61／後 37 項、皆 exit 1；本稿不可發布，動作時序/詞條/語音權利/ID與進度待驗；未播或解碼音訊。

既有 `reviewed-handouts-action-2026-12-21` 的 scene pin `5f73eee47917d57ee32ad47cd4d5626f5b877da7947c4058b53518efba1c6227` 為角色資料整合前的歷史版本；本次反向移除 12 組資料可還原該版，講義動作及其他欄位未變。原題級收件或既有動作審查不自動擴為新增音訊資料、App 時序或發布驗收。


### 課堂教師角色（2026-12-21）

固定 draft-v6 場景角色明載授課老師，六題十八句依同題文字、聲線與音檔 SHA 填 `teacher`；handouts 已採座位前提及答後動作保留，其他內容、問法排序、音檔、schema4／revision 不變。題級收件不等於使用者逐欄審過角色、聲音、權利或 UI；新角色 App 對應尚待獨立審查，shelf 關、不可發布。

[證據](reviewed-teacher-integrated-2026-12-21/evidence.json) SHA `5d99d8a5036bb55d8038b030cbf338adad3a0af56cc2fe8360e4aa7eb1f3e9ad`；前 scene `28f20ab323bbf958a3bf2e0847a0f982bdb53ecf330cab635d38cf4107a1492e`，該輪歷史 scene `55f5a90a9532188806a75bb23ddd2c6aabb40a919a6cdcbba0bded4146330f53`；前側車 `95e709af05232b12363f82f3b99866f075654f88414ba89dbddc98a665fca4eb`，現側車 `a59fed604146ae68779e1e4a5385186e7c826fb30413d94ce92ef6487c62ba87`。固定 iOS a2f8c9b 驗證器與全部既有音檔，前後 exit 1，分別 37／19 項；舊 pin 只屬歷史版本。

### 翻頁與兩人一組答後動作（2026-12-22）

依兩題各自同版「可採用」收件、三問法及三語正選，將空回應替換為正選逐字三語 `response.action`；原來源動作分別為「打開第十二頁」與「兩人組隊」，所選標籤為原審選項文字，非新造口說或聲稱現實動作已完成。僅應正確解決後顯示；題前、錯答及其他入口防洩、讀屏與真 UI 仍待驗。

[反向及來源證據](reviewed-page-pairs-action-2026-12-22/evidence.json) SHA `9ebf8655a5b092523d9af32833b5c41cc38a7337ac208474bcbf284c266b6802`；現場面 SHA `80f180642ab17bfe0344813b5375c70c3e5ad8fb4b0ab75eadb3ee7d712cab5c`，前場面 `55f5a90a9532188806a75bb23ddd2c6aabb40a919a6cdcbba0bded4146330f53` 為歷史，側車保持 SHA `a59fed604146ae68779e1e4a5385186e7c826fb30413d94ce92ef6487c62ba87` 不變。舊教師 verifier 有固定歷史場面 fallback；本輪不觸及音檔，未重跑涉及音檔的舊驗證。新版 iOS validator 的 format-only 前 19／後 17 項、均未通過，移除兩項空回應錯誤，仍缺 role、問法條件及詞條；未驗音檔、權利、進度或發布。
