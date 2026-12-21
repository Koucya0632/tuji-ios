# IC 加值 topup-05：唯讀文字畫面隔離候選

**含答案、未審、不可發布。** `scene-candidate.json` SHA `5285bd722a24e69fbe67b5d11f100b59b43c1c4123b829c1aa26e91a6cb0e4c8`；來源工作稿 `9220c7f54bf357d2a5fa6f90fe1a66942ef87620db6fe2ddc86451d9c9ad6ea5`、側車 `d1f983e8f3ff5818c8dc8b8f9d6be6ca997cf7be5ee54636e06e8b9720d9a511`。側車固定題級「可採用」、三個 SVG SHA 與 A/B/C → 原選項 ID 對照；既有題級採用不擴為本次畫面轉換、額外確認或新問法 ID 採用。

`python3 build.py` 固定雙來源 SHA、題級狀態與三個 SVG bytes；從 SVG 的可見機台區讀取文字，按原 y 順序建立三個 schema 4 `read-only` 畫面，並按原外層選項 A/B/C 的映射建立 `choiceOrder`。p1/p2/p3 分別提議 first/review/review、`speaker=screen`、normal、無音；三個 `draft-screen-p1/2/3` 是待核的穩定 ID 提案，不代表已上線或進度相容。三個選項 ID/譯文、正答、聲音和其餘題不變；只讀題畫面、額外確認步驟與原圖並非像素相同，需要人工／母語和真機逐版視覺比對。`beforeQuestion` 複製既有中性 goal：雙端唯讀題不顯示舊 goal，因此候選需先確認才能保留「選餘額」情境；此額外互動尚未取得採用，需驗證讀屏、返回與盲測。

固定 iOS `aa374ec` 分支 validator `f1a9eab227959eea323fdc691dbbb457b3836357b2d281e63b12c88e5c5face2`；`--allow-schema4` 加完整音檔，主稿 [before.log](before.log) exit 1、38 行，候選 [after.log](after.log) exit 1、34 行。topup-05 的三問法數量及快速音訊問題因三個不同的無聲唯讀畫面獲限定放行，但 `response.text` 空、`wordIds` 缺失仍未解決；其他題問題亦保留。此純資料 validator 沒有驗圖或 App。

其他題：01／02 的機台圖內三個日文按鈕有不同二維布局，並獨立於外層繁中答案與各版本 `choiceOrder`；現行 `read-only` 要求 buttons 空，互動 buttons 又會把機台按鈕直接綁答案，不能宣稱保留已審畫面與外層選擇模式。03 有紙幣口、卡口、鈔票及狀態示意；單純 heading/detail 會丟掉空間語義，不能在沒有圖片呈現支援與審核下視為忠實轉換。04 仍有獨立中性視覺決議待處理；05 的孤立文字候選不意味整個場面可用，也未替代 04。 schema 4 目錄載入仍關閉。

既有 A/B/C 映射是受審頁外層選項的順序，不是圖中按鈕的座標。產品版的 05 使用文字重新排版，標示並保留所有四條日文及其原相對上下次序，不代表 SVG 原版位置、尺寸、色彩或對外產品已通過。權利、詞條、播放、正式 ID 與首練／複習等仍待審。未播放、製作或更改音訊，未更改主稿或側車。
