// 走一遍 — what the screen keeps between the server's answers.
//
// Assertions are on decisions (what was sent, under which request id, which
// supports it carried, what was read out, which failure), never on a sentence
// that follows the interface language.

import Foundation
import Testing
@testable import Tuji

@MainActor
private final class SceneWalkFake: SceneWalking {
    var state: SceneWalkState
    /// What the next reads answer, one each, before `state` again.
    var queuedReads: [SceneWalkState] = []
    /// Thrown by the next replies, one each.
    var replyErrors: [Error] = []
    /// The next reply's line is Moira's goodbye. The walk stays `active`, as an
    /// older server would leave it.
    var closesNext = false
    private(set) var starts: [SceneWalkStartBody] = []
    private(set) var replies: [SceneWalkReplyBody] = []
    private(set) var expresses: [SceneWalkExpressBody] = []
    private(set) var stops: [String] = []
    private(set) var reads = 0
    private(set) var ends = 0

    init() {
        self.state = SceneWalkFake.state(messages: [SceneWalkFake.ai("a1", "温めますか？")])
    }

    private static func text(_ s: String) -> ChatTargetText {
        ChatTargetText(text: s, furigana: nil, reading: nil, translation: "t")
    }

    static func ai(_ id: String, _ line: String, closing: Bool = false) -> SceneWalkMessage {
        SceneWalkMessage(id: id, kind: "ai", createdAt: "2026-12-07T01:00:00.000Z", ai: SceneWalkTurn(
            line: self.text(line),
            options: [
                ChatOption(label: "はい", answer: self.text("はい、お願いします。")),
                ChatOption(label: "いいえ", answer: self.text("いいえ、大丈夫です。")),
                ChatOption(label: "袋", answer: self.text("袋をください。"))
            ],
            example: self.text("はい、お願いします。"),
            closing: closing
        ), user: nil)
    }

    static func user(_ id: String, _ text: String, support: [WalkSupport]) -> SceneWalkMessage {
        SceneWalkMessage(
            id: id, kind: "user", createdAt: "2026-12-07T01:01:00.000Z", ai: nil,
            user: SceneWalkUserLine(text: text, support: support)
        )
    }

    static func state(
        messages: [SceneWalkMessage],
        walkId: String = "walk-1",
        status: String = "active",
        pending: TopicChatPending? = nil,
        assistsLeft: Int = 2,
        express: ChatTargetText? = nil,
        charged: Int? = nil
    )
        -> SceneWalkState
    {
        SceneWalkState(
            walk: SceneWalkSummary(
                id: walkId, sceneId: "konbini-checkout", sceneTitle: "便利商店結帳", routeId: "bento",
                routeTitle: "買便當", status: status, createdAt: "2026-12-07T01:00:00.000Z",
                updatedAt: "2026-12-07T01:00:00.000Z", answers: 0, spent: 0
            ),
            partner: .clerk, intent: "買便當", messages: messages, pending: pending, needsOpening: false,
            assistsLeft: assistsLeft, offer: TopicChatOffer(minPoints: 1, maxPoints: 5, available: 100),
            recap: SceneWalkRecap(listening: [], screen: []), charged: charged, express: express,
            openingError: nil
        )
    }

    func list(uiLanguage: String) async throws -> SceneWalkList {
        SceneWalkList(walks: [self.state.walk], offer: self.state.offer)
    }

    func start(
        requestId: String,
        uiLanguage: String,
        sceneId: SceneID,
        sceneRevision: Int,
        entry: SceneWalkEntry,
        fresh: Bool
    ) async throws
        -> SceneWalkState
    {
        self.starts.append(SceneWalkStartBody(
            requestId: requestId, uiLanguage: uiLanguage, sceneId: sceneId,
            sceneRevision: sceneRevision, entry: entry, fresh: fresh
        ))
        if fresh {
            self.state = SceneWalkFake.state(messages: [SceneWalkFake.ai("b1", "いらっしゃいませ")], walkId: "walk-2")
        }
        return self.state
    }

    func read(id: String, uiLanguage: String) async throws -> SceneWalkState {
        self.reads += 1
        if !self.queuedReads.isEmpty { self.state = self.queuedReads.removeFirst() }
        return self.state
    }

    func delete(id: String) async throws {}

    func opening(id: String, requestId: String, uiLanguage: String) async throws -> SceneWalkState {
        self.state
    }

    func reply(
        id: String,
        requestId: String,
        uiLanguage: String,
        text: String,
        replyTo: String,
        support: [WalkSupport]
    ) async throws
        -> SceneWalkState
    {
        self.replies.append(SceneWalkReplyBody(
            requestId: requestId, uiLanguage: uiLanguage, text: text, replyTo: replyTo, support: support
        ))
        if !self.replyErrors.isEmpty { throw self.replyErrors.removeFirst() }
        let n = self.replies.count
        self.state = SceneWalkFake.state(
            messages: self.state.messages + [
                SceneWalkFake.user("u\(n)", text, support: support),
                SceneWalkFake.ai("a\(n + 1)", "re:\(text)", closing: self.closesNext)
            ],
            charged: 3
        )
        return self.state
    }

    func express(id: String, requestId: String, uiLanguage: String, idea: String) async throws -> SceneWalkState {
        self.expresses.append(SceneWalkExpressBody(requestId: requestId, uiLanguage: uiLanguage, idea: idea))
        self.state = SceneWalkFake.state(
            messages: self.state.messages, assistsLeft: self.state.assistsLeft - 1,
            express: ChatTargetText(text: "袋は要りません。", furigana: nil, reading: nil, translation: "不用袋子。")
        )
        return self.state
    }

    func stop(id: String, requestId: String) async throws -> Bool {
        self.stops.append(requestId)
        return true
    }

    func end(id: String, requestId: String, uiLanguage: String) async throws -> SceneWalkState {
        self.ends += 1
        self.state = SceneWalkFake.state(messages: self.state.messages, walkId: self.state.walk.id, status: "ended")
        return self.state
    }
}

/// Writes down every line it is asked to read out.
@MainActor
private final class SpeechLog: SpeechPlaying {
    struct Play: Equatable {
        let text: String
        let voice: SpeechService.Voice
        let rate: Float
    }

    private(set) var plays: [Play] = []

    func canPlay(_ urlString: String?, online: Bool) -> Bool {
        true
    }

    func play(
        _ urlString: String?,
        text: String,
        voice: SpeechService.Voice,
        rate: Float,
        onStart: @escaping @MainActor () -> Void
    ) async
        -> SpeechPlayback
    {
        self.plays.append(Play(text: text, voice: voice, rate: rate))
        onStart()
        return .fallback
    }

    func stop() {}
}

@MainActor
private final class WalkRequestIds {
    private var issued = 0
    func next() -> String {
        self.issued += 1
        return "request-\(self.issued)"
    }
}

@MainActor
struct SceneWalkModelTests {
    private let fake = SceneWalkFake()
    private let speech = SpeechLog()
    private let ids = WalkRequestIds()
    private static let konbini = SceneID(rawValue: "konbini-checkout")

    private func makeModel(
        open: SceneWalkOpen = .scene(SceneWalkModelTests.konbini, entry: .done),
        pollInterval: Duration = .milliseconds(1)
    )
        -> SceneWalkModel
    {
        SceneWalkModel(
            open: open,
            scene: nil,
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
        await model.walkAgain()
        #expect(self.fake.starts.map(\.fresh) == [false, true])
        #expect(self.fake.starts.last?.entry == .again)
        #expect(self.fake.starts.last?.sceneId == Self.konbini)
        #expect(model.state?.walk.id == "walk-2")
        #expect(!model.isEnded)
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
    func aBusyWalkIsReadAgainAndStaysUsable() async {
        let model = await self.readyModel()
        self.fake.replyErrors = [APIError.conflict(reason: "chat_busy", message: nil)]
        model.draft = "はい"
        await model.send()
        #expect(self.fake.reads >= 1)
        #expect(model.phase == .ready)
        #expect(model.outgoing?.status == .stopped)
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
