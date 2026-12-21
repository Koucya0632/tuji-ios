import AVFoundation
import Foundation
import Testing
@testable import Tuji

private final class SceneAudioTestBundleMarker: NSObject {}

/// Exercises the production scene adapter, request lease and AVAudioPlayer using
/// generated silence; no user-approved audio is touched and no network is used.
@MainActor
@Suite(.serialized)
struct SceneRealAudioTests {
    private func silentClip(seconds: Double) throws -> URL {
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("scene-audio-\(UUID()).caf")
        let format = AVAudioFormat(standardFormatWithSampleRate: 44_100, channels: 1)!
        let frames = AVAudioFrameCount(44_100 * seconds)
        let buffer = AVAudioPCMBuffer(pcmFormat: format, frameCapacity: frames)!
        buffer.frameLength = frames
        let samples = buffer.floatChannelData![0]
        for index in 0..<Int(frames) {
            samples[index] = 0
        }
        let output = try AVAudioFile(forWriting: url, settings: format.settings)
        try output.write(from: buffer)
        return url
    }

    private func scene(clip: URL) -> PracticeScene {
        var scene = SceneFixture.scene(SceneFixture.sceneJSON("bank"))
        scene.media.files["bank.q0.p1.mp3"] = clip
        return scene
    }

    @Test
    func actualSceneClipStartsAndCompletes() async throws {
        let clip = try self.silentClip(seconds: 0.3)
        defer { SpeechService.shared.stop()
            try? FileManager.default.removeItem(at: clip)
        }
        let scene = self.scene(clip: clip)
        let line = try #require(scene.questions.first?.phrasings.first?.spoken)
        let request = SceneAudio.play(line, in: scene)
        #expect(SpeechService.shared.playback?.requestID == request)
        #expect(SpeechService.shared.playback?.phase == .playing)
        #expect(SpeechService.shared.playback?.usedFallback == false)
        for _ in 0..<80 {
            if SpeechService.shared.playback?.phase == .finished { break }
            try await Task.sleep(for: .milliseconds(50))
        }
        #expect(SpeechService.shared.playback?.requestID == request)
        #expect(SpeechService.shared.playback?.phase == .finished)
    }

    @Test
    func actualMP3SceneClipCompletesWithoutFallback() async throws {
        // Generated silence, not a released or user-reviewed scene recording.
        // ffmpeg -f lavfi -i anullsrc=r=44100:cl=mono -t 0.3 -c:a libmp3lame -b:a 64k -map_metadata -1 -write_xing 0
        let clip = try #require(Bundle(for: SceneAudioTestBundleMarker.self)
            .url(forResource: "scene-test-silence", withExtension: "mp3"))
        defer { SpeechService.shared.stop() }
        let scene = self.scene(clip: clip)
        let line = try #require(scene.questions.first?.phrasings.first?.spoken)
        let request = SceneAudio.play(line, in: scene)
        #expect(SpeechService.shared.playback?.requestID == request)
        #expect(SpeechService.shared.playback?.phase == .playing)
        #expect(SpeechService.shared.playback?.usedFallback == false)
        for _ in 0..<80 {
            if SpeechService.shared.playback?.phase == .finished { break }
            try await Task.sleep(for: .milliseconds(50))
        }
        #expect(SpeechService.shared.playback?.requestID == request)
        #expect(SpeechService.shared.playback?.phase == .finished)
    }

    @Test
    func olderSceneLeaseCannotStopANewerActualClip() async throws {
        let short = try self.silentClip(seconds: 0.3)
        let long = try self.silentClip(seconds: 3)
        defer {
            SpeechService.shared.stop()
            try? FileManager.default.removeItem(at: short)
            try? FileManager.default.removeItem(at: long)
        }
        let oldScene = self.scene(clip: short)
        let newScene = self.scene(clip: long)
        let line = try #require(oldScene.questions.first?.phrasings.first?.spoken)
        let first = ScenePlaybackLease { SpeechService.shared.stop(requestID: $0) }
        let old = SceneAudio.play(line, in: oldScene)
        first.retain(old, presentation: UUID())
        try await Task.sleep(for: .milliseconds(200))
        let newer = SceneAudio.play(line, in: newScene)
        #expect(newer != old)
        first.revoke()
        // Pass the old clip's end time: a delayed completion must not end the new one.
        try await Task.sleep(for: .milliseconds(400))
        #expect(SpeechService.shared.playback?.requestID == newer)
        #expect(SpeechService.shared.playback?.phase == .playing)
        SpeechService.shared.stop(requestID: newer)
        #expect(SpeechService.shared.playback?.phase == .stopped)
    }

    @Test
    func changingAccountStopsItsActualSceneClip() throws {
        let clip = try self.silentClip(seconds: 3)
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent("scene-audio-progress-\(UUID())")
        defer {
            SpeechService.shared.stop()
            try? FileManager.default.removeItem(at: clip)
            try? FileManager.default.removeItem(at: directory)
        }
        let scene = self.scene(clip: clip)
        let line = try #require(scene.questions.first?.phrasings.first?.spoken)
        let store = SceneProgressStore(directory: directory)
        store.use(account: UUID())
        let lease = ScenePlaybackLease { SpeechService.shared.stop(requestID: $0) }
        let session = ScenePracticeSession(scene: scene, store: store, onInvalidate: { lease.revoke() })
        let presentation = session.presentationID
        #expect(session.isCurrentPresentation(presentation))
        let request = SceneAudio.play(line, in: scene)
        lease.retain(request, presentation: presentation)
        #expect(SpeechService.shared.playback?.phase == .playing)
        store.use(account: UUID())
        #expect(SpeechService.shared.playback?.requestID == request)
        #expect(SpeechService.shared.playback?.phase == .stopped)
        #expect(!session.isCurrentPresentation(presentation))
    }
}
