#if DEBUG
import CryptoKit
import SwiftUI

/// UI-test-only scenario: synthetic silent content from an in-memory remote.
@MainActor
struct SceneDeliveryDemo: View {
    static var requested: Bool {
        ProcessInfo.processInfo.arguments.contains("--scene-delivery-ui-test")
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

    static func makeLibrary() -> SceneLibrary {
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent("scene-delivery-\(UUID().uuidString)")
        let bundle = SceneBundle(catalog: SceneCatalog(scenes: [])) { _, _ in false }
        return SceneLibrary(
            bundle: bundle, store: SceneStore(directory: dir), remote: SceneDeliveryRemote(),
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
            }
        }
        .task { await self.library.refresh(destination: .japan, tier: .free) }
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

private struct SceneDeliveryRemote: SceneRemote {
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
    private static let bytes = Data(#"{"packageVersion":1,"scene":\#(scene),"media":[]}"#.utf8)
    private static let fileName = SHA256.hash(data: bytes).map { String(format: "%02x", $0) }.joined() + ".json"

    func index() async throws -> RemoteSceneIndex {
        let id = SceneID(rawValue: "fixture-delivery")
        let title = LocalizedText(zhHant: "Fixture", zhHans: "Fixture", en: "Fixture")
        return RemoteSceneIndex(
            channel: .published, catalogRevision: 1, code: nil, filesBase: URL(string: "https://fixture.invalid")!,
            groups: [.init(id: "fixture", title: title, scenes: [id])],
            scenes: [.init(
                id: id,
                revision: 1,
                schemaVersion: 4,
                destination: "japan",
                package: Self.fileName,
                draft: nil
            )]
        )
    }

    func file(_ name: String, base: URL, onAnyNetwork: Bool) async throws -> Data {
        guard name == Self.fileName else { throw CocoaError(.fileNoSuchFile) }
        return Self.bytes
    }
}
#endif
