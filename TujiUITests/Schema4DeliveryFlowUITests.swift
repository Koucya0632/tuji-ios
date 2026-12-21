import XCTest

@MainActor
final class Schema4DeliveryFlowUITests: XCTestCase {
    func testAudioStopsWhenSceneBecomesMembersOnly() {
        let app = XCUIApplication()
        app.launchArguments = ["--scene-delivery-ui-test", "--scene-audio-access-ui-test"]
        app.launch()
        app.buttons["Open scene list"].tap()
        let scene = app.buttons.matching(NSPredicate(format: "label CONTAINS %@", "Schema 4 route test")).firstMatch
        XCTAssertTrue(scene.waitForExistence(timeout: 20))
        scene.tap()
        let start = app.buttons.matching(NSPredicate(format: "label CONTAINS %@", "Start")).firstMatch
        XCTAssertTrue(start.waitForExistence(timeout: 10))
        start.tap()
        XCTAssertTrue(app.staticTexts["Neutral context"].waitForExistence(timeout: 10))
        app.buttons["scene-before-question-start"].tap()
        XCTAssertTrue(app.staticTexts["Synthetic audio playing"].waitForExistence(timeout: 10))
        app.buttons["Change test access"].tap()
        XCTAssertTrue(app.staticTexts["Fixture revision 2 ready"].waitForExistence(timeout: 20))
        XCTAssertTrue(app.staticTexts["Synthetic audio stopped"].waitForExistence(timeout: 5))
    }

    func testPracticeClosesWhenSceneBecomesMembersOnly() {
        let app = XCUIApplication()
        app.launchArguments = ["--scene-delivery-ui-test", "--scene-access-change-ui-test"]
        app.launch()
        app.buttons["Open scene list"].tap()
        let scene = app.buttons.matching(NSPredicate(format: "label CONTAINS %@", "Schema 4 route test")).firstMatch
        XCTAssertTrue(scene.waitForExistence(timeout: 20))
        scene.tap()
        let start = app.buttons.matching(NSPredicate(format: "label CONTAINS %@", "Start")).firstMatch
        XCTAssertTrue(start.waitForExistence(timeout: 10))
        start.tap()
        let context = app.staticTexts["Neutral context"]
        XCTAssertTrue(context.waitForExistence(timeout: 10))
        app.buttons["Change test access"].tap()
        XCTAssertTrue(app.staticTexts["Fixture revision 2 ready"].waitForExistence(timeout: 20))
        XCTAssertFalse(context.waitForExistence(timeout: 3))
    }

    func testPracticeContinuesWhenSceneRemainsFree() {
        let app = XCUIApplication()
        app.launchArguments = ["--scene-delivery-ui-test", "--scene-free-change-ui-test"]
        app.launch()
        app.buttons["Open scene list"].tap()
        let scene = app.buttons.matching(NSPredicate(format: "label CONTAINS %@", "Schema 4 route test")).firstMatch
        XCTAssertTrue(scene.waitForExistence(timeout: 20))
        scene.tap()
        let start = app.buttons.matching(NSPredicate(format: "label CONTAINS %@", "Start")).firstMatch
        XCTAssertTrue(start.waitForExistence(timeout: 10))
        start.tap()
        let context = app.staticTexts["Neutral context"]
        XCTAssertTrue(context.waitForExistence(timeout: 10))
        app.buttons["Change test access"].tap()
        XCTAssertTrue(app.staticTexts["Fixture revision 2 ready"].waitForExistence(timeout: 20))
        XCTAssertTrue(context.exists)
    }

    func testDownloadedSceneOpensFromTodayTab() {
        let app = XCUIApplication()
        app.launchArguments = ["--scene-delivery-ui-test", "--scene-today-shell-ui-test"]
        app.launch()
        let card = app.descendants(matching: .any)["today-scene-card"]
        guard card.waitForExistence(timeout: 30) else {
            print("SCENE TODAY HIERARCHY: \(app.debugDescription)")
            XCTFail("Today scene card did not appear")
            return
        }
        let scene = app.buttons.matching(NSPredicate(format: "label CONTAINS %@", "Schema 4 route test")).firstMatch
        guard scene.waitForExistence(timeout: 10) else {
            print("SCENE TODAY HIERARCHY: \(app.debugDescription)")
            XCTFail("Today scene link did not appear")
            return
        }
        for _ in 0..<4 where !scene.isHittable {
            app.swipeUp()
        }
        XCTAssertTrue(scene.isHittable)
        scene.tap()
        XCTAssertFalse(app.staticTexts["SECRET GOAL"].exists)
        let start = app.buttons.matching(NSPredicate(format: "label CONTAINS %@", "Start")).firstMatch
        XCTAssertTrue(start.waitForExistence(timeout: 10))
        start.tap()
        XCTAssertTrue(app.staticTexts["Neutral context"].waitForExistence(timeout: 10))
        XCTAssertFalse(app.staticTexts["SECRET GOAL"].exists)
    }

    func testSceneRouteWaitsForDelayedCacheAndCanExit() {
        let app = XCUIApplication()
        app.launchArguments = ["--scene-delivery-ui-test", "--scene-delay-cache-ui-test"]
        app.launch()
        let list = app.buttons["Open scene list"]
        XCTAssertTrue(list.waitForExistence(timeout: 10))
        list.tap()
        let loading = app.descendants(matching: .any)["scene-cache-loading"]
        let scene = app.buttons.matching(NSPredicate(format: "label CONTAINS %@", "Schema 4 route test")).firstMatch
        XCTAssertTrue(loading.waitForExistence(timeout: 5))
        XCTAssertFalse(scene.exists)
        let exit = app.buttons["scene-cache-exit"]
        XCTAssertTrue(exit.exists)
        exit.tap()
        XCTAssertTrue(list.waitForExistence(timeout: 5))
        list.tap()
        XCTAssertTrue(loading.waitForExistence(timeout: 3))
        XCTAssertTrue(scene.waitForExistence(timeout: 40))
        XCTAssertFalse(loading.exists)
    }

    func testDownloadedSceneFromListToPractice() {
        let app = XCUIApplication()
        let protectedWord = app.descendants(matching: .any)
            .matching(NSPredicate(format: "label CONTAINS %@", "SYNTHETIC SECRET WORD")).firstMatch
        app.launchArguments = ["--scene-delivery-ui-test", "--scene-protected-word-ui-test"]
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
        XCTAssertFalse(protectedWord.exists)
        XCTAssertFalse(app.staticTexts["SECRET GOAL"].exists)
        let start = app.buttons.matching(NSPredicate(format: "label CONTAINS %@", "Start")).firstMatch
        XCTAssertTrue(start.waitForExistence(timeout: 10))
        start.tap()
        XCTAssertTrue(app.staticTexts["Neutral context"].waitForExistence(timeout: 10))
        XCTAssertFalse(protectedWord.exists)
        XCTAssertFalse(app.staticTexts["SECRET GOAL"].exists)
        app.buttons["scene-before-question-start"].tap()
        XCTAssertTrue(app.buttons["scene-choice-b"].waitForExistence(timeout: 5))
        app.buttons["scene-choice-b"].tap()
        XCTAssertFalse(app.staticTexts["Explanation"].exists)
        XCTAssertFalse(protectedWord.exists)
        app.buttons["scene-choice-a"].tap()
        XCTAssertTrue(app.staticTexts["Explanation"].waitForExistence(timeout: 5))
        app.swipeUp()
        XCTAssertTrue(protectedWord.waitForExistence(timeout: 5))
        XCTAssertFalse(app.staticTexts["SECRET GOAL"].exists)
        XCTAssertFalse(app.buttons["scene-response-play"].exists)
    }

    func testDownloadedProtectedWordRemainsHiddenAfterSkip() {
        let app = XCUIApplication()
        app.launchArguments = ["--scene-delivery-ui-test", "--scene-protected-word-ui-test"]
        app.launch()
        let protectedWord = app.descendants(matching: .any)
            .matching(NSPredicate(format: "label CONTAINS %@", "SYNTHETIC SECRET WORD")).firstMatch
        let list = app.buttons["Open scene list"]
        XCTAssertTrue(list.waitForExistence(timeout: 10))
        list.tap()
        let scene = app.buttons.matching(NSPredicate(format: "label CONTAINS %@", "Schema 4 route test")).firstMatch
        XCTAssertTrue(scene.waitForExistence(timeout: 20))
        scene.tap()
        XCTAssertFalse(protectedWord.exists)
        let start = app.buttons.matching(NSPredicate(format: "label CONTAINS %@", "Start")).firstMatch
        XCTAssertTrue(start.waitForExistence(timeout: 10))
        start.tap()
        XCTAssertTrue(app.buttons["scene-before-question-start"].waitForExistence(timeout: 10))
        app.buttons["scene-before-question-start"].tap()
        XCTAssertTrue(app.buttons["scene-skip"].waitForExistence(timeout: 5))
        app.buttons["scene-skip"].tap()
        XCTAssertTrue(app.buttons["scene-skip-continue"].waitForExistence(timeout: 5))
        XCTAssertFalse(protectedWord.exists)
    }
}
