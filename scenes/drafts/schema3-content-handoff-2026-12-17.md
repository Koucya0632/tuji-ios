# 36 場：正式 schema 映射交接（內容工作稿）

比對基準 `origin/main` commit `b4a110ef7beb7dc0356d441cb79fe849a6aee83a`；`SceneContent.swift` SHA `89b71ef8fdce1c24db8e959dee71982abb86715b3579e2e1bb0c2000c17b75cf`、`validate-scenes.mjs` SHA `4839d6f8a01676ebf9cc16e64a0219202224ac91803ab029c70df999c02673e9`，本工作樹這兩檔相同。這是內容映射盤點而非正式 App、權利或制度驗收。

目前**沒有一場可證明完整符合交付條件**：36 份工作稿皆明示素材權利／顯示時序或正式映射尚待核；不把「尚未證明」等同已證不可實作，也不以補造或刪除欄位達成 validator 通過。以下逐場列重要具體缺口，並非所有問題的窮盡清單。

共通前提：每場需固定可用的已採用題版與標題摘要、題前／答後邊界、三問法和選項／唯一正選、回應、正確角色、詞條與來源。音畫須有可核 bytes／精確映射及使用權；現階段草稿含 SHA 與來源紀錄，但沒有證明正式素材許可或全部媒體可交付。不得把題級採用擴成逐語、權利或未匯出版本的採用。

現行 schema 3 的 `Phrasing.Speaker` 僅 clerk、staff、register、screen；`SceneQuestion` 提供 goal、phrasings、choices、response、explanation、wordIds，沒有已確認的跨題／答錯／跳過後安全補充契約。每題需至少 3 問法、恰一 first、至少兩個 review，且至少一個 review 為 fast 並有 ambience；另需唯一正選及非空 response.text；音檔名稱遵循 ID 命名。角色可否以現有 enum 表達需按語義確認，不能因字串相似自行替代；欄位存在也不證時序可行。

| 場面 | 本場需處理的具體內容或映射 | 來源固定 |
| --- | --- | --- |
| [airport-bus](airport-bus-normalized-working.md) | 候車／乘車視覺與題後目的地個案須按已審版本及時序核實；行李題選項已依 v3 外層修正，待重新獨審。 | `f0e33f66f24bebcbb3acf396b89495ab084a7d917b21b942ba3369f602198ae1` |
| [au-airport-train](au-airport-train-normalized-working.md) | 站務角色、06 無聲閘門 stable ID 及 02 較新同一卡首次前提／答後站費須保留。 | `189f655bf882cd6fc7276db8efb01bf68d491b13199721f24db3de8b9bc27eac` |
| [au-bank-account](au-bank-account-normalized-working.md) | 地址題動作方案待用戶決定；TFN 與利息扣繳依銀行和個案限定。 | `26d08ba35b69c146ff6cf1ac4a6520378909ff6daf6a17e4286df3b04ed873b2` |
| [au-beach-lifeguard](au-beach-lifeguard-normalized-working.md) | lifeguard 角色不在 schema3 enum；安全補充須答對／錯／跳立即顯示，跳過進度與跨題未決。 | `06eaefe86f068241063fe859af9754a9df3064b1612c6263d3b72e9622959a03` |
| [au-cafe-barista-shift](au-cafe-barista-shift-normalized-working.md) | 顧客角色與客製條件、extra hot 程度及日文字幕時序需核。 | `af125252f3ed58ded274055553e3f18dbff60f91cb15f2d66bb8f4ac9bac95c7` |
| [au-cafe-order](au-cafe-order-normalized-working.md) | milk／size 待審；10% 告示須預顯，接受不等於付款。 | `96886f1553ec87354204c11ede155492a430b352dd295d3f3901f7f69127a6d1` |
| [au-first-shift](au-first-shift-normalized-working.md) | clock-in 模擬與真打卡不同；roster／help 語氣差異待母語。 | `327d928e54015132c31c9259ab054f61566b13e5a60837828958559c4ae5a0e0` |
| [au-gp-reception](au-gp-reception-normalized-working.md) | insurance have／covered、fees 指令與可申請差異待母語與專業判斷。 | `b5806ca28717fe6c3d6b10c523e5a88c1de7bc9690a8190ce3dd38d5bba3fcf5` |
| [au-hostel-check-in](au-hostel-check-in-normalized-working.md) | checkout at／by 語義差異待母語；護照及鑰匙押金不證現實完成。 | `54df2e3f7d26bfa5672af5fb7f7d5be6bbf2117119c347205c007a848232cc4d` |
| [au-hotel-housekeeping-shift](au-hotel-housekeeping-shift-normalized-working.md) | 勿擾 for now 與 skip 差異待母語；進房及真實操作不推完成。 | `133814216c0ef7f400c5d0c39f7d7e6caf78c84af107b7eecbb8c0ba180e7a88` |
| [au-job-interview](au-job-interview-normalized-working.md) | start-date 的 earliest／soon 與例答是否最早未決。 | `a954f9d80a9e862da87c4fc43130451727a1d07fc1bc7c1e564f929fde1c16a7` |
| [au-onboarding-paperwork](au-onboarding-paperwork-normalized-working.md) | TFN、super 等為虛構雇主情境，制度範圍及個案不推定。 | `d882b242f959949e14fc61363f4a8b21b707a4d16f10e52ccb7a9a99599303f5` |
| [au-phone-sim](au-phone-sim-normalized-working.md) | identity 出示示意與核身成功不同；真實動作及時序待核。 | `4a2e4030e87f795c377e3ada7befcd2811c1dd0e0b8763951979c6231a7e629a` |
| [au-pub-order](au-pub-order-normalized-working.md) | 15% 告示須預顯；at-bar／deliver 指涉待審，接受不等於付款。 | `311be438c4a70d1fa038b06545cf4b00e3a9b26c017d7ad6ca3853802262ec33` |
| [au-restaurant-floor-shift](au-restaurant-floor-shift-normalized-working.md) | customer／manager 角色與過敏僅向廚房確認須保留；語意候選待審。 | `62691ddabc118f003729d894c75e1f57b0ea8512a82286e9a5d322bfd1ddaa5c` |
| [au-share-house-inspection](au-share-house-inspection-normalized-working.md) | 已採用四語開場須保留但 schema 不具四語場面開場；住戶人數指涉未決。 | `3c0ba67c06f7f1e3fd9c5652ea5f20d0adf5f50b6c1d994d85194516dbbede06` |
| [au-supermarket-self-checkout](au-supermarket-self-checkout-normalized-working.md) | 原版 30 格僅限特定題／畫面／繁簡，手機新版待審；畫面 stable ID 位置與答後分離。 | `6b1864c6c8278a912a2aabd68144e82fb4e3a9e13c808449d500ab2fe98d978d` |
| [au-tutorial](au-tutorial-normalized-working.md) | tutor 角色不在 schema3 enum；4 題無口語回應，動作與答後狀態尚無可證原生映射。 | `b615c3f7a2ad35792ea44bc450bb36a597540c55493d06b59be557e2333abd25` |
| [au-university-enrolment](au-university-enrolment-normalized-working.md) | 8533 完整現行編纂及適用範圍未證，地址題及保險不得推個案；此次僅加來源重核連結，題目正文未變。 | `6de039e9f05dc2de84de7fc1b6b43ddddbcd4f09caa3d84a72e584a202f91b3d` |
| [bank-account-opening](bank-account-opening-normalized-working.md) | 6 題正選 ID 可證；card-delivery 已核 v6 原題與同版收件。日文介面新稿未採用，證件及簽名規則限定原銀行。 | `97b2bee8ac52f0ebf4a10cea07244795794b9a0a0709ff2a2631da56cf12997e` |
| [city-bus](city-bus-normalized-working.md) | 司機與車廂廣播角色、上下車及箭頭時序須核。 | `54e80e1a3cbe5ed14b7b750b391e78782c437af8e2d61b0302ab9db10510aba5` |
| [clinic-reception](clinic-reception-normalized-working.md) | 7 題中 4 題歷史 ID 可證；form、temperature、wait 依受審三語內容新賦 ID，非歷史 ID，正式整合待核。資格確認書及保險條件不可外推。 | `9e94aaa9147221b48e712c65a53ad6d3e90b34163052d9f78a0cc00818422390` |
| [first-shift](first-shift-normalized-working.md) | 勤務結束、休息語氣待母語；員工卡模擬與真實打卡不可混同。 | `1974906f5970482b939a5c9d2788c7f2a39d85d48d524cea48b3518ddfe493a6` |
| [ic-card-top-up](ic-card-top-up-normalized-working.md) | topup-04 既有題前視覺線索風險未解；三版 stable ID／位置與屏幕狀態需保留。 | `fa22b264ea0dacfc0b9c3eb3f562d0d812823a244ab214f6b8f69ce5dec98178` |
| [izakaya-floor-shift](izakaya-floor-shift-normalized-working.md) | 顧客／店員角色及答後行動時序須核，不得把回答當完成服務。 | `8c8234a75f91acb0b8417955b2f5e07a32dee5b85ce4353cfd132a0064378ee5` |
| [konbini-cashier-shift](konbini-cashier-shift-normalized-working.md) | 店員／顧客角色與答後操作時序需映射，真設備及圖片權利待核。 | `077c80f41a704f30c90602b6041139922744b2bbac92a4830facaa72d647c802` |
| [part-time-job-interview](part-time-job-interview-normalized-working.md) | residence 使用者於 12/18 指示先依建議評估 B（面試口頭確認）；新文案、題 ID／聲音及專業審查未完成，舊問法非定稿。 | `e34f3f668bcba4f7af3bf8486a7fe2a55bd47e246c1d5d60e24a2fcb99b75db0` |
| [real-estate-agent](real-estate-agent-normalized-working.md) | 7 題正選 ID 已由固定內容映射；連帯保証人術語修訂待用戶決定。 | `d429da45c3c5feac12aa985465dc017bff4de7a9b4cfe88a84f80f930cae2af4` |
| [resort-housekeeping-shift](resort-housekeeping-shift-normalized-working.md) | amenities／備品語義待審；浴場 23:00 歷史個案不可題前展示。 | `7a60320de5cd920eeb46775642f95390b5bdf5b8595a754cda0b7fa03525a4ef` |
| [restaurant-waitlist](restaurant-waitlist-normalized-working.md) | estimated-wait 中性題前已採用，須保留三語及原 A 音段；舊題前不可回填。 | `a565fc558af47f561a09c37abeafeec2701afcf4258884d331a55d3636ca5913` |
| [shift-requests](shift-requests-normalized-working.md) | submit／cover／phone 外層選項與歷史 ID 對應未證，已依同版語意提出新賦 ID，待獨審；read-roster 為三版無聲畫面。 | `a628d448e19905790fc71fe10a889f857840cd489016556174a0db8094782b32` |
| [station-transfer](station-transfer-normalized-working.md) | 站務人員方向與箭頭時序須核，不得推定實際轉乘。 | `931a2e925564ba99cc77c3a13874aba65efd6c82ec23422979ceae86ab7b4dbd` |
| [timed-entry-tickets](timed-entry-tickets-normalized-working.md) | QR／付款及入場動作與實際完成不同；題前畫面版本待核。 | `c87dd042cc020659bd61b40048008b4e89387e3b7ba46d996e24d06e3da051b4` |
| [university-class](university-class-normalized-working.md) | 6 題正選 ID 已由固定內容映射；課堂用語及母語待審。 | `dd27631e315ea82cf03b876469952eef18995a28e8e0eebf825d94fa65269fe5` |
| [university-international-office](university-international-office-normalized-working.md) | 6 題正選 ID 已由固定內容映射；在留資格與報到例子須保留限定。 | `e110fbf25ffde2ea2004997875754f2d82144bf8159182a5ffcaa4fa02c7c97b` |
| [ward-office-move-in](ward-office-move-in-normalized-working.md) | move-05 國保用語修訂待決；資格及戶長條件依新宿個案限定。 | `50b4b6bf96086fceec121cb9e0eb1a4a5f6640b34645c2479d542865666d67c0` |

## 可做的下一步

先處理使用者決策及已核來源與音畫權利，再逐題核對角色、畫面及答前／答後時序；必要的 schema/工程支援另交產品工程。取得充分證據後，針對單場製作隔離可驗原稿，檢查內容、媒體與 index，再交獨立審查。上述未驗項未完成前不建立正式場面 JSON。

本次未改 App、內建資源、正式 index，未複製、播放或解碼音訊；未發布、推送或提交。此交接待獨立複核。

## 正選 ID 映射更新紀錄

五場 32 題中 29 題可由[固定逐題證據](jp-student-correct-id-evidence-2026-12-17.json)映射正選 ID；該證據現行 SHA `ee7bb24e87ea045e6a68e54f3335406acc501d5c6eb39bad614f1ce49e71db33`（歷史版本 SHA `4574f81b44dabf3ebd411f3b55c7ab07983f40e8ebc83c3f084acda0d4e860c3`），前版 28 題已完成限定獨立複核，本版更新待複核。剩餘三題為診所 form、temperature、wait：後續未受審候選（與原已受審題版分開）給出正答字串及 correct_id，但其三語選項為斜線字串、未逐項固定 stable ID；實驗 ID 依位置新造，不可冒充受審原 ID。逐題版號及文字見證據。銀行 card-delivery 透過 v6 learner／choices 及同版收件完成追查；choices-v6 與 v5 位元組相同且內文仍標 v5，為同份清冊沿用，非獨立更新。不得按選項位置推測。這僅是內容 ID 映射，不解除 schema、母語、顯示時序或素材權利問題；前一版交接 SHA `6e05f8ab52b0aa0761fdd5565244b99d0a96dea8efe12b3c556905295b0b9b90`。

後續追查：銀行 v6 與診所三題候選比對更新於 2026-12-17；本輪映射與交接尚待獨立複核，先前 28／4 結論及對應 SHA 為歷史。

## 診所新賦 ID 編製更新

診所 form、temperature、wait 的同版三語受審選項、三問法與答後說明已有唯一意圖並經限定獨審；依[提案](jp-clinic-new-choice-ids-proposal-2026-12-17.md)人工新賦各選項 ID，原題 ID 不變。五場 32 題現為 29 題歷史 ID 可證、3 題使用新賦 ID；這是內容部編製，不宣稱用戶審過 ID 或已正式實作／發布。上文「剩餘三題」為歷史 ID 查核，並非新稿仍無 ID；schema、音畫、母語、時序與 UI 仍待驗，本次工作稿修訂待獨立複核。

## 排班三題新 ID 提案

submit、cover、phone 的外層選項與舊 stable ID 未綁定；依真實同版題級收件、三問法與三語答後辨認唯一意圖，提出人工新賦 ID，題目 ID 不變。詳細來源與各選項見 [提案資料](shift-requests-new-choice-ids-2026-12-17.json)，SHA `53fbc7c8262aa3d21dbeedfc35fab1c033a773efa92b3bc8e38a913c5c6f3b3a`。此為待獨審工作稿，非歷史 ID、用戶審過 ID、正式判分或發布；實作、母語、音畫和 UI 仍待核。

## 居酒屋結帳及房務浴場 ID 追查

bill、bath 的同版受審外層三語選項與內層 stable ID 清單逐字一致，且內層明示正選 `a`；已核各自真實題級收件。此為該題版歷史 ID 映射，未新賦 ID、不推其他版本，詳見[證據](jp-bill-bath-choice-ids-2026-12-17.json) SHA `3e3ae59ffa91b37ef1a63f0bd7d90e138bb4a52b90f6e9dfd5f0d2ba1679c627`。浴場 23:00 為歷史答後案例，不得題前顯示；時序、母語、權利及正式 UI 仍待驗。本次待獨立複核。
