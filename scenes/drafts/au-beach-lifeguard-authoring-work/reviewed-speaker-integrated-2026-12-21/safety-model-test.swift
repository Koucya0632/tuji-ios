import Foundation
import CryptoKit

@main
struct SafetyModelTest {
    @MainActor
    static func main() throws {
        let raw = try Data(contentsOf: URL(fileURLWithPath: CommandLine.arguments[1]))
        let digest = SHA256.hash(data: raw).map { String(format: "%02x", $0) }.joined()
        precondition(digest == "d41af2b266d6ff0768d1df06533c06a0b200f8941571179f38e0d54ebb7349ac")
        do {
            _ = try JSONDecoder().decode(PracticeScene.self, from: raw)
            fatalError("raw content unexpectedly decoded without wordIds")
        } catch let DecodingError.keyNotFound(key, _) {
            precondition(key.stringValue == "wordIds")
        }
        var object = try JSONSerialization.jsonObject(with: raw) as! [String: Any]
        var questions = object["questions"] as! [[String: Any]]
        let missing = questions.indices.filter { questions[$0]["wordIds"] == nil }
        precondition(missing.count == 6)
        for index in missing {
            questions[index]["wordIds"] = [String]()
        }
        object["questions"] = questions
        let scene = try JSONDecoder().decode(PracticeScene.self, from: JSONSerialization.data(withJSONObject: object))
        let id = "au-beach-lifeguard.return-flags"
        let question = scene.questions.first { $0.id.rawValue == id }!
        let hant = "這是救生員在此例中的指示。若被離岸流困住，保持冷靜、漂浮，舉手並呼救，不要逆流硬游。"
        let hans = "这是救生员在此例中的指示。如果被离岸流困住，保持冷静、漂浮，举手并呼救，不要逆流硬游。"
        precondition(question.safetyAfterAttempt?.zhHant == hant && question.safetyAfterAttempt?.zhHans == hans)
        let copy = ["zh-Hant": "route", "zh-Hans": "route"]
        let routeJSON: [String: Any] = [
            "id": "return-only",
            "title": copy,
            "intent": copy,
            "enter": copy,
            "questions": [id]
        ]
        let route = try JSONDecoder().decode(StageRoute.self, from: JSONSerialization.data(withJSONObject: routeJSON))
        func session() -> ScenePracticeSession {
            let dir = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
            let store = SceneProgressStore(directory: dir)
            store.use(account: UUID())
            return ScenePracticeSession(scene: scene, store: store, route: route)
        }
        let retry = session(), token = retry.presentationID
        precondition(retry.currentQuestion?.id.rawValue == id && retry.visibleSafetyAfterAttempt == nil)
        precondition(retry.answer("b", presentation: token))
        precondition(retry.visibleSafetyAfterAttempt?.zhHant == hant && retry.visibleSafetyAfterAttempt?.zhHans == hans)
        precondition(retry.answer("a", presentation: token))
        precondition(retry.visibleSafetyAfterAttempt?.zhHant == hant && retry.visibleSafetyAfterAttempt?.zhHans == hans)
        retry.next(presentation: token)
        precondition(retry.visibleSafetyAfterAttempt == nil)
        let correct = session(), correctToken = correct.presentationID
        precondition(correct.visibleSafetyAfterAttempt == nil && correct.answer("a", presentation: correctToken))
        precondition(correct.visibleSafetyAfterAttempt?.zhHant == hant && correct.visibleSafetyAfterAttempt?
            .zhHans == hans)
        print(
            "ok actual fixed beach scene: safety hidden before, shown on wrong and correct, cleared after; six wordIds added only in memory; skip untested"
        )
    }
}
