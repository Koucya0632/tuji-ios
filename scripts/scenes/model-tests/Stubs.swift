// Non-session app-shell types only. Production models, planner, session and store
// are compiled directly; this harness never starts the app or audio services.
import Foundation

nonisolated enum UILanguage { case zhHant, zhHans, en, ja }
nonisolated enum Destination: String, Decodable, Hashable { case japan, australia }
nonisolated enum SceneShelf { static let supportedSchemas = 3...3 }
nonisolated struct SceneMedia: Hashable { static let bundled = SceneMedia()
    var isReady: Bool {
        true
    }
}

nonisolated struct SceneCatalog {
    var testScene: PracticeScene?
    static let bundled = SceneCatalog()
    func scene(_ id: SceneID) -> PracticeScene? {
        self.testScene?.id == id ? self.testScene : nil
    }
}
