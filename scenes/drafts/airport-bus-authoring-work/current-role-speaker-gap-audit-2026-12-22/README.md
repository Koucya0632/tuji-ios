# 機場巴士現稿角色與剩餘缺口盤點

**六題 18 個問法的 role 與 speaker 已有值，沒有缺欄可補；不建立重複整合稿。** 現稿每題均為 `first / review / review`，三句 speaker 均為 `staff`。逐句文字與 role／speaker 均與既有非正式 v5 候選同題資料相同；原始題級收件為可採用，但不等於逐欄 schema／聲音／App 已獲用戶採用。現稿 p2 接受版本的 ID 與聲線更動另有證據，不能從問法順序臆造歷史 ID 或進度相容。

| 題目 | 同版題前角色及既有三句排程 | 判斷邊界 |
|---|---|---|
| destination | 機場巴士售票櫃台、售票員說話；first/review/review，staff 三句 | 角色與題前相符；不把現有 enum 當新收件已採用。 |
| departure-time | 同售票櫃台與售票員；first/review/review，staff 三句 | 三問問欲搭哪一班時間；詞條與圖像尚待核。 |
| party-size | 同售票櫃台與售票員；first/review/review，staff 三句 | 詢問人數；聲線與場面完整顯示尚待核。 |
| one-way | 同售票櫃台與售票員；first/review/review，staff 三句 | 詢單程或往返；不推斷實際運營商規則。 |
| boarding-point | 已取票、售票員告知乘車處；first/review/review，staff 三句 | 繁簡有指示牌、英文原文只說指出乘車處；[等義候選與獨審](../boarding-point-goal-equivalence-independent-review-2026-12-21/README.md)尚待用戶選擇，現圖未核。 |
| luggage | 巴士旁與 staff 對話；first/review/review，staff 三句 | 來源只支持工作人員，不能斷言是司機。英文一個 suitcase 與中文一件大行李範圍差異有[獨立比較](../luggage-goal-equivalence-independent-review-2026-12-21/README.md)，尚待用戶選擇。 |

固定 [validator.log](validator.log) 為目前稿完整輸出，exit 1、12 個錯誤：六題各缺 `wordIds`，六個 p3 review 與 first 標示同一 Aoede 聲線。未產生候選、所以沒有前後不同結果；不能以欄位存在數當完整解碼或上線。另有素材權利／圖片、答前洩答、母語、用戶選擇、兩端 App 與既有進度相容等缺口；不得更動或重聽已確認音檔來消除報錯。

固定現稿 SHA `6b32b233db02b793320ddd00d7e7b761edb06e4cc2a563e75c112c14cb16be1f`、側車 `bd071ba24f9feb9e267f308fbc63fb53fd01272049d19513e5077adbac3ed9b3`、六題收件 `b3238df6cc7958a72d5bd425f2f2ce6001da5725ebf409c7e15614ca2443b013`、原隔離 v5 候選 `55be47a29d117d2c526b221d5918d8a2bf530a11c419dbad6e37cc3bf9253f76`。原候選是內容欄位來源，不是正式 schema 或用戶對新角色的授權；[evidence.json](evidence.json) SHA `7c9209842af8b2fd9bbf13837387b792481b7b6a6b23f3c2eb2913c543f55f3c` 記完整逐題欄位及目錄 30 音檔 SHA（現行引用 24、其他歷史檔 6）。

`python3 verify.py` 及 `python3 -O verify.py` 核收件、三句文字、六題角色／排程對既有候選、音檔集合與固定 validator 輸出；使用暫存目錄與音檔唯讀路徑，不播放、解碼或修改音訊。檢查不證實際聲學或角色演出、不取代獨審或採用。
