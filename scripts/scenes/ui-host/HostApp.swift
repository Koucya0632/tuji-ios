import SwiftUI
import CryptoKit

@MainActor @Observable
final class HostModel {
    let settings = SettingsStore()
    let words = WordsStore()
    let focus = StudyFocus()
    let session: ScenePracticeSession
    var responseCalls = 0
    private var request = 0
    init() {
        let url = Bundle.main.url(forResource: "au-tutorial-action-schema4", withExtension: "json")!
        let bytes = try! Data(contentsOf: url)
        precondition(SHA256.hash(data: bytes).map { String(format: "%02x", $0) }
            .joined() == "8ea87f98dd950a44001d2a407c0132a8146ec451a7ce69e34c6fe02b602efc53")
        do { _ = try JSONDecoder().decode(PracticeScene.self, from: bytes)
            fatalError("raw fixture unexpectedly decoded")
        } catch let DecodingError.keyNotFound(key, _) { precondition(key.stringValue == "wordIds") }
        catch { fatalError("unexpected raw fixture error") }
        var obj = try! JSONSerialization.jsonObject(with: bytes) as! [String: Any]
        var qs = obj["questions"] as! [[String: Any]]
        let missing = qs.indices.filter { qs[$0]["wordIds"] == nil }
        precondition(missing.count == 5)
        for i in missing {
            qs[i]["wordIds"] = [String]()
        }
        obj["questions"] = qs
        let scene = try! JSONDecoder().decode(PracticeScene.self, from: JSONSerialization.data(withJSONObject: obj))
        let store = SceneProgressStore(directory: FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString))
        store.use(account: UUID())
        if ProcessInfo.processInfo.arguments.contains("review") {
            store.update { book in
                for q in scene.questions {
                    var progress = QuestionProgress()
                    progress.stage = .awaitingReview(due: LocalDay(year: 2000, month: 1, day: 1))
                    book.questions[q.id] = progress
                }
            }
        }
        if ProcessInfo.processInfo.arguments.contains("hans") { settings.current.uiLanguage = .zhHans }
        session = ScenePracticeSession(scene: scene, store: store)
    }

    var playback: ScenePracticePlayback {
        ScenePracticePlayback(
            playLine: { _, _, _ in self.request += 1
                return self.request
            },
            sayReply: { _, _ in fatalError("unexpected stage reply") },
            playResponse: { _, _ in self.responseCalls += 1
                self.request += 1
                return self.request
            },
            stop: { _ in }
        )
    }
}

@main
struct IsolatedSceneHost: App {
    @State private var model = HostModel()
    var body: some Scene {
        WindowGroup {
            ZStack(alignment: .topLeading) {
                ScenePracticeView(
                    sceneId: SceneID(rawValue: "au-tutorial"),
                    user: nil,
                    injectedSession: model.session,
                    playback: model.playback
                )
                .environment(model.settings).environment(model.words).environment(model.focus)
                Text("fake response calls: \(model.responseCalls)")
                    .accessibilityIdentifier("fake-response-calls").allowsHitTesting(false)
            }
        }
    }
}
