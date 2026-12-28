# au-gp-reception：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為未完成的可編輯 schema 4 稿；題前／答後、日文字幕、歷史版本、回應譯文、畫面及動作留在 `review-sidecar.json`，不得把整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定來源 SHA `92c309782af3c67d8b561184c6e94ee587e4bfe8e49cdd3fb50bd713da56018f`、原始題級收件 SHA `1fa5ffb06c05def2ea2bba6dd800b40373e42277e9cb0e9ae207278ec242d7ed`、隔離候選 SHA `c64b6789bd50b3fea6a90340c9248632e2445ce332b49243ce7cb8463dd479da`。本包六題依同版來源核對正選及繁簡選項、問法和音軌；tutorial 以已採校準整合 v2 為準，不混為其他 30 場。日文字幕收件僅限各自對應音軌及版本，不擴大為日文選項、介面或視覺採用；候選日文選項與說明保留側車，未填入正式形狀稿。insurance 的 have／covered 語義及診所成本、保險範圍待專業和用戶審核，不推全民 Medicare 或個人資格；動作示意不等於真實提交。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** `schemaVersion: 3`、`revision: 1` 僅為目標格式與新場初版，不代表可發布。目標客群及權益沿隔離候選，仍需正式核定；title、summary、wordIds 未核定不填。五場以 `tuji-track-sha256` 為內部音軌綁定而非正式問法 ID，未假定其可用作正式 ID，完整綁定留側車／音訊證據；需要產品確認 ID 與進度。原題 ID 不變。舊例及待決內容不得視為產品定案；題前不得提前展示答案或答後個案。

`audio-evidence.json` 固定 24 筆音訊文字、來源、聲線及 SHA；工作檔只核 bytes 並複製，不播放、解碼或生成，不以雜湊冒稱已聽審、授權或擴大免重聽。純動作不造口語。圖像、角色、制度、安全、字幕與動作時序需另核。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 臨時目錄以 `au-gp-reception.json` 和工作包音檔執行 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[完整結果](validator.log)有 38 行問題，未通過，涵蓋 title、summary、wordIds，部分問法正式 ID、角色／聲線和無口語回應等；逐項以日誌為準。無效或缺失前置欄位可能使後續檢查未觸發，不代表後續已通過。未放寬 guard，未驗 UI、母語、音訊格式／聽審、素材權利或盲測。

## 固定 SHA-256

- scene-working.json `dbabb3f50de4fa270d1f5474283c6a0fae74716aac8f0f3a22663e27c6ed0633`
- review-sidecar.json `09d1da6b24cc0b8d9113ed65a75488ffff0e1d56a32292a3e76b8c5434d556f8`
- audio-evidence.json `51523d614858460d7e4051070eab8ea466055262211677105e3219f3e7cef4a3`
- validator.log `7d5e9f0a0d9b5081b6da38da1f5f1f567d86fc36ef64cc136892c6f273ee083d`

### 同版題級原始收件（待獨立複核）

[依既有收件記錄的原始匯出](../portable-review-receipts-2026-12-17/1fa5ffb06c05def2ea2bba6dd800b40373e42277e9cb0e9ae207278ec242d7ed.json)原 bytes SHA-256 `1fa5ffb06c05def2ea2bba6dd800b40373e42277e9cb0e9ae207278ec242d7ed`；來源 `docs/content/scenes-three-audiences/au-realistic-silent-review-intake-2026-12-07/originals/tuji-au-gp-reception-realistic-v2-review.json`。側車 6 筆「可採用」與原件逐筆相符，限各自題目、來源與題版，不推定圖片、聲音、素材權利或 App 已採用。原件含匯出及決定時間，無意見文字。本輪以本機保留 originals 與固定來源鏈比對；未能直接重比既有交接所記、目前不存在的最初下載路徑，也不能由本輪單獨證明非測試。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `dbabb3f50de4fa270d1f5474283c6a0fae74716aac8f0f3a22663e27c6ed0633`，現行 SHA `85ea08173906baa5f9b7cf2e1285aac261665812ef275983cb2e7d2f8401741d`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `6ac935ee888b5d7b081a398c30bdaa41efe9515c1db8d046af9e58887d4d8b72`，exit 1。不可發布，仍須獨立複核。

2026-12-18 題前摘要語義線索見[側車](review-sidecar.json)，僅為保守內容建議，盲測與實際時序待驗；前側車 SHA `09d1da6b24cc0b8d9113ed65a75488ffff0e1d56a32292a3e76b8c5434d556f8`、本版 SHA `006966cb56f0a2a1411228c121d15af8f106a4549baecae6f6b082ce2d2912dc`。


## 2026-12-18 student p3 版本與原證據

p3 引用前工作稿 SHA `6214ed6d3942604d3dd9a4cf78d30288933baafe1e4bd3cdfd08ab809de1271b` 為歷史版本，現行 SHA `934431c2692b504ad1aee3417b6f6e94321236a0e38a209a91afb54918e14d19`；[版本綁定](student-p3-prior-rebinding-2026-12-18.json) 核對逐題反向移除新 p3 ID/audio 後完全回復前稿、混音 bytes 符合證據。原收件與側車未修改，不擴大採用；混音為 manifest 記述的單次 filtergraph，沒有獨立 fast/bed 雜湊，不證播放、聽審、權利、UI 或 App。待獨立複核。

11 題用戶建議決定的現行主稿版本見 `../eleven-decisions-main-integration-2026-12-18/evidence.json` SHA-256 fee2453dd1f499e7c069e459e178252722de29dea8c13bdbf768e110835bc3c8；側車現行 SHA-256 3e3b9ddee7bfd650cdc992ed6fb069867cddc942e86898e635e7608240028030。舊版 pin 為歷史；新問句需新音及驗證，不擴大舊決定。

### 12/20 新問法草稿 ID 與現版綁定

四句的[整合及反向還原證據](../four-phrasing-draft-id-integration-2026-12-20/evidence.json) SHA `bd7e66d100ce484b66b6cd173d4f1fda3de6850c136e1ec79e8b5b9b587d73c1`；此前各工作稿及側車 pin 均屬各自歷史版本，保留原證據，不自動擴大審稿範圍。

當時主工作稿 SHA `10dfcc559e6ecb6ad1379da4d436440b797392ff11c36e8ac1eb0c7fc63d7edc`；本輪新增 `au-gp-reception.fees.draft-new-91f25bbc468f`，移除該 ID 可還原原版 JSON。

當時側車 SHA `ca9e0794533a9e369516519c9ef61fad888524b1d942b86517678ea22163f8f8`；原審稿紀錄保留，側車僅追加版本提示，其內既有 scene pin 為歷史；本輪版本關係見上述獨立證據。此為不可發布草稿，新音、母語、權利、伺服器 ID 唯一性、usedPhrasingIds、既有及跨裝置進度均待工程與相關審查；不能宣稱相容。隔離 validator 前後均未通過，新增 ID 後觸發的其他缺項見證據日誌。

## 2026-12-22 delay 圖鑑詞條

三種同版問法均明說 doctor，固定英文詞庫已有 `doctor`（醫師）；此詞表示人物，不表示延誤，且「醫師晚到」與「醫師早到」兩個選項均提及醫師，不能聲稱單靠詞義揭示唯一正選。依既有題級側車圖鑑答後限定，加入 `wordIds: ["doctor"]` 與 `wordReveal: "afterResolution"`；內容提案並不擴大原題收件。實際 UI 題目解決後時序、詞圖及權利待驗；未將圖像、音訊或既有收件視為通過。schema 4 shelf 仍關閉，不可發布。

工作稿現行 SHA `10964dea73dbcb27c143dd8160e1c9ff76620ee97e3621549694a7d627e3852b`；側車現行 SHA `44deba77583799876ea4ffc8e381abd7e56de361e3ae07bf720b6126118c2dc1`。[固定來源及驗證](reviewed-delay-doctor-word-2026-12-22/evidence.json) SHA `a04ffbf8477c29ef3a14a9ed09d6e5838ea89a6c9493ca288c2ea7cafa45ac7a`；可逆還原歷史主稿與側車、核對全部 48 個既有音檔 bytes。固定 validator 前後均 exit 1，問題由 24 行減為 23 行，不可發布；用戶已通過母語審查不代表音檔品質、素材權利或 UI 已驗。
