import Foundation

/// Pure request identity: canceled or superseded callbacks cannot start audio.
nonisolated struct SpeechRequestGate {
    private var sequence = 0
    private(set) var current: Int?

    mutating func begin() -> Int {
        self.sequence += 1
        self.current = self.sequence
        return self.sequence
    }

    func permits(_ request: Int) -> Bool {
        self.current == request
    }

    mutating func cancel() {
        self.current = nil
    }
}

/// The scene retains only the request it started; cancellation is request-scoped.
@MainActor
final class ScenePlaybackLease {
    private let stop: (Int) -> Void

    init(stop: @escaping (Int) -> Void) {
        self.stop = stop
    }

    private(set) var request: Int?
    private(set) var presentation: UUID?

    func retain(_ request: Int, presentation: UUID) {
        self.request = request
        self.presentation = presentation
    }

    func revoke() {
        let request = self.request
        self.request = nil
        self.presentation = nil
        if let request { self.stop(request) }
    }
}

/// A detail button is valid only for the view appearance and account that rendered it.
nonisolated struct SceneDetailPlaybackGuard {
    private(set) var generation = UUID()
    private(set) var visible = true

    mutating func appear() {
        if !self.visible {
            self.generation = UUID()
            self.visible = true
        }
    }

    func permits(generation: UUID, owner: UUID, currentOwner: UUID) -> Bool {
        self.visible && self.generation == generation && owner == currentOwner
    }

    mutating func disappear(generation: UUID, owner: UUID, currentOwner: UUID) -> Bool {
        guard self.visible, self.generation == generation, owner == currentOwner else { return false }
        self.visible = false
        return true
    }
}
