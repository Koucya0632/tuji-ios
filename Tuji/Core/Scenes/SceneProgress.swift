// Where one account stands on each 問句, and what to practise next.
//
// A 問句 goes new → awaiting review (due the next local day) → reviewed, after
// two reviews understood in a row: the next day, then three days on. One not
// understood starts the two over, due the next day.
// It is kept apart from the word SRS on purpose (場面練習方案 §5): a 問句 is
// learnt when you understand it in the shop, not when a forgetting curve says so.
//
// Everything here is a pure function of the progress book, the content and a
// day, so the scheduling rules are tested without a store or a clock.

import Foundation

/// A calendar day on this device. Stored as `yyyy-MM-dd`, so a review due
/// "tomorrow" stays tomorrow when the phone changes time zone on landing.
nonisolated struct LocalDay: Hashable, Comparable, Codable, CustomStringConvertible {
    let year: Int
    let month: Int
    let day: Int

    init(year: Int, month: Int, day: Int) {
        self.year = year
        self.month = month
        self.day = day
    }

    init(_ date: Date, calendar: Calendar) {
        let parts = calendar.dateComponents([.year, .month, .day], from: date)
        self.init(year: parts.year ?? 0, month: parts.month ?? 0, day: parts.day ?? 0)
    }

    func adding(days: Int, calendar: Calendar) -> LocalDay {
        let start = calendar
            .date(from: DateComponents(year: self.year, month: self.month, day: self.day)) ?? .distantPast
        return LocalDay(calendar.date(byAdding: .day, value: days, to: start) ?? start, calendar: calendar)
    }

    /// Whole days from this day to `later`.
    func days(until later: LocalDay, calendar: Calendar) -> Int {
        func start(_ day: LocalDay) -> Date {
            calendar.date(from: DateComponents(year: day.year, month: day.month, day: day.day)) ?? .distantPast
        }
        return calendar.dateComponents([.day], from: start(self), to: start(later)).day ?? 0
    }

    static func < (lhs: LocalDay, rhs: LocalDay) -> Bool {
        (lhs.year, lhs.month, lhs.day) < (rhs.year, rhs.month, rhs.day)
    }

    var description: String {
        String(format: "%04d-%02d-%02d", self.year, self.month, self.day)
    }

    init(from decoder: any Decoder) throws {
        let raw = try decoder.singleValueContainer().decode(String.self)
        let parts = raw.split(separator: "-").compactMap { Int($0) }
        guard parts.count == 3 else {
            throw DecodingError.dataCorrupted(.init(codingPath: decoder.codingPath, debugDescription: "bad day \(raw)"))
        }
        self.init(year: parts[0], month: parts[1], day: parts[2])
    }

    func encode(to encoder: any Encoder) throws {
        var container = encoder.singleValueContainer()
        try container.encode(self.description)
    }
}

nonisolated enum QuestionStage: Hashable, Codable {
    case new
    case awaitingReview(due: LocalDay)
    case reviewed
}

nonisolated struct QuestionProgress: Hashable, Codable {
    var stage: QuestionStage = .new
    /// Every phrasing this account has practised, so a review prefers one not heard.
    var usedPhrasingIds: Set<PhrasingID> = []
    /// Reviews understood in a row.
    var passes = 0
}

extension QuestionProgress {
    /// A file from before `passes` has none: its reviews start from zero.
    nonisolated init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        try self.init(
            stage: c.decode(QuestionStage.self, forKey: .stage),
            usedPhrasingIds: c.decode(Set<PhrasingID>.self, forKey: .usedPhrasingIds),
            passes: c.decodeIfPresent(Int.self, forKey: .passes) ?? 0
        )
    }
}

/// How many of a pass's listening 問句 were understood the first time.
nonisolated struct SceneScore: Hashable, Codable {
    let understood: Int
    let total: Int
}

/// One account's whole 場面練習 record: the file `SceneProgressStore` keeps.
nonisolated struct SceneProgressBook: Hashable, Codable {
    var questions: [SceneQuestionID: QuestionProgress] = [:]
    /// The question to open next. Set as a question is shown, so quitting
    /// mid-scene comes back to it, also after the scene is revised.
    var cursors: [SceneID: SceneQuestionID] = [:]
    /// The same from a file that still counted questions, until
    /// `adoptLegacyCursors`. Never written back.
    private(set) var legacyCursors: [SceneID: Int] = [:]
    /// The scene last answered in, for 今天's card once every scene is done.
    var lastSceneId: SceneID?
    /// Scenes whose practice reached the done page at least once. 走一遍 opens
    /// from the scene page only for these; it never changes the rest of the book.
    var finishedScenes: Set<SceneID> = []
    /// How the last full pass through each scene went, for 「上次」 on the next.
    var lastScores: [SceneID: SceneScore] = [:]

    func progress(_ id: SceneQuestionID) -> QuestionProgress {
        self.questions[id] ?? QuestionProgress()
    }
}

extension SceneProgressBook {
    private nonisolated enum CodingKeys: String, CodingKey {
        case questions, lastSceneId, finishedScenes, lastScores
        case cursors = "resumeAt"
        case legacyCursors = "cursors"
    }

    /// A file from before `finishedScenes` has none: no scene counts as
    /// finished. One from before `lastScores` has no 「上次」 to show. One from
    /// before `resumeAt` has numbers under `cursors`.
    nonisolated init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        try self.init(
            questions: c.decode([SceneQuestionID: QuestionProgress].self, forKey: .questions),
            cursors: c.decodeIfPresent([SceneID: SceneQuestionID].self, forKey: .cursors) ?? [:],
            legacyCursors: c.decodeIfPresent([SceneID: Int].self, forKey: .legacyCursors) ?? [:],
            lastSceneId: c.decodeIfPresent(SceneID.self, forKey: .lastSceneId),
            finishedScenes: c.decodeIfPresent(Set<SceneID>.self, forKey: .finishedScenes) ?? [],
            lastScores: c.decodeIfPresent([SceneID: SceneScore].self, forKey: .lastScores) ?? [:]
        )
    }

    nonisolated func encode(to encoder: any Encoder) throws {
        var c = encoder.container(keyedBy: CodingKeys.self)
        try c.encode(self.questions, forKey: .questions)
        try c.encode(self.cursors, forKey: .cursors)
        // An older build reads a file without `cursors` as no progress at all.
        try c.encode([SceneID: Int](), forKey: .legacyCursors)
        try c.encodeIfPresent(self.lastSceneId, forKey: .lastSceneId)
        try c.encode(self.finishedScenes, forKey: .finishedScenes)
        try c.encode(self.lastScores, forKey: .lastScores)
    }

    /// Turn numbered cursors into the questions they pointed at. One with no
    /// question is dropped, and one saved by id since then wins.
    nonisolated mutating func adoptLegacyCursors(_ question: (SceneID, Int) -> SceneQuestionID?) {
        for (scene, index) in self.legacyCursors where self.cursors[scene] == nil {
            self.cursors[scene] = question(scene, index)
        }
        self.legacyCursors = [:]
    }
}

nonisolated enum PracticeMode: Hashable {
    /// Never practised. The clear phrasing, with slow playback and a transcript.
    case first
    /// Due today. Another phrasing: a clear one first, the hardest last.
    case review
    /// Nothing owed today; practised again without moving its stage.
    case rehearsal
}

nonisolated struct PracticeStep: Hashable {
    let questionIndex: Int
    let mode: PracticeMode
    let phrasing: Phrasing
}

/// What the scene list and the scene page say about a scene.
nonisolated enum SceneStatus: Hashable {
    case notStarted
    case inProgress(practised: Int, total: Int)
    case reviewDue(count: Int)
    /// Every question practised, the earliest review still ahead.
    case reviewLater(due: LocalDay)
    case complete
}

nonisolated enum ScenePractice {
    /// Reviews understood in a row that finish a 問句.
    static let passesNeeded = 2
    /// Days from a review understood to the next one.
    static let daysAfterPass = 3

    static func mode(for progress: QuestionProgress, today: LocalDay) -> PracticeMode {
        switch progress.stage {
        case .new: .first
        case let .awaitingReview(due) where due <= today: .review
        case .awaitingReview, .reviewed: .rehearsal
        }
    }

    /// First practice takes the `first` phrasing. The first review
    /// takes a clear review phrasing and the last one the fast phrasing with
    /// ambience; each prefers one this account has not heard, and repeats one
    /// rather than spend the other's. A rehearsal before the review is due
    /// repeats the first phrasing, so it does not spend tomorrow's.
    static func phrasing(for question: SceneQuestion, progress: QuestionProgress, mode: PracticeMode) -> Phrasing? {
        let first = question.firstPhrasing
        switch (mode, progress.stage) {
        case (.first, _), (.rehearsal, .new), (.rehearsal, .awaitingReview):
            return first
        case (.review, _):
            let reviews = question.phrasings.filter { $0.role == .review }
            let last = progress.passes + 1 >= self.passesNeeded
            let level = reviews.filter { $0.isHardest == last }
            let pool = level.isEmpty ? reviews : level
            return pool.first { !progress.usedPhrasingIds.contains($0.id) } ?? pool.first ?? first
        case (.rehearsal, .reviewed):
            let reviews = question.phrasings
                .filter { $0.role == .review }
                .enumerated()
                .sorted { ($0.element.isHardest ? 0 : 1, $0.offset) < ($1.element.isHardest ? 0 : 1, $1.offset) }
                .map(\.element)
            return reviews.first { !progress.usedPhrasingIds.contains($0.id) } ?? reviews.first ?? first
        }
    }

    /// One step for each of `questions`, in that order.
    static func steps(
        _ scene: PracticeScene,
        questions: [SceneQuestionID],
        book: SceneProgressBook,
        today: LocalDay
    )
        -> [PracticeStep]
    {
        questions.compactMap { id in
            guard let index = scene.questions.firstIndex(where: { $0.id == id }) else { return nil }
            let progress = book.progress(id)
            let mode = self.mode(for: progress, today: today)
            guard let phrasing = self.phrasing(for: scene.questions[index], progress: progress, mode: mode)
            else { return nil }
            return PracticeStep(questionIndex: index, mode: mode, phrasing: phrasing)
        }
    }

    /// The questions to practise now, starting from the scene's cursor and
    /// wrapping around. Only what is owed today (new or due) when anything is;
    /// otherwise the whole scene as a rehearsal.
    static func plan(
        _ scene: PracticeScene,
        book: SceneProgressBook,
        today: LocalDay,
        route: StageRoute? = nil
    )
        -> [PracticeStep]
    {
        let questions = route?.questions ?? scene.questions.map(\.id)
        let all = self.steps(scene, questions: questions, book: book, today: today)
        let owed = all.filter { $0.mode != .rehearsal }
        let steps = owed.isEmpty ? all : owed
        let cursor = book.cursors[scene.id].flatMap { id in scene.questions.firstIndex { $0.id == id } }
        let start: Int = if let cursor {
            route == nil
                ? steps.firstIndex { $0.questionIndex >= cursor } ?? 0
                : steps.firstIndex { $0.questionIndex == cursor } ?? 0
        } else {
            0
        }
        return Array(steps[start...] + steps[..<start])
    }

    /// The progress after `step` is answered. `understood`: right the first
    /// time, without the subtitle or slow playback. Only a review asks for it.
    static func completing(
        _ progress: QuestionProgress,
        step: PracticeStep,
        understood: Bool,
        today: LocalDay,
        calendar: Calendar
    )
        -> QuestionProgress
    {
        var next = progress
        next.usedPhrasingIds.insert(step.phrasing.id)
        switch step.mode {
        case .first: next.stage = .awaitingReview(due: today.adding(days: 1, calendar: calendar))
        case .review:
            next.passes = understood ? progress.passes + 1 : 0
            next.stage = next.passes >= self.passesNeeded
                ? .reviewed
                : .awaitingReview(due: today.adding(
                    days: understood ? self.daysAfterPass : 1,
                    calendar: calendar
                ))
        case .rehearsal: break
        }
        return next
    }

    static func status(_ scene: PracticeScene, book: SceneProgressBook, today: LocalDay) -> SceneStatus {
        let stages = scene.counted(in: book).map { book.progress($0.id).stage }
        let fresh = stages.count(where: { $0 == .new })
        let dues = stages.compactMap { stage -> LocalDay? in
            if case let .awaitingReview(due) = stage { return due }
            return nil
        }
        let dueNow = dues.count(where: { $0 <= today })
        if fresh == stages.count { return .notStarted }
        if dueNow > 0 { return .reviewDue(count: dueNow) }
        if fresh > 0 { return .inProgress(practised: stages.count - fresh, total: stages.count) }
        if let next = dues.min() { return .reviewLater(due: next) }
        return .complete
    }
}

extension PracticeScene {
    /// The 問句 a scene's standing is measured on: its default trip, plus any
    /// other 問句 already practised. A route never taken does not hold the
    /// scene open.
    nonisolated func counted(in book: SceneProgressBook) -> [SceneQuestion] {
        guard let route = self.stage?.defaultRoute else { return self.questions }
        let core = Set(route.questions)
        return self.questions.filter { core.contains($0.id) || book.progress($0.id).stage != .new }
    }
}

extension ScenePractice {
    /// The trip the scene page starts: one with a 問句 due today, so a review
    /// meets its own premise again, else the default trip.
    static func suggestedRoute(_ scene: PracticeScene, book: SceneProgressBook, today: LocalDay) -> StageRoute? {
        guard let stage = scene.stage else { return nil }
        let due = stage.routes.first { route in
            route.questions.contains { id in
                self.mode(for: book.progress(id), today: today) == .review
            }
        }
        return due ?? stage.defaultRoute
    }
}
