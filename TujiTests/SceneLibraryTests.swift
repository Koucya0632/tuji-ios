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
    let remote = FakeSceneRemote()
    let network = FakeSceneNetwork()

    func library(now: @escaping () -> Date = Date.init, checksEveryTime: Bool = true) -> SceneLibrary {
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
    func publishBankAndVisa() {
        self.remote.publish([
            Published(SceneFixture.sceneJSON("bank"), ["bank.q0.p1.mp3": "bank clip", "bg-bank": "bank photo"]),
            Published(
                SceneFixture.sceneJSON("visa", access: "lifetime"),
                ["visa.q0.p1.mp3": "visa clip", "bg-visa": "visa photo"]
            )
        ])
    }

    /// Bank at `revision`, with `clips` clips and a photo.
    func bank(_ revision: Int, clips: Int) -> Published {
        let names = (0..<clips).map { "bank.q\($0).p1.mp3" }
        var media = names.map { ($0, "r\(revision) \($0)") }
        media.append(("bg-bank", "bank photo"))
        return Published(SceneFixture.sceneJSON("bank", revision: revision, clips: names), media: media)
    }

    func ready(_ library: SceneLibrary) -> [String] {
        library.catalog.scenes.filter(\.media.isReady).map { "\($0.id.rawValue) r\($0.revision)" }
    }

    func cleanUp() {
        try? FileManager.default.removeItem(at: self.directory)
    }

    @Test
    func aDamagedDownloadedClipIsNotReadyAfterRelaunchAndIsFetchedAgain() async throws {
        defer { self.cleanUp() }
        self.remote.publish([self.bank(1, clips: 1)])
        let first = self.library()
        await first.refresh(destination: .japan, tier: .free)
        #expect(self.ready(first) == ["taxi r1", "bank r1"])
        let clip = SceneFixture.file("r1 bank.q0.p1.mp3", "mp3")
        let store = SceneStore(directory: self.directory)
        try Data("damaged".utf8).write(to: store.url(clip))
        self.remote.forget()
        self.network.isConnected = false
        let restarted = self.library()
        await restarted.refresh(destination: .japan, tier: .free)
        let bank = try #require(restarted.catalog.scene(.bank))
        #expect(!bank.media.isReady)
        #expect(restarted.download(of: bank) == .waiting)
        self.network.isConnected = true
        await restarted.refresh(destination: .japan, tier: .free)
        #expect(self.ready(restarted) == ["taxi r1", "bank r1"])
        #expect(self.remote.mediaRequested.contains(clip))
        #expect(try Data(contentsOf: store.url(clip)) == Data("r1 bank.q0.p1.mp3".utf8))
    }

    @Test
    func aChangedButDecodablePackageIsNotShownAndIsFetchedAgain() async throws {
        defer { self.cleanUp() }
        let bank = self.bank(1, clips: 1)
        self.remote.publish([bank])
        let first = self.library()
        await first.refresh(destination: .japan, tier: .free)
        let path = self.directory.appendingPathComponent("packages").appendingPathComponent(bank.package.file)
        var altered = bank.package.data
        altered.append(Data(" ".utf8)) // Still valid JSON, but not the published bytes.
        try altered.write(to: path)
        self.remote.forget()
        self.network.isConnected = false
        let restarted = self.library()
        await restarted.refresh(destination: .japan, tier: .free)
        #expect(restarted.catalog.scene(.bank) == nil)
        self.network.isConnected = true
        await restarted.refresh(destination: .japan, tier: .free)
        #expect(self.ready(restarted) == ["taxi r1", "bank r1"])
        #expect(self.remote.requested.contains(bank.package.file))
        #expect(try Data(contentsOf: path) == bank.package.data)
    }

    @Test
    func cacheIsReadyOnlyAfterTheSavedCatalogueIsLoaded() async {
        defer { self.cleanUp() }
        self.network.isConnected = false
        let library = self.library()
        #expect(!library.cacheReady)
        await library.refresh(destination: .japan, tier: .free)
        #expect(library.cacheReady)
        #expect(self.ready(library) == ["taxi r1"])
    }

    // MARK: - Which catalogue

    @Test
    func anOlderCatalogueServedAfterANewerOneChangesNothing() async {
        defer { self.cleanUp() }
        self.remote.publish([self.bank(1, clips: 1)], number: 5)
        let library = self.library()
        await library.refresh(destination: .japan, tier: .free)
        #expect(self.ready(library) == ["taxi r1", "bank r1"])
        // Served late, by a CDN or another server: from before bank.
        self.remote.publish([], number: 4)
        await library.refresh(destination: .japan, tier: .free)
        #expect(self.ready(library) == ["taxi r1", "bank r1"])
        #expect(SceneStore(directory: self.directory).index()?.catalogRevision == 5)
        // The same number is the same catalogue.
        self.remote.publish([], number: 5)
        await library.refresh(destination: .japan, tier: .free)
        #expect(self.ready(library) == ["taxi r1", "bank r1"])
        // A newer one without bank takes it down.
        self.remote.publish([], number: 6)
        await library.refresh(destination: .japan, tier: .free)
        #expect(self.ready(library) == ["taxi r1"])
    }

    // MARK: - On Wi-Fi

    @Test
    func japaneseSchemaFourDownloadsAndSurvivesOfflineRestart() async throws {
        defer { self.cleanUp() }
        let json = SceneFixture.sceneJSON("jp-new", schema: 4)
            .replacingOccurrences(
                of: #""wordIds":[]"#,
                with:
                #""beforeQuestion":{"zh-Hant":"背景","zh-Hans":"背景","en":"Context"},"wordReveal":"afterResolution","wordIds":["door"]"#
            )
        self.remote.publish([
            Published(json, ["jp-new.q0.p1.mp3": "jp clip", "bg-jp-new": "jp photo"])
        ])
        let first = self.library()
        await first.refresh(destination: .japan, tier: .free)
        let scene = try #require(first.catalog.scene(SceneID(rawValue: "jp-new")))
        #expect(scene.media.isReady)
        #expect(scene.questions.first?.wordReveal == .afterResolution)
        #expect(scene.questions.first?.beforeQuestion?.en == "Context")
        self.network.isConnected = false
        let relaunched = self.library()
        await relaunched.refresh(destination: .japan, tier: .free)
        let restored = try #require(relaunched.catalog.scene(SceneID(rawValue: "jp-new")))
        #expect(restored.media.isReady)
        #expect(restored.questions.first?.wordReveal == .afterResolution)
        let clip = try #require(restored.media.audioURL("jp-new.q0.p1.mp3"))
        #expect(try String(contentsOf: clip, encoding: .utf8) == "jp clip")
    }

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
    func anAutomaticDownloadCutOffByLeavingWiFiWaitsInsteadOfFailing() async throws {
        defer { self.cleanUp() }
        self.remote.publish([self.bank(1, clips: 12)])
        // The system refuses what was asked for on Wi-Fi once the phone is off it.
        self.remote.onMedia = { count in
            if count == 2 {
                self.network.allowsAutoDownload = false
                self.remote.refusesMetered = true
            }
        }
        let library = self.library()
        await library.refresh(destination: .japan, tier: .free)
        let bank = try #require(library.catalog.scene(.bank))
        #expect(library.download(of: bank) == .waiting)
        // Opened on mobile data: the rest comes, the refused ones too.
        self.remote.onMedia = nil
        await library.open(.bank, tier: .free)
        #expect(self.ready(library) == ["taxi r1", "bank r1"])
    }

    @Test
    func openingASceneWhoseDownloadHasJustStoppedFetchesTheRest() async {
        defer { self.cleanUp() }
        self.remote.publish([self.bank(1, clips: 12)])
        // Off Wi-Fi before this app is told: the first clip is refused, the next three hang.
        self.remote.refusesMetered = true
        self.remote.holdFrom = 2
        let library = self.library()
        let refreshing = Task { await library.refresh(destination: .japan, tier: .free) }
        while self.remote.heldCount < 3 {
            await Task.yield()
        }
        for _ in 0..<10 {
            await Task.yield()
        }
        // Opened now, while the stopped round winds down.
        let opening = Task { await library.open(.bank, tier: .free) }
        for _ in 0..<10 {
            await Task.yield()
        }
        self.remote.release()
        await refreshing.value
        await opening.value
        #expect(self.ready(library) == ["taxi r1", "bank r1"])
    }

    @Test
    func onlySomeoneOpeningASceneLetsItsFilesUseAnyNetwork() async {
        defer { self.cleanUp() }
        self.publishBankAndVisa()
        let library = self.library()
        await library.refresh(destination: .japan, tier: .free)
        let bankFiles = [SceneFixture.file("bank clip", "mp3"), SceneFixture.file("bank photo", "jpg")]
        #expect(bankFiles.map { self.remote.onAnyNetwork[$0] } == [false, false])
        // A 場面's text is a few KB, fetched wherever there is a network.
        #expect(self.remote.requested.filter { $0.hasSuffix(".json") }
            .allSatisfy { self.remote.onAnyNetwork[$0] == true })
        await library.open(.visa, tier: .lifetime)
        let visaFiles = [SceneFixture.file("visa clip", "mp3"), SceneFixture.file("visa photo", "jpg")]
        #expect(visaFiles.map { self.remote.onAnyNetwork[$0] } == [true, true])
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
    func airportBusStableIDsSurviveUpdateRollbackAndOfflineRestart() async throws {
        defer { self.cleanUp() }
        func published(_ name: String, sha: String, revision: Int, voiceVersion: String) throws -> Published {
            let url = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
                .appendingPathComponent("Fixtures/airport-bus/\(name)")
            let bytes = try Data(contentsOf: url)
            #expect(SceneFixture.sha256(bytes) == sha)
            var root = try #require(JSONSerialization.jsonObject(with: bytes) as? [String: Any])
            var questions = try #require(root["questions"] as? [[String: Any]])
            for index in questions.indices {
                #expect(questions[index]["wordIds"] == nil)
                questions[index]["wordIds"] = [String]() // Diagnostic only.
            }
            root["questions"] = questions
            root["revision"] = revision
            let data = try JSONSerialization.data(withJSONObject: root)
            let scene = try JSONDecoder().decode(PracticeScene.self, from: data)
            let names = Set(scene.questions.flatMap { q in
                q.phrasings.compactMap { $0.spoken?.audio } + [q.response.clip?.audio].compactMap(\.self)
            })
            #expect(names.count == 24)
            // Synthetic bytes only; no actual audio is loaded or played.
            let media = names.sorted().map { name in
                (name, name.hasSuffix(".p2.mp3") ? "\(voiceVersion) \(name)" : "unchanged \(name)")
            }
            return try Published(#require(String(data: data, encoding: .utf8)), media: media)
        }
        let oldSHA = "974dc67de51324576b624dea922f65c016b543ace943e1b1a282d2b73ddacfaf"
        let stableSHA = "13b29d0a2f8e46a6b8f3f9c8674666f257b8cf393b10f089aadd8bae731039b1"
        let old = try published("pre-voice.json", sha: oldSHA, revision: 1, voiceVersion: "old")
        let stable = try published("stable.json", sha: stableSHA, revision: 2, voiceVersion: "new")
        let restored = try published("pre-voice.json", sha: oldSHA, revision: 3, voiceVersion: "old")
        let airport = SceneID(rawValue: "airport-bus")
        let clips = old.stored.package.media.filter { $0.name.hasSuffix(".p2.mp3") }.map(\.name)
        #expect(clips.count == 6)
        func checkMedia(_ library: SceneLibrary, revision: Int, version: String) throws {
            let scene = try #require(library.catalog.scene(airport))
            #expect(scene.revision == revision)
            #expect(scene.media.isReady)
            for name in clips {
                let url = try #require(scene.media.files[name])
                #expect(try Data(contentsOf: url) == Data("\(version) \(name)".utf8))
            }
        }
        let library = self.library()
        self.remote.publish([old])
        await library.refresh(destination: .japan, tier: .lifetime)
        try checkMedia(library, revision: 1, version: "old")
        var observed: Set<Int> = []
        self.remote.publish([stable])
        self.remote.forget()
        self.remote.onMedia = { _ in
            if let revision = library.catalog.scene(airport)?.revision { observed.insert(revision) }
        }
        await library.refresh(destination: .japan, tier: .lifetime)
        #expect(observed == [1])
        try checkMedia(library, revision: 2, version: "new")
        #expect(Set(self.remote.mediaRequested) == Set(clips.map { SceneFixture.file("new \($0)", "mp3") }))
        self.remote.onMedia = nil
        self.remote.publish([restored])
        await library.refresh(destination: .japan, tier: .lifetime)
        try checkMedia(library, revision: 3, version: "old")
        self.network.isConnected = false
        let reopened = self.library()
        await reopened.refresh(destination: .japan, tier: .lifetime)
        try checkMedia(reopened, revision: 3, version: "old")
    }

    @Test
    func stationStableIDsSurviveUpdateRollbackAndOfflineRestart() async throws {
        defer { self.cleanUp() }
        func published(_ name: String, sha: String, revision: Int, voiceVersion: String) throws -> Published {
            let url = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
                .appendingPathComponent("Fixtures/station-stable/\(name)")
            let bytes = try Data(contentsOf: url)
            #expect(SceneFixture.sha256(bytes) == sha)
            var root = try #require(JSONSerialization.jsonObject(with: bytes) as? [String: Any])
            var questions = try #require(root["questions"] as? [[String: Any]])
            for index in questions.indices where questions[index]["wordIds"] == nil {
                questions[index]["wordIds"] = [String]() // Diagnostic only.
            }
            root["questions"] = questions
            root["revision"] = revision
            let data = try JSONSerialization.data(withJSONObject: root)
            let scene = try JSONDecoder().decode(PracticeScene.self, from: data)
            let names = Set(scene.questions.flatMap { q in
                q.phrasings.compactMap { $0.spoken?.audio } + [q.response.clip?.audio].compactMap(\.self)
            })
            #expect(names.count == 24)
            // Synthetic bytes only; no actual audio is loaded or played.
            let media = names.sorted().map { name in
                (
                    name,
                    (name.hasSuffix(".p2.mp3") && !name.contains(
                        ".direction."
                    )) ? "\(voiceVersion) \(name)" : "unchanged \(name)"
                )
            }
            return try Published(#require(String(data: data, encoding: .utf8)), media: media)
        }
        let oldSHA = "4b3d1544ef72ffcd39ffb5c56ff0a45a9d2cf5e13b553304c2799337969ccb72"
        let stableSHA = "ce73372b7cf3e2e0ba56299488abeecb49a11f060970581ac82e4455970fa8e3"
        let old = try published("station-before.json", sha: oldSHA, revision: 1, voiceVersion: "old")
        let stable = try published("station-stable.json", sha: stableSHA, revision: 2, voiceVersion: "new")
        let restored = try published("station-before.json", sha: oldSHA, revision: 3, voiceVersion: "old")
        let station = SceneID(rawValue: "station-transfer")
        let clips = old.stored.package.media.filter { $0.name.hasSuffix(".p2.mp3") && !$0.name.contains(".direction.") }
            .map(\.name)
        #expect(clips.count == 5)
        func checkMedia(_ library: SceneLibrary, revision: Int, version: String) throws {
            let scene = try #require(library.catalog.scene(station))
            #expect(scene.revision == revision)
            #expect(scene.media.isReady)
            for name in clips {
                let url = try #require(scene.media.files[name])
                #expect(try Data(contentsOf: url) == Data("\(version) \(name)".utf8))
            }
        }
        let library = self.library()
        self.remote.publish([old])
        await library.refresh(destination: .japan, tier: .lifetime)
        try checkMedia(library, revision: 1, version: "old")
        var observed: Set<Int> = []
        self.remote.publish([stable])
        self.remote.forget()
        self.remote.onMedia = { _ in
            if let revision = library.catalog.scene(station)?.revision { observed.insert(revision) }
        }
        await library.refresh(destination: .japan, tier: .lifetime)
        #expect(observed == [1])
        try checkMedia(library, revision: 2, version: "new")
        #expect(Set(self.remote.mediaRequested) == Set(clips.map { SceneFixture.file("new \($0)", "mp3") }))
        self.remote.onMedia = nil
        self.remote.publish([restored])
        await library.refresh(destination: .japan, tier: .lifetime)
        try checkMedia(library, revision: 3, version: "old")
        self.network.isConnected = false
        let reopened = self.library()
        await reopened.refresh(destination: .japan, tier: .lifetime)
        try checkMedia(reopened, revision: 3, version: "old")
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
}
