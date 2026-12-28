# ic-card-top-up：逐題內容工作稿

**不可發布、非盲測。** 本稿以使用者題級可採用的固定實景版本為基底，以下是題前、選項、問法、回應與答後的審閱整理；採用不推逐語逐段聽審、更新候選、聲音權利或 App。題前與答後分開，畫面不得從內部前提揭答案。

來源 `jp-ic-topup-realistic-2026-12-04/data.json` SHA `1df6298903acc57c7a2855542098483a7c00271ff4ddfb2531c696d9ff6d1fbb`；使用者匯出 SHA `0b58a6be95f7c6403f2352f4dcda1a78db0dac11cc248730f1d4aae288fe1522`、題級收件 SHA `d759898e308be41baaa252de76a6791063d60acc6cb76dd400c6d004c0742083`、素材清冊 SHA `b914eae0ba7b713c49c3412e012f504ac4fd4a8366998ee07c2029e46985b3dd`。內容原件及完整素材欄位見同場原稿；版本號逐題記錄。

## ic-card-top-up.topup-01

- 已收題版 `3de501b2a8d58de01a23cd0b257d70e09b93354b0a8ec0d831ab1edecfa51b00`；來源版 `c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0`；題級可採用，未記逐語審核。

### zh-Hant 題前／選項／答後
- 題前：你想為交通卡加值，卡片已插入機台。請閱讀畫面並選擇操作。
- 選項：[{"id": "a", "text": "選畫面中的加值鍵"}, {"id": "b", "text": "選取消"}, {"id": "c", "text": "選列印履歷"}]
- 答後：請選擇加值。

### zh-Hans 題前／選項／答後
- 題前：你想为交通卡充值，卡片已插入机器。请阅读屏幕并选择操作。
- 選項：[{"id": "a", "text": "选择画面中的充值键"}, {"id": "b", "text": "选择取消"}, {"id": "c", "text": "选择打印记录"}]
- 答後：已进入金额选择，尚未扣款。

### en 題前／選項／答後
- 題前：You want to top up your travel card, which is already inserted. Read the screen and choose an action.
- 選項：[{"id": "a", "text": "Select top-up"}, {"id": "b", "text": "Select cancel"}, {"id": "c", "text": "Select print history"}]
- 答後：The amount selection opens; nothing has been charged.
- 來源內部正選 ID：`a`；不得題前顯示。
- 回應／答後狀態：{"after_state_transition": "進入金額選擇；未扣款", "spoken_response": null}
- 三種無聲畫面（含原提示、位置映射與圖像 SHA；非真操作）：[{"map": {"A": "b", "B": "a", "C": "c"}, "path": "topup-01-p1.svg", "prompt": "チャージ", "sha256": "3b8f1ac186003fa2cd404f537a220c6a92460629a46ab716b5560c502b4c6ae2", "source_sha256": "a0ecc93f56505afaa921a15cc4b4b82dd62bb0edb90af71cdd26a6b9be02993f"}, {"map": {"A": "c", "B": "b", "C": "a"}, "path": "topup-01-p2.svg", "prompt": "入金（チャージ）", "sha256": "ced6750466f5e43ed4103ef12c1a65b196a282275a20271c427110459a017717", "source_sha256": "8a46857492ae0bab94023e85d4e2f73aa8284e879ceb53d34593dda13f49c4fd"}, {"map": {"A": "a", "B": "b", "C": "c"}, "path": "topup-01-p3.svg", "prompt": "チャージする", "sha256": "1e4a58acbacfd489841476c5282bb528d81d1ed0b420c62549ab3f1a9080a7c0", "source_sha256": "6b02ba3e91a013812bb12bd6d9df1c470b0bdd515490105dd9fb55da47ce8bb5"}]
- 回饋素材 SHA：[{"path": "topup-01-correct.svg", "phase": "correct", "sha256": "06cd3b0a6460aeeb61a6ec92f95ad7d460d181e5e3b4a7118fe17f9efc9d0d7f"}, {"path": "topup-01-incorrect.svg", "phase": "incorrect", "sha256": "03ae678fe06031c9ef3f0b3677784b8fe8d0f6b43ebef414b56d2dbe53f6b11e"}]
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## ic-card-top-up.topup-02

- 已收題版 `831098604c832eec2658844794b28cacc5b20cddd9b51d502edc34e518f10d31`；來源版 `c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0`；題級可採用，未記逐語審核。

### zh-Hant 題前／選項／答後
- 題前：請為交通卡加值 1,000 円，閱讀畫面並選擇金額。
- 選項：[{"id": "a", "text": "選 1,000 円"}, {"id": "b", "text": "選 500 円"}, {"id": "c", "text": "選 2,000 円"}]
- 答後：請選擇 1,000 円。

### zh-Hans 題前／選項／答後
- 題前：请为交通卡充值 1,000 日元，阅读屏幕并选择金额。
- 選項：[{"id": "a", "text": "选择 1,000 日元"}, {"id": "b", "text": "选择 500 日元"}, {"id": "c", "text": "选择 2,000 日元"}]
- 答後：画面提示投入 1,000 日元。

### en 題前／選項／答後
- 題前：Top up the travel card by ¥1,000. Read the screen and choose an amount.
- 選項：[{"id": "a", "text": "Select ¥1,000"}, {"id": "b", "text": "Select ¥500"}, {"id": "c", "text": "Select ¥2,000"}]
- 答後：The screen asks for ¥1,000.
- 來源內部正選 ID：`a`；不得題前顯示。
- 回應／答後狀態：{"after_state_transition": "顯示應投入 1,000 円", "spoken_response": null}
- 三種無聲畫面（含原提示、位置映射與圖像 SHA；非真操作）：[{"map": {"A": "c", "B": "b", "C": "a"}, "path": "topup-02-p1.svg", "prompt": "1,000円", "sha256": "702c3ad6187a24e6fd2bc42b8374e9c295cd42703f672812a73e446723c044f1", "source_sha256": "37be2b2f9ed7c85ce3ba2fc0a52ebbb26743163f49dfb9b4c7f497e86fe9b190"}, {"map": {"A": "a", "B": "b", "C": "c"}, "path": "topup-02-p2.svg", "prompt": "￥1,000", "sha256": "62e6d2881a4d276bc8fbe7333986a394e090f037f6629cce8728447a72aeb452", "source_sha256": "2c926b3052e5a2753d26dd7114974aeb3db5505d6f2901f5d99770281f1a626f"}, {"map": {"A": "c", "B": "a", "C": "b"}, "path": "topup-02-p3.svg", "prompt": "1,000 円をチャージ", "sha256": "55caad9d89bfc3ff42f42d03071aabe2b733a8ac731ce1c4afff7aa46adc880f", "source_sha256": "dc842a5ca9ea352e47df3e2182669a60fd7706203e2a82c7f85956c2f13f13c3"}]
- 回饋素材 SHA：[{"path": "topup-02-correct.svg", "phase": "correct", "sha256": "e309738d28908b628fdc5333aba4440e1e7fc14223a2799bd087a7ce823d406c"}, {"path": "topup-02-incorrect.svg", "phase": "incorrect", "sha256": "14acb96f9a9baf34034e79fe230dc7456d5e95aa085fa235bc894efa8264588b"}]
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## ic-card-top-up.topup-03

- 已收題版 `00240ab8fe35084665a46d87a3041fcfa414099c06dacc6fe79c422e81c35cac`；來源版 `c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0`；題級可採用，未記逐語審核。

### zh-Hant 題前／選項／答後
- 題前：已選擇 1,000 円，現金尚未投入。請閱讀畫面並選擇下一步。
- 選項：[{"id": "a", "text": "放入 1,000 円紙鈔"}, {"id": "b", "text": "放入卡片"}, {"id": "c", "text": "取回卡片"}]
- 答後：請投入 1,000 円紙鈔。

### zh-Hans 題前／選項／答後
- 題前：已选择 1,000 日元，现金尚未投入。请阅读屏幕并选择下一步。
- 選項：[{"id": "a", "text": "放入 1,000 日元纸币"}, {"id": "b", "text": "放入卡片"}, {"id": "c", "text": "取回卡片"}]
- 答後：模拟充值完成，余额为 1,500 日元，卡片退出。

### en 題前／選項／答後
- 題前：¥1,000 is selected and no cash has been inserted. Read the screen and choose the next step.
- 選項：[{"id": "a", "text": "Insert a ¥1,000 note"}, {"id": "b", "text": "Insert the card"}, {"id": "c", "text": "Take the card"}]
- 答後：The simulated top-up completes: balance ¥1,500 and card returned.
- 來源內部正選 ID：`a`；不得題前顯示。
- 回應／答後狀態：{"after_state_transition": "成功示意，顯示餘額 1,500 円；卡退出", "spoken_response": null}
- 三種無聲畫面（含原提示、位置映射與圖像 SHA；非真操作）：[{"map": {"A": "a", "B": "b", "C": "c"}, "path": "topup-03-p1.svg", "prompt": "紙幣を入れてください", "sha256": "57331d18ffea4bacb911d9bd6cce125cc4179b176f454dd9b15aadcd82a1c564", "source_sha256": "92dcf1f56e0954060ea93050dde88cc3621581eef47bd3cec7a8431cd072d84b"}, {"map": {"A": "c", "B": "a", "C": "b"}, "path": "topup-03-p2.svg", "prompt": "お札を入れてください", "sha256": "2c32f5282bf7d4648d8e7a40b85f17d4079d9fc810a2be2e1195a8dbedf9ebf1", "source_sha256": "e70c2f2220fe595a603d2bb04e86bfeefca8637de1bc60ad4296edaab9497e62"}, {"map": {"A": "b", "B": "c", "C": "a"}, "path": "topup-03-p3.svg", "prompt": "紙幣を投入してください", "sha256": "50a7e151a816595de173aafa4dd9539847e7f0f82c56dda5343d37fe59582dac", "source_sha256": "262d165f2e0cd941defd36ecd715b16cbc7c36f8ae78718a5056d5609b681691"}]
- 回饋素材 SHA：[{"path": "topup-03-correct.svg", "phase": "correct", "sha256": "a170f9ca14b779de564b63c3196d83db052d4a081f3eb7a4583a77a11dd7714f"}, {"path": "topup-03-incorrect.svg", "phase": "incorrect", "sha256": "92d685f66463873abb4ccbf1ac11e00115efbb9f474a9fc5a907be479e204320"}]
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## ic-card-top-up.topup-04

- 已收題版 `41954bf40e816a34641fbcee4ee713d8dd85f07379eba4175d4b8f614308daf9`；來源版 `c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0`；題級可採用，未記逐語審核。
- **題前線索風險**：下方原圖版本為歷史受審素材，可能有獨立額外線索；中性機台方案仍待裁決，不能把舊素材當可上線或刪除判讀必要日文。

### zh-Hant 題前／選項／答後
- 題前：你正在使用交通卡加值機，請閱讀畫面並選擇下一步。
- 選項：[{"id": "a", "text": "取卡"}, {"id": "b", "text": "再投紙鈔"}, {"id": "c", "text": "選 500 円"}]
- 答後：示例中卡片已到出口且沒有找零；請取回卡片。

### zh-Hans 題前／選項／答後
- 題前：你正在使用交通卡充值机，请阅读屏幕并选择下一步。
- 選項：[{"id": "a", "text": "取卡"}, {"id": "b", "text": "再投纸币"}, {"id": "c", "text": "选择 500 日元"}]
- 答後：示例中卡片已到出口且没有找零；取回卡片，画面保留完成摘要。

### en 題前／選項／答後
- 題前：You are using a travel-card top-up machine. Read the screen and choose the next step.
- 選項：[{"id": "a", "text": "Take the card"}, {"id": "b", "text": "Insert another note"}, {"id": "c", "text": "Select ¥500"}]
- 答後：In this example, the card is at the outlet and there is no change. Take the card; the completion summary remains visible.
- 來源內部正選 ID：`a`；不得題前顯示。
- 回應／答後狀態：{"after_state_transition": "卡片取走，保留完成摘要", "spoken_response": null}
- 三種無聲畫面（含原提示、位置映射與圖像 SHA；非真操作）：[{"map": {"A": "c", "B": "a", "C": "b"}, "path": "topup-04-p1.svg", "prompt": "カードをお取りください", "sha256": "16ea131fb49128ae82937eefb61b08b440e5574ce2f25d4e8dea7a7db9b64cb9", "source_sha256": "215a3035d11776885825a6fdf3a24ff05b4a94ecb8053444c507a2e3b76eed79"}, {"map": {"A": "b", "B": "c", "C": "a"}, "path": "topup-04-p2.svg", "prompt": "カードをお受け取りください", "sha256": "c4233f0333b081a1f412689f65f441eb9419df4cdce71b590c5766b59634b4ff", "source_sha256": "505af5c6484fc0448aee2a46a0f19a07347d4ae0233aca93316aa65074371cf4"}, {"map": {"A": "a", "B": "c", "C": "b"}, "path": "topup-04-p3.svg", "prompt": "カードを取ってください", "sha256": "48db827989b785f7dfe2939ac52e0ed099c7eb13b6b07ddfb6371a1dee4ecd40", "source_sha256": "060b333716ba1ca3591517c5b94ea206b350ad2c1cde0ff5d197ff9d006959fe"}]
- 回饋素材 SHA：[{"path": "topup-04-correct.svg", "phase": "correct", "sha256": "83ace19bd2b531fc40560748ed077a1ce419c0f2c40291055bb6dd73817cb7f3"}, {"path": "topup-04-incorrect.svg", "phase": "incorrect", "sha256": "924d503c5cb42ad0a9b3c2f67b4890be03770ff1dda0a58c1f07389f0d3a8b72"}]
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## ic-card-top-up.topup-05

- 已收題版 `ae560a673e5843b0bc72706dc54ef7d1e6aa5ebf19e29db0ea1017d2b27647c4`；來源版 `c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0`；題級可採用，未記逐語審核。

### zh-Hant 題前／選項／答後
- 題前：加值程序完成，請閱讀畫面並選出卡片餘額。
- 選項：[{"id": "a", "text": "1,500 円"}, {"id": "b", "text": "500 円"}, {"id": "c", "text": "1,000 円"}]
- 答後：加值後餘額是 1,500 円。

### zh-Hans 題前／選項／答後
- 題前：充值完成，请阅读屏幕并选择卡片余额。
- 選項：[{"id": "a", "text": "1,500 日元"}, {"id": "b", "text": "500 日元"}, {"id": "c", "text": "1,000 日元"}]
- 答後：充值后的余额是 1,500 日元。

### en 題前／選項／答後
- 題前：The top-up is complete. Read the screen and choose the card balance.
- 選項：[{"id": "a", "text": "¥1,500"}, {"id": "b", "text": "¥500"}, {"id": "c", "text": "¥1,000"}]
- 答後：The balance after top-up is ¥1,500.
- 來源內部正選 ID：`a`；不得題前顯示。
- 回應／答後狀態：{"after_state_transition": "標出餘額 1,500 円；文字應與數值一致", "spoken_response": null}
- 三種無聲畫面（含原提示、位置映射與圖像 SHA；非真操作）：[{"map": {"A": "b", "B": "c", "C": "a"}, "path": "topup-05-p1.svg", "prompt": "残額 1,500円", "sha256": "4d6c50d9ea3df2dec2181af9c0ab4bac43185ee3831284bdd262867acc98865c", "source_sha256": "f41a7d0dc918509e1d048c6a8c9e2f9c63083973689dbb3f862d7abd36e000dc"}, {"map": {"A": "a", "B": "c", "C": "b"}, "path": "topup-05-p2.svg", "prompt": "残高 ¥1,500", "sha256": "476d830d82acdfae2acb2e55093c3f9151f7753cc40fccb6cd2f2103443b167d", "source_sha256": "2ec7b38777aa27c24b16f962d6717a1bec996bbfe7660b12395cf8134b541b0c"}, {"map": {"A": "b", "B": "a", "C": "c"}, "path": "topup-05-p3.svg", "prompt": "チャージ後残高 1,500円", "sha256": "a495f7fc4d6f46084cefd43ef3232373849069953a8bab59797e1ff798fbaa59", "source_sha256": "25647aa311bf8808eac82e4fa193e0f2a80ba5d83a4487899f3c96c7c85fc3f8"}]
- 回饋素材 SHA：[{"path": "topup-05-correct.svg", "phase": "correct", "sha256": "9a90f22acac154bac702a8ea445a81b29c7d0b225144b83fdfd1c5ed37317283"}, {"path": "topup-05-incorrect.svg", "phase": "incorrect", "sha256": "8778cbc9f36c0fa4aa00efdce9768f4227d0a3eaa9313652f5f5e9b1d9908e4c"}]
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## ic-card-top-up.topup-06

- 已收題版 `2dfa0b4cd645c4bfeb85ec8ce812acf8f9887ab39e28639162b670123daf5976`；來源版 `c732081abcfe12565e9f48e830333562e0882fe29f27f87709aa615afd6da1c0`；題級可採用，未記逐語審核。

### zh-Hant 題前／選項／答後
- 題前：站務員在畫面指著旁邊的機器
- 選項：[{"id": "a", "text": "使用旁邊機器加值"}, {"id": "b", "text": "從此窗口購卡"}, {"id": "c", "text": "直接出站"}]
- 答後：請使用旁邊的機器加值。回應：隣の機械ですね。

### zh-Hans 題前／選項／答後
- 題前：站务员指向旁边的机器。
- 選項：[{"id": "a", "text": "使用旁边机器充值"}, {"id": "b", "text": "在此窗口购卡"}, {"id": "c", "text": "直接出站"}]
- 答後：使用旁边机器充值。回应：隣の機械ですね。

### en 題前／選項／答後
- 題前：A staff member points to the machine next to you.
- 選項：[{"id": "a", "text": "Use the machine next to you"}, {"id": "b", "text": "Buy a card at this counter"}, {"id": "c", "text": "Leave the station"}]
- 答後：Use that machine to top up. Response: 隣の機械ですね。
- 來源內部正選 ID：`a`；不得題前顯示。
- 回應／答後狀態：{"after_state_transition": "顯示「隣の機械ですね。」", "spoken_response": {"audio": {"path": "assets/audio-v3/topup-06-reply.mp3", "sha256": "2db6c297366499c136da9a7424921565750a104e25cb9b33cfbba336215c6b7c"}, "language": "ja-JP", "text": "隣の機械ですね。", "voice": "ja-JP-Chirp3-HD-Orus"}}
- 問法／回應原文及音檔 SHA（不代表重聽或新增授權）：[{"label": null, "sha256": "c45621b7b8d320ce2efd09637b4dd63317fb95085357a13c61ef15bdc0bf1173", "text": "チャージは隣の機械でお願いします。"}, {"label": null, "sha256": "3d00f2c51ee85bee763fdc5608f524e3c0385bea86594385754407c7708e63d6", "text": "入金は隣の機械をご利用ください。"}, {"label": null, "sha256": "0c69afe522eadec90b7e4de60d90bbca0d4a784ad211c3ebcb045910f5066c42", "text": "チャージでしたら隣の機械をご利用ください。"}, {"label": null, "sha256": "2db6c297366499c136da9a7424921565750a104e25cb9b33cfbba336215c6b7c", "text": "隣の機械ですね。"}]
- 圖鑑引用、角色映射、素材權利、正式顯示與無障礙：待核；不得由此稿推定接線。

## 尚待整合

- 素材 SHA 僅作來源證據，不代表圖片或聲音已複製、合法使用或正式可載入；不播放或重聽既有免重聽音。
- 本場使用者題級收件及較新明確採用只限各自版本，不推定未匯出決定；題前、答後、UI、母語、權利及防洩答仍待獨立核對。
- 現行 App schema 與本稿表示不等同，未更改正式 index 或 App。
