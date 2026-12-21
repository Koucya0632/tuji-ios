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

    static func question(_ id: String) -> String {
        """
        {"id":"\(id)","kind":"listening",
         "goal":{"zh-Hant":"g","zh-Hans":"g","en":"g"},
         "phrasings":[
           \(self.phrasing("\(id).p1", role: "first")),
           \(self.phrasing("\(id).p2", role: "review")),
           \(self.phrasing("\(id).p3", role: "review", speed: "fast", ambience: true)),
           \(self.phrasing("\(id).p4", role: "review"))
         ],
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

    static func scene(_ questions: [String], revision: Int = 1) -> PracticeScene {
        let json = """
        {"schemaVersion":3,"id":"s","revision":\(revision),"destination":"japan",
         "audience":{"primary":"travel"},"access":"free",
         "title":{"zh-Hant":"t\(revision)","zh-Hans":"t","en":"t"},
         "summary":{"zh-Hant":"s","zh-Hans":"s","en":"s"},
         "questions":[\(questions.map(self.question).joined(separator: ","))]}
        """
        do {
            return try JSONDecoder().decode(PracticeScene.self, from: Data(json.utf8))
        } catch {
            preconditionFailure("fixture scene does not decode: \(error)")
        }
    }

    static let stagedScene: PracticeScene = {
        let replies = [("cold", false), ("hot", true), ("no", false), ("ok", true)].map { id, fits in
            #"{"id":"\#(id)","text":"\#(id)","meaning":{"zh-Hant":"x","zh-Hans":"x","en":"x"},"fits":\#(fits),"result":{"zh-Hant":"x","zh-Hans":"x","en":"x"}}"#
        }.joined(separator: ",")
        let steps = ["s.q0", "s.q1", "s.q2"].map { id in
            #""\#(id)":{"background":"bg","replies":[\#(replies)],"machine":{"kind":"payment"}}"#
        }.joined(separator: ",")
        let json = #"{"schemaVersion":3,"id":"s","revision":1,"destination":"japan","audience":{"primary":"travel"},"access":"free","title":{"zh-Hant":"t","zh-Hans":"t","en":"t"},"summary":{"zh-Hant":"s","zh-Hans":"s","en":"s"},"questions":[\#(["s.q0", "s.q1", "s.q2"].map(question).joined(separator: ","))],"stage":{"routes":[],"steps":{\#(steps)}}}"#
        do {
            return try JSONDecoder().decode(PracticeScene.self, from: Data(json.utf8))
        } catch {
            preconditionFailure("fixture scene does not decode: \(error)")
        }
    }()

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
    func protectedQuestionRevealsOnlyAfterCorrectAndOldPresentationCannotRevealNext() throws {
        let questions = ["s.q0", "s.q1"].map { id in
            Fixture.question(id).replacingOccurrences(
                of: "\"wordIds\":[]", with: #""wordIds":["secret"],"wordReveal":"afterResolution""#
            )
        }.joined(separator: ",")
        let json = """
        {"schemaVersion":4,"id":"s","revision":1,"destination":"japan",
         "audience":{"primary":"travel"},"access":"free",
         "title":{"zh-Hant":"t","zh-Hans":"t","en":"t"},
         "summary":{"zh-Hant":"s","zh-Hans":"s","en":"s"},"questions":[\(questions)]}
        """
        let scene = try JSONDecoder().decode(PracticeScene.self, from: Data(json.utf8))
        let (store, directory) = self.store()
        defer { try? FileManager.default.removeItem(at: directory) }
        let session = ScenePracticeSession(scene: scene, store: store, now: self.evening, calendar: Fixture.calendar)
        let old = session.presentationID
        #expect(session.currentQuestion?.wordReveal == .afterResolution)
        #expect(!session.canOpenRelatedWord("secret", questionID: scene.questions[0].id, presentation: old))
        #expect(session.phase == .practising(step: 0, .presenting))
        #expect(session.answer("b", presentation: old))
        #expect(session.phase == .practising(step: 0, .answeredWrong(tried: ["b"])))
        #expect(!session.canOpenRelatedWord("secret", questionID: scene.questions[0].id, presentation: old))
        #expect(session.answer("a", presentation: old))
        #expect(session.phase == .practising(step: 0, .revealed(firstTry: false)))
        #expect(session.canOpenRelatedWord("secret", questionID: scene.questions[0].id, presentation: old))
        #expect(!session.canOpenRelatedWord("wrong", questionID: scene.questions[0].id, presentation: old))
        session.next(presentation: old)
        #expect(!session.canOpenRelatedWord("secret", questionID: scene.questions[0].id, presentation: old))
        #expect(session.phase == .practising(step: 1, .presenting))
        #expect(!session.answer("a", presentation: old))
        #expect(session.phase == .practising(step: 1, .presenting))
    }

    @Test
    func safetyAppearsAfterWrongAndCorrectWithoutLeakingToNextQuestion() throws {
        let first = Fixture.question("s.q0").replacingOccurrences(
            of: "\"wordIds\":[]",
            with: #""safetyAfterAttempt":{"zh-Hant":"這是救生員在此例中的指示。若被離岸流困住，保持冷靜、漂浮，舉手並呼救，不要逆流硬游。","zh-Hans":"这是救生员在此例中的指示。如果被离岸流困住，保持冷静、漂浮，举手并呼救，不要逆流硬游。"},"wordIds":[]"#
        )
        let json = """
        {"schemaVersion":4,"id":"s","revision":1,"destination":"australia",
         "audience":{"primary":"travel"},"access":"free",
         "title":{"zh-Hant":"t","zh-Hans":"t"},"summary":{"zh-Hant":"s","zh-Hans":"s"},
         "questions":[\(first),\(Fixture.question("s.q1"))]}
        """
        let scene = try JSONDecoder().decode(PracticeScene.self, from: Data(json.utf8))
        let (store, directory) = self.store()
        defer { try? FileManager.default.removeItem(at: directory) }
        let session = ScenePracticeSession(scene: scene, store: store, now: self.evening, calendar: Fixture.calendar)
        #expect(session.visibleSafetyAfterAttempt == nil)
        let firstPresentation = session.presentationID
        session.answer("not-a-choice", presentation: session.presentationID)
        #expect(session.visibleSafetyAfterAttempt == nil)
        session.answer("b", presentation: session.presentationID)
        #expect(session.visibleSafetyAfterAttempt?.zhHant == "這是救生員在此例中的指示。若被離岸流困住，保持冷靜、漂浮，舉手並呼救，不要逆流硬游。")
        #expect(session.phase == .practising(step: 0, .answeredWrong(tried: ["b"])))
        session.answer("a", presentation: session.presentationID)
        #expect(session.visibleSafetyAfterAttempt?.zhHans == "这是救生员在此例中的指示。如果被离岸流困住，保持冷静、漂浮，举手并呼救，不要逆流硬游。")
        session.next(presentation: session.presentationID)
        #expect(session.visibleSafetyAfterAttempt == nil)
        let nextPhase = session.phase
        let nextProgress = store.book
        #expect(!session.answer("a", presentation: firstPresentation))
        #expect(session.phase == nextPhase)
        #expect(store.book == nextProgress)
        #expect(session.visibleSafetyAfterAttempt == nil)
        session.answer("b", presentation: session.presentationID)
        #expect(session.visibleSafetyAfterAttempt == nil)

        let (secondStore, secondDirectory) = self.store()
        defer { try? FileManager.default.removeItem(at: secondDirectory) }
        let correct = ScenePracticeSession(
            scene: scene,
            store: secondStore,
            now: self.evening,
            calendar: Fixture.calendar
        )
        correct.answer("a", presentation: correct.presentationID)
        #expect(correct.visibleSafetyAfterAttempt != nil)
        #expect(ScenePracticeSession(
            scene: Fixture.scene,
            store: secondStore,
            now: self.evening,
            calendar: Fixture.calendar
        ).visibleSafetyAfterAttempt == nil)

        // Read the empty store successfully, then make its directory a file so
        // this exercises a write failure rather than the separate read guard.
        let failureRoot = Fixture.temporaryDirectory()
        defer { try? FileManager.default.removeItem(at: failureRoot) }
        try FileManager.default.createDirectory(at: failureRoot, withIntermediateDirectories: true)
        let blocked = failureRoot.appendingPathComponent("not-a-directory")
        try FileManager.default.createDirectory(at: blocked, withIntermediateDirectories: true)
        let failingStore = SceneProgressStore(directory: blocked)
        failingStore.use(account: UUID())
        try FileManager.default.removeItem(at: blocked)
        try Data("fixture".utf8).write(to: blocked)
        let failing = ScenePracticeSession(
            scene: scene,
            store: failingStore,
            now: self.evening,
            calendar: Fixture.calendar
        )
        failing.answer("a", presentation: failing.presentationID)
        #expect(failing.visibleSafetyAfterAttempt?.zhHant == "這是救生員在此例中的指示。若被離岸流困住，保持冷靜、漂浮，舉手並呼救，不要逆流硬游。")
        #expect((try? FileManager.default.contentsOfDirectory(atPath: blocked.path)) == nil)
    }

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

        session.answer("b", presentation: session.presentationID)
        #expect(session.phase == .practising(step: 0, .answeredWrong(tried: ["b"])))
        session.answer("c", presentation: session.presentationID)
        #expect(session.phase == .practising(step: 0, .answeredWrong(tried: ["b", "c"])))
        #expect(store.book.progress(SceneQuestionID(rawValue: "s.q0")).stage == .new)

        session.answer("a", presentation: session.presentationID)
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
        first.answer("a", presentation: first.presentationID)
        first.next(presentation: first.presentationID)
        first.answer("b", presentation: first.presentationID)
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
        first.answer("a", presentation: first.presentationID)
        first.next(presentation: first.presentationID)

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
            session.answer("a", presentation: session.presentationID)
            session.next(presentation: session.presentationID)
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
        session.answer("a", presentation: session.presentationID)
        session.next(presentation: session.presentationID)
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
            if index == 1 { session.answer("b", presentation: session.presentationID) }
            session.answer("a", presentation: session.presentationID)
            session.next(presentation: session.presentationID)
        }

        #expect(session.phase == .finished(.init(
            results: [1, 0, 2].map { index in
                .init(question: Fixture.scene.questions[index], wrongTries: index == 1 ? 1 : 0)
            },
            status: .reviewLater(due: LocalDay(year: 2026, month: 11, day: 9))
        )))
        #expect(store.book.cursors[SceneID(rawValue: "s")] == nil)
        #expect(store.book.lastSceneId == SceneID(rawValue: "s"))
    }
}

/// The staged screens answer with a reply or a finished machine instead of a
/// choice; the session settles them the same way.
@MainActor
struct StagedAnswerTests {
    private func session() -> (ScenePracticeSession, SceneProgressStore, URL) {
        let directory = Fixture.temporaryDirectory()
        let store = SceneProgressStore(directory: directory)
        store.use(account: UUID())
        let session = ScenePracticeSession(
            scene: Fixture.stagedScene,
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

    @Test
    func stalePresentationCannotAnswerAnotherQuestionOrSession() {
        let (session, store, directory) = self.session()
        defer { try? FileManager.default.removeItem(at: directory) }
        let old = session.presentationID
        #expect(session.answer("a", presentation: old))
        session.next(presentation: session.presentationID)
        let current = session.presentationID
        #expect(current != old)
        let phase = session.phase
        let progress = store.book
        #expect(!session.answer("a", presentation: old))
        #expect(!session.reply("ok", presentation: old))
        #expect(!session.finish(.paid(.card, change: 0), presentation: old))
        #expect(session.phase == phase)
        #expect(store.book == progress)
        #expect(session.visibleSafetyAfterAttempt == nil)
        #expect(session.reply("no", presentation: current))
        #expect(session.reply("ok", presentation: current))

        let fresh = ScenePracticeSession(
            scene: Fixture.stagedScene,
            store: store,
            now: { Fixture.date(2026, 11, 8, 20) },
            calendar: Fixture.calendar
        )
        let freshPhase = fresh.phase
        #expect(!fresh.answer("a", presentation: current))
        #expect(fresh.phase == freshPhase)
        #expect(!fresh.reply("unknown", presentation: fresh.presentationID))
        #expect(!fresh.finish(.age(.yes), presentation: fresh.presentationID))
    }

    @Test
    func tokenFromAnotherSessionCannotAnswerSameQuestion() {
        let (old, _, oldDirectory) = self.session()
        defer { try? FileManager.default.removeItem(at: oldDirectory) }
        let token = old.presentationID
        let (fresh, store, directory) = self.session()
        defer { try? FileManager.default.removeItem(at: directory) }
        #expect(old.currentQuestion?.id == fresh.currentQuestion?.id)
        let before = store.book
        #expect(!fresh.answer("a", presentation: token))
        #expect(!fresh.reply("ok", presentation: token))
        #expect(!fresh.finish(.paid(.card, change: 0), presentation: token))
        #expect(fresh.phase == .practising(step: 0, .presenting))
        #expect(store.book == before)
        #expect(fresh.answer("a", presentation: fresh.presentationID))
    }

    @Test
    func aReplyThatDoesNotFitIsATryAndTheQuestionStaysOpen() {
        let (session, store, directory) = self.session()
        defer { try? FileManager.default.removeItem(at: directory) }
        session.reply("cold", presentation: session.presentationID)
        #expect(session.phase == .practising(step: 0, .answeredWrong(tried: ["reply:cold"])))
        #expect(store.book.progress(SceneQuestionID(rawValue: "s.q0")).stage == .new)
        session.reply("hot", presentation: session.presentationID)
        #expect(session.phase == .practising(step: 0, .revealed(firstTry: false)))
        #expect(store.book.progress(SceneQuestionID(rawValue: "s.q0")).stage != .new)
    }

    @Test
    func theSummaryPutsWhatWasMissedOrHelpedFirstEachOnce() {
        let (session, _, directory) = self.session()
        defer { try? FileManager.default.removeItem(at: directory) }
        session.reply("ok", presentation: session.presentationID)
        session.next(presentation: session.presentationID)
        session.noteHint(presentation: session.presentationID)
        session.reply("ok", presentation: session.presentationID)
        session.next(presentation: session.presentationID)
        session.noteHint(presentation: session.presentationID)
        session.reply("no", presentation: session.presentationID)
        session.reply("ok", presentation: session.presentationID)
        session.next(presentation: session.presentationID)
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
        session.finish(.paid(.card, change: 0), presentation: session.presentationID)
        let after = store.book
        session.finish(.paid(.card, change: 0), presentation: session.presentationID)
        #expect(store.book == after)
        #expect(session.phase == .practising(step: 0, .revealed(firstTry: true)))
    }

    @Test
    func askingAgainKeepsTheHardestPhrasingForTheReview() {
        let (session, store, directory) = self.session()
        defer { try? FileManager.default.removeItem(at: directory) }
        #expect(session.askAgain(presentation: session.presentationID)?.audio == "s.q0.p2.mp3")
        #expect(session.askAgain(presentation: session.presentationID)?.audio == "s.q0.p4.mp3")
        #expect(session.askAgain(presentation: session.presentationID)?.audio == "s.q0.p2.mp3")
        let id = SceneQuestionID(rawValue: "s.q0")
        #expect(store.book.progress(id).usedPhrasingIds.map(\.rawValue).sorted() == ["s.q0.p2", "s.q0.p4"])
        session.reply("ok", presentation: session.presentationID)
        #expect(store.book.progress(id).usedPhrasingIds.count == 3)
    }

    @Test
    func theLastReviewStillHasTheHardestPhrasingUnheard() {
        let (session, store, directory) = self.session()
        defer { try? FileManager.default.removeItem(at: directory) }
        for _ in 0..<4 {
            _ = session.askAgain(presentation: session.presentationID)
        }
        session.reply("ok", presentation: session.presentationID)

        let first = self.review(store, day: 9)
        #expect(first.currentStep?.mode == .review)
        #expect(first.currentStep?.phrasing.id.rawValue == "s.q0.p2")
        for _ in 0..<4 {
            _ = first.askAgain(presentation: first.presentationID)
        }
        #expect(!store.book.progress(Self.q0).usedPhrasingIds.contains(PhrasingID(rawValue: "s.q0.p3")))
        // Asking again does not make it a miss.
        first.reply("ok", presentation: first.presentationID)
        #expect(store.book.progress(Self.q0).passes == 1)

        let last = self.review(store, day: 12)
        #expect(last.currentStep?.phrasing.id.rawValue == "s.q0.p3")
        last.reply("ok", presentation: last.presentationID)
        #expect(store.book.progress(Self.q0).stage == .reviewed)
    }

    @Test
    func theLastReviewMayAskForEveryPhrasingLeft() {
        let (session, store, directory) = self.session()
        defer { try? FileManager.default.removeItem(at: directory) }
        session.reply("ok", presentation: session.presentationID)
        let reviewed = self.review(store, day: 9)
        reviewed.reply("ok", presentation: reviewed.presentationID)
        let last = self.review(store, day: 12)
        #expect(last.askAgain(presentation: last.presentationID)?.audio == "s.q0.p4.mp3")
    }

    @Test(arguments: [true, false])
    func aReviewWithHelpOrAWrongTryComesBackTomorrow(helped: Bool) {
        let (session, store, directory) = self.session()
        defer { try? FileManager.default.removeItem(at: directory) }
        session.reply("ok", presentation: session.presentationID)
        let review = self.review(store, day: 9)
        if helped {
            review.noteHint(presentation: review.presentationID)
        } else {
            review.reply("no", presentation: review.presentationID)
        }
        review.reply("ok", presentation: review.presentationID)
        // A hint after the answer changes nothing.
        review.noteHint(presentation: review.presentationID)
        let progress = store.book.progress(Self.q0)
        #expect(progress.passes == 0)
        #expect(progress.stage == .awaitingReview(due: LocalDay(year: 2026, month: 11, day: 10)))
        while case .practising = review.phase {
            review.next(presentation: review.presentationID)
            review.reply("ok", presentation: review.presentationID)
        }
        guard case let .finished(summary) = review.phase else { return }
        #expect(summary.results.filter(\.comesBack).map(\.question.id) == [Self.q0])
    }

    private static let q0 = SceneQuestionID(rawValue: "s.q0")

    /// A pass on that day of November, on `s.q0`.
    private func review(_ store: SceneProgressStore, day: Int) -> ScenePracticeSession {
        store.update { $0.cursors = [:] }
        return ScenePracticeSession(
            scene: Fixture.stagedScene,
            store: store,
            now: { Fixture.date(2026, 11, day, 9) },
            calendar: Fixture.calendar
        )
    }
}

/// Trips through a staged scene: a pass meets only its trip's 問句, and a
/// trip not taken does not hold the scene open.
@MainActor
struct SceneRouteTests {
    private static let scene: PracticeScene = {
        let steps = ["s.q0", "s.q1", "s.q2"].map { "\"\($0)\":{\"background\":\"bg\"}" }.joined(separator: ",")
        let route = { (id: String, optional: Bool, questions: [String]) in
            let list = questions.map { "\"\($0)\"" }.joined(separator: ",")
            let text = "{\"zh-Hant\":\"t\",\"zh-Hans\":\"t\",\"en\":\"t\"}"
            return "{\"id\":\"\(id)\",\"title\":\(text),\"intent\":\(text),\"enter\":\(text),"
                + "\"questions\":[\(list)],\"optional\":\(optional)}"
        }
        let json = """
        {"schemaVersion":3,"id":"s","revision":1,"destination":"japan",
         "audience":{"primary":"travel"},"access":"free",
         "title":{"zh-Hant":"t","zh-Hans":"t","en":"t"},
         "summary":{"zh-Hant":"s","zh-Hans":"s","en":"s"},
         "questions":[\(["s.q0", "s.q1", "s.q2"].map(Fixture.question).joined(separator: ","))],
         "stage":{"routes":[\(route("plain", false, ["s.q1", "s.q0"])),\(route("beer", true, ["s.q2", "s.q0"]))],
                  "steps":{\(steps)}}}
        """
        do {
            return try JSONDecoder().decode(PracticeScene.self, from: Data(json.utf8))
        } catch {
            preconditionFailure("fixture scene does not decode: \(error)")
        }
    }()

    private let today = LocalDay(year: 2026, month: 11, day: 9)

    private func id(_ raw: String) -> SceneQuestionID {
        SceneQuestionID(rawValue: raw)
    }

    @Test
    func aPassMeetsOnlyItsTripInTheTripsOrder() {
        let stage = Self.scene.stage
        let plain = ScenePractice.plan(
            Self.scene,
            book: SceneProgressBook(),
            today: self.today,
            route: stage?.route("plain")
        )
        #expect(plain.map(\.questionIndex) == [1, 0])
        let beer = ScenePractice.plan(
            Self.scene,
            book: SceneProgressBook(),
            today: self.today,
            route: stage?.route("beer")
        )
        #expect(beer.map(\.questionIndex) == [2, 0])
    }

    @Test
    func finishingTheDefaultTripFinishesTheSceneAndTheOtherTripStaysUnpractised() {
        var book = SceneProgressBook()
        book.questions[self.id("s.q0")] = QuestionProgress(stage: .reviewed)
        book.questions[self.id("s.q1")] = QuestionProgress(stage: .reviewed)
        #expect(ScenePractice.status(Self.scene, book: book, today: self.today) == .complete)
        #expect(book.progress(self.id("s.q2")).stage == .new)
        #expect(Self.scene.practised(in: book) == [true, true])
    }

    @Test
    func aQuestionFromTheOtherTripCountsOnceItHasBeenPractised() {
        var book = SceneProgressBook()
        book.questions[self.id("s.q0")] = QuestionProgress(stage: .reviewed)
        book.questions[self.id("s.q1")] = QuestionProgress(stage: .reviewed)
        book.questions[self.id("s.q2")] = QuestionProgress(stage: .awaitingReview(due: self.today))
        #expect(ScenePractice.status(Self.scene, book: book, today: self.today) == .reviewDue(count: 1))
        #expect(ScenePractice.suggestedRoute(Self.scene, book: book, today: self.today)?.id == "beer")
    }

    @Test
    func withNothingDueTheSuggestedTripIsTheDefault() {
        #expect(ScenePractice.suggestedRoute(Self.scene, book: SceneProgressBook(), today: self.today)?.id == "plain")
    }
}
