# 澳洲診所：三個圖鑑文字候選

本包只供主圖鑑流程審查，並非正式詞條或已發布資料；`key` 僅是草稿識別，不是資料庫 ID。先處理三個可由同題三問法支持的概念：特定診所首次就診、新病人表單、坐下等候。題目答案型詞圖建議題目解決後才顯示，實際時序、圖片、聲音、權利及跨端均未驗。例句、三語 gloss、讀音分段、A2/B1 難度均屬候選，需獨立內容與語用審核。未產生或播放音圖。

固定澳洲診所工作稿 SHA-256 `10964dea73dbcb27c143dd8160e1c9ff76620ee97e3621549694a7d627e3852b`，來源為內容工作樹 `scenes/drafts/au-gp-reception-authoring-work/scene-working.json`；三題採用範圍僅各自同版題目，不延伸至此新詞條。題目與問法如下：

- `au-gp-reception.first-visit` 題版 `bd8ee067b429918c1da62e53a7f98b8dec19521f8470f61bd0cf125d5b293e2e`、來源版 `4693ae2883edd8057f3bd0b8a7d810684bd400fba6031df095c02c4105d3c1fe`：first visit / first time at this clinic / first visit here；第三句的 here 依已定診所情境解讀，並不代表第一次看病。
- `au-gp-reception.new-patient-form` 題版 `2097856549eae9b0eb26c357e818f65faec29b4710894e5af7ce8758b760a096`、來源版 `8e714c023c2d8b602f2620ba77ebd0e59ef6104fb5e7eb9a853bad150f96b655`：三問法均要求完成新病人表單；其實際欄位和用途依診所而異，不推定專屬登記用途。
- `au-gp-reception.wait` 題版 `c5448abca25018fff344a400ddb661b24068c63581ba9b0c51058a09b0ecfbeb`、來源版 `cd85b57ea1a18e189a04771d1893fda3912b468dd50c5b38ee5ca5f7439ad828`：三問法均同時要求坐下及等候；不等同站著等或坐一下就走。

## 有界去重

已保存 2026-12-22 既有公開快照：英文 1,488 詞 SHA `e5926dc052dc052c934082f0acb5d6e76e485f8d53c7aab5fee5c544539e134f`；日文 1,469 詞 SHA `72d288baeed0575f0d4918cec41009c9b97a54b4cab5e04200c22b4919185319`。檢查 first visit、new patient form、sit and wait、初診、初次就診、新病人、座って待 等形式，未發現逐字對應；不聲稱全語義查重或目前正式庫同步狀態已驗。英文詞庫既有 `form-filling-desk` 是填單台，`dental-clinic` 是牙科診所，均非新病人表單或一般診所首次就診。內容工作樹 `scenes/drafts/jp-fourth-three-atlas-text-candidates-2026-12-18.json` 已有未發布 `first-medical-visit`，與本包第一概念重疊；主圖鑑應合併審核而非各自發布。不同語形或候選還需主圖鑑全量查重。

整句音標及澳洲口音待可靠來源及母語審查；不能用英美單詞讀音自行拼成已驗澳洲整句。查得 Cambridge 的 [visit](https://dictionary.cambridge.org/pronunciation/english/visit)、[patient](https://dictionary.cambridge.org/pronunciation/english/patient) 與 [sit](https://dictionary.cambridge.org/pronunciation/english/sit) 僅為單詞英美讀音參考，不視為三個完整詞頭 IPA 或 en-AU 已驗。

## 保險及費用邊界

不把 Medicare、OSHC、費用和理賠合成一個詞。澳洲 [Services Australia Medicare 說明](https://www.servicesaustralia.gov.au/about-medicare?context=60092) 與 [Medicare 參加條件](https://www.servicesaustralia.gov.au/enrolling-medicare?context=60092)，以及澳洲政府 [OSHC 資訊](https://privatehealth.gov.au/health_insurance/overseas/overseas_student_health_cover.htm) 與 [Study Australia OSHC 說明](https://www.studyaustralia.gov.au/en/plan-your-move/overseas-student-health-cover-oshc) 顯示這些是不同概念；資格、政策例外、費用及實際可索償額依個案及保單而異。本批未製作保險／費用詞條，後續應分別提出 Medicare、OSHC、看診費與向保險公司申請理賠的候選及獨立例句，不把任何示例寫成個案資格或必然給付。

`python3 verify.py` 與 `python3 -O verify.py` 僅核快照 SHA／數量、候選數量、讀音重組、例句重組、可點詞塊數及 gloss/kana 欄位；不能證自然度、完整查重、CEFR、詞圖、音檔或發布就緒。三詞仍缺可靠整詞 IPA、正式 ID、圖片及音訊，需在主圖鑑流程各自完成。

## 限定文字複審

三詞文字修正版已經獨立複審通過，範圍限本包固定候選的文字與詞塊；不代表正式出版或素材驗收。複審版本 `candidates.json` SHA-256 `e15b737951d8498906af1dc1c5b92782efd8cd9fef8bb980d66440fae92848b5`。其中首次就診須先與既有未發布日文初診候選合併審核，不能各自建立重複詞條。

音訊、圖片權利、完整詞頭 IPA 與正式資料庫 ID 均未核定；本包沒有音訊或圖片素材，也不授權發布。實際語音、視覺、介面時序及完整詞庫語義去重仍須在各自流程驗證。
