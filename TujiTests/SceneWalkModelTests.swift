// 走一遍 — what the screen keeps between the server's answers.
//
// Assertions are on decisions (what was sent, under which request id, which
// supports it carried, what was read out, which failure), never on a sentence
// that follows the interface language.

import Foundation
import Testing
@testable import Tuji

@MainActor
final class SceneWalkFake: SceneWalking {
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
final class SpeechLog: SpeechPlaying {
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
final class WalkRequestIds {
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
}
