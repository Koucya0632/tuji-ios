import SwiftUI
import CryptoKit

@MainActor @Observable
final class HostModel {
    let settings = SettingsStore()
    let words = WordsStore()
    let focus = StudyFocus()
    let session: ScenePracticeSession
    let scene: PracticeScene
    let store: SceneProgressStore
    let account: UUID
    let progressFile: URL
    let readFailure: Bool
    let saveFailure: Bool
    let saveDirectory: URL
    var showErrorPage = true
    var cacheReady = false
    var responseCalls = 0
    private var request = 0
    var requestCount: Int {
        request
    }

    init() {
        let icBalance = ProcessInfo.processInfo.arguments.contains("icBalance")
        let stationTransfer = ProcessInfo.processInfo.arguments.contains("stationTransfer")
        let citybusDoor = ProcessInfo.processInfo.arguments.contains("citybusDoor")
        let cashierCustomer = ProcessInfo.processInfo.arguments.contains("cashierCustomer")
        let wardResidence = ProcessInfo.processInfo.arguments.contains("wardResidence")
        let auPortal = ProcessInfo.processInfo.arguments.contains("auPortal03") ||
            ProcessInfo.processInfo.arguments.contains("auPortal05")
        let name = auPortal ? "au-tutorial-portal-candidate" : stationTransfer ? "station-transfer-reveal-candidate" : citybusDoor ? "citybus-door-candidate" :
            cashierCustomer ? "cashier-candidate" : wardResidence ? "ward-move02-candidate" : icBalance ?
            "ic-topup05-candidate" : "au-tutorial-action-schema4"
        let url = Bundle.main.url(forResource: name, withExtension: "json")!
        let bytes = try! Data(contentsOf: url)
        let expected = auPortal ? "8ce5e9769ffc5182bdc3ba26c6f33629ef5ccf57292f8aaa6041944abb357082"
            : stationTransfer ? "d1551457f9a71478274a4836491318fd38a28b35ab4b424f891f277c484d6418"
            : citybusDoor ? "d6842d231eedeb59550b2132b2e5515cf1668416fd43f0e02516892497866af5"
            : cashierCustomer ? "113c3649e70903dda28b7059b0dc0b3840df20b1ee557d35dc1987cc41b1bc73"
            : wardResidence ? "b932c25de6519b300ed674dbd57b93cbed53ba357c5ad19dae7a9a74f69d14a9"
            : icBalance ? "445caeed20a4e0c8ce58f3ee0cae225df0b43a4e8e56e3d07a2e46df51796141"
            : "8ea87f98dd950a44001d2a407c0132a8146ec451a7ce69e34c6fe02b602efc53"
        precondition(SHA256.hash(data: bytes).map { String(format: "%02x", $0) }.joined() == expected)
        if !icBalance && !wardResidence && !cashierCustomer && !citybusDoor {
            do { _ = try JSONDecoder().decode(PracticeScene.self, from: bytes)
                fatalError("raw fixture unexpectedly decoded")
            } catch let DecodingError.keyNotFound(key, _) { precondition(key.stringValue == "wordIds") }
            catch { fatalError("unexpected raw fixture error") }
        }
        var obj = try! JSONSerialization.jsonObject(with: bytes) as! [String: Any]
        var qs = obj["questions"] as! [[String: Any]]
        if auPortal {
            let suffix = ProcessInfo.processInfo.arguments.contains("auPortal03") ? "03" : "05"
            qs = qs.filter { ($0["id"] as? String) == "au-tutorial.tutorial-\(suffix)" }
            precondition(qs.count == 1 && (qs[0]["wordIds"] as? [String]) == ["student-portal"])
            precondition((qs[0]["wordReveal"] as? String) == "afterResolution")
        } else if stationTransfer {
            qs = qs.filter { ($0["id"] as? String) == "station-transfer.transfer-station" }
            precondition(qs
                .count == 1 && qs[0]["wordIds"] == nil && (qs[0]["wordReveal"] as? String) == "afterResolution")
            // Test-only fake ID. It is not an approved atlas reference.
            qs[0]["wordIds"] = ["test-transfer-word"]
        } else if citybusDoor {
            qs = qs.filter { ($0["id"] as? String) == "city-bus.front-door" }
            precondition(qs.count == 1 && (qs[0]["wordIds"] as? [String]) == ["door"])
        } else if cashierCustomer {
            qs = qs.filter { ($0["id"] as? String) == "konbini-cashier-shift.konbini-05" }
            precondition(qs.count == 1 && qs[0]["wordIds"] != nil)
            if ProcessInfo.processInfo.arguments.contains("customerScreen") {
                // Synthetic screen variant tests the screen replay control's accessibility label.
                qs[0]["kind"] = "screen"
                var phrasings = qs[0]["phrasings"] as! [[String: Any]]
                for index in phrasings.indices {
                    phrasings[index]["screen"] = ["heading": "Example", "buttons": [
                        ["choiceId": "a", "text": "A"], ["choiceId": "b", "text": "B"], ["choiceId": "c", "text": "C"]
                    ]]
                }
                qs[0]["phrasings"] = phrasings
            }
        } else if wardResidence {
            qs = qs.filter { ($0["id"] as? String) == "ward-office-move-in.move-02" }
            precondition(qs.count == 1)
            var phrasings = qs[0]["phrasings"] as! [[String: Any]]
            for index in phrasings.indices {
                precondition(phrasings[index]["role"] == nil)
                // Test-only scaffolding; not an approval of the missing role order.
                phrasings[index]["role"] = index == 0 ? "first" : "review"
            }
            qs[0]["phrasings"] = phrasings
        } else if icBalance {
            qs = qs.filter { ($0["id"] as? String) == "ic-card-top-up.topup-05" }
            precondition(qs.count == 1 && qs[0]["wordIds"] == nil)
            // Test-only scaffold: the candidate still has unresolved vocabulary dependencies.
            qs[0]["wordIds"] = [String]()
        } else {
            let missing = qs.indices.filter { qs[$0]["wordIds"] == nil }
            precondition(missing.count == 5)
            for i in missing {
                qs[i]["wordIds"] = [String]()
            }
        }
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
        if ProcessInfo.processInfo.arguments.contains("stagedContext") {
            qs[0]["beforeQuestion"] = ["zh-Hant": "舞台題目前提", "zh-Hans": "舞台题目前提"]
            qs[1]["beforeQuestion"] = ["zh-Hant": "第二題前提", "zh-Hans": "第二题前提"]
            let firstID = qs[0]["id"] as! String
            let secondID = qs[1]["id"] as! String
            let local = ["zh-Hant": "示範", "zh-Hans": "示范"]
            let reply: [String: Any] = [
                "id": "test-reply",
                "text": "example",
                "meaning": local,
                "result": local,
                "fits": true,
                "says": false
            ]
            obj["stage"] = [
                "routes": [[
                    "id": "test",
                    "title": local,
                    "intent": local,
                    "enter": ["zh-Hant": "進入測試", "zh-Hans": "进入测试"],
                    "questions": [firstID, secondID]
                ]],
                "steps": [
                    firstID: ["background": "fake", "replies": [reply]],
                    secondID: ["background": "fake", "replies": [reply]]
                ]
            ]
        }
        // Separate synthetic safety overlay; the checked-in fixture bytes stay unchanged.
        if ProcessInfo.processInfo.arguments.contains("syntheticSkipSafety") {
            let safety = ProcessInfo.processInfo.arguments.contains("longSkipSafety")
                ? String(repeating: "安全測試提示，請留意指示。", count: 12) : "安全測試提示"
            qs[0]["safetyAfterAttempt"] = ["zh-Hant": safety, "zh-Hans": safety]
        }
        obj["questions"] = qs
        if ProcessInfo.processInfo.arguments.contains("lockedPractice") { obj["access"] = "lifetime" }
        let scene = try! JSONDecoder().decode(PracticeScene.self, from: JSONSerialization.data(withJSONObject: obj))
        self.scene = scene
        let store = SceneProgressStore(directory: FileManager.default.temporaryDirectory
            .appendingPathComponent(UUID().uuidString))
        let account = UUID()
        self.account = account
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        let errorStore = SceneProgressStore(directory: directory)
        let readFailure = ProcessInfo.processInfo.arguments.contains("readFailure")
        self.readFailure = readFailure
        let progressFile = directory.appendingPathComponent(account.uuidString.lowercased() + ".json")
        self.progressFile = progressFile
        if readFailure {
            try! FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
            try! Data("{broken".utf8).write(to: progressFile)
        }
        let saveFailure = ProcessInfo.processInfo.arguments.contains("syntheticSaveFailure")
        let saveConflict = ProcessInfo.processInfo.arguments.contains("syntheticSaveConflict")
        self.saveFailure = saveFailure
        self.saveDirectory = directory
        let selectedStore = readFailure || saveFailure || saveConflict ? errorStore : store
        self.store = selectedStore
        selectedStore.use(account: account)
        if saveFailure {
            try! FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
            try! FileManager.default.removeItem(at: directory)
            try! Data("blocked".utf8).write(to: directory)
        }
        if saveConflict {
            try! FileManager.default.createDirectory(at: directory, withIntermediateDirectories: true)
            try! Data("external".utf8).write(to: progressFile)
        }
        if ProcessInfo.processInfo.arguments.contains("review") {
            selectedStore.update { book in
                for q in scene.questions {
                    var progress = QuestionProgress()
                    progress.stage = .awaitingReview(due: LocalDay(year: 2000, month: 1, day: 1))
                    if ProcessInfo.processInfo.arguments.contains("fastReview") { progress.passes = 1 }
                    if ProcessInfo.processInfo.arguments.contains("icThirdReview") {
                        progress.usedPhrasingIds.insert(q.phrasings[1].id)
                    }
                    book.questions[q.id] = progress
                }
            }
        }
        if ProcessInfo.processInfo.arguments.contains("hans") { settings.current.uiLanguage = .zhHans }
        if ProcessInfo.processInfo.arguments.contains("english") { settings.current.uiLanguage = .en }
        if ProcessInfo.processInfo.arguments.contains("japanese") { settings.current.uiLanguage = .ja }
        session = ScenePracticeSession(scene: scene, store: selectedStore)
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
                } else if ProcessInfo.processInfo.arguments.contains("cacheGate") {
                    NavigationStack {
                        Text("host parent").accessibilityIdentifier("host-parent")
                            .navigationDestination(isPresented: $model.showErrorPage) {
                                SceneCacheGate(ready: model.cacheReady) { practice }
                            }
                    }
                    VStack {
                        Spacer()
                        Button("finish cache") { model.cacheReady = true }
                            .accessibilityIdentifier("finish-cache-fixture")
                    }
                } else if model.readFailure || ProcessInfo.processInfo.arguments
                    .contains("lockedPractice") || ProcessInfo.processInfo.arguments.contains("missingPractice")
                {
                    NavigationStack {
                        Text("host parent").accessibilityIdentifier("host-parent")
                            .navigationDestination(isPresented: $model.showErrorPage) { practice }
                    }
                } else {
                    practice
                }
                Text("fake response calls: \(model.responseCalls)")
                    .accessibilityIdentifier("fake-response-calls").allowsHitTesting(false)
                Text("fake playback requests: \(model.requestCount)")
                    .accessibilityIdentifier("fake-playback-requests").allowsHitTesting(false)
                if model.saveFailure {
                    Button("repair save fixture") {
                        try! FileManager.default.removeItem(at: model.saveDirectory)
                        try! FileManager.default.createDirectory(
                            at: model.saveDirectory,
                            withIntermediateDirectories: true
                        )
                    }.accessibilityIdentifier("repair-save-fixture")
                }
                if model.readFailure {
                    VStack {
                        Button("repair fixture") {
                            try! JSONEncoder().encode(SceneProgressBook()).write(to: model.progressFile)
                        }.accessibilityIdentifier("repair-fixture")
                        Button("repeat same account") {
                            model.store.use(account: model.account)
                        }.accessibilityIdentifier("repeat-fixture-account")
                        Button("switch fixture account") {
                            model.store.use(account: UUID())
                            model.store.use(account: model.account)
                        }.accessibilityIdentifier("switch-fixture-account")
                    }
                }
            }
        }
    }

    private var practice: some View {
        ScenePracticeView(
            sceneId: SceneID(rawValue: ProcessInfo.processInfo.arguments
                .contains("missingPractice") ? "missing" : "au-tutorial"),
            user: model.readFailure || ProcessInfo.processInfo.arguments.contains("lockedPractice") || ProcessInfo
                .processInfo.arguments.contains("missingPractice")
                ? SessionUser(id: model.account) : nil,
            catalog: model.readFailure || ProcessInfo.processInfo.arguments.contains("lockedPractice") || ProcessInfo
                .processInfo.arguments.contains("missingPractice")
                ? SceneCatalog(testScene: model.scene) : nil,
            injectedSession: model.readFailure || ProcessInfo.processInfo.arguments
                .contains("lockedPractice") || ProcessInfo.processInfo.arguments.contains("missingPractice")
                ? nil : model.session,
            playback: model.playback,
            progressStore: model.store
        )
        .environment(model.settings).environment(model.words).environment(model.focus)
        .environment(
            \.dynamicTypeSize,
            ProcessInfo.processInfo.arguments.contains("largeSkipText") ? .accessibility3 : .large
        )
    }
}
