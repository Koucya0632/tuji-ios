# 澳洲 18 場工作稿交接缺口盤點

2026-12-21；固定 iOS 內容草稿工作樹 HEAD `8e868eb910248dbef3cc6622bdd8d311343c5d42`。這是澳洲工作稿快照，依原需求僅準備交接，不開啟發布。逐場場面 SHA、完整 validator 訊息見 [results.json](results.json)。

以 `python3 audit.py --validator <validator>` 重跑；驗證器須符合 results 內固定 SHA，預設絕對路徑只在目前本機有效。腳本逐場複製既有音檔至暫存目錄供驗證器檢查路徑與格式，不播放或生成音訊；未提供圖鑑詞表，也沒有對遠端或正式資料寫入。

| 場面 | 主要客群／權益 | 題數 | 缺 wordIds 題尾 | 空 wordIds 題數 | 缺問法欄位筆數 | validator 訊息數 | 場面 SHA-256 |
| --- | --- | ---: | --- | ---: | ---: | ---: | --- |
| au-university-enrolment | student／free | 6 | student-number, oshc, address | 0 | 0 | 15 | `77e6d90f16425f2dbbfda136f9dd911195d831d9f95d21c2a995ecc230f5c80c` |
| au-tutorial | student／free | 6 | tutorial-01, tutorial-02, tutorial-04, tutorial-05, tutorial-06 | 0 | 0 | 5 | `00ae45a3fb7609ac9710aff2306f018d02532e37c67c8824a971ccd45c45460a` |
| au-bank-account | student／free | 6 | address, account-type, card-delivery | 0 | 0 | 15 | `c96b3f3ccfd5b807a333a1b079cf430465a91117aa5ef479361cdc102ba17ed4` |
| au-phone-sim | student／free | 6 | plan, identity, number | 0 | 0 | 15 | `a980198ef1b67ad521b3c82e55665dbcbf7345640cb52136c30d8dd15fbb9817` |
| au-share-house-inspection | student／free | 6 | move-in, stay-length, weekly-rent, residents | 0 | 1 | 9 | `4ba5d2d3b9a345cae0e38bc4e794c572e5529432dd96294a58517273c63f87a4` |
| au-gp-reception | student／free | 6 | first-visit, insurance, new-patient-form, fees, wait | 0 | 1 | 23 | `10964dea73dbcb27c143dd8160e1c9ff76620ee97e3621549694a7d627e3852b` |
| au-job-interview | working-holiday／lifetime | 6 | work-rights, start-date | 0 | 0 | 2 | `2150ef3c5083c7c347daad5dfbfb6a2879f61a72182cbe10a2abcb99c66b9d71` |
| au-onboarding-paperwork | working-holiday／lifetime | 6 | declaration, super, bank-details, emergency, pay-cycle | 0 | 1 | 13 | `6189278b34eca1dfeeb44af4187634c43ba573a12e04f39e2f9fdfb8c4cd32d0` |
| au-first-shift | working-holiday／lifetime | 6 | break, closing, help | 0 | 0 | 3 | `491f20ea22363fa93e5c0125efc6280d5c77faad339c0192dab503bd87729e03` |
| au-cafe-barista-shift | working-holiday／lifetime | 6 | cafe-01, cafe-02, cafe-03, cafe-04, cafe-05, cafe-06 | 0 | 0 | 6 | `a4cdda791b0735ea5140699331720daa5a8c4a7128ac6c3ef11d590aed256867` |
| au-restaurant-floor-shift | working-holiday／lifetime | 7 | party-size, ready, tap-water, split-bill, gluten, table-ready | 0 | 0 | 6 | `d279f50b352aeda7594e88b7f444f11018684673644907a068aa215cbae1830c` |
| au-hotel-housekeeping-shift | working-holiday／lifetime | 6 | checkout-first, stayover, dnd, broken, later | 0 | 0 | 5 | `ce8627663c5c9f9e7991430f557588548c535b8191b09d86216d1a76b8b53284` |
| au-airport-train | travel／lifetime | 6 | airport-01, airport-02, airport-03, airport-04, airport-05, airport-06 | 0 | 0 | 6 | `fe6df804b814a5a5894112c68bb01b244506a4a8abb158a68047888ba291df24` |
| au-cafe-order | travel／lifetime | 6 | surcharge-pending, order, size, milk, takeaway, name | 0 | 0 | 18 | `2864ac53e3b2ee6635bae35baf95271a2198698f7092624567b5165af54be56b` |
| au-pub-order | travel／lifetime | 6 | surcharge-pending, at-bar, table-number, tab, id, deliver | 0 | 0 | 18 | `4ea7326177dc04cedfad2504d1b504f98aaead69b97d12bf9bc43a39575be850` |
| au-supermarket-self-checkout | travel／lifetime | 6 | bagging, unexpected, payment, help | 0 | 0 | 6 | `262d43505945913f04b2875de9fc4e7a53adc732f43de9caa19836e779d50614` |
| au-hostel-check-in | travel／lifetime | 6 | key-deposit, checkout, bed, kitchen | 0 | 0 | 16 | `96f10efde1f9dd9f15092e2b687f1f288207f7a416610f047f6c47e0f01a5f1c` |
| au-beach-lifeguard | travel／lifetime | 6 | between-flags, rip-warning, closed, help, return-flags, safety-signs | 0 | 0 | 6 | `d41af2b266d6ff0768d1df06533c06a0b200f8941571179f38e0d54ebb7349ac` |

共 18 場、109 題；18 場驗證器 exit 非零，82 題缺 wordIds。此處缺欄計數以 JSON 欄位／型別判定，不代表已填 ID 的語意、正式存在、圖片、地區適配或權利已核。主要客群、6 免費／12 永久會員及 destination 均依固定檔對照需求，不能推論實際設備權益。

機械結果不證母語審稿／審聽、制度與安全事實、TTS 聲線及授權、圖像與版權、用戶採用、實機、輔助技術或答前防洩答。已確認音檔及既有免重聽範圍依原決定保留；本次未播放音訊。澳洲場面在英文學習支援與全部交接條件完成前不得發布。
