# timed-entry-tickets：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為可編輯的未完成 schema 3 工作稿，非完整上線內容；題前／答後、回應譯文、動作及受審資料原文完整保存在 `review-sidecar.json`，含既有圖片清冊、審稿頁原文與程式供追查，不等於可直接呈現題前。用戶題級採用不推逐語聽審、權利或 UI 採用。

六題受審資料 SHA `ad78bf2b1623cd2d252db97c560b3d57b4092de9e4fd136bb8b4b462af5efddb`、12/07 原始收件 SHA `3d41a00c2bc872420dde9a387efee72ed40569e6353bb0607dd25758ce103574`，逐題 ID、版本及來源一對一相符；固定隔離 v5 候選 SHA `713f0ce9c89ee67631039b04deccd8d05624e5ff2283a9de0eb220c2b2e6649c` 僅為欄位和聲線對照，不代表 schema 3 實作。除後述新賦 ID 外，各題選項文字、歷史 ID 和正選依同版來源對照；有外層審稿選項時優先與之逐語比較。`show-qr` 保留新版三語選項；`review-v1-…` 是先前隔離候選新賦的 ID，非歷史或用戶審過 ID。問句、答後與指示支持出示手機票券的選項；不得將出示、掃描或入場成功混同。

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 新未發布場面以 `schemaVersion: 3`／`revision: 1` 表示目標格式和初始版本，仍不可發布。題級已採用的中性題前作工作稿 goal，後續候選不自動採用；目的地、客群及權益沿隔離候選，須另核採用範圍。未核定標題摘要與圖鑑引用，因此不假填 title、summary、wordIds。題目 ID 不變。背景／圖片／箭頭為審稿素材，使用權、防洩答、手機、讀屏和實際動作／同步均未證。

24 檔音軌複製自既有固定隔離候選，逐 bytes 雜湊核對對應題／問法，名稱只在工作包依題 ID 調整；文字、聲線、原資料路徑及 SHA 見 `audio-evidence.json`。不播放、解碼或生成；哈希不證語音聽審或權利，也不擴大已採音訊的免重聽範圍。

## 隔離純資料驗證

**以下為 12/18 標題摘要採用前的歷史記錄；現況見下方更新。** 以臨時目錄重命名為 `timed-entry-tickets.json` 並附該工作包音檔，執行既有 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`；[完整結果](validator.log)為未通過：缺 title／summary、六題 wordIds，以及 12 個 review 與 first 聲線相同。沒有更換音軌或放寬規則；該驗證不代表實際 UI、音訊、權利或盲測通過。

## 固定 SHA-256

- scene-working.json `e82adc98ccaf59ba98594b4698a4a7d2716b2b5a7e5711726885c6b9c7a09363`
- review-sidecar.json `8ae302bf074c10da3e6c4d882e0f28eeebdafa20078e7873a1334ef8615a16f4`
- audio-evidence.json `5f4db156e225d0ed9f5d1c2d2639243c0ea0383575a70d65d458a65b15e081c8`
- validator.log `b9112c4e72bf24ca64ce88a02cfa2082643e8dc8be3d52f89e6304e3308e1618`

### 題級原始收件（待獨立複核）

[原始匯出](accepted-question-review-original.json)以原 bytes 保存，SHA-256 `3d41a00c2bc872420dde9a387efee72ed40569e6353bb0607dd25758ce103574`；原來源 `docs/content/scenes-three-audiences/jp-realistic-17-reviews-received-2026-12-07/originals/tuji-jp-timed-entry-realistic-v2-review.json`。六筆均為對應題目、source version 與題版的「可採用」，意見空白；含匯出及決定時間。此題級決定不延伸為圖片、聲音、實際 App 或權利通過。

## 2026-12-18 標題與摘要

依[使用者收件與固定來源](../titles-accepted-2026-12-18/README.md)逐字填入 original；僅限標題摘要，顯示時序、防洩答、音訊、權利及 App 未驗。原審與舊日誌僅適用各自固定版本。工作稿修改前 SHA `e82adc98ccaf59ba98594b4698a4a7d2716b2b5a7e5711726885c6b9c7a09363`，現行 SHA `dd7c854237524978966e280a3b95c6f45f3382986953a9831469998bd512e053`；[本版隔離驗證](validator-titles-2026-12-18.log) SHA `38c1584522ae664478328d9d1c134968443a2426ac2c54fd8d642bf3aa0dd9fb`，exit 1。不可發布，仍須獨立複核。

2026-12-18 補充逐語標題／摘要線索：見[側車](review-sidecar.json)；僅記唯一正選主題的靜態建議，盲測與實際時序待驗。前側車 SHA `8ae302bf074c10da3e6c4d882e0f28eeebdafa20078e7873a1334ef8615a16f4`、本版 SHA `2c99f74da67443817f42c4e0ab3bfc6bb5f148c7c1772deca283015ba0c3fe54`（此為前版，見下方修正）；待獨立審查。既有必要安全與加價顯示不變。

獨審修正：timed-entry-tickets.ticket-count 改列可能主題線索，不能證明唯一揭答；保守題前限制及盲測待驗，並非 App 時序決定。側車前版 SHA `2c99f74da67443817f42c4e0ab3bfc6bb5f148c7c1772deca283015ba0c3fe54`、現行 SHA `1375829f9d4b268c55b3210a937ef8491ecfc4bd96289b32d0a993cb8adaaa47`，待原審複核。
