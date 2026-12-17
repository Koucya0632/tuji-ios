// What the server publishes: a catalogue of 場面, and one 場面檔 per 場面 that
// holds its content and names its clips and photos (docs/adr/0006 in the parent repo).

import Foundation

/// One published revision of a 場面, with the files it needs.
nonisolated struct ScenePackage: Decodable {
    let packageVersion: Int
    let scene: PracticeScene
    let media: [SceneMediaFile]
}

extension ScenePackage {
    private nonisolated enum CodingKeys: String, CodingKey {
        case packageVersion, scene, media
    }

    nonisolated init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let version = try c.decode(Int.self, forKey: .packageVersion)
        guard version == 1 else {
            throw DecodingError.dataCorruptedError(
                forKey: .packageVersion,
                in: c,
                debugDescription: "this app reads package version 1, not \(version)"
            )
        }
        try self.init(
            packageVersion: version,
            scene: c.decode(PracticeScene.self, forKey: .scene),
            media: c.decode([SceneMediaFile].self, forKey: .media)
        )
    }
}

/// `GET /api/scenes`: which revision of which 場面 to show, and where files are.
nonisolated struct RemoteSceneIndex: Hashable, Codable {
    /// Each catalogue counts on its own; only the Debug app reads drafts.
    nonisolated enum Channel: String, Hashable, Codable {
        case published, draft
    }

    struct Group: Hashable, Codable {
        let id: String
        let title: LocalizedText
        let scenes: [SceneID]
    }

    struct Entry: Hashable, Codable {
        let id: SceneID
        let revision: Int
        let schemaVersion: Int
        /// Not a `Destination`: one this app does not know leaves out that
        /// 場面, not the whole catalogue.
        let destination: String
        /// The 場面檔's name.
        let package: String
        /// Only in the catalogue the Debug app reads.
        let draft: Bool?
    }

    let channel: Channel
    /// One up with every change to this catalogue. Only a larger one is taken
    /// (`SceneShelf.accepts`): a CDN or another server may answer with an older one.
    let catalogRevision: Int
    /// The draft catalogue only: every version, group and order in 8
    /// characters, what is looked at before it is published.
    let code: String?
    /// A file is at `<filesBase>/<its name>`.
    let filesBase: URL
    let groups: [Group]
    let scenes: [Entry]
}

extension RemoteSceneIndex.Entry {
    private nonisolated enum CodingKeys: String, CodingKey {
        case id, revision, schemaVersion, destination, package, draft
    }

    nonisolated init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        try self.init(
            id: c.decode(SceneID.self, forKey: .id),
            revision: c.decode(Int.self, forKey: .revision),
            schemaVersion: c.decode(Int.self, forKey: .schemaVersion),
            destination: c.decode(String.self, forKey: .destination),
            package: SceneFileName.decode(from: c, forKey: .package),
            draft: c.decodeIfPresent(Bool.self, forKey: .draft)
        )
    }
}

/// A downloaded file is named by the sha256 of its bytes. A name from the
/// server becomes a path, so nothing else is let through.
nonisolated enum SceneFileName {
    static func isValid(_ name: String) -> Bool {
        name.wholeMatch(of: /[0-9a-f]{64}\.(mp3|jpg|png|json)/) != nil
    }

    static func decode<Key: CodingKey>(from container: KeyedDecodingContainer<Key>, forKey key: Key) throws -> String {
        let name = try container.decode(String.self, forKey: key)
        guard self.isValid(name) else {
            throw DecodingError.dataCorruptedError(
                forKey: key,
                in: container,
                debugDescription: "not a file name: \(name)"
            )
        }
        return name
    }
}
