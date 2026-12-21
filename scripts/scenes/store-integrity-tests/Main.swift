import CryptoKit
import Foundation

// Only the file-facing schema is stubbed; SceneStore is the production implementation.
struct SceneMediaFile: Decodable { let file: String }
struct Scene: Decodable { let id: String }
struct ScenePackage: Decodable { let scene: Scene
    let media: [SceneMediaFile]
}

struct RemoteSceneIndex: Codable {}
enum SceneFileName {
    static func isValid(_ name: String) -> Bool {
        name.wholeMatch(of: /[0-9a-f]{64}\.(mp3|jpg|png|json)/) != nil
    }
}

@main
struct Main {
    static func main() throws {
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent("scene-integrity-\(UUID())")
        defer { try? FileManager.default.removeItem(at: directory) }
        let store = SceneStore(directory: directory)
        func name(_ data: Data, _ suffix: String) -> String {
            SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined() + "." + suffix
        }
        let clip = Data("clip".utf8)
        let clipName = name(clip, "mp3")
        let json = Data(#"{"scene":{"id":"cafe"},"media":[]}"#.utf8)
        let jsonName = name(json, "json")
        try store.saveFile(clip, as: clipName)
        try store.savePackage(json, as: jsonName)
        let large = Data(repeating: 42, count: 131_073)
        let largeName = name(large, "png")
        let empty = Data()
        let emptyName = name(empty, "mp3")
        try store.saveFile(large, as: largeName)
        try store.saveFile(empty, as: emptyName)
        precondition(store.files() == [clipName, largeName, emptyName] && store.packages().count == 1)
        try Data("corrupt".utf8).write(to: store.url(clipName))
        try Data(#"{"scene":{"id":"taxi"},"media":[]}"#.utf8).write(
            to: directory.appendingPathComponent("packages").appendingPathComponent(jsonName)
        )
        precondition(!store.files().contains(clipName), "corrupt media accepted on read")
        precondition(store.packages().isEmpty, "changed but decodable package accepted on read")
        try store.saveFile(clip, as: clipName)
        try store.savePackage(json, as: jsonName)
        precondition(store.files().contains(clipName) && store.packages().count == 1, "recovery failed")
        print("ok scene store detects corrupt persisted media and decodable packages; replacement recovers")
    }
}
