# 日本三場結構化工作包：來源限定獨立複核

以下記錄前審回報的固定版本及範圍；三包均**不得發布**。不同製作者逐題核對原始用戶收件、來源資料、選項及 sidecar；每場 24 段音軌只核 bytes SHA，未播放或解碼。下列驗證日誌均為**未通過**，不是格式或產品驗收。

| 場面 | 受審 scene-working.json SHA-256 | 受審 review-sidecar.json SHA-256 | 受審 audio-evidence.json SHA-256 | 受審 validator.log SHA-256 |
|---|---|---|---|---|
| [機場巴士](airport-bus-authoring-work/README.md) | `1e145716e672b1c4d9a41db8148a2c15858f74e0a0f371ec039c33eecf0f4699` | `ce35897297776f388031a647d5e46ff336c15729773b5f4383fb98a330553302` | `c81ad0dd1881138a15102e200ee1d84ea6942b3329892cf9039d833fa3d8fab5` | `115aa47c0badf3a6388666cc197edf03f011232bece8c9d402f54df0e47bbbb6` |
| [車站轉乘](station-transfer-authoring-work/README.md) | `528010c68706a4ee1d0353ac85f382a5c6524c801f59ea8ed442ec3dc90aae89` | `853af58669574e9117ad761a0777bcf1bf1f4edae87eaa246967160d080492c7` | `ab7e51a5b3fe678a65e8e68648b24e233e42d5d9373d20ee7e4608a468137143` | `22b2fe1daf95c9ccfa1ff0409493786fafdf21c74baaacd925970c902ab4052d` |
| [景點入場](timed-entry-tickets-authoring-work/README.md) | `e82adc98ccaf59ba98594b4698a4a7d2716b2b5a7e5711726885c6b9c7a09363` | `8ae302bf074c10da3e6c4d882e0f28eeebdafa20078e7873a1334ef8615a16f4` | `5f4db156e225d0ed9f5d1c2d2639243c0ea0383575a70d65d458a65b15e081c8` | `b9112c4e72bf24ca64ce88a02cfa2082643e8dc8be3d52f89e6304e3308e1618` |

各場隔離 validator 均列出缺標題、摘要、六題 `wordIds`，以及十二個 review 問法與 first 同聲線；詳見各工作包日誌。機場行李及景點 QR 題的新賦選項 ID 與歷史 ID 的區別，依各工作包保留，不推定使用者審過 ID。

此複核不代表母語審查、音訊主觀聽審、素材權利、視覺防洩答、正式 UI／手機／無障礙或音畫時序已通過，也不解除其他待決；新候選不繼承舊用戶決定。已有採用及免重聽範圍按原紀錄保留。上述 SHA 僅固定受審資料；後續變更須視影響重新審查。
