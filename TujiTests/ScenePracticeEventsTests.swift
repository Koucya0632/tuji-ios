// What a pass through a 場面 tells analytics: it began, and it reached its
// 完成頁. Once each, and nothing for going over the missed ones.

import Foundation
import Testing
@testable import Tuji

@MainActor
struct ScenePracticeEventsTests {
    private let scene = SceneFixture.scene(
        SceneFixture.sceneJSON("bank", clips: ["bank.q0.p1.mp3", "bank.q1.p1.mp3"])
    )

    private func withStore(_ body: (SceneProgressStore) throws -> Void) rethrows {
        let directory = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: directory) }
        let store = SceneProgressStore(directory: directory)
        store.use(account: UUID())
        try body(store)
    }

    private func finish(_ session: ScenePracticeSession) throws -> ScenePracticeSession.Summary {
        while session.currentQuestion != nil {
            session.answer("a")
            session.next()
        }
        guard case let .finished(summary) = session.phase else { throw CocoaError(.featureUnsupported) }
        return summary
    }

    @Test
    func aPassReportsItsStartThenItsEnd() throws {
        try self.withStore { store in
            var events: [AnalyticsEvent] = []
            let session = ScenePracticeSession(scene: self.scene, store: store, track: { events.append($0) })
            #expect(events == [.scenePracticeStart])
            _ = try self.finish(session)
            #expect(events == [.scenePracticeStart, .scenePracticeComplete])
        }
    }

    @Test
    func aPassLeftHalfwayReportsOnlyItsStart() {
        self.withStore { store in
            var events: [AnalyticsEvent] = []
            let session = ScenePracticeSession(scene: self.scene, store: store, track: { events.append($0) })
            session.answer("a")
            session.next()
            #expect(events == [.scenePracticeStart])
        }
    }

    @Test
    func goingOverTheMissedReportsNothing() throws {
        try self.withStore { store in
            let first = ScenePracticeSession(scene: self.scene, store: store)
            first.answer("b")
            let summary = try self.finish(first)
            var events: [AnalyticsEvent] = []
            let retry = ScenePracticeSession(
                scene: self.scene,
                store: store,
                retrying: summary,
                track: { events.append($0) }
            )
            #expect(retry.steps.count == 1)
            _ = try self.finish(retry)
            #expect(events.isEmpty)
        }
    }
}
