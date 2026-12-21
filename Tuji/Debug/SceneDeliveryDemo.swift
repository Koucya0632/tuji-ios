#if DEBUG
import CryptoKit
import AVFoundation
import SwiftUI

/// UI-test-only scenario: synthetic silent content from an in-memory remote.
@MainActor
struct SceneDeliveryDemo: View {
    private static let remote = SceneDeliveryRemote()
    /// Generated silence lasts longer than the revision and stop timeouts, so
    /// natural completion cannot satisfy the UI test's stop assertion.
    private static let silentClip: URL = {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("scene-test-\(UUID()).caf")
        let format = AVAudioFormat(standardFormatWithSampleRate: 44_100, channels: 1)!
        let buffer = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: 44_100 * 60)!
        buffer.frameLength = buffer.frameCapacity
        let samples = buffer.floatChannelData![0]
        for i in 0..<Int(buffer.frameLength) {
            samples[i] = 0
        }
        let file = try! AVAudioFile(forWriting: url, settings: format.settings)
        try! file.write(from: buffer)
        return url
    }()

    static var audioTestPlayback: ScenePracticePlayback? {
        guard ProcessInfo.processInfo.arguments.contains("--scene-audio-access-ui-test") else { return nil }
        return ScenePracticePlayback(
            playLine: { line, scene, rate in
                var fixture = scene
                fixture.media.files[line.audio] = Self.silentClip
                return SceneAudio.play(line, in: fixture, rate: rate)
            },
            sayReply: ScenePracticePlayback.live.sayReply,
            playResponse: ScenePracticePlayback.live.playResponse,
            stop: ScenePracticePlayback.live.stop
        )
    }

    static var requested: Bool {
        ProcessInfo.processInfo.arguments.contains("--scene-delivery-ui-test")
    }

    static var wordFixtureRequested: Bool {
        ProcessInfo.processInfo.arguments.contains("--scene-protected-word-ui-test")
    }

    static func delayCacheForTest() async {
        guard self.requested,
              ProcessInfo.processInfo.arguments.contains("--scene-delay-cache-ui-test")
        else { return }
        try? await Task.sleep(for: .seconds(20))
    }

    private let user = SessionUser(id: UUID(), email: nil, username: nil, nickname: nil, avatar: nil)
    private let updates = AppUpdateStore(lookup: SceneDeliveryUpdateLookup())
    @State private var library: SceneLibrary
    @State private var fixtureWords = WordsStore(repository: SceneDeliveryCatalog())
    @State private var revisionReady = false

    static func makeLibrary() -> SceneLibrary {
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent("scene-delivery-\(UUID().uuidString)")
        let bundle = SceneBundle(catalog: SceneCatalog(scenes: [])) { _, _ in false }
        return SceneLibrary(
            bundle: bundle, store: SceneStore(directory: dir), remote: Self.remote,
            network: SceneDeliveryNetwork(), checksEveryTime: true
        )
    }

    init() {
        SettingsStore.shared.setLearningDirection(.zhJa, persist: false)
        if ProcessInfo.processInfo.arguments.contains("--scene-today-shell-ui-test") {
            OnboardingState.shared.tourDone = true
        }
        self._library = State(initialValue: SceneLibrary.shared)
    }

    var body: some View {
        Group {
            if ProcessInfo.processInfo.arguments.contains("--scene-today-shell-ui-test") {
                MainTabsView(user: self.user)
                    .environment(self.updates)
            } else {
                NavigationStack {
                    NavigationLink("Open scene list", value: NavRoute.sceneList)
                        .tujiNavDestinations(user: self.user)
                }
                .environment(Self.wordFixtureRequested ? self.fixtureWords : WordsStore.shared)
            }
        }
        .overlay(alignment: .topTrailing) {
            if ProcessInfo.processInfo.arguments.contains("--scene-access-change-ui-test") ||
                ProcessInfo.processInfo.arguments.contains("--scene-audio-access-ui-test") ||
                ProcessInfo.processInfo.arguments.contains("--scene-free-change-ui-test")
            {
                VStack {
                    Button("Change test access") {
                        Task {
                            let paid = !ProcessInfo.processInfo.arguments.contains("--scene-free-change-ui-test")
                            await Self.remote.changeRevision(lifetime: paid)
                            await self.library.refresh(destination: .japan, tier: .free)
                            let scene = self.library.catalog.scene(SceneID(rawValue: "fixture-delivery"))
                            self.revisionReady = scene?.revision == 2 && scene?.access == (paid ? .lifetime : .free)
                        }
                    }
                    if self.revisionReady { Text("Fixture revision 2 ready") }
                    if ProcessInfo.processInfo.arguments.contains("--scene-audio-access-ui-test"),
                       let playback = SpeechService.shared.playback
                    {
                        if playback.phase == .playing, !playback.usedFallback { Text("Synthetic audio playing") }
                        if playback.phase == .stopped { Text("Synthetic audio stopped") }
                    }
                }
                .padding(4)
                .background(.white)
            }
        }
        .task {
            if Self.wordFixtureRequested { await self.fixtureWords.loadIfNeeded() }
            await self.library.refresh(destination: .japan, tier: .free)
        }
    }
}

private struct SceneDeliveryUpdateLookup: AppStoreVersionLookup {
    func latestRelease() async throws -> AppStoreRelease? {
        nil
    }
}

@MainActor
private final class SceneDeliveryNetwork: SceneNetwork {
    let isConnected = true
    let allowsAutoDownload = true
}

private actor SceneDeliveryRemote: SceneRemote {
    private var revision = 1
    private var lifetime = false
    func changeRevision(lifetime: Bool) {
        self.revision = 2
        self.lifetime = lifetime
    }

    private static let scene = #"""
    {"schemaVersion":4,"id":"fixture-delivery","revision":1,"destination":"japan",
     "audience":{"primary":"travel"},"access":"free",
     "title":{"zh-Hant":"Schema 4 route test","zh-Hans":"Schema 4 route test","en":"Schema 4 route test"},
     "summary":{"zh-Hant":"Synthetic scene","zh-Hans":"Synthetic scene","en":"Synthetic scene"},"questions":[{
     "id":"fixture-delivery.q1","kind":"screen",
     "goal":{"zh-Hant":"SECRET GOAL","zh-Hans":"SECRET GOAL","en":"SECRET GOAL"},
     "beforeQuestion":{"zh-Hant":"Neutral context","zh-Hans":"Neutral context","en":"Neutral context"},
     "wordReveal":"afterResolution","wordIds":["door"],
     "phrasings":[{"id":"fixture-delivery.q1.p1","role":"first","speaker":"screen","speed":"normal","ambience":false,
       "screen":{"heading":"Synthetic screen","buttons":[],"interaction":"read-only","choiceOrder":["a","b"]}}],
     "choices":[{"id":"a","text":{"zh-Hant":"Correct choice","zh-Hans":"Correct choice","en":"Correct choice"},"correct":true},
       {"id":"b","text":{"zh-Hant":"Wrong choice","zh-Hans":"Wrong choice","en":"Wrong choice"},"correct":false}],
     "response":{"text":"OK"},"explanation":{"zh-Hant":"Explanation","zh-Hans":"Explanation","en":"Explanation"}}]}
    """#
    private static let effectiveScene: String = {
        let base = SceneDeliveryDemo.wordFixtureRequested
            ? scene.replacingOccurrences(of: "\"wordIds\":[\"door\"]", with: "\"wordIds\":[\"fixture-protected-word\"]")
            : scene
        guard ProcessInfo.processInfo.arguments.contains("--scene-audio-access-ui-test") else { return base }
        let spoken = #"""
        "phrasings":[{"id":"fixture-delivery.q1.p1","role":"first","speaker":"staff","speed":"normal","ambience":false,
          "text":"Synthetic silence","voice":"test","audio":"silence.caf"}],
        """#
        let start = base.range(of: "\"phrasings\":[")!.lowerBound
        let end = base.range(of: "\"choices\":[", range: start..<base.endIndex)!.lowerBound
        let content = String(base[..<start]) + spoken + String(base[end...])
        return content.replacingOccurrences(of: "\"kind\":\"screen\"", with: "\"kind\":\"listening\"")
    }()

    private static let bytes = Data(#"{"packageVersion":1,"scene":\#(effectiveScene),"media":[]}"#.utf8)
    private static let fileName = SHA256.hash(data: bytes).map { String(format: "%02x", $0) }.joined() + ".json"
    private static let freeScene = effectiveScene.replacingOccurrences(of: "\"revision\":1", with: "\"revision\":2")
    private static let freeBytes = Data(#"{"packageVersion":1,"scene":\#(freeScene),"media":[]}"#.utf8)
    private static let freeFile = SHA256.hash(data: freeBytes).map { String(format: "%02x", $0) }.joined() + ".json"
    private static let lifetimeScene = freeScene
        .replacingOccurrences(of: "\"access\":\"free\"", with: "\"access\":\"lifetime\"")
    private static let lifetimeBytes = Data(#"{"packageVersion":1,"scene":\#(lifetimeScene),"media":[]}"#.utf8)
    private static let lifetimeFile = SHA256.hash(data: lifetimeBytes).map { String(
        format: "%02x",
        $0
    ) }.joined() + ".json"

    func index() async throws -> RemoteSceneIndex {
        let id = SceneID(rawValue: "fixture-delivery")
        let title = LocalizedText(zhHant: "Fixture", zhHans: "Fixture", en: "Fixture")
        return RemoteSceneIndex(
            channel: .published, catalogRevision: self.revision, code: nil,
            filesBase: URL(string: "https://fixture.invalid")!,
            groups: [.init(id: "fixture", title: title, scenes: [id])],
            scenes: [.init(
                id: id,
                revision: self.revision,
                schemaVersion: 4,
                destination: "japan",
                package: self.revision == 1 ? Self.fileName : (self.lifetime ? Self.lifetimeFile : Self.freeFile),
                draft: nil
            )]
        )
    }

    func file(_ name: String, base: URL, onAnyNetwork: Bool) async throws -> Data {
        if name == Self.fileName { return Self.bytes }
        if name == Self.freeFile { return Self.freeBytes }
        if name == Self.lifetimeFile { return Self.lifetimeBytes }
        throw CocoaError(.fileNoSuchFile)
    }
}

@MainActor
private struct SceneDeliveryCatalog: CatalogRepository {
    func loadCategories(lang: String, learning: String) async throws -> CategoriesResponse {
        throw FixtureError.unused
    }

    func loadWords(lang: String, learning: String) async throws -> WordsListResponse {
        WordsListResponse(words: [CardWord(
            id: "fixture-protected-word", word: "SYNTHETIC SECRET WORD", chinese: "Fixture meaning",
            imageUrl: "", category: "fixture", pronunciation: ""
        )], total: 1)
    }

    func loadCustomWords(lang: String, learning: String) async throws -> WordsListResponse {
        WordsListResponse(words: [], total: 0)
    }

    func loadSavedWords(lang: String, learning: String) async throws -> WordsListResponse {
        WordsListResponse(words: [], total: 0)
    }

    func search(_ query: String) async throws -> SearchResponse {
        throw FixtureError.unused
    }

    func word(id: String, lang: String, learning: String) async throws -> Word {
        throw FixtureError.unused
    }

    private enum FixtureError: Error { case unused }
}
#endif
