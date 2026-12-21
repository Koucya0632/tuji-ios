# 日本排班 read-roster：原始畫面與素材評估

本包是唯讀來源核對與原 bytes 副本，不改工作稿、App 或正式資產，不生成新設計、發布或宣稱權利通過。完整 [原題資料](source-data.json)、[原清冊](source-manifest.json)、[題級收件](review-receipt.json)、[側車](sidecar-snapshot.json) 與 [工作稿快照](scene-snapshot.json) 的 SHA、題級版本及逐版位置映射保存在 [evidence.json](evidence.json)。原來源為 `jp-shift-requests-realistic-2026-12-04`，三個 SVG SHA 分別與原清冊及側車一致；12/7 的題級「可採用」限原題及 `f764752b…` 題版，不能推定正式 UI、素材權利或之後任意版本均通過。

| 版本 | 原圖 | 圖上日文提示 | 左→右 A/B/C 的 stable choice ID |
| --- | --- | --- | --- |
| 1 | [screen1](read-roster-screen1.svg) | 金曜日は何時から？ | a / b / c |
| 2 | [screen2](read-roster-screen2.svg) | 金曜の開始時刻は？ | c / a / b |
| 3 | [screen3](read-roster-screen3.svg) | 金曜日の開始時間を選択 | b / c / a |

三版均是 `viewBox 0 0 900 700` 的原始靜態 SVG；內含月、水、金的虛構排班表與**不可互動**的 A/B/C 示意按鈕。週五列為 17:00–21:00，stable choice `a` 為 17:00。不能把圖中假按鈕當原生控制元件，也不能在圖外另疊選項時忽略重複或順序。詞圖、回應類型、選擇後時序、舊進度相容及兩端實際 UI 需另設計驗證；現主稿 snapshot 的題型為 screen，phrasings 為空，不能聲稱畫面已接入。

[roster.png](roster.png) 的 bytes 也吻合原清冊：它是人物持紙的情境圖，紙上表格模糊，不可代替上述帶時間的可讀班表。SVG 未嵌入字體，跨平台字形、表格保真、無障礙及手機可讀性未驗；圖片來源授權仍需核實。任何畫面是否洩露答案須按題目閱讀班表的設計和實際呈現另評估，不因圖內含時間即視為全入口安全。

`python3 verify.py` 與 `python3 -O verify.py` 在本包內重核九份來源 bytes SHA、原清冊、題級收件與完整 sidecar 對應、三語前文與選項、三 SVG 的提示／週五時段及三版 A/B/C 映射。此驗證不依賴原機路徑，不需播放／解碼音訊；不證圖片授權、手機顯示或正式可用。上游 12/7 原始下載是否與此保留收件完全一致仍沿既有交接限制，未從缺失下載重新取證。
