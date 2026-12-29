// 場面練習's scheduling, phrasing choice, per-account progress and resume.

import Foundation
import Testing
@testable import Tuji

private nonisolated enum Fixture {
    /// UTC+8, so "the next local day" is checked against a real offset.
    static let calendar: Calendar = {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(secondsFromGMT: 8 * 3600) ?? .current
        return calendar
    }()

    static func date(_ year: Int, _ month: Int, _ day: Int, _ hour: Int, _ minute: Int = 0) -> Date {
        self.calendar
            .date(from: DateComponents(year: year, month: month, day: day, hour: hour, minute: minute)) ?? .distantPast
    }

    static func phrasing(_ id: String, role: String, speed: String = "normal", ambience: Bool = false) -> String {
        """
        {"id":"\(id)","role":"\(role)","speaker":"clerk","text":"温めますか？","voice":"Aoede",
         "speed":"\(speed)","ambience":\(ambience),"screen":null,"audio":"\(id).mp3"}
        """
    }

    /// `extra`: with the two plain review phrasings beside the hardest.
    static func question(_ id: String, extra: Bool = true) -> String {
        let phrasings = [
            self.phrasing("\(id).p1", role: "first"),
            extra ? self.phrasing("\(id).p2", role: "review") : nil,
            self.phrasing("\(id).p3", role: "review", speed: "fast", ambience: true),
            extra ? self.phrasing("\(id).p4", role: "review") : nil
        ]
        return """
        {"id":"\(id)","kind":"listening",
         "goal":{"zh-Hant":"g","zh-Hans":"g","en":"g"},
         "phrasings":[\(phrasings.compactMap(\.self).joined(separator: ","))],
         "choices":[
           {"id":"a","text":{"zh-Hant":"a","zh-Hans":"a","en":"a"},"correct":true},
           {"id":"b","text":{"zh-Hant":"b","zh-Hans":"b","en":"b"},"correct":false},
           {"id":"c","text":{"zh-Hant":"c","zh-Hans":"c","en":"c"},"correct":false}
         ],
         "response":{"text":"お願いします","audio":null,"voice":null},
         "explanation":{"zh-Hant":"e","zh-Hans":"e","en":"e"},
         "wordIds":[]}
        """
    }

    static let scene = scene(["s.q0", "s.q1", "s.q2"])

    static func scene(_ questions: [String], revision: Int = 1, extra: Bool = true) -> PracticeScene {
        let json = """
        {"schemaVersion":3,"id":"s","revision":\(revision),"destination":"japan",
         "audience":{"primary":"travel"},"access":"free",
         "title":{"zh-Hant":"t\(revision)","zh-Hans":"t","en":"t"},
         "summary":{"zh-Hant":"s","zh-Hans":"s","en":"s"},
         "questions":[\(questions.map { self.question($0, extra: extra) }.joined(separator: ","))]}
        """
        do {
            return try JSONDecoder().decode(PracticeScene.self, from: Data(json.utf8))
        } catch {
            preconditionFailure("fixture scene does not decode: \(error)")
        }
    }

    static func temporaryDirectory() -> URL {
        FileManager.default.temporaryDirectory.appendingPathComponent(
            "scene-tests-\(UUID().uuidString)",
            isDirectory: true
        )
    }
}

struct ScenePhrasingSelectionTests {
    private let question = Fixture.scene.questions[0]

    @Test
    func firstPracticeUsesTheFirstPhrasing() {
        let picked = ScenePractice.phrasing(for: self.question, progress: QuestionProgress(), mode: .first)
        #expect(picked?.id.rawValue == "s.q0.p1")
    }

    @Test
    func theFirstReviewIsClearAndTheLastIsFastWithAmbience() {
        var progress = QuestionProgress(
            stage: .awaitingReview(due: LocalDay(year: 2026, month: 11, day: 9)),
            usedPhrasingIds: [PhrasingID(rawValue: "s.q0.p1")]
        )
        #expect(ScenePractice.phrasing(for: self.question, progress: progress, mode: .review)?.id.rawValue == "s.q0.p2")
        progress.passes = 1
        #expect(ScenePractice.phrasing(for: self.question, progress: progress, mode: .review)?.id.rawValue == "s.q0.p3")
    }

    @Test
    func aReviewPrefersAnUnheardPhrasingButNeverSpendsTheHardestEarly() {
        var progress = QuestionProgress(stage: .awaitingReview(due: LocalDay(year: 2026, month: 11, day: 9)))
        progress.usedPhrasingIds = Set(["s.q0.p1", "s.q0.p2"].map(PhrasingID.init(rawValue:)))
        #expect(ScenePractice.phrasing(for: self.question, progress: progress, mode: .review)?.id.rawValue == "s.q0.p4")
        progress.usedPhrasingIds.insert(PhrasingID(rawValue: "s.q0.p4"))
        #expect(ScenePractice.phrasing(for: self.question, progress: progress, mode: .review)?.id.rawValue == "s.q0.p2")
    }

    @Test
    func rehearsingBeforeTheReviewIsDueDoesNotSpendAReviewPhrasing() {
        let progress = QuestionProgress(stage: .awaitingReview(due: LocalDay(year: 2026, month: 11, day: 9)))
        #expect(ScenePractice.phrasing(for: self.question, progress: progress, mode: .rehearsal)?.id
            .rawValue == "s.q0.p1")
    }
}

struct SceneSchedulingTests {
    private let calendar = Fixture.calendar

    @Test
    func aReviewIsDueOnTheNextLocalDayNotTwentyFourHoursLater() throws {
        let lateNight = Fixture.date(2026, 11, 8, 23, 50)
        let today = LocalDay(lateNight, calendar: self.calendar)
        let step = try #require(ScenePractice.plan(Fixture.scene, book: SceneProgressBook(), today: today).first)

        let after = ScenePractice.completing(
            QuestionProgress(),
            step: step,
            understood: false,
            today: today,
            calendar: self.calendar
        )

        #expect(after.stage == .awaitingReview(due: LocalDay(year: 2026, month: 11, day: 9)))
        #expect(after.usedPhrasingIds == [step.phrasing.id])
        #expect(ScenePractice.mode(for: after, today: today) == .rehearsal)
        let tenMinutesLater = LocalDay(Fixture.date(2026, 11, 9, 0, 0), calendar: self.calendar)
        #expect(ScenePractice.mode(for: after, today: tenMinutesLater) == .review)
    }

    @Test
    func theNextDayRollsOverMonthAndYearEnds() {
        #expect(LocalDay(year: 2026, month: 1, day: 31).adding(days: 1, calendar: self.calendar) == LocalDay(
            year: 2026,
            month: 2,
            day: 1
        ))
        #expect(LocalDay(year: 2026, month: 12, day: 31).adding(days: 1, calendar: self.calendar) == LocalDay(
            year: 2027,
            month: 1,
            day: 1
        ))
    }

    @Test
    func anOverdueReviewIsStillDue() {
        let progress = QuestionProgress(stage: .awaitingReview(due: LocalDay(year: 2026, month: 11, day: 9)))
        #expect(ScenePractice.mode(for: progress, today: LocalDay(year: 2026, month: 11, day: 20)) == .review)
    }

    @Test
    func twoReviewsUnderstoodInARowFinishAQuestionAndAMissStartsOver() throws {
        let nov9 = LocalDay(year: 2026, month: 11, day: 9)
        let phrasing = try #require(Fixture.scene.questions[0].phrasing(PhrasingID(rawValue: "s.q0.p2")))
        let step = PracticeStep(questionIndex: 0, mode: .review, phrasing: phrasing)
        func review(_ progress: QuestionProgress, understood: Bool) -> QuestionProgress {
            ScenePractice.completing(
                progress,
                step: step,
                understood: understood,
                today: nov9,
                calendar: self.calendar
            )
        }
        let due = QuestionProgress(stage: .awaitingReview(due: nov9))

        let once = review(due, understood: true)
        #expect(once.stage == .awaitingReview(due: LocalDay(year: 2026, month: 11, day: 12)))
        #expect(once.passes == 1)
        #expect(review(once, understood: true).stage == .reviewed)

        let missed = review(once, understood: false)
        #expect(missed.stage == .awaitingReview(due: LocalDay(year: 2026, month: 11, day: 10)))
        #expect(missed.passes == 0)
        #expect(review(missed, understood: true).stage != .reviewed)
    }

    @Test
    func daysUntilCountsCalendarDays() {
        let dec30 = LocalDay(year: 2026, month: 12, day: 30)
        #expect(dec30.days(until: LocalDay(year: 2027, month: 1, day: 2), calendar: self.calendar) == 3)
        #expect(dec30.days(until: dec30, calendar: self.calendar) == 0)
    }

    @Test
    func thePlanHoldsOnlyWhatIsOwedAndStartsAtTheCursor() {
        let today = LocalDay(year: 2026, month: 11, day: 9)
        var book = SceneProgressBook()
        book.questions[SceneQuestionID(rawValue: "s.q0")] = QuestionProgress(stage: .awaitingReview(due: LocalDay(
            year: 2026,
            month: 11,
            day: 10
        )))
        book.cursors[SceneID(rawValue: "s")] = SceneQuestionID(rawValue: "s.q2")

        let plan = ScenePractice.plan(Fixture.scene, book: book, today: today)

        #expect(plan.map(\.questionIndex) == [2, 1])
        #expect(plan.allSatisfy { $0.mode == .first })
    }

    @Test
    func aQuestionInsertedBeforeTheCursorDoesNotMoveIt() {
        var book = SceneProgressBook()
        book.questions[SceneQuestionID(rawValue: "s.q0")] = QuestionProgress(stage: .reviewed)
        book.cursors[SceneID(rawValue: "s")] = SceneQuestionID(rawValue: "s.q1")
        let revised = Fixture.scene(["s.new", "s.q0", "s.q1", "s.q2"], revision: 2)

        let plan = ScenePractice.plan(revised, book: book, today: LocalDay(year: 2026, month: 11, day: 9))

        #expect(plan.map { revised.questions[$0.questionIndex].id.rawValue } == ["s.q1", "s.q2", "s.new"])
        #expect(revised.resumeNumber(in: book) == 3)
    }

    @Test
    func aCursorOnARemovedQuestionStartsFromTheFirstOwed() {
        var book = SceneProgressBook()
        book.questions[SceneQuestionID(rawValue: "s.q0")] = QuestionProgress(stage: .reviewed)
        book.cursors[SceneID(rawValue: "s")] = SceneQuestionID(rawValue: "s.q1")
        let revised = Fixture.scene(["s.q0", "s.q2", "s.q3"], revision: 2)

        let plan = ScenePractice.plan(revised, book: book, today: LocalDay(year: 2026, month: 11, day: 9))

        #expect(plan.map { revised.questions[$0.questionIndex].id.rawValue } == ["s.q2", "s.q3"])
        #expect(revised.resumeNumber(in: book) == 2)
    }

    @Test
    func revisingASceneKeepsProgressAndOnlyNewQuestionsAreUnpractised() {
        let today = LocalDay(year: 2026, month: 11, day: 9)
        var book = SceneProgressBook()
        for question in Fixture.scene.questions {
            book.questions[question.id] = QuestionProgress(stage: .reviewed)
        }
        let revised = Fixture.scene(["s.q0", "s.new", "s.q1", "s.q2"], revision: 2)

        #expect(ScenePractice.status(revised, book: book, today: today) == .inProgress(practised: 3, total: 4))
        let plan = ScenePractice.plan(revised, book: book, today: today)
        #expect(plan.map { revised.questions[$0.questionIndex].id.rawValue } == ["s.new"])
        #expect(plan.map(\.mode) == [.first])
    }

    @Test
    func withNothingOwedTheWholeSceneIsARehearsal() {
        var book = SceneProgressBook()
        for question in Fixture.scene.questions {
            book.questions[question.id] = QuestionProgress(stage: .reviewed)
        }
        let plan = ScenePractice.plan(Fixture.scene, book: book, today: LocalDay(year: 2026, month: 11, day: 9))
        #expect(plan.map(\.questionIndex) == [0, 1, 2])
        #expect(plan.allSatisfy { $0.mode == .rehearsal })
    }

    @Test
    func theStatusSaysWhatTheSceneListShows() {
        let today = LocalDay(year: 2026, month: 11, day: 9)
        let tomorrow = LocalDay(year: 2026, month: 11, day: 10)
        let ids = Fixture.scene.questions.map(\.id)
        var book = SceneProgressBook()
        #expect(ScenePractice.status(Fixture.scene, book: book, today: today) == .notStarted)

        book.questions[ids[0]] = QuestionProgress(stage: .awaitingReview(due: tomorrow))
        #expect(ScenePractice.status(Fixture.scene, book: book, today: today) == .inProgress(practised: 1, total: 3))

        book.questions[ids[1]] = QuestionProgress(stage: .awaitingReview(due: tomorrow))
        book.questions[ids[2]] = QuestionProgress(stage: .reviewed)
        #expect(ScenePractice.status(Fixture.scene, book: book, today: today) == .reviewLater(due: tomorrow))
        #expect(ScenePractice.status(Fixture.scene, book: book, today: tomorrow) == .reviewDue(count: 2))

        book.questions[ids[0]] = QuestionProgress(stage: .reviewed)
        book.questions[ids[1]] = QuestionProgress(stage: .reviewed)
        #expect(ScenePractice.status(Fixture.scene, book: book, today: tomorrow) == .complete)
    }
}

@MainActor
struct SceneProgressStoreTests {
    private let alice = UUID()
    private let bob = UUID()

    @Test
    func progressSurvivesARelaunch() {
        let directory = Fixture.temporaryDirectory()
        defer { try? FileManager.default.removeItem(at: directory) }
        let store = SceneProgressStore(directory: directory)
        store.use(account: self.alice)
        let progress = QuestionProgress(
            stage: .awaitingReview(due: LocalDay(year: 2026, month: 11, day: 9)),
            usedPhrasingIds: [PhrasingID(rawValue: "s.q0.p1")]
        )
        store.update {
            $0.questions[SceneQuestionID(rawValue: "s.q0")] = progress
            $0.cursors[SceneID(rawValue: "s")] = SceneQuestionID(rawValue: "s.q1")
        }

        let relaunched = SceneProgressStore(directory: directory)
        relaunched.use(account: self.alice)

        #expect(relaunched.book.progress(SceneQuestionID(rawValue: "s.q0")) == progress)
        #expect(relaunched.book.cursors[SceneID(rawValue: "s")] == SceneQuestionID(rawValue: "s.q1"))
    }

    /// `file` as `account`'s book, the way an app from before wrote it.
    private func write(_ file: String, to directory: URL) throws {
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        try Data(file.utf8).write(to: directory.appendingPathComponent(self.alice.uuidString.lowercased() + ".json"))
    }

    @Test
    func anOldIndexCursorBecomesTheQuestionItPointedAt() throws {
        let directory = Fixture.temporaryDirectory()
        defer { try? FileManager.default.removeItem(at: directory) }
        try self.write(#"{"questions":{},"cursors":{"konbini-checkout":2}}"#, to: directory)
        let konbini = SceneID(rawValue: "konbini-checkout")
        let third = try #require(SceneCatalog.bundled.scene(konbini)).questions[2].id

        let store = SceneProgressStore(directory: directory)
        store.use(account: self.alice)
        #expect(store.book.cursors == [konbini: third])
        store.update { $0.lastSceneId = konbini }

        let relaunched = SceneProgressStore(directory: directory)
        relaunched.use(account: self.alice)
        #expect(relaunched.book == store.book)
        #expect(relaunched.book.cursors == [konbini: third])
    }

    @Test
    func anOldCursorPastTheEndIsDropped() throws {
        let directory = Fixture.temporaryDirectory()
        defer { try? FileManager.default.removeItem(at: directory) }
        try self.write(
            #"{"questions":{},"cursors":{"konbini-checkout":99,"never-heard-of-it":0}}"#,
            to: directory
        )
        let store = SceneProgressStore(directory: directory)
        store.use(account: self.alice)
        #expect(store.book.cursors.isEmpty)
    }

    @Test
    func anAppFromBeforeCanStillReadTheBook() throws {
        var book = SceneProgressBook()
        book.cursors[SceneID(rawValue: "s")] = SceneQuestionID(rawValue: "s.q1")
        let written = try #require(JSONSerialization.jsonObject(with: JSONEncoder().encode(book)) as? [String: Any])
        // It throws the whole book away when `cursors` is missing or is not numbers.
        #expect((written["cursors"] as? [String: Int]) == [:])
    }

    @Test
    func oldBookWithoutFinishedScenesDecodes() throws {
        let data = Data(#"{"questions":{},"cursors":{}}"#.utf8)
        #expect(try JSONDecoder().decode(SceneProgressBook.self, from: data).finishedScenes.isEmpty)
    }

    @Test
    func finishedScenesSurviveAnEncodeAndDecode() throws {
        var book = SceneProgressBook()
        book.finishedScenes = [SceneID(rawValue: "s")]
        #expect(try JSONDecoder().decode(SceneProgressBook.self, from: JSONEncoder().encode(book)) == book)
    }

    @Test
    func aFileFromBeforePassesStillReads() throws {
        let id = SceneQuestionID(rawValue: "s.q0")
        var book = SceneProgressBook()
        book.questions[id] = QuestionProgress(stage: .reviewed, usedPhrasingIds: [PhrasingID(rawValue: "s.q0.p1")])
        let written = try #require(String(bytes: JSONEncoder().encode(book), encoding: .utf8))
        let old = written.replacing(/,?"passes":0,?/) { match in
            match.output.hasPrefix(",") && match.output.hasSuffix(",") ? "," : ""
        }
        #expect(!old.contains("passes"))
        #expect(try JSONDecoder().decode(SceneProgressBook.self, from: Data(old.utf8)) == book)
    }

    @Test
    func eachAccountKeepsItsOwnProgressAcrossSignOutAndBack() {
        let directory = Fixture.temporaryDirectory()
        defer { try? FileManager.default.removeItem(at: directory) }
        let store = SceneProgressStore(directory: directory)
        let question = SceneQuestionID(rawValue: "s.q0")

        store.use(account: self.alice)
        store.update { $0.questions[question] = QuestionProgress(stage: .reviewed) }
        store.reset()
        #expect(store.book == SceneProgressBook())

        store.use(account: self.bob)
        #expect(store.book.progress(question).stage == .new)
        store.update { $0.cursors[SceneID(rawValue: "s")] = question }
        store.reset()

        store.use(account: self.alice)
        #expect(store.book.progress(question).stage == .reviewed)
        #expect(store.book.cursors.isEmpty)
    }

    @Test
    func nothingIsWrittenWithoutAnAccount() {
        let directory = Fixture.temporaryDirectory()
        defer { try? FileManager.default.removeItem(at: directory) }
        let store = SceneProgressStore(directory: directory)
        store.update { $0.cursors[SceneID(rawValue: "s")] = SceneQuestionID(rawValue: "s.q1") }
        #expect(store.book.cursors.isEmpty)
        #expect(!FileManager.default.fileExists(atPath: directory.path))
    }
}

@MainActor
struct ScenePracticeSessionTests {
    private func store() -> (SceneProgressStore, URL) {
        let directory = Fixture.temporaryDirectory()
        let store = SceneProgressStore(directory: directory)
        store.use(account: UUID())
        return (store, directory)
    }

    private let evening = { Fixture.date(2026, 11, 8, 20) }

    @Test
    func aWrongAnswerKeepsTheQuestionOpenUntilTheRightOne() {
        let (store, directory) = self.store()
        defer { try? FileManager.default.removeItem(at: directory) }
        let session = ScenePracticeSession(
            scene: Fixture.scene,
            store: store,
            now: self.evening,
            calendar: Fixture.calendar
        )

        session.answer("b")
        #expect(session.phase == .practising(step: 0, .answeredWrong(tried: ["b"])))
        session.answer("c")
        #expect(session.phase == .practising(step: 0, .answeredWrong(tried: ["b", "c"])))
        #expect(store.book.progress(SceneQuestionID(rawValue: "s.q0")).stage == .new)

        session.answer("a")
        #expect(session.phase == .practising(step: 0, .revealed(firstTry: false)))
        #expect(store.book.progress(SceneQuestionID(rawValue: "s.q0")).stage == .awaitingReview(due: LocalDay(
            year: 2026,
            month: 11,
            day: 9
        )))
    }

    @Test
    func quittingMidSceneResumesAtTheSameQuestion() {
        let (store, directory) = self.store()
        defer { try? FileManager.default.removeItem(at: directory) }
        let first = ScenePracticeSession(
            scene: Fixture.scene,
            store: store,
            now: self.evening,
            calendar: Fixture.calendar
        )
        first.answer("a")
        first.next()
        first.answer("b")
        #expect(first.currentStep?.questionIndex == 1)

        let resumed = ScenePracticeSession(
            scene: Fixture.scene,
            store: store,
            now: self.evening,
            calendar: Fixture.calendar
        )

        #expect(resumed.currentStep?.questionIndex == 1)
        #expect(resumed.steps.map(\.questionIndex) == [1, 2])
    }

    @Test
    func resumingTheNextDayFinishesTheRestBeforeReviewing() {
        let (store, directory) = self.store()
        defer { try? FileManager.default.removeItem(at: directory) }
        let first = ScenePracticeSession(
            scene: Fixture.scene,
            store: store,
            now: self.evening,
            calendar: Fixture.calendar
        )
        first.answer("a")
        first.next()

        let nextDay = ScenePracticeSession(
            scene: Fixture.scene,
            store: store,
            now: { Fixture.date(2026, 11, 9, 9) },
            calendar: Fixture.calendar
        )

        #expect(nextDay.steps.map(\.questionIndex) == [1, 2, 0])
        #expect(nextDay.steps.map(\.mode) == [.first, .first, .review])
        #expect(nextDay.steps[2].phrasing.id.rawValue == "s.q0.p2")
    }

    @Test
    func reachingTheDonePageMarksTheSceneFinished() {
        let (store, directory) = self.store()
        defer { try? FileManager.default.removeItem(at: directory) }
        let session = ScenePracticeSession(
            scene: Fixture.scene,
            store: store,
            now: self.evening,
            calendar: Fixture.calendar
        )
        for _ in Fixture.scene.questions {
            session.answer("a")
            session.next()
        }
        #expect(store.book.finishedScenes.contains(SceneID(rawValue: "s")))
    }

    @Test
    func quittingMidwayDoesNotMarkIt() {
        let (store, directory) = self.store()
        defer { try? FileManager.default.removeItem(at: directory) }
        let session = ScenePracticeSession(
            scene: Fixture.scene,
            store: store,
            now: self.evening,
            calendar: Fixture.calendar
        )
        session.answer("a")
        session.next()
        #expect(store.book.finishedScenes.isEmpty)
    }

    @Test
    func finishingTheSceneClearsTheCursorAndSchedulesTomorrow() {
        let (store, directory) = self.store()
        defer { try? FileManager.default.removeItem(at: directory) }
        let session = ScenePracticeSession(
            scene: Fixture.scene,
            store: store,
            now: self.evening,
            calendar: Fixture.calendar
        )
        for (index, _) in Fixture.scene.questions.enumerated() {
            if index == 1 { session.answer("b") }
            session.answer("a")
            session.next()
        }

        #expect(session.phase == .finished(.init(
            results: [1, 0, 2].map { index in
                .init(
                    question: Fixture.scene.questions[index],
                    wrongTries: index == 1 ? 1 : 0,
                    line: Fixture.scene.questions[index].firstPhrasing?.spoken
                )
            },
            status: .reviewLater(due: LocalDay(year: 2026, month: 11, day: 9)),
            dueTomorrow: 3,
            score: SceneScore(understood: 2, total: 3)
        )))
        #expect(store.book.cursors[SceneID(rawValue: "s")] == nil)
        #expect(store.book.lastSceneId == SceneID(rawValue: "s"))
    }
}

/// The 練完 page's score, and going over only the missed 問句.
@MainActor
struct SceneRetryTests {
    private let id = SceneID(rawValue: "s")

    private func session(
        _ store: SceneProgressStore,
        day: Int = 8,
        retrying: ScenePracticeSession.Summary? = nil
    )
        -> ScenePracticeSession
    {
        ScenePracticeSession(
            scene: Fixture.scene,
            store: store,
            retrying: retrying,
            now: { Fixture.date(2026, 11, day, 20) },
            calendar: Fixture.calendar
        )
    }

    /// Runs `session` to its end, missing the 問句 in `missed` once.
    private func finish(
        _ session: ScenePracticeSession,
        missing missed: Set<String> = []
    ) throws
        -> ScenePracticeSession.Summary
    {
        while let question = session.currentQuestion {
            if missed.contains(question.id.rawValue) { session.answer("b") }
            session.answer("a")
            session.next()
        }
        guard case let .finished(summary) = session.phase else {
            throw CocoaError(.featureUnsupported)
        }
        return summary
    }

    private func withStore(_ body: (SceneProgressStore) throws -> Void) rethrows {
        let directory = Fixture.temporaryDirectory()
        defer { try? FileManager.default.removeItem(at: directory) }
        let store = SceneProgressStore(directory: directory)
        store.use(account: UUID())
        try body(store)
    }

    @Test
    func onlyTheMissedAreGoneOverAndTheScoreCountsThemIn() throws {
        try self.withStore { store in
            let first = try self.finish(self.session(store), missing: ["s.q0", "s.q2"])
            #expect(first.score == SceneScore(understood: 1, total: 3))
            #expect(first.before == nil)
            // Understood or not, each comes back the next day.
            #expect(first.dueTomorrow == 3)

            let retry = self.session(store, retrying: first)
            #expect(retry.steps.map(\.questionIndex) == [0, 2])
            let second = try self.finish(retry, missing: ["s.q2"])
            #expect(second.isRetry)
            #expect(second.score == SceneScore(understood: 2, total: 3))
            #expect(second.before == 1)
            #expect(second.results.map(\.id.rawValue) == ["s.q2", "s.q0", "s.q1"])

            let third = try self.finish(self.session(store, retrying: second))
            #expect(third.score == SceneScore(understood: 3, total: 3))
            #expect(third.results.filter(\.canRetry).isEmpty)
        }
    }

    @Test
    func theScoreIsOutOfEveryQuestionMachinesToo() throws {
        try self.withStore { store in
            let scene = try SceneCatalog.decode(SceneID(rawValue: "konbini-checkout"), bundle: .main)
            let session = ScenePracticeSession(scene: scene, store: store)
            let total = try #require(session.position?.total)
            while let question = session.currentQuestion {
                if question.kind == .screen { session.finish(.paid(.cash, change: 0), fits: false) }
                session.answer(question.correctChoice?.id ?? "")
                session.next()
            }
            guard case let .finished(summary) = session.phase else { throw CocoaError(.featureUnsupported) }
            #expect(summary.score == SceneScore(understood: total - 1, total: total))
            #expect(summary.results.first?.question.kind == .screen)
        }
    }

    @Test
    func goingOverThemLeavesTheReviewWhereItWas() throws {
        try self.withStore { store in
            let first = try self.finish(self.session(store), missing: ["s.q0"])
            let before = store.book
            let retry = self.session(store, retrying: first)
            #expect(store.book.cursors.isEmpty)
            #expect(retry.steps.map(\.mode) == [.rehearsal])
            _ = try self.finish(retry)
            #expect(store.book == before)
        }
    }

    @Test
    func aMissedReviewStillComesBackAfterGoingOverIt() throws {
        try self.withStore { store in
            _ = try self.finish(self.session(store))
            let review = try self.finish(self.session(store, day: 9), missing: ["s.q1"])
            #expect(review.dueTomorrow == 1)
            let after = try self.finish(self.session(store, day: 9, retrying: review))
            #expect(after.dueTomorrow == 1)
        }
    }

    @Test
    func theNextPassOfTheSameLengthSaysHowTheLastOneWent() throws {
        try self.withStore { store in
            _ = try self.finish(self.session(store), missing: ["s.q0", "s.q1"])
            let same = try self.finish(self.session(store, day: 9))
            #expect(same.before == 1)
            store.update { $0.lastScores[self.id] = SceneScore(understood: 1, total: 2) }
            let shorter = try self.finish(self.session(store, day: 9))
            #expect(shorter.before == nil)
        }
    }

    @Test
    func readingTheRepliesOnAReviewIsAHintButStillUnderstood() throws {
        try self.withStore { store in
            _ = try self.finish(self.session(store))
            let review = self.session(store, day: 9)
            review.noteMeaning()
            let summary = try self.finish(review)
            #expect(summary.results.first?.usedHint == true)
            #expect(summary.dueTomorrow == 0)
            #expect(store.book.progress(SceneQuestionID(rawValue: "s.q0")).passes == 1)
        }
    }

    @Test
    func aFileFromBeforeScoresStillReadsAndAScoreIsKept() throws {
        let old = Data(#"{"questions":{},"cursors":{},"finishedScenes":["s"]}"#.utf8)
        var book = try JSONDecoder().decode(SceneProgressBook.self, from: old)
        #expect(book.lastScores.isEmpty)
        book.lastScores[self.id] = SceneScore(understood: 2, total: 5)
        #expect(try JSONDecoder().decode(SceneProgressBook.self, from: JSONEncoder().encode(book)) == book)
    }

    @Test(arguments: [
        ("麻煩了（要加熱）", nil, "麻煩了"),
        ("Yes, please (heat it)", nil, "Yes, please"),
        ("請幫我加熱", nil, "請幫我加熱"),
        ("（舉手）", nil, "（舉手）"),
        ("放回去（輸送帶）", false, "放回去（輸送帶）")
    ] as [(String, Bool?, String)])
    func aReplyDoesNotSayWhatWasAskedBeforeTheAnswer(meaning: String, says: Bool?, shown: String) {
        let text = LocalizedText(zhHant: meaning, zhHans: meaning, en: meaning)
        let reply = StageReply(id: "r", text: "r", meaning: text, fits: true, result: text, show: nil, says: says)
        #expect(reply.prompt(.zhHant) == shown)
    }
}

/// The staged screens answer with a reply or a finished machine instead of a
/// choice; the session settles them the same way.
@MainActor
struct StagedAnswerTests {
    private func session(
        _ scene: PracticeScene = Fixture.scene
    )
        -> (ScenePracticeSession, SceneProgressStore, URL)
    {
        let directory = Fixture.temporaryDirectory()
        let store = SceneProgressStore(directory: directory)
        store.use(account: UUID())
        let session = ScenePracticeSession(
            scene: scene,
            store: store,
            now: { Fixture.date(2026, 11, 8, 20) },
            calendar: Fixture.calendar
        )
        return (session, store, directory)
    }

    private func reply(_ id: String, fits: Bool) -> StageReply {
        let text = LocalizedText(zhHant: id, zhHans: id, en: id)
        return StageReply(id: id, text: id, meaning: text, fits: fits, result: text, show: nil, says: nil)
    }

    private func stage(_ background: String, props: [String]) throws -> StageStep {
        let json = #"{"background":"\#(background)","props":["\#(props.joined(separator: "\",\""))"]}"#
        return try JSONDecoder().decode(StageStep.self, from: Data(json.utf8))
    }

    @Test
    func whatAReplyPutOnTheCounterStaysForTheNextQuestions() throws {
        let directory = Fixture.temporaryDirectory()
        defer { try? FileManager.default.removeItem(at: directory) }
        let store = SceneProgressStore(directory: directory)
        store.use(account: UUID())
        let scene = try SceneCatalog.decode(SceneID(rawValue: "konbini-checkout"), bundle: .main)
        let session = ScenePracticeSession(scene: scene, store: store)
        let counter = "bg-konbini-register"
        while let question = session.currentQuestion, !question.id.rawValue.hasSuffix(".bag") {
            session.answer(question.correctChoice?.id ?? "")
            session.next()
        }
        var bag = self.reply("bag", fits: false)
        bag.show = ["prop-bag"]
        session.reply(bag)
        #expect(session.placed.isEmpty)
        bag = self.reply("bag", fits: true)
        bag.show = ["prop-bag"]
        session.reply(bag)
        let bento = try self.stage(counter, props: ["prop-bento"])
        #expect(session.props(at: bento) == ["prop-bento", "prop-bag"])
        #expect(try session.props(at: self.stage(counter, props: ["prop-bag"])) == ["prop-bag"])
        // The photo has three places, and another photo is another counter.
        #expect(try session.props(at: self.stage(counter, props: ["a", "b", "c"])) == ["a", "b", "c"])
        #expect(try session.props(at: self.stage("scene-bg-cafe", props: ["a"])) == ["a"])
    }

    @Test
    func aReplyThatDoesNotFitIsATryAndTheQuestionStaysOpen() {
        let (session, store, directory) = self.session()
        defer { try? FileManager.default.removeItem(at: directory) }
        session.reply(self.reply("cold", fits: false))
        #expect(session.phase == .practising(step: 0, .answeredWrong(tried: ["reply:cold"])))
        #expect(store.book.progress(SceneQuestionID(rawValue: "s.q0")).stage == .new)
        session.reply(self.reply("hot", fits: true))
        #expect(session.phase == .practising(step: 0, .revealed(firstTry: false)))
        #expect(store.book.progress(SceneQuestionID(rawValue: "s.q0")).stage != .new)
    }

    @Test
    func theSummaryPutsWhatWasMissedOrHelpedFirstEachOnce() {
        let (session, _, directory) = self.session()
        defer { try? FileManager.default.removeItem(at: directory) }
        session.reply(self.reply("ok", fits: true))
        session.next()
        session.noteHint()
        session.reply(self.reply("ok", fits: true))
        session.next()
        session.noteHint()
        session.reply(self.reply("no", fits: false))
        session.reply(self.reply("ok", fits: true))
        session.next()
        guard case let .finished(summary) = session.phase else {
            Issue.record("not finished")
            return
        }
        #expect(summary.results.map(\.question.id.rawValue) == ["s.q1", "s.q2", "s.q0"])
        #expect(summary.results.map(\.usedHint) == [true, true, false])
        #expect(summary.results.map(\.wrongTries) == [0, 1, 0])
    }

    @Test
    func aMachineFinishedTwiceRecordsOnce() {
        let (session, store, directory) = self.session()
        defer { try? FileManager.default.removeItem(at: directory) }
        session.finish(.paid(.card, change: 0), fits: true)
        let after = store.book
        session.finish(.paid(.card, change: 0), fits: true)
        #expect(store.book == after)
        #expect(session.phase == .practising(step: 0, .revealed(firstTry: true)))
    }

    @Test
    func thereIsNothingToAskForWhenTheOnlyOtherWayIsKeptForTheReview() {
        let (session, _, directory) = self.session(Fixture.scene(["s.q0"], extra: false))
        defer { try? FileManager.default.removeItem(at: directory) }
        #expect(!session.canAskAgain)
        #expect(session.askAgain() == nil)
        #expect(!session.neededHelp)
    }

    @Test
    func aMissOrAHintIsHelpAndTheNextQuestionStartsWithoutIt() {
        let (session, _, directory) = self.session()
        defer { try? FileManager.default.removeItem(at: directory) }
        #expect(!session.neededHelp)
        session.noteHint()
        #expect(session.neededHelp)
        session.reply(self.reply("ok", fits: true))
        session.next()
        #expect(!session.neededHelp)
        session.reply(self.reply("no", fits: false))
        #expect(session.neededHelp)
    }

    @Test
    func askingAgainKeepsTheHardestPhrasingForTheReview() {
        let (session, store, directory) = self.session()
        defer { try? FileManager.default.removeItem(at: directory) }
        #expect(session.canAskAgain)
        #expect(session.askAgain()?.audio == "s.q0.p2.mp3")
        #expect(session.askAgain()?.audio == "s.q0.p4.mp3")
        #expect(session.askAgain()?.audio == "s.q0.p2.mp3")
        let id = SceneQuestionID(rawValue: "s.q0")
        #expect(store.book.progress(id).usedPhrasingIds.map(\.rawValue).sorted() == ["s.q0.p2", "s.q0.p4"])
        session.reply(self.reply("ok", fits: true))
        #expect(store.book.progress(id).usedPhrasingIds.count == 3)
    }

    @Test
    func theLastReviewStillHasTheHardestPhrasingUnheard() {
        let (session, store, directory) = self.session()
        defer { try? FileManager.default.removeItem(at: directory) }
        for _ in 0..<4 {
            _ = session.askAgain()
        }
        session.reply(self.reply("ok", fits: true))

        let first = self.review(store, day: 9)
        #expect(first.currentStep?.mode == .review)
        #expect(first.currentStep?.phrasing.id.rawValue == "s.q0.p2")
        for _ in 0..<4 {
            _ = first.askAgain()
        }
        #expect(!store.book.progress(Self.q0).usedPhrasingIds.contains(PhrasingID(rawValue: "s.q0.p3")))
        // Asking again does not make it a miss.
        first.reply(self.reply("ok", fits: true))
        #expect(store.book.progress(Self.q0).passes == 1)

        let last = self.review(store, day: 12)
        #expect(last.currentStep?.phrasing.id.rawValue == "s.q0.p3")
        last.reply(self.reply("ok", fits: true))
        #expect(store.book.progress(Self.q0).stage == .reviewed)
    }

    @Test
    func theLastReviewMayAskForEveryPhrasingLeft() {
        let (session, store, directory) = self.session()
        defer { try? FileManager.default.removeItem(at: directory) }
        session.reply(self.reply("ok", fits: true))
        self.review(store, day: 9).reply(self.reply("ok", fits: true))
        let last = self.review(store, day: 12)
        #expect(last.askAgain()?.audio == "s.q0.p4.mp3")
    }

    @Test(arguments: [true, false])
    func aReviewWithHelpOrAWrongTryComesBackTomorrow(helped: Bool) {
        let (session, store, directory) = self.session()
        defer { try? FileManager.default.removeItem(at: directory) }
        session.reply(self.reply("ok", fits: true))
        let review = self.review(store, day: 9)
        if helped {
            review.noteHint()
        } else {
            review.reply(self.reply("no", fits: false))
        }
        review.reply(self.reply("ok", fits: true))
        // A hint after the answer changes nothing.
        review.noteHint()
        let progress = store.book.progress(Self.q0)
        #expect(progress.passes == 0)
        #expect(progress.stage == .awaitingReview(due: LocalDay(year: 2026, month: 11, day: 10)))
        while case .practising = review.phase {
            review.next()
            review.reply(self.reply("ok", fits: true))
        }
        guard case let .finished(summary) = review.phase else { return }
        // With the two met for the first time on this pass.
        #expect(summary.dueTomorrow == 3)
    }

    private static let q0 = SceneQuestionID(rawValue: "s.q0")

    /// A pass on that day of November, on `s.q0`.
    private func review(_ store: SceneProgressStore, day: Int) -> ScenePracticeSession {
        store.update { $0.cursors = [:] }
        return ScenePracticeSession(
            scene: Fixture.scene,
            store: store,
            now: { Fixture.date(2026, 11, day, 9) },
            calendar: Fixture.calendar
        )
    }
}
