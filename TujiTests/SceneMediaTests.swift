// Where a 場面's clips and photos come from: the app, or files downloaded for it.

import Foundation
import SwiftUI
import Testing
import UIKit
@testable import Tuji

struct SceneMediaTests {
    private func konbini() throws -> PracticeScene {
        try SceneCatalog.decode(SceneID(rawValue: "konbini-checkout"), bundle: .main)
    }

    /// A `width`-wide picture on disk.
    private func picture(width: CGFloat) throws -> URL {
        let format = UIGraphicsImageRendererFormat()
        format.scale = 1
        let image = UIGraphicsImageRenderer(size: CGSize(width: width, height: width * 1.5), format: format)
            .jpegData(withCompressionQuality: 0.5) { $0.fill(CGRect(x: 0, y: 0, width: width, height: width * 1.5)) }
        let url = FileManager.default.temporaryDirectory.appendingPathComponent("\(UUID().uuidString).jpg")
        try image.write(to: url)
        return url
    }

    @Test
    func aBundledSceneFindsItsFilesInTheApp() throws {
        let scene = try self.konbini()
        for question in scene.questions {
            for line in question.phrasings.compactMap(\.spoken) {
                #expect(scene.media.audioURL(line.audio) != nil, "\(line.audio)")
            }
            if let step = scene.stageStep(question.id) {
                #expect(scene.media.image(step.background) != nil, "\(step.background)")
            }
        }
        #expect(scene.media.isReady)
        #expect(scene.media.image("no-such-photo") == nil)
    }

    @Test
    func aDownloadedFileWinsOverTheBundledOneOfTheSameName() throws {
        let photo = try self.picture(width: 40)
        defer { try? FileManager.default.removeItem(at: photo) }
        let clip = try #require(self.konbini().questions[0].firstPhrasing?.spoken?.audio)
        let elsewhere = URL(fileURLWithPath: "/downloaded/clip.mp3")
        let media = SceneMedia(files: ["bg-konbini-register": photo, clip: elsewhere])

        #expect(media.image("bg-konbini-register")?.size == CGSize(width: 40, height: 60))
        #expect(media.audioURL(clip) == elsewhere)
        // One not downloaded is still the app's own.
        #expect(media.image("scene-bg-cafe") != nil)
    }

    @Test
    func aNewPhotoUsesThePlacesItCameWith() throws {
        let json = #"{"focus":[0.2,0.3],"spots":[[0.4,0.5],[0.6,0.7]],"propWidth":0.1,"counterEdge":0.55}"#
        let places = try JSONDecoder().decode(StageBackdrop.self, from: Data(json.utf8))
        #expect(places.focus == UnitPoint(x: 0.2, y: 0.3))
        #expect(places.spots == [UnitPoint(x: 0.4, y: 0.5), UnitPoint(x: 0.6, y: 0.7)])
        #expect(places.propWidth == 0.1)
        #expect(places.counterEdge == 0.55)
        #expect(places.cardSpot == UnitPoint(x: 0.5, y: 0.72))

        let media = SceneMedia(backdrops: ["bg-new": places])
        #expect(media.backdrop("bg-new") == places)
        #expect(media.backdrop("scene-bg-cafe") == .named("scene-bg-cafe"))
        #expect(media.backdrop("no-such-photo") == .named("no-such-photo"))
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(
                StageBackdrop.self,
                from: Data(#"{"focus":[0.2],"spots":[],"propWidth":0.1}"#.utf8)
            )
        }
    }

    @Test @MainActor
    func aNewPropIsReadByTheNameItCameWith() {
        let media = SceneMedia(labels: ["prop-parcel": LocalizedText(zhHant: "包裹", zhHans: "包裹", en: "Parcel")])
        #expect(media.propLabel("prop-parcel", .en) == Text(verbatim: "Parcel"))
        #expect(media.propLabel("prop-bento", .en) == Text(StageProp.label("prop-bento")))
    }

    @Test
    func decodingASceneLeavesItsMediaBundled() throws {
        #expect(try self.konbini().media == .bundled)
    }

    @Test
    func twoScenesWithDifferentMediaAreNotEqual() throws {
        let scene = try self.konbini()
        var downloaded = scene
        downloaded.media.files = ["bg-konbini-register": URL(fileURLWithPath: "/downloaded/photo.jpg")]
        #expect(downloaded != scene)
    }
}
