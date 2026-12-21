// 今天's scene card and the 圖鑑 → 場面 links, against small scenes built here.

import Foundation
import Testing
@testable import Tuji

private nonisolated enum Build {
    static func question(_ id: String, words: [String]) -> String {
        let phrasing = { (suffix: String, role: String, fast: Bool) in
            """
            {"id":"\(id).\(suffix)","role":"\(role)","speaker":"clerk","text":"温めますか？","voice":"Aoede",
             "speed":"\(fast ? "fast" : "normal")","ambience":\(fast),"screen":null,"audio":"\(id).\(suffix).mp3"}
            """
        }
        let ids = words.map { "\"\($0)\"" }.joined(separator: ",")
        return """
        {"id":"\(id)","kind":"listening","goal":{"zh-Hant":"g","zh-Hans":"g","en":"g"},
         "phrasings":[\(phrasing("p1", "first", false)),\(phrasing("p2", "review", false)),\(phrasing(
             "p3",
             "review",
             true
         ))],
         "choices":[{"id":"a","text":{"zh-Hant":"a","zh-Hans":"a","en":"a"},"correct":true},
                    {"id":"b","text":{"zh-Hant":"b","zh-Hans":"b","en":"b"},"correct":false},
                    {"id":"c","text":{"zh-Hant":"c","zh-Hans":"c","en":"c"},"correct":false}],
         "response":{"text":"はい","audio":null,"voice":null},
         "explanation":{"zh-Hant":"e","zh-Hans":"e","en":"e"},
         "wordIds":[\(ids)]}
        """
    }

    /// `words[i]` are the word ids question `i` references.
    static func scene(
        _ id: String,
        access: String = "free",
        words: [[String]] = [[], []],
        destination: Destination = .japan
    )
        -> PracticeScene
    {
        let questions = words.enumerated().map { self.question("\(id).q\($0.offset)", words: $0.element) }
        let json = """
        {"schemaVersion":3,"id":"\(id)","revision":1,"destination":"\(destination.rawValue)",
         "audience":{"primary":"travel"},"access":"\(access)",
         "title":{"zh-Hant":"t","zh-Hans":"t","en":"t"},"summary":{"zh-Hant":"s","zh-Hans":"s","en":"s"},
         "questions":[\(questions.joined(separator: ","))]}
        """
        do {
            return try JSONDecoder().decode(PracticeScene.self, from: Data(json.utf8))
        } catch {
            preconditionFailure("fixture scene does not decode: \(error)")
        }
    }

    static func revealScene(
        schema: Int,
        value: String?,
        screen: Bool = false,
        context: Bool = false
    ) throws
        -> PracticeScene
    {
        let field = value.map { ",\"wordReveal\":\($0)" } ?? ""
        var q = self.question("reveal.q0", words: ["secret"]).replacingOccurrences(
            of: "\"wordIds\":[\"secret\"]", with: "\"wordIds\":[\"secret\"]\(field)"
        )
        if screen { q = q.replacingOccurrences(of: "\"kind\":\"listening\"", with: "\"kind\":\"screen\"") }
        if context { q = q.replacingOccurrences(
            of: "\"wordIds\"",
            with: #""beforeQuestion":{"zh-Hant":"context","zh-Hans":"context","en":"context"},"wordIds""#
        ) }
        let json = """
        {"schemaVersion":\(schema),"id":"reveal","revision":1,"destination":"japan",
         "audience":{"primary":"travel"},"access":"free",
         "title":{"zh-Hant":"t","zh-Hans":"t","en":"t"},"summary":{"zh-Hant":"s","zh-Hans":"s","en":"s"},
         "questions":[\(q)]}
        """
        return try JSONDecoder().decode(PracticeScene.self, from: Data(json.utf8))
    }

    static let today = LocalDay(year: 2026, month: 11, day: 9)
    static let yesterday = LocalDay(year: 2026, month: 11, day: 8)
}

struct SceneCardPickTests {
    private let konbini = Build.scene("konbini")
    private let restaurant = Build.scene("restaurant")
    private let hotel = Build.scene("hotel", access: "lifetime")

    private func pick(_ book: SceneProgressBook, member: Bool = false) -> SceneCardPick? {
        SceneCards.pick(
            [self.konbini, self.restaurant, self.hotel],
            book: book,
            today: Build.today,
            canPractise: { $0.canPractise(member ? .lifetime : .free) }
        )
    }

    private func id(_ raw: String) -> SceneQuestionID {
        SceneQuestionID(rawValue: raw)
    }

    @Test
    func aNewAccountIsOfferedTheFirstScene() {
        let pick = self.pick(SceneProgressBook())
        #expect(pick?.scene.id == self.konbini.id)
        #expect(pick?.state == .notStarted)
    }

    @Test
    func aReviewDueTodayComesBeforeAHalfDoneScene() {
        var book = SceneProgressBook()
        book.questions[self.id("restaurant.q0")] = QuestionProgress(stage: .awaitingReview(due: Build.today))
        book.questions[self.id("restaurant.q1")] = QuestionProgress(stage: .awaitingReview(due: Build.today))
        book.questions[self.id("konbini.q0")] = QuestionProgress(stage: .awaitingReview(due: Build.today.adding(
            days: 1,
            calendar: .current
        )))
        #expect(self.pick(book)?.scene.id == self.restaurant.id)
        #expect(self.pick(book)?.state == .reviewDue)
    }

    @Test
    func aHalfDoneSceneReopensOnTheQuestionPracticeStoppedAt() {
        var book = SceneProgressBook()
        book.questions[self.id("restaurant.q0")] = QuestionProgress(stage: .awaitingReview(due: Build.today.adding(
            days: 1,
            calendar: .current
        )))
        book.cursors[self.restaurant.id] = self.id("restaurant.q1")
        let pick = self.pick(book)
        #expect(pick?.scene.id == self.restaurant.id)
        #expect(pick?.state == .inProgress(at: 2))
        #expect(pick?.practised == [true, false])
    }

    @Test
    func theTodayCardOffersOnlyWhatIsHereWhenOffline() {
        var konbini = self.konbini
        konbini.media = SceneMedia(missing: [SceneMediaFile(
            name: "konbini.q0.p1.mp3", file: SceneFixture.file("clip", "mp3"), bytes: 4, backdrop: nil, label: nil
        )])
        let pick = { (connected: Bool) in
            SceneCards.pick(
                [konbini, self.restaurant],
                book: SceneProgressBook(),
                today: Build.today,
                canPractise: { SceneCards.canOpen($0, tier: .free, isConnected: connected) }
            )?.scene.id
        }
        #expect(pick(true) == self.konbini.id)
        #expect(pick(false) == self.restaurant.id)
    }

    @Test
    func aNonMemberIsNeverOfferedAMembersScene() {
        var book = SceneProgressBook()
        for scene in [self.konbini, self.restaurant] {
            for question in scene.questions {
                book.questions[question.id] = QuestionProgress(stage: .reviewed)
            }
        }
        book.lastSceneId = self.restaurant.id
        #expect(self.pick(book)?.scene.id == self.restaurant.id)
        #expect(self.pick(book)?.state == .allDone(.complete))
        #expect(self.pick(book, member: true)?.scene.id == self.hotel.id)
        #expect(self.pick(book, member: true)?.state == .notStarted)
    }
}

struct SceneLinksTests {
    private let catalog = SceneCatalog(scenes: [
        Build.scene("konbini", words: [["point-card", "receipt"], ["plastic-bag"]]),
        Build.scene("restaurant", words: [["menu"], ["receipt"]]),
        Build.scene("drugstore", words: [["receipt"], []])
    ])

    @Test
    func protectedWordsAreNeverIncludedInReverseLinksOrTopicRecommendations() throws {
        let protected = try Build.revealScene(schema: 4, value: "\"afterResolution\"")
        let catalog = SceneCatalog(scenes: [protected, Build.scene("ordinary", words: [["secret"]])])
        #expect(SceneLinks.mentions(of: "secret", in: catalog, excluding: nil).map(\.scene.id.rawValue) == ["ordinary"])
        #expect(SceneLinks.scenes(forTopic: "topic", topicOf: ["secret": "topic"], in: catalog)
            .map(\.id.rawValue) == ["ordinary"])
    }

    @Test
    func contextOnlyQuestionHidesPreviewLinesAndReverseLinks() throws {
        let buttonJSON = #"{"heading":"Example","interaction":"context-only","buttons":[{"choiceId":"a","text":"Clock in"},{"choiceId":"b","text":"Roster"},{"choiceId":"c","text":"Help"}]}"#
        var q = Build.question("context.q0", words: ["secret"])
        let range = try #require(q.range(of: #""screen":null"#))
        q.replaceSubrange(range, with: #""screen":"# + buttonJSON)
        let json = """
        {"schemaVersion":4,"id":"context","revision":1,"destination":"japan",
         "audience":{"primary":"travel"},"access":"free",
         "title":{"zh-Hant":"t","zh-Hans":"t","en":"t"},
         "summary":{"zh-Hant":"s","zh-Hans":"s","en":"s"},"questions":[\(q)]}
        """
        let context = try JSONDecoder().decode(PracticeScene.self, from: Data(json.utf8))
        let question = try #require(context.questions.first)
        #expect(question.hidesPreviewContent)
        #expect(question.lookLine == nil)
        #expect(question.previewMeaning == nil)
        #expect(question.meaning != nil) // The answer remains available to the resolved view.
        let catalog = SceneCatalog(scenes: [context, Build.scene("ordinary", words: [["secret"]])])
        #expect(SceneLinks.mentions(of: "secret", in: catalog, excluding: nil).map(\.scene.id.rawValue) == ["ordinary"])
        #expect(SceneLinks.scenes(forTopic: "topic", topicOf: ["secret": "topic"], in: catalog)
            .map(\.id.rawValue) == ["ordinary"])
    }

    @Test
    func wordRevealIsSchemaFourOnlyAndUnknownValuesFailClosed() throws {
        #expect(try Build.revealScene(schema: 4, value: "\"afterResolution\"").questions[0]
            .wordReveal == .afterResolution)
        #expect(try Build.revealScene(schema: 4, value: "\"afterResolution\"").questions[0]
            .protectedRecapLabel(.ja) == "保護された問題")
        #expect(try Build.revealScene(schema: 4, value: "\"afterResolution\"").questions[0]
            .protectedDetailLabel(.ja) == "問題の内容は練習中に表示されます")
        #expect(try Build.revealScene(schema: 3, value: nil).questions[0].wordReveal == nil)
        #expect(try Build.revealScene(schema: 3, value: "null").questions[0].wordReveal == nil)
        #expect(throws: (any Error).self) { try Build.revealScene(schema: 3, value: "\"afterResolution\"") }
        #expect(throws: (any Error).self) { try Build.revealScene(schema: 5, value: "\"afterResolution\"") }
        #expect(throws: (any Error).self) { try Build.revealScene(schema: 4, value: "\"unknown\"") }
        #expect(throws: (any Error).self) {
            try Build.revealScene(schema: 4, value: "\"afterResolution\"", screen: true)
        }
        #expect(try !Build.revealScene(schema: 4, value: "\"afterResolution\"", screen: true, context: true)
            .questions[0].showsPracticeGoal)
        #expect(try !Build.revealScene(schema: 4, value: "\"afterResolution\"").questions[0].showsPracticeGoal)
        #expect(try Build.revealScene(schema: 3, value: nil).questions[0].showsPracticeGoal)
    }

    @Test
    func aWordListsTheQuestionsThatAskAboutItGroupedByScene() {
        let mentions = SceneLinks.mentions(of: "receipt", in: self.catalog, excluding: nil)
        #expect(mentions.map(\.scene.id.rawValue) == ["konbini", "restaurant", "drugstore"])
        #expect(mentions[1].questions.map(\.id.rawValue) == ["restaurant.q1"])
    }

    @Test
    func aWordPageOpenedFromASceneLeavesThatSceneOut() {
        let mentions = SceneLinks.mentions(of: "receipt", in: self.catalog, excluding: SceneID(rawValue: "konbini"))
        #expect(mentions.map(\.scene.id.rawValue) == ["restaurant", "drugstore"])
    }

    @Test
    func aTopicListsAtMostTwoScenesThoseUsingMostOfItsWordsFirst() {
        let topicOf = [
            "point-card": "convenience-store",
            "plastic-bag": "supermarket",
            "receipt": "supermarket",
            "menu": "restaurant"
        ]
        let scenes = SceneLinks.scenes(forTopic: "supermarket", topicOf: topicOf, in: self.catalog)
        #expect(scenes.map(\.id.rawValue) == ["konbini", "restaurant"])
        #expect(SceneLinks.scenes(forTopic: "restaurant", topicOf: topicOf, in: self.catalog)
            .map(\.id.rawValue) == ["restaurant"])
        #expect(SceneLinks.scenes(forTopic: "fruits", topicOf: topicOf, in: self.catalog).isEmpty)
    }
}

/// A learner is offered the scenes of their own 地區 only, in catalog order.
struct SceneDestinationTests {
    private let catalog = SceneCatalog(groups: [
        SceneGroup(id: "shops", title: LocalizedText(zhHant: "", zhHans: "", en: nil), scenes: [
            Build.scene("konbini", words: [["receipt"], []]),
            Build.scene("cafe", words: [["receipt"], []])
        ]),
        SceneGroup(id: "campus", title: LocalizedText(zhHant: "", zhHans: "", en: nil), scenes: [
            Build.scene("au-tutorial", words: [["receipt"], []], destination: .australia)
        ])
    ])

    @Test
    func eachDestinationGetsItsOwnScenesAndGroupsWithNoneAreLeftOut() {
        let japan = self.catalog.scenes(in: .japan)
        #expect(japan.scenes.map(\.id.rawValue) == ["konbini", "cafe"])
        #expect(japan.groups.map(\.id) == ["shops"])
        let australia = self.catalog.scenes(in: .australia)
        #expect(australia.scenes.map(\.id.rawValue) == ["au-tutorial"])
        #expect(australia.groups.map(\.id) == ["campus"])
    }

    @Test
    func aWordPageNamesOnlyTheScenesOfItsLearnersDestination() {
        let mentions = SceneLinks.mentions(of: "receipt", in: self.catalog.scenes(in: .australia), excluding: nil)
        #expect(mentions.map(\.scene.id.rawValue) == ["au-tutorial"])
    }

    /// Until there are Australian scenes in the app, an Australian learner has none.
    @Test
    func theBundledScenesAreAllJapaneseForNow() {
        #expect(!SceneCatalog.bundled.scenes(in: .japan).isEmpty)
        #expect(SceneCatalog.bundled.scenes(in: .australia).isEmpty)
    }
}

struct SceneIndexTests {
    @Test
    func releasedScenesAreGroupedAndTheFreeOnesAreOut() throws {
        let index = try SceneCatalog.index(bundle: .main)
        let catalog = try SceneCatalog.load(bundle: .main)
        #expect(!index.released.isEmpty)
        for id in index.released {
            #expect(index.ids.contains(id), "\(id.rawValue)")
        }
        for id in index.ids where catalog.scene(id)?.access == .free {
            #expect(index.released.contains(id), "\(id.rawValue)")
        }
        #expect(Set(index.groups.map(\.id)).count == index.groups.count)
    }
}
