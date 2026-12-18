# au-airport-train：逐題內容工作稿

**非正式格式、不可發布；含答案，非盲測。** 下列以固定來源對照呈現原文與已知決定，不宣稱 schema 3、原生 UI、語音、素材權利或逐語母語驗收。題前、答後與內部案例必須分開；原始已採用範圍不自動跨版。

場面基底 SHA `fa1017ee3dc3b2e75fb4508b4fcc8b4b730d16427ab09317f7893b51ab904a7e`；題級證據 SHA `950287f2496b34e7375d46942f499e74c046793b290c5f854fb20e0e55d8ffff`；日文字幕收件 SHA `81e2b37945974570040793cc14b6729e97b0aa06df9963daeb763bde0debe4ba`。來源細節與收件仍見同場既有工作稿。

- 機場 02 已採用繁簡前提為同一張成人非接觸卡本週首次在機場站進出閘；日文題前僅候選。站費結果為答後／內部，不得提前顯示。交接 SHA `90236cdaab2a72c0fd11fb427c198214a5efc9b05b4d656064211a98639df95e`。

## au-airport-train.airport-01

- 說話者／角色：["station-staff", "station-staff", "station-staff"]
- 題前（候選）：{"ja": "利用可能なカードを持って、入場改札の前にいます。", "zh-Hans": "你持卡站在进站闸机前。", "zh-Hant": "持可用卡在進站閘門前"}
- 選項：[{"correct": true, "id": "a", "text": {"ja": "カードを読み取り機にタッチして入場する", "zh-Hans": "卡碰读卡器进站", "zh-Hant": "卡碰讀卡機進站"}}, {"correct": false, "id": "b", "text": {"ja": "改札に現金を入れる", "zh-Hans": "投现金入闸机", "zh-Hant": "投現金入閘門"}}, {"correct": false, "id": "c", "text": {"ja": "券売機でパスポートを受け取る", "zh-Hans": "在售票机取回护照", "zh-Hant": "在售票機取回護照"}}]
- 正選 ID：["a"]
- 回應：{"actionInstruction": {"zh-Hans": "在讀卡機感應卡｜進站 tap on。", "zh-Hant": "在讀卡機感應卡｜進站 tap on。"}, "audio": null, "presentation": "action", "text": "在讀卡機感應卡｜進站 tap on。", "voice": null}
- 答後解說：{"ja": "カードを読み取り機にタッチして入場します。", "zh-Hans": "用卡碰读卡器进站；仅为示意，不会扣款。", "zh-Hant": "請用卡在讀卡機感應進站。"}
- 問法／畫面 au-airport-train.airport-01.p1：{"audio_sha_if_named": "feeb6266ff3d7d267bbffd0f4a645b1e8ce62a64aed788a9a3c50696230196eb", "screen": null, "text": "Tap your card to enter."}
- 問法／畫面 au-airport-train.airport-01.p2：{"audio_sha_if_named": "a5c9632c8327f253e92b29b4664eb031987225422a26e4842aa412cd867543f9", "screen": null, "text": "Please tap on at the gate."}
- 問法／畫面 au-airport-train.airport-01.p3：{"audio_sha_if_named": "30d7d7e89197be5cb2a52e15c3b6e469d1a9d23acee00917fee9dc2071bf07f0", "screen": null, "text": "Tap your card at the reader to go in."}
- 來源題版與題級收件範圍：{"review_status": null, "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0"}
- 答後個案／動作證據（僅依其時序，不代表事件成功）：{}
- 同版日文審稿紀錄（下列各自來源版；僅音檔 SHA 匹配才與此稿音軌對齊，畫面日文維持答後／版次封鎖）：[{"ja": "入場するにはカードをタッチしてください。", "matches_current_audio_bytes": true, "source_audio_sha256": "feeb6266ff3d7d267bbffd0f4a645b1e8ce62a64aed788a9a3c50696230196eb", "source_sha256": "9fb01780096f17519dc85ddc9125c908d6b815bbb68e62484cdce479a4a9ef61", "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "改札で入場時にタッチしてください。", "matches_current_audio_bytes": true, "source_audio_sha256": "a5c9632c8327f253e92b29b4664eb031987225422a26e4842aa412cd867543f9", "source_sha256": "9fb01780096f17519dc85ddc9125c908d6b815bbb68e62484cdce479a4a9ef61", "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "入場するには読み取り機にカードをタッチしてください。", "matches_current_audio_bytes": true, "source_audio_sha256": "30d7d7e89197be5cb2a52e15c3b6e469d1a9d23acee00917fee9dc2071bf07f0", "source_sha256": "9fb01780096f17519dc85ddc9125c908d6b815bbb68e62484cdce479a4a9ef61", "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}]
- 圖片與詞條來源、權利、版本和時序：見該場既有逐題證據及 SHA；本稿不表示素材已搬入或使用許可成立。

## au-airport-train.airport-02

- **較新採用前提與答後欄位（不得沿用下方舊版 goal）：** [{"accepted_source_pointer": "scenes[au-airport-train].questions[1].learner_facing.zh-Hant.before", "baseline_value": "本例使用成人非接觸式卡，這週第一次由機場站搭乘。聽站務員說明費用，選擇意思。", "candidate_target_for_comparison": "goal.zh-Hant", "status": "content_mapping_only_not_runtime", "value": "本例使用成人非接觸式卡，這張卡本週首次在機場站進出閘。聽站務員說明費用，選擇意思。"}, {"accepted_source_pointer": "scenes[au-airport-train].questions[1].learner_facing.zh-Hant.after_feedback", "baseline_value": "此例機場站費另加於車資；實際扣款受每週上限等條件影響。", "candidate_target_for_comparison": "explanation.zh-Hant", "status": "content_mapping_only_not_runtime", "value": "此例機場站費另加於車資；實際扣款受每週上限等條件影響。"}, {"accepted_source_pointer": "scenes[au-airport-train].questions[1].learner_facing.zh-Hans.before", "baseline_value": "本例使用成人非接触式卡，这周第一次从机场站乘车。", "candidate_target_for_comparison": "goal.zh-Hans", "status": "content_mapping_only_not_runtime", "value": "本例使用成人非接触式卡，这张卡本周首次在机场站进出闸。"}, {"accepted_source_pointer": "scenes[au-airport-train].questions[1].learner_facing.zh-Hans.after_feedback", "baseline_value": "此例站费另加于车费；实际扣款受每周上限及其他条件影响。", "candidate_target_for_comparison": "explanation.zh-Hans", "status": "content_mapping_only_not_runtime", "value": "此例站费另加于车费；实际扣款受每周上限及其他条件影响。"}, {"accepted_source_pointer": "scenes[au-airport-train].questions[1].localized_ja_before_review_candidate", "baseline_value": "成人用の非接触カードで、今週初めて空港駅から乗ります。駅員の料金説明を聞き、意味を選んでください。", "candidate_target_for_comparison": "goal.ja", "status": "review_candidate_only_not_final_ja_or_runtime", "value": "この成人用の非接触カードを使い、今週初めて空港駅の改札を通ります。駅員の料金説明を聞き、意味を選んでください。"}]
- 內部案例（不得題前顯示站費結果）：{"source_pointer": "questions[1].situation_internal", "status": "internal only; do not render as before without independent mapping", "value": "本例同一張成人非接觸卡本週首次在機場站進出閘；內部計費前提為本趟須付站費，答題前不得直接顯示此結果"}
- 說話者／角色：["station-staff", "station-staff", "station-staff"]
- 歷史基底題前（已由上方繁簡版本取代，日文待審）：{"ja": "成人用の非接触カードで、今週初めて空港駅から乗ります。駅員の料金説明を聞き、意味を選んでください。", "zh-Hans": "本例使用成人非接触式卡，这周第一次从机场站乘车。", "zh-Hant": "本例使用成人非接觸式卡，這週第一次由機場站搭乘。聽站務員說明費用，選擇意思。"}
- 選項：[{"correct": true, "id": "a", "text": {"ja": "空港駅の駅利用料が運賃に加算される", "zh-Hans": "这趟的机场站费另加于车费", "zh-Hant": "這趟的機場站費另加於車資"}}, {"correct": false, "id": "b", "text": {"ja": "駅利用料は運賃に含まれている", "zh-Hans": "这趟的车站费已包含于车费", "zh-Hant": "這趟的站費已包含於車資"}}, {"correct": false, "id": "c", "text": {"ja": "運賃は一切かからない", "zh-Hans": "这趟完全不收车费", "zh-Hant": "這趟完全不收車資"}}]
- 正選 ID：["a"]
- 回應：{"audio": "0e6e41db5bfd7de8ca720df0b90bab6790f107d166eb5dfaa5eb989fb5c3dbf4.mp3", "text": "I understand.", "voice": "en-AU-Chirp3-HD-Orus"}
- 答後解說：{"ja": "この例では空港駅の駅利用料が運賃に加算されます。実際の請求額は週間上限などの条件に左右されます。", "zh-Hans": "此例站费另加于车费；实际扣款受每周上限及其他条件影响。", "zh-Hant": "此例機場站費另加於車資；實際扣款受每週上限等條件影響。"}
- 問法／畫面 au-airport-train.airport-02.p1：{"audio_sha_if_named": "37e9e432bb896d56d7abbaa5ca827ee8c293103151c636eff80585524ba19b70", "screen": null, "text": "For this trip, there's a station access fee on top of the train fare."}
- 問法／畫面 au-airport-train.airport-02.p2：{"audio_sha_if_named": "a1ac14821efc4d429d4fd2f696e15734a96b813aff93af0093e476f12add1eae", "screen": null, "text": "For your trip, the airport station fee is extra to the train fare."}
- 問法／畫面 au-airport-train.airport-02.p3：{"audio_sha_if_named": "0445775745823677298f4702e1ad241847d37f7b8910126b5e34689a00d27621", "screen": null, "text": "This trip also has an airport station access fee on top of the fare."}
- 來源題版與題級收件範圍：{"review_status": null, "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0"}
- 答後個案／動作證據（僅依其時序，不代表事件成功）：{}
- 同版日文審稿紀錄（下列各自來源版；僅音檔 SHA 匹配才與此稿音軌對齊，畫面日文維持答後／版次封鎖）：[{"ja": "この乗車では、運賃に加えて駅の利用料がかかります。", "matches_current_audio_bytes": true, "source_audio_sha256": "37e9e432bb896d56d7abbaa5ca827ee8c293103151c636eff80585524ba19b70", "source_sha256": "9fb01780096f17519dc85ddc9125c908d6b815bbb68e62484cdce479a4a9ef61", "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "この乗車では、運賃とは別に空港駅の利用料がかかります。", "matches_current_audio_bytes": true, "source_audio_sha256": "a1ac14821efc4d429d4fd2f696e15734a96b813aff93af0093e476f12add1eae", "source_sha256": "9fb01780096f17519dc85ddc9125c908d6b815bbb68e62484cdce479a4a9ef61", "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "この乗車では、運賃に加えて空港駅の利用料もかかります。", "matches_current_audio_bytes": true, "source_audio_sha256": "0445775745823677298f4702e1ad241847d37f7b8910126b5e34689a00d27621", "source_sha256": "9fb01780096f17519dc85ddc9125c908d6b815bbb68e62484cdce479a4a9ef61", "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "分かりました。", "matches_current_audio_bytes": true, "source_audio_sha256": "0e6e41db5bfd7de8ca720df0b90bab6790f107d166eb5dfaa5eb989fb5c3dbf4", "source_sha256": "9fb01780096f17519dc85ddc9125c908d6b815bbb68e62484cdce479a4a9ef61", "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "response", "variant": null}]
- 圖片與詞條來源、權利、版本和時序：見該場既有逐題證據及 SHA；本稿不表示素材已搬入或使用許可成立。

## au-airport-train.airport-03

- 說話者／角色：["station-staff", "station-staff", "station-staff"]
- 題前（候選）：{"ja": "目的地として Parramatta が表示されています。", "zh-Hans": "画面显示目的地 Parramatta。", "zh-Hant": "目標目的地已顯示 Parramatta"}
- 選項：[{"correct": true, "id": "a", "text": {"ja": "Parramatta", "zh-Hans": "Parramatta", "zh-Hant": "Parramatta"}}, {"correct": false, "id": "b", "text": {"ja": "Central", "zh-Hans": "Central", "zh-Hant": "Central"}}, {"correct": false, "id": "c", "text": {"ja": "Airport", "zh-Hans": "Airport", "zh-Hant": "Airport"}}]
- 正選 ID：["a"]
- 回應：{"audio": "f7129f521b9af02aa1bfd52cdb88419d22d230133a966295a2d7830514bb8a4b.mp3", "text": "Parramatta.", "voice": "en-AU-Chirp3-HD-Orus"}
- 答後解說：{"ja": "この例の目的地は Parramatta です。", "zh-Hans": "回答 Parramatta。", "zh-Hant": "此例目的地是 Parramatta。"}
- 問法／畫面 au-airport-train.airport-03.p1：{"audio_sha_if_named": "d07d6ffaca7f24e1ed62ee4d3706e0ad69ec558cc9fe5566ea18b2ec94518fea", "screen": null, "text": "Where are you travelling to?"}
- 問法／畫面 au-airport-train.airport-03.p2：{"audio_sha_if_named": "684a3a186cbf3dd79c1eb4e7f97424d5ac8e6e52eb966f61999176e1970a0421", "screen": null, "text": "Which station are you going to?"}
- 問法／畫面 au-airport-train.airport-03.p3：{"audio_sha_if_named": "039cc1ee517040eb4139609af992373efa244c2209aec6d0fe9945c6f14b653d", "screen": null, "text": "Where would you like to go?"}
- 來源題版與題級收件範圍：{"review_status": null, "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0"}
- 答後個案／動作證據（僅依其時序，不代表事件成功）：{}
- 同版日文審稿紀錄（下列各自來源版；僅音檔 SHA 匹配才與此稿音軌對齊，畫面日文維持答後／版次封鎖）：[{"ja": "どちらへ行かれますか。", "matches_current_audio_bytes": true, "source_audio_sha256": "d07d6ffaca7f24e1ed62ee4d3706e0ad69ec558cc9fe5566ea18b2ec94518fea", "source_sha256": "9fb01780096f17519dc85ddc9125c908d6b815bbb68e62484cdce479a4a9ef61", "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "どの駅へ行かれますか。", "matches_current_audio_bytes": true, "source_audio_sha256": "684a3a186cbf3dd79c1eb4e7f97424d5ac8e6e52eb966f61999176e1970a0421", "source_sha256": "9fb01780096f17519dc85ddc9125c908d6b815bbb68e62484cdce479a4a9ef61", "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "どちらへ行かれますか。", "matches_current_audio_bytes": true, "source_audio_sha256": "039cc1ee517040eb4139609af992373efa244c2209aec6d0fe9945c6f14b653d", "source_sha256": "9fb01780096f17519dc85ddc9125c908d6b815bbb68e62484cdce479a4a9ef61", "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "パラマタです。", "matches_current_audio_bytes": true, "source_audio_sha256": "f7129f521b9af02aa1bfd52cdb88419d22d230133a966295a2d7830514bb8a4b", "source_sha256": "9fb01780096f17519dc85ddc9125c908d6b815bbb68e62484cdce479a4a9ef61", "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "response", "variant": null}]
- 圖片與詞條來源、權利、版本和時序：見該場既有逐題證據及 SHA；本稿不表示素材已搬入或使用許可成立。

## au-airport-train.airport-04

- 說話者／角色：["station-staff", "station-staff", "station-staff"]
- 題前（候選）：{"ja": "目的地は Parramatta です。乗り換え場所について駅員の案内を聞いて選んでください。", "zh-Hans": "目的地是 Parramatta；你向站务员询问换乘。听指示，选择换车地点。", "zh-Hant": "目的地是 Parramatta；你向站務員詢問轉乘。聽指示，選擇換車地點。"}
- 選項：[{"correct": true, "id": "a", "text": {"ja": "Central で乗り換える", "zh-Hans": "在 Central 换车", "zh-Hant": "在 Central 換車"}}, {"correct": false, "id": "b", "text": {"ja": "Central で改札を出て移動を終える", "zh-Hans": "在 Central 出站结束行程", "zh-Hant": "在 Central 出站結束行程"}}, {"correct": false, "id": "c", "text": {"ja": "空港でそのまま待つ", "zh-Hans": "在机场原地等候", "zh-Hant": "在機場原地等候"}}]
- 正選 ID：["a"]
- 回應：{"audio": "32255efb2f3baac5dcac687fdd64d5b50acde6513114d49643ebbf5fb8c67f47.mp3", "text": "Change at Central.", "voice": "en-AU-Chirp3-HD-Orus"}
- 答後解說：{"ja": "この例では Central で乗り換えます。実際の経路は公式情報を確認してください。", "zh-Hans": "本例在 Central 换车；出发前须查看实际行程。", "zh-Hant": "此例請在 Central 換車；實際行程請查官方資訊。"}
- 問法／畫面 au-airport-train.airport-04.p1：{"audio_sha_if_named": "3c669cabb52c5044f9001777561a17e328eb3ae29effa06e5d2c2952ae750480", "screen": null, "text": "Change trains at Central."}
- 問法／畫面 au-airport-train.airport-04.p2：{"audio_sha_if_named": "0f5f3b16e57f55ca2d788e19dae5446281c1bb4b4d8d577a22353a1c106108ee", "screen": null, "text": "You'll need to change at Central."}
- 問法／畫面 au-airport-train.airport-04.p3：{"audio_sha_if_named": "876ead92348ea23efb95c77acbb491e28e151580c11740cc4106c616f6b77e86", "screen": null, "text": "At Central, transfer to the other train."}
- 來源題版與題級收件範圍：{"review_status": null, "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0"}
- 答後個案／動作證據（僅依其時序，不代表事件成功）：{}
- 同版日文審稿紀錄（下列各自來源版；僅音檔 SHA 匹配才與此稿音軌對齊，畫面日文維持答後／版次封鎖）：[{"ja": "セントラル駅で乗り換えてください。", "matches_current_audio_bytes": true, "source_audio_sha256": "3c669cabb52c5044f9001777561a17e328eb3ae29effa06e5d2c2952ae750480", "source_sha256": "9fb01780096f17519dc85ddc9125c908d6b815bbb68e62484cdce479a4a9ef61", "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "セントラル駅で乗り換える必要があります。", "matches_current_audio_bytes": true, "source_audio_sha256": "0f5f3b16e57f55ca2d788e19dae5446281c1bb4b4d8d577a22353a1c106108ee", "source_sha256": "9fb01780096f17519dc85ddc9125c908d6b815bbb68e62484cdce479a4a9ef61", "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "セントラル駅で別の列車に乗り換えてください。", "matches_current_audio_bytes": true, "source_audio_sha256": "876ead92348ea23efb95c77acbb491e28e151580c11740cc4106c616f6b77e86", "source_sha256": "9fb01780096f17519dc85ddc9125c908d6b815bbb68e62484cdce479a4a9ef61", "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "セントラル駅で乗り換えます。", "matches_current_audio_bytes": true, "source_audio_sha256": "32255efb2f3baac5dcac687fdd64d5b50acde6513114d49643ebbf5fb8c67f47", "source_sha256": "9fb01780096f17519dc85ddc9125c908d6b815bbb68e62484cdce479a4a9ef61", "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "response", "variant": null}]
- 圖片與詞條來源、權利、版本和時序：見該場既有逐題證據及 SHA；本稿不表示素材已搬入或使用許可成立。

## au-airport-train.airport-05

- 說話者／角色：["station-staff", "station-staff", "station-staff"]
- 題前（候選）：{"ja": "目的地の改札に到着しました。入場時と同じカードを持っています。", "zh-Hans": "你已到最终目的地的闸机，手上是进站使用的同一张卡。", "zh-Hant": "到最終目的地閘門；卡與進站相同"}
- 選項：[{"correct": true, "id": "a", "text": {"ja": "同じカードをタッチして出場する", "zh-Hans": "用同一卡感应出站", "zh-Hant": "用同一卡感應出站"}}, {"correct": false, "id": "b", "text": {"ja": "別のカードを使う", "zh-Hans": "换另一张卡", "zh-Hant": "換另一張卡"}}, {"correct": false, "id": "c", "text": {"ja": "タッチせずに出る", "zh-Hans": "不感应直接离站", "zh-Hant": "不感應直接離站"}}]
- 正選 ID：["a"]
- 回應：{"actionInstruction": {"zh-Hans": "用入站同一張卡感應出站｜離開目的站時用同一卡或裝置感應；在 Sydney Metro、Sydney Trains、NSW TrainLink Intercity 之間轉乘，如需通過閘線也依現場指示感應。", "zh-Hant": "用入站同一張卡感應出站｜離開目的站時用同一卡或裝置感應；在 Sydney Metro、Sydney Trains、NSW TrainLink Intercity 之間轉乘，如需通過閘線也依現場指示感應。"}, "audio": null, "presentation": "action", "text": "用入站同一張卡感應出站｜離開目的站時用同一卡或裝置感應；在 Sydney Metro、Sydney Trains、NSW TrainLink Intercity 之間轉乘，如需通過閘線也依現場指示感應。", "voice": null}
- 答後解說：{"ja": "出場時は入場時と同じカードまたは端末をタッチします。", "zh-Hans": "用同一卡感应出站；需要通过其他闸线时也应依指示感应。", "zh-Hant": "出站時請使用與進站相同的卡或裝置感應。"}
- 問法／畫面 au-airport-train.airport-05.p1：{"audio_sha_if_named": "9ba2571d65165a0603224f92afd5e36867bee46d8aa631fc6b3bc618c3d99bc9", "screen": null, "text": "Remember to tap off when you leave the station."}
- 問法／畫面 au-airport-train.airport-05.p2：{"audio_sha_if_named": "3276586bdceeb9181828f8c9ab7091c0759f64946cadec9b5fd0434c70fa04f3", "screen": null, "text": "Tap off at the exit gate."}
- 問法／畫面 au-airport-train.airport-05.p3：{"audio_sha_if_named": "8e69814db5fbc160511acdc8e84db438b84844498f5481347749ffa3dfe5f4a2", "screen": null, "text": "Don't forget to tap off as you exit."}
- 來源題版與題級收件範圍：{"review_status": null, "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0"}
- 答後個案／動作證據（僅依其時序，不代表事件成功）：{}
- 同版日文審稿紀錄（下列各自來源版；僅音檔 SHA 匹配才與此稿音軌對齊，畫面日文維持答後／版次封鎖）：[{"ja": "駅を出るときに忘れずにタッチしてください。", "matches_current_audio_bytes": true, "source_audio_sha256": "9ba2571d65165a0603224f92afd5e36867bee46d8aa631fc6b3bc618c3d99bc9", "source_sha256": "9fb01780096f17519dc85ddc9125c908d6b815bbb68e62484cdce479a4a9ef61", "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "出口の改札でタッチしてください。", "matches_current_audio_bytes": true, "source_audio_sha256": "3276586bdceeb9181828f8c9ab7091c0759f64946cadec9b5fd0434c70fa04f3", "source_sha256": "9fb01780096f17519dc85ddc9125c908d6b815bbb68e62484cdce479a4a9ef61", "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "出るときに忘れずにタッチしてください。", "matches_current_audio_bytes": true, "source_audio_sha256": "8e69814db5fbc160511acdc8e84db438b84844498f5481347749ffa3dfe5f4a2", "source_sha256": "9fb01780096f17519dc85ddc9125c908d6b815bbb68e62484cdce479a4a9ef61", "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}]
- 圖片與詞條來源、權利、版本和時序：見該場既有逐題證據及 SHA；本稿不表示素材已搬入或使用許可成立。

## au-airport-train.airport-06

- 說話者／角色：["screen", "screen", "screen"]
- 題前（候選）：{"ja": "カードを持って架空の入場改札の前にいます。画面を読み、次の操作を選んでください。", "zh-Hans": "你持卡站在虚构的进站闸机前。请阅读屏幕并选择下一步。", "zh-Hant": "你持卡站在虛構的進站閘門前。請閱讀畫面並選擇下一步。"}
- 選項：[{"correct": true, "id": "a", "text": {"ja": "カードをタッチして入場する", "zh-Hans": "用卡感应进站", "zh-Hant": "用卡感應進站"}}, {"correct": false, "id": "b", "text": {"ja": "現金を入れる", "zh-Hans": "放入现金", "zh-Hant": "放入現金"}}, {"correct": false, "id": "c", "text": {"ja": "キャンセルを押して入場しない", "zh-Hans": "按取消不进站", "zh-Hant": "按取消不進站"}}]
- 正選 ID：["a"]
- 回應：{"actionInstruction": {"zh-Hans": "卡片碰讀卡機｜三版均是進站待感應畫面，非真實閘門文案。", "zh-Hant": "卡片碰讀卡機｜三版均是進站待感應畫面，非真實閘門文案。"}, "audio": null, "presentation": "action", "text": "卡片碰讀卡機｜三版均是進站待感應畫面，非真實閘門文案。", "voice": null}
- 答後解說：{"ja": "カードをタッチして入場します。", "zh-Hans": "用卡感应进站；仅为示意，不会扣款。", "zh-Hant": "請用卡感應進站。"}
- 問法／畫面 au-airport-train.airport-06.p1：{"audio_sha_if_named": null, "screen": {"buttons": [], "detail": null, "heading": "Tap on", "interaction": "read-only"}, "text": null}
- 問法／畫面 au-airport-train.airport-06.p2：{"audio_sha_if_named": null, "screen": {"buttons": [], "detail": null, "heading": "Tap card to enter", "interaction": "read-only"}, "text": null}
- 問法／畫面 au-airport-train.airport-06.p3：{"audio_sha_if_named": null, "screen": {"buttons": [], "detail": null, "heading": "Please tap your card to enter", "interaction": "read-only"}, "text": null}
- 來源題版與題級收件範圍：{"review_status": null, "source_version": "calibration-delivery-v6:c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0"}
- 答後個案／動作證據（僅依其時序，不代表事件成功）：{}
- 圖片與詞條來源、權利、版本和時序：見該場既有逐題證據及 SHA；本稿不表示素材已搬入或使用許可成立。

## 限制與後續

原生候選、標題摘要與畫面不是正式 schema 3 資料。來源標示已採用的部分仍須核對實際承載與時序；未確定的角色、圖鑑、音訊權利、母語、無障礙與裝置不得補猜。既有已確認音檔與免重聽範圍保留，本次不播放或解碼。
