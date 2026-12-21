import Foundation
import Testing
@testable import Tuji

struct StationTransferDecodeTests {
    @Test @MainActor
    func proposedRevealFlagProtectsPreviewLinksForFixedDraft() throws {
        func diagnostic(_ name: String, sha: String, singleQuestion: Bool = false) throws -> PracticeScene {
            let url = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
                .appendingPathComponent("Fixtures/\(name)")
            let data = try Data(contentsOf: url)
            #expect(SceneFixture.sha256(data) == sha)
            var root = try #require(JSONSerialization.jsonObject(with: data) as? [String: Any])
            var questions = try #require(root["questions"] as? [[String: Any]])
            let index = try #require(questions
                .firstIndex { $0["id"] as? String == "station-transfer.transfer-station" })
            #expect(questions[index]["wordIds"] == nil)
            // A fake ID for this diagnostic, not an atlas decision.
            questions[index]["wordIds"] = ["test-transfer-word"]
            root["questions"] = singleQuestion ? [questions[index]] : questions
            if singleQuestion { root.removeValue(forKey: "stage") }
            return try JSONDecoder().decode(PracticeScene.self, from: JSONSerialization.data(withJSONObject: root))
        }

        let old = try diagnostic(
            "station-transfer-working.json",
            sha: "3707a14e1716dc175d0f8df3207c77fc71473549a7e7d2cbe1b131f0e8cfdfe6"
        )
        let proposed = try diagnostic(
            "station-transfer-reveal-candidate.json",
            sha: "d1551457f9a71478274a4836491318fd38a28b35ab4b424f891f277c484d6418"
        )
        let oldQuestion = try #require(old.questions.first { $0.id.rawValue == "station-transfer.transfer-station" })
        let protected = try #require(proposed.questions.first { $0.id.rawValue == "station-transfer.transfer-station" })
        #expect(!oldQuestion.hidesPreviewContent)
        #expect(!SceneLinks.mentions(of: "test-transfer-word", in: SceneCatalog(scenes: [old]), excluding: nil).isEmpty)
        #expect(protected.hidesPreviewContent)
        #expect(protected.previewMeaning == nil)
        #expect(protected.lookLine == nil)
        #expect(SceneLinks.mentions(of: "test-transfer-word", in: SceneCatalog(scenes: [proposed]), excluding: nil)
            .isEmpty)
        #expect(SceneLinks.scenes(
            forTopic: "test", topicOf: ["test-transfer-word": "test"], in: SceneCatalog(scenes: [proposed])
        ).isEmpty)
        // The real question in a one-question synthetic session; no audio or atlas is loaded.
        let isolated = try diagnostic(
            "station-transfer-reveal-candidate.json",
            sha: "d1551457f9a71478274a4836491318fd38a28b35ab4b424f891f277c484d6418",
            singleQuestion: true
        )
        let question = try #require(isolated.questions.first)
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent(
            UUID().uuidString,
            isDirectory: true
        )
        try FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
        defer { try? FileManager.default.removeItem(at: directory) }
        let store = SceneProgressStore(directory: directory)
        store.use(account: UUID())
        let session = ScenePracticeSession(scene: isolated, store: store)
        let presentation = session.presentationID
        #expect(!session.canOpenRelatedWord("test-transfer-word", questionID: question.id, presentation: presentation))
        let wrong = try #require(question.choices.first { !$0.correct })
        let correct = try #require(question.choices.first { $0.correct })
        #expect(session.answer(wrong.id, presentation: presentation))
        #expect(!session.canOpenRelatedWord("test-transfer-word", questionID: question.id, presentation: presentation))
        #expect(session.answer(correct.id, presentation: presentation))
        #expect(session.canOpenRelatedWord("test-transfer-word", questionID: question.id, presentation: presentation))
    }

    @Test
    func fixedDraftNeedsWordIDsBeforeDecoding() throws {
        let fixture = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
            .appendingPathComponent("Fixtures/station-transfer-working.json")
        let source = try Data(contentsOf: fixture)
        #expect(SceneFixture.sha256(source) == "3707a14e1716dc175d0f8df3207c77fc71473549a7e7d2cbe1b131f0e8cfdfe6")
        do {
            _ = try JSONDecoder().decode(PracticeScene.self, from: source)
            Issue.record("The unchanged draft unexpectedly decoded")
        } catch let DecodingError.keyNotFound(key, _) {
            #expect(key.stringValue == "wordIds")
        }

        var root = try #require(JSONSerialization.jsonObject(with: source) as? [String: Any])
        var questions = try #require(root["questions"] as? [[String: Any]])
        let index = try #require(questions.firstIndex { $0["id"] as? String == "station-transfer.transfer-station" })
        #expect(questions[index]["wordIds"] == nil)
        // Only a diagnostic placeholder; this does not decide the vocabulary.
        questions[index]["wordIds"] = [String]()
        root["questions"] = questions
        let diagnostic = try JSONSerialization.data(withJSONObject: root)
        let scene = try JSONDecoder().decode(PracticeScene.self, from: diagnostic)
        #expect(scene.questions.count == 6)
        #expect(scene.questions[index].wordIds.isEmpty)
    }
}
