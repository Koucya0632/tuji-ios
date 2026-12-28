import XCTest

final class ScenePracticeUITests: XCTestCase {
    func exercise(_ review: Int, _ hans: Bool) {
        let app = XCUIApplication()
        if review > 0 { app.launchArguments.append("review") }
        if review == 2 { app.launchArguments.append("fastReview") }
        if hans { app.launchArguments.append("hans") }
        app.launch()
        let context = hans ? "你已登录虚构 app；可选 Clock in、Roster 或 Help。" : "你已登入虛構 app；可選 Clock in、Roster 或 Help。"
        XCTAssertTrue(app.staticTexts[context].waitForExistence(timeout: 15))
        XCTAssertEqual(app.staticTexts["audit-phrasing"].label, "au-first-shift.clock-in.p\(review + 1)")
        XCTAssertFalse(app.staticTexts["scene-context-demonstrated"].exists)
        XCTAssertFalse(app.staticTexts["Clock in"].exists)
        app.buttons["scene-before-question-start"].tap()
        if review == 0 {
            XCTAssertTrue(app.staticTexts["Clock in"].waitForExistence(timeout: 5))
            XCTAssertTrue(app.staticTexts["Roster"].exists)
            XCTAssertTrue(app.staticTexts["Help"].exists)
            XCTAssertFalse(app.buttons["Clock in"].exists)
        } else { XCTAssertFalse(app.staticTexts["Clock in"].exists) }
        XCTAssertFalse(app.staticTexts["scene-context-demonstrated"].exists)
        let wrong = app.buttons["scene-choice-b"]
        if !wrong.isHittable { app.swipeUp() }
        wrong.tap()
        XCTAssertFalse(app.staticTexts["scene-context-demonstrated"].exists)
        let correct = app.buttons["scene-choice-a"]
        if !correct.isHittable { app.swipeUp() }
        correct.tap()
        if review == 0 { XCTAssertTrue(app.staticTexts["scene-context-demonstrated"].waitForExistence(timeout: 5)) }
        else { XCTAssertFalse(app.staticTexts["scene-context-demonstrated"].exists) }
        let action = app.staticTexts["scene-response-action"]
        if !action.isHittable { app.swipeUp() }
        XCTAssertTrue(action.waitForExistence(timeout: 5))
        XCTAssertFalse(app.buttons["scene-response-play"].exists)
    }

    func testFirstTraditional() {
        exercise(0, false)
    }

    func testReviewSimplified() {
        exercise(1, true)
    }

    func testFastReviewTraditional() {
        exercise(2, false)
    }

    func testRosterContextAndProtectedWord() {
        let app = XCUIApplication()
        app.launch()
        XCTAssertTrue(app.buttons["scene-before-question-start"].waitForExistence(timeout: 15))
        app.buttons["scene-before-question-start"].tap()
        let first = app.buttons["scene-choice-a"]
        if !first.isHittable { app.swipeUp() }
        first.tap()
        let next = app.buttons["scene-next"]
        XCTAssertTrue(next.waitForExistence(timeout: 5))
        next.tap()
        XCTAssertTrue(app.staticTexts["你已登入虛構 app。"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.staticTexts["test-word-roster"].exists)
        app.buttons["scene-before-question-start"].tap()
        XCTAssertFalse(app.staticTexts["test-word-roster"].exists)
        let wrong = app.buttons["scene-choice-b"]
        if !wrong.isHittable { app.swipeUp() }
        wrong.tap()
        XCTAssertFalse(app.staticTexts["test-word-roster"].exists)
        let right = app.buttons["scene-choice-a"]
        if !right.isHittable { app.swipeUp() }
        right.tap()
        let word = app.staticTexts["test-word-roster"]
        if !word.isHittable { app.swipeUp() }
        XCTAssertTrue(word.waitForExistence(timeout: 5))
    }
}
