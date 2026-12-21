import Foundation
@testable import Tuji

/// An isolated playback sink for coordinator tests that only need to observe stop.
@MainActor
final class UnitTestSpeechPlaying: SpeechPlaying {
    private(set) var stops = 0

    func canPlay(_: String?, online _: Bool) -> Bool {
        false
    }

    func play(
        _: String?, text _: String, voice _: SpeechService.Voice, rate _: Float,
        onStart _: @escaping @MainActor () -> Void
    ) async
        -> SpeechPlayback
    {
        .finished
    }

    func stop() {
        self.stops += 1
    }
}
