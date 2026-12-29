// The one thing a 場面's row in the list says after its name.

import Foundation
import Testing
@testable import Tuji

struct SceneRowMarkTests {
    private static let tomorrow = LocalDay(year: 2026, month: 12, day: 28)

    private static func mark(
        _ status: SceneStatus,
        locked: Bool = false,
        download: SceneDownload? = nil
    )
        -> SceneRowMark
    {
        SceneRowMark(status, resumesAt: 3, isLocked: locked, download: download)
    }

    @Test
    func aRowSaysWhereTheLearnerStands() {
        #expect(Self.mark(.reviewDue(count: 5)) == .today)
        #expect(Self.mark(.inProgress(practised: 2, total: 6)) == .resume(3))
        #expect(Self.mark(.reviewLater(due: Self.tomorrow)) == .later(Self.tomorrow))
        #expect(Self.mark(.complete) == .complete)
    }

    @Test
    func aSceneNotVisitedYetSaysNothing() {
        #expect(Self.mark(.notStarted) == .none)
        #expect(Self.mark(.notStarted).words == nil)
    }

    @Test
    func aLockComesBeforeEverythingElse() {
        #expect(Self.mark(.notStarted, locked: true) == .locked)
        // Practised while a member, and not one any more.
        #expect(Self.mark(.reviewDue(count: 5), locked: true) == .locked)
        #expect(Self.mark(.notStarted, locked: true, download: .waiting) == .locked)
    }

    @Test
    func aDownloadShowsOnlyBeforeTheFirstVisit() {
        #expect(Self.mark(.notStarted, download: .waiting) == .notHere)
        #expect(Self.mark(.notStarted, download: .failed) == .notHere)
        #expect(Self.mark(.notStarted, download: .offline) == .notHere)
        #expect(Self.mark(.notStarted, download: .downloading(0.4)) == .downloading)
        // A review due today matters more than a file still on its way.
        #expect(Self.mark(.reviewDue(count: 5), download: .downloading(0.4)) == .today)
    }
}
