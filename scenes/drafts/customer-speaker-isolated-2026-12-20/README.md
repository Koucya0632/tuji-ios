# 三場顧客說話者隔離稿

此處僅是可供獨立複核的內容候選，不可發布，也不改主稿、音檔或正式索引。依每場現有固定側車與音訊證據，逐句核同題、原文、聲線、來源 `speaker=customer`，以及主稿引用音檔與證據工作檔的 bytes SHA；僅對符合者新增 `speaker`。移除新增欄位即可回復各自主稿的 JSON 資料。

| 場面 | 匹配句數 | 隔離稿 SHA-256 | 逐句證據 SHA-256 |
|---|---:|---|---|
| [澳洲咖啡吧台](au-cafe-barista-shift/scene-candidate.json) | 18 | `06613f728cc5ca1e75d6663ddcb7579272792eb3105e269ad069e53f1787d40a` | `63432aa244c17389cfc67ef455c8f5f163eafd7197604c93ef9f16d9bf4bc06c` |
| [澳洲餐廳外場](au-restaurant-floor-shift/scene-candidate.json) | 18 | `899fc1c5f3e595faf32a9e75f848ace786608fe9695a6253fc8d9bace70582d3` | `dcd9fa2cf0d9ea8e66c1da8010969758b4f049a0117df74660e9af643fd64f59` |
| [日本便利店店員](konbini-cashier-shift/scene-candidate.json) | 18 | `ea9142f767ae64893b0bc8f0677616de3863354107635d8c79d3efdcb972408a` | `130d400f7a074ba932f1fb0ff563a858d3d191b952f81cf8432806d93bd81c62` |

澳洲餐廳有七題：第七題 `table-ready` 的三句來源角色為 `restaurant-manager`，不是顧客，故隔離稿保持未填。逐句證據位於各場目錄的 `evidence.json`，含原始主稿、側車及音訊證據 SHA 和可解析的指標。來源角色不擴張為使用者逐欄批准、音訊聽審、素材授權或 UI 驗收。

三場前後 validator 均 exit 1；現行 schema 3 把原先缺失的 18 個 speaker 改報為不接受 `customer`，其餘缺口仍在。各目錄保留前後日誌；schema 數字沒有變更或冒充可用，schema 4 尚未開閘。重建程式 [build.py](build.py) SHA `29cfb4c9b0642ee7d29e97a9688207c1188269d2c3305b94f2c67c1efeaa151e`；使用獨立暫存輸出目錄重跑後三場摘要與雜湊完全一致。[摘要](summary.json) SHA `4b853361628a723eba8e6c04d9617b07abb429e97b4df5a02ea9669fca4fd456`。程式只讀取素材 bytes 計算雜湊，沒有播放或解碼。
