# scenes-jp-student-01｜日本留學生五場：逐題製作稿 v5

2026-12-01；依 [需求](../scenes-three-audiences-request.md)與使用者確認的[樣板](../scenes-three-audiences/calibration-delivery-v6/authoring-template.md)撰寫。供獨立審查，**不是完成稿或 App 資源**。目的地日本；學習語言 ja-JP；解說語言繁中、簡中、英文；主要客群留學生、免費；銀行、房仲、診所加標打工度假（不改權益），兩個大學場面無加標。首練為問法 1，複習為問法 2/3；每列三句用 `／` 分隔。每題問法 3 預計加速＋對應環境音；音訊均為 TTS，三種逐段音檔及口語回應的候選檔尚未產製、審聽或驗證。不得按申請參數假定 Chirp 3 HD 已加速。此稿不以真實人聲宣傳。所有題號為候選穩定 ID，均以場面 ID 為前綴；與正式使用中 ID、進度及兩端 schema 尚待機械核對。

每列「狀況」為製作內部情境；問句答案、預期回應不得在聽題前向學習者透露。所有人名、表單、店名、校名、地址和數值為虛構。`三語解說` 順序為繁中、簡中、英文；它是逐題意思及答後說明草稿，不表示已通過獨立翻譯或母語審稿。選項見 choices-v5.md，題前與答後三語草稿見 learner-state-v5.json，均待複審；不應由工程直接解析本表作成品。每題按 `<question-id>.p1/.p2/.p3/.response` 預留邏輯媒體 ID；未生成之檔案及 hash 不得填造，無口語回應時不生成 response。文字稿不構成畫面、音訊、約三分鐘或實機首練/複習完成。

## 來源與前提（2026-12-01 查閱）

- **銀行**：「銀行 A」為虛構銀行，窗口作業以栃木銀行為參考。2026-12-01 日本時間 18:17 前查閱：[開戶指引](https://www.tochigibank.co.jp/individual/service/deposit/account/application/)列外國籍至窗口，攜印鑑及身分證件；[外國籍客戶資料](https://www.tochigibank.co.jp/pdf/individual/foreign_customers/about_start_account.pdf)列留學生在留卡、就學證明（如學生證）、聯絡同意書及在留期間等條件。後者頁腳為 2020.2，銀行仍可能更新條件；須於正式發布前重核。例中留學生入境已逾六個月、在留剩餘超過三個月，已備原件與必要同意書。銀行列攜印鑑，但未證實該行是否接受簽名替代；本例窗口說將另確認，不表示接受或拒絕簽名。說話內容與回答為教學創作。金融卡寄送至登記住址為本例另設之虛構條件，未以該行同一窗口之可直接讀取一手文件證實；不採搜尋快取中的期限或混入其他銀行／申辦途徑。審核與是否可開戶依銀行實際規則，並不保證。
- **大學**：虛構「青葉國際大學」及其留學生窗口，手續、日期及學生保險依校別；[京都大學國際學生手冊](https://www.kyoto-u.ac.jp/sites/default/files/inline-files/Revised2_HandbookForIntlStudents_20250806-717d818d53b76215ac3a5628293fc8bb.pdf)示大學查在留卡影本及學生責任保險的例子；[JASSO 保險](https://www.studyinjapan.go.jp/ja/life/insurance/)說明學生保險可依校確認。虛構校報到問法不是宣稱各校都有同一規則或每人必須加入某一民間學生保險。
- **找房**：[國土交通省外國人租屋資訊](https://www.mlit.go.jp/jutakukentiku/house/jutakukentiku_house_tk3_000017.html)與[國土交通省國際應對手冊](https://www.mlit.go.jp/common/001201742.pdf)第19頁說明各費用、保障與條件可能因物件不同。本例只問需求與安排看房；是否使用保證公司、押金／禮金／仲介費及金額均依物件，名稱作辨識補充，未承諾可租、未簽約。
- **診所**：[厚生勞動省 2026 年資格確認](https://www.mhlw.go.jp/stf/newpage_50657.html)說明就醫受付出示マイナ保険証或資格確認書；讀卡失敗另有處理，不能把資格情報のお知らせ單獨當資格確認書。虛構一般診所、本人持資格確認書，本場只模擬行政受付；後續結帳／預約作獨立櫃台補充，不展示或指示看診／醫療判斷。不同診所步驟不同，不承諾叫號或量溫為通則。
- **大學課堂**：虛構大學、課程、portal 和時間，所有數值僅為本例；不把某課程的期限、提交管道、學校流程寫成制度。日期時間示意採日本時間。

## 銀行開戶 `bank-account-opening`

角色：留學生本人／銀行窗口，學習者始終為辦手續的留學生。目標：聽懂窗口對本人資料及申請的確認；情境如上，不提前透露待聽答案。虛構聲音場景為櫃檯候客聲，素材尚待製。六題各三問法、預期回應（動作或口語）和繁中／簡中／英文解說如下。

| ID | 狀況與要聽出 | 三種日文問法 | 本例可接受回應 | 三語解說 |
| --- | --- | --- | --- | --- |
| bank-account-opening.service | 申辦一般帳戶，窗口問用途種類 | 本日はどのようなお手続きですか。／今日はどんなお手続きでしょうか。／本日のお手続きをお伺いできますか。 | 口座を開きたいです。 | 辦理開戶。／办理开户。／Ask to open an account. |
| bank-account-opening.documents | 本人備有在留卡與學生證，窗口要求兩者 | 在留カードと学生証を見せてください。／在留カードと学生証をお願いします。／在留カードと学生証をご提示ください。 | こちらです。並遞上兩證件 | 出示在留卡與學生證。／出示在留卡与学生证。／Show both your residence card and student ID. |
| bank-account-opening.seal-signature-guidance | 本人已帶印章並先詢問簽名是否可用；窗口請備印章，簽名另行確認 | 印鑑をお持ちください。サインについては確認いたします。／印鑑をご用意ください。サインが使えるかは確認します。／印鑑をお願いします。署名を使えるかどうかは確認いたします。 | はい、印鑑を持っています。 | 請備印章，簽名可否另行確認；不代表已接受或拒絕簽名。／请准备印章，签名是否可用另行确认；不代表已接受或拒绝签名。／Bring a seal; whether a signature can be used will be checked. This does not mean it has been accepted or refused. |
| bank-account-opening.address | 櫃台指向表單請填兩項資料，已備虛構地址及電話 | こちらに住所と電話番号をご記入ください。／ご住所と電話番号をここに書いてください。／住所と電話番号をこちらにご記入ください。 | 在虛構表單填住址及電話 | 填住址與電話。／填写地址和电话。／Write the address and phone number. |
| bank-account-opening.purpose | 本例用途生活費，窗口問開戶用途 | 口座は何にお使いになりますか。／口座を開く目的を教えてください。／この口座のご利用目的は何ですか。 | 生活費のためです。 | 說明生活費用途。／说明生活费用途。／Say the account is for living expenses. |
| bank-account-opening.card-delivery | 本例現居住址與銀行登記地址相同；窗口告知將寄出卡片 | キャッシュカードはご住所に郵送します。／カードはご登録の住所へお送りします。／キャッシュカードはご自宅にお届けします。 | わかりました。 | 本例卡片會寄到登記住址；實際以銀行通知為準。／本例卡片会寄到登记地址；实际以银行通知为准。／In this example, the card will be mailed to the registered address; check with your bank for actual arrangements. |

## 大學留學生窗口報到 `university-international-office`

角色：學生／虛構青葉國際大學留學生窗口；目標是聽懂本校報到提示。學生已到校報到，窗口是說話者；保險、證件均為示例。場景背景：安靜校園行政窗口，虛構資料與標誌；素材尚待製。

| ID | 狀況與要聽出 | 三種日文問法 | 本例可接受回應 | 三語解說 |
| --- | --- | --- | --- | --- |
| university-international-office.residence-copy | 窗口要在留卡影本 | 在留カードのコピーを提出してください。／在留カードの写しを出してください。／在留カードのコピーをお願いします。 | こちらです。並交影本 | 提交在留卡影本。／提交在留卡复印件。／Submit a copy of the residence card. |
| university-international-office.photo | 校方收製作學生證用的人像照；本人已準備 | 学生証用の写真を提出してください。／学生証に使う写真を出してください。／学生証に使う写真をお願いします。 | こちらです。並交照片 | 交學生證用照片。／交学生证用照片。／Submit the photo for the student ID. |
| university-international-office.address | 窗口請登記在日住址 | 日本での住所を登録してください。／日本の住所を登録してください。／日本で住んでいる住所を登録してください。 | 以虛構地址完成登記 | 登記在日住址。／登记在日地址。／Register the address in Japan. |
| university-international-office.health-insurance | 窗口確認國民健康保險是否已加入；本例已加入 | 国民健康保険には加入していますか。／国保にはもう入りましたか。／国民健康保険への加入はお済みですか。 | 加入しています。 | 告知本例已加入；實際資格向窗口確認。／告知本例已加入；实际资格向窗口确认。／Say that you have joined in this example; confirm eligibility with the appropriate office. |
| university-international-office.student-insurance | 詢問是否要聽校方學生保險介紹 | 学生向け保険の説明を聞きますか。／学生保険について説明を聞きたいですか。／学生保険の案内をお聞きになりますか。 | お願いします。 | 要聽學生保險說明，不表示必須加入。／要听学生保险说明，不表示必须加入。／Ask for information; this does not mean enrolment is mandatory. |
| university-international-office.orientation | 窗口告知本校虛構說明會是週一上午十點 | オリエンテーションは月曜日の午前十時です。／説明会は月曜の午前十時に始まります。／月曜日の午前十時から説明会があります。 | 月曜日の午前十時ですね。 | 說明會週一上午十點。／说明会周一上午十点。／Orientation is Monday at 10 a.m. |

## 大學課堂 `university-class`

角色：虛構青葉國際大學的學生／授課老師。虛構課堂、姓名和日期；教師正常語速，第三版本另作加速並加入可用授權教室音。課前已交代本題需要的固定資料，題前不顯示待聽答案。無需製作真實校徽。

| ID | 狀況與要聽出 | 三種日文問法 | 本例可接受回應 | 三語解說 |
| --- | --- | --- | --- | --- |
| university-class.roll-call | 老師點名虛構的林同學，本人是林 | 林さん、いますか。／林さん、出席していますか。／林さん、来ていますか。 | はい、います。 | 聽到自己名字時回應在。／听到自己名字时回应在。／Answer when your name is called. |
| university-class.handouts | 每排最前方學生拿到講義，老師要求往後傳 | プリントを後ろに回してください。／このプリントを後ろの人に回してください。／講義のプリントを後ろへ回してください。 | 將講義傳給後方 | 講義往後傳。／讲义向后传。／Pass the handouts to the people behind you. |
| university-class.page | 已拿到課本，老師指定第十二頁 | 十二ページを開いてください。／十二ページを開けてください。／教科書の十二ページを開きましょう。 | 打開第十二頁 | 翻到第十二頁。／翻到第十二页。／Open to page twelve. |
| university-class.pairs | 老師要求兩人一組 | 二人一組になってください。／二人ずつ組んでください。／二人でペアを作ってください。 | 兩人組隊 | 兩人一組。／两人一组。／Work in pairs. |
| university-class.submission | 本例本週五下午五點前交至課程 portal | レポートは金曜日の午後五時までにポータルに出してください。／金曜の午後五時までにポータルからレポートを提出してください。／レポートをポータルで金曜日の午後五時までに提出してください。 | 金曜日の午後五時までにポータルですね。 | 在 portal 於週五下午五點前交報告。／在 portal 于周五下午五点前交报告。／Submit the report through the portal by Friday at 5 p.m. |
| university-class.questions | 老師請問題留到課後 | 質問は授業の後でお願いします。／質問は授業が終わってから聞いてください。／質問があれば、授業後にお願いします。 | わかりました。 | 有問題課後再問。／有问题课后再问。／Ask questions after class. |

## 不動產公司找房 `real-estate-agent`

角色：客人／虛構房仲店員；僅來店諮詢與看房、不含簽約。虛構日期、線站、租金及需求；題前只給使用者自己的需求，不給對方即將說出的內容。場景圖鑑無租屋主題，列相依並按主圖鑑流程查重；不在本批造詞。素材：虛構店面、示意物件資料及日本房屋格局符號；未產製。

| ID | 狀況與要聽出 | 三種日文問法 | 本例可接受回應 | 三語解說 |
| --- | --- | --- | --- | --- |
| real-estate-agent.move-in | 希望四月入住 | いつごろ入居したいですか。／ご入居はいつごろをご希望ですか。／ご入居の時期はいつごろをお考えですか。 | 四月ごろです。 | 回答預計入住時間。／回答预计入住时间。／Say when you would like to move in. |
| real-estate-agent.budget | 本例每月預算七萬日圓 | 家賃のご予算はいくらですか。／月々の家賃はおいくらぐらいをお考えですか。／家賃の予算を教えてください。 | 月七万円です。 | 回答每月租金預算。／回答每月租金预算。／Give your monthly rent budget. |
| real-estate-agent.station | 希望青葉站附近，站名虛構 | どちらの駅の近くがよろしいですか。／ご希望の駅はありますか。／何駅の近くでお探しですか。 | 青葉駅の近くです。 | 告知希望的車站。／告知希望的车站。／Name the station you prefer. |
| real-estate-agent.layout | 偏好 1LDK（一間獨立房間，另有起居、用餐與廚房空間） | 間取りはどのようなものをご希望ですか。／ご希望の間取りはありますか。／どんな間取りのお部屋をお探しですか。 | 1LDKがいいです。 | 告知期望格局。／告知期望户型。／State your preferred layout. |
| real-estate-agent.guarantor | 此虛構物件允許選擇個人連帶保證人或保証会社；本例選後者，結果尚未審核 | 連帯保証人と保証会社、どちらを利用しますか。／連帯保証人を立てますか、それとも保証会社を使いますか。／連帯保証人と保証会社のどちらをお考えですか。 | 保証会社を利用します。 | 選擇個人保證人或保證公司；條件與審核因物件而異。／选择个人保证人或保证公司；条件和审核因房源而异。／Choose an individual guarantor or a guarantor company; conditions and approval vary. |
| real-estate-agent.viewing | 店員詢問是否要看房 | 内見に行きますか。／お部屋を見に行きますか。／内見をご希望ですか。 | お願いします。 | 答應看房，不代表簽約。／答应看房，不代表签约。／Agree to view the room, not to sign a lease. |

補充詞名：敷金、礼金、仲介手数料可作被動辨識；不寫全國一律收取或固定數額。此題不引導簽約或付款。

## 診所初診櫃台 `clinic-reception`

角色：病人／虛構診所行政櫃台。本人首次到診，具有資格確認書；就診內容不呈現，診所流程只為示例。為同時滿足六個受付步驟及原大綱的結帳與下次預約，另設第七題的後續行政情境；不得呈現看診或以行政流程推斷診療結果。虛構單據與姓名。診所／受付主題列圖鑑相依，不以牙科代替一般診所。

| ID | 狀況與要聽出 | 三種日文問法 | 本例可接受回應 | 三語解說 |
| --- | --- | --- | --- | --- |
| clinic-reception.first-visit | 本人第一次到此診所 | 当院は初めてですか。／こちらのクリニックは初めてですか。／当院の受診は初めてでしょうか。 | 初めてです。 | 告知第一次來。／告知第一次来。／Say this is your first visit. |
| clinic-reception.insurance | 本例具有資格確認書，櫃台要求出示 | 資格確認書を見せてください。／資格確認書をお願いします。／資格確認書をご提示ください。 | こちらです。並出示資格確認書 | 出示資格確認書；其他人可使用適用的マイナ保険証。／出示资格确认书；其他人可使用适用的マイナ保険証。／Show the qualification certificate; others may use an applicable My Number health insurance card. |
| clinic-reception.form | 櫃台給虛構問診表，請填寫 | こちらの問診票をご記入ください。／問診票に記入をお願いします。／この問診票をお書きください。 | 虛構填寫或  わかりました。 | 填寫問診表；不回答醫療問題。／填写问诊表；不回答医疗问题。／Fill in the questionnaire; the exercise does not ask for medical information. |
| clinic-reception.temperature | 此診所用體溫計，櫃台請量溫 | 体温を測ってください。／こちらで熱を測ってください。／体温測定をお願いします。 | 量體溫（模擬） | 照櫃台指示量溫。／按前台指示测体温。／Take your temperature as directed. |
| clinic-reception.wait | 本例按姓名叫號，請等待 | お名前をお呼びするまでお待ちください。／名前を呼ばれるまでお待ちください。／お名前をお呼びしますので、お待ちください。 | わかりました。 | 等叫名字；每間診所方式不同。／等叫名字；各诊所方式不同。／Wait until your name is called; clinics differ. |
| clinic-reception.payment | 時間跳轉：診療不在練習呈現範圍；診後回到行政櫃台，金額顯示為虛構 1,000 円 | お会計は千円です。／お支払いは千円になります。／お会計、千円をお願いします。 | 千円ですね。 | 本例結帳一千日圓；不推算診療費。／本例结账一千日元；不推算诊疗费。／The fictional charge is ¥1,000; it is not an estimate of medical cost. |
| clinic-reception.next | 時間跳轉後的診後行政片段，櫃台問是否預約下次；本例欲預約 | 次回の予約は取りますか。／次のご予約をお取りしますか。／次回のご予約をなさいますか。 | お願いします。 | 回應要預約，診療決定不在練習範圍。／回应要预约，诊疗决定不在练习范围。／Ask to make the next appointment; medical decisions are out of scope. |

## 媒體、引用與驗收狀態

- 本稿共 31 題（其中診所 7 題）、93 個口語問法；每題三版本需對應唯一音訊和回應音檔，p3 加速及對應環境音、翻譯、圖稿、說話者/播放實現均尚未產製或審查。詞條依場面逐題表另列 `atlas-candidates-v5.md`，候選不是正式綁定；空列要查重／產品決定，不能宣稱已缺詞。日本圖鑑詞義、例句、點詞與正式內容修正不包含在本批。
- 本批五場情境文字、素材清單、選項、簡中英文逐語對照、圖鑑、聲音與 App 交接均需獨立審查；上表三語只是題意草稿，題前、選項、答後另見 v5 草稿，完整 UI 翻譯與狀態流仍待製作。校準批的「背景音和最終混音不用再審聽」不擴及本批；制度場面尚須母語者審稿。本機無母語/實際審聽證據。
- 每題寫稿／審稿／返工實際工時：製作過程未逐題計時，均標「未記錄／未審／未返工」，不可回推或拿本批估量其他批。無 App 實測、正式上傳、資料庫修改、提交、推送或部署。行銷對外說法在正式上線之前不更改。
