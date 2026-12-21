# au-supermarket-self-checkout：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成 schema 4 稿；五題的文字畫面及答後案例已按來源整合，原始版本、視覺素材及尚未承載的內容保存在 `review-sidecar.json`，不能把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `見側車固定來源`、原始收件／範圍 `見側車逐筆收件及來源 evidence`、隔離候選 SHA `eb6b510575f042eee516786977f5c8944428d522be0c788754a3ef9c8eef7a17`；本包 6 題及候選來源與版本固定在側車。繁簡文字與穩定正選按可核來源保留；日文字幕採用不擴大到日文選項、介面或畫面。五題三版繁簡共 30 格原視覺及後續 44 項指定手機畫面已有各自收件；不能把靜態圖當真付款或可互動。01–05 為無聲畫面，不能造音訊。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅目標格式及初版，不代表可發布。客群、權益沿隔離來源待正式核定；title、summary 尚未填；部分題目有 wordIds 工作候選，其餘未填，沒有可靠正式問法 ID 或角色時留空而不偷換。無聲畫面完整版本保留側車，未放佔位畫面冒充可操作；原題 ID 不變。舊例與待決文字不得作發布定案，圖片、角色、內容安全、字幕及動作時序待核。

`audio-evidence.json` 固定 4 筆有聲音軌文字、來源及 SHA；工作檔僅核 bytes 並複製，不播放、解碼或生成。無聲題不造音檔；聲線若無充分證據保留未定，不以雜湊冒稱已聽審、授權或擴大免重聽。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 臨時目錄執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[補錄前歷史日誌](validator.log)有 38 行問題、驗證未通過，涉及 title、summary、wordIds、問法正式 ID、角色、無聲畫面或無口語回應；逐項以日誌為準。前置欄位缺失可能使後續檢查未觸發，不能推為通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json 歷史版 `e2df0f144857f19e22bf9e004f2471b2e9406c66531929bc2d74861fcddf6f8f`
- review-sidecar.json `64eec0cbdd5a949432793fc37e40e4acb5cc97d80f5fc20089c5d7f047bb9431`
- audio-evidence.json `34d8a8a37c7a05bce8f1701c0cb6aebb1ca7f70b47a056d07e2c6ba80f87f67c`
- validator.log `2a88e6b8ac1aa176dd1373162cae414b580847bc3a22509e3f5d53d43348cd1a`

### 題意支持的圖鑑工作候選（待獨立複核）

本次新增 2 筆；[逐筆證據](../remaining-wordids-36-2026-12-17/evidence.json) SHA `46fc0be472067dcfe30811f8ddf6acb02f2d090f7b4bf4733f809f61733e72f9`。修改前場面 SHA `e2df0f144857f19e22bf9e004f2471b2e9406c66531929bc2d74861fcddf6f8f`，前版 `b934711d086016f3b6a8fd4de881d9c93a823f18bfe545453db9ec97e87a254d`；此前審查及日誌均屬歷史版本。當時[隔離驗證](validator-remaining-wordids-2026-12-17.log) SHA `1c87ca94aa19004735c6e837f944876d8332267606cbfa49ecf5c639767ae8be`，exit 1，36 行，仍未通過。

詞條僅答後候選，實際時序、防洩答、圖片及音訊權利與 UI 均待驗；英文公開詞不證澳洲變體或口音，不代表用戶採用或可發布。

### 原需求客群加標補齊（待獨立複核）

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 依原需求第 211 行補入加標 `student, working-holiday`；主要客群及免費／永久會員權益未變。[逐場證據](../audience-entitlement-2026-12-17/evidence.json) SHA `ef390832f1540d19ef01846aeabd65d4b51dcdf07c3b0812f1d35587d65bafe5`；工作稿前版 SHA `b934711d086016f3b6a8fd4de881d9c93a823f18bfe545453db9ec97e87a254d`，現行 `6dcf7c54186e83a2477496af2be08ff29f45a86f811ac467f307a9ca6fac3b55`。此前審核與驗證只適用各自固定的舊版本。現行[隔離驗證](validator-audience-2026-12-17.log) SHA `1c87ca94aa19004735c6e837f944876d8332267606cbfa49ecf5c639767ae8be`，exit 1，36 行；原本各內容、音畫、權利與 UI 限制仍在，未發布。

### 五題三版繁簡原始收件（待獨立複核）

[原始匯出](supermarket-30-accepted-original.json)保留原始 bytes，SHA-256 `b17cb29f96b9daacec12135cebab4d6f6e3d43e651eea4974d33bd48d86f4576`；來源 `docs/content/scenes-three-audiences/au-supermarket-30-review-received-v2-2026-12-08/originals/supermarket-new.json`。30 個唯一題目／版本／語言組合均為 accept，限原畫面版本 `46d9ed44f7129235c8560d30fdf404488e4012a7ebfeb9580bdcfdbdb9338fbd`；不包含 help 題、不延伸到手機新版、App、圖片使用權或音訊審核。原件含匯出／決定時間，不含意見文字；未改原判定或場面資料。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `6dcf7c54186e83a2477496af2be08ff29f45a86f811ac467f307a9ca6fac3b55`，當時 SHA `fa73dfe44fd5d86ff9cb7516151317676da1276871facb16535bf076d3bc998b`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `5eadec703b2966206e57293f9e21442dd92da776a7bdea4b952c18c06a47280f`，exit 1。不可發布，仍須獨立複核。

## 已接受摘要的答前限制

[側車](review-sidecar.json) 記錄同字直接指向唯一正選的題目及答前不可展示摘要的限制；顯示時點未經使用者決定，仍須防洩答與 UI 驗證。側車修改前 SHA `64eec0cbdd5a949432793fc37e40e4acb5cc97d80f5fc20089c5d7f047bb9431`，本版 SHA `875ab8b12bab20698c237baaff01c58ccb7ae81127556d9ae66532bbfc22387e`；既有審查只適用其固定舊版本。本次待獨立複核。

2026-12-18 補充逐語標題／摘要線索：見[側車](review-sidecar.json)；僅記唯一正選主題的靜態建議，盲測與實際時序待驗。前側車 SHA `875ab8b12bab20698c237baaff01c58ccb7ae81127556d9ae66532bbfc22387e`、本版 SHA `d08d7c7bad8e14cc85c60a09c9a145e9b8deee6011a68bd0da5ef96d30fc7f62`；待獨立審查。既有必要安全與加價顯示不變。


## 2026-12-18 側車與新版工作稿綁定

[新版綁定記錄](sidecar-scene-rebinding-2026-12-18.json) 保存原側車與新舊工作稿 SHA；逐題比較僅新增指定 p1/p2 ID 與同 bytes 音檔引用，題文、選項及既有用戶決定均未改。原側車保留原 pin 供追溯，本綁定不代表 App、音訊播放、權利或顯示時序通過，尚待獨立複核。 使用者 44 項決定僅限各指定平台、版本及語言的手機介面候選，不擴展為整場或音訊採用。


### p3 混音引用後的側車版本

先前 `sidecar-scene-rebinding-2026-12-18.json` 綁定的工作稿 SHA 為 p3 引用前版本；原側車及使用者收件均保留。[p3 後版本綁定](sidecar-scene-rebinding-p3-2026-12-18.json) 逐題反向移除本次 p3 ID/audio 後與前版完全一致，並逐檔核對混音 SHA。題文、選項、既有用戶決定未變；這不擴大任何採用範圍，App、播放、權利及時序仍未驗，待獨立複核。 44 項手機截圖決定仍僅限各指定平台、語言與版本，不推整場或音訊採用。

## 2026-12-22 五題三版手機內容合流

依 30 格原始收件與後續 44 項手機畫面決定，將五題各三版的唯讀英文提示、逐版外部選項順序、繁簡題前情境及答後案例／動作落入 schema 4 工作稿；`screen1`–`screen3` 沿固定測試題版身分，未視為正式已發布 ID，與既有進度相容未驗。無聲畫面維持無音，不做真實交易。原手機截圖中的結帳機背景與逐錯選提示未在本次工作稿接入；目前不稱 44 項手機 UI 已實作，兩端實機、權利與無障礙待驗。

前稿 SHA `c21855962086113fd759fb11c8c51b8ebdfd32c17388a15e0877028a5b66a721`；現稿 SHA `262d43505945913f04b2875de9fc4e7a53adc732f43de9caa19836e779d50614`；現側車 SHA `ec1119bb9122d96840e75dcfabe14c1778d6d8e25cc6d5b90cb14c1deca99e43`；[來源與可逆證據](reviewed-mobile-screen-integrated-2026-12-22/evidence.json) SHA `8ec24591f3030db483daf74cf6bb097d7ea3503201454acca724e9a208ec1056`。固定 validator 前後均 exit 1（31→6 行）；剩餘詞條及 help 複習聲線缺口不得虛填。原 88 張手機截圖曾依 44 項決定逐 bytes 核對，未隨包複製；可攜來源固定截圖 hash 清單及文字契約，離線不能重新目視或核對原截圖 bytes。保存全部原音及舊版，未播放音訊；schema 4 shelf 關閉，不可發布。

原始上游 `au-supermarket-realistic-five-2026-12-04/data.js`、`au-supermarket-30-review-received-v2-2026-12-08/receipt.json` 與 `native-au-supermarket-six-prototype-2026-12-13/DO-NOT-SHIP-candidate/evidence.json`（SHA `dcb64653ea6bf5c6415af51c1c95761b8a557cb507013cbe4114248d664e7b89`）目前僅留側車所記路徑與 SHA，未隨本包保存；乾淨 checkout 不能獨立重建完整來源鏈。上述 88 張截圖亦未攜帶，因此無法離線逐圖重驗；本次內容合流不等同重現 44 個已審畫面，不能發布。
