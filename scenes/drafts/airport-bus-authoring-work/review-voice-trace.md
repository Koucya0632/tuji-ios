# 機場巴士 review 聲線來源差額（待獨立審查）

只讀文字清冊及檔案 bytes 雜湊；沒有播放、解碼、合成或呼叫 TTS。現有第一問法與下列 review 清冊均為 `ja-JP-Chirp3-HD-Aoede`，現行 validator 要求 review 聲線不同。不能只改聲線標籤或拿不同台詞／缺音床的音檔冒充替代。

## 本次有界查找

比較工作包每題 `p2`、`p3` 逐字、清冊速度、音床及選定 SHA；`scenes-jp-travel-01/media-production-v1/manifest-v2.json` SHA `c3ee18b4c2231f74b4acb5030a96be1e4b005981ca9750b347482ae588244beb` 的 12 筆均為 Aoede，與工作檔 bytes 逐筆一致。p2 為自然速度乾聲；p3 記 `atempo=1.25` 並混入該場音床，非直接把乾音視為成品。音床清冊 SHA `9c99acaac5a707b06141c1d43e38b0d771e7d7cb6d46f11c80ef2b0f35118bdf`，其來源、實際使用與權利需按既有製作證據另核。

另對 `docs/content/scenes-jp-travel-01` 及 `docs/content/scenes-three-audiences` 內以完整 12 個問法 ID 命中的 159 個 JSON 逐筆解析，抽取同物件 `id`／`audio_id`／`job_id` 和 `voice`；具體檔名、SHA、計數及 12 筆指標見 [固定證據](review-voice-trace.json)。所找到有顯式聲線標籤的同 ID 紀錄均為 Aoede；本次**未找到可證同題、逐字、語速、音床、不同聲線且經適用採用的替代**。依 ID 查找無法排除其他命名或缺聲線記錄，不宣稱全工作區不存在替代。用戶 12/07 題級可採用不等同各音檔逐段聽審或新音採用；校準免重聽不得擴大。本場中央駅已採用候選 A 只限 `airport-bus.destination.response`，不涵蓋以下問法（`accepted-pronunciation-2026-12-02/binding.json` SHA `e291f1ca9c5df797e66cac8b32e99e4e35daaf8faad15c5cd65711dc63b14f8b`），不重新要求聽它。

## 12 個待處理 job

| 問法 ID | 固定顯示原文 | 原速度／音床 | 現選 SHA | 同 ID 顯式聲線紀錄 |
|---|---|---|---|---|
| `airport-bus.destination.p2` | 行き先はどちらですか。 | `natural`；無音床 | `d631d2b235d595050f1077999b9bf88e4bd3a6a85eedbeb80b4f194f8dcbd186` | 17 筆均 Aoede |
| `airport-bus.destination.p3` | どちらへ行かれますか。 | `1.25x via atempo`；`beds/airport-bus.wav` | `391514c082eb40dd01f5e1274b1b49f91ec6b3ec81d5bf4b805924538937225f` | 22 筆均 Aoede |
| `airport-bus.departure-time.p2` | ご希望の便は何時ですか。 | `natural`；無音床 | `7ffab774fbea3420ce82600f0bc7a3f8b09cc55e9b815fd726ac26b026466b8f` | 17 筆均 Aoede |
| `airport-bus.departure-time.p3` | 何時の便をご利用ですか。 | `1.25x via atempo`；`beds/airport-bus.wav` | `ac84294439c0656506d957f6d28452f9aadb54fb8e4d124dda35f2eba8c032e7` | 22 筆均 Aoede |
| `airport-bus.party-size.p2` | ご乗車は何名様ですか。 | `natural`；無音床 | `bc40d55929c39d6c89355da5f739c3e5bb61118d021797b9458cc9b17cca90ba` | 17 筆均 Aoede |
| `airport-bus.party-size.p3` | お客様は何名様でしょうか。 | `1.25x via atempo`；`beds/airport-bus.wav` | `9c812fdb587b9f6dfcf705ebfefa239096803caf1e8446b64b33f0c09abd0054` | 22 筆均 Aoede |
| `airport-bus.one-way.p2` | 片道と往復、どちらになさいますか。 | `natural`；無音床 | `5eaa64118deefd25bad577817c8dabf870210b0f030308f78f32dd723f4c0a5e` | 17 筆均 Aoede |
| `airport-bus.one-way.p3` | 片道か往復か、どちらですか。 | `1.25x via atempo`；`beds/airport-bus.wav` | `161d1b71d1f9f27c63de01828e63c3731c59bfe6da6218efbc11eeb6e1b1be82` | 22 筆均 Aoede |
| `airport-bus.boarding-point.p2` | 乗り場は３番です。 | `natural`；無音床 | `04247b3b6fb19441499e152694117fbc9f254979230de5725c2a50b758209abc` | 17 筆均 Aoede |
| `airport-bus.boarding-point.p3` | ３番乗り場からご乗車ください。 | `1.25x via atempo`；`beds/airport-bus.wav` | `33b8d3861eb189e2ce1ac735cd0c00703f93db84653384a48204b9ade99a714c` | 22 筆均 Aoede |
| `airport-bus.luggage.p2` | 大きい荷物はトランクへお願いします。 | `natural`；無音床 | `06943ed69ea9db33f8ac7ee554d0403f524561449756a98909ca03e169de6db6` | 17 筆均 Aoede |
| `airport-bus.luggage.p3` | 大きなお荷物はこちらのトランクにお預けください。 | `1.25x via atempo`；`beds/airport-bus.wav` | `855ca716d283f7e4b37963bc7c838f20d80d8d3660d65d01cf187437621bc766` | 22 筆均 Aoede |

各筆若要以新音符合 validator，需先核不同聲線、送讀文字與顯示文字（例如數字假名送讀）、既定語速及 p3 混音方式，製作精確綁定的新版本，再取得適用的使用者／母語者審核及服務、音床使用權證據；成本取決於實際服務與產量，未報價。p3 的行李指向同步仍有 UI 時序要求。以上是待處理範圍，不推定必須生成為唯一工程解法；本次未生成，也未改既有已採或豁免素材。正式 App、索引與場面資料未變，內容工作包依舊不可發布。
