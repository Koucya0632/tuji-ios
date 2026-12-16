// The draft catalogue the Debug app reads: what it shows the one who
// approves a publish (tuji-web docs/SCENES_RELEASE.md).

import Foundation
import Testing
@testable import Tuji

extension SceneLibraryTests {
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
    func theDraftCatalogueCodeSaysWhichOtherPlacesHaveDrafts() async {
        defer { self.cleanUp() }
        let sydney = Published(
            SceneFixture.sceneJSON("cafe-au", destination: "australia"), [
                "cafe-au.q0.p1.mp3": "au clip",
                "bg-cafe-au": "au photo"
            ]
        )
        self.remote.publish([self.bank(2, clips: 1), sydney], draft: true, number: 12, code: "1a2b3c4d")
        let library = self.library()
        await library.refresh(destination: .japan, tier: .free)
        #expect(library.catalogLabel(in: .japan) == "草稿目錄 r12 · 1a2b3c4d · 澳洲也有草稿")
    }

    @Test
    func aDiscardedDraftGoesBackToThePublishedRevision() async {
        defer { self.cleanUp() }
        self.remote.publish([self.bank(1, clips: 1)])
        let library = self.library()
        await library.refresh(destination: .japan, tier: .free)
        self.remote.publish([self.bank(2, clips: 1)], draft: true, code: "1a2b3c4d")
        await library.refresh(destination: .japan, tier: .free)
        #expect(self.ready(library) == ["taxi r1", "bank r2"])
        // Discarded: the draft catalogue lists the published bank again.
        self.remote.publish([self.bank(1, clips: 1)], channel: .draft, code: "5e6f7a8b")
        await library.refresh(destination: .japan, tier: .free)
        #expect(self.ready(library) == ["taxi r1", "bank r1"])
        #expect(library.catalogLabel(in: .japan) == "草稿目錄 r3 · 5e6f7a8b")
    }

    @Test
    func theDraftCatalogueCodeShowsOnceEveryDraftOfThePlaceIsOnShow() async {
        defer { self.cleanUp() }
        let draft = self.bank(2, clips: 1)
        self.remote.publish([draft], draft: true, number: 12, code: "1a2b3c4d")
        // Its text cannot be had yet: what is on show is not what the code says.
        self.remote.lose(draft.package.file)
        self.network.allowsAutoDownload = false
        let library = self.library()
        await library.refresh(destination: .japan, tier: .free)
        #expect(library.catalogLabel(in: .japan) == "草稿目錄 r12 · 下載中")
        self.remote.publish([draft], draft: true, code: "1a2b3c4d")
        await library.refresh(destination: .japan, tier: .free)
        #expect(library.catalogLabel(in: .japan) == "草稿目錄 r13 · 1a2b3c4d")
        // The published catalogue has nothing to approve.
        self.remote.publish([draft], number: 1)
        await library.refresh(destination: .japan, tier: .free)
        #expect(library.catalogLabel(in: .japan) == nil)
    }
}
