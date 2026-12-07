// 場面走一遍 — what the 走一遍 screen holds between the server's answers.
//
// Like 主題對話's `TopicChatModel`, the server owns the walk and decides every
// race; this model owns only what has not reached it yet: the draft, the answer
// on its way (`Outgoing`), and what the person leaned on for Moira's current
// line. Every action ends by drawing the state the server sent back, so nothing
// here has to guess whether an answer landed.
//
// Product rules this keeps (docs/SCENE_WALKTHROUGH_DESIGN.md §5 in the parent repo):
// - Moira's every new line is read out once, in Japanese, and 字幕 starts
//   closed: a walk practises listening. 重播、慢速、字幕 happen here, free.
// - An answer carries what was used for the line it answers (字幕 opened,
//   慢速, 示範回答, 幫我表達, a tapped 回應, 請再說一次). Moira's next line
//   starts clean, so nothing opened for one line counts against the next.
// - One answer at a time. A lost, failed or stopped answer is sent again under
//   the same request id, so it is never charged twice.
// - Out of points mid-walk, the walk stays, to end and read the recap. No 付費頁.

import Foundation
import Observation

@MainActor
@Observable
final class SceneWalkModel {
    enum Failure: Equatable {
        case offline
        /// The walk is gone, the feature is off, or the server could not answer.
        case unavailable
        case notEnoughPoints
        /// The server will not walk this 場面 for this account.
        case sceneUnavailable
    }

    enum Phase: Equatable {
        case idle, loading, ready
        case failed(Failure)
    }

    /// The answer on its way, kept until the server's state shows it landed.
    struct Outgoing: Equatable {
        enum Status: Equatable {
            case sending, stopped
            case failed(Failure)
        }

        let requestId: String
        let text: String
        let support: [WalkSupport]
        let replyTo: String
        var status: Status
    }

    /// What is being asked for besides an answer.
    enum Work: Equatable {
        case starting, opening, express, ending
    }

    /// 「請再說一次」, word for word the server's `WALK_AGAIN_TEXT`.
    static let againText = "すみません、もう一度お願いします"
    /// 慢速, against normal speed.
    static let slowRate: Float = 0.6

    private(set) var phase: Phase = .idle
    private(set) var state: SceneWalkState?
    private(set) var outgoing: Outgoing?
    /// What the person leaned on for Moira's current line.
    private(set) var used: Set<WalkSupport> = []
    private(set) var subtitlesShown = false
    private(set) var exampleShown = false
    private(set) var work: Work?
    /// Why the last 幫我表達, opening, end or 再走一遍 did not happen.
    private(set) var actionFailure: Failure?
    var draft = ""

    let open: SceneWalkOpen
    /// The 場面 as this app has it, when the screen found it.
    let scene: PracticeScene?
    private let repository: SceneWalking
    private let language: LanguageContext
    private let speech: SpeechPlaying
    private let makeRequestId: @MainActor () -> String
    private let pollInterval: Duration
    private var replyTask: Task<Void, Never>?
    /// The line `used` and the two toggles belong to, which was also the last read out.
    private var lineId: String?
    /// 再走一遍's request id until it lands: a lost answer asked again must not
    /// start a second new walk.
    private var againRequestId: String?

    init(
        open: SceneWalkOpen,
        scene: PracticeScene?,
        repository: SceneWalking = LiveSceneWalkRepository(),
        language: LanguageContext = SettingsStore.shared,
        speech: SpeechPlaying = LiveSpeechPlaying(),
        makeRequestId: @escaping @MainActor () -> String = { UUID().uuidString.lowercased() },
        pollInterval: Duration = .seconds(2)
    ) {
        self.open = open
        self.scene = scene
        self.repository = repository
        self.language = language
        self.speech = speech
        self.makeRequestId = makeRequestId
        self.pollInterval = pollInterval
    }

    // MARK: - 讀

    private var uiLanguage: String {
        UILanguage(code: self.language.uiLang).rawValue
    }

    /// The line the person is answering: Moira's newest.
    var latestTurn: (id: String, turn: SceneWalkTurn)? {
        guard let message = self.state?.messages.last(where: { $0.kind == "ai" }),
              let turn = message.ai
        else { return nil }
        return (message.id, turn)
    }

    /// Over: the server ended it, or Moira's newest line is her goodbye. No
    /// answer goes under a goodbye, even before the server has marked the end.
    var isEnded: Bool {
        guard let state else { return false }
        return !state.walk.isActive || self.latestTurn?.turn.closing == true
    }

    var isWriting: Bool {
        self.outgoing?.status == .sending || self.state?.pending != nil
    }

    /// Whether an answer can go now.
    var canAnswer: Bool {
        self.latestTurn != nil && !self.isEnded && !self.isWriting && self.work == nil
    }

    private var isFailed: Bool {
        if case .failed = self.phase { return true }
        return false
    }

    private var sceneId: SceneID? {
        if let state { return SceneID(rawValue: state.walk.sceneId) }
        if case let .scene(id, _) = self.open { return id }
        return self.scene?.id
    }

    /// The server takes its own copy's revision; this is only what the app has.
    private var sceneRevision: Int {
        self.scene?.revision ?? 1
    }

    // MARK: - 進入

    /// A 場面's entry carries on the walk it already has (`fresh: false`); only
    /// 再走一遍 starts a new one. A saved walk is read as it is.
    func load() async {
        guard self.phase == .idle || self.isFailed else { return }
        self.phase = .loading
        do {
            switch self.open {
            case let .scene(sceneId, entry):
                try await self.apply(self.repository.start(
                    requestId: self.makeRequestId(), uiLanguage: self.uiLanguage, sceneId: sceneId,
                    sceneRevision: self.sceneRevision, entry: entry, fresh: false
                ))
            case let .saved(walkId):
                try await self.apply(self.repository.read(id: walkId, uiLanguage: self.uiLanguage))
            }
            self.phase = .ready
        } catch {
            let starting = if case .scene = self.open { true } else { false }
            self.phase = .failed(Self.failure(for: error, starting: starting))
            return
        }
        await self.pollWhilePending()
    }

    /// Re-reads the walk, e.g. after a stop or on coming back to the screen.
    func refresh() async {
        guard let walkId = self.state?.walk.id else { return }
        do {
            try await self.apply(self.repository.read(id: walkId, uiLanguage: self.uiLanguage))
        } catch {
            // What is on screen stays; the next action reports.
        }
    }

    /// Something is being written that this screen did not start (the app was
    /// closed mid-answer), or whose answer was lost: ask again until it lands or stops.
    private func pollWhilePending() async {
        var tries = 0
        while self.state?.pending != nil, tries < 60, !Task.isCancelled {
            tries += 1
            try? await Task.sleep(for: self.pollInterval)
            if Task.isCancelled { return }
            await self.refresh()
        }
        self.settleOutgoing()
    }

    // MARK: - 回答

    /// A 回應 is sent as it is.
    func choose(_ option: ChatOption) async {
        await self.answer(option.answer.text, adding: .option)
    }

    func send() async {
        let text = self.draft.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !text.isEmpty, self.canAnswer else { return }
        self.draft = ""
        await self.answer(text, adding: nil)
    }

    /// 「請再說一次」: charged like any answer, never counted as not understanding.
    func askAgain() async {
        await self.answer(Self.againText, adding: .again)
    }

    private func answer(_ text: String, adding extra: WalkSupport?) async {
        guard self.canAnswer, let turn = self.latestTurn else { return }
        var support = self.used
        if let extra { support.insert(extra) }
        self.outgoing = Outgoing(
            requestId: self.makeRequestId(), text: text,
            support: WalkSupport.allCases.filter(support.contains), replyTo: turn.id, status: .sending
        )
        await self.runOutgoing()
    }

    /// 再試一次: a failed screen loads again; an answer that failed or was
    /// stopped goes again under the same request id; a walk still without
    /// Moira's opening asks for it.
    func retry() async {
        if self.isFailed {
            await self.load()
        } else if var outgoing, outgoing.status != .sending {
            guard !self.isEnded, self.state?.pending == nil, self.work == nil else { return }
            outgoing.status = .sending
            self.outgoing = outgoing
            await self.runOutgoing()
        } else if self.state?.needsOpening == true {
            await self.reopen()
        }
    }

    private func runOutgoing() async {
        guard let outgoing, let walkId = self.state?.walk.id else { return }
        self.replyTask?.cancel()
        let task = Task { await self.deliver(outgoing, to: walkId) }
        self.replyTask = task
        await task.value
    }

    private func deliver(_ outgoing: Outgoing, to walkId: String) async {
        do {
            let state = try await self.repository.reply(
                id: walkId, requestId: outgoing.requestId, uiLanguage: self.uiLanguage,
                text: outgoing.text, replyTo: outgoing.replyTo, support: outgoing.support
            )
            if Task.isCancelled { return }
            self.apply(state)
            SceneWalkOfferCache.shared.balanceChanged()
            await self.pollWhilePending()
        } catch {
            if Task.isCancelled { return }
            switch Self.reason(error) {
            case "message_outdated", "request_stale", "chat_ended":
                // Moira's line moved on, or the walk ended, before this landed.
                // Nothing was charged; the walk as it now is says what to answer.
                self.outgoing = nil
                await self.refresh()
                await self.pollWhilePending()
            case "chat_busy":
                // Something else is being written on this walk. Wait for it; if
                // it was not an answer to this line, this one stays, to send again.
                await self.refresh()
                await self.pollWhilePending()
                self.markOutgoing(.stopped)
            default:
                let failure = Self.failure(for: error)
                // The kept balance is behind: the entry row must read it again.
                if failure == .notEnoughPoints { SceneWalkOfferCache.shared.balanceChanged() }
                self.markOutgoing(.failed(failure))
            }
        }
    }

    private func markOutgoing(_ status: Outgoing.Status) {
        guard var outgoing = self.outgoing, outgoing.status == .sending || status != .sending else { return }
        outgoing.status = status
        self.outgoing = outgoing
    }

    /// The server's state says what became of the answer: it landed (a newer
    /// line exists), it is still being written, or it did not land and stays to be sent again.
    private func settleOutgoing() {
        guard let outgoing else { return }
        if let turn = self.latestTurn, turn.id != outgoing.replyTo {
            self.outgoing = nil
        } else if self.state?.pending?.requestId != outgoing.requestId, outgoing.status == .sending {
            self.markOutgoing(.stopped)
        }
    }

    /// 停止. Whichever the server sees first wins: a reply that already landed stays.
    func stop() async {
        guard let outgoing, outgoing.status == .sending, let walkId = self.state?.walk.id else { return }
        self.cancelReply()
        self.markOutgoing(.stopped)
        _ = try? await self.repository.stop(id: walkId, requestId: outgoing.requestId)
        await self.refresh()
        self.settleOutgoing()
    }

    private func cancelReply() {
        self.replyTask?.cancel()
        self.replyTask = nil
    }

    // MARK: - 輔助（本機，不扣點）

    /// Moira's line again, at normal speed. Not a support: hearing twice is listening.
    func replay() {
        guard let turn = self.latestTurn else { return }
        self.say(turn.turn.line.text, rate: 1)
    }

    func playSlow() {
        guard let turn = self.latestTurn else { return }
        self.used.insert(.slow)
        self.say(turn.turn.line.text, rate: Self.slowRate)
    }

    /// Opening 字幕 counts for the line; closing it again does not take that back.
    func toggleSubtitles() {
        self.subtitlesShown.toggle()
        if self.subtitlesShown { self.used.insert(.subtitles) }
    }

    /// 示範回答 — made with the line; no request, no charge.
    func showExample() {
        guard self.latestTurn?.turn.example != nil else { return }
        self.exampleShown = true
        self.used.insert(.example)
    }

    /// 幫我表達 — free, two between answers. What comes back fills the draft; it is not sent.
    func express(_ idea: String) async {
        let idea = idea.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !idea.isEmpty, self.canAnswer, (self.state?.assistsLeft ?? 0) > 0,
              let walkId = self.state?.walk.id
        else { return }
        self.work = .express
        self.actionFailure = nil
        defer { self.work = nil }
        do {
            let state = try await self.repository.express(
                id: walkId, requestId: self.makeRequestId(), uiLanguage: self.uiLanguage, idea: idea
            )
            self.apply(state)
            guard let express = state.express else { return }
            self.draft = express.text
            self.used.insert(.express)
        } catch {
            self.actionFailure = Self.failure(for: error)
            // An `assist_limit` means the count on screen was behind.
            await self.refresh()
        }
    }

    // MARK: - 開場、結束、再走一遍

    /// Moira's opening, for a walk whose opening did not arrive. Free.
    private func reopen() async {
        guard let walkId = self.state?.walk.id, !self.isEnded, self.state?.pending == nil,
              self.work == nil
        else { return }
        self.work = .opening
        self.actionFailure = nil
        do {
            try await self.apply(self.repository.opening(
                id: walkId, requestId: self.makeRequestId(), uiLanguage: self.uiLanguage
            ))
        } catch {
            self.actionFailure = Self.failure(for: error)
        }
        self.work = nil
        await self.pollWhilePending()
    }

    /// Ends the walk, free. Whatever is still being written will not land, so it
    /// is never charged. The state that comes back carries the recap.
    func end() async {
        guard let walkId = self.state?.walk.id, self.work == nil else { return }
        self.cancelReply()
        self.outgoing = nil
        self.work = .ending
        self.actionFailure = nil
        defer { self.work = nil }
        do {
            try await self.apply(self.repository.end(
                id: walkId, requestId: self.makeRequestId(), uiLanguage: self.uiLanguage
            ))
            SceneWalkOfferCache.shared.balanceChanged()
        } catch {
            self.actionFailure = Self.failure(for: error)
        }
    }

    /// The recap's 再走一遍: a new walk on the same 場面, which ends any other.
    func walkAgain() async {
        guard let sceneId = self.sceneId, self.work == nil else { return }
        self.cancelReply()
        self.outgoing = nil
        self.draft = ""
        self.work = .starting
        self.actionFailure = nil
        let requestId = self.againRequestId ?? self.makeRequestId()
        self.againRequestId = requestId
        do {
            let state = try await self.repository.start(
                requestId: requestId, uiLanguage: self.uiLanguage, sceneId: sceneId,
                sceneRevision: self.sceneRevision, entry: .again, fresh: true
            )
            self.againRequestId = nil
            self.work = nil
            self.apply(state)
            self.phase = .ready
        } catch {
            self.work = nil
            self.actionFailure = Self.failure(for: error, starting: true)
            return
        }
        await self.pollWhilePending()
    }

    /// Leaving the screen: Moira stops talking, and the answer being written is
    /// not waited for. It lands or not on the server, and is there on the way back.
    func leave() {
        self.cancelReply()
        self.speech.stop()
    }

    // MARK: - Bits

    private func apply(_ state: SceneWalkState) {
        self.state = state
        self.syncLine()
        self.settleOutgoing()
    }

    /// A new line from Moira: what was used for the last one is let go, 字幕
    /// and 示範 close, and she says it — once, however often the walk is read.
    private func syncLine() {
        guard let latest = self.latestTurn, latest.id != self.lineId else { return }
        let opened = self.lineId == nil
        self.lineId = latest.id
        self.used = []
        self.subtitlesShown = false
        self.exampleShown = false
        // A walk opened already over shows its recap; she does not say goodbye again.
        if opened, self.isEnded { return }
        self.say(latest.turn.line.text, rate: 1)
    }

    private func say(_ text: String, rate: Float) {
        Task {
            _ = await self.speech.play(nil, text: text, voice: .japanese, rate: rate, onStart: {})
        }
    }

    private static func reason(_ error: Error) -> String? {
        if case let APIError.conflict(reason, _) = error { return reason }
        return nil
    }

    /// `starting`: the error answered a start. The server's `scene_unavailable`
    /// is a 404, and a 404 reaches here without its reason, so only a start
    /// reads one as the 場面 being out of reach.
    static func failure(for error: Error, starting: Bool = false) -> Failure {
        switch error {
        case let APIError.conflict(reason, _):
            switch reason {
            case "insufficient_credits": .notEnoughPoints
            case "scene_unavailable": .sceneUnavailable
            default: .unavailable
            }
        case APIError.notFound:
            starting ? .sceneUnavailable : .unavailable
        case APIError.transport, is URLError:
            .offline
        default:
            .unavailable
        }
    }
}
