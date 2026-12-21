// One `SceneProgressBook` per account, one file each:
// Application Support/scenes/<account id>.json.
//
// Only this device keeps it (場面練習方案 §5: the first version does not sync).
// Signing out drops the book in memory and leaves the file, so the next account
// starts from its own file and switching back finds this one where it was.

import Darwin
import Foundation
import Observation
import OSLog

@MainActor
@Observable
final class SceneProgressStore {
    static let shared = SceneProgressStore()

    @ObservationIgnored private var accountIdValue: UUID? = nil
    @ObservationIgnored private let accountIdObservation = ObservationRegistrar()
    @ObservationIgnored
    private(set) var accountId: UUID? {
        get {
            self.accountIdObservation.access(self, keyPath: \.accountId)
            return self.accountIdValue
        }
        set {
            self.accountIdValue = newValue
            self.accountIdObservation.withMutation(of: self, keyPath: \.accountId) {}
        }
    }

    /// True after a failed read: the on-disk book must not be overwritten.
    @ObservationIgnored private var progressReadFailedValue: Bool = false
    @ObservationIgnored private let progressReadFailedObservation = ObservationRegistrar()
    @ObservationIgnored
    private(set) var progressReadFailed: Bool {
        get {
            self.progressReadFailedObservation.access(self, keyPath: \.progressReadFailed)
            return self.progressReadFailedValue
        }
        set {
            self.progressReadFailedValue = newValue
            self.progressReadFailedObservation.withMutation(of: self, keyPath: \.progressReadFailed) {}
        }
    }

    enum SaveStatus { case saved, unsaved, conflict }
    @ObservationIgnored private var saveStatusValue: SaveStatus = .saved
    @ObservationIgnored private let saveStatusObservation = ObservationRegistrar()
    @ObservationIgnored
    private(set) var saveStatus: SaveStatus {
        get {
            self.saveStatusObservation.access(self, keyPath: \.saveStatus)
            return self.saveStatusValue
        }
        set {
            self.saveStatusValue = newValue
            self.saveStatusObservation.withMutation(of: self, keyPath: \.saveStatus) {}
        }
    }

    var progressSaveFailed: Bool {
        self.saveStatus != .saved
    }

    private enum WriteResult { case saved(Data), failed(preimageVerified: Bool), conflict, stale }
    @ObservationIgnored private var persistedBytes: Data?
    /// Invalidates sessions whenever account ownership changes.
    @ObservationIgnored private var ownerEpochValue = UUID()
    @ObservationIgnored private let ownerEpochObservation = ObservationRegistrar()
    @ObservationIgnored
    private(set) var ownerEpoch: UUID {
        get {
            self.ownerEpochObservation.access(self, keyPath: \.ownerEpoch)
            return self.ownerEpochValue
        }
        set {
            self.ownerEpochValue = newValue
            self.ownerEpochObservation.withMutation(of: self, keyPath: \.ownerEpoch) {}
        }
    }

    @ObservationIgnored private var practiceEpochValue: UUID = .init()
    @ObservationIgnored private let practiceEpochObservation = ObservationRegistrar()
    @ObservationIgnored
    private(set) var practiceEpoch: UUID {
        get {
            self.practiceEpochObservation.access(self, keyPath: \.practiceEpoch)
            return self.practiceEpochValue
        }
        set {
            self.practiceEpochValue = newValue
            self.practiceEpochObservation.withMutation(of: self, keyPath: \.practiceEpoch) {}
        }
    }

    /// New practice supersedes callbacks from an earlier practice on this store.
    @ObservationIgnored private var practiceInvalidated: (() -> Void)?

    func claimPractice(onInvalidate: @escaping () -> Void = {}) -> UUID {
        self.invalidatePractice()
        self.practiceInvalidated = onInvalidate
        self.practiceEpoch = UUID()
        return self.practiceEpoch
    }

    private func invalidatePractice() {
        let callback = self.practiceInvalidated
        self.practiceInvalidated = nil
        callback?()
    }

    // Publish only after replacing the backing value. Observation callbacks may
    // synchronously change accounts; the outer publication must not then put
    // its older book back over the callback's newer one.
    @ObservationIgnored private var bookValue = SceneProgressBook()
    @ObservationIgnored private let bookObservation = ObservationRegistrar()
    @ObservationIgnored
    private(set) var book: SceneProgressBook {
        get {
            self.bookObservation.access(self, keyPath: \.book)
            return self.bookValue
        }
        set {
            self.bookValue = newValue
            self.bookObservation.withMutation(of: self, keyPath: \.book) {}
        }
    }

    @ObservationIgnored private let directory: URL
    @ObservationIgnored private let bundled: () -> SceneCatalog
    @ObservationIgnored private let log = Logger(subsystem: "app.tuji.ios", category: "scenes")

    /// `bundled` is what a cursor saved as a number counted along: the 場面 in
    /// the app, which never change.
    init(directory: URL? = nil, bundled: @autoclosure @escaping () -> SceneCatalog = .bundled) {
        self.bundled = bundled
        self.directory = directory ?? FileManager.default
            .urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("scenes", isDirectory: true)
    }

    /// Load `account`'s book. Safe to call on every appearance: the same
    /// account is a no-op, so an unsaved edit is never read back over.
    func use(account: UUID) {
        guard account != self.accountId else { return }
        let previousEpoch = self.ownerEpoch
        self.invalidatePractice()
        guard self.ownerEpoch == previousEpoch else { return }
        let nextEpoch = UUID()
        self.ownerEpoch = nextEpoch
        guard self.ownerEpoch == nextEpoch else { return }
        self.accountId = account
        guard self.ownerEpoch == nextEpoch, self.accountId == account else { return }
        self.saveStatus = .saved
        guard self.ownerEpoch == nextEpoch, self.accountId == account else { return }
        self.persistedBytes = nil
        self.load(account: account)
    }

    /// A retry belongs to the failed account and exact owner generation that requested it.
    func retryRead(account: UUID, ownerEpoch: UUID) {
        guard self.progressReadFailed, self.accountId == account, self.ownerEpoch == ownerEpoch else { return }
        self.invalidatePractice()
        guard self.progressReadFailed, self.accountId == account, self.ownerEpoch == ownerEpoch else { return }
        let nextEpoch = UUID()
        self.ownerEpoch = nextEpoch
        guard self.ownerEpoch == nextEpoch, self.accountId == account else { return }
        self.load(account: account)
    }

    private func load(account: UUID) {
        let loadEpoch = self.ownerEpoch
        func current() -> Bool {
            self.accountId == account && self.ownerEpoch == loadEpoch
        }
        do {
            let raw = try self.readBytes(account)
            var decoded = try raw
                .map { try JSONDecoder().decode(SceneProgressBook.self, from: $0) } ?? SceneProgressBook()
            if !decoded.legacyCursors.isEmpty {
                let scenes = self.bundled()
                decoded.adoptLegacyCursors { scene, index in
                    guard let questions = scenes.scene(scene)?.questions,
                          questions.indices.contains(index)
                    else { return nil }
                    return questions[index].id
                }
            }
            guard current() else { return }
            self.persistedBytes = raw
            self.book = decoded
            guard current() else { return }
            self.progressReadFailed = false
        } catch {
            guard current() else { return }
            self.progressReadFailed = true
            guard current() else { return }
            self.book = SceneProgressBook()
            self.log.error("scene progress unreadable: \(error.localizedDescription, privacy: .public)")
        }
    }

    func update(_ change: (inout SceneProgressBook) -> Void) {
        guard !self.progressReadFailed else {
            self.log.error("scene progress change refused after read failure")
            return
        }
        guard let account = self.accountId else {
            self.log.error("scene progress changed with no account")
            return
        }
        let updateEpoch = self.ownerEpoch
        change(&self.book)
        guard self.accountId == account, self.ownerEpoch == updateEpoch, !self.progressReadFailed else { return }
        guard self.saveStatus == .saved else { return }
        let result = self.write(self.book, for: account, expected: self.persistedBytes) {
            self.accountId == account && self.ownerEpoch == updateEpoch && !self.progressReadFailed
        }
        guard self.accountId == account, self.ownerEpoch == updateEpoch else { return }
        self.apply(result)
    }

    /// Retry only for the owner and generation which displayed the warning.
    func retrySave(account: UUID, ownerEpoch: UUID) {
        guard self.accountId == account, self.ownerEpoch == ownerEpoch,
              !self.progressReadFailed, self.saveStatus != .saved
        else { return }
        let result = self.write(self.book, for: account, expected: self.persistedBytes) {
            self.accountId == account && self.ownerEpoch == ownerEpoch && !self.progressReadFailed
        }
        guard self.accountId == account, self.ownerEpoch == ownerEpoch else { return }
        self.apply(result)
    }

    private func apply(_ result: WriteResult) {
        switch result {
        case let .saved(bytes): self.persistedBytes = bytes
            self.saveStatus = .saved
        case let .failed(preimageVerified):
            if preimageVerified || self.saveStatus != .conflict { self.saveStatus = .unsaved }
        case .conflict: self.saveStatus = .conflict
        case .stale: break
        }
    }

    /// Sign-out. The book in memory is the signed-out account's; its file stays.
    func reset() {
        let previousEpoch = self.ownerEpoch
        self.invalidatePractice()
        guard self.ownerEpoch == previousEpoch else { return }
        let nextEpoch = UUID()
        self.ownerEpoch = nextEpoch
        guard self.ownerEpoch == nextEpoch else { return }
        self.accountId = nil
        guard self.ownerEpoch == nextEpoch, self.accountId == nil else { return }
        self.progressReadFailed = false
        guard self.ownerEpoch == nextEpoch, self.accountId == nil else { return }
        self.saveStatus = .saved
        guard self.ownerEpoch == nextEpoch, self.accountId == nil else { return }
        self.persistedBytes = nil
        self.book = SceneProgressBook()
    }

    private func fileURL(_ account: UUID) -> URL {
        self.directory.appendingPathComponent(account.uuidString.lowercased() + ".json")
    }

    private func readBytes(_ account: UUID) throws -> Data? {
        do {
            return try Data(contentsOf: self.fileURL(account))
        } catch {
            let issue = error as NSError
            if issue.domain == NSCocoaErrorDomain, issue.code == NSFileReadNoSuchFileError { return nil }
            throw error
        }
    }

    /// Cooperative writers lock the stable sidecar before comparing and replacing.
    private func write(
        _ book: SceneProgressBook, for account: UUID, expected: Data?, stillCurrent: () -> Bool
    )
        -> WriteResult
    {
        var preimageVerified = false
        do {
            try FileManager.default.createDirectory(at: self.directory, withIntermediateDirectories: true)
            let lockURL = self.fileURL(account).appendingPathExtension("lock")
            let descriptor = open(lockURL.path, O_CREAT | O_RDWR, mode_t(0o600))
            guard descriptor >= 0 else { return .failed(preimageVerified: false) }
            defer { _ = close(descriptor) }
            guard flock(descriptor, LOCK_EX | LOCK_NB) == 0 else { return .failed(preimageVerified: false) }
            defer { _ = flock(descriptor, LOCK_UN) }
            guard stillCurrent() else { return .stale }
            let currentBytes = try self.readBytes(account)
            guard stillCurrent() else { return .stale }
            guard currentBytes == expected else { return .conflict }
            preimageVerified = true
            let encoder = JSONEncoder()
            encoder.outputFormatting = [.sortedKeys]
            let bytes = try encoder.encode(book)
            guard stillCurrent() else { return .stale }
            try bytes.write(to: self.fileURL(account), options: .atomic)
            return .saved(bytes)
        } catch {
            self.log.error("scene progress not saved: \(error.localizedDescription, privacy: .public)")
            return .failed(preimageVerified: preimageVerified)
        }
    }
}
