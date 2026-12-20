// Non-session app-shell types only. Production models, planner, session and store
// are compiled directly; this harness never starts the app or audio services.
import Foundation

nonisolated enum UILanguage { case zhHant, zhHans, en, ja }
nonisolated enum Destination: String, Decodable, Hashable { case japan, australia }
nonisolated struct SceneMedia: Hashable { static let bundled = SceneMedia() }
nonisolated struct SceneCatalog {
    static let bundled = SceneCatalog()
    func scene(_ id: SceneID) -> PracticeScene? {
        nil
    }
}
