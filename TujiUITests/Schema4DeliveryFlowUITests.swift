import XCTest

@MainActor
final class Schema4DeliveryFlowUITests: XCTestCase {
    func testDownloadedSceneFromListToPractice() {
        let app = XCUIApplication()
        app.launchArguments = ["--scene-delivery-ui-test"]
        app.launch()
        let list = app.buttons["Open scene list"]
        XCTAssertTrue(list.waitForExistence(timeout: 10))
        list.tap()
        let scene = app.buttons.matching(NSPredicate(format: "label CONTAINS %@", "Schema 4 route test")).firstMatch
        guard scene.waitForExistence(timeout: 20) else {
            print("SCENE DELIVERY HIERARCHY: \(app.debugDescription)")
            XCTFail("Downloaded scene did not appear")
            return
        }
        scene.tap()
        XCTAssertFalse(app.staticTexts["SECRET GOAL"].exists)
        let start = app.buttons.matching(NSPredicate(format: "label CONTAINS %@", "Start")).firstMatch
        XCTAssertTrue(start.waitForExistence(timeout: 10))
        start.tap()
        XCTAssertTrue(app.staticTexts["Neutral context"].waitForExistence(timeout: 10))
        XCTAssertFalse(app.staticTexts["SECRET GOAL"].exists)
        app.buttons["scene-before-question-start"].tap()
        XCTAssertTrue(app.buttons["scene-choice-b"].waitForExistence(timeout: 5))
        app.buttons["scene-choice-b"].tap()
        XCTAssertFalse(app.staticTexts["Explanation"].exists)
        app.buttons["scene-choice-a"].tap()
        XCTAssertTrue(app.staticTexts["Explanation"].waitForExistence(timeout: 5))
        XCTAssertFalse(app.staticTexts["SECRET GOAL"].exists)
        XCTAssertFalse(app.buttons["scene-response-play"].exists)
    }
}
