// Where one 場面's clips and photos are. A bundled 場面 has them in the app; a
// downloaded one brings files for whatever the app does not have.
//
// The screens ask the 場面 for its media and never look a file up themselves,
// so a pass that began on one revision keeps that revision's sounds and photos.

import SwiftUI
import UIKit

/// A file a published 場面 needs, as its package lists it.
nonisolated struct SceneMediaFile: Hashable, Decodable {
    /// What the 場面 calls it: a clip's file name, or a photo's asset name.
    let name: String
    /// Its name in storage and on disk: the sha256 of its bytes.
    let file: String
    let bytes: Int
    /// Where things are in it, for a photo the app does not have.
    let backdrop: StageBackdrop?
    /// What VoiceOver reads, for a prop the app does not have.
    let label: LocalizedText?
}

extension SceneMediaFile {
    private nonisolated enum CodingKeys: String, CodingKey {
        case name, file, bytes, backdrop, label
    }

    nonisolated init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        try self.init(
            name: c.decode(String.self, forKey: .name),
            file: SceneFileName.decode(from: c, forKey: .file),
            bytes: c.decode(Int.self, forKey: .bytes),
            backdrop: c.decodeIfPresent(StageBackdrop.self, forKey: .backdrop),
            label: c.decodeIfPresent(LocalizedText.self, forKey: .label)
        )
    }
}

nonisolated struct SceneMedia: Hashable {
    /// Everything is in the app.
    static let bundled = SceneMedia()

    /// Media name → downloaded file. One not listed is the app's own.
    var files: [String: URL] = [:]
    var backdrops: [String: StageBackdrop] = [:]
    var labels: [String: LocalizedText] = [:]
    /// What still has to be downloaded before the 場面 can be practised.
    var missing: [SceneMediaFile] = []

    var isReady: Bool {
        self.missing.isEmpty
    }

    /// Nil when there is no clip; the caller then reads the line on the device.
    func audioURL(_ name: String) -> URL? {
        self.files[name] ?? SceneCatalog.audioURL(name)
    }

    func image(_ name: String) -> UIImage? {
        guard let file = self.files[name] else { return UIImage(named: name) }
        if let kept = Self.photos.object(forKey: file.path as NSString) { return kept }
        guard let photo = UIImage(contentsOfFile: file.path) else { return UIImage(named: name) }
        Self.photos.setObject(photo, forKey: file.path as NSString)
        return photo
    }

    func backdrop(_ name: String) -> StageBackdrop {
        self.backdrops[name] ?? .named(name)
    }

    @MainActor
    func propLabel(_ name: String, _ language: UILanguage) -> Text {
        self.labels[name].map { Text(verbatim: $0.resolved(language)) } ?? Text(StageProp.label(name))
    }

    /// Downloaded photos already read from disk. A file's name is its
    /// contents, so a path never comes to mean another picture.
    private nonisolated(unsafe) static let photos = NSCache<NSString, UIImage>()
}
