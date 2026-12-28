import Foundation

@main
struct Audit {
    @MainActor
    static func main() throws {
        let data =
            try Data(contentsOf: URL(fileURLWithPath: ProcessInfo.processInfo.environment["TUJI_AUDIT_FIXTURE"]!))
        do { _ = try JSONDecoder().decode(PracticeScene.self, from: data)
            fatalError("raw unexpectedly accepted")
        } catch { print("raw decoding fails as expected: \(error)") }
        var json = try JSONSerialization.jsonObject(with: data) as! [String: Any]
        var qs = json["questions"] as! [[String: Any]]
        let originalQuestions = qs
        let missing = qs.indices.filter { qs[$0]["wordIds"] == nil }
        let expected: Set = ["au-first-shift.break", "au-first-shift.closing", "au-first-shift.help"]
        precondition(Set(missing.map { qs[$0]["id"] as! String }) == expected)
        var negative = originalQuestions
        let clockIndex = negative.firstIndex { $0["id"] as? String == "au-first-shift.clock-in" }!
        negative[clockIndex].removeValue(forKey: "wordIds")
        precondition(Set(negative.filter { $0["wordIds"] == nil }.map { $0["id"] as! String }) != expected)
        for i in missing {
            qs[i]["wordIds"] = [String]()
        }
        var restored = qs
        for i in missing {
            restored[i].removeValue(forKey: "wordIds")
        }
        precondition(NSArray(array: restored).isEqual(to: originalQuestions))
        var restoredRoot = json
        restoredRoot["questions"] = restored
        precondition(NSDictionary(dictionary: restoredRoot).isEqual(to: json))
        json["questions"] = qs
        let patched = try JSONSerialization.data(withJSONObject: json)
        let scene = try JSONDecoder().decode(PracticeScene.self, from: patched)
        let q = scene.questions.first { $0.id.rawValue == "au-first-shift.clock-in" }!
        precondition(q.phrasings.count == 3 && q.phrasings[0].screen?.interaction == .contextOnly && q.phrasings[1]
            .screen == nil && q.phrasings[2].screen == nil)
        precondition(q.beforeQuestion?.zhHant == q.goal.zhHant && q.beforeQuestion?.zhHans == q.goal.zhHans)
        precondition(q.hidesPreviewContent && q.lookLine == nil && q.response.action != nil)
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer {
            try? FileManager.default.removeItem(at: directory)
            precondition(!FileManager.default.fileExists(atPath: directory.path), "temporary progress cleanup failed")
        }
        let store = SceneProgressStore(directory: directory)
        store.use(account: UUID())
        let session = ScenePracticeSession(scene: scene, store: store)
        precondition(session.currentQuestion?.id == q.id && session.awaitingBeforeQuestion)
        let id = session.presentationID
        precondition(!session.answer("a", presentation: id))
        precondition(session.beginQuestion(presentation: id))
        precondition(session.answer("b", presentation: id))
        if case .practising(_, .answeredWrong) = session.phase {} else { fatalError("wrong phase") }
        precondition(session.answer("a", presentation: id))
        if case .practising(_, .revealed) = session.phase {} else { fatalError("reveal phase") }
        print("iOS fixed source: context gate/wrong/reveal/preview PASS; added empty wordIds solely in memory")
    }
}
