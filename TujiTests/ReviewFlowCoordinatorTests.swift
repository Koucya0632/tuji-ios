// Pins the review answer paths: fast-correct auto-rating (with the
// mastery-capped suggestion), the wrong-answer restricted ratings + requeue,
// and the retest contract — reshuffled options, no second SRS write. The
// advance beats are real (300-800ms) Tasks, so the end-to-end test polls
// until each beat lands (fixed sleeps raced the beats on slow CI runners);
// everything else asserts synchronously. Writes go through an injected
// DurableAnswerWriting spy, so the coordinator's reaction to `.synced` (fold
// mastery) and `.parked` (bump unsyncedCount) is asserted directly.

import Foundation
import Testing
@testable import Tuji

/// A clock the test moves by hand.
///
/// The rating suggestion turns on how long an answer took, and the only way to
/// reach the slow branch used to be to reach into the coordinator and backdate
/// `startedAt` — one of two properties left mutable purely so a test could.
/// `ReviewFlowCoordinator(now:)` is the seam those pokes were standing in for;
/// a clock that never moves also makes "fast" the default rather than a wall
/// clock nobody controls.
@MainActor
private final class ManualClock {
    var now = Date(timeIntervalSince1970: 1_700_000_000)

    func advance(_ seconds: TimeInterval) {
        self.now += seconds
    }
}

@MainActor
struct ReviewFlowCoordinatorTests {
    private func makeQueue() throws -> [StudyQueueItem] {
        let json = """
        [
          {
            "card": { "id": 11, "cardType": "flashcard", "deckKey": "core" },
            "word": {
              "id": "w-fork", "word": "fork", "chinese": "叉子", "imageUrl": "",
              "pronunciation": "", "reading": null, "targetLanguage": "en", "category": "kitchen"
            },
            "choices": ["fork", "spoon", "ladle", "whisk"],
            "spellingChoices": null,
            "mastery": 10
          },
          {
            "card": { "id": 22, "cardType": "flashcard", "deckKey": "core" },
            "word": {
              "id": "w-cup", "word": "cup", "chinese": "杯子", "imageUrl": "",
              "pronunciation": "", "reading": null, "targetLanguage": "en", "category": "kitchen"
            },
            "choices": ["cup", "plate", "bowl", "jar"],
            "spellingChoices": null,
            "mastery": 80
          }
        ]
        """
        return try JSONDecoder.tuji.decode([StudyQueueItem].self, from: Data(json.utf8))
    }

    /// Yields the main actor in short beats until `condition` holds. Returns
    /// on the first poll that passes, so the happy path stays as fast as the
    /// beat — the ceiling only bounds a genuinely broken build. It must be
    /// extravagant: Swift Testing runs every @MainActor suite in parallel on
    /// one main actor, and on CI runners that starved a beat past 5s.
    private func waitUntil(
        timeout: Duration = .seconds(60),
        _ condition: () -> Bool
    ) async throws {
        let deadline = ContinuousClock.now + timeout
        while !condition(), ContinuousClock.now < deadline {
            try await Task.sleep(for: .milliseconds(50))
        }
    }

    /// The sheet no longer goes up in the same turn as the pick — the
    /// coordinator holds the answered options uncovered for `revealDelay`
    /// first. Every test that observes a reveal, or rates one, waits here.
    ///
    /// Requires the sheet rather than just polling for it: `waitUntil` returns
    /// quietly when it times out, so calling this on a path that auto-rates —
    /// which raises no sheet at all — would spend the whole 60s ceiling and
    /// still pass.
    private func awaitReveal(_ c: ReviewFlowCoordinator) async throws {
        try await self.waitUntil { c.revealMode != nil }
        try #require(c.revealMode != nil, "the reveal sheet never rose")
    }

    /// Drive a word to its in-session re-test the way the app does: miss it,
    /// rate 重來, and let the requeue land.
    ///
    /// Reaching into `retriedIds` used to stand in for this. It cannot any
    /// more, and that is the point: whether a presentation is a re-test is
    /// settled when the card becomes current, so a session that has the id in
    /// its set but has not rebuilt the question is a state the app never
    /// reaches.
    private func advanceToRetest(
        _ c: ReviewFlowCoordinator,
        rulingOut wrong: String,
        thenPicking answer: String
    ) async throws {
        c.pick(wrong)
        c.pick(answer)
        try await self.awaitReveal(c)
        c.rate(.again)
        try await self.waitUntil { c.question?.isRetest == true }
        try #require(c.question?.isRetest == true, "the word never came back as a re-test")
    }

    @Test
    func fastCorrectAutoRatesWithoutSheet() async throws {
        let queue = try self.makeQueue()
        let writer = SpyAnswerWriter()
        let c = ReviewFlowCoordinator(queue: queue, writer: writer, beat: { _ in })
        c.pick("fork")
        // No sheet, flash capsule instead, suggested applied (mastery 10 → 穩定).
        #expect(c.revealMode == nil)
        #expect(c.flash == .autoRated(.good))
        #expect(c.question?.rated == .good)
        #expect(c.passedCount == 1)
        await c.writes.drainPendingWrites(within: .seconds(2))
        #expect(writer.answers.map(\.rating) == ["穩定"])
        #expect(writer.answers.first?.responseMs != nil)
        // The .synced response's mastery delta folds into the session summary.
        #expect(c.writes.masteryByWord["w-fork"]?.after == 20)
    }

    @Test
    func parkedWriteBumpsUnsyncedCountAndSkipsMastery() async throws {
        let queue = try self.makeQueue()
        let writer = SpyAnswerWriter()
        writer.outcome = .parked
        let c = ReviewFlowCoordinator(queue: queue, writer: writer)
        // Fast correct → auto-rate fires exactly one write, which the writer
        // reports as parked (offline). The coordinator must count it, not merge
        // a (non-existent) mastery delta.
        c.pick("fork")
        #expect(c.question?.rated == .good)
        await c.writes.drainPendingWrites(within: .seconds(2))
        #expect(writer.answers.count == 1)
        #expect(c.writes.parkedCount == 1)
        #expect(c.writes.masteryByWord["w-fork"] == nil)
    }

    /// 評分模式不變, stated as a test: a miss is graded exactly as it was before
    /// the option could be ruled out. The only difference is that the item
    /// resolves on the pick that *lands*, and it lands as a miss because
    /// something was ruled out first.
    @Test
    func wrongAnswerRestrictsRatingsAndRequeues() async throws {
        let queue = try self.makeQueue()
        let c = ReviewFlowCoordinator(queue: queue, writer: SpyAnswerWriter(), beat: { _ in })
        c.pick("spoon")
        c.pick("fork")
        #expect(c.question?.wasCorrect == false)
        try await self.awaitReveal(c)
        #expect(c.revealMode == .rate)
        #expect(c.flash == nil) // never the auto-rate path
        #expect(c.question?.suggested == .again)
        #expect(c.question?.availableRatings == [.again, .hard])
        c.rate(.again)
        // Requeued to the tail exactly once; not counted as passed yet.
        #expect(c.queue.map(\.word.id) == ["w-fork", "w-cup", "w-fork"])
        #expect(c.retriedIds.contains("w-fork"))
        #expect(c.missedIds.contains("w-fork"))
        #expect(c.passedCount == 0)
    }

    /// 困難 on a miss says 按錯了，其實記得. It used to send the word to the
    /// tail anyway, so the two buttons did the same thing.
    @Test
    func aMissRatedHardDoesNotComeBack() async throws {
        let queue = try self.makeQueue()
        let c = ReviewFlowCoordinator(queue: queue, writer: SpyAnswerWriter(), beat: { _ in })
        c.pick("spoon")
        c.pick("fork")
        try await self.awaitReveal(c)
        c.rate(.hard)
        #expect(c.queue.map(\.word.id) == ["w-fork", "w-cup"])
        #expect(c.retriedIds.isEmpty)
        #expect(c.passedCount == 1, "nothing will ask it again, so the bar counts it")
        #expect(c.missedIds == ["w-fork"], "CompleteView still says 答錯過")
    }

    @Test
    func retestReshufflesOptionsAndNeverWritesAgain() async throws {
        let queue = try self.makeQueue()
        let writer = SpyAnswerWriter()
        // Instant beats: the advance delays are the coordinator's, not the
        // test's, and a starved CI actor used to stretch a 300ms one past the
        // poll ceiling and fail every assertion after it.
        // A clock that never advances: every answer here is "fast" by
        // construction, which is what this test wants to say about the second
        // item. `slowCorrectStillAsksForManualRating` is the mirror — it moves
        // the same clock to force the other branch.
        let clock = ManualClock()
        let c = ReviewFlowCoordinator(
            queue: queue,
            writer: writer,
            beat: { _ in },
            now: { clock.now }
        )

        // Item 1 (fork): wrong → find it → manual 重來 → requeued.
        c.pick("spoon")
        c.pick("fork")
        try await self.awaitReveal(c)
        c.rate(.again)
        try await self.waitUntil { c.current?.word.id == "w-cup" } // 300ms advance beat
        #expect(c.current?.word.id == "w-cup")

        // Item 2 (cup): fast correct → auto-rated (mastery 80 → 熟練).
        c.pick("cup")
        #expect(c.flash == .autoRated(.easy))
        try await self.waitUntil { c.current?.word.id == "w-fork" } // 700ms advance beat

        // Retest of fork: options reshuffle (variant bumped on first leave)…
        #expect(c.current?.word.id == "w-fork")
        #expect(c.question?.isRetest == true)
        #expect(c.question?.variant == 1)
        // …a correct answer flash-advances with NO rating step…
        c.pick("fork")
        #expect(c.flash == .retestPassed)
        #expect(c.revealMode == nil)
        #expect(c.passedCount == 2)

        // …and the session wrote exactly two answers: fork's 重來 and cup's
        // auto 熟練 — nothing for the retest. Same generous ceiling as
        // waitUntil: the drain returns as soon as both writes land.
        await c.writes.drainPendingWrites(within: .seconds(10))
        #expect(writer.answers.map(\.rating).sorted() == ["熟練", "重來"].sorted())
    }

    @Test
    func retestWrongShowsContinueOnlySheet() async throws {
        let queue = try Array(self.makeQueue().prefix(1))
        let c = ReviewFlowCoordinator(queue: queue, writer: SpyAnswerWriter(), beat: { _ in })
        try await self.advanceToRetest(c, rulingOut: "spoon", thenPicking: "fork")
        // The miss only rules the option out; the item resolves on the pick
        // that lands, and lands *as a miss*.
        c.pick("spoon")
        c.pick("fork")
        try await self.awaitReveal(c)
        #expect(c.revealMode == .continueOnly)
        #expect(c.passedCount == 1) // leaves the session either way
        #expect(c.question?.rated == nil) // no write path taken
    }

    @Test
    func slowCorrectStillAsksForManualRating() async throws {
        let queue = try self.makeQueue()
        let clock = ManualClock()
        let c = ReviewFlowCoordinator(
            queue: queue,
            writer: SpyAnswerWriter(),
            beat: { _ in },
            now: { clock.now }
        )
        // A slow answer: ten seconds between the card appearing and the pick.
        clock.advance(10)
        c.pick("fork")
        try await self.awaitReveal(c)
        #expect(c.revealMode == .rate)
        #expect(c.question?.suggested == .hard)
        #expect(c.question?.availableRatings == [.hard, .good, .easy])
    }

    // MARK: - 看圖選字：選錯只是排除一個選項

    @Test
    func wrongPickRulesTheOptionOutAndLeavesTheQuestionOpen() throws {
        let queue = try self.makeQueue()
        let c = ReviewFlowCoordinator(queue: queue, writer: SpyAnswerWriter())
        c.pick("spoon")
        #expect(c.question?.wrongPicks == ["spoon"])
        // Nothing about the item has been decided: no reveal, no rating, no
        // requeue, and the option list is still live.
        #expect(c.question?.phase == .answer)
        #expect(c.revealMode == nil)
        #expect(c.flash == nil)
        #expect(c.question?.picked == nil)
        #expect(c.question?.rated == nil)
        #expect(c.queue.map(\.word.id) == ["w-fork", "w-cup"])
        #expect(c.passedCount == 0)
    }

    @Test
    func rulingOutASecondOptionStillDoesNotGrade() throws {
        let queue = try self.makeQueue()
        let c = ReviewFlowCoordinator(queue: queue, writer: SpyAnswerWriter())
        c.pick("spoon")
        c.pick("ladle")
        // Re-tapping one already ruled out changes nothing (the row is
        // disabled, but the coordinator must not depend on that).
        c.pick("spoon")
        #expect(c.question?.wrongPicks == ["spoon", "ladle"])
        #expect(c.question?.phase == .answer)
        #expect(c.revealMode == nil)
    }

    /// The other half: someone who never missed sees nothing new.
    @Test
    func aCleanFirstPickStillAutoRates() throws {
        let queue = try self.makeQueue()
        let c = ReviewFlowCoordinator(queue: queue, writer: SpyAnswerWriter())
        c.pick("fork")
        #expect(c.question?.wrongPicks.isEmpty == true)
        #expect(c.question?.wasCorrect == true)
        #expect(c.revealMode == nil)
        #expect(c.flash == .autoRated(.good))
    }

    @Test
    func ruledOutOptionsResetOnAdvance() async throws {
        let queue = try self.makeQueue()
        let c = ReviewFlowCoordinator(queue: queue, writer: SpyAnswerWriter(), beat: { _ in })
        c.pick("spoon")
        c.pick("fork")
        try await self.awaitReveal(c)
        c.rate(.again)
        try await self.waitUntil { c.current?.word.id == "w-cup" }
        #expect(c.question?.wrongPicks.isEmpty == true)
    }

    /// 報錯 filed while the question is still open must carry what the user has
    /// already tried — `picked` is only set by the pick that lands.
    @Test
    func reportedSelectionCoversAnOpenQuestion() throws {
        let queue = try self.makeQueue()
        let c = ReviewFlowCoordinator(queue: queue, writer: SpyAnswerWriter())
        #expect(c.question?.reportedSelection == nil)
        c.pick("spoon")
        c.pick("ladle")
        #expect(c.question?.reportedSelection == "ladle / spoon")
        c.pick("fork")
        #expect(c.question?.reportedSelection == "fork")
    }

    // MARK: - 求救提示 (hint flip)

    /// The load-bearing one. Nothing in `pick()` mentions the hint: the auto-rate
    /// branch requires a suggestion other than 困難, and capping a hinted answer
    /// at 困難 is what switches it off. If someone later relaxes the cap, the
    /// sheet silently stops appearing — this test is the tripwire.
    @Test
    func hintedCorrectRaisesSheetInsteadOfAutoRating() async throws {
        let queue = try self.makeQueue()
        let c = ReviewFlowCoordinator(queue: queue, writer: SpyAnswerWriter(), beat: { _ in })
        c.toggleHint()
        #expect(c.question?.hintFaceUp == true)
        #expect(c.question?.hinted == true)
        // Answered immediately and correctly — without the hint this would have
        // auto-rated 穩定 and flash-advanced.
        c.pick("fork")
        try await self.awaitReveal(c)
        #expect(c.revealMode == .rate)
        #expect(c.flash == nil)
        #expect(c.question?.rated == nil)
        #expect(c.question?.suggested == .hard)
        #expect(c.question?.availableRatings == [.again, .hard])
    }

    /// The rating decides here too. A hint alone never brings the word back.
    @Test
    func hintedCorrectComesBackOnlyWhenRatedAgain() async throws {
        for rating in [SRSRating.again, .hard] {
            let c = try ReviewFlowCoordinator(
                queue: self.makeQueue(), writer: SpyAnswerWriter(), beat: { _ in }
            )
            c.toggleHint()
            c.pick("fork")
            try await self.awaitReveal(c)
            c.rate(rating)
            let comesBack = rating == .again
            #expect(c.queue.map(\.word.id) == ["w-fork", "w-cup"] + (comesBack ? ["w-fork"] : []))
            #expect(c.retriedIds == (comesBack ? ["w-fork"] : []))
            #expect(c.passedCount == (comesBack ? 0 : 1))
            #expect(c.missedIds.isEmpty, "they never picked a wrong option")
        }
    }

    @Test
    func hintedWrongMatchesThePlainWrongPath() async throws {
        let queue = try self.makeQueue()
        let c = ReviewFlowCoordinator(queue: queue, writer: SpyAnswerWriter(), beat: { _ in })
        c.toggleHint()
        c.pick("spoon")
        c.pick("fork")
        #expect(c.question?.suggested == .again)
        #expect(c.question?.availableRatings == [.again, .hard])
        try await self.awaitReveal(c)
        c.rate(.again)
        #expect(c.queue.map(\.word.id) == ["w-fork", "w-cup", "w-fork"])
        #expect(c.retriedIds.contains("w-fork"))
    }

    @Test
    func hintStaysSeenAfterFlippingBack() throws {
        let queue = try self.makeQueue()
        let c = ReviewFlowCoordinator(queue: queue, writer: SpyAnswerWriter())
        c.toggleHint()
        c.toggleHint()
        #expect(c.question?.hintFaceUp == false) // showing the picture again…
        #expect(c.question?.hinted == true) // …but the gloss cannot be un-seen
        #expect(c.question?.canNudge == false)
    }

    @Test
    func hintIsLockedOnceAnswered() throws {
        let queue = try self.makeQueue()
        let c = ReviewFlowCoordinator(queue: queue, writer: SpyAnswerWriter())
        // The reveal sheet rests at a detent that leaves the hero tappable, so
        // an answered item must refuse the flip rather than rewrite its rating.
        c.pick("fork")
        c.toggleHint()
        #expect(c.question?.hintFaceUp == false)
        #expect(c.question?.hinted == false)
        #expect(c.question?.canNudge == false)
    }

    @Test
    func hintResetsOnAdvance() async throws {
        let queue = try self.makeQueue()
        let c = ReviewFlowCoordinator(queue: queue, writer: SpyAnswerWriter(), beat: { _ in })
        c.toggleHint()
        c.pick("fork")
        try await self.awaitReveal(c)
        c.rate(.hard)
        try await self.waitUntil { c.current?.word.id == "w-cup" } // 300ms beat
        #expect(c.question?.hinted == false)
        #expect(c.question?.hintFaceUp == false)
        #expect(c.question?.canNudge == true)
    }

    @Test
    func hintedFlagReachesThePayload() async throws {
        let queue = try self.makeQueue()
        let writer = SpyAnswerWriter()
        let c = ReviewFlowCoordinator(queue: queue, writer: writer, beat: { _ in })
        c.toggleHint()
        c.pick("fork")
        try await self.awaitReveal(c)
        c.rate(.hard)
        await c.writes.drainPendingWrites(within: .seconds(10))
        #expect(writer.answers.map(\.hinted) == [true])
        #expect(writer.answers.map(\.rating) == ["困難"])
    }

    @Test
    func plainAnswerReportsNotHinted() async throws {
        let queue = try self.makeQueue()
        let writer = SpyAnswerWriter()
        let c = ReviewFlowCoordinator(queue: queue, writer: writer)
        c.pick("fork")
        await c.writes.drainPendingWrites(within: .seconds(10))
        #expect(writer.answers.map(\.hinted) == [false])
    }

    @Test
    func retestFlipIsFree() async throws {
        let queue = try Array(self.makeQueue().prefix(1))
        let writer = SpyAnswerWriter()
        let c = ReviewFlowCoordinator(queue: queue, writer: writer, beat: { _ in })
        try await self.advanceToRetest(c, rulingOut: "spoon", thenPicking: "fork")
        await c.writes.drainPendingWrites(within: .seconds(2))
        // The first attempt's 重來 is the only write this word ever earns.
        #expect(writer.answers.map(\.rating) == ["重來"])

        // A retest never writes SRS, so there is nothing for the hint to cost.
        #expect(c.question?.canNudge == false)
        c.toggleHint()
        c.pick("fork")
        #expect(c.flash == .retestPassed)
        #expect(c.revealMode == nil)
        #expect(c.question?.rated == nil)
        await c.writes.drainPendingWrites(within: .seconds(2))
        #expect(writer.answers.map(\.rating) == ["重來"]) // and the retest added none
    }

    // MARK: - 再來一輪 (another round)

    @Test
    func fetchAnotherRoundReturnsTheProviderQueue() async throws {
        let queue = try self.makeQueue()
        let provider = FakeQueueProvider()
        provider.result = .success(queue)
        let c = ReviewFlowCoordinator(queue: [], writer: SpyAnswerWriter(), queueProvider: provider)

        let next = await c.fetchAnotherRound()

        #expect(next.map(\.word.id) == queue.map(\.word.id))
        #expect(provider.fetched == [.review])
    }

    @Test
    func fetchAnotherRoundReturnsEmptyOnFailure() async {
        let provider = FakeQueueProvider()
        provider.result = .failure(RoundError.boom)
        let c = ReviewFlowCoordinator(queue: [], writer: SpyAnswerWriter(), queueProvider: provider)

        let next = await c.fetchAnotherRound()

        #expect(next.isEmpty)
    }

    // MARK: - 揭示表晚一拍才升起

    /// The sheet used to go up in the same frame the answer resolved, so the
    /// ink block and the frame that say what just happened were covered before
    /// they could be read. The item still resolves immediately — only the ask
    /// for a rating waits.
    @Test
    func theSheetWaitsABeatAfterTheAnswerResolves() async throws {
        let queue = try self.makeQueue()
        let clock = ManualClock()
        let c = ReviewFlowCoordinator(
            queue: queue,
            writer: SpyAnswerWriter(),
            beat: { _ in },
            now: { clock.now }
        )
        clock.advance(10) // slow correct ⇒ sheet path
        c.pick("fork")

        // Resolved and locked, but not yet asking for anything.
        #expect(c.question?.phase == .review)
        #expect(c.question?.wasCorrect == true)
        #expect(c.revealMode == nil)
        // And un-rateable while it holds: `rate` guards on the sheet being up,
        // so the pause cannot be raced by a tap that lands under it.
        c.rate(.hard)
        #expect(c.question?.rated == nil)

        try await self.awaitReveal(c)
        #expect(c.revealMode == .rate)
    }

    /// The reason the pause goes through `AnswerBeat` and not a bare `Task`:
    /// 先離開 during it must not raise a sheet over the screen the user left for.
    @Test
    func leavingDuringTheRevealBeatDoesNotRaiseTheSheet() async throws {
        let queue = try self.makeQueue()
        let clock = ManualClock()
        let audio = UnitTestSpeechPlaying()
        let c = ReviewFlowCoordinator(
            queue: queue,
            writer: SpyAnswerWriter(),
            audio: audio,
            beat: { _ in
                // Long enough that the cancellation lands first.
                try? await Task.sleep(for: .milliseconds(200))
            },
            now: { clock.now }
        )
        clock.advance(10)
        c.pick("fork")
        c.leave()
        #expect(audio.stops == 1)
        try? await Task.sleep(for: .milliseconds(300))

        #expect(c.revealMode == nil)
    }

    // MARK: - 先離開 during the advance beat

    /// 學新字 has carried `leave()` (then `cancelPendingBeats`) for a while, and the comment on
    /// `NewFlowCoordinator.recognizeAnswer` records that the guarantee had been
    /// declared complete once while one of its three stages still leaked. 複習
    /// was a fourth copy of that stage in the other flow, and it had no array to
    /// cancel at all: `scheduleAdvance` spawned an untracked `Task`, so leaving
    /// mid-answer still ran `advance()` on a coordinator whose screen was gone —
    /// draining writes and flipping `finished` behind a dismissed view.
    @Test
    func leavingDuringTheAdvanceBeatDoesNotFinishTheSession() async throws {
        let queue = try Array(self.makeQueue().prefix(1))
        let audio = UnitTestSpeechPlaying()
        let c = ReviewFlowCoordinator(queue: queue, writer: SpyAnswerWriter(), audio: audio, beat: { _ in
            // Long enough that the cancellation lands first.
            try? await Task.sleep(for: .milliseconds(200))
        })

        c.pick("fork") // fast + correct ⇒ auto-rate ⇒ scheduleAdvance
        c.leave()
        #expect(audio.stops == 1)
        try? await Task.sleep(for: .milliseconds(300))

        #expect(!c.finished)
    }

    /// The control: without the cancel, the same beat must still land. A guard
    /// that swallows every advance would pass the test above.
    @Test
    func theAdvanceBeatFinishesTheSessionWhenItIsNotCancelled() async throws {
        let queue = try Array(self.makeQueue().prefix(1))
        let c = ReviewFlowCoordinator(queue: queue, writer: SpyAnswerWriter(), beat: { _ in })

        c.pick("fork")
        // `advance()` drains writes before flipping `finished`, so poll rather
        // than sleep a fixed span — CI runs these suites in parallel on one actor.
        for _ in 0..<120 where !c.finished {
            try? await Task.sleep(for: .milliseconds(50))
        }

        #expect(c.finished)
    }

    /// Cancelling mid-queue must not advance to the next item either — the
    /// single-item case above only proves the `finished` branch.
    @Test
    func leavingDuringTheAdvanceBeatDoesNotMoveToTheNextItem() async throws {
        let queue = try self.makeQueue() // two items
        let audio = UnitTestSpeechPlaying()
        let c = ReviewFlowCoordinator(queue: queue, writer: SpyAnswerWriter(), audio: audio, beat: { _ in
            try? await Task.sleep(for: .milliseconds(200))
        })
        let before = c.current?.word.id

        c.pick("fork")
        c.leave()
        #expect(audio.stops == 1)
        try? await Task.sleep(for: .milliseconds(300))

        #expect(c.current?.word.id == before)
    }
}

private enum RoundError: Error { case boom }

@MainActor
private final class FakeQueueProvider: StudyQueueProviding {
    var result: Result<[StudyQueueItem], Error> = .success([])
    /// A queue already warm in the cache. nil = the caller must fetch.
    var warm: [StudyQueueItem]?
    private(set) var fetched: [StudyMode] = []
    private(set) var taken: [StudyMode] = []

    func fetch(mode: StudyMode) async throws -> [StudyQueueItem] {
        self.fetched.append(mode)
        return try self.result.get()
    }

    func take(mode: StudyMode) -> [StudyQueueItem]? {
        self.taken.append(mode)
        defer { self.warm = nil }
        return self.warm
    }
}

/// Records submitted answers and returns a configurable outcome. Defaults to a
/// `.synced` response with a canned mastery delta; set `outcome = .parked` to
/// exercise the offline path.
@MainActor
private final class SpyAnswerWriter: DurableAnswerWriting {
    private(set) var answers: [StudyAnswerPayload] = []
    var outcome: StudyWriteOutcome = .synced(
        StudyAnswerResponse(
            ok: true,
            milestone: nil,
            mastery: MasteryDelta(before: 10, after: 20, delta: 10)
        )
    )

    func submitAnswer(_ payload: StudyAnswerPayload) async -> StudyWriteOutcome {
        self.answers.append(payload)
        return self.outcome
    }
}
