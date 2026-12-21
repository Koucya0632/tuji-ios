import Foundation
import Testing
@testable import Tuji

struct AirportBusProgressDiagnosticTests {
    private func draft(_ name: String, sha: String) throws -> PracticeScene {
        let file = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
            .appendingPathComponent("Fixtures/airport-bus/\(name)")
        let data = try Data(contentsOf: file)
        #expect(SceneFixture.sha256(data) == sha)
        var root = try #require(JSONSerialization.jsonObject(with: data) as? [String: Any])
        var questions = try #require(root["questions"] as? [[String: Any]])
        for index in questions.indices {
            #expect(questions[index]["wordIds"] == nil)
            questions[index]["wordIds"] = [String]() // Diagnostic only, not a vocabulary decision.
        }
        root["questions"] = questions
        return try JSONDecoder().decode(PracticeScene.self, from: JSONSerialization.data(withJSONObject: root))
    }

    @Test
    func renamedReviewCanBeSelectedWithOldProgress() throws {
        let before = try draft("before.json", sha: "ff1aca7d1be8aba66043db75175d5b241cc07815eb5483e1843e510ac38f332d")
        let after = try draft("after.json", sha: "6b32b233db02b793320ddd00d7e7b761edb06e4cc2a563e75c112c14cb16be1f")
        let stable = try draft("stable.json", sha: "13b29d0a2f8e46a6b8f3f9c8674666f257b8cf393b10f089aadd8bae731039b1")
        #expect(before.questions.count == 6)
        for old in before.questions {
            let new = try #require(after.questions.first { $0.id == old.id })
            let fixed = try #require(stable.questions.first { $0.id == old.id })
            let oldP2 = try #require(old.phrasings.first { $0.id.rawValue.hasSuffix(".p2") })
            let newP2 = try #require(new.phrasings.first { $0.id.rawValue.hasSuffix(".p2.accepted-kore") })
            let p3 = try #require(old.phrasings.first { $0.id.rawValue.hasSuffix(".p3") })
            #expect(try #require(oldP2.spoken).text == #require(newP2.spoken).text)
            let progress = QuestionProgress(stage: .reviewed, usedPhrasingIds: [oldP2.id, p3.id], passes: 0)
            #expect(ScenePractice.phrasing(for: old, progress: progress, mode: .rehearsal)?.id == p3.id)
            #expect(ScenePractice.phrasing(for: new, progress: progress, mode: .rehearsal)?.id == newP2.id)
            #expect(ScenePractice.phrasing(for: fixed, progress: progress, mode: .rehearsal)?.id == p3.id)
            let fixedP2 = try #require(fixed.phrasings.first { $0.id == oldP2.id })
            #expect(try #require(oldP2.spoken).text == #require(fixedP2.spoken).text)
            #expect(try #require(fixedP2.spoken).audio == "\(oldP2.id.rawValue).mp3")
        }
    }
}
