import Foundation
import Testing
@testable import Tuji

@MainActor
struct SceneWalkModelContinuationTests {
    private let fake = SceneWalkFake()
    private let speech = SpeechLog()
    private let ids = WalkRequestIds()
    private static let konbini = SceneID(rawValue: "konbini-checkout")

    private func makeModel(
        open: SceneWalkOpen = .scene(SceneWalkModelContinuationTests.konbini, entry: .done),
        pollInterval: Duration = .milliseconds(1)
    )
        -> SceneWalkModel
    {
        SceneWalkModel(
            open: open,
            scene: SceneFixture.scene(SceneFixture.sceneJSON(Self.konbini.rawValue)),
            repository: self.fake,
            language: FakeLanguageContext(uiLang: "zh-Hant", learningDirection: .zhJa),
            speech: self.speech,
            makeRequestId: self.ids.next,
            pollInterval: pollInterval
        )
    }

    private func readyModel() async -> SceneWalkModel {
        let model = self.makeModel()
        await model.load()
        return model
    }

    /// Lets the model's own waits run until `done` holds, or gives up.
    private func until(_ done: () -> Bool) async {
        for _ in 0..<2000 where !done() {
            try? await Task.sleep(for: .milliseconds(1))
        }
    }

    private static let waiting = SceneWalkFake.state(
        messages: [SceneWalkFake.ai("a1", "温めますか？")],
        pending: TopicChatPending(requestId: "earlier", kind: "reply", text: "はい")
    )

    private static let landed = SceneWalkFake.state(messages: [
        SceneWalkFake.ai("a1", "温めますか？"),
        SceneWalkFake.user("u1", "はい", support: []),
        SceneWalkFake.ai("a2", "お箸はおつけしますか？")
    ])

    /// Lines are read out on their own task; give it room to reach the speaker.
    private func settleSpeech(until count: Int) async {
        for _ in 0..<200 where self.speech.plays.count < count {
            await Task.yield()
        }
        for _ in 0..<20 {
            await Task.yield()
        }
    }

    @Test
    func loadFromAnEntryResumesInsteadOfStartingFresh() async {
        let model = self.makeModel(open: .scene(Self.konbini, entry: .done))
        await model.load()
        #expect(self.fake.starts.count == 1)
        #expect(self.fake.starts.first?.fresh == false)
        #expect(self.fake.starts.first?.entry == .done)
        #expect(self.fake.starts.first?.sceneId == Self.konbini)
        #expect(model.phase == .ready)
        #expect(model.latestTurn?.id == "a1")
    }

    @Test
    func walkAgainStartsFresh() async {
        let model = await self.readyModel()
        await model.end()
        #expect(model.isEnded)
        #expect(model.canWalkAgain)
        await model.walkAgain()
        #expect(self.fake.starts.map(\.fresh) == [false, true])
        #expect(self.fake.starts.last?.entry == .again)
        #expect(self.fake.starts.last?.sceneId == Self.konbini)
        #expect(model.state?.walk.id == "walk-2")
        #expect(!model.isEnded)
    }

    @Test
    func walkAgainIsNotOfferedWithoutPointsForAnAnswer() async {
        let model = await self.readyModel()
        // Out of points mid-walk, then ended to read the recap.
        self.fake.balance = 4
        await model.end()
        #expect(model.isEnded)
        #expect(!model.canWalkAgain)
        await model.walkAgain()
        #expect(self.fake.starts.map(\.fresh) == [false])
        #expect(model.state?.walk.id == "walk-1")
    }

    @Test
    func walkAgainWhoseAnswerWasLostIsAskedAgainUnderItsId() async {
        let model = await self.readyModel()
        await model.end()
        self.fake.startErrors = [URLError(.networkConnectionLost)]
        await model.walkAgain()
        #expect(model.actionFailure == .offline)
        #expect(model.isEnded)
        await model.walkAgain()
        let fresh = self.fake.starts.filter(\.fresh)
        #expect(fresh.count == 2)
        #expect(fresh.map(\.requestId) == ["request-3", "request-3"])
        #expect(model.state?.walk.id == "walk-2")
        #expect(!model.isEnded)
        // A later 再走一遍 is a new one.
        await model.end()
        await model.walkAgain()
        #expect(self.fake.starts.last?.requestId != "request-3")
    }

    @Test
    func leavingDuringWalkAgainLeavesMoiraQuiet() async {
        let model = await self.readyModel()
        await self.settleSpeech(until: 1)
        await model.end()
        self.fake.startDelay = .milliseconds(30)
        let again = Task { await model.walkAgain() }
        await self.until { model.work == .starting }
        // ✕ on the recap: the screen goes while the new walk is still coming.
        model.leave()
        await again.value
        await self.settleSpeech(until: 2)
        #expect(self.speech.plays.map(\.text) == ["温めますか？"])
        #expect(model.work == nil)
        // Back on the screen, the walk that came is said.
        model.appear()
        await self.settleSpeech(until: 2)
        #expect(self.speech.plays.map(\.text) == ["温めますか？", "いらっしゃいませ"])
    }

    @Test
    func anAnswerThatMissedTheLineGoesBackToTheField() async {
        let model = await self.readyModel()
        self.fake.replyErrors = [APIError.conflict(reason: "message_outdated", message: nil)]
        model.draft = "はい、お願いします"
        await model.send()
        #expect(model.outgoing == nil)
        #expect(model.draft == "はい、お願いします")
        // A tapped 回應 belongs to its line: it does not land in the field.
        model.draft = ""
        self.fake.replyErrors = [APIError.conflict(reason: "request_stale", message: nil)]
        guard let option = model.latestTurn?.turn.options.first else {
            Issue.record("the opening has no options")
            return
        }
        await model.choose(option)
        #expect(model.outgoing == nil)
        #expect(model.draft.isEmpty)
    }

    @Test
    func aResentAnswerNeverGoesBackToTheField() async {
        let model = await self.readyModel()
        // A resend may have landed between the server's two reads: its text in
        // the field would be sent, and charged, a second time.
        self.fake.replyErrors = [URLError(.networkConnectionLost)]
        model.draft = "はい"
        await model.send()
        #expect(model.outgoing?.status == .failed(.offline))
        self.fake.replyErrors = [APIError.conflict(reason: "message_outdated", message: nil)]
        await model.retry()
        #expect(model.outgoing == nil)
        #expect(model.draft.isEmpty)
    }

    @Test
    func anAdoptedReplyIsAResendSoItNeverGoesBackToTheField() async {
        self.fake.state = Self.waiting
        let model = self.makeModel(open: .scene(Self.konbini, entry: .detail), pollInterval: .milliseconds(5))
        let loading = Task { await model.load() }
        await self.until { model.outgoing != nil }
        await model.stop()
        await loading.value
        self.fake.replyErrors = [APIError.conflict(reason: "message_outdated", message: nil)]
        await model.retry()
        #expect(model.outgoing == nil)
        #expect(model.draft.isEmpty)
    }

    /// Opened onto `text` being written, stopped, and sent again: what the resend carried.
    private func adoptedThenResent(_ text: String) async -> [WalkSupport]? {
        self.fake.state = SceneWalkFake.state(
            messages: [SceneWalkFake.ai("a1", "温めますか？")],
            pending: TopicChatPending(requestId: "earlier", kind: "reply", text: text)
        )
        let model = self.makeModel(open: .scene(Self.konbini, entry: .detail), pollInterval: .milliseconds(5))
        let loading = Task { await model.load() }
        await self.until { model.outgoing != nil }
        await model.stop()
        await loading.value
        await model.retry()
        return self.fake.replies.first?.support
    }

    @Test
    func anAdoptedAskAgainGoesAgainWithAgain() async {
        #expect(await self.adoptedThenResent(SceneWalkModel.againText) == [.again])
    }

    @Test
    func anAdoptedOptionGoesAgainWithOption() async {
        #expect(await self.adoptedThenResent("はい、お願いします。") == [.option])
    }

    @Test
    func anAdoptedTypedAnswerCarriesNoSupport() async {
        #expect(await self.adoptedThenResent("はい") == [])
    }

    @Test
    func theAnswerFailureSentencesDoNotClaimNothingWasCharged() {
        // Compared through the catalogue, so the test reads the same in the
        // simulator's language: CI runs in English.
        #expect(SceneWalkView.answerSentence(for: .unavailable) == tujiLocalized("Moira 這次沒有回好，再試一次。不會重複扣點。"))
        #expect(SceneWalkView.answerSentence(for: .offline) == tujiLocalized("連不上網路。你的回答還在，可以再送一次。"))
        #expect(SceneWalkView.answerSentence(for: .assistLimit) == tujiLocalized("這句的兩次用完了，回答之後又有兩次。"))
    }

    @Test
    func anAssistLimitIsItsOwnFailure() async {
        let model = await self.readyModel()
        #expect(SceneWalkModel.failure(for: APIError.conflict(reason: "assist_limit", message: nil)) == .assistLimit)
        #expect(SceneWalkModel.failure(for: APIError.conflict(reason: "other", message: nil)) == .unavailable)
        _ = model
    }

    @Test
    func aResentAnswerCarriesWhatTheLineUsedSince() async {
        let model = await self.readyModel()
        self.fake.replyErrors = [URLError(.networkConnectionLost)]
        guard let option = model.latestTurn?.turn.options.first else {
            Issue.record("the opening has no options")
            return
        }
        model.playSlow()
        await model.choose(option)
        #expect(model.outgoing?.status == .failed(.offline))
        model.toggleSubtitles()
        await model.retry()
        #expect(self.fake.replies.map(\.requestId) == ["request-2", "request-2"])
        #expect(self.fake.replies.map(\.support) == [[.slow, .option], [.subtitles, .slow, .option]])
    }

    @Test
    func supportCarriesWhatThisLineUsed() async {
        let model = await self.readyModel()
        model.toggleSubtitles()
        model.playSlow()
        guard let option = model.latestTurn?.turn.options.first else {
            Issue.record("the opening has no options")
            return
        }
        await model.choose(option)
        let sent = self.fake.replies.first
        #expect(sent?.text == "はい、お願いします。")
        #expect(sent?.replyTo == "a1")
        #expect(sent?.support == [.subtitles, .slow, .option])
        await self.settleSpeech(until: 2)
        #expect(self.speech.plays.contains(.init(text: "温めますか？", voice: .japanese, rate: 0.6)))
    }

    @Test
    func aNewLineClearsSupportAndHidesSubtitles() async {
        let model = await self.readyModel()
        model.toggleSubtitles()
        model.showExample()
        model.playSlow()
        #expect(model.used == [.subtitles, .example, .slow])
        #expect(model.subtitlesShown)
        #expect(model.exampleShown)
        model.draft = "はい"
        await model.send()
        #expect(model.outgoing == nil)
        #expect(model.latestTurn?.id == "a2")
        #expect(model.used.isEmpty)
        #expect(!model.subtitlesShown)
        #expect(!model.exampleShown)
        // The next answer carries nothing from the line before.
        model.draft = "お願いします"
        await model.send()
        #expect(self.fake.replies.map(\.support) == [[.subtitles, .slow, .example], []])
    }

    @Test
    func replayIsNotASupport() async {
        let model = await self.readyModel()
        model.replay()
        model.draft = "はい"
        await model.send()
        #expect(self.fake.replies.count == 1)
        #expect(self.fake.replies.first?.support.isEmpty == true)
        #expect(model.used.isEmpty)
    }

    @Test
    func askAgainSendsTheJapaneseLineAndAgain() async {
        let model = await self.readyModel()
        model.toggleSubtitles()
        await model.askAgain()
        let sent = self.fake.replies.first
        #expect(sent?.text == "すみません、もう一度お願いします")
        #expect(sent?.support.contains(.again) == true)
        #expect(sent?.support == [.subtitles, .again])
    }

    @Test
    func aLostReplyIsResentWithTheSameRequestId() async {
        let model = await self.readyModel()
        self.fake.replyErrors = [URLError(.networkConnectionLost)]
        model.draft = "はい"
        await model.send()
        #expect(model.outgoing?.status == .failed(.offline))
        #expect(model.outgoing?.text == "はい")
        #expect(model.phase == .ready)
        await model.retry()
        #expect(self.fake.replies.map(\.requestId) == ["request-2", "request-2"])
        #expect(model.outgoing == nil)
        #expect(model.latestTurn?.id != "a1")
    }

    @Test
    func notEnoughPointsKeepsTheWalkOpen() async {
        let model = await self.readyModel()
        self.fake.replyErrors = [APIError.conflict(reason: "insufficient_credits", message: nil)]
        model.draft = "はい"
        await model.send()
        #expect(model.outgoing?.status == .failed(.notEnoughPoints))
        #expect(model.phase == .ready)
        #expect(!model.isEnded)
        await model.end()
        #expect(self.fake.ends == 1)
        #expect(model.isEnded)
        #expect(model.outgoing == nil)
    }

    @Test
    func eachNewLineIsSpokenOnce() async {
        let model = await self.readyModel()
        await self.settleSpeech(until: 1)
        #expect(self.speech.plays == [.init(text: "温めますか？", voice: .japanese, rate: 1)])
        model.draft = "はい"
        await model.send()
        await self.settleSpeech(until: 2)
        #expect(self.speech.plays.map(\.text) == ["温めますか？", "re:はい"])
        // Reading the same walk again says nothing new.
        await model.refresh()
        await self.settleSpeech(until: 3)
        #expect(self.speech.plays.map(\.text) == ["温めますか？", "re:はい"])
    }

    @Test
    func aPendingReplyAfterRelaunchIsPolled() async {
        let waiting = SceneWalkFake.state(
            messages: [SceneWalkFake.ai("a1", "温めますか？")],
            pending: TopicChatPending(requestId: "earlier", kind: "reply", text: "はい")
        )
        let landed = SceneWalkFake.state(messages: [
            SceneWalkFake.ai("a1", "温めますか？"),
            SceneWalkFake.user("u1", "はい", support: []),
            SceneWalkFake.ai("a2", "お箸はおつけしますか？")
        ])
        self.fake.queuedReads = [waiting, waiting, landed]
        let model = self.makeModel(open: .saved(walkId: "walk-1"), pollInterval: .milliseconds(20))
        let clock = ContinuousClock()
        let began = clock.now
        await model.load()
        let took = clock.now - began
        #expect(self.fake.starts.isEmpty)
        #expect(self.fake.reads == 3)
        #expect(model.state?.pending == nil)
        #expect(model.latestTurn?.id == "a2")
        // Two waits of `pollInterval` between the three reads.
        #expect(took >= .milliseconds(40))
    }

    @Test
    func aPendingReplyFoundOnEntryWaitsThereUntilItLands() async {
        // Relaunched: the 場面's entry carries on the walk, whose answer is still being written.
        self.fake.state = Self.waiting
        self.fake.queuedReads = [Self.waiting, Self.landed]
        let model = self.makeModel(open: .scene(Self.konbini, entry: .detail), pollInterval: .milliseconds(20))
        let loading = Task { await model.load() }
        await self.until { model.outgoing != nil }
        // The answer shows waiting, with 停止, and nothing else can be sent meanwhile.
        #expect(model.outgoing?.text == "はい")
        #expect(model.outgoing?.status == .sending)
        #expect(!model.canAnswer)
        await loading.value
        #expect(self.fake.starts.map(\.fresh) == [false])
        #expect(self.fake.replies.isEmpty)
        #expect(model.outgoing == nil)
        #expect(model.latestTurn?.id == "a2")
    }

    @Test
    func aPendingReplyFoundOnEntryCanBeStoppedAndSentAgainUnderItsId() async {
        self.fake.state = Self.waiting
        let model = self.makeModel(open: .scene(Self.konbini, entry: .detail), pollInterval: .milliseconds(5))
        let loading = Task { await model.load() }
        await self.until { model.outgoing != nil }
        await model.stop()
        #expect(self.fake.stops == ["earlier"])
        #expect(model.outgoing?.status == .stopped)
        #expect(model.outgoing?.text == "はい")
        await loading.value
        await model.retry()
        // The same request: never a second charge for it.
        #expect(self.fake.replies.map(\.requestId) == ["earlier"])
        #expect(self.fake.replies.first?.text == "はい")
        #expect(self.fake.replies.first?.replyTo == "a1")
        #expect(model.outgoing == nil)
        #expect(model.latestTurn?.id == "a2")
    }

    @Test
    func aPendingReplyThatLapsesIsNotCalledStopped() async {
        // The server let it go (a crashed run) without a line from Moira.
        self.fake.state = Self.waiting
        self.fake.queuedReads = [Self.waiting, SceneWalkFake.state(messages: [SceneWalkFake.ai("a1", "温めますか？")])]
        let model = self.makeModel(open: .saved(walkId: "walk-1"))
        await model.load()
        #expect(model.outgoing?.status == .unsent)
        await model.retry()
        #expect(self.fake.replies.map(\.requestId) == ["earlier"])
        #expect(model.outgoing == nil)
    }

    @Test
    func comingBackWaitsOutAReplyStillBeingWritten() async {
        let model = await self.readyModel()
        // Meanwhile, the walk was answered elsewhere and is being written.
        self.fake.queuedReads = [Self.waiting, Self.waiting, Self.landed]
        await model.refresh()
        #expect(self.fake.reads == 3)
        #expect(model.state?.pending == nil)
        #expect(model.latestTurn?.id == "a2")
        #expect(model.outgoing == nil)
    }

    @Test
    func theWaitOutlastsTheServersPendingExpiry() {
        // tuji-web lets a crashed run's pending request go after 150 s.
        for seconds in [1, 2, 3] {
            let interval = Duration.seconds(seconds)
            #expect(interval * SceneWalkModel.pollTries(every: interval) > .seconds(150))
        }
    }

    @Test
    func aBusyWalkIsReadAgainAndStaysUsable() async {
        let model = await self.readyModel()
        self.fake.replyErrors = [APIError.conflict(reason: "chat_busy", message: nil)]
        model.draft = "はい"
        await model.send()
        #expect(self.fake.reads >= 1)
        #expect(model.phase == .ready)
        // Not 已停止: the person did not stop it.
        #expect(model.outgoing?.status == .unsent)
        await model.retry()
        #expect(self.fake.replies.map(\.requestId) == ["request-2", "request-2"])
        #expect(model.outgoing == nil)
        #expect(model.latestTurn?.id != "a1")
    }

    @Test
    func aClosingLineEndsTheWalk() async {
        let model = await self.readyModel()
        self.fake.closesNext = true
        model.draft = "はい"
        await model.send()
        #expect(model.state?.walk.isActive == true)
        #expect(model.isEnded)
        // No answer goes under Moira's goodbye.
        model.draft = "まだ"
        await model.send()
        await model.askAgain()
        #expect(self.fake.replies.count == 1)
    }
}
