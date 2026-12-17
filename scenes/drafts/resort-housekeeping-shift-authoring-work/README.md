# resort-housekeeping-shift：結構化內容工作包

**不可發布、含答案、非盲測；待獨立審查。** `scene-working.json` 為可編輯未完成 schema 3 稿；題前／答後、原版本、回應譯文、畫面與動作保存在 `review-sidecar.json`，不可直接拿整份側車當題前。題級採用不推逐語聽審、正式 UI 或素材權利。

固定同版受審資料 SHA `65bedaa3a91d893473c46d99f1d075de2970d3741150831b25f729523b4e6a10`；隔離來源候選 SHA `d7f63c1d3881f905f42788a3b4b3bcc825df43bbcb125ffd95241588e763d5ed`。本包有 6 題，逐題對照原收件及來源版本；便利商店以獨立校準整合 v2 和其題級受審交接對照，不混為其他 30 場收件。外層受審三語選項優先，歷史 ID 和新賦 ID 不混同，題目 ID 不變。bath 為已證同版歷史 ID；舊資料中的 23:00 屬歷史／答後個案，不可放題前或當採用題前。房務操作僅模擬。

`schemaVersion: 3`、`revision: 1` 僅為目標格式及新場初版，不代表可發布。未填 title、summary、wordIds 與無證據的問法 ID／role／speaker／speed／ambience／voice；無聲畫面題完整原資料及版位保留側車而不造可執行畫面。目標客群及權益沿既有隔離候選，仍須核定；畫面、回應與動作時序、素材權利、防洩答和 UI 實測未通過或未驗。

`audio-evidence.json` 固定 24 筆有聲音軌的來源、文字、可得聲線與 SHA；工作檔只核對 bytes 並複製，不播放、解碼或生成。未證聲線記 null，不以雜湊冒稱已聽審、授權或擴大免重聽；無聲題不製造音檔。

## 隔離純資料驗證

在臨時目錄以 `resort-housekeeping-shift.json` 和工作包音檔執行既有 `node scripts/scenes/validate-scenes.mjs --dir <臨時目錄>`，[完整日誌](validator.log)有 44 行問題，未通過；包括 title／summary／wordIds，以及部分未證問法欄、無聲畫面、角色或純動作回應等。逐項依日誌，不放寬 guard；因先行欄位缺失而未觸發的檢查不等於通過。母語、權利、盲測和正式 UI 均待核。

## 固定 SHA-256

- scene-working.json `65ac80be89f492cdffafd6d365ada181b6a4d93dc4bc45839bb0cee92b53a97a`
- review-sidecar.json `ead01581b1ae28c136244e1040372c85d1a78278870c3f54392953c276d9bbbe`
- audio-evidence.json `90f5f36b3b0208c7d58cdeaf3a8cd688ed446ff11dbdabd51287d987c6be1c4d`
- validator.log `1b2435e28f6753a09675d1ca4203c572a76724361d6b60cd6dad5a3c0092473c`

## 同版清冊聲線補齊（待獨審）

本次依逐題同版收件、文字、選用音檔 SHA 與固定製音清冊，補入 18 筆清冊記載聲線；逐筆來源及限制見[批次來源紀錄](../voice-manifest-batch-2026-12-17/README.md)。補欄前本場工作稿 SHA `0166f1da48a5cbef14837edc5e2341481ebe27d9ea0b63862a1a3c714968304c` 為歷史版，先前獨審不自動涵蓋本次更動。重新隔離驗證仍有 44 行問題；輸出與補欄前相同不代表已通過。這一場已知 12 筆複習問法與首問法清冊聲線相同；若角色映射為 clerk／staff，現行規則要求不同聲線，正式角色、後續處理及實際聲音仍待核；未列入日誌者不能稱為已檢出。既有音訊證據檔是補欄前快照，新增證據以批次紀錄為準。未改音檔或題目 ID，未播放／解碼。
