# 日本三場無額外客群：also 空陣列隔離候選

**未獨審、未採用、未發布。** 原需求的三列「加標」均為 `—`；三場各已有主要客群，因此此候選將 `audience.also` 的 `null` 表成明確的空陣列 `[]`，不新增客群。固定來源是使用者當前需求檔的原 bytes 副本 `source-request.md`，SHA-256 `82b4b10d16043c3868ac5d08cf66ca931ec3e8decd3368e92b8f184756e8bbdd`；原檔有工作區修改，本候選按當前內容固定，未改原檔。需求的權益規則是依主要客群決定；以下 primary、access 與現稿完全不變：

| 場面 | 原 primary／access | 原稿 SHA | 候選 SHA |
| --- | --- | --- | --- |
| `university-class` | student／free | `80f180642ab17bfe0344813b5375c70c3e5ad8fb4b0ab75eadb3ee7d712cab5c` | `ab3c4fe5afb3602c80cbed8124fe5481687c921208438e1fc4a62f79ee80be40` |
| `university-international-office` | student／free | `45498c4fb545fd9e11d7abfac40571f753aea63e40e6c33f4b313907c68509d8` | `d5662713816a003f7631e82abffb72b1a1280a9edd12fb734678717e139b553c` |
| `resort-housekeeping-shift` | working-holiday／lifetime | `1ea69a629ddfaac7b94c57077e56654e8638f4590ac8e2c75394e77299835cab` | `b026fd752dc5094425c565f8c88eaf17e5b04719ca6bc277a1c8d2dad82a5790` |

各原稿 `also: null`；候選把該唯一欄位改成空陣列，反向設回 null 後完整 JSON 結構等於各原稿，包含題文、問法、schemaVersion、revision、role、wordIds、access 與音訊引用。三場各自 21／23／24 個音檔引用（共 68 個）名稱及 SHA 固定在 `evidence.json`；只讀 bytes 雜湊，未播放、解碼、複製或修改音檔。原稿的 schema 3／4 差異、缺詞、語意、角色、聽審與素材權利並未解決；不聲稱可上線。

## 兩端 audience 解碼語義

- iOS：以工作樹 `aa374ec0b06e7bb3d7ece047298654922cde4855` 的 `SceneContent.swift` 中 `SceneAudience` 和 `SceneAudiences` 原文製作獨立 `ios-audience-fixture.swift`；實際執行 Swift JSONDecoder，student 的 `also:null`、省略及 `[]` 均得到空陣列，working-holiday 的 `[]` 同樣為空。這是**只包含 audience 類型的合成 fixture**，不代表三個實際場面完整解碼。程式 SHA `ae7d5cb8b105fffc978a1ca75a2be9b03b675b2964a1103b7a8a6594838aa16f`、輸出 `ios-fixture.log` SHA `835c2289419c79755b96402cc40927d0393590c93c46517f101db3d434ebc34d`。
- Android：主 agent 回報以 [draft PR #206](https://github.com/Koucya0632/tuji-android/pull/206) 的提交 `1bd97f2` 執行 `:core:scenes:test --tests app.tuji.android.core.scenes.SceneAudienceDecodeTest` 通過；此包的 `android-audience-fixture.kt` 是該測試 bytes 複本，SHA `68b0119ca3e86bdc1f95c821e64d2f18834a4a2b6860980a8f19c645c4c57d0c`。其合成 schema 4 場面使用 `SceneCatalog.json`／`PracticeScene` decoder：`also:null` 拋錯、`[]` 與省略為空。此為主 agent 的測試回報與測試碼核對，本 agent 未重跑 Android；它不是三份實稿完整解碼，也不將網路層 `TujiJson` 的 coercion 套到獨立的場面 decoder。

## 固定與可重現檢查

`python3 verify.py` 和 `python3 -O verify.py` 核需求三列、固定原稿與候選、反向唯一差異，以及各場完整音檔引用集合及 SHA。`build.py` SHA `3f2be924516e21be679736256a79a279f197ba0d202b9ceb4efa103401bcfec8`；`evidence.json` `c289d54e15f628f5b3c6f7c2026bf5e3219ec1d0612ce8a8316bee25711413be`；`verify.py` `9c7dac04815c1e7b32c34eaad815f5ff784feee719e36586f8b79ca6b17b67e1`。上述檢查不證用戶批准新版、音訊聽感、素材權益、畫面或實機行為。

以 `validator-f1a9eab.mjs`（SHA `f1a9eab227959eea323fdc691dbbb457b3836357b2d281e63b12c88e5c5face2`）及 `--allow-schema4 --format-only` 分別檢查原稿與候選，三場前後皆 exit 1；問題數分別維持 17、29、6，前後日誌各場 bytes 相同。這個 validator 本身未對此 null→[] 在前後產生差異，且未檢音檔、完整詞庫或兩端實際 decode；其餘欄位缺口保留，不得把空額外客群當全場通過。沒有修改主稿、原音或其他場面，供獨立複審。

後續 SwiftFormat 僅整理合成 fixture 的空行、換行及縮排以通過 CI；其原始審查版本與本版本的程式行為相同。
