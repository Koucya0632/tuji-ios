// Which 問句 a trip through a 場面 meets.

import Foundation
import Testing
@testable import Tuji

/// Trips through a staged scene: a pass meets only its trip's 問句, and a
/// trip not taken does not hold the scene open.
@MainActor
struct SceneRouteTests {
    private static let scene: PracticeScene = {
        let route = { (id: String, optional: Bool, questions: [String]) in
            let list = questions.map { "\"\($0)\"" }.joined(separator: ",")
            let text = "{\"zh-Hant\":\"t\",\"zh-Hans\":\"t\",\"en\":\"t\"}"
            return "{\"id\":\"\(id)\",\"title\":\(text),\"intent\":\(text),\"enter\":\(text),"
                + "\"questions\":[\(list)],\"optional\":\(optional)}"
        }
        let routes = [route("plain", false, ["s.q1", "s.q0"]), route("beer", true, ["s.q2", "s.q0"])]
        let json = SceneFixture.sceneJSON("s", clips: ["s.q0.p1.mp3", "s.q1.p1.mp3", "s.q2.p1.mp3"])
        return SceneFixture.scene(json.replacingOccurrences(
            of: "\"routes\":[]",
            with: "\"routes\":[\(routes.joined(separator: ","))]"
        ))
    }()

    private let today = LocalDay(year: 2026, month: 11, day: 9)

    private func id(_ raw: String) -> SceneQuestionID {
        SceneQuestionID(rawValue: raw)
    }

    @Test
    func aPassMeetsOnlyItsTripInTheTripsOrder() {
        let stage = Self.scene.stage
        let plain = ScenePractice.plan(
            Self.scene,
            book: SceneProgressBook(),
            today: self.today,
            route: stage?.route("plain")
        )
        #expect(plain.map(\.questionIndex) == [1, 0])
        let beer = ScenePractice.plan(
            Self.scene,
            book: SceneProgressBook(),
            today: self.today,
            route: stage?.route("beer")
        )
        #expect(beer.map(\.questionIndex) == [2, 0])
    }

    @Test
    func finishingTheDefaultTripFinishesTheSceneAndTheOtherTripStaysUnpractised() {
        var book = SceneProgressBook()
        book.questions[self.id("s.q0")] = QuestionProgress(stage: .reviewed)
        book.questions[self.id("s.q1")] = QuestionProgress(stage: .reviewed)
        #expect(ScenePractice.status(Self.scene, book: book, today: self.today) == .complete)
        #expect(book.progress(self.id("s.q2")).stage == .new)
    }

    @Test
    func aQuestionFromTheOtherTripCountsOnceItHasBeenPractised() {
        var book = SceneProgressBook()
        book.questions[self.id("s.q0")] = QuestionProgress(stage: .reviewed)
        book.questions[self.id("s.q1")] = QuestionProgress(stage: .reviewed)
        book.questions[self.id("s.q2")] = QuestionProgress(stage: .awaitingReview(due: self.today))
        #expect(ScenePractice.status(Self.scene, book: book, today: self.today) == .reviewDue(count: 1))
        #expect(ScenePractice.suggestedRoute(Self.scene, book: book, today: self.today)?.id == "beer")
    }

    @Test
    func withNothingDueTheSuggestedTripIsTheDefault() {
        #expect(ScenePractice.suggestedRoute(Self.scene, book: SceneProgressBook(), today: self.today)?.id == "plain")
    }
}
