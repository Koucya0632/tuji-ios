// What a staged 問句 shows, from the door to the paper.

import Testing
@testable import Tuji

@MainActor
struct StageMomentTests {
    private typealias Phase = ScenePracticeSession.QuestionPhase

    private func moment(
        _ phase: Phase,
        entered: Bool = true,
        kind: SceneQuestion.Kind = .listening,
        isWaiting: Bool = false,
        isSettled: Bool = false
    )
        -> StageMoment
    {
        StageMoment(entered: entered, phase: phase, kind: kind, isWaiting: isWaiting, isSettled: isSettled)
    }

    @Test
    func nothingIsAskedBeforeTheTravellerWalksIn() {
        #expect(self.moment(.presenting, entered: false, isWaiting: true) == .door)
    }

    @Test
    func theRepliesWaitForTheLineToEnd() {
        #expect(self.moment(.presenting, isWaiting: true) == .listening(again: false))
        #expect(self.moment(.presenting) == .acting)
    }

    @Test
    func aFirstMissOnlyPlaysTheLineAgain() {
        #expect(self.moment(.answeredWrong(tried: ["a"]), isWaiting: true) == .listening(again: true))
        #expect(self.moment(.answeredWrong(tried: ["a"])) == .acting)
    }

    @Test
    func aSecondMissGivesTheLineAwayAtOnce() {
        #expect(self.moment(.answeredWrong(tried: ["a", "b"]), isWaiting: true) == .told)
    }

    @Test
    func aMachineIsNeverExplainedHoweverOftenItIsMissed() {
        #expect(self.moment(.answeredWrong(tried: ["a", "b", "c"]), kind: .screen) == .acting)
    }

    @Test
    func whatFollowsIsShownBeforeThePaper() {
        #expect(self.moment(.revealed(firstTry: true)) == .happening)
        #expect(self.moment(.revealed(firstTry: false), isSettled: true) == .paper)
    }
}
