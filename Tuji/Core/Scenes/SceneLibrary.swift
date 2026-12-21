// The 場面 on show, and getting the ones the server has published since.
//
// The text of every 場面 is fetched wherever there is a network: it is a few
// KB, and the list should not promise less than there is. Clips and photos come
// by themselves on Wi-Fi, and on mobile data when someone opens the 場面
// (docs/adr/0006 in the parent repo). What is shown only ever changes through
// `SceneShelf`, so half a download is never half a 場面.

import Foundation
import Observation
import OSLog

/// Why a 場面 cannot be practised yet. None of these when it can.
nonisolated enum SceneDownload: Equatable {
    /// Not asked for yet: waiting for Wi-Fi, or for someone to open it.
    case waiting
    /// From 0 to 1.
    case downloading(Double)
    case failed
    case offline
}

@MainActor
@Observable
final class SceneLibrary {
    static let shared: SceneLibrary = {
        #if DEBUG
        if SceneDeliveryDemo.requested { return SceneDeliveryDemo.makeLibrary() }
        #endif
        return SceneLibrary()
    }()

    #if DEBUG
    private static let checksEveryTime = true
    #else
    private static let checksEveryTime = false
    #endif
    private static let checkInterval: TimeInterval = 15 * 60
    /// How many files of one 場面 are asked for at a time.
    private static let atOnce = 4

    /// The 場面 to show: what the app brought, with what has been downloaded.
    private(set) var catalog: SceneCatalog
    /// False until the saved catalogue and its files have been checked.
    private(set) var cacheReady = false

    /// What is being fetched, or went wrong. Not listed: waiting, or here.
    private var states: [SceneID: SceneDownload] = [:]
    private var index: RemoteSceneIndex?
    private var packages: [StoredScenePackage]
    private var files: Set<String>
    /// The 場面檔 each downloaded 場面 on show comes from.
    private var onShow: [SceneID: String]

    private let bundle: SceneBundle
    private let store: SceneStore
    private let remote: any SceneRemote
    private let network: any SceneNetwork
    private let checksEveryTime: Bool
    private let now: () -> Date
    private let log = Logger(subsystem: "app.tuji.ios", category: "scenes")

    private var checkedAt: Date?
    /// Reading what was downloaded before. Everything else waits for it.
    private var loading: Task<Void, Never>?
    private var next: Request?
    private var run: Task<Void, Never>?
    private var fetches: [SceneID: Fetch] = [:]
    /// One per file, so two 場面 that share a clip fetch it once.
    private var inFlight: [String: Task<Void, any Error>] = [:]

    init(
        bundle: SceneBundle = .live,
        store: SceneStore = SceneStore(),
        remote: any SceneRemote = LiveSceneRemote(),
        network: any SceneNetwork = NetworkMonitor.shared,
        checksEveryTime: Bool = SceneLibrary.checksEveryTime,
        now: @escaping () -> Date = Date.init
    ) {
        self.bundle = bundle
        self.store = store
        self.remote = remote
        self.network = network
        self.checksEveryTime = checksEveryTime
        self.now = now
        // The app's own 場面 until the folder is read: 60 場面檔 took a quarter
        // of a second, too long to hold the launch for.
        self.catalog = bundle.catalog
        self.onShow = [:]
        self.packages = []
        self.files = []
        self.loading = Task { await self.load() }
    }

    private func load() async {
        #if DEBUG
        await SceneDeliveryDemo.delayCacheForTest()
        #endif
        let found = await Self.read(self.store, bundle: self.bundle)
        self.index = found.index
        self.packages = found.packages
        self.files = found.files
        self.catalog = found.contents.catalog
        self.onShow = found.contents.onShow
        self.cacheReady = true
        self.loading = nil
    }

    // MARK: - For the screens

    /// Nil when every clip and photo of `scene` is here.
    func download(of scene: PracticeScene) -> SceneDownload? {
        guard let current = self.catalog.scene(scene.id), !current.media.isReady else { return nil }
        return self.states[scene.id] ?? .waiting
    }

    private static let placeNames = [Destination.japan.rawValue: "日本", Destination.australia.rawValue: "澳洲"]

    /// The draft catalogue's code, for whoever approves it before it is
    /// published: every version, group and order (docs/adr/0006 in the parent
    /// repo). Until every draft of `destination` is on show, what is on
    /// screen is not yet what the code says.
    func catalogLabel(in destination: Destination) -> String? {
        guard let index = self.index, index.channel == .draft, let code = index.code else { return nil }
        let drafts = index.scenes.filter { $0.draft == true }
        let waiting = drafts.contains { entry in
            entry.destination == destination.rawValue && self.onShow[entry.id] != entry.package
        }
        var label = "草稿目錄 r\(index.catalogRevision) · \(waiting ? "下載中" : code)"
        // The code publishes every place's drafts, not only those on show here.
        let elsewhere = drafts.map(\.destination).filter { $0 != destination.rawValue }
        if !elsewhere.isEmpty {
            let names = Set(elsewhere).sorted().map { Self.placeNames[$0] ?? $0 }
            label += " · \(names.joined(separator: "、"))也有草稿"
        }
        return label
    }

    // MARK: - Fetching

    /// Look for new 場面, and on Wi-Fi fetch those this account can practise.
    /// Called while it is at work, it carries on with the latest place and tier.
    func refresh(destination: Destination, tier: MembershipTier) async {
        self.next = Request(destination: destination, tier: tier)
        await self.loading?.value
        // Not the caller's task: a screen that goes away does not stop it.
        let run = self.run ?? Task {
            while let request = self.next {
                self.next = nil
                await self.update(request)
            }
            self.run = nil
        }
        self.run = run
        await run.value
    }

    /// Fetch one 場面 because someone opened it, on any network.
    func open(_ id: SceneID, tier: MembershipTier) async {
        await self.loading?.value
        guard self.network.isConnected else {
            self.states[id] = .offline
            return
        }
        if self.index == nil { await self.checkIndex() }
        guard let index = self.index, let entry = index.entry(id),
              let destination = Destination(rawValue: entry.destination)
        else { return }
        let text = self.packagesToFetch(index, destination).filter { $0.id == id }
        guard await self.fetchPackages(text, base: index.filesBase) else {
            self.states[id] = self.network.isConnected ? .failed : .offline
            return
        }
        guard self.published(id)?.canPractise(tier) == true else { return }
        await self.fetchMedia(id, asked: true)
    }

    private struct Request {
        let destination: Destination
        let tier: MembershipTier
    }

    private func update(_ request: Request) async {
        if self.network.isConnected {
            self.states = self.states.filter { $0.value != .offline }
            if self.isDue { await self.checkIndex() }
        }
        guard self.network.isConnected, let index = self.index else { return }
        _ = await self.fetchPackages(self.packagesToFetch(index, request.destination), base: index.filesBase)
        for scene in self.catalog.scenes(in: request.destination).scenes {
            guard self.network.allowsAutoDownload, self.next == nil else { return }
            // Asked of the version to be fetched: one made free is no longer
            // behind the lock of the version still on show.
            guard self.published(scene.id)?.canPractise(request.tier) == true else { continue }
            await self.fetchMedia(scene.id, asked: false)
        }
    }

    private var isDue: Bool {
        guard !self.checksEveryTime, let checkedAt = self.checkedAt else { return true }
        // A clock set back must not put the next check off for days.
        return !(0..<Self.checkInterval).contains(self.now().timeIntervalSince(checkedAt))
    }

    private func checkIndex() async {
        do {
            let index = try await self.remote.index()
            self.checkedAt = self.now()
            guard SceneShelf.accepts(index, over: self.index) else {
                self.log.info("scene catalogue \(index.catalogRevision) is not newer than the one here")
                return
            }
            self.index = index
            self.showWhatIsHere()
            try await Self.save(index, in: self.store)
        } catch {
            self.log.info("scene catalogue not refreshed: \(error, privacy: .public)")
        }
    }

    // MARK: - Texts

    private func packagesToFetch(_ index: RemoteSceneIndex, _ destination: Destination) -> [RemoteSceneIndex.Entry] {
        SceneShelf.packagesToFetch(
            bundle: self.bundle, index: index, packages: self.packages, destination: destination
        )
    }

    /// The published version of `id`, once its text is here.
    private func published(_ id: SceneID) -> PracticeScene? {
        guard let file = self.index?.entry(id)?.package else { return nil }
        return self.packages.first { $0.file == file }?.package.scene
    }

    /// False when one of them could not be had.
    private func fetchPackages(_ entries: [RemoteSceneIndex.Entry], base: URL) async -> Bool {
        guard !entries.isEmpty else { return true }
        let queue = Queue(entries)
        await Self.inParallel {
            while let entry = queue.next() {
                do {
                    let package = try await Self.package(
                        entry.package, base: base, remote: self.remote, store: self.store
                    )
                    if !self.packages.contains(where: { $0.file == package.file }) {
                        self.packages.append(package)
                    }
                } catch {
                    queue.complete = false
                    self.log.error("scene \(entry.id.rawValue, privacy: .public) not read: \(error, privacy: .public)")
                }
            }
        }
        self.showWhatIsHere()
        return queue.complete
    }

    private final class Queue {
        private var left: ArraySlice<RemoteSceneIndex.Entry>
        var complete = true

        init(_ entries: [RemoteSceneIndex.Entry]) {
            self.left = entries[...]
        }

        func next() -> RemoteSceneIndex.Entry? {
            self.left.popFirst()
        }
    }

    /// `worker` run `atOnce` times side by side; each takes work until there is none.
    private static func inParallel(_ worker: @escaping () async -> Void) async {
        let workers = (0..<self.atOnce).map { _ in Task { await worker() } }
        for running in workers {
            await running.value
        }
    }

    // MARK: - Clips and photos

    /// One 場面 on its way.
    private final class Fetch {
        /// Someone is waiting for it, so leaving Wi-Fi does not stop it.
        var asked: Bool
        var failed = false
        /// Not asked for, and cut off by leaving Wi-Fi: it waits for the next.
        var stopped = false
        /// Files already taken on, by name in storage.
        var taken: Set<String> = []
        let total: Int
        var done = 0
        var task: Task<Void, Never>?

        init(asked: Bool, total: Int) {
            self.asked = asked
            self.total = total
        }

        var progress: Double {
            self.total > 0 ? min(1, Double(self.done) / Double(self.total)) : 0
        }
    }

    private func fetchMedia(_ id: SceneID, asked: Bool) async {
        while let running = self.fetches[id] {
            running.asked = running.asked || asked
            // Someone is waiting now: leaving Wi-Fi no longer stops it.
            if asked { running.stopped = false }
            await running.task?.value
            // Ended before it heard: what is left is fetched below, on any network.
            guard asked, !running.failed else { return }
        }
        let missing = self.missing(id)
        guard !missing.isEmpty else { return }
        let sizes = Dictionary(missing.map { ($0.file, $0.bytes) }, uniquingKeysWith: { first, _ in first })
        let fetch = Fetch(asked: asked, total: sizes.values.reduce(0, +))
        self.fetches[id] = fetch
        self.states[id] = .downloading(0)
        let task = Task {
            // Again when the last few arrived after it was asked for.
            while !fetch.failed, !fetch.stopped, self.mayGoOn(fetch), !self.missing(id).isEmpty {
                fetch.taken = []
                await Self.inParallel {
                    while let file = self.take(id, fetch) {
                        await self.get(file, for: id, fetch)
                    }
                }
            }
            self.fetches[id] = nil
            self.states[id] = fetch.failed ? (self.network.isConnected ? .failed : .offline) : nil
            self.showWhatIsHere()
        }
        fetch.task = task
        await task.value
    }

    private func mayGoOn(_ fetch: Fetch) -> Bool {
        // Also stops for a newer `refresh`, which may be for another place.
        fetch.asked || (self.network.allowsAutoDownload && self.next == nil)
    }

    /// The next file of `id` nobody is on yet, if it may still be fetched.
    private func take(_ id: SceneID, _ fetch: Fetch) -> SceneMediaFile? {
        guard !fetch.failed, !fetch.stopped, self.mayGoOn(fetch),
              let file = self.missing(id).first(where: { !fetch.taken.contains($0.file) })
        else { return nil }
        fetch.taken.insert(file.file)
        return file
    }

    private func get(_ file: SceneMediaFile, for id: SceneID, _ fetch: Fetch) async {
        do {
            try await self.fetchFile(file.file, onAnyNetwork: fetch.asked)
            fetch.done += file.bytes
            self.states[id] = .downloading(fetch.progress)
        } catch is SceneNetworkRefused where fetch.asked {
            // Opened while it was on its way off Wi-Fi: the next round asks again, on any network.
        } catch {
            if !fetch.asked, error is SceneNetworkRefused || !self.network.allowsAutoDownload {
                fetch.stopped = true
            } else {
                fetch.failed = true
            }
            self.log.error("scene file \(file.name, privacy: .public) not fetched: \(error, privacy: .public)")
        }
    }

    private func fetchFile(_ file: String, onAnyNetwork: Bool) async throws {
        if let running = self.inFlight[file] { return try await running.value }
        guard !self.files.contains(file), let base = self.index?.filesBase else { return }
        let task = Task {
            defer { self.inFlight[file] = nil }
            try await Self.file(file, base: base, onAnyNetwork: onAnyNetwork, remote: self.remote, store: self.store)
            self.files.insert(file)
        }
        self.inFlight[file] = task
        try await task.value
    }

    private func missing(_ id: SceneID) -> [SceneMediaFile] {
        guard let index = self.index else { return [] }
        return SceneShelf.mediaToFetch(
            id, bundle: self.bundle, index: index, packages: self.packages, files: self.files
        )
    }

    private func showWhatIsHere() {
        let contents = SceneShelf.contents(
            bundle: self.bundle, index: self.index, packages: self.packages, files: self.files, url: self.store.url
        )
        self.catalog = contents.catalog
        self.onShow = contents.onShow
    }

    // MARK: - Off the main thread

    // Checking, writing and reading a file back, none of which the screen should wait for.

    private struct Found {
        let index: RemoteSceneIndex?
        let packages: [StoredScenePackage]
        let files: Set<String>
        let contents: SceneShelf.Contents
    }

    /// What was downloaded before, less what is no longer of use. Deleting
    /// happens only here, before anything is fetched and before anyone could
    /// be practising a downloaded version.
    @concurrent
    private nonisolated static func read(_ store: SceneStore, bundle: SceneBundle) async -> Found {
        let index = store.index()
        let packages = store.packages()
        let files = store.files()
        let contents = SceneShelf.contents(
            bundle: bundle, index: index, packages: packages, files: files, url: store.url
        )
        let kept = packages.filter { contents.keep.contains($0.file) }
        store.prune(keeping: kept)
        let needed = Set(kept.flatMap { $0.package.media.map(\.file) })
        return Found(index: index, packages: kept, files: files.intersection(needed), contents: contents)
    }

    @concurrent
    private nonisolated static func save(_ index: RemoteSceneIndex, in store: SceneStore) async throws {
        try store.save(index)
    }

    @concurrent
    private nonisolated static func package(
        _ file: String, base: URL, remote: any SceneRemote, store: SceneStore
    ) async throws
        -> StoredScenePackage
    {
        // A few KB, fetched wherever there is a network.
        let data = try await remote.file(file, base: base, onAnyNetwork: true)
        // Read before it is kept: one this app cannot read is no use on disk.
        let package = try JSONDecoder().decode(ScenePackage.self, from: data)
        try store.savePackage(data, as: file)
        return StoredScenePackage(file: file, package: package)
    }

    @concurrent
    private nonisolated static func file(
        _ file: String, base: URL, onAnyNetwork: Bool, remote: any SceneRemote, store: SceneStore
    ) async throws {
        try await store.saveFile(remote.file(file, base: base, onAnyNetwork: onAnyNetwork), as: file)
    }
}
