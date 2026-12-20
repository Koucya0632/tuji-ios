# 四場主管說話者隔離稿

此處僅供獨立複核，不能發布。逐句核對主稿、固定側車候選及音訊證據中的同題、逐字、聲線、來源說話者與檔案 bytes SHA；只在符合者加入 `speaker=manager`。原主稿、音檔及正式索引均未修改，反向刪除本次新增欄位即可回復各自主稿 JSON 資料。

| 場面 | 匹配句數 | 隔離稿 SHA-256 | 逐句證據 SHA-256 |
|---|---:|---|---|
| [澳洲餐廳外場 table-ready](au-restaurant-floor-shift/scene-candidate.json) | 3 | `ce0e706dfd8548823c0f45953153c1ba57bafe1a7175bcdaae81069161a56199` | `fe81605ac8413a0955dbf2e38da6f642f6ecb1d83bba33e03a85678d1855e4e1` |
| [澳洲首班](au-first-shift/scene-candidate.json) | 9 | `6cf2027b70e616493a9669c2183184b2816925c28a2f4e59dc212ed5da2ab749` | `2ddaf9f0bf47d35477d0f5b4c2cda674cadae5d4dec100ead6123c4826efbd95` |
| [澳洲面試](au-job-interview/scene-candidate.json) | 18 | `72385ba6e79cd561922dad92a6bf857b1cb5795fdbfeeb156cfc5d109dcd2470` | `3a78011c7b131eb87d2ef00b17aaa9b1c95a9de49f577a1ead80c80da5f2ae2d` |
| [澳洲入職](au-onboarding-paperwork/scene-candidate.json) | 17 | `d56834f7429c8ff3c2f61a2761ec9f16bd26e03b0cbd2493d0311ec7e25e6cf0` | `a58e7d9c437e1b694fc722f3552a9c248b680e7ae4a495c84bbb94ba690db5b4` |

餐廳 `table-ready` 三句來源為 `restaurant-manager`，這裡記錄其對 `manager` 的映射；其他 18 句顧客角色在[另一隔離候選](../customer-speaker-isolated-2026-12-20/README.md)，本稿未假稱已合流。入職 `super` 新 p3 已改文字而主稿無同版音檔，保持未填；`supervisor` 未被視為 `manager`。逐句證據含側車／音證固定 SHA 及可解析的指標；來源角色不等同使用者逐欄批准、聲音聽審、權利或 UI 驗收。

四場前後 validator 均 exit 1：現行 schema 3 對新 `manager` 仍會拒絕，其他缺口亦未解除，沒有改 schema 值或開閘。各目錄保留前後日誌。[建置程式](build.py) SHA `8a4362125ca121a28334b715dc571701cf3b917964f8b01816c770085f1ad6b0`；在獨立暫存輸出重跑後四場摘要與雜湊完全一致。[摘要](summary.json) SHA `9c03e9975f7563b04b745a6a4b99be879b6f5a6d45c8a7cae300ec0bd0aafda2`。僅讀取音檔 bytes 計算雜湊，沒有播放或解碼。
