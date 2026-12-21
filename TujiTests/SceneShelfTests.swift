// Which revision of each 場面 to show, and what is left to download.

import Foundation
import Testing
@testable import Tuji

struct SceneShelfTests {
    /// cafe r1 (bundled) and taxi r1 (bundled), with the clips the app has.
    private let bundle = SceneBundle(
        catalog: SceneCatalog(groups: [
            SceneFixture.group("food", [SceneFixture.scene(SceneFixture.sceneJSON("cafe"))]),
            SceneFixture.group("town", [SceneFixture.scene(SceneFixture.sceneJSON("taxi"))])
        ]),
        hasAudio: { name, sha256 in
            ["cafe.q0.p1.mp3", "taxi.q0.p1.mp3"].contains(name) && SceneFixture
                .sha256(Data(("bundled " + name).utf8)) == sha256
        }
    )
    private let both: KeyValuePairs = ["food": ["cafe"], "town": ["taxi", "bank"]]

    /// cafe r2 adds a 問句 with a new clip and keeps the old clip and photo.
    private let cafe2 = SceneFixture.stored(
        SceneFixture.sceneJSON("cafe", revision: 2, title: "第二版", clips: ["cafe.q0.p1.mp3", "cafe.q1.p1.mp3"]),
        media: ["cafe.q0.p1.mp3": "bundled cafe.q0.p1.mp3", "cafe.q1.p1.mp3": "new clip", "bg-cafe": "photo"]
    )
    private let newClip = SceneFixture.file("new clip", "mp3")
    private let bank = SceneFixture.stored(
        SceneFixture.sceneJSON("bank", title: "銀行"),
        media: ["bank.q0.p1.mp3": "bank clip", "bg-bank": "bank photo"]
    )
    private let bankFiles: Set<String> = [SceneFixture.file("bank clip", "mp3"), SceneFixture.file("bank photo", "jpg")]

    private func contents(
        _ index: RemoteSceneIndex?,
        _ packages: [StoredScenePackage] = [],
        files: Set<String> = []
    )
        -> SceneShelf.Contents
    {
        SceneShelf.contents(bundle: self.bundle, index: index, packages: packages, files: files, url: Self.url)
    }

    private static func url(_ file: String) -> URL {
        URL(fileURLWithPath: "/downloaded/" + file)
    }

    private func shown(_ contents: SceneShelf.Contents) -> [String] {
        contents.catalog.scenes.map { "\($0.id.rawValue) r\($0.revision)" }
    }

    private func toFetch(_ index: RemoteSceneIndex, _ packages: [StoredScenePackage]) -> [String] {
        SceneShelf.packagesToFetch(bundle: self.bundle, index: index, packages: packages, destination: .japan)
            .map { "\($0.id.rawValue) r\($0.revision)" }
    }

    private func missing(_ id: String, _ index: RemoteSceneIndex, _ packages: [StoredScenePackage], files: Set<String>)
        -> [String]
    {
        SceneShelf.mediaToFetch(
            SceneID(rawValue: id), bundle: self.bundle, index: index, packages: packages, files: files
        ).map(\.name)
    }

    // MARK: - Which catalogue

    @Test
    func aCatalogueIsTakenOnlyWhenItIsNewerThanTheOneHere() {
        let index = { (channel: RemoteSceneIndex.Channel, number: Int) in
            SceneFixture.index([], groups: [("town", [])], channel: channel, number: number)
        }
        #expect(SceneShelf.accepts(index(.published, 1), over: nil))
        #expect(SceneShelf.accepts(index(.published, 6), over: index(.published, 5)))
        #expect(!SceneShelf.accepts(index(.published, 5), over: index(.published, 5)))
        #expect(!SceneShelf.accepts(index(.published, 4), over: index(.published, 5)))
        // Another catalogue: the Debug app signed in or out.
        #expect(SceneShelf.accepts(index(.published, 1), over: index(.draft, 9)))
        #expect(SceneShelf.accepts(index(.draft, 1), over: index(.published, 9)))
    }

    @Test
    func aCatalogueWithoutANumberDoesNotDecode() throws {
        let start = #"{"filesBase":"https://files.example.com/f","groups":[],"scenes":[],"channel":"#
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(RemoteSceneIndex.self, from: Data((start + #""published"}"#).utf8))
        }
        let draft = try JSONDecoder().decode(
            RemoteSceneIndex.self,
            from: Data((start + #""draft","catalogRevision":3,"code":"1a2b3c4d"}"#).utf8)
        )
        #expect(draft.channel == .draft)
        #expect(draft.catalogRevision == 3)
        #expect(draft.code == "1a2b3c4d")
    }

    @Test
    func withoutAnIndexTheShelfIsTheBundle() {
        let contents = self.contents(nil)
        #expect(contents.catalog.groups.map(\.id) == ["food", "town"])
        #expect(contents.catalog.scenes == self.bundle.catalog.scenes)
        #expect(contents.keep.isEmpty)
    }

    @Test
    func aRevisionShowsOnlyOnceEveryFileIsHere() throws {
        let index = SceneFixture.index([SceneFixture.entry(self.cafe2)], groups: self.both)
        #expect(self.toFetch(index, []) == ["cafe r2"])
        #expect(self.toFetch(index, [self.cafe2]).isEmpty)
        #expect(self.shown(self.contents(index, [self.cafe2])) == ["cafe r1", "taxi r1"])
        #expect(self.missing("cafe", index, [self.cafe2], files: []) == ["cafe.q1.p1.mp3"])

        let here = self.contents(index, [self.cafe2], files: [self.newClip])
        #expect(self.shown(here) == ["cafe r2", "taxi r1"])
        let cafe = try #require(here.catalog.scene(SceneID(rawValue: "cafe")))
        #expect(cafe.media.isReady)
        #expect(cafe.media.files == ["cafe.q1.p1.mp3": Self.url(self.newClip)])
        #expect(self.missing("cafe", index, [self.cafe2], files: [self.newClip]).isEmpty)
    }

    @Test
    func aBrandNewSceneShowsItsTextBeforeItsFiles() throws {
        let index = SceneFixture.index([SceneFixture.entry(self.bank)], groups: self.both)
        #expect(self.shown(self.contents(index)) == ["cafe r1", "taxi r1"])

        let contents = self.contents(index, [self.bank])
        #expect(contents.catalog.groups.last?.scenes.map(\.id.rawValue) == ["taxi", "bank"])
        let bank = try #require(contents.catalog.scene(SceneID(rawValue: "bank")))
        #expect(!bank.media.isReady)
        #expect(bank.media.missing.map(\.name) == ["bank.q0.p1.mp3", "bg-bank"])

        let ready = self.contents(index, [self.bank], files: self.bankFiles).catalog.scene(SceneID(rawValue: "bank"))
        #expect(ready?.media.isReady == true)
    }

    @Test
    func aRollbackPublishedUnderALargerNumberReplacesTheBadOne() {
        let good = SceneFixture.stored(
            SceneFixture.sceneJSON("cafe", revision: 3, title: "第一版"),
            media: ["cafe.q0.p1.mp3": "bundled cafe.q0.p1.mp3", "bg-cafe": "photo"]
        )
        let index = SceneFixture.index([SceneFixture.entry(good)], groups: self.both)
        #expect(self.toFetch(index, [self.cafe2]) == ["cafe r3"])
        // All its files are the app's own, so it shows as soon as its text is here.
        let contents = self.contents(index, [self.cafe2, good], files: [self.newClip])
        #expect(self.shown(contents) == ["cafe r3", "taxi r1"])
        #expect(contents.keep == [good.file])
    }

    @Test
    func theCatalogueTakenSaysWhichRevisionShowsEvenAnOlderOne() {
        // A draft discarded, or the Debug app signed out: the catalogue taken
        // lists cafe r2 while r3 is here. Older copies are kept out by number.
        let cafe3 = SceneFixture.stored(
            SceneFixture.sceneJSON("cafe", revision: 3, title: "第三版"),
            media: ["cafe.q0.p1.mp3": "bundled cafe.q0.p1.mp3", "bg-cafe": "photo"]
        )
        let older = SceneFixture.index([SceneFixture.entry(self.cafe2)], groups: self.both)
        #expect(self.toFetch(older, [cafe3]) == ["cafe r2"])
        // Until r2 is all here, the one before it.
        #expect(self.shown(self.contents(older, [cafe3])) == ["cafe r1", "taxi r1"])
        #expect(self.missing("cafe", older, [self.cafe2, cafe3], files: []) == ["cafe.q1.p1.mp3"])
        let here = self.contents(older, [self.cafe2, cafe3], files: [self.newClip])
        #expect(self.shown(here) == ["cafe r2", "taxi r1"])
        #expect(here.keep == [self.cafe2.file])
    }

    @Test
    func aDraftPushedAgainUnderTheSameNumberReplacesTheFirst() {
        let again = SceneFixture.stored(
            SceneFixture.sceneJSON("cafe", revision: 2, title: "又改了"),
            media: ["cafe.q0.p1.mp3": "bundled cafe.q0.p1.mp3", "bg-cafe": "photo"]
        )
        let index = SceneFixture.index([SceneFixture.entry(again, draft: true)], groups: self.both)
        #expect(self.toFetch(index, [self.cafe2]) == ["cafe r2"])
        for packages in [[self.cafe2, again], [again, self.cafe2]] {
            let contents = self.contents(index, packages, files: [self.newClip])
            #expect(contents.catalog.scene(SceneID(rawValue: "cafe"))?.title.zhHant == "又改了")
            #expect(contents.keep == [again.file])
        }
    }

    @Test
    func aWithdrawnSceneDisappearsAndABundledOneDoesNot() {
        let empty = SceneFixture.index([], groups: [:])
        let contents = self.contents(empty, [self.bank, self.cafe2], files: self.bankFiles.union([self.newClip]))
        #expect(self.shown(contents) == ["cafe r2", "taxi r1"])
        #expect(contents.keep == [self.cafe2.file])
        // Before any catalogue was read there is no telling, so what is here stays.
        let offline = self.contents(nil, [self.bank, self.cafe2], files: self.bankFiles.union([self.newClip]))
        #expect(self.shown(offline) == ["cafe r2", "taxi r1", "bank r1"])
    }

    @Test
    func japaneseSchemaFourDownloadsAndAustralianSchemaFourStaysUnavailable() throws {
        let japan = SceneFixture.stored(
            SceneFixture.sceneJSON("jp-new", schema: 4)
                .replacingOccurrences(
                    of: #""wordIds":[]"#,
                    with:
                    #""beforeQuestion":{"zh-Hant":"背景","zh-Hans":"背景","en":"Context"},"wordReveal":"afterResolution","wordIds":["door"]"#
                ),
            media: ["jp-new.q0.p1.mp3": "jp clip", "bg-jp-new": "jp photo"]
        )
        let australia = SceneFixture.stored(
            SceneFixture.sceneJSON("au-new", schema: 4, destination: "australia"),
            media: ["au-new.q0.p1.mp3": "au clip", "bg-au-new": "au photo"]
        )
        let index = SceneFixture.index(
            [SceneFixture.entry(japan), SceneFixture.entry(australia)],
            groups: ["town": ["jp-new"], "sydney": ["au-new"]]
        )
        #expect(self.toFetch(index, []) == ["jp-new r1"])
        #expect(SceneShelf.packagesToFetch(
            bundle: self.bundle, index: index, packages: [], destination: .australia
        ).isEmpty)
        let stored = [japan, australia]
        let files: Set<String> = [
            SceneFixture.file("jp clip", "mp3"),
            SceneFixture.file("jp photo", "jpg"),
            SceneFixture.file("au clip", "mp3"),
            SceneFixture.file("au photo", "jpg")
        ]
        let online = self.contents(index, stored, files: files)
        let loaded = try #require(online.catalog.scene(SceneID(rawValue: "jp-new")))
        #expect(loaded.media.isReady)
        #expect(loaded.questions.first?.beforeQuestion?.en == "Context")
        #expect(loaded.questions.first?.wordReveal == .afterResolution)
        #expect(online.catalog.scene(SceneID(rawValue: "au-new")) == nil)
        #expect(self.contents(nil, stored, files: files).catalog.scene(SceneID(rawValue: "au-new")) == nil)
        #expect(self.missing("au-new", index, stored, files: []).isEmpty)
    }

    @Test
    func aSceneThisAppCannotPlayIsNowhere() {
        let future = SceneFixture.stored(
            SceneFixture.sceneJSON("cafe", revision: 2, schema: 99),
            media: ["cafe.q0.p1.mp3": "bundled cafe.q0.p1.mp3", "bg-cafe": "photo"]
        )
        let unknown = RemoteSceneIndex.Entry(
            id: SceneID(rawValue: "bank"), revision: 1, schemaVersion: 99, destination: "japan",
            package: self.bank.file, draft: nil
        )
        let index = SceneFixture.index([SceneFixture.entry(future), unknown], groups: self.both)
        #expect(self.toFetch(index, []).isEmpty)
        #expect(self.shown(self.contents(index, [future])) == ["cafe r1", "taxi r1"])
        #expect(self.missing("cafe", index, [future], files: []).isEmpty)
    }

    @Test
    func aHalfDownloadedSceneTheCatalogueNoLongerPointsAtIsHidden() {
        // bank r1's text came; before its files did, the server moved it to a format this app does not play.
        let future = RemoteSceneIndex.Entry(
            id: SceneID(rawValue: "bank"), revision: 2, schemaVersion: 99, destination: "japan",
            package: SceneFixture.file("bank r2", "json"), draft: nil
        )
        let moved = SceneFixture.index([future], groups: self.both)
        #expect(self.shown(self.contents(moved, [self.bank])) == ["cafe r1", "taxi r1"])
        #expect(self.missing("bank", moved, [self.bank], files: []).isEmpty)
        // Once all of it is here it plays.
        #expect(self.shown(self.contents(moved, [self.bank], files: self.bankFiles)) == [
            "cafe r1",
            "taxi r1",
            "bank r1"
        ])
        // The same for a stale catalogue that points below it.
        let bank2 = SceneFixture.stored(
            SceneFixture.sceneJSON("bank", revision: 2),
            media: ["bank.q0.p1.mp3": "bank clip 2"]
        )
        let stale = SceneFixture.index([SceneFixture.entry(self.bank)], groups: self.both)
        #expect(self.shown(self.contents(stale, [bank2])) == ["cafe r1", "taxi r1"])
    }

    @Test
    func aNewerBundleWinsOverAnOlderDownload() {
        let newer = SceneBundle(
            catalog: SceneCatalog(scenes: [SceneFixture.scene(SceneFixture.sceneJSON("cafe", revision: 5))]),
            hasAudio: { _, _ in false }
        )
        let index = SceneFixture.index([SceneFixture.entry(self.cafe2)], groups: self.both)
        let contents = SceneShelf.contents(
            bundle: newer, index: index, packages: [self.cafe2], files: [self.newClip], url: Self.url
        )
        #expect(self.shown(contents) == ["cafe r5"])
        #expect(SceneShelf.packagesToFetch(bundle: newer, index: index, packages: [], destination: .japan).isEmpty)
        #expect(SceneShelf.mediaToFetch(
            SceneID(rawValue: "cafe"), bundle: newer, index: index, packages: [self.cafe2], files: []
        ).isEmpty)
    }

    @Test
    func aSmallEditFetchesOnlyWhatChanged() {
        // The first line was recorded again: same name, other bytes.
        let edited = SceneFixture.stored(
            SceneFixture.sceneJSON("cafe", revision: 3, clips: ["cafe.q0.p1.mp3", "cafe.q1.p1.mp3"]),
            media: ["cafe.q0.p1.mp3": "recorded again", "cafe.q1.p1.mp3": "new clip", "bg-cafe": "photo"]
        )
        let index = SceneFixture.index([SceneFixture.entry(edited)], groups: self.both)
        #expect(self.missing("cafe", index, [self.cafe2, edited], files: [self.newClip]) == ["cafe.q0.p1.mp3"])
    }

    @Test
    func aHalfDownloadedDraftDoesNotHoldBackTheAgreedVersion() {
        // Signing out of the draft channel leaves bank r2 half done; the catalogue is back at r1.
        let draft = SceneFixture.stored(
            SceneFixture.sceneJSON("bank", revision: 2),
            media: ["bank.q0.p1.mp3": "never finished", "bg-bank": "bank photo"]
        )
        let index = SceneFixture.index([SceneFixture.entry(self.bank)], groups: self.both)
        #expect(self.missing("bank", index, [self.bank, draft], files: []) == ["bank.q0.p1.mp3", "bg-bank"])
        #expect(self.shown(self.contents(index, [self.bank, draft], files: self.bankFiles)).last == "bank r1")
    }

    @Test
    func scenesOfAnotherDestinationAreNotFetched() {
        let sydney = SceneFixture.stored(
            SceneFixture.sceneJSON("sydney-cafe", destination: "australia"),
            media: ["sydney-cafe.q0.p1.mp3": "g'day", "bg-sydney-cafe": "photo"]
        )
        let index = SceneFixture.index(
            [SceneFixture.entry(self.bank), SceneFixture.entry(sydney)],
            groups: ["town": ["bank"], "sydney": ["sydney-cafe"]]
        )
        #expect(self.toFetch(index, []) == ["bank r1"])
        #expect(SceneShelf.packagesToFetch(
            bundle: self.bundle, index: index, packages: [], destination: .australia
        ).map(\.id.rawValue) == ["sydney-cafe"])
    }

    @Test
    func whatIsKeptIncludesTheVersionInUseAndTheOneOnItsWay() {
        let cafe3 = SceneFixture.stored(
            SceneFixture.sceneJSON("cafe", revision: 3, clips: ["cafe.q9.p1.mp3"]),
            media: ["cafe.q9.p1.mp3": "not here yet", "bg-cafe": "photo"]
        )
        let index = SceneFixture.index([SceneFixture.entry(cafe3)], groups: self.both)
        let contents = self.contents(index, [self.cafe2, cafe3], files: [self.newClip])
        #expect(self.shown(contents) == ["cafe r2", "taxi r1"])
        #expect(contents.keep == [self.cafe2.file, cafe3.file])
    }

    @Test
    func theGroupsAreTheCataloguesAndABundledSceneIsNeverLost() {
        let index = SceneFixture.index([SceneFixture.entry(self.bank)], groups: ["money": ["bank"], "town": []])
        let contents = self.contents(index, [self.bank])
        // taxi joins the group of its own id, cafe's group comes last.
        #expect(contents.catalog.groups.map(\.id) == ["money", "town", "food"])
        #expect(contents.catalog.groups.map { $0.scenes.map(\.id.rawValue) } == [["bank"], ["taxi"], ["cafe"]])
    }

    @Test
    func theLiveBundleKnowsItsOwnClipsByTheirContents() throws {
        let clip = try #require(SceneCatalog.bundled.scenes.first?.questions.first?.firstPhrasing?.spoken?.audio)
        let data = try Data(contentsOf: #require(SceneCatalog.audioURL(clip)))
        let file = SceneFixture.sha256(data)
        #expect(SceneBundle.live.hasAudio(clip, file))
        #expect(!SceneBundle.live.hasAudio(clip, SceneFixture.sha256(Data("other".utf8))))
        #expect(!SceneBundle.live.hasAudio("no-such-clip.mp3", file))
        #expect(SceneBundle.live.images.contains("bg-konbini-register"))
        #expect(SceneBundle.live.images.contains("prop-bento"))
    }
}
