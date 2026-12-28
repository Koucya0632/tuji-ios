# 機場巴士角色、問法及進度獨立複核

受審 README SHA `4d125197733de890272a99c18e027ec4a77d218424bfb2344f5891a037270493`，evidence `7c9209842af8b2fd9bbf13837387b792481b7b6a6b23f3c2eb2913c543f55f3c`。固定場面 `6b32b233db02b793320ddd00d7e7b761edb06e4cc2a563e75c112c14cb16be1f`、側車 `bd071ba24f9feb9e267f308fbc63fb53fd01272049d19513e5077adbac3ed9b3`、六題題級收件 `b3238df6cc7958a72d5bd425f2f2ce6001da5725ebf409c7e15614ca2443b013`；v5 非正式候選 `55be47a29d117d2c526b221d5918d8a2bf530a11c419dbad6e37cc3bf9253f76`。

六題逐句皆已填 first／review／review 和 staff，文字及 role／speaker 與 v5 候選相同；該候選明載排序是候選欄位，但其存在與題級收件不證用戶另行批准 schema enum 或音色。destination、departure-time、party-size、one-way 題前三語是售票櫃台與售票員；boarding-point 已取票、售票員指示乘車處；luggage 巴士旁與工作人員對話，staff 有情境支持，不足以斷定是司機。boarding-point 繁簡有標示牌而英文未明示；luggage 英文 suitcase 與中文大行李範圍不完全相同，兩者既有比較均未獲新文字採用決定。各題原收件狀態可採用，僅支持該題版，不擴至新增角色／素材／App。

六個 p2 的原 ID 均為 `airport-bus.<題目>.p2`，現稿為 `airport-bus.<題目>.p2.accepted-kore`；題目依序 destination、departure-time、party-size、one-way、boarding-point、luggage。歷史合流紀錄列受用戶採用的指定 Kore 乾聲與原 Aoede hash，ID 修訂紀錄說為符合現行 validator 的檔名與 ID 規則而改名；現稿六個新檔 hash 與聲音採用綁定紀錄所列 p2 相同，原 Aoede 檔另保留。綁定記錄指向收件 SHA `3cce56e38bf73615a64e80c3a09cd3a3eb8d7d6cbcd102b8f8f271154ac11078`；本輪未定位原收件 bytes，故獨立核到的是綁定紀錄及檔案 hash，不能超推該收件原文。已確認聲音不得因角色標籤變化而推定必須重製或重聽；權利與整合仍待審。

本機 iOS `Tuji/Core/Scenes/SceneProgress.swift:210`、`217` 及 Android `core/scenes/src/main/kotlin/app/tuji/android/core/scenes/SceneProgress.kt:164`、`171` 依 `usedPhrasingIds` 選未使用 ID，若舊進度已記原 p2 ID 而現稿只有新 ID，同一句可能被視為未使用並再次選出；重複選取亦取決於模式與已有進度。此是代碼風險推論，未對既有資料或裝置遷移實測。未證此場曾正式發布、亦未證存在 debug／歷史使用者進度，不能聲稱已影響現有正式使用者或無影響；需要工程決定並驗證相容性。

正常及 `-O` 的受審 verifier 通過六題收件、逐句與候選對照、30 個音檔 hash（24 現行引用、6 歷史檔）及固定 validator 重跑；後者 exit 1：六個缺 wordIds、六個 p3 聲線與首句同標 Aoede，不能當作發布通過。未訪受阻資源、播放、解碼或修改任何音訊；圖片、素材權利、答前時序、母語、雙端真實呈現及進度仍待核。
