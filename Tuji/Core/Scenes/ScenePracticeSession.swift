// One pass through a 場面: the planned steps, and where the current 問句 is.
//
// A 問句 is presenting → answered wrong (replay and try again, as often as it
// takes) → revealed (meaning, 回應 and its audio) → the next one. Progress is
// written at the reveal, not at "next", so quitting on the reveal does not
// make the 問句 owed again. The cursor is written as each 問句 is shown, so
// quitting before the reveal reopens that same 問句.

import Foundation
import Observation

@MainActor
@Observable
final class ScenePracticeSession {
    enum QuestionPhase: Equatable {
        case presenting
        case answeredWrong(tried: Set<String>)
        case revealed(firstTry: Bool)
        case skipped
    }

    enum Phase: Equatable {
        case practising(step: Int, QuestionPhase)
        case finished(Summary)
    }

    struct QuestionResult: Equatable, Identifiable {
        let question: SceneQuestion
        let wrongTries: Int
        var usedHint = false
        /// A review not understood: it comes back tomorrow.
        var comesBack = false

        /// Worth another look on the summary: missed, or got with help.
        var needsAnotherLook: Bool {
            self.wrongTries > 0 || self.usedHint
        }

        var id: SceneQuestionID {
            self.question.id
        }
    }

    struct Summary: Equatable {
        /// The questions of this pass: those missed or helped first, then the
        /// rest, each group in the order they were asked.
        let results: [QuestionResult]
        /// The scene's standing after this pass, for the 明天複習 line.
        let status: SceneStatus
        var pendingSkipCount = 0
    }

    let scene: PracticeScene
    /// The trip this pass takes, on a staged scene.
    let route: StageRoute?
    let steps: [PracticeStep]
    private(set) var phase: Phase
    /// Unique per displayed step, including across sessions.
    private(set) var presentationID = UUID()
    private(set) var awaitingBeforeQuestion = false
    private(set) var awaitingStageEntry = false
    private var stageEntered = false
    private var closed = false
    @ObservationIgnored private var skipTransitioning = false

    @ObservationIgnored private let invalidatePresentation: () -> Void
    @ObservationIgnored private let store: SceneProgressStore
    @ObservationIgnored private let ownerEpoch: UUID
    @ObservationIgnored private let ownerAccount: UUID?
    @ObservationIgnored private let practiceEpoch: UUID
    @ObservationIgnored private let now: () -> Date
    @ObservationIgnored private let calendar: Calendar
    @ObservationIgnored private var wrongTries: [Int: Int] = [:]
    @ObservationIgnored private var hinted: Set<Int> = []
    @ObservationIgnored private var skippedSteps: Set<Int> = []
    /// Steps where the subtitle or slow playback was used: not understood.
    @ObservationIgnored private var helped: Set<Int> = []

    init(
        scene: PracticeScene,
        store: SceneProgressStore,
        route: StageRoute? = nil,
        now: @escaping () -> Date = Date.init,
        calendar: Calendar = .current,
        onInvalidate: @escaping () -> Void = {}
    ) {
        self.scene = scene
        self.store = store
        self.ownerEpoch = store.ownerEpoch
        self.ownerAccount = store.accountId
        self.invalidatePresentation = onInvalidate
        self.practiceEpoch = store.claimPractice(onInvalidate: onInvalidate)
        self.now = now
        self.calendar = calendar
        let today = LocalDay(now(), calendar: calendar)
        self.route = route ?? ScenePractice.suggestedRoute(scene, book: store.book, today: today)
        self.steps = ScenePractice.plan(scene, book: store.book, today: today, route: self.route)
        let pendingSkips = store.book.skippedQuestions[scene.id]?.count ?? 0
        self.phase = .finished(Summary(
            results: [],
            status: ScenePractice.status(scene, book: store.book, today: today),
            pendingSkipCount: self.steps.isEmpty ? pendingSkips : 0
        ))
        if self.steps.isEmpty {
            if pendingSkips == 0 { self.store.update { $0.finishedScenes.insert(scene.id) } }
        } else {
            self.show(0)
        }
    }

    var currentStep: PracticeStep? {
        guard case let .practising(index, _) = self.phase else { return nil }
        return self.steps[index]
    }

    var currentQuestion: SceneQuestion? {
        self.currentStep.map { self.scene.questions[$0.questionIndex] }
    }

    /// Current question safety only after an accepted answer, including a miss.
    private var ownsStore: Bool {
        !self.closed && !self.store.progressReadFailed && self.ownerAccount != nil && self.ownerAccount == self.store
            .accountId && self.ownerEpoch == self
            .store
            .ownerEpoch && self.practiceEpoch == self.store.practiceEpoch
    }

    func close() {
        guard !self.closed else { return }
        self.closed = true
        self.invalidatePresentation()
    }

    var visibleSafetyAfterAttempt: LocalizedText? {
        guard self.ownsStore else { return nil }
        guard case let .practising(_, phase) = self.phase else { return nil }
        switch phase {
        case .presenting: return nil
        case .answeredWrong, .revealed, .skipped: return self.currentQuestion?.safetyAfterAttempt
        }
    }

    /// 1-based position for the progress line.
    var position: (current: Int, total: Int)? {
        guard case let .practising(index, _) = self.phase else { return nil }
        return (index + 1, self.steps.count)
    }

    @discardableResult
    func answer(_ choiceId: String, presentation: UUID) -> Bool {
        guard self.isCurrentPresentation(presentation),
              let choice = self.currentQuestion?.choices.first(where: { $0.id == choiceId })
        else { return false }
        return self.settle(tried: choiceId, correct: choice.correct)
    }

    @discardableResult
    func reply(_ replyID: String, presentation: UUID) -> Bool {
        guard self.isCurrentPresentation(presentation), let question = self.currentQuestion,
              let step = self.currentStep, let stage = self.scene.stageStep(question.id),
              let reply = stage.replies(for: step.phrasing.id).first(where: { $0.id == replyID })
        else { return false }
        return self.settle(tried: "reply:" + reply.id, correct: reply.fits)
    }

    @discardableResult
    func finish(_ outcome: MachineOutcome, presentation: UUID) -> Bool {
        guard self.isCurrentPresentation(presentation), let question = self.currentQuestion,
              let machine = self.scene.stageStep(question.id)?.machine
        else { return false }
        switch (machine.kind, outcome) {
        case (.payment, .paid), (.ageConfirm, .age), (.foodTicket, .ticket), (.orderTablet, .ordered), (
            .kiosk,
            .kioskOrder
        ): break
        default: return false
        }
        return self.settle(tried: "machine:\(outcome)", correct: machine.fits(outcome))
    }

    /// Slow playback or the subtitle on the 問句 on screen. A review answered
    /// with either is not understood.
    @discardableResult
    func noteHint(presentation: UUID) -> Bool {
        guard self.isCurrentPresentation(presentation),
              case let .practising(_, phase) = self.phase,
              phase != .revealed(firstTry: true), phase != .revealed(firstTry: false), phase != .skipped
        else { return false }
        self.note { self.helped.insert($0) }
        return true
    }

    func canOpenRelatedWord(_ wordID: String, questionID: SceneQuestionID, presentation: UUID) -> Bool {
        guard self.canReplayResponse(presentation: presentation),
              let question = self.currentQuestion, question.id == questionID
        else { return false }
        return question.wordIds.contains(wordID)
    }

    func canReplayResponse(presentation: UUID) -> Bool {
        guard self.isCurrentPresentation(presentation),
              case .practising(_, .revealed) = self.phase
        else { return false }
        return true
    }

    @discardableResult
    func enterStage(presentation: UUID) -> Bool {
        guard self.ownsStore, !self.skipTransitioning, presentation == self.presentationID, !self.stageEntered,
              self.route != nil, let question = self.currentQuestion,
              self.scene.stageStep(question.id) != nil
        else { return false }
        self.stageEntered = true
        self.awaitingStageEntry = false
        return true
    }

    @discardableResult
    func beginQuestion(presentation: UUID) -> Bool {
        guard self.ownsStore, !self.skipTransitioning, presentation == self.presentationID, self.awaitingBeforeQuestion,
              !self.awaitingStageEntry,
              case .practising = self.phase
        else { return false }
        self.awaitingBeforeQuestion = false
        return true
    }

    func isCurrentPresentation(_ presentation: UUID) -> Bool {
        guard self.ownsStore, !self.skipTransitioning, presentation == self.presentationID,
              !self.awaitingBeforeQuestion
        else { return false }
        if case .practising = self.phase { return true }
        return false
    }

    /// Marks the 問句 on screen as hinted, unless it is already answered.
    private func note(_ also: (Int) -> Void = { _ in }) {
        guard self.ownsStore else { return }
        guard case let .practising(index, phase) = self.phase, phase != .revealed(firstTry: true),
              phase != .revealed(firstTry: false)
        else { return }
        self.hinted.insert(index)
        also(index)
    }

    /// 「請再說一次」: another phrasing of the 問句 on screen, said the way
    /// staff would repeat it. A new one is marked heard. While a review is
    /// still ahead, the last unheard phrasing (the hardest, when it is unheard)
    /// is kept for it, and asking further repeats one already heard. Nil when
    /// there is nothing else to say.
    func askAgain(presentation: UUID) -> SpokenLine? {
        guard self.isCurrentPresentation(presentation),
              case let .practising(_, phase) = self.phase,
              phase != .revealed(firstTry: true), phase != .revealed(firstTry: false), phase != .skipped
        else { return nil }
        guard let step = self.currentStep, let question = self.currentQuestion else { return nil }
        let heard = self.store.book.progress(question.id).usedPhrasingIds.union([step.phrasing.id])
        let others = question.phrasings.filter { $0.spoken != nil && $0.id != step.phrasing.id }
        let ordered = others.filter { !$0.isHardest } + others.filter(\.isHardest)
        let unheard = ordered.filter { !heard.contains($0.id) }
        let spendable = self.reviewAhead(step, question: question) ? Array(unheard.dropLast()) : unheard
        guard let phrasing = spendable.first ?? ordered.first(where: { heard.contains($0.id) }),
              let line = phrasing.spoken
        else { return nil }
        // Asking again is what one does in the shop: a hint, not a miss.
        self.note()
        self.store.update { book in
            book.questions[question.id, default: QuestionProgress()].usedPhrasingIds.insert(phrasing.id)
        }
        return line
    }

    /// A harder review of `question` comes after this step: it is neither the
    /// last review nor a rehearsal of one already reviewed.
    private func reviewAhead(_ step: PracticeStep, question: SceneQuestion) -> Bool {
        let progress = self.store.book.progress(question.id)
        if progress.stage == .reviewed { return false }
        return step.mode != .review || progress.passes + 1 < ScenePractice.passesNeeded
    }

    private func understood(_ index: Int) -> Bool {
        self.wrongTries[index, default: 0] == 0 && !self.helped.contains(index)
    }

    private func settle(tried key: String, correct: Bool) -> Bool {
        guard case let .practising(index, questionPhase) = self.phase,
              let question = self.currentQuestion
        else { return false }
        let tried: Set<String>
        switch questionPhase {
        case .presenting: tried = []
        case let .answeredWrong(previous): tried = previous
        case .revealed, .skipped: return false
        }
        guard correct else {
            self.wrongTries[index, default: 0] += 1
            self.phase = .practising(step: index, .answeredWrong(tried: tried.union([key])))
            return true
        }
        self.phase = .practising(step: index, .revealed(firstTry: tried.isEmpty))
        self.record(self.steps[index], question: question, nextStep: index + 1)
        return true
    }

    /// Skip is not an answer; safety remains visible until the learner continues.
    @discardableResult
    func skip(presentation: UUID) -> Bool {
        guard self.isCurrentPresentation(presentation),
              case let .practising(index, phase) = self.phase,
              phase != .revealed(firstTry: true), phase != .revealed(firstTry: false), phase != .skipped,
              let question = self.currentQuestion
        else { return false }
        self.skipTransitioning = true
        defer { self.skipTransitioning = false }
        self.invalidatePresentation()
        guard self.ownsStore, presentation == self.presentationID else { return false }
        self.store.update { $0.skippedQuestions[self.scene.id, default: []].insert(question.id) }
        guard self.ownsStore, presentation == self.presentationID,
              self.store.book.skippedQuestions[self.scene.id]?.contains(question.id) == true
        else { return false }
        self.skippedSteps.insert(index)
        self.presentationID = UUID()
        self.phase = .practising(step: index, .skipped)
        return true
    }

    func wasSkipped(_ index: Int) -> Bool {
        self.skippedSteps.contains(index)
    }

    func next(presentation: UUID) {
        guard self.isCurrentPresentation(presentation), case let .practising(index, phase) = self.phase else { return }
        guard phase == .skipped || phase == .revealed(firstTry: true) || phase == .revealed(firstTry: false)
        else { return }
        if index + 1 < self.steps.count {
            self.show(index + 1)
        } else {
            self.invalidatePresentation()
            self.store.update {
                $0.cursors[self.scene.id] = nil
                if self.skippedSteps.isEmpty, $0.skippedQuestions[self.scene.id]?.isEmpty != false {
                    $0.finishedScenes.insert(self.scene.id)
                }
            }
            let today = LocalDay(self.now(), calendar: self.calendar)
            self.phase = .finished(Summary(
                results: {
                    let all = self.steps.indices.filter { !self.skippedSteps.contains($0) }.map { index in
                        QuestionResult(
                            question: self.scene.questions[self.steps[index].questionIndex],
                            wrongTries: self.wrongTries[index] ?? 0,
                            usedHint: self.hinted.contains(index),
                            comesBack: self.steps[index].mode == .review && !self.understood(index)
                        )
                    }
                    return all.filter(\.needsAnotherLook) + all.filter { !$0.needsAnotherLook }
                }(),
                status: ScenePractice.status(self.scene, book: self.store.book, today: today),
                pendingSkipCount: max(
                    self.skippedSteps.count,
                    self.store.book.skippedQuestions[self.scene.id]?.count ?? 0
                )
            ))
        }
    }

    private func show(_ index: Int) {
        self.invalidatePresentation()
        self.presentationID = UUID()
        let question = self.scene.questions[self.steps[index].questionIndex]
        self.awaitingBeforeQuestion = question.beforeQuestion != nil
        self.awaitingStageEntry = self.awaitingBeforeQuestion && !self.stageEntered && self.route != nil
            && self.scene.stageStep(question.id) != nil
        self.phase = .practising(step: index, .presenting)
        self.store.update { $0.cursors[self.scene.id] = question.id }
    }

    private func record(_ step: PracticeStep, question: SceneQuestion, nextStep: Int) {
        let today = LocalDay(self.now(), calendar: self.calendar)
        let following = nextStep < self.steps.count ? self.scene.questions[self.steps[nextStep].questionIndex].id : nil
        self.store.update { book in
            book.skippedQuestions[self.scene.id]?.remove(question.id)
            if book.skippedQuestions[self.scene.id]?.isEmpty == true { book.skippedQuestions[self.scene.id] = nil }
            book.questions[question.id] = ScenePractice.completing(
                book.progress(question.id),
                step: step,
                understood: self.understood(nextStep - 1),
                today: today,
                calendar: self.calendar
            )
            book.cursors[self.scene.id] = following
            book.lastSceneId = self.scene.id
        }
    }
}

extension SceneQuestion {
    /// The choices in the order one phrasing shows them. Content lists the
    /// correct one first more often than not.
    nonisolated func choices(for phrasing: PhrasingID) -> [SceneChoice] {
        if let screen = self.phrasing(phrasing)?.screen, screen.interaction == .readOnly,
           let order = screen.choiceOrder
        {
            return order.compactMap { id in self.choices.first { $0.id == id } }
        }
        return mixed(self.choices, by: phrasing) { $0.id }
    }
}

extension StageStep {
    /// The replies in the order one phrasing shows them. Content lists one
    /// that fits first.
    nonisolated func replies(for phrasing: PhrasingID) -> [StageReply] {
        mixed(self.replies ?? [], by: phrasing) { $0.id }
    }
}

/// `items` in an order fixed by the phrasing: stable while that phrasing is on
/// screen, different from one 問法 to the next. FNV-1a then a splitmix64
/// finish, because `Hasher` is seeded per launch and FNV alone barely mixes
/// the last byte, which is often all that tells two ids apart.
nonisolated func mixed<Item>(_ items: [Item], by phrasing: PhrasingID, id: (Item) -> String) -> [Item] {
    func rank(_ item: Item) -> UInt64 {
        var z = (phrasing.rawValue + "|" + id(item)).utf8.reduce(14_695_981_039_346_656_037) { hash, byte in
            (hash ^ UInt64(byte)) &* 1_099_511_628_211
        }
        z &+= 0x9E3779B97F4A7C15
        z = (z ^ (z >> 30)) &* 0xBF58476D1CE4E5B9
        z = (z ^ (z >> 27)) &* 0x94D049BB133111EB
        return z ^ (z >> 31)
    }
    return items.sorted { rank($0) < rank($1) }
}
