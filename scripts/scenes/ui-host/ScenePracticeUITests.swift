import XCTest

final class ScenePracticeUITests: XCTestCase {
    func testCacheGateWaitsBeforeStartingPlayback() {
        let app = XCUIApplication()
        app.launchArguments.append("cacheGate")
        app.launch()
        XCTAssertTrue(app.buttons["scene-cache-exit"].waitForExistence(timeout: 10))
        XCTAssertFalse(app.buttons["scene-choice-a"].exists)
        XCTAssertTrue(app.staticTexts["fake-playback-requests"].label.contains("0"))
        app.buttons["finish-cache-fixture"].tap()
        XCTAssertTrue(app.buttons["scene-choice-a"].waitForExistence(timeout: 10))
        XCTAssertFalse(app.staticTexts["fake-playback-requests"].label.contains("0"))
    }

    func testCacheGateCanReturnBeforeLoadingCompletes() {
        let app = XCUIApplication()
        app.launchArguments.append("cacheGate")
        app.launch()
        XCTAssertTrue(app.buttons["scene-cache-exit"].waitForExistence(timeout: 10))
        app.buttons["scene-cache-exit"].tap()
        XCTAssertTrue(app.staticTexts["host-parent"].waitForExistence(timeout: 10))
        XCTAssertTrue(app.staticTexts["fake-playback-requests"].label.contains("0"))
    }

    func testLockedDirectPracticeReturnsWithoutPlayback() {
        let app = XCUIApplication()
        app.launchArguments.append("lockedPractice")
        app.launch()
        XCTAssertTrue(app.staticTexts["host-parent"].waitForExistence(timeout: 10))
        XCTAssertFalse(app.buttons["scene-choice-a"].exists)
        XCTAssertTrue(app.staticTexts["fake-playback-requests"].label.contains("0"))
    }

    func testMissingDirectPracticeShowsErrorAndReturn() {
        let app = XCUIApplication()
        app.launchArguments.append("missingPractice")
        app.launch()
        XCTAssertTrue(app.staticTexts["scene-unavailable"].waitForExistence(timeout: 10))
        XCTAssertFalse(app.buttons["scene-choice-a"].exists)
        app.buttons["scene-unavailable-exit"].tap()
        XCTAssertTrue(app.staticTexts["host-parent"].waitForExistence(timeout: 10))
        XCTAssertTrue(app.staticTexts["fake-playback-requests"].label.contains("0"))
    }

    func testCashierCustomerFirstPracticeAndResponse() {
        let app = XCUIApplication()
        app.launchArguments.append("cashierCustomer")
        app.launch()
        XCTAssertTrue(app.staticTexts["speaker"].waitForExistence(timeout: 10))
        let wrong = app.buttons["scene-choice-b"]
        XCTAssertTrue(wrong.waitForExistence(timeout: 5))
        if !wrong.isHittable { app.swipeUp() }
        wrong.tap()
        XCTAssertFalse(app.staticTexts["二膳ですね。"].exists)
        let correct = app.buttons["scene-choice-a"]
        if !correct.isHittable { app.swipeUp() }
        correct.tap()
        XCTAssertTrue(app.staticTexts["二膳ですね。"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.buttons["scene-response-play"].exists)
    }

    func testSpokenScreenReplayUsesNeutralAccessibleLabel() {
        let app = XCUIApplication()
        app.launchArguments = ["cashierCustomer", "customerScreen"]
        app.launch()
        let replay = app.buttons["scene-screen-replay"]
        XCTAssertTrue(replay.waitForExistence(timeout: 10))
        XCTAssertEqual(replay.label, "重播")
    }

    func testStationTransferWordAppearsOnlyAfterCorrectAnswer() {
        let app = XCUIApplication()
        app.launchArguments.append("stationTransfer")
        app.launch()
        let word = app.staticTexts["test-word-test-transfer-word"]
        let wrong = app.buttons["scene-choice-b"]
        XCTAssertTrue(wrong.waitForExistence(timeout: 10))
        XCTAssertFalse(word.exists)
        if !wrong.isHittable { app.swipeUp() }
        wrong.tap()
        XCTAssertFalse(word.exists)
        let correct = app.buttons["scene-choice-a"]
        if !correct.isHittable { app.swipeUp() }
        correct.tap()
        if !word.isHittable { app.swipeUp() }
        XCTAssertTrue(word.waitForExistence(timeout: 5))
    }

    func testStationTransferSkipNeverRevealsWord() {
        let app = XCUIApplication()
        app.launchArguments.append("stationTransfer")
        app.launch()
        let word = app.staticTexts["test-word-test-transfer-word"]
        let skip = app.buttons["scene-skip"]
        XCTAssertTrue(skip.waitForExistence(timeout: 10))
        XCTAssertFalse(word.exists)
        if !skip.isHittable { app.swipeUp() }
        skip.tap()
        XCTAssertTrue(app.buttons["scene-skip-continue"].waitForExistence(timeout: 5))
        XCTAssertFalse(word.exists)
    }

    func testCityBusDoorWordAppearsOnlyAfterCorrectAnswer() {
        let app = XCUIApplication()
        app.launchArguments.append("citybusDoor")
        app.launch()
        let word = app.staticTexts["test-word-door"]
        XCTAssertTrue(app.staticTexts["這趟巴士採上車時付費；你在站牌邊，詢問要從哪個門上車。"].waitForExistence(timeout: 10))
        XCTAssertFalse(word.exists)
        XCTAssertTrue(app.staticTexts["fake-playback-requests"].label.contains("0"))
        app.buttons["scene-before-question-start"].tap()
        XCTAssertTrue(app.buttons["scene-choice-b"].waitForExistence(timeout: 5))
        XCTAssertFalse(word.exists)
        let wrong = app.buttons["scene-choice-b"]
        if !wrong.isHittable { app.swipeUp() }
        wrong.tap()
        XCTAssertFalse(word.exists)
        let correct = app.buttons["scene-choice-a"]
        if !correct.isHittable { app.swipeUp() }
        correct.tap()
        if !word.isHittable { app.swipeUp() }
        XCTAssertTrue(word.waitForExistence(timeout: 5))
    }

    func testCityBusDoorSkipNeverRevealsWord() {
        let app = XCUIApplication()
        app.launchArguments.append("citybusDoor")
        app.launch()
        let word = app.staticTexts["test-word-door"]
        XCTAssertTrue(app.buttons["scene-before-question-start"].waitForExistence(timeout: 10))
        XCTAssertFalse(word.exists)
        app.buttons["scene-before-question-start"].tap()
        let skip = app.buttons["scene-skip"]
        XCTAssertTrue(skip.waitForExistence(timeout: 5))
        if !skip.isHittable { app.swipeUp() }
        skip.tap()
        XCTAssertTrue(app.buttons["scene-skip-continue"].waitForExistence(timeout: 5))
        XCTAssertFalse(word.exists)
    }

    func testWardResidenceWordAppearsOnlyAfterCorrectAnswer() {
        let app = XCUIApplication()
        app.launchArguments.append("wardResidence")
        app.launch()
        let word = app.staticTexts["test-word-residence-card"]
        XCTAssertTrue(app.staticTexts["你在區役所窗口，桌上有文件。"].waitForExistence(timeout: 10))
        XCTAssertFalse(word.exists)
        XCTAssertTrue(app.staticTexts["fake-playback-requests"].label.contains("0"))
        app.buttons["scene-before-question-start"].tap()
        XCTAssertTrue(app.buttons["scene-choice-b"].waitForExistence(timeout: 5))
        XCTAssertFalse(word.exists)
        let wrong = app.buttons["scene-choice-b"]
        if !wrong.isHittable { app.swipeUp() }
        wrong.tap()
        XCTAssertFalse(word.exists)
        let correct = app.buttons["scene-choice-a"]
        if !correct.isHittable { app.swipeUp() }
        correct.tap()
        if !word.isHittable { app.swipeUp() }
        XCTAssertTrue(word.waitForExistence(timeout: 5))
    }

    func testWardResidenceSkipNeverRevealsWord() {
        let app = XCUIApplication()
        app.launchArguments.append("wardResidence")
        app.launch()
        let word = app.staticTexts["test-word-residence-card"]
        XCTAssertTrue(app.buttons["scene-before-question-start"].waitForExistence(timeout: 10))
        XCTAssertFalse(word.exists)
        app.buttons["scene-before-question-start"].tap()
        let skip = app.buttons["scene-skip"]
        XCTAssertTrue(skip.waitForExistence(timeout: 5))
        if !skip.isHittable { app.swipeUp() }
        skip.tap()
        XCTAssertTrue(app.buttons["scene-skip-continue"].waitForExistence(timeout: 5))
        XCTAssertFalse(word.exists)
    }

    func testICBalanceFirstPracticeTraditionalChinese() {
        self.runICBalance(variant: 1, language: nil, before: "加值程序完成，請閱讀畫面並選出卡片餘額。", action: "1,500 円")
    }

    func testICBalanceFirstReviewSimplifiedChinese() {
        self.runICBalance(variant: 2, language: "hans", before: "充值完成，请阅读屏幕并选择卡片余额。", action: "1,500 日元")
    }

    func testICBalanceSecondReviewEnglish() {
        self.runICBalance(
            variant: 3,
            language: "english",
            before: "The top-up is complete. Read the screen and choose the card balance.",
            action: "¥1,500"
        )
    }

    private func runICBalance(variant: Int, language: String?, before: String, action: String) {
        let app = XCUIApplication()
        app.launchArguments.append("icBalance")
        if variant > 1 { app.launchArguments.append("review") }
        if variant == 3 { app.launchArguments.append("icThirdReview") }
        if let language { app.launchArguments.append(language) }
        app.launch()
        XCTAssertTrue(app.staticTexts[before].waitForExistence(timeout: 10))
        XCTAssertFalse(app.staticTexts["scene-screen-heading"].exists)
        XCTAssertFalse(app.staticTexts["scene-response-answer"].exists)
        app.buttons["scene-before-question-start"].tap()
        XCTAssertTrue(app.staticTexts["scene-screen-heading"].waitForExistence(timeout: 5))
        XCTAssertEqual(app.staticTexts["scene-screen-heading"].label, "チャージ完了")
        let a = app.buttons["scene-choice-a"], b = app.buttons["scene-choice-b"], c = app.buttons["scene-choice-c"]
        XCTAssertTrue(a.exists && b.exists && c.exists)
        if variant == 1 { XCTAssertTrue(b.frame.minY < c.frame.minY && c.frame.minY < a.frame.minY) }
        if variant == 2 { XCTAssertTrue(a.frame.minY < c.frame.minY && c.frame.minY < b.frame.minY) }
        if variant == 3 { XCTAssertTrue(b.frame.minY < a.frame.minY && a.frame.minY < c.frame.minY) }
        if !b.isHittable { app.swipeUp() }
        b.tap()
        XCTAssertFalse(app.staticTexts["scene-response-answer"].exists)
        if !a.isHittable { app.swipeUp() }
        a.tap()
        let response = app.staticTexts["scene-response-answer"]
        if !response.isHittable { app.swipeUp() }
        XCTAssertTrue(response.waitForExistence(timeout: 5))
        XCTAssertEqual(response.label, action)
        XCTAssertEqual(app.staticTexts["scene-response-label"].label, "正確答案")
        XCTAssertFalse(app.buttons["scene-response-play"].exists)
        XCTAssertTrue(app.staticTexts["fake-playback-requests"].label.contains("0"))
    }

    func testProtectedDetailAndRecapViewsHideSecretInJapanese() {
        let app = XCUIApplication()
        app.launchArguments.append("protectedViews")
        app.launch()
        XCTAssertTrue(app.staticTexts["問題の内容は練習中に表示されます"].waitForExistence(timeout: 10))
        XCTAssertTrue(app.staticTexts["保護された問題"].exists)
        XCTAssertFalse(app.staticTexts["SECRET_DETAIL"].exists)
        XCTAssertFalse(app.staticTexts["SECRET_GOAL"].exists)
        XCTAssertTrue(app.staticTexts["LEGACY_DETAIL"].exists)
        XCTAssertTrue(app.staticTexts["LEGACY_GOAL"].exists)
    }

    func testContextOnlyProtectsPreviewAndRecapWithoutWordReveal() {
        let app = XCUIApplication()
        app.launchArguments = ["protectedViews", "contextOnly"]
        app.launch()
        XCTAssertTrue(app.staticTexts["問題の内容は練習中に表示されます"].waitForExistence(timeout: 10))
        XCTAssertTrue(app.staticTexts["保護された問題"].exists)
        XCTAssertFalse(app.staticTexts["SECRET_DETAIL"].exists)
        XCTAssertFalse(app.staticTexts["SECRET_GOAL"].exists)
        XCTAssertTrue(app.staticTexts["LEGACY_DETAIL"].exists)
        XCTAssertTrue(app.staticTexts["LEGACY_GOAL"].exists)
        XCTAssertTrue(app.staticTexts["protected-no-line"].exists)
        XCTAssertTrue(app.staticTexts["protected-no-meaning"].exists)
        XCTAssertTrue(app.staticTexts["legacy-line"].exists)
    }

    func testProtectedWordsOnlyAfterCorrectAndResetOnNext() {
        let app = XCUIApplication()
        app.launchArguments.append("protectedWords")
        app.launch()
        let first = app.staticTexts["test-word-SECRET_WORD_0"]
        let second = app.staticTexts["test-word-SECRET_WORD_1"]
        XCTAssertTrue(app.buttons["scene-choice-b"].waitForExistence(timeout: 10))
        XCTAssertFalse(first.exists)
        app.buttons["scene-choice-b"].tap()
        XCTAssertFalse(first.exists)
        app.buttons["scene-choice-a"].tap()
        if !first.isHittable { app.swipeUp() }
        XCTAssertTrue(first.waitForExistence(timeout: 5))
        app.buttons["scene-next"].tap()
        XCTAssertFalse(first.exists)
        XCTAssertFalse(second.exists)
    }

    func testCorruptProgressShowsErrorAndCanRetryAfterRepair() {
        let app = XCUIApplication()
        app.launchArguments.append("readFailure")
        app.launch()
        XCTAssertTrue(app.staticTexts["scene-progress-read-error"].waitForExistence(timeout: 10))
        XCTAssertFalse(app.buttons["scene-choice-a"].exists)
        XCTAssertTrue(app.staticTexts["fake-response-calls"].label.contains("0"))
        XCTAssertTrue(app.staticTexts["fake-playback-requests"].label.contains("0"))
        app.buttons["repeat-fixture-account"].tap()
        app.buttons["repair-fixture"].tap()
        app.buttons["scene-progress-read-retry"].tap()
        XCTAssertTrue(app.buttons["scene-choice-a"].waitForExistence(timeout: 10))
        XCTAssertFalse(app.staticTexts["scene-progress-read-error"].exists)
    }

    func testOldRetryCannotReopenAfterAccountABA() {
        let app = XCUIApplication()
        app.launchArguments.append("readFailure")
        app.launch()
        XCTAssertTrue(app.buttons["scene-progress-read-retry"].waitForExistence(timeout: 10))
        app.buttons["switch-fixture-account"].tap()
        app.buttons["repair-fixture"].tap()
        app.buttons["scene-progress-read-retry"].tap()
        XCTAssertFalse(app.buttons["scene-choice-a"].exists)
        XCTAssertTrue(app.staticTexts["scene-progress-read-error"].exists)
        XCTAssertTrue(app.staticTexts["fake-response-calls"].label.contains("0"))
        XCTAssertTrue(app.staticTexts["fake-playback-requests"].label.contains("0"))
        let exit = app.buttons["scene-progress-read-exit"]
        XCTAssertTrue(exit.isHittable)
        exit.tap()
        XCTAssertTrue(app.staticTexts["host-parent"].waitForExistence(timeout: 5))
    }

    func testUnrecoverableReadFailureCanExit() {
        let app = XCUIApplication()
        app.launchArguments.append("readFailure")
        app.launch()
        let exit = app.buttons["scene-progress-read-exit"]
        XCTAssertTrue(exit.waitForExistence(timeout: 10))
        XCTAssertTrue(exit.isHittable)
        XCTAssertFalse(exit.label.isEmpty)
        exit.tap()
        XCTAssertTrue(app.staticTexts["host-parent"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["fake-playback-requests"].label.contains("0"))
    }

    func testFirstTraditional() {
        runFlow(review: false, hans: false)
    }

    func testFirstSimplified() {
        runFlow(review: false, hans: true)
    }

    func testReviewTraditional() {
        runFlow(review: true, hans: false)
    }

    func testReviewSimplified() {
        runFlow(review: true, hans: true)
    }

    func testContextOnlyFirstWrongThenCorrect() {
        let app = XCUIApplication()
        app.launchArguments.append("contextOnly")
        app.launch()
        XCTAssertTrue(app.staticTexts["已登入虛構 app"].waitForExistence(timeout: 10))
        XCTAssertFalse(app.staticTexts["Clock in"].exists)
        app.buttons["scene-before-question-start"].tap()
        XCTAssertEqual(app.staticTexts["scene-question-context"].label, "已登入虛構 app")
        XCTAssertTrue(app.staticTexts["Clock in"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["Roster"].exists)
        XCTAssertTrue(app.staticTexts["Help"].exists)
        XCTAssertFalse(app.buttons["Clock in"].exists)
        XCTAssertFalse(app.staticTexts["scene-context-demonstrated"].exists)
        app.buttons["scene-choice-b"].tap()
        XCTAssertEqual(app.staticTexts["scene-question-context"].label, "已登入虛構 app")
        XCTAssertFalse(app.staticTexts["scene-context-demonstrated"].exists)
        app.buttons["scene-choice-a"].tap()
        XCTAssertTrue(app.staticTexts["scene-context-demonstrated"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["scene-context-demonstrated"].isHittable)
        app.buttons["scene-next"].tap()
        XCTAssertFalse(app.staticTexts["scene-question-context"].exists)
        XCTAssertFalse(app.staticTexts["scene-context-demonstrated"].exists)
        XCTAssertFalse(app.staticTexts["Clock in"].exists)
    }

    func testContextOnlyNoticeLanguages() {
        for (argument, notice) in [
            ("hans", "示意画面，无法操作"),
            ("english", "Illustration only; not interactive"),
            ("japanese", "操作できない画面の例です")
        ] {
            let app = XCUIApplication()
            app.launchArguments = ["contextOnly", argument]
            app.launch()
            XCTAssertTrue(app.buttons["scene-before-question-start"].waitForExistence(timeout: 10))
            app.buttons["scene-before-question-start"].tap()
            XCTAssertTrue(app.staticTexts[notice].waitForExistence(timeout: 5))
            XCTAssertFalse(app.buttons["Clock in"].exists)
            app.terminate()
        }
    }

    func testContextOnlyReviewWithoutScreen() {
        let app = XCUIApplication()
        app.launchArguments += ["contextOnly", "review"]
        app.launch()
        XCTAssertTrue(app.staticTexts["已登入虛構 app"].waitForExistence(timeout: 10))
        app.buttons["scene-before-question-start"].tap()
        XCTAssertTrue(app.buttons["scene-choice-a"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.staticTexts["Clock in"].exists)
        XCTAssertFalse(app.staticTexts["scene-context-demonstrated"].exists)
    }

    func testStagedContextCanBeRevisitedAfterStartingQuestion() {
        let app = XCUIApplication()
        app.launchArguments.append("stagedContext")
        app.launch()
        let enter = app.buttons["進入測試"]
        XCTAssertTrue(enter.waitForExistence(timeout: 10))
        enter.tap()
        XCTAssertTrue(app.staticTexts["舞台題目前提"].waitForExistence(timeout: 5))
        app.buttons["scene-before-question-start"].tap()
        let context = app.staticTexts["scene-question-context"]
        if !context.isHittable { app.scrollViews.firstMatch.swipeDown() }
        XCTAssertTrue(context.waitForExistence(timeout: 5))
        XCTAssertTrue(context.isHittable)
        XCTAssertEqual(context.label, "舞台題目前提")
        let reply = app.buttons["示範"]
        if !reply.isHittable { app.swipeUp() }
        reply.tap()
        let next = app.buttons["下一句"]
        if !next.isHittable { app.swipeUp() }
        XCTAssertTrue(next.waitForExistence(timeout: 5))
        next.tap()
        XCTAssertTrue(app.staticTexts["第二題前提"].waitForExistence(timeout: 5))
        XCTAssertFalse(context.exists)
        app.buttons["scene-before-question-start"].tap()
        if !context.isHittable { app.scrollViews.firstMatch.swipeDown() }
        XCTAssertTrue(context.waitForExistence(timeout: 5))
        XCTAssertTrue(context.isHittable)
        XCTAssertEqual(context.label, "第二題前提")
    }

    func testReadOnlyFirstChoiceOrder() {
        runReadOnly(review: false, fast: false)
    }

    func testReadOnlyReviewChoiceOrder() {
        runReadOnly(review: true, fast: false)
    }

    func testReadOnlyFastChoiceOrder() {
        runReadOnly(review: true, fast: true)
    }

    private func runReadOnly(review: Bool, fast: Bool) {
        let app = XCUIApplication()
        app.launchArguments.append("readOnly")
        if review { app.launchArguments.append("review") }
        if fast { app.launchArguments.append("fastReview") }
        app.launch()
        XCTAssertTrue(app.staticTexts["題前背景"].waitForExistence(timeout: 10))
        XCTAssertFalse(app.staticTexts["scene-screen-heading"].exists)
        XCTAssertFalse(app.staticTexts["SECRET_GOAL"].exists)
        app.buttons["scene-before-question-start"].tap()
        XCTAssertTrue(app.staticTexts["scene-screen-heading"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.staticTexts["SECRET_GOAL"].exists)
        let a = app.buttons["scene-choice-a"], b = app.buttons["scene-choice-b"], c = app.buttons["scene-choice-c"]
        XCTAssertTrue(a.exists && b.exists && c.exists)
        if fast { XCTAssertTrue(c.frame.minY < b.frame.minY && b.frame.minY < a.frame.minY) }
        else if review { XCTAssertTrue(b.frame.minY < a.frame.minY && a.frame.minY < c.frame.minY) }
        else { XCTAssertTrue(a.frame.minY < c.frame.minY && c.frame.minY < b.frame.minY) }
        c.tap()
        XCTAssertFalse(app.staticTexts["scene-response-action"].exists)
        a.tap()
        XCTAssertTrue(app.staticTexts["scene-response-action"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.staticTexts["SECRET_GOAL"].exists)
        XCTAssertFalse(app.buttons["scene-response-play"].exists)
    }

    func testSaveConflictIsVisibleAndRetryDoesNotHideIt() {
        let app = XCUIApplication()
        app.launchArguments = ["syntheticSkipSafety", "syntheticSaveConflict"]
        app.launch()
        XCTAssertTrue(app.staticTexts["scene-progress-save-warning"].waitForExistence(timeout: 10))
        let retry = app.buttons["scene-progress-save-retry"]
        if !retry.isHittable { app.scrollViews["scene-progress-save-scroll"].swipeUp() }
        XCTAssertTrue(retry.waitForExistence(timeout: 5))
        retry.tap()
        XCTAssertTrue(app.staticTexts["scene-progress-save-conflict"].exists)
        XCTAssertTrue(app.staticTexts["scene-progress-save-warning"].exists)
    }

    func testSkipShowsSafetyAndUnsavedWarningWhenWritingFails() {
        let app = XCUIApplication()
        app.launchArguments = ["syntheticSkipSafety", "syntheticSaveFailure"]
        app.launch()
        XCTAssertTrue(app.staticTexts["scene-progress-save-warning"].waitForExistence(timeout: 10))
        let skip = app.buttons["scene-skip"]
        if !skip.isHittable { app.swipeUp() }
        XCTAssertTrue(skip.waitForExistence(timeout: 5))
        skip.tap()
        XCTAssertTrue(app.staticTexts["安全測試提示"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts["scene-progress-save-warning"].exists)
        XCTAssertFalse(app.buttons["scene-choice-a"].exists)
        XCTAssertFalse(app.buttons["scene-response-play"].exists)
        app.buttons["repair-save-fixture"].tap()
        let retry = app.buttons["scene-progress-save-retry"]
        if !retry.isHittable { app.scrollViews["scene-progress-save-scroll"].swipeUp() }
        XCTAssertTrue(retry.waitForExistence(timeout: 5))
        retry.tap()
        XCTAssertFalse(app.staticTexts["scene-progress-save-warning"].exists)
        XCTAssertTrue(app.staticTexts["安全測試提示"].exists)
    }

    func testLongSkipSafetyAndContinueAreReachableWithLargeText() {
        let app = XCUIApplication()
        app.launchArguments = ["syntheticSkipSafety", "longSkipSafety", "largeSkipText"]
        app.launch()
        let skip = app.buttons["scene-skip"]
        XCTAssertTrue(skip.waitForExistence(timeout: 10))
        for _ in 0..<4 where !skip.isHittable {
            app.swipeUp()
        }
        XCTAssertTrue(skip.isHittable)
        skip.tap()
        XCTAssertTrue(app.staticTexts["scene-skip-safety"].waitForExistence(timeout: 5))
        let next = app.buttons["scene-skip-continue"]
        for _ in 0..<8 where !next.isHittable {
            app.swipeUp()
        }
        XCTAssertTrue(next.isHittable)
        next.tap()
        XCTAssertFalse(app.staticTexts["scene-skip-safety"].exists)
    }

    func testSkipShowsSafetyAndNeverRevealsAnswer() {
        let app = XCUIApplication()
        app.launchArguments.append("syntheticSkipSafety")
        app.launch()
        let skip = app.buttons["scene-skip"]
        XCTAssertTrue(skip.waitForExistence(timeout: 10))
        skip.tap()
        XCTAssertTrue(app.staticTexts["安全測試提示"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.buttons["scene-choice-a"].exists)
        XCTAssertFalse(app.staticTexts["scene-response-action"].exists)
        XCTAssertFalse(app.buttons["scene-response-play"].exists)
        let next = app.buttons["scene-skip-continue"]
        XCTAssertTrue(next.exists)
        next.tap()
        XCTAssertFalse(app.staticTexts["安全測試提示"].exists)
        XCTAssertTrue(app.buttons["scene-choice-a"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.staticTexts["scene-response-action"].exists)
    }

    private func runFlow(review: Bool, hans: Bool) {
        let app = XCUIApplication()
        if review { app.launchArguments.append("review") }
        if hans { app.launchArguments.append("hans") }
        app.launch()
        let actionsHant = ["與另外兩人組隊", "看第 4 張", "上傳至 student portal", "", "透過 portal 申請延期", ""]
        let actionsHans = ["与另外两人组队", "看第 4 张", "上传至 student portal", "", "通过 portal 申请延期", ""]
        let actions = hans ? actionsHans : actionsHant
        var responseCount = 0
        for index in 0..<6 {
            let action = app.staticTexts["scene-response-action"]
            let play = app.buttons["scene-response-play"]
            let label = app.staticTexts["scene-response-label"]
            XCTAssertTrue(app.buttons["scene-choice-b"].waitForExistence(timeout: 10))
            XCTAssertFalse(action.exists)
            XCTAssertFalse(play.exists)
            XCTAssertFalse(label.exists)
            app.buttons["scene-choice-b"].tap()
            XCTAssertFalse(action.exists)
            XCTAssertFalse(play.exists)
            XCTAssertFalse(label.exists)
            app.buttons["scene-choice-a"].tap()
            XCTAssertTrue(label.waitForExistence(timeout: 5))
            XCTAssertEqual(label.label, actions[index].isEmpty ? "你可以回" : "你可以做")
            if actions[index].isEmpty {
                XCTAssertFalse(action.exists)
                if !play.isHittable { app.swipeUp() }
                XCTAssertTrue(play.waitForExistence(timeout: 5))
                play.tap()
                responseCount += 1
                XCTAssertTrue(app.staticTexts["fake-response-calls"].label.contains("\(responseCount)"))
            } else {
                if !action.isHittable { app.swipeUp() }
                XCTAssertTrue(action.waitForExistence(timeout: 5))
                XCTAssertEqual(action.label, actions[index])
                XCTAssertFalse(play.exists)
            }
            let next = app.buttons["scene-next"]
            XCTAssertTrue(next.waitForExistence(timeout: 5))
            next.tap()
            XCTAssertFalse(action.exists)
            XCTAssertFalse(label.exists)
        }
    }
    private func runAustralianPortal(_ suffix: String, hans: Bool, skip: Bool) {
        let app = XCUIApplication()
        app.launchArguments.append("auPortal\(suffix)")
        if hans { app.launchArguments.append("hans") }
        app.launch()
        let word = app.staticTexts["test-word-student-portal"]
        let context: String
        if suffix == "03" {
            context = hans ? "作业已准备好，等待 tutor 说明提交方式。" : "作業已備妥，等待 tutor 說明交件方式。"
        } else {
            context = hans ? "你想申请延期，等待 tutor 说明怎么申请。" : "你想申請延期，等待 tutor 說明怎麼申請。"
        }
        XCTAssertTrue(app.staticTexts[context].waitForExistence(timeout: 10))
        XCTAssertFalse(word.exists)
        XCTAssertTrue(app.staticTexts["fake-playback-requests"].label.contains("0"))
        app.buttons["scene-before-question-start"].tap()
        XCTAssertTrue(app.buttons["scene-choice-b"].waitForExistence(timeout: 5))
        XCTAssertTrue(app.staticTexts[context].exists)
        XCTAssertFalse(word.exists)
        if skip {
            let button = app.buttons["scene-skip"]
            if !button.isHittable { app.swipeUp() }
            button.tap()
            XCTAssertTrue(app.buttons["scene-skip-continue"].waitForExistence(timeout: 5))
            XCTAssertFalse(word.exists)
        } else {
            let wrong = app.buttons["scene-choice-b"]
            if !wrong.isHittable { app.swipeUp() }
            wrong.tap()
            XCTAssertFalse(word.exists)
            let correct = app.buttons["scene-choice-a"]
            if !correct.isHittable { app.swipeUp() }
            correct.tap()
            if !word.isHittable { app.swipeUp() }
            XCTAssertTrue(word.waitForExistence(timeout: 5))
        }
    }

    func testAustralianPortal03TraditionalCorrect() { self.runAustralianPortal("03", hans: false, skip: false) }
    func testAustralianPortal03TraditionalSkip() { self.runAustralianPortal("03", hans: false, skip: true) }
    func testAustralianPortal03SimplifiedCorrect() { self.runAustralianPortal("03", hans: true, skip: false) }
    func testAustralianPortal03SimplifiedSkip() { self.runAustralianPortal("03", hans: true, skip: true) }
    func testAustralianPortal05TraditionalCorrect() { self.runAustralianPortal("05", hans: false, skip: false) }
    func testAustralianPortal05TraditionalSkip() { self.runAustralianPortal("05", hans: false, skip: true) }
    func testAustralianPortal05SimplifiedCorrect() { self.runAustralianPortal("05", hans: true, skip: false) }
    func testAustralianPortal05SimplifiedSkip() { self.runAustralianPortal("05", hans: true, skip: true) }
}
