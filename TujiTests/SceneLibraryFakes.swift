// The server and the network `SceneLibraryTests` run against.

import Foundation
@testable import Tuji

// MARK: - A server and a network

/// One 場面檔 and the files it names.
@MainActor
struct Published {
    let package: (data: Data, file: String)
    let stored: StoredScenePackage
    let files: [String: Data]

    init(_ scene: String, _ media: KeyValuePairs<String, String>) {
        self.init(scene, media: media.map { ($0.key, $0.value) })
    }

    init(_ scene: String, media: [(String, String)]) {
        self.package = SceneFixture.package(scene, media: media)
        self.stored = SceneFixture.stored(scene, media: media)
        self.files = Dictionary(
            media.map { (SceneFixture.file($1, $0.hasSuffix(".mp3") ? "mp3" : "jpg"), Data($1.utf8)) },
            uniquingKeysWith: { first, _ in first }
        )
    }
}

@MainActor
final class FakeSceneRemote: SceneRemote {
    private var catalogue: RemoteSceneIndex?
    private var served: [String: Data] = [:]
    /// The last catalogue's number; each `publish` goes one up, as the server's does.
    private(set) var number = 0
    private(set) var indexRequests = 0
    private(set) var requested: [String] = []
    /// Called as a clip or photo is asked for, with how many have been.
    var onMedia: ((Int) -> Void)?
    /// Whether each file was asked for on any network, by name, as last asked.
    private(set) var onAnyNetwork: [String: Bool] = [:]
    /// Off Wi-Fi: what may not use mobile data is refused, as the system refuses it.
    var refusesMetered = false
    /// Clips and photos from this one on hang until `release()`: a fading Wi-Fi.
    var holdFrom: Int?
    private var held: [CheckedContinuation<Void, Never>] = []

    var heldCount: Int {
        self.held.count
    }

    func release() {
        self.holdFrom = nil
        let held = self.held
        self.held = []
        for request in held {
            request.resume()
        }
    }

    var mediaRequested: [String] {
        self.requested.filter { !$0.hasSuffix(".json") }
    }

    /// All in one group, after taxi. `number` stands for a catalogue served
    /// late, by a CDN or another server.
    func publish(
        _ scenes: [Published],
        draft: Bool? = nil,
        channel: RemoteSceneIndex.Channel? = nil,
        number: Int? = nil,
        code: String? = nil
    ) {
        self.number = number ?? self.number + 1
        self.catalogue = SceneFixture.index(
            scenes.map { SceneFixture.entry($0.stored, draft: draft) },
            groups: [("town", ["taxi"] + scenes.map(\.stored.package.scene.id.rawValue))],
            channel: channel ?? (draft == true ? .draft : .published),
            number: self.number,
            code: code
        )
        for scene in scenes {
            self.served[scene.package.file] = scene.package.data
            self.served.merge(scene.files) { _, new in new }
        }
    }

    func lose(_ file: String) {
        self.served[file] = nil
    }

    func forget() {
        self.indexRequests = 0
        self.requested = []
    }

    func index() async throws -> RemoteSceneIndex {
        self.indexRequests += 1
        await Task.yield()
        guard let catalogue = self.catalogue else { throw APIError.notFound }
        return catalogue
    }

    func file(_ name: String, base: URL, onAnyNetwork: Bool) async throws -> Data {
        self.requested.append(name)
        self.onAnyNetwork[name] = onAnyNetwork
        if !name.hasSuffix(".json") {
            let number = self.mediaRequested.count
            self.onMedia?(number)
            if let from = self.holdFrom, number >= from {
                await withCheckedContinuation { self.held.append($0) }
            }
        }
        await Task.yield()
        if self.refusesMetered, !onAnyNetwork { throw SceneNetworkRefused() }
        guard let data = self.served[name] else { throw APIError.notFound }
        return data
    }
}

@MainActor
final class FakeSceneNetwork: SceneNetwork {
    var isConnected = true
    var allowsAutoDownload = true
}
