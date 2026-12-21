# 日本面試口頭確認題：四段乾聲準備

此包只準備製作，未呼叫服務或產生音訊。使用者已通過母語審查；本包不將此延伸為四段尚未產生的聲音已聽審。四段聲音、p3 混音、法律／專業適用、UI、素材權利及正式 ID／進度相容均待核，舊示卡題與舊音保留，不轉移免重聽。

[固定清單](jobs.json) SHA `84718b5d5af0d852f05b9a15b08c7a5a7644e375f60c2449467ca8a3f833e33d` 綁定[隔離題稿](../part-time-job-interview-authoring-work/residence-oral-scene-isolated-2026-12-20/scene-candidate.json) SHA `c16b33a67ec10557fdab7abaa1205809b220155c9311adcf5953cfe2290e358a`，含三句與回應的逐字、語系、聲線候選和請求值。三個新問法草稿 ID 對 36 場主稿現有 630 個問法 ID 沒有碰撞；此檢查未涵蓋歷史版本、伺服器、其他副本或用戶進度，並非正式 ID。回應以新題的 `.response` 作輸出名稱，不引用原題音訊；原隔離題稿未改。

建議 `ja-JP`：p1 Aoede／1.0、p2 Kore／1.0、p3 Kore／1.25、回應 Orus／1.0。同場原有問句 Aoede、回應 Orus，Kore 曾用於[診所隔離聲線候選](../clinic-reception-authoring-work/review-voice-candidates-2026-12-17/manifest.json)（SHA `39dd552f0467fdb0a1ceca40c7a1ba10037ee82c413105be051803db713a4e47`）。這些僅是聲線候選，不表示使用者指定或採用新音。1.25 僅請求值，不等於實際語速或舊有後製；p3 是乾聲，仍須音床混合。

[製作工具](generate.mjs) SHA `6a6cade24a0faa47a13529ff880b88952037b5d47b4fd61d8f63c7c580bb2c85` 僅明確使用 `--run` 才讀取 `GOOGLE_TTS_API_KEY` 環境變數，不讀憑證檔。程式先核清單及場面 SHA、文字和缺音狀態，專用結果目錄必須不存在；最多四次請求，禁止重新導向，任何錯誤即停、不覆寫、不自動重試。逐次 journal 留請求值、來源與文字 SHA、成功檔案 bytes SHA 或失敗狀態，不記密鑰、API 回應正文或例外詳細內容。中斷或日誌本身寫入失敗時可能只剩「attempting」，須人工查明，不可假定請求未發生。費用未知。

離線 `node scenes/drafts/jp-interview-oral-tts-prep-2026-12-20/test-offline.mjs` 使用注入的假服務和非音訊 bytes，測試精確四次、失敗停止、輸出存在不重跑、禁止導向與 3xx、來源 SHA 不符及日誌遮蔽；全部通過，測試檔 SHA `76de6fd487541ac957ed1e0367633c726275a6c79ee3ccc55335813794c6bac0`。此測試不驗音訊格式、服務可用、品質或權利。
