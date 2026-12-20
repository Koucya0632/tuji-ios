import XCTest

final class ScenePracticeUITests: XCTestCase {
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
}
