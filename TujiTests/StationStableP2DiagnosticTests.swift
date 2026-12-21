import Foundation
import Testing
@testable import Tuji

struct StationStableP2DiagnosticTests {
    private func draft(_ name: String, sha: String) throws -> PracticeScene {
        let file = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
            .appendingPathComponent("Fixtures/station-stable/\(name)")
        let data = try Data(contentsOf: file)
        #expect(SceneFixture.sha256(data) == sha)
        var root = try #require(JSONSerialization.jsonObject(with: data) as? [String: Any])
        var questions = try #require(root["questions"] as? [[String: Any]])
        for index in questions.indices where questions[index]["wordIds"] == nil {
            questions[index]["wordIds"] = [String]() // Decoder scaffold, not an atlas decision.
        }
        root["questions"] = questions
        return try JSONDecoder().decode(PracticeScene.self, from: JSONSerialization.data(withJSONObject: root))
    }

    @Test
    func stableIDsPreserveSelectionForFiveSyntheticReviewedQuestions() throws {
        let old = try draft(
            "station-before.json",
            sha: "4b3d1544ef72ffcd39ffb5c56ff0a45a9d2cf5e13b553304c2799337969ccb72"
        )
        let renamed = try draft(
            "station-renamed.json",
            sha: "3707a14e1716dc175d0f8df3207c77fc71473549a7e7d2cbe1b131f0e8cfdfe6"
        )
        let stable = try draft(
            "station-stable.json",
            sha: "ce73372b7cf3e2e0ba56299488abeecb49a11f060970581ac82e4455970fa8e3"
        )
        let affected = renamed.questions
            .filter { $0.phrasings.contains { $0.id.rawValue.hasSuffix(".p2.accepted-kore") } }
        #expect(affected.count == 5)
        for changed in affected {
            let before = try #require(old.questions.first { $0.id == changed.id })
            let fixed = try #require(stable.questions.first { $0.id == changed.id })
            let oldP2 = try #require(before.phrasings.first { $0.id.rawValue.hasSuffix(".p2") })
            let newP2 = try #require(changed.phrasings.first { $0.id.rawValue.hasSuffix(".p2.accepted-kore") })
            let p3 = try #require(before.phrasings.first { $0.id.rawValue.hasSuffix(".p3") })
            #expect(try #require(oldP2.spoken).text == #require(newP2.spoken).text)
            let progress = QuestionProgress(stage: .reviewed, usedPhrasingIds: [oldP2.id, p3.id], passes: 0)
            #expect(ScenePractice.phrasing(for: before, progress: progress, mode: .rehearsal)?.id == p3.id)
            #expect(ScenePractice.phrasing(for: changed, progress: progress, mode: .rehearsal)?.id == newP2.id)
            #expect(ScenePractice.phrasing(for: fixed, progress: progress, mode: .rehearsal)?.id == p3.id)
            let fixedP2 = try #require(fixed.phrasings.first { $0.id == oldP2.id })
            #expect(try #require(fixedP2.spoken).text == #require(oldP2.spoken).text)
            #expect(try #require(fixedP2.spoken).audio == "\(oldP2.id.rawValue).mp3")
        }
    }
}
