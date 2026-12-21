import Foundation
import Testing
@testable import Tuji

struct StationTransferDecodeTests {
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
