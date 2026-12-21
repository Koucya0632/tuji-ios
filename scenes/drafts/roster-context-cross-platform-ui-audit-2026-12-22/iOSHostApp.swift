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
        let url = Bundle.main.url(forResource: "clockin", withExtension: "json")!
        let bytes = try! Data(contentsOf: url)
        precondition(SHA256.hash(data: bytes).map { String(format: "%02x", $0) }
            .joined() == "491f20ea22363fa93e5c0125efc6280d5c77faad339c0192dab503bd87729e03")
        do { _ = try JSONDecoder().decode(PracticeScene.self, from: bytes)
            fatalError("raw fixture unexpectedly decoded")
        } catch let DecodingError.keyNotFound(key, _) { precondition(key.stringValue == "wordIds") }
        catch { fatalError("unexpected raw fixture error") }
        var obj = try! JSONSerialization.jsonObject(with: bytes) as! [String: Any]
        var qs = obj["questions"] as! [[String: Any]]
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
        var restoredRoot = obj
        restoredRoot["questions"] = restored
        precondition(NSDictionary(dictionary: restoredRoot).isEqual(to: obj))
        if ProcessInfo.processInfo.arguments.contains("protectedViews") {
            if !ProcessInfo.processInfo.arguments.contains("contextOnly") {
                qs[0]["wordReveal"] = "afterResolution"
            }
            qs[0]["goal"] = ["zh-Hant": "SECRET_GOAL", "zh-Hans": "SECRET_GOAL"]
            qs[1]["goal"] = ["zh-Hant": "LEGACY_GOAL", "zh-Hans": "LEGACY_GOAL"]
        }
        if ProcessInfo.processInfo.arguments.contains("protectedWords") {
            for index in 0...1 {
                qs[index]["wordIds"] = ["SECRET_WORD_\(index)"]
                qs[index]["wordReveal"] = "afterResolution"
            }
        }
        if ProcessInfo.processInfo.arguments.contains("contextOnly") {
            qs[0]["beforeQuestion"] = ["zh-Hant": "已登入虛構 app", "zh-Hans": "已登录虚构 app"]
            var phrasings = qs[0]["phrasings"] as! [[String: Any]]
            phrasings[0]["screen"] = [
                "heading": "Example app",
                "interaction": "context-only",
                "buttons": [
                    ["choiceId": "a", "text": "Clock in"],
                    ["choiceId": "b", "text": "Roster"],
                    ["choiceId": "c", "text": "Help"]
                ]
            ]
            qs[0]["phrasings"] = phrasings
        }
        if ProcessInfo.processInfo.arguments.contains("readOnly") {
            qs[0]["kind"] = "screen"
            qs[0]["goal"] = ["zh-Hant": "SECRET_GOAL", "zh-Hans": "SECRET_GOAL"]
            qs[0]["beforeQuestion"] = ["zh-Hant": "題前背景", "zh-Hans": "题前背景"]
            var phrasings = qs[0]["phrasings"] as! [[String: Any]]
            let orders = [["a", "c", "b"], ["b", "a", "c"], ["c", "b", "a"]]
            for index in phrasings.indices {
                phrasings[index]["speaker"] = "screen"
                phrasings[index]["text"] = NSNull()
                phrasings[index]["voice"] = NSNull()
                phrasings[index]["audio"] = NSNull()
                phrasings[index]["screen"] = [
                    "heading": "Tap card",
                    "buttons": [],
                    "interaction": "read-only",
                    "choiceOrder": orders[index]
                ]
            }
            qs[0]["phrasings"] = phrasings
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
                    if ProcessInfo.processInfo.arguments.contains("fastReview") { progress.passes = 1 }
                    book.questions[q.id] = progress
                }
            }
        }
        if ProcessInfo.processInfo.arguments.contains("hans") { settings.current.uiLanguage = .zhHans }
        if ProcessInfo.processInfo.arguments.contains("english") { settings.current.uiLanguage = .en }
        if ProcessInfo.processInfo.arguments.contains("japanese") { settings.current.uiLanguage = .ja }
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
                if ProcessInfo.processInfo.arguments.contains("protectedViews") {
                    VStack {
                        SceneProtectedDetail(question: model.session.scene.questions[0], language: .ja) {
                            Text("SECRET_DETAIL")
                        }
                        SceneProtectedDetail(question: model.session.scene.questions[1], language: .ja) {
                            Text("LEGACY_DETAIL")
                        }
                        if ProcessInfo.processInfo.arguments.contains("contextOnly") {
                            Text(model.session.scene.questions[0].lookLine == nil ? "protected-no-line" : "leaked-line")
                            Text(model.session.scene.questions[0]
                                .previewMeaning == nil ? "protected-no-meaning" : "leaked-meaning")
                            Text(model.session.scene.questions[1]
                                .lookLine == nil ? "missing-legacy-line" : "legacy-line")
                        }
                        SceneWalkRecapGoalText(question: model.session.scene.questions[0], language: .ja)
                        SceneWalkRecapGoalText(question: model.session.scene.questions[1], language: .ja)
                    }
                } else {
                    ScenePracticeView(
                        sceneId: SceneID(rawValue: "au-first-shift"),
                        user: nil,
                        injectedSession: model.session,
                        playback: model.playback
                    )
                    .environment(model.settings).environment(model.words).environment(model.focus)
                }
                Text(model.session.currentStep?.phrasing.id.rawValue ?? "none")
                    .accessibilityIdentifier("audit-phrasing")
                Text("fake response calls: \(model.responseCalls)")
                    .accessibilityIdentifier("fake-response-calls").allowsHitTesting(false)
            }
        }
    }
}
