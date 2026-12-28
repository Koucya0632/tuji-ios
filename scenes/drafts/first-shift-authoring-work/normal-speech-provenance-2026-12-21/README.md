# 初次上班四段：產製紀錄與音床證據（待獨審）

**結論：現有固定資料提供「未要求音床、非 fast，清冊記載無後處理」的較強產製線索，但不足以證明最終四段實際沒有環境音或主觀語速符合 normal。** 沒有找到把當次實際執行的腳本 SHA、原始 TTS 回應 bytes 及輸出 SHA 明確綁在一起的獨立日誌。不能把腳本目前內容推成已證執行，也不能排除服務端或其他處理造成的聲音。此報告不更動既有 metadata 候選，不把 `ambience: false` 說成已通過。

## 四段同版鏈

目前場面 SHA `d7dfffc985f57c77202bc06f07dade7310cd7c0fc11c55371c38006315bf8d91`。`verify.py` 僅讀音檔 bytes 計 SHA，未播放、解碼、重製或修改。以下四筆 current SHA 與 v3、v4 manifest 的 `sha256`、文字一致，v3 都標 `fast: false`、`postprocess: none`；v4 都標 `speech_changed: false`、`gain_db: 0`，且 `source_v3_sha256` 同 current SHA。

| 問法 | current SHA-256 | 較早版本範圍 |
| --- | --- | --- |
| `first-shift.observe.p1` | `783a4eeb6ec825de2c17d714e4540d4a7196e5563a6a8d4631a9b7f21691e619` | v1、v3、v4 SHA 及文字相同；v1 記 `fast:false`、`postprocess:none`。 |
| `first-shift.observe.p2` | `6716006ef2a9e984f2e261500770bf638bcbc56c4c0990021d42d1267cbeb206` | v1、v3、v4 SHA 及文字相同；v1 記 `fast:false`、`postprocess:none`。 |
| `first-shift.ask.p1` | `78886ad50848b83b9adbd26882982155bf65b3a0b6c5406bd0cbbc648b39695f` | v1、v3、v4 SHA 及文字相同；v1 記 `fast:false`、`postprocess:none`。 |
| `first-shift.ask.p2` | `b661c25ff757e64fc4640c624035452f3d07283996c2b90d011f35fa8763347c` | v1 是不同舊文／SHA `5cd3107b610a18c6bdd74ae456d4aab5bfbb97c56b7f1869978aae4a444ce3b7`，不可拿它當現行音。v3 替換後才與現行／v4 相同；v3 的 `postprocess:none` 欄位來自複製 v1 記錄，並非獨立執行日誌。 |

v1/v3/v4 的 draft SHA 與 manifest 各自記載一致；v3 記 v1 manifest SHA 作 parent，v4 記 v3 manifest SHA 作 parent。各版本四問的來源角色在 v3/v4 draft 是 `first` 或 `review`，並非 `review-fast`；這證明版本文字及標記關係，不證音訊的聲學內容。

## 腳本支持與缺口

可讀的 v1 `generate-audio.py.txt`：非 `review-fast` 分支把 TTS 原回應直接移到輸出、記 `postprocess:none`；fast 分支才在本機加入 `atempo=1.25` 與音床。v3 `generate-audio-v3.py.txt` 對指定替換問法依 draft role 分支，非 fast 時將 TTS 回應直接移到目的檔；v4 腳本處理未變句子並依條件檢測峰值及可能增益，清冊四筆記載未變且零增益。這些**是目前固定腳本內容及清冊記載**；manifest 本身沒有記錄腳本 SHA，未找到可獨立證實這些腳本正是當次執行版本的日誌。非 fast 的清冊沒有獨立 raw TTS response SHA，因此無法將原始回應與最終檔做獨立一對一比較。文字 `postprocess:none` 不排除 TTS 服務輸出本身含聲音，也不能證無其他未記錄處理。

TTS 請求腳本沒有顯式 `speakingRate`；不能據此斷定供應商預設就是產品 `normal` 的聲學標準或四段聽感符合首練／複習需求。歷史側車 `speech_rate: normal`、`ambience_required:false` 是標註與製作意圖，後者不是實際沒有背景聲的證明。需具可信度的原始產製／檔案權屬鏈，以及經授權的實際聽審或其他適當聲學審查；本次依任務限制不聽、不重製，無法填補聲學結論。原題收件不延伸為新欄位與音訊權利已採用。

## 可攜複查及限制

本目錄保存三份 draft、三份 manifest 和三個腳本文字快照（`.py.txt`，只供閱讀、**不要執行**），不包含音訊；各自固定 SHA 如下。`python3 verify.py` 或 `python3 -O verify.py` 使用相對路徑讀取此資料與同工作樹原場面／4 段音檔，只核 bytes SHA、manifest parent/draft、來源 role/文字及列出的清冊欄位；不呼叫 API、解碼或播放音檔、不重製。它不驗腳本與實際執行的連結、音床、語速、權利、母語或產品採用。

| 固定文字資料 | SHA-256 |
| --- | --- |
| draft v1 | `5b19cf566f3ad6a9fbea3986c25ea4a45d7cbd3fcb35de27801e3888bd658faf` |
| draft v3 | `70181f34c628d33f261caf72e14c28bb8a52d4eeff0436bdba997440d37faeb7` |
| draft v4 | `034cbf2016fe610ebcb9e784f1e0f9b2db28e258d306dbc4235c4a52de3d1c99` |
| manifest v1 | `35d636826ac681565710b7928158849af5977130ffd1b9cd488aec31c4a5af30` |
| manifest v3 | `d326cfdb27e306e73e724b2b8a75e2961f6d5db5c0dbf8cee4465132a857bbc3` |
| manifest v4 | `78b8511647b71b00341f9c3580a9fc9a0e2f475fd021b173d18fd6b0c48806e0` |
| v1 script | `ec8e519a9a50843e20affb9a4ce2ada056537fb7bb7665e3612c8935c0436f45` |
| v3 script | `ada5c3c6dd970e663efe3436db10a79411590554ff667d70e7dce8bf07addc28` |
| v4 script | `f0bd8427b86a998c522059a164969d00fdb9ab01deb828ee85bad036dc3a97f0` |
| verify.py | `75a4f7044e26c82a6f20a8c21de849d7b5ab1831ab03b36ddd5af1df41099f67` |

來源原本為 `/Users/rex/Desktop/tuji/docs/content/scenes-jp-wh-01` 的相應文字檔；副本只在本隔離目錄，雜湊固定，不修改原稿、場面或音檔。先前受阻資源未訪問。尚待獨立 reviewer。

這九份必要來源均已作原 bytes 副本放在本目錄，離線驗證不依賴根工作區未追蹤原檔；四個音檔沒有複製。場面與四個音檔在工作樹 HEAD `2865209256c4e585d9490448b92af7381f4652be` 中均有追蹤，已以 Git 物件 bytes 雜湊逐項比對工作檔一致。對九份文字副本作常見 API key、Bearer token、私鑰和明文密碼模式掃描無命中；這不是全面隱私審查，腳本保留讀取環境變數／本機憑證檔的程式碼但沒有憑證值，僅供閱讀，不得執行。
