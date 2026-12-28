# 四段使用者通過乾聲：隔離接線候選

**僅供獨立審查，不可發布。** 依[九段收件](../user-dry-audio-receipts-2026-12-21/README.md)與固定清冊，將四段清冊標記不需 p3 混音、且使用者對指定乾聲標記 `pass` 的檔案，複製到本隔離包並連接候選場面：

| 場面 | 接入範圍 | 場面候選 SHA-256 |
| --- | --- | --- |
| [日本銀行](bank/bank-account-opening.json) | 帳戶用途 p2，一段 | `4611c0c0673f6777f7abdd86733ccc537c07b268a814ac42bfa0274613ee8c11` |
| [日本面試口頭確認](interview/part-time-job-interview.json) | p1、p2 與回應，三段 | `bfa45c43045d4b5fd1365800771d5ab701df89f96211e302aef30eb3377cfe69` |

每段文字、來源場面與聲音 SHA、位元大小、聲線和識別符列於[證據](evidence.json)。銀行原問法 ID 不變；面試兩個問法 ID 為生成清冊的隔離提案，原場面無該 ID；回應依既有格式使用題目 ID 加 `.response.mp3`。此處不聲稱 ID 已正式核定、舊進度相容或 App 能使用。原始場面複本、原音與未修改來源均保留；只在本包複製四段指定 bytes，未覆寫舊檔。面試口頭確認新題不是原示卡題，原題及其決定不得移作本題。

本次收件中五段需要混音的 p3 乾聲未連接、未混音，其他題目、文字、選項、既有音訊引用與答案不變。四段的通過只適用收件中固定乾聲與文字；「不需 p3 混音」不等於最終音、權利、產品時序或上線已驗。聲線／速率為清冊記載，不由檔案雜湊推斷聽感。使用者已確認的其他審查範圍保持各自版本，不因本次接線自動擴大。

在相同臨時環境使用固定 e2272e6 驗證器，只放本包四段乾聲、未提供詞表或其他原音：銀行[前](bank/validator-before.log)／[後](bank/validator-after.log)均 exit 1，兩條用途 p2 缺音欄錯誤消失；面試[前](interview/validator-before.log)／[後](interview/validator-after.log)均 exit 1，兩個缺 ID 錯誤消失，ID 加入後又顯示各自未填 role、speaker、speed、ambience 等八條錯誤。其餘缺檔、詞條、格式等依日誌為準；這些日誌不是完整素材或發布驗收。兩場面均尚未通過驗證。

從 repository 根目錄執行 `python3 scenes/drafts/accepted-unmixed-dry-integration-2026-12-21/assemble.py` 可唯讀重建對照：先核原始收件、來源、音檔 bytes 與驗證器 pin，再比較候選、音檔與前後日誌；逐題還原本次欄位後，整份 JSON 必須與來源相同。`--create` 只在所有輸出不存在時建立，拒絕覆寫。音檔僅複製與計算雜湊，未播放、解碼、生成或混音；正式 App、內建資源和索引未改。

獨立複查：四份音檔的位元組與雜湊均對應本次已通過乾聲且無須混音的收件；逐欄比對確認銀行僅新增用途 p2 的音檔與聲線，面試僅新增兩個問法提案 ID 及三處音檔／聲線，其他內容可還原至固定來源。本次五段待混音 p3 乾聲均未接入。以固定驗證器獨立核對的兩場前後結果均未通過；臨時驗證環境未包含其他舊音與詞表，不能因此推論素材、權利、舊進度相容或 App 驗收完成。

2026-12-21：銀行受審候選已接回 authoring 主工作稿，現行檔與本包銀行候選 SHA 相同；[新的接線證據](../bank-account-opening-authoring-work/purpose-p2-accepted-dry-2026-12-21/evidence.json)另待獨立複核。本包原 `source_path` 表示接線前歷史版本；唯讀對照腳本僅當銀行現行來源不再符合原 pin 時，改用本包原有的 [source-before.json](bank/source-before.json) 並核對原 SHA，不改其他來源或擴大審稿範圍。
