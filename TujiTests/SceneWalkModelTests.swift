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
    /// Thrown by the next fresh starts, one each, after the walk is made: the answer was lost.
    var startErrors: [Error] = []
    /// How long a fresh start takes. It answers even if the caller has gone.
    var startDelay: Duration?
    /// What an ended walk says the account holds.
    var balance = 100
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
        available: Int = 100,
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
            assistsLeft: assistsLeft, offer: TopicChatOffer(minPoints: 1, maxPoints: 5, available: available),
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
            if let startDelay { try? await Task.sleep(for: startDelay) }
            self.state = SceneWalkFake.state(messages: [SceneWalkFake.ai("b1", "いらっしゃいませ")], walkId: "walk-2")
            if !self.startErrors.isEmpty { throw self.startErrors.removeFirst() }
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

    /// As the server does: a request still being written is let go.
    func stop(id: String, requestId: String) async throws -> Bool {
        self.stops.append(requestId)
        guard self.state.pending?.requestId == requestId else { return false }
        self.state = SceneWalkFake.state(messages: self.state.messages, walkId: self.state.walk.id)
        return true
    }

    func end(id: String, requestId: String, uiLanguage: String) async throws -> SceneWalkState {
        self.ends += 1
        self.state = SceneWalkFake.state(
            messages: self.state.messages, walkId: self.state.walk.id, status: "ended", available: self.balance
        )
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
            scene: SceneFixture.scene(SceneFixture.sceneJSON(Self.konbini.rawValue)),
            repository: self.fake,
            language: FakeLanguageContext(uiLang: "zh-Hant", learningDirection: .zhJa),
            speech: self.speech,
            makeRequestId: self.ids.next,
            pollInterval: pollInterval
        )
    }

    @Test
    func lifeguardDirectEntryDoesNotStartAWalk() async {
        let json = SceneFixture.sceneJSON("beach", schema: 4, destination: "australia")
            .replacingOccurrences(of: "\"speaker\":\"clerk\"", with: "\"speaker\":\"lifeguard\"")
        let model = SceneWalkModel(
            open: .scene(SceneID(rawValue: "beach"), entry: .done),
            scene: SceneFixture.scene(json), repository: self.fake,
            language: FakeLanguageContext(uiLang: "zh-Hant", learningDirection: .zhEn),
            speech: self.speech
        )
        await model.load()
        #expect(self.fake.starts.isEmpty)
        #expect(model.phase == .failed(.sceneUnavailable))
        #expect(self.speech.plays.isEmpty)
    }

    @Test
    func savedWalkResolvesSceneBeforeExposingState() async {
        let normal = SceneFixture.scene(SceneFixture.sceneJSON(Self.konbini.rawValue))
        var cached: PracticeScene?
        var loads = 0
        let model = SceneWalkModel(
            open: .saved(walkId: "walk-1"), scene: nil,
            resolveScene: { id in
                await SceneWalkSceneResolver.resolve(id: id, lookup: { cached }, load: {
                    loads += 1
                    cached = normal
                })
            },
            repository: self.fake, language: FakeLanguageContext(uiLang: "zh-Hant", learningDirection: .zhJa),
            speech: self.speech
        )
        await model.load()
        #expect(loads == 1)
        #expect(model.scene?.id == Self.konbini)
        #expect(model.state?.walk.sceneId == Self.konbini.rawValue)
        #expect(model.phase == .ready)
        #expect(self.fake.starts.isEmpty)
    }

    @Test
    func savedWalkRejectsUnavailableAndLifeguardBeforeStateOrSpeech() async {
        let json = SceneFixture.sceneJSON(Self.konbini.rawValue, schema: 4)
            .replacingOccurrences(of: "\"speaker\":\"clerk\"", with: "\"speaker\":\"lifeguard\"")
        let forbidden = SceneFixture.scene(json)
        for resolved in [nil, forbidden] {
            let model = SceneWalkModel(
                open: .saved(walkId: "walk-1"), scene: nil, resolveScene: { _ in resolved },
                repository: self.fake, language: FakeLanguageContext(uiLang: "zh-Hant", learningDirection: .zhJa),
                speech: self.speech
            )
            await model.load()
            #expect(model.phase == .failed(.sceneUnavailable))
            #expect(model.state == nil)
            #expect(model.scene == nil)
            #expect(self.fake.starts.isEmpty)
            #expect(self.speech.plays.isEmpty)
        }
    }

    @Test
    func savedCustomerSceneCannotOpenOrSpeak() async {
        let json = SceneFixture.sceneJSON(Self.konbini.rawValue, schema: 4)
            .replacingOccurrences(of: "\"speaker\":\"clerk\"", with: "\"speaker\":\"customer\"")
        let customer = SceneFixture.scene(json)
        let model = SceneWalkModel(
            open: .saved(walkId: "walk-1"), scene: nil, resolveScene: { _ in customer },
            repository: self.fake, language: FakeLanguageContext(uiLang: "zh-Hant", learningDirection: .zhJa),
            speech: self.speech
        )
        await model.load()
        #expect(model.phase == .failed(.sceneUnavailable))
        #expect(model.state == nil)
        #expect(self.fake.starts.isEmpty)
        #expect(self.speech.plays.isEmpty)
    }

    @Test
    func savedManagerSceneCannotOpenOrSpeak() async {
        let json = SceneFixture.sceneJSON(Self.konbini.rawValue, schema: 4)
            .replacingOccurrences(of: "\"speaker\":\"clerk\"", with: "\"speaker\":\"manager\"")
        let manager = SceneFixture.scene(json)
        let model = SceneWalkModel(
            open: .saved(walkId: "walk-1"), scene: nil, resolveScene: { _ in manager },
            repository: self.fake, language: FakeLanguageContext(uiLang: "zh-Hant", learningDirection: .zhJa),
            speech: self.speech
        )
        await model.load()
        #expect(model.phase == .failed(.sceneUnavailable))
        #expect(model.state == nil)
        #expect(self.fake.starts.isEmpty)
        #expect(self.speech.plays.isEmpty)
    }

    @Test
    func managerDirectEntryAndAgainCannotStart() async {
        let json = SceneFixture.sceneJSON(Self.konbini.rawValue, schema: 4)
            .replacingOccurrences(of: "\"speaker\":\"clerk\"", with: "\"speaker\":\"manager\"")
        let manager = SceneFixture.scene(json)
        let model = SceneWalkModel(
            open: .scene(Self.konbini, entry: .done), scene: manager,
            repository: self.fake, language: FakeLanguageContext(uiLang: "zh-Hant", learningDirection: .zhJa),
            speech: self.speech
        )
        await model.load()
        await model.walkAgain()
        #expect(model.phase == .failed(.sceneUnavailable))
        #expect(model.state == nil)
        #expect(self.fake.starts.isEmpty)
        #expect(self.speech.plays.isEmpty)
    }

    @Test
    func savedSupervisorSceneCannotOpenOrSpeak() async {
        let json = SceneFixture.sceneJSON(Self.konbini.rawValue, schema: 4)
            .replacingOccurrences(of: "\"speaker\":\"clerk\"", with: "\"speaker\":\"supervisor\"")
        let supervisor = SceneFixture.scene(json)
        let model = SceneWalkModel(
            open: .saved(walkId: "walk-1"), scene: nil, resolveScene: { _ in supervisor },
            repository: self.fake, language: FakeLanguageContext(uiLang: "zh-Hant", learningDirection: .zhJa),
            speech: self.speech
        )
        await model.load()
        #expect(model.phase == .failed(.sceneUnavailable))
        #expect(model.state == nil)
        #expect(self.fake.starts.isEmpty)
        #expect(self.speech.plays.isEmpty)
    }

    @Test
    func supervisorDirectEntryAndAgainCannotStart() async {
        let json = SceneFixture.sceneJSON(Self.konbini.rawValue, schema: 4)
            .replacingOccurrences(of: "\"speaker\":\"clerk\"", with: "\"speaker\":\"supervisor\"")
        let supervisor = SceneFixture.scene(json)
        let model = SceneWalkModel(
            open: .scene(Self.konbini, entry: .done), scene: supervisor,
            repository: self.fake, language: FakeLanguageContext(uiLang: "zh-Hant", learningDirection: .zhJa),
            speech: self.speech
        )
        await model.load()
        await model.walkAgain()
        #expect(model.phase == .failed(.sceneUnavailable))
        #expect(model.state == nil)
        #expect(self.fake.starts.isEmpty)
        #expect(self.speech.plays.isEmpty)
    }

    @Test
    func savedGuestSceneCannotOpenOrSpeak() async {
        let json = SceneFixture.sceneJSON(Self.konbini.rawValue, schema: 4)
            .replacingOccurrences(of: "\"speaker\":\"clerk\"", with: "\"speaker\":\"guest\"")
        let guest = SceneFixture.scene(json)
        let model = SceneWalkModel(
            open: .saved(walkId: "walk-1"), scene: nil, resolveScene: { _ in guest },
            repository: self.fake, language: FakeLanguageContext(uiLang: "zh-Hant", learningDirection: .zhJa),
            speech: self.speech
        )
        await model.load()
        #expect(model.phase == .failed(.sceneUnavailable))
        #expect(model.state == nil)
        #expect(self.fake.starts.isEmpty)
        #expect(self.speech.plays.isEmpty)
    }

    @Test
    func guestDirectEntryAndAgainCannotStart() async {
        let json = SceneFixture.sceneJSON(Self.konbini.rawValue, schema: 4)
            .replacingOccurrences(of: "\"speaker\":\"clerk\"", with: "\"speaker\":\"guest\"")
        let guest = SceneFixture.scene(json)
        let model = SceneWalkModel(
            open: .scene(Self.konbini, entry: .done), scene: guest,
            repository: self.fake, language: FakeLanguageContext(uiLang: "zh-Hant", learningDirection: .zhJa),
            speech: self.speech
        )
        await model.load()
        await model.walkAgain()
        #expect(model.phase == .failed(.sceneUnavailable))
        #expect(model.state == nil)
        #expect(self.fake.starts.isEmpty)
        #expect(self.speech.plays.isEmpty)
    }

    @Test
    func savedTutorSceneCannotOpenOrSpeak() async {
        let json = SceneFixture.sceneJSON(Self.konbini.rawValue, schema: 4)
            .replacingOccurrences(of: "\"speaker\":\"clerk\"", with: "\"speaker\":\"tutor\"")
        let tutor = SceneFixture.scene(json)
        let model = SceneWalkModel(
            open: .saved(walkId: "walk-1"), scene: nil, resolveScene: { _ in tutor },
            repository: self.fake, language: FakeLanguageContext(uiLang: "zh-Hant", learningDirection: .zhJa),
            speech: self.speech
        )
        await model.load()
        #expect(model.phase == .failed(.sceneUnavailable))
        #expect(model.state == nil)
        #expect(self.fake.starts.isEmpty)
        #expect(self.speech.plays.isEmpty)
    }

    @Test
    func tutorDirectEntryAndAgainCannotStart() async {
        let json = SceneFixture.sceneJSON(Self.konbini.rawValue, schema: 4)
            .replacingOccurrences(of: "\"speaker\":\"clerk\"", with: "\"speaker\":\"tutor\"")
        let tutor = SceneFixture.scene(json)
        let model = SceneWalkModel(
            open: .scene(Self.konbini, entry: .done), scene: tutor,
            repository: self.fake, language: FakeLanguageContext(uiLang: "zh-Hant", learningDirection: .zhJa),
            speech: self.speech
        )
        await model.load()
        await model.walkAgain()
        #expect(model.phase == .failed(.sceneUnavailable))
        #expect(model.state == nil)
        #expect(self.fake.starts.isEmpty)
        #expect(self.speech.plays.isEmpty)
    }

    @Test
    func savedHeadTenantSceneCannotOpenOrSpeak() async {
        let json = SceneFixture.sceneJSON(Self.konbini.rawValue, schema: 4)
            .replacingOccurrences(of: "\"speaker\":\"clerk\"", with: "\"speaker\":\"headTenant\"")
        let headTenant = SceneFixture.scene(json)
        let model = SceneWalkModel(
            open: .saved(walkId: "walk-1"), scene: nil, resolveScene: { _ in headTenant },
            repository: self.fake, language: FakeLanguageContext(uiLang: "zh-Hant", learningDirection: .zhJa),
            speech: self.speech
        )
        await model.load()
        #expect(model.phase == .failed(.sceneUnavailable))
        #expect(model.state == nil)
        #expect(self.fake.starts.isEmpty)
        #expect(self.speech.plays.isEmpty)
    }

    @Test
    func headTenantDirectEntryAndAgainCannotStart() async {
        let json = SceneFixture.sceneJSON(Self.konbini.rawValue, schema: 4)
            .replacingOccurrences(of: "\"speaker\":\"clerk\"", with: "\"speaker\":\"headTenant\"")
        let headTenant = SceneFixture.scene(json)
        let model = SceneWalkModel(
            open: .scene(Self.konbini, entry: .done), scene: headTenant,
            repository: self.fake, language: FakeLanguageContext(uiLang: "zh-Hant", learningDirection: .zhJa),
            speech: self.speech
        )
        await model.load()
        await model.walkAgain()
        #expect(model.phase == .failed(.sceneUnavailable))
        #expect(model.state == nil)
        #expect(self.fake.starts.isEmpty)
        #expect(self.speech.plays.isEmpty)
    }

    @Test
    func savedCoworkerSceneCannotOpenOrSpeak() async {
        let json = SceneFixture.sceneJSON(Self.konbini.rawValue, schema: 4)
            .replacingOccurrences(of: "\"speaker\":\"clerk\"", with: "\"speaker\":\"coworker\"")
        let coworker = SceneFixture.scene(json)
        let model = SceneWalkModel(
            open: .saved(walkId: "walk-1"), scene: nil, resolveScene: { _ in coworker },
            repository: self.fake, language: FakeLanguageContext(uiLang: "zh-Hant", learningDirection: .zhJa),
            speech: self.speech
        )
        await model.load()
        #expect(model.phase == .failed(.sceneUnavailable))
        #expect(model.state == nil)
        #expect(self.fake.starts.isEmpty)
        #expect(self.speech.plays.isEmpty)
    }

    @Test
    func coworkerDirectEntryAndAgainCannotStart() async {
        let json = SceneFixture.sceneJSON(Self.konbini.rawValue, schema: 4)
            .replacingOccurrences(of: "\"speaker\":\"clerk\"", with: "\"speaker\":\"coworker\"")
        let coworker = SceneFixture.scene(json)
        let model = SceneWalkModel(
            open: .scene(Self.konbini, entry: .done), scene: coworker,
            repository: self.fake, language: FakeLanguageContext(uiLang: "zh-Hant", learningDirection: .zhJa),
            speech: self.speech
        )
        await model.load()
        await model.walkAgain()
        #expect(model.phase == .failed(.sceneUnavailable))
        #expect(model.state == nil)
        #expect(self.fake.starts.isEmpty)
        #expect(self.speech.plays.isEmpty)
    }

    @Test
    func savedStationStaffSceneCannotOpenOrSpeak() async {
        let json = SceneFixture.sceneJSON(Self.konbini.rawValue, schema: 4)
            .replacingOccurrences(of: "\"speaker\":\"clerk\"", with: "\"speaker\":\"stationStaff\"")
        let stationStaff = SceneFixture.scene(json)
        let model = SceneWalkModel(
            open: .saved(walkId: "walk-1"), scene: nil, resolveScene: { _ in stationStaff },
            repository: self.fake, language: FakeLanguageContext(uiLang: "zh-Hant", learningDirection: .zhJa),
            speech: self.speech
        )
        await model.load()
        #expect(model.phase == .failed(.sceneUnavailable))
        #expect(model.state == nil)
        #expect(self.fake.starts.isEmpty)
        #expect(self.speech.plays.isEmpty)
    }

    @Test
    func stationStaffDirectEntryAndAgainCannotStart() async {
        let json = SceneFixture.sceneJSON(Self.konbini.rawValue, schema: 4)
            .replacingOccurrences(of: "\"speaker\":\"clerk\"", with: "\"speaker\":\"stationStaff\"")
        let stationStaff = SceneFixture.scene(json)
        let model = SceneWalkModel(
            open: .scene(Self.konbini, entry: .done), scene: stationStaff,
            repository: self.fake, language: FakeLanguageContext(uiLang: "zh-Hant", learningDirection: .zhJa),
            speech: self.speech
        )
        await model.load()
        await model.walkAgain()
        #expect(model.phase == .failed(.sceneUnavailable))
        #expect(model.state == nil)
        #expect(self.fake.starts.isEmpty)
        #expect(self.speech.plays.isEmpty)
    }

    @Test
    func directEntryWithUnknownSceneCannotStart() async {
        let model = SceneWalkModel(
            open: .scene(Self.konbini, entry: .done), scene: nil, resolveScene: { _ in nil },
            repository: self.fake, language: FakeLanguageContext(uiLang: "zh-Hant", learningDirection: .zhJa),
            speech: self.speech
        )
        await model.load()
        #expect(model.phase == .failed(.sceneUnavailable))
        #expect(self.fake.starts.isEmpty)
        #expect(self.speech.plays.isEmpty)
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
