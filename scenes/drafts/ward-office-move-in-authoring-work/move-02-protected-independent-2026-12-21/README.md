# move-02 詞條保護候選獨立複核

受審 `../move-02-protected-candidate-2026-12-21/results/scene-candidate.json` SHA `b932c25de6519b300ed674dbd57b93cbed53ba357c5ad19dae7a9a74f69d14a9`，工作稿 SHA `aa2739e492f83eb2adb873d87d5ef93e14de2d8bd2ded6a0675f10bba1ada1e8`，側車 SHA `e85f45bad7213ff99a421a0b7941087f57387924c9736abae3650d6691d628ab`。在記憶體移除本題 beforeQuestion 和 wordReveal 後，候選與工作稿完整相等。`wordIds` 仍為原有 `residence-card`，正選是出示在留卡：若答前顯示詞卡或圖片，確有可能提示正選；`afterResolution` 是保護意圖，不能單憑欄位證明各入口安全。

新增 beforeQuestion 繁中「你在區役所窗口，桌上有文件。」、簡中「你在区政府窗口，桌上有文件。」、英文「You are at a ward office counter with documents on the desk.」均與原 goal 及側車三語題前逐字相同，未直接指出哪一證件。側車題級可採用收件版本 `5700164bc88a806eab11241609ff9c6c29093e89057c5229878ae336d1883328` 也存在於原始收件 SHA `1295bbd3bafc52f40efa287b2f19369e398ec6fda2d72b2e422ff3c6d17331f6`。但將文字另放 beforeQuestion 會在支援的 App 加入確認步驟，原收件不是對新互動的批准，須使用者確認並實測。

依固定 evidence 清冊直接核對 46 段原音 SHA 全部相符；題目及音檔引用由完整反向比對確認不變。這是位元與紀錄核對，不是重聽或新增聲音批准。原三問法仍有待釐清的語義：前兩句請出示／請拿出在留卡，第三句「お預かりできますか」可能表示暫時收取，未必與出示同一要求。角色欄及聲線等既有問題並未由本候選修復；不應憑此報告更動已確認音檔。

隨附 validator 前後均記錄 exit 1、25 行；本次未重新執行，也未使用詞庫確認 ID 即時存在或卡圖適用性。未做 App、VoiceOver／TalkBack、錯答、跳題、詳情／走一遍、帳號切換或盲測；不能將資料欄位宣稱為端到端防洩答。未修改候選、原稿或音檔，未訪問先前受政策阻擋頁面；本候選尚未採用或上線。
