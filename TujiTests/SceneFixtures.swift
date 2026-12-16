// Small 場面, 場面檔 and catalogues for the delivery tests.

import CryptoKit
import Foundation
@testable import Tuji

nonisolated enum SceneFixture {
    static func sha256(_ data: Data) -> String {
        SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
    }

    /// The stored name of a file whose contents are `contents`.
    static func file(_ contents: String, _ ext: String) -> String {
        self.sha256(Data(contents.utf8)) + "." + ext
    }

    /// One 問句 per clip, all in front of `background`.
    static func sceneJSON(
        _ id: String,
        revision: Int = 1,
        title: String = "t",
        schema: Int = 3,
        destination: String = "japan",
        access: String = "free",
        clips: [String]? = nil,
        background: String? = nil
    )
        -> String
    {
        let clips = clips ?? ["\(id).q0.p1.mp3"]
        let text = #"{"zh-Hant":"t","zh-Hans":"t","en":"t"}"#
        let questions = clips.enumerated().map { index, clip in
            """
            {"id":"\(id).q\(index)","kind":"listening","goal":\(text),
             "phrasings":[{"id":"\(id).q\(index).p1","role":"first","speaker":"clerk","text":"はい","voice":"Aoede",
                           "speed":"normal","ambience":false,"screen":null,"audio":"\(clip)"}],
             "choices":[{"id":"a","text":\(text),"correct":true},{"id":"b","text":\(text),"correct":false}],
             "response":{"text":"はい","audio":null,"voice":null},"explanation":\(text),"wordIds":[]}
            """
        }
        let steps = clips.indices.map { #""\#(id).q\#($0)":{"background":"\#(background ?? "bg-\(id)")"}"# }
        return """
        {"schemaVersion":\(schema),"id":"\(id)","revision":\(revision),"destination":"\(destination)",
         "audience":{"primary":"travel"},"access":"\(access)",
         "title":{"zh-Hant":"\(title)","zh-Hans":"\(title)","en":"\(title)"},"summary":\(text),
         "questions":[\(questions.joined(separator: ","))],
         "stage":{"routes":[],"steps":{\(steps.joined(separator: ","))}}}
        """
    }

    static func scene(_ json: String) -> PracticeScene {
        do {
            return try JSONDecoder().decode(PracticeScene.self, from: Data(json.utf8))
        } catch {
            preconditionFailure("fixture scene does not decode: \(error)")
        }
    }

    /// The bytes of a 場面檔, and its name. `media` is name → contents.
    static func package(_ scene: String, media: some Sequence<(String, String)>) -> (data: Data, file: String) {
        let files = media.map { name, contents in
            let file = self.file(contents, name.hasSuffix(".mp3") ? "mp3" : "jpg")
            return #"{"name":"\#(name)","file":"\#(file)","bytes":\#(contents.utf8.count)}"#
        }
        let text = #"{"packageVersion":1,"scene":\#(scene),"media":[\#(files.joined(separator: ","))]}"#
        return (Data(text.utf8), self.file(text, "json"))
    }

    static func stored(_ scene: String, media: KeyValuePairs<String, String>) -> StoredScenePackage {
        self.stored(scene, media: media.map { ($0.key, $0.value) })
    }

    static func stored(_ scene: String, media: some Sequence<(String, String)>) -> StoredScenePackage {
        let package = self.package(scene, media: media)
        do {
            return try StoredScenePackage(
                file: package.file,
                package: JSONDecoder().decode(ScenePackage.self, from: package.data)
            )
        } catch {
            preconditionFailure("fixture package does not decode: \(error)")
        }
    }

    static func entry(_ stored: StoredScenePackage, draft: Bool? = nil) -> RemoteSceneIndex.Entry {
        let scene = stored.package.scene
        return RemoteSceneIndex.Entry(
            id: scene.id, revision: scene.revision, schemaVersion: scene.schemaVersion,
            destination: scene.destination.rawValue, package: stored.file, draft: draft
        )
    }

    static func index(
        _ entries: [RemoteSceneIndex.Entry],
        groups: KeyValuePairs<String, [String]>,
        channel: RemoteSceneIndex.Channel = .published,
        number: Int = 1,
        code: String? = nil
    )
        -> RemoteSceneIndex
    {
        self.index(entries, groups: groups.map { ($0.key, $0.value) }, channel: channel, number: number, code: code)
    }

    static func index(
        _ entries: [RemoteSceneIndex.Entry],
        groups: [(String, [String])],
        channel: RemoteSceneIndex.Channel = .published,
        number: Int = 1,
        code: String? = nil
    )
        -> RemoteSceneIndex
    {
        RemoteSceneIndex(
            channel: channel,
            catalogRevision: number,
            code: code,
            filesBase: URL(string: "https://files.example.com/scene-media/files")!,
            groups: groups.map { id, scenes in
                RemoteSceneIndex.Group(
                    id: id,
                    title: LocalizedText(zhHant: id, zhHans: id, en: id),
                    scenes: scenes.map(SceneID.init(rawValue:))
                )
            },
            scenes: entries
        )
    }

    static func group(_ id: String, _ scenes: [PracticeScene]) -> SceneGroup {
        SceneGroup(id: id, title: LocalizedText(zhHant: id, zhHans: id, en: id), scenes: scenes)
    }
}
