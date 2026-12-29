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
    }

    enum Phase: Equatable {
        case practising(step: Int, QuestionPhase)
        case finished(Summary)
    }

    struct QuestionResult: Equatable, Identifiable {
        let question: SceneQuestion
        let wrongTries: Int
        /// What was said, to hear again from the summary.
        var line: SpokenLine?
        var usedHint = false

        /// Worth another look on the summary: missed, or got with help.
        var needsAnotherLook: Bool {
            self.wrongTries > 0 || self.usedHint
        }

        /// A listening 問句 to go over again now. A machine is not one: there
        /// is nothing to listen for.
        var canRetry: Bool {
            self.question.kind == .listening && self.needsAnotherLook
        }

        var id: SceneQuestionID {
            self.question.id
        }
    }

    struct Summary: Equatable {
        /// The questions of this pass: those missed or helped first, then the
        /// rest, each group in the order they were asked.
        let results: [QuestionResult]
        /// The scene's standing after this pass.
        let status: SceneStatus
        /// How many of `results` are owed a review tomorrow.
        var dueTomorrow = 0
        /// Nil when there was nothing to practise.
        var score: SceneScore?
        /// What was understood before this: on the last pass of the same
        /// length, or before going over the missed ones.
        var before: Int?
        /// This is after going over the missed ones.
        var isRetry = false
    }

    let scene: PracticeScene
    /// The trip this pass takes, on a staged scene.
    let route: StageRoute?
    let steps: [PracticeStep]
    private(set) var phase: Phase

    /// Props the replies of this pass put on the counter, with the photo they
    /// were put in: a bag handed over stays for the 問句 after it.
    private(set) var placed: [PlacedProp] = []

    struct PlacedProp: Hashable {
        let background: String
        let name: String
    }

    /// The pass whose missed 問句 this one goes over again.
    @ObservationIgnored private let retrying: Summary?
    @ObservationIgnored private let track: (AnalyticsEvent) -> Void
    @ObservationIgnored private let store: SceneProgressStore
    @ObservationIgnored private let now: () -> Date
    @ObservationIgnored private let calendar: Calendar
    @ObservationIgnored private var wrongTries: [Int: Int] = [:]
    @ObservationIgnored private var hinted: Set<Int> = []
    /// Steps where the subtitle or slow playback was used: not understood.
    @ObservationIgnored private var helped: Set<Int> = []

    init(
        scene: PracticeScene,
        store: SceneProgressStore,
        route: StageRoute? = nil,
        retrying: Summary? = nil,
        track: @escaping (AnalyticsEvent) -> Void = { _ in },
        now: @escaping () -> Date = Date.init,
        calendar: Calendar = .current
    ) {
        self.scene = scene
        self.store = store
        self.retrying = retrying
        self.track = track
        self.now = now
        self.calendar = calendar
        let today = LocalDay(now(), calendar: calendar)
        self.route = route ?? ScenePractice.suggestedRoute(scene, book: store.book, today: today)
        self.steps = if let retrying {
            ScenePractice.steps(
                scene,
                questions: retrying.results.filter(\.canRetry).map(\.id),
                book: store.book,
                today: today
            )
        } else {
            ScenePractice.plan(scene, book: store.book, today: today, route: self.route)
        }
        self.phase = .finished(Summary(
            results: [],
            status: ScenePractice.status(scene, book: store.book, today: today)
        ))
        if self.steps.isEmpty {
            self.store.update { $0.finishedScenes.insert(scene.id) }
        } else {
            self.show(0)
            self.report(.scenePracticeStart)
        }
    }

    var currentStep: PracticeStep? {
        guard case let .practising(index, _) = self.phase else { return nil }
        return self.steps[index]
    }

    var currentQuestion: SceneQuestion? {
        self.currentStep.map { self.scene.questions[$0.questionIndex] }
    }

    /// The 問句 on screen was missed, or got with help.
    var neededHelp: Bool {
        guard case let .practising(index, _) = self.phase else { return false }
        return self.wrongTries[index, default: 0] > 0 || self.hinted.contains(index)
    }

    /// 1-based position for the progress line.
    var position: (current: Int, total: Int)? {
        guard case let .practising(index, _) = self.phase else { return nil }
        return (index + 1, self.steps.count)
    }

    func answer(_ choiceId: String) {
        guard let choice = self.currentQuestion?.choices.first(where: { $0.id == choiceId }) else { return }
        self.settle(tried: choiceId, correct: choice.correct)
    }

    /// A reply said on a staged listening 問句. One that does not fit this
    /// trip counts as a try; its result shows and the traveller tries again.
    func reply(_ reply: StageReply) {
        let background = self.currentQuestion.flatMap { self.scene.stageStep($0.id)?.background }
        self.settle(tried: "reply:" + reply.id, correct: reply.fits)
        guard reply.fits, let background else { return }
        for name in reply.show ?? [] {
            let prop = PlacedProp(background: background, name: name)
            if !self.placed.contains(prop) { self.placed.append(prop) }
        }
    }

    /// What is on the counter at `stage`: its own props, then what earlier
    /// replies left there, as far as the photo has places for them.
    func props(at stage: StageStep) -> [String] {
        let own = stage.props ?? []
        let left = self.placed.filter { $0.background == stage.background && !own.contains($0.name) }.map(\.name)
        let room = self.scene.media.backdrop(stage.background).spots.count - own.count
        return own + left.prefix(max(0, room))
    }

    /// A machine run to its end. Restarting a machine is the view's business;
    /// only a finish reaches the session, once.
    func finish(_ outcome: MachineOutcome, fits: Bool) {
        self.settle(tried: "machine:\(outcome)", correct: fits)
    }

    /// Slow playback or the subtitle on the 問句 on screen. A review answered
    /// with either is not understood.
    func noteHint() {
        self.note { self.helped.insert($0) }
    }

    /// The meaning of the replies on a review. It says nothing about what the
    /// clerk asked, so it is a hint and the review still counts.
    func noteMeaning() {
        self.note()
    }

    /// Marks the 問句 on screen as hinted, unless it is already answered.
    private func note(_ also: (Int) -> Void = { _ in }) {
        guard case let .practising(index, phase) = self.phase, phase != .revealed(firstTry: true),
              phase != .revealed(firstTry: false)
        else { return }
        self.hinted.insert(index)
        also(index)
    }

    /// 「請再說一次」: another phrasing of the 問句 on screen, said the way
    /// staff would repeat it. A new one is marked heard. Nil when there is
    /// nothing else to say.
    func askAgain() -> SpokenLine? {
        guard let question = self.currentQuestion, let phrasing = self.rephrasing else { return nil }
        // Asking again is what one does in the shop: a hint, not a miss.
        self.note()
        self.store.update { book in
            book.questions[question.id, default: QuestionProgress()].usedPhrasingIds.insert(phrasing.id)
        }
        return phrasing.spoken
    }

    /// Whether asking would get an answer. A 問句 with one spoken phrasing
    /// besides the review's has none to give.
    var canAskAgain: Bool {
        self.rephrasing != nil
    }

    /// While a review is still ahead, the last unheard phrasing (the hardest,
    /// when it is unheard) is kept for it, and asking further repeats one
    /// already heard.
    private var rephrasing: Phrasing? {
        guard let step = self.currentStep, let question = self.currentQuestion else { return nil }
        let heard = self.store.book.progress(question.id).usedPhrasingIds.union([step.phrasing.id])
        let others = question.phrasings.filter { $0.spoken != nil && $0.id != step.phrasing.id }
        let ordered = others.filter { !$0.isHardest } + others.filter(\.isHardest)
        let unheard = ordered.filter { !heard.contains($0.id) }
        let spendable = self.reviewAhead(step, question: question) ? Array(unheard.dropLast()) : unheard
        return spendable.first ?? ordered.first { heard.contains($0.id) }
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

    private func settle(tried key: String, correct: Bool) {
        guard case let .practising(index, questionPhase) = self.phase,
              let question = self.currentQuestion
        else { return }
        let tried: Set<String>
        switch questionPhase {
        case .presenting: tried = []
        case let .answeredWrong(previous): tried = previous
        case .revealed: return
        }
        guard correct else {
            self.wrongTries[index, default: 0] += 1
            self.phase = .practising(step: index, .answeredWrong(tried: tried.union([key])))
            return
        }
        self.phase = .practising(step: index, .revealed(firstTry: tried.isEmpty))
        self.record(self.steps[index], question: question, nextStep: index + 1)
    }

    func next() {
        guard case let .practising(index, .revealed) = self.phase else { return }
        if index + 1 < self.steps.count {
            self.show(index + 1)
        } else {
            self.store.update {
                $0.cursors[self.scene.id] = nil
                $0.finishedScenes.insert(self.scene.id)
            }
            self.phase = .finished(self.summary())
            self.report(.scenePracticeComplete)
        }
    }

    /// Going over the missed ones is the end of the same pass, not another one.
    private func report(_ event: AnalyticsEvent) {
        if self.retrying == nil { self.track(event) }
    }

    private func summary() -> Summary {
        let pass = self.steps.indices.map { index in
            QuestionResult(
                question: self.scene.questions[self.steps[index].questionIndex],
                wrongTries: self.wrongTries[index] ?? 0,
                line: self.steps[index].phrasing.spoken,
                usedHint: self.hinted.contains(index)
            )
        }
        let all = self.retrying?.results.map { old in pass.first { $0.id == old.id } ?? old } ?? pass
        let score = SceneScore(understood: all.count { !$0.needsAnotherLook }, total: all.count)
        var before = self.retrying?.score?.understood
        if self.retrying == nil {
            let last = self.store.book.lastScores[self.scene.id]
            before = last?.total == score.total ? last?.understood : nil
            self.store.update { $0.lastScores[self.scene.id] = score }
        }
        let today = LocalDay(self.now(), calendar: self.calendar)
        let tomorrow = QuestionStage.awaitingReview(due: today.adding(days: 1, calendar: self.calendar))
        return Summary(
            results: all.filter(\.needsAnotherLook) + all.filter { !$0.needsAnotherLook },
            status: ScenePractice.status(self.scene, book: self.store.book, today: today),
            dueTomorrow: all.count { self.store.book.progress($0.id).stage == tomorrow },
            score: score,
            before: before,
            isRetry: self.retrying != nil
        )
    }

    private func show(_ index: Int) {
        self.phase = .practising(step: index, .presenting)
        // Leaving halfway through the missed ones is not a pass left halfway.
        guard self.retrying == nil else { return }
        let question = self.scene.questions[self.steps[index].questionIndex].id
        self.store.update { $0.cursors[self.scene.id] = question }
    }

    private func record(_ step: PracticeStep, question: SceneQuestion, nextStep: Int) {
        let today = LocalDay(self.now(), calendar: self.calendar)
        let following = nextStep < self.steps.count ? self.scene.questions[self.steps[nextStep].questionIndex].id : nil
        self.store.update { book in
            book.questions[question.id] = ScenePractice.completing(
                book.progress(question.id),
                step: step,
                understood: self.understood(nextStep - 1),
                today: today,
                calendar: self.calendar
            )
            if self.retrying == nil { book.cursors[self.scene.id] = following }
            book.lastSceneId = self.scene.id
        }
    }
}

extension SceneQuestion {
    /// The choices in the order one phrasing shows them. Content lists the
    /// correct one first more often than not.
    nonisolated func choices(for phrasing: PhrasingID) -> [SceneChoice] {
        mixed(self.choices, by: phrasing) { $0.id }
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
