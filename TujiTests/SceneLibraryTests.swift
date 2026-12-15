// When 場面 arrive: on Wi-Fi by themselves, on mobile data when one is opened.

import Foundation
import Testing
@testable import Tuji

private nonisolated extension SceneID {
    static let taxi = SceneID(rawValue: "taxi")
    static let bank = SceneID(rawValue: "bank")
    static let visa = SceneID(rawValue: "visa")
    static let post = SceneID(rawValue: "post")
}

@MainActor
struct SceneLibraryTests {
    /// taxi r1 is in the app; the server also has bank (free) and visa (永久會員).
    private let bundle = SceneBundle(
        catalog: SceneCatalog(groups: [
            SceneFixture.group("town", [SceneFixture.scene(SceneFixture.sceneJSON("taxi"))])
        ]),
        hasAudio: { _, _ in false }
    )
    private let directory = FileManager.default.temporaryDirectory
        .appendingPathComponent("scene-library-\(UUID().uuidString)", isDirectory: true)
    private let remote = FakeSceneRemote()
    private let network = FakeSceneNetwork()

    private func library(now: @escaping () -> Date = Date.init, checksEveryTime: Bool = true) -> SceneLibrary {
        SceneLibrary(
            bundle: self.bundle,
            store: SceneStore(directory: self.directory),
            remote: self.remote,
            network: self.network,
            checksEveryTime: checksEveryTime,
            now: now
        )
    }

    /// Bank and visa, each with one clip and one photo.
    private func publishBankAndVisa() {
        self.remote.publish([
            Published(SceneFixture.sceneJSON("bank"), ["bank.q0.p1.mp3": "bank clip", "bg-bank": "bank photo"]),
            Published(
                SceneFixture.sceneJSON("visa", access: "lifetime"),
                ["visa.q0.p1.mp3": "visa clip", "bg-visa": "visa photo"]
            )
        ])
    }

    /// Bank at `revision`, with `clips` clips and a photo.
    private func bank(_ revision: Int, clips: Int) -> Published {
        let names = (0..<clips).map { "bank.q\($0).p1.mp3" }
        var media = names.map { ($0, "r\(revision) \($0)") }
        media.append(("bg-bank", "bank photo"))
        return Published(SceneFixture.sceneJSON("bank", revision: revision, clips: names), media: media)
    }

    private func ready(_ library: SceneLibrary) -> [String] {
        library.catalog.scenes.filter(\.media.isReady).map { "\($0.id.rawValue) r\($0.revision)" }
    }

    private func cleanUp() {
        try? FileManager.default.removeItem(at: self.directory)
    }

    // MARK: - On Wi-Fi

    @Test
    func onWiFiEverySceneThisAccountCanPractiseIsFetched() async throws {
        defer { self.cleanUp() }
        self.publishBankAndVisa()
        let library = self.library()
        #expect(library.catalog.scenes.map(\.id) == [.taxi])
        await library.refresh(destination: .japan, tier: .free)
        #expect(self.ready(library) == ["taxi r1", "bank r1"])
        // Visa is in the list, behind its lock, and none of its files were asked for.
        let visa = try #require(library.catalog.scene(.visa))
        #expect(visa.media.missing.count == 2)
        #expect(library.download(of: visa) == .waiting)
        #expect(Set(self.remote.mediaRequested) == [
            SceneFixture.file("bank clip", "mp3"), SceneFixture.file("bank photo", "jpg")
        ])
        let bank = try #require(library.catalog.scene(.bank))
        #expect(library.download(of: bank) == nil)
        let clip = try #require(bank.media.audioURL("bank.q0.p1.mp3"))
        #expect(try String(contentsOf: clip, encoding: .utf8) == "bank clip")
    }

    @Test
    func buyingLifetimeFetchesTheRest() async {
        defer { self.cleanUp() }
        self.publishBankAndVisa()
        let library = self.library()
        await library.refresh(destination: .japan, tier: .free)
        await library.refresh(destination: .japan, tier: .lifetime)
        #expect(self.ready(library) == ["taxi r1", "bank r1", "visa r1"])
        #expect(Set(self.remote.requested).count == self.remote.requested.count)
    }

    @Test
    func aSceneMadeFreeReachesAFreeAccount() async {
        defer { self.cleanUp() }
        self.remote.publish([Published(
            SceneFixture.sceneJSON("bank", access: "lifetime"),
            ["bank.q0.p1.mp3": "bank clip", "bg-bank": "bank photo"]
        )])
        let library = self.library()
        await library.refresh(destination: .japan, tier: .lifetime)
        self.remote.publish([self.bank(2, clips: 1)])
        await library.refresh(destination: .japan, tier: .free)
        #expect(self.ready(library) == ["taxi r1", "bank r2"])
    }

    @Test
    func leavingWiFiStopsTheQueue() async {
        defer { self.cleanUp() }
        self.remote.publish([self.bank(1, clips: 12)])
        self.remote.onMedia = { if $0 == 2 { self.network.allowsAutoDownload = false } }
        let library = self.library()
        await library.refresh(destination: .japan, tier: .free)
        // Those already on their way, and not one more.
        #expect((2...4).contains(self.remote.mediaRequested.count))
        #expect(self.ready(library) == ["taxi r1"])
        #expect(library.catalog.scene(.bank).flatMap(library.download) == .waiting)
    }

    @Test
    func anInterruptedDownloadPicksUpWhereItStopped() async {
        defer { self.cleanUp() }
        self.remote.publish([self.bank(1, clips: 12)])
        self.remote.onMedia = { if $0 == 2 { self.network.allowsAutoDownload = false } }
        await self.library().refresh(destination: .japan, tier: .free)
        let first = Set(self.remote.mediaRequested)

        self.network.allowsAutoDownload = true
        self.remote.onMedia = nil
        self.remote.forget()
        let relaunched = self.library()
        await relaunched.refresh(destination: .japan, tier: .free)
        #expect(self.ready(relaunched) == ["taxi r1", "bank r1"])
        #expect(self.remote.mediaRequested.count == 13 - first.count)
        #expect(first.isDisjoint(with: self.remote.mediaRequested))
        #expect(self.remote.requested.count == self.remote.mediaRequested.count)
    }

    @Test
    func whatWasDownloadedIsOnShowOnceTheFolderIsRead() async {
        defer { self.cleanUp() }
        self.publishBankAndVisa()
        await self.library().refresh(destination: .japan, tier: .free)
        self.network.isConnected = false
        let relaunched = self.library()
        // The folder is read away from the launch; the app's own 場面 show meanwhile.
        #expect(relaunched.catalog.scenes.map(\.id) == [.taxi])
        await relaunched.refresh(destination: .japan, tier: .free)
        #expect(self.ready(relaunched) == ["taxi r1", "bank r1"])
        #expect(relaunched.catalog.scenes.map(\.id) == [.taxi, .bank, .visa])
    }

    @Test
    func theOldVersionStaysUntilTheNewOneIsComplete() async {
        defer { self.cleanUp() }
        self.remote.publish([self.bank(1, clips: 2)])
        let library = self.library()
        await library.refresh(destination: .japan, tier: .free)
        self.remote.publish([self.bank(2, clips: 6)])
        var during: Set<String> = []
        self.remote.onMedia = { _ in during.formUnion(self.ready(library)) }
        await library.refresh(destination: .japan, tier: .free)
        #expect(during == ["taxi r1", "bank r1"])
        #expect(self.ready(library) == ["taxi r1", "bank r2"])
    }

    @Test
    func aSessionKeepsItsVersionWhileANewOneArrives() async throws {
        defer { self.cleanUp() }
        self.remote.publish([self.bank(1, clips: 2)])
        let library = self.library()
        await library.refresh(destination: .japan, tier: .free)
        let progress = SceneProgressStore(directory: self.directory.appendingPathComponent("progress"))
        let session = try ScenePracticeSession(scene: #require(library.catalog.scene(.bank)), store: progress)

        self.remote.publish([self.bank(2, clips: 6)])
        await library.refresh(destination: .japan, tier: .free)
        #expect(self.ready(library) == ["taxi r1", "bank r2"])
        #expect(session.scene.revision == 1)
        #expect(session.scene.media.files.count == 3)
        for url in session.scene.media.files.values {
            #expect(FileManager.default.fileExists(atPath: url.path))
        }
    }

    @Test
    func theLastPlaceAndAccountAskedForAreTheOnesFetched() async {
        defer { self.cleanUp() }
        self.remote.publish([
            self.bank(1, clips: 12),
            Published(
                SceneFixture.sceneJSON("visa", destination: "australia", access: "lifetime"),
                ["visa.q0.p1.mp3": "visa clip", "bg-visa": "visa photo"]
            )
        ])
        let library = self.library()
        var second: Task<Void, Never>?
        self.remote.onMedia = { count in
            guard count == 1 else { return }
            second = Task { await library.refresh(destination: .australia, tier: .lifetime) }
        }
        await library.refresh(destination: .japan, tier: .free)
        await second?.value
        #expect(self.ready(library).contains("visa r1"))
        // Japan's stopped once it was no longer what was asked for.
        #expect(!self.ready(library).contains("bank r1"))
    }

    // MARK: - On mobile data

    @Test
    func onCellularOnlyTheTextArrives() async throws {
        defer { self.cleanUp() }
        self.publishBankAndVisa()
        self.network.allowsAutoDownload = false
        let library = self.library()
        await library.refresh(destination: .japan, tier: .lifetime)
        #expect(library.catalog.scenes.map(\.id) == [.taxi, .bank, .visa])
        #expect(try library.download(of: #require(library.catalog.scene(.bank))) == .waiting)
        #expect(self.remote.mediaRequested.isEmpty)
    }

    @Test
    func openingASceneFetchesItOnCellular() async throws {
        defer { self.cleanUp() }
        self.publishBankAndVisa()
        self.network.allowsAutoDownload = false
        let library = self.library()
        await library.refresh(destination: .japan, tier: .lifetime)
        var seen: [SceneDownload?] = []
        self.remote.onMedia = { _ in seen.append(library.catalog.scene(.bank).flatMap(library.download)) }
        await library.open(.bank, tier: .lifetime)
        #expect(self.ready(library) == ["taxi r1", "bank r1"])
        #expect(seen.first == .downloading(0))
        #expect(try library.download(of: #require(library.catalog.scene(.bank))) == nil)
    }

    @Test
    func openingALockedSceneFetchesNothing() async {
        defer { self.cleanUp() }
        self.publishBankAndVisa()
        self.network.allowsAutoDownload = false
        let library = self.library()
        await library.refresh(destination: .japan, tier: .free)
        await library.open(.visa, tier: .free)
        #expect(self.remote.mediaRequested.isEmpty)
    }

    @Test
    func aSceneBeingFetchedGoesOnWhenItIsOpenedAndWiFiIsLeft() async {
        defer { self.cleanUp() }
        self.remote.publish([self.bank(1, clips: 12)])
        let library = self.library()
        var opened: Task<Void, Never>?
        self.remote.onMedia = { count in
            guard count == 2 else { return }
            opened = Task { await library.open(.bank, tier: .free) }
            self.network.allowsAutoDownload = false
        }
        await library.refresh(destination: .japan, tier: .free)
        await opened?.value
        #expect(self.ready(library) == ["taxi r1", "bank r1"])
        #expect(self.remote.mediaRequested.count == 13)
    }

    @Test
    func twoScenesSharingAClipFetchItOnce() async {
        defer { self.cleanUp() }
        self.remote.publish([
            Published(SceneFixture.sceneJSON("bank", clips: ["shared.mp3"]), ["shared.mp3": "same", "bg-bank": "b"]),
            Published(SceneFixture.sceneJSON("post", clips: ["shared.mp3"]), ["shared.mp3": "same", "bg-post": "p"])
        ])
        self.network.allowsAutoDownload = false
        let library = self.library()
        await library.refresh(destination: .japan, tier: .free)
        async let bank: Void = library.open(.bank, tier: .free)
        async let post: Void = library.open(.post, tier: .free)
        _ = await (bank, post)
        #expect(self.ready(library) == ["taxi r1", "bank r1", "post r1"])
        #expect(self.remote.mediaRequested.count(where: { $0 == SceneFixture.file("same", "mp3") }) == 1)
    }

    // MARK: - When it does not work

    @Test
    func aFullDiskIsAFailureNotAHalfScene() async throws {
        defer { self.cleanUp() }
        self.publishBankAndVisa()
        self.network.allowsAutoDownload = false
        let library = self.library()
        await library.refresh(destination: .japan, tier: .free)
        // Nothing can be written where the files go.
        let files = self.directory.appendingPathComponent("files")
        try Data().write(to: files)
        await library.open(.bank, tier: .free)
        #expect(try library.download(of: #require(library.catalog.scene(.bank))) == .failed)
        #expect(self.ready(library) == ["taxi r1"])
        // Room again, and 再試一次.
        try FileManager.default.removeItem(at: files)
        await library.open(.bank, tier: .free)
        #expect(self.ready(library) == ["taxi r1", "bank r1"])
    }

    @Test
    func aFileTheServerDoesNotHaveIsAFailure() async throws {
        defer { self.cleanUp() }
        self.publishBankAndVisa()
        self.remote.lose(SceneFixture.file("bank photo", "jpg"))
        let library = self.library()
        await library.refresh(destination: .japan, tier: .lifetime)
        #expect(try library.download(of: #require(library.catalog.scene(.bank))) == .failed)
        // One 場面 that cannot be had does not hold up the next.
        #expect(self.ready(library) == ["taxi r1", "visa r1"])
    }

    @Test
    func offlineNothingChangesAndAskingSaysSo() async throws {
        defer { self.cleanUp() }
        self.publishBankAndVisa()
        self.network.allowsAutoDownload = false
        let library = self.library()
        await library.refresh(destination: .japan, tier: .free)
        self.remote.forget()
        self.network.isConnected = false
        await library.refresh(destination: .japan, tier: .free)
        #expect(self.remote.indexRequests == 0)
        #expect(library.catalog.scenes.map(\.id) == [.taxi, .bank, .visa])
        let bank = try #require(library.catalog.scene(.bank))
        #expect(library.download(of: bank) == .waiting)
        await library.open(.bank, tier: .free)
        #expect(library.download(of: bank) == .offline)
        #expect(self.remote.requested.isEmpty)
        // Back on mobile data it is waiting to be asked for again.
        self.network.isConnected = true
        await library.refresh(destination: .japan, tier: .free)
        #expect(library.download(of: bank) == .waiting)
    }

    @Test
    func losingTheNetworkOnTheWaySaysSo() async throws {
        defer { self.cleanUp() }
        self.publishBankAndVisa()
        self.network.allowsAutoDownload = false
        let library = self.library()
        await library.refresh(destination: .japan, tier: .free)
        self.remote.lose(SceneFixture.file("bank photo", "jpg"))
        self.remote.onMedia = { _ in self.network.isConnected = false }
        await library.open(.bank, tier: .free)
        #expect(try library.download(of: #require(library.catalog.scene(.bank))) == .offline)
    }

    // MARK: - The catalogue

    @Test
    func theIndexIsAskedForOnceIn15Minutes() async {
        defer { self.cleanUp() }
        var now = Date(timeIntervalSince1970: 1_800_000_000)
        let library = self.library(now: { now }, checksEveryTime: false)
        // One that failed does not count.
        await library.refresh(destination: .japan, tier: .free)
        #expect(self.remote.indexRequests == 1)
        self.publishBankAndVisa()
        await library.refresh(destination: .japan, tier: .free)
        await library.refresh(destination: .japan, tier: .free)
        #expect(self.remote.indexRequests == 2)
        now += 14 * 60
        await library.refresh(destination: .japan, tier: .free)
        #expect(self.remote.indexRequests == 2)
        now += 60
        await library.refresh(destination: .japan, tier: .free)
        #expect(self.remote.indexRequests == 3)
    }

    @Test
    func aDebugCatalogueIsAskedForEveryTime() async {
        defer { self.cleanUp() }
        self.publishBankAndVisa()
        let library = self.library(checksEveryTime: true)
        await library.refresh(destination: .japan, tier: .free)
        await library.refresh(destination: .japan, tier: .free)
        #expect(self.remote.indexRequests == 2)
    }

    @Test
    func aDraftOnShowSaysWhichOneItIs() async {
        defer { self.cleanUp() }
        let draft = self.bank(2, clips: 1)
        self.remote.publish([draft], draft: true)
        self.network.allowsAutoDownload = false
        let library = self.library()
        await library.refresh(destination: .japan, tier: .free)
        #expect(library.draftLabel(.bank) == "草稿 r2 · \(draft.package.file.prefix(8))")
        #expect(library.draftLabel(.taxi) == nil)
        self.remote.publish([draft])
        await library.refresh(destination: .japan, tier: .free)
        #expect(library.draftLabel(.bank) == nil)
    }
}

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
    private(set) var indexRequests = 0
    private(set) var requested: [String] = []
    /// Called as a clip or photo is asked for, with how many have been.
    var onMedia: ((Int) -> Void)?

    var mediaRequested: [String] {
        self.requested.filter { !$0.hasSuffix(".json") }
    }

    /// All in one group, after taxi.
    func publish(_ scenes: [Published], draft: Bool? = nil) {
        self.catalogue = SceneFixture.index(
            scenes.map { SceneFixture.entry($0.stored, draft: draft) },
            groups: [("town", ["taxi"] + scenes.map(\.stored.package.scene.id.rawValue))]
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

    func file(_ name: String, base: URL) async throws -> Data {
        self.requested.append(name)
        if !name.hasSuffix(".json") { self.onMedia?(self.mediaRequested.count) }
        await Task.yield()
        guard let data = self.served[name] else { throw APIError.notFound }
        return data
    }
}

@MainActor
final class FakeSceneNetwork: SceneNetwork {
    var isConnected = true
    var allowsAutoDownload = true
}
