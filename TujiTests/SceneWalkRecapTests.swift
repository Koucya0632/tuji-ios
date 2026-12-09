// 走一遍's recap: which 問句 came up, in the order the server lists them.
//
// Assertions are on decisions (which row, in which order, what is skipped),
// never on a sentence that follows the language.

import Foundation
import Testing
@testable import Tuji

struct SceneWalkRecapTests {
    private static func scene(_ questions: [(id: String, kind: String)]) -> PracticeScene {
        let items = questions.map { question in
            """
            {"id":"\(question.id)","kind":"\(question.kind)","goal":{"zh-Hant":"g","zh-Hans":"g","en":"g"},
             "phrasings":[],"choices":[],"response":{"text":"はい","audio":null,"voice":null},
             "explanation":{"zh-Hant":"e","zh-Hans":"e","en":"e"},"wordIds":[]}
            """
        }
        let json = """
        {"schemaVersion":3,"id":"konbini","revision":1,"destination":"japan",
         "audience":{"primary":"travel"},"access":"free",
         "title":{"zh-Hant":"t","zh-Hans":"t","en":"t"},"summary":{"zh-Hant":"s","zh-Hans":"s","en":"s"},
         "questions":[\(items.joined(separator: ","))]}
        """
        do {
            return try JSONDecoder().decode(PracticeScene.self, from: Data(json.utf8))
        } catch {
            fatalError("scene fixture: \(error)")
        }
    }

    private let scene = SceneWalkRecapTests.scene([
        (id: "a", kind: "listening"), (id: "b", kind: "listening"), (id: "c", kind: "listening"),
        (id: "s1", kind: "screen"), (id: "s2", kind: "screen")
    ])

    private func question(_ id: String) throws -> SceneQuestion {
        try #require(self.scene.questions.first { $0.id.rawValue == id })
    }

    @Test
    func listeningRowsFollowTheRecapOrderAndSayWhatHappened() throws {
        let recap = SceneWalkRecap(
            listening: [
                .init(questionId: "c", asked: true, understood: true),
                .init(questionId: "a", asked: true, understood: false),
                .init(questionId: "b", asked: false, understood: false)
            ],
            screen: []
        )
        let rows = SceneWalkRecapLines.rows(recap, scene: self.scene).listening
        #expect(try rows == [
            .understood(self.question("c")),
            .missed(self.question("a")),
            .notAsked(self.question("b"))
        ])
    }

    @Test
    func aQuestionTheAppDoesNotKnowIsSkipped() throws {
        let recap = SceneWalkRecap(
            listening: [
                .init(questionId: "a", asked: true, understood: true),
                .init(questionId: "newer-than-the-app", asked: true, understood: true),
                .init(questionId: "b", asked: true, understood: false)
            ],
            screen: [.init(questionId: "gone", asked: true)]
        )
        let lines = SceneWalkRecapLines.rows(recap, scene: self.scene)
        #expect(try lines.listening == [.understood(self.question("a")), .missed(self.question("b"))])
        #expect(lines.screen.isEmpty)
    }

    @Test
    func screenQuestionsOnlyAppearUnderScreen() throws {
        let recap = SceneWalkRecap(
            listening: [.init(questionId: "a", asked: true, understood: true)],
            screen: [.init(questionId: "s1", asked: true), .init(questionId: "s2", asked: false)]
        )
        let lines = SceneWalkRecapLines.rows(recap, scene: self.scene)
        #expect(try lines.listening == [.understood(self.question("a"))])
        #expect(lines.screen.map(\.0.id.rawValue) == ["s1", "s2"])
        #expect(lines.screen.map(\.asked) == [true, false])
    }

    @Test
    func aScreenQuestionListedAsListeningIsNotShownThere() {
        let recap = SceneWalkRecap(
            listening: [.init(questionId: "s1", asked: true, understood: true)], screen: []
        )
        #expect(SceneWalkRecapLines.rows(recap, scene: self.scene).listening.isEmpty)
    }
}
