// One `SceneProgressBook` per account, one file each:
// Application Support/scenes/<account id>.json.
//
// Only this device keeps it (場面練習方案 §5: the first version does not sync).
// Signing out drops the book in memory and leaves the file, so the next account
// starts from its own file and switching back finds this one where it was.

import Foundation
import Observation
import OSLog

@MainActor
@Observable
final class SceneProgressStore {
    static let shared = SceneProgressStore()

    private(set) var accountId: UUID?
    /// True after a failed read: the on-disk book must not be overwritten.
    private(set) var progressReadFailed = false
    /// True while the current in-memory book has not been saved.
    private(set) var progressSaveFailed = false
    /// Invalidates sessions whenever account ownership changes.
    private(set) var ownerEpoch = UUID()
    private(set) var practiceEpoch = UUID()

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

    private(set) var book = SceneProgressBook()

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
        self.ownerEpoch = UUID()
        self.accountId = account
        self.progressSaveFailed = false
        self.load(account: account)
    }

    /// A retry belongs to the failed account and exact owner generation that requested it.
    func retryRead(account: UUID, ownerEpoch: UUID) {
        guard self.progressReadFailed, self.accountId == account, self.ownerEpoch == ownerEpoch else { return }
        self.invalidatePractice()
        guard self.progressReadFailed, self.accountId == account, self.ownerEpoch == ownerEpoch else { return }
        self.ownerEpoch = UUID()
        self.load(account: account)
    }

    private func load(account: UUID) {
        do {
            self.book = try self.read(account) ?? SceneProgressBook()
            self.progressReadFailed = false
        } catch {
            self.progressReadFailed = true
            self.book = SceneProgressBook()
            self.log.error("scene progress unreadable: \(error.localizedDescription, privacy: .public)")
            return
        }
        if !self.book.legacyCursors.isEmpty {
            let scenes = self.bundled()
            self.book.adoptLegacyCursors { scene, index in
                guard let questions = scenes.scene(scene)?.questions,
                      questions.indices.contains(index)
                else { return nil }
                return questions[index].id
            }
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
        let saved = self.write(self.book, for: account)
        if self.accountId == account, self.ownerEpoch == updateEpoch { self.progressSaveFailed = !saved }
    }

    /// Sign-out. The book in memory is the signed-out account's; its file stays.
    func reset() {
        let previousEpoch = self.ownerEpoch
        self.invalidatePractice()
        guard self.ownerEpoch == previousEpoch else { return }
        self.ownerEpoch = UUID()
        self.accountId = nil
        self.progressReadFailed = false
        self.progressSaveFailed = false
        self.book = SceneProgressBook()
    }

    private func fileURL(_ account: UUID) -> URL {
        self.directory.appendingPathComponent(account.uuidString.lowercased() + ".json")
    }

    private func read(_ account: UUID) throws -> SceneProgressBook? {
        let data: Data
        do {
            data = try Data(contentsOf: self.fileURL(account))
        } catch {
            let issue = error as NSError
            if issue.domain == NSCocoaErrorDomain, issue.code == NSFileReadNoSuchFileError { return nil }
            throw error
        }
        return try JSONDecoder().decode(SceneProgressBook.self, from: data)
    }

    private func write(_ book: SceneProgressBook, for account: UUID) -> Bool {
        do {
            try FileManager.default.createDirectory(at: self.directory, withIntermediateDirectories: true)
            let encoder = JSONEncoder()
            encoder.outputFormatting = [.sortedKeys]
            try encoder.encode(book).write(to: self.fileURL(account), options: .atomic)
            return true
        } catch {
            self.log.error("scene progress not saved: \(error.localizedDescription, privacy: .public)")
            return false
        }
    }
}
