# au-beach-lifeguard：逐題內容工作稿

**非正式格式、不可發布；含答案，非盲測。** 下列以固定來源對照呈現原文與已知決定，不宣稱 schema 3、原生 UI、語音、素材權利或逐語母語驗收。題前、答後與內部案例必須分開；原始已採用範圍不自動跨版。

場面基底 SHA `f661f7f78a204dc72b4ded81f201bcaf388bd737c35a4f55f8ae02c90b9ac343`；日文字幕收件 SHA `81e2b37945974570040793cc14b6729e97b0aa06df9963daeb763bde0debe4ba`。來源細節與收件仍見同場既有工作稿。

## 已採用角色及安全時序

- 角色與提示整項採用（非逐語聽審、非 UI 接線）：{
  "label_zh-Hant": "救生員",
  "label_zh-Hans": "救生员",
  "label_en": "Lifeguard",
  "label_ja": "ライフセーバー",
  "prompt_zh-Hant": "救生員說了什麼？",
  "prompt_zh-Hans": "救生员说了什么？",
  "prompt_en": "What did the lifeguard say?",
  "prompt_ja": "ライフセーバーは何と言いましたか？"
}
- return-flags 的安全補充在答對、答錯與跳過後立即顯示，不得延遲；答前隱藏。跨題提示與跳過進度方案待決。六題繁簡收件限對應版本，安全專業與正式 UI 未驗。

## au-beach-lifeguard.between-flags

- 題級繁簡採用來源版 `a5ea34de5a0bc6ee3a5b73b25bd91c10c7fe0b653e860f100ce2f57c833fc1ff`，本版 `01c4082cbd6924bf609bb980a81edd25d63def2472bea2fe08df977e75f83ab4`。
- 題前繁簡：{"zh-Hans": "海滩有救生员巡逻，红黄旗已设置。", "zh-Hant": "海灘有救生員巡邏，紅黃旗已設置。"}
- 選項繁簡：[{"id": "a", "zh-Hans": "在红黄旗之间游泳", "zh-Hant": "在紅黃旗之間游泳"}, {"id": "b", "zh-Hans": "在两旗外游泳", "zh-Hant": "在兩旗外游泳"}, {"id": "c", "zh-Hans": "沿岩石旁游泳", "zh-Hant": "沿岩石旁游泳"}]
- 正選 ID：`a`。
- 答後繁簡：{"zh-Hans": "在红黄旗之间游泳。", "zh-Hant": "在紅黃旗之間游泳。"}
- 答後個案：null
- 回應：{"action_zh-Hant": "只在紅黃旗之間游泳", "spoken_en_AU": "Okay.", "zh-Hans": "好的。", "zh-Hant": "好的。"}
- 問法／回應：Please swim between the red and yellow flags.；音檔 SHA `e29ff224a663e9e7a8fc6a06780e68f4e85fdf947bc543a2215264e9d2f2d566`。
- 問法／回應：Stay between the red and yellow flags when you swim.；音檔 SHA `040156716434e6f2f1db69e9cf87c8375d9f29a93efbc0d441e9ea0cb8861fb3`。
- 問法／回應：Swim in between those red and yellow flags, please.；音檔 SHA `d166b7c7db6f0e09a9158ef1b77954fd89bce5f4e1a55db54dfbca83f477ccb2`。
- 問法／回應：Okay.；音檔 SHA `2b62c2e391faec7967388e8163a64f93f47df0fef67b6ece9ab7de144a8da425`。
- 同版日文審稿紀錄（下列各自來源版；僅音檔 SHA 匹配才與此稿音軌對齊，畫面日文維持答後／版次封鎖）：[{"ja": "赤と黄色の旗の間で泳いでください。", "matches_current_audio_bytes": true, "source_audio_sha256": "e29ff224a663e9e7a8fc6a06780e68f4e85fdf947bc543a2215264e9d2f2d566", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "a5ea34de5a0bc6ee3a5b73b25bd91c10c7fe0b653e860f100ce2f57c833fc1ff", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "泳ぐときは赤と黄色の旗の間にいてください。", "matches_current_audio_bytes": true, "source_audio_sha256": "040156716434e6f2f1db69e9cf87c8375d9f29a93efbc0d441e9ea0cb8861fb3", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "a5ea34de5a0bc6ee3a5b73b25bd91c10c7fe0b653e860f100ce2f57c833fc1ff", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "あの赤と黄色の旗の間で泳いでください。", "matches_current_audio_bytes": true, "source_audio_sha256": "d166b7c7db6f0e09a9158ef1b77954fd89bce5f4e1a55db54dfbca83f477ccb2", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "a5ea34de5a0bc6ee3a5b73b25bd91c10c7fe0b653e860f100ce2f57c833fc1ff", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "分かりました。", "matches_current_audio_bytes": true, "source_audio_sha256": "2b62c2e391faec7967388e8163a64f93f47df0fef67b6ece9ab7de144a8da425", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "a5ea34de5a0bc6ee3a5b73b25bd91c10c7fe0b653e860f100ce2f57c833fc1ff", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "response", "variant": null}]
- 圖片與詞條來源、權利、版本和時序：見該場既有逐題證據及 SHA；本稿不表示素材已搬入或使用許可成立。

## au-beach-lifeguard.rip-warning

- 題級繁簡採用來源版 `807eb15c3fa29b90df64756aecb4f87d270efcfc795fe2e99bae6d5d37d71cc4`，本版 `ca3423ec0910d61aa051b195faba7c8a5e5a673e9b35c17cf054ef0d8673f34e`。
- 題前繁簡：{"zh-Hans": "救生员指着海中一处，正在警告危险。", "zh-Hant": "救生員指著海中一處，正在警告危險。"}
- 選項繁簡：[{"id": "a", "zh-Hans": "那边有离岸流", "zh-Hant": "那邊有離岸流"}, {"id": "jellyfish", "zh-Hans": "那边有水母", "zh-Hant": "那邊有水母"}, {"id": "submerged-rocks", "zh-Hans": "那边有暗礁", "zh-Hant": "那邊有暗礁"}]
- 正選 ID：`a`。
- 答後繁簡：{"zh-Hans": "那边有离岸流。", "zh-Hant": "那邊有離岸流。"}
- 答後個案：null
- 回應：{"action_zh-Hant": "避開救生員指示的危險區", "spoken_en_AU": "Okay, thanks.", "zh-Hans": "好的，谢谢。", "zh-Hant": "好的，謝謝。"}
- 問法／回應：There’s a rip over there.；音檔 SHA `95fa4eaa1fc0b6a484cc1eedebb480201b6b00c47ae9ba5f50cef166fb66a412`。
- 問法／回應：There’s a rip current over there.；音檔 SHA `c6d21c65ecde28e35ad36f34692974a1e63a2ebef2f5a05ac3761497b7cde538`。
- 問法／回應：That area over there has a rip.；音檔 SHA `8f6091e71d348c51a45436670eedc5c30cab46e60828d5e0acc2af73928adc7d`。
- 問法／回應：Okay, thanks.；音檔 SHA `827e259954ba9617138378048c0746932803b62373640f8fc9b449a0933bdbf3`。
- 同版日文審稿紀錄（下列各自來源版；僅音檔 SHA 匹配才與此稿音軌對齊，畫面日文維持答後／版次封鎖）：[{"ja": "あそこに離岸流があります。", "matches_current_audio_bytes": true, "source_audio_sha256": "95fa4eaa1fc0b6a484cc1eedebb480201b6b00c47ae9ba5f50cef166fb66a412", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "807eb15c3fa29b90df64756aecb4f87d270efcfc795fe2e99bae6d5d37d71cc4", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "あそこに離岸流があります。", "matches_current_audio_bytes": true, "source_audio_sha256": "c6d21c65ecde28e35ad36f34692974a1e63a2ebef2f5a05ac3761497b7cde538", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "807eb15c3fa29b90df64756aecb4f87d270efcfc795fe2e99bae6d5d37d71cc4", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "あの辺りに離岸流があります。", "matches_current_audio_bytes": true, "source_audio_sha256": "8f6091e71d348c51a45436670eedc5c30cab46e60828d5e0acc2af73928adc7d", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "807eb15c3fa29b90df64756aecb4f87d270efcfc795fe2e99bae6d5d37d71cc4", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "分かりました。ありがとうございます。", "matches_current_audio_bytes": true, "source_audio_sha256": "827e259954ba9617138378048c0746932803b62373640f8fc9b449a0933bdbf3", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "807eb15c3fa29b90df64756aecb4f87d270efcfc795fe2e99bae6d5d37d71cc4", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "response", "variant": null}]
- 圖片與詞條來源、權利、版本和時序：見該場既有逐題證據及 SHA；本稿不表示素材已搬入或使用許可成立。

## au-beach-lifeguard.closed

- 題級繁簡採用來源版 `65683bfd1f2e00702a5d2efdead0e6779f62b90fb06f3a834c8af5ef02836cdd`，本版 `b42d931f1586aff31b11bd36ede4fb37dc1694aa96371003bbd1622b5ac1f5ed`。
- 題前繁簡：{"zh-Hans": "救生员在海滩入口发出指示。", "zh-Hant": "救生員在海灘入口發出指示。"}
- 選項繁簡：[{"id": "a", "zh-Hans": "海滩关闭，不要下水", "zh-Hant": "海灘關閉，不要下水"}, {"id": "b", "zh-Hans": "海滩开放，可以下水", "zh-Hant": "海灘開放，可以下水"}, {"id": "c", "zh-Hans": "只有游客中心关闭", "zh-Hant": "只有遊客中心關閉"}]
- 正選 ID：`a`。
- 答後繁簡：{"zh-Hans": "海滩关闭，不要下水。", "zh-Hant": "海灘關閉，不要下水。"}
- 答後個案：null
- 回應：{"action_zh-Hant": "留在岸上，不下水", "spoken_en_AU": "Okay.", "zh-Hans": "好的。", "zh-Hant": "好的。"}
- 問法／回應：The beach is closed. Please don’t enter the water.；音檔 SHA `c45cf2dae99f19400c8182192f6639d82d490d0b4ec46e5b59a97d04dd822fe3`。
- 問法／回應：The beach is closed, so stay out of the water.；音檔 SHA `7ee7bf2333095bd1a49a136ac45231347833533eb1bfa019c66a0e25009a3ed2`。
- 問法／回應：The beach is closed. Don’t go into the water.；音檔 SHA `153bd6f099bda5d3060d63d168923ec5c55c6bfc433a6f866b8a298b91a5f787`。
- 問法／回應：Okay.；音檔 SHA `f33751da5b6ea27cc2b138468448e8c3a93f887bdded23351a252d072bfa7a5e`。
- 同版日文審稿紀錄（下列各自來源版；僅音檔 SHA 匹配才與此稿音軌對齊，畫面日文維持答後／版次封鎖）：[{"ja": "ビーチは閉鎖されています。海に入らないでください。", "matches_current_audio_bytes": true, "source_audio_sha256": "c45cf2dae99f19400c8182192f6639d82d490d0b4ec46e5b59a97d04dd822fe3", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "65683bfd1f2e00702a5d2efdead0e6779f62b90fb06f3a834c8af5ef02836cdd", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "ビーチは閉鎖されているので、海に入らないでください。", "matches_current_audio_bytes": true, "source_audio_sha256": "7ee7bf2333095bd1a49a136ac45231347833533eb1bfa019c66a0e25009a3ed2", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "65683bfd1f2e00702a5d2efdead0e6779f62b90fb06f3a834c8af5ef02836cdd", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "ビーチは閉鎖されています。海に入らないでください。", "matches_current_audio_bytes": true, "source_audio_sha256": "153bd6f099bda5d3060d63d168923ec5c55c6bfc433a6f866b8a298b91a5f787", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "65683bfd1f2e00702a5d2efdead0e6779f62b90fb06f3a834c8af5ef02836cdd", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "分かりました。", "matches_current_audio_bytes": true, "source_audio_sha256": "f33751da5b6ea27cc2b138468448e8c3a93f887bdded23351a252d072bfa7a5e", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "65683bfd1f2e00702a5d2efdead0e6779f62b90fb06f3a834c8af5ef02836cdd", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "response", "variant": null}]
- 圖片與詞條來源、權利、版本和時序：見該場既有逐題證據及 SHA；本稿不表示素材已搬入或使用許可成立。

## au-beach-lifeguard.help

- 題級繁簡採用來源版 `62916e5d621173f91255da3ebdbabb887aad01a3f301387969a0978205fa9284`，本版 `e78b67283a411599d7e09a3d188f449f132f2f85948cb71c5efb941916a64b5a`。
- 題前繁簡：{"zh-Hans": "救生员正在说明万一需要救援的求救方式。", "zh-Hant": "救生員正在說明萬一需要救援的求救方式。"}
- 選項繁簡：[{"id": "a", "zh-Hans": "需要帮助时举手并呼救", "zh-Hant": "需要幫忙時舉手並呼救"}, {"id": "raise-only", "zh-Hans": "需要帮助时举手但不要呼救", "zh-Hant": "需要幫忙時舉手但不要呼救"}, {"id": "call-only", "zh-Hans": "需要帮助时呼救但不要举手", "zh-Hant": "需要幫忙時呼救但不要舉手"}]
- 正選 ID：`a`。
- 答後繁簡：{"zh-Hans": "需要帮助时举手并呼救。", "zh-Hant": "需要幫忙時舉手並呼救。"}
- 答後個案：null
- 回應：{"action_zh-Hant": "需要幫忙時舉手並呼救", "spoken_en_AU": "Okay.", "zh-Hans": "好的。", "zh-Hant": "好的。"}
- 問法／回應：If you need help, raise your arm and call out.；音檔 SHA `a61c7a116455c5a9fac2aaa82ed036910e7beca22aa45cefc672a8f337b2f8b1`。
- 問法／回應：Raise your arm and call out if you need help.；音檔 SHA `c3eca072a5fa3e8b523a07934ea9cfe514495d0f54767ad44889e3e599499f0c`。
- 問法／回應：If you need help, put your arm up and call out.；音檔 SHA `a5d26f1d9baa66b9c7b2be7e97022b87a58df6f7859954b86b1d1600e2c60e64`。
- 問法／回應：Okay.；音檔 SHA `bbf850404ce4b87e7f839196538d77e55f676c6f29df29e481830424112f5624`。
- 同版日文審稿紀錄（下列各自來源版；僅音檔 SHA 匹配才與此稿音軌對齊，畫面日文維持答後／版次封鎖）：[{"ja": "助けが必要なときは、腕を上げて、大声で助けを呼んでください。", "matches_current_audio_bytes": true, "source_audio_sha256": "a61c7a116455c5a9fac2aaa82ed036910e7beca22aa45cefc672a8f337b2f8b1", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "62916e5d621173f91255da3ebdbabb887aad01a3f301387969a0978205fa9284", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "助けが必要なときは、腕を上げて、大声で助けを呼んでください。", "matches_current_audio_bytes": true, "source_audio_sha256": "c3eca072a5fa3e8b523a07934ea9cfe514495d0f54767ad44889e3e599499f0c", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "62916e5d621173f91255da3ebdbabb887aad01a3f301387969a0978205fa9284", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "助けが必要なときは、腕を上げて、大声で助けを呼んでください。", "matches_current_audio_bytes": true, "source_audio_sha256": "a5d26f1d9baa66b9c7b2be7e97022b87a58df6f7859954b86b1d1600e2c60e64", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "62916e5d621173f91255da3ebdbabb887aad01a3f301387969a0978205fa9284", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "分かりました。", "matches_current_audio_bytes": true, "source_audio_sha256": "bbf850404ce4b87e7f839196538d77e55f676c6f29df29e481830424112f5624", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "62916e5d621173f91255da3ebdbabb887aad01a3f301387969a0978205fa9284", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "response", "variant": null}]
- 圖片與詞條來源、權利、版本和時序：見該場既有逐題證據及 SHA；本稿不表示素材已搬入或使用許可成立。

## au-beach-lifeguard.return-flags

- 題級繁簡採用來源版 `ee08baad2d52d308d09b6dd1f60cf88c583b4094a961bf040b49f1b035e07667`，本版 `4639471a91bc2aac4c00dbb2db6cb659774de04e81cfb015354c54cfb8e01495`。
- 題前繁簡：{"zh-Hans": "你在海边水中，救生员向你说话。", "zh-Hant": "你在海邊水中，救生員向你說話。"}
- 選項繁簡：[{"id": "a", "zh-Hans": "回到旗子之间", "zh-Hant": "回到旗子之間"}, {"id": "b", "zh-Hans": "往旗子外游", "zh-Hant": "往旗子外游"}, {"id": "c", "zh-Hans": "往岩石区游", "zh-Hant": "往岩石區游"}]
- 正選 ID：`a`。
- 答後繁簡：{"zh-Hans": "回到旗子之间。", "zh-Hant": "回到旗子之間。"}
- 答後個案：null
- 回應：{"action_zh-Hant": "依指示返回旗子之間", "spoken_en_AU": "Okay.", "zh-Hans": "好的。", "zh-Hant": "好的。"}
- 問法／回應：Please come back between the flags.；音檔 SHA `81dac72c385b7b4604fd29134961b589a7abe3a3ec0b143bea74a391e08718e6`。
- 問法／回應：Come back to the area between the flags, please.；音檔 SHA `4a2d44ec35278773b60342ba9dfd5738492e4de687faa6c13496a51e49244584`。
- 問法／回應：Please return to the area between the flags.；音檔 SHA `5ea90cf2e40a64284d8d161f2653c8baab50ad2acaf33981256d0dc1d1641938`。
- 問法／回應：Okay.；音檔 SHA `7327215f4ff4371afcd3a3d550c291eeaa6b3976c9da1896b2ccff1ed5e3e405`。
- **已採用答後安全補充（答對、答錯、跳過後立即顯示）：** {"zh-Hans": "这是救生员在此例中的指示。如果被离岸流困住，保持冷静、漂浮，举手并呼救，不要逆流硬游。", "zh-Hant": "這是救生員在此例中的指示。若被離岸流困住，保持冷靜、漂浮，舉手並呼救，不要逆流硬游。"}
- 同版日文審稿紀錄（下列各自來源版；僅音檔 SHA 匹配才與此稿音軌對齊，畫面日文維持答後／版次封鎖）：[{"ja": "旗の間に戻ってください。", "matches_current_audio_bytes": true, "source_audio_sha256": "81dac72c385b7b4604fd29134961b589a7abe3a3ec0b143bea74a391e08718e6", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "ee08baad2d52d308d09b6dd1f60cf88c583b4094a961bf040b49f1b035e07667", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "旗の間の区域に戻ってください。", "matches_current_audio_bytes": true, "source_audio_sha256": "4a2d44ec35278773b60342ba9dfd5738492e4de687faa6c13496a51e49244584", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "ee08baad2d52d308d09b6dd1f60cf88c583b4094a961bf040b49f1b035e07667", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "旗の間の区域に戻ってください。", "matches_current_audio_bytes": true, "source_audio_sha256": "5ea90cf2e40a64284d8d161f2653c8baab50ad2acaf33981256d0dc1d1641938", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "ee08baad2d52d308d09b6dd1f60cf88c583b4094a961bf040b49f1b035e07667", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "分かりました。", "matches_current_audio_bytes": true, "source_audio_sha256": "7327215f4ff4371afcd3a3d550c291eeaa6b3976c9da1896b2ccff1ed5e3e405", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "ee08baad2d52d308d09b6dd1f60cf88c583b4094a961bf040b49f1b035e07667", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "response", "variant": null}]
- 圖片與詞條來源、權利、版本和時序：見該場既有逐題證據及 SHA；本稿不表示素材已搬入或使用許可成立。

## au-beach-lifeguard.safety-signs

- 題級繁簡採用來源版 `418333fc48eb95aec5d03ea6b3490d99554fba16d91fef610b7516c63949fdd3`，本版 `806b09970a42abc03934b6bd6b3759f9e059918a439dee85ec765afa5893e1ec`。
- 題前繁簡：{"zh-Hans": "你想下水，救生员提醒你先确认环境。", "zh-Hant": "你想下水，救生員提醒你先確認環境。"}
- 選項繁簡：[{"id": "a", "zh-Hans": "下水前看安全标示", "zh-Hant": "下水前看安全標示"}, {"id": "water-temperature", "zh-Hans": "下水前查看水温信息", "zh-Hant": "下水前查看水溫資訊"}, {"id": "patrol-hours", "zh-Hans": "下水前查看救生员巡逻时间", "zh-Hant": "下水前查看救生員巡邏時間"}]
- 正選 ID：`a`。
- 答後繁簡：{"zh-Hans": "下水前看安全标示。", "zh-Hant": "下水前看安全標示。"}
- 答後個案：null
- 回應：{"action_zh-Hant": "入水前查看安全標示", "spoken_en_AU": "Okay, thanks.", "zh-Hans": "好的，谢谢。", "zh-Hant": "好的，謝謝。"}
- 問法／回應：Check the safety signs before you go in.；音檔 SHA `8a9926eaadc927aa884b8f057c8c3fd9e86673b453f374c1d6586edadcb4cda7`。
- 問法／回應：Please read the safety signs before entering the water.；音檔 SHA `1f1eb8bf36053212095f14844ce8dc9751072d23efbcb3656d7f5b70994d3927`。
- 問法／回應：Before you go in, check the beach safety signs.；音檔 SHA `7685a61d29fd83e3e4f2ac49a0915dbbf437e904dd11d3dc71d9015ce9d0a620`。
- 問法／回應：Okay, thanks.；音檔 SHA `af1a9854b9f0b415c1c7f226266be4cc4a12239f7b4630af2d252f2ac5a25611`。
- 同版日文審稿紀錄（下列各自來源版；僅音檔 SHA 匹配才與此稿音軌對齊，畫面日文維持答後／版次封鎖）：[{"ja": "入る前に安全標識を確認してください。", "matches_current_audio_bytes": true, "source_audio_sha256": "8a9926eaadc927aa884b8f057c8c3fd9e86673b453f374c1d6586edadcb4cda7", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "418333fc48eb95aec5d03ea6b3490d99554fba16d91fef610b7516c63949fdd3", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "海に入る前に安全標識を読んでください。", "matches_current_audio_bytes": true, "source_audio_sha256": "1f1eb8bf36053212095f14844ce8dc9751072d23efbcb3656d7f5b70994d3927", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "418333fc48eb95aec5d03ea6b3490d99554fba16d91fef610b7516c63949fdd3", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "入る前にビーチの安全標識を確認してください。", "matches_current_audio_bytes": true, "source_audio_sha256": "7685a61d29fd83e3e4f2ac49a0915dbbf437e904dd11d3dc71d9015ce9d0a620", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "418333fc48eb95aec5d03ea6b3490d99554fba16d91fef610b7516c63949fdd3", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "phrasing", "variant": null}, {"ja": "分かりました。ありがとうございます。", "matches_current_audio_bytes": true, "source_audio_sha256": "af1a9854b9f0b415c1c7f226266be4cc4a12239f7b4630af2d252f2ac5a25611", "source_sha256": "4df9cf0a0a1a9a06cb1b42e090a88a78cef853a4ca4d38e0bee57ad0738f9e91", "source_version": "418333fc48eb95aec5d03ea6b3490d99554fba16d91fef610b7516c63949fdd3", "timing": "blocked_until_post_answer_and_audio_alignment_defined", "type": "response", "variant": null}]
- 圖片與詞條來源、權利、版本和時序：見該場既有逐題證據及 SHA；本稿不表示素材已搬入或使用許可成立。

## 限制與後續

原生候選、標題摘要與畫面不是正式 schema 3 資料。來源標示已採用的部分仍須核對實際承載與時序；未確定的角色、圖鑑、音訊權利、母語、無障礙與裝置不得補猜。既有已確認音檔與免重聽範圍保留，本次不播放或解碼。
