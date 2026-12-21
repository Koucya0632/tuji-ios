// Which revision of each 場面 to show, and what is left to download.
//
// A pure function of the 場面 in the app, the catalogue last read, the 場面檔
// on this phone and the files on this phone. A 場面 changes over as a whole: a
// revision shows only once every clip and photo it names is here, and until
// then the one before it stays. Only a 場面 with nothing before it shows early,
// with its text and a list of what is missing.

import CryptoKit
import Foundation
import Synchronization

/// The 場面 the app was built with, and the files they brought.
nonisolated struct SceneBundle {
    let catalog: SceneCatalog
    /// Whether the app has a clip of this name with these contents. A line
    /// recorded again keeps its name, so the name alone does not tell.
    let hasAudio: @Sendable (_ name: String, _ sha256: String) -> Bool
    /// The photos and props they use. The server refuses other contents under
    /// one of these names, so here the name does tell.
    let images: Set<String>

    init(catalog: SceneCatalog, hasAudio: @escaping @Sendable (_ name: String, _ sha256: String) -> Bool) {
        self.catalog = catalog
        self.hasAudio = hasAudio
        self.images = Set(catalog.scenes.flatMap(\.imageNames))
    }

    static let live = SceneBundle(catalog: .bundled) { name, sha256 in
        Self.hashes.withLock { known in
            if let hash = known[name] { return hash == sha256 }
            guard let url = SceneCatalog.audioURL(name), let data = try? Data(contentsOf: url) else { return false }
            let hash = SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
            known[name] = hash
            return hash == sha256
        }
    }

    private static let hashes = Mutex<[String: String]>([:])

    /// Whether the app already brought this file.
    func has(_ media: SceneMediaFile) -> Bool {
        media.name.hasSuffix(".mp3")
            ? self.hasAudio(media.name, String(media.file.prefix { $0 != "." }))
            : self.images.contains(media.name)
    }
}

nonisolated enum SceneShelf {
    /// The 場面 formats this app plays.
    static let supportedSchemas = 3...4

    /// English-learning scenes need their own delivery and UI support.
    static func supports(schema: Int, destination: String) -> Bool {
        supportedSchemas.contains(schema) && (schema != 4 || destination == Destination.japan.rawValue)
    }

    /// Whether `new` replaces `old`. One that is not newer changes nothing,
    /// so a catalogue served late never takes down what a newer one brought.
    /// Another channel is another catalogue: the Debug app signed in or out.
    static func accepts(_ new: RemoteSceneIndex, over old: RemoteSceneIndex?) -> Bool {
        guard let old, old.channel == new.channel else { return true }
        return new.catalogRevision > old.catalogRevision
    }

    struct Contents {
        let catalog: SceneCatalog
        /// The 場面檔 each downloaded 場面 on show comes from.
        let onShow: [SceneID: String]
        /// The 場面檔 not to delete: those on show and those on their way.
        let keep: Set<String>
    }

    static func contents(
        bundle: SceneBundle,
        index: RemoteSceneIndex?,
        packages: [StoredScenePackage],
        files: Set<String>,
        url: (String) -> URL
    )
        -> Contents
    {
        let bundled = Set(bundle.catalog.scenes.map(\.id))
        let listed = index.map { Set($0.scenes.map(\.id)) }
        var stored = Dictionary(grouping: packages, by: \.package.scene.id)
        if let listed {
            // Taken down: no longer in the catalogue, and nothing in the app to go back to.
            stored = stored.filter { listed.contains($0.key) || bundled.contains($0.key) }
        }

        var shown: [SceneID: Choice] = [:]
        for id in bundled.union(stored.keys) {
            shown[id] = self.choose(
                bundled: bundle.catalog.scene(id),
                stored: stored[id] ?? [],
                current: index?.entry(id),
                here: { files.contains($0.file) || bundle.has($0) }
            )
        }
        let scenes = shown.compactMapValues { $0.scene(files: files, url: url) }
        let onShow = shown.compactMapValues(\.file)
        let pointedAt = Set(index?.scenes.map(\.package) ?? [])
        return Contents(
            catalog: SceneCatalog(groups: self.groups(scenes, index: index, bundle: bundle.catalog)),
            onShow: onShow,
            keep: Set(onShow.values).union(packages.map(\.file).filter(pointedAt.contains))
        )
    }

    /// The 場面檔 to read next: the catalogue's, when not here yet, in a format
    /// this app plays, for the 地區 being learnt, and newer than the app's own.
    static func packagesToFetch(
        bundle: SceneBundle,
        index: RemoteSceneIndex,
        packages: [StoredScenePackage],
        destination: Destination
    )
        -> [RemoteSceneIndex.Entry]
    {
        let stored = Set(packages.map(\.file))
        // The catalogue taken says which revision shows, even an older one than is here.
        return index.scenes.filter { entry in
            entry.destination == destination.rawValue && self.supports(
                schema: entry.schemaVersion,
                destination: entry.destination
            )
                && !stored.contains(entry.package)
                && entry.revision > bundle.catalog.scene(entry.id)?.revision ?? 0
        }
    }

    /// The files the catalogue's revision of `id` still needs: none when it is
    /// complete, not stored, not playable here, or not newer than the app's own.
    static func mediaToFetch(
        _ id: SceneID,
        bundle: SceneBundle,
        index: RemoteSceneIndex,
        packages: [StoredScenePackage],
        files: Set<String>
    )
        -> [SceneMediaFile]
    {
        guard let wanted = index.entry(id) else { return [] }
        let bundled = bundle.catalog.scene(id)
        let candidates = self.candidates(
            bundled: bundled,
            stored: packages.filter { $0.package.scene.id == id },
            current: wanted,
            here: { files.contains($0.file) || bundle.has($0) }
        )
        guard let target = candidates.first(where: \.isCurrent), target.revision > bundled?.revision ?? 0,
              target.revision >= Choice.best(candidates, readyOnly: true)?.revision ?? 0
        else { return [] }
        return target.missing
    }

    // MARK: - One 場面

    /// One revision that could be shown.
    private struct Choice {
        let revision: Int
        /// The one the catalogue points at, which settles a tie: a draft
        /// pushed again keeps its number.
        let isCurrent: Bool
        let content: Content
        let missing: [SceneMediaFile]

        enum Content {
            case bundled(PracticeScene)
            case stored(StoredScenePackage)
        }

        var file: String? {
            if case let .stored(stored) = self.content { stored.file } else { nil }
        }

        func scene(files: Set<String>, url: (String) -> URL) -> PracticeScene {
            switch self.content {
            case let .bundled(scene): return scene
            case let .stored(stored):
                var scene = stored.package.scene
                var media = SceneMedia(missing: self.missing)
                for file in stored.package.media {
                    if files.contains(file.file) { media.files[file.name] = url(file.file) }
                    if let backdrop = file.backdrop { media.backdrops[file.name] = backdrop }
                    if let label = file.label { media.labels[file.name] = label }
                }
                scene.media = media
                return scene
            }
        }

        static func best(_ choices: [Choice], readyOnly: Bool) -> Choice? {
            choices
                .filter { !readyOnly || $0.missing.isEmpty }
                .max { ($0.revision, $0.isCurrent ? 1 : 0) < ($1.revision, $1.isCurrent ? 1 : 0) }
        }
    }

    private static func choose(
        bundled: PracticeScene?,
        stored: [StoredScenePackage],
        current: RemoteSceneIndex.Entry?,
        here: (SceneMediaFile) -> Bool
    )
        -> Choice?
    {
        let candidates = self.candidates(bundled: bundled, stored: stored, current: current, here: here)
        // Not all here: only the catalogue's own revision, the one that will be fetched.
        return Choice.best(candidates, readyOnly: true) ?? candidates.first { $0.isCurrent }
    }

    /// What could show. Nothing newer than the catalogue's own revision: a
    /// catalogue is taken only when it is newer than the one before
    /// (`accepts`), so one that lists an older revision means it (a draft
    /// discarded, the Debug app signed out).
    private static func candidates(
        bundled: PracticeScene?,
        stored: [StoredScenePackage],
        current: RemoteSceneIndex.Entry?,
        here: (SceneMediaFile) -> Bool
    )
        -> [Choice]
    {
        let downloaded = stored
            .filter { self.supports(
                schema: $0.package.scene.schemaVersion,
                destination: $0.package.scene.destination.rawValue
            ) }
            .filter { current == nil || $0.package.scene.revision <= current?.revision ?? 0 }
            .map { stored in
                Choice(
                    revision: stored.package.scene.revision,
                    isCurrent: stored.file == current?.package,
                    content: .stored(stored),
                    missing: stored.package.media.filter { !here($0) }
                )
            }
        let own = bundled.map {
            Choice(revision: $0.revision, isCurrent: false, content: .bundled($0), missing: [])
        }
        return [own].compactMap(\.self) + downloaded
    }

    // MARK: - The list

    /// The catalogue's groups in its order. A bundled 場面 it does not list
    /// joins the group of its own group's id, or keeps that group at the end.
    private static func groups(
        _ shown: [SceneID: PracticeScene],
        index: RemoteSceneIndex?,
        bundle: SceneCatalog
    )
        -> [SceneGroup]
    {
        var groups = index?.groups.map { group in
            (id: group.id, title: group.title, scenes: group.scenes.compactMap { shown[$0] })
        } ?? []
        var placed = Set(groups.flatMap(\.scenes).map(\.id))
        for group in bundle.groups {
            let left = group.scenes.filter { !placed.contains($0.id) }.compactMap { shown[$0.id] }
            guard !left.isEmpty else { continue }
            if let same = groups.firstIndex(where: { $0.id == group.id }) {
                groups[same].scenes += left
            } else {
                groups.append((id: group.id, title: group.title, scenes: left))
            }
            placed.formUnion(left.map(\.id))
        }
        if index == nil, !groups.isEmpty {
            // Downloaded before, and the catalogue that said where is gone.
            let rest = shown.values.filter { !placed.contains($0.id) }.sorted { $0.id.rawValue < $1.id.rawValue }
            groups[groups.count - 1].scenes += rest
        }
        return groups.map { SceneGroup(id: $0.id, title: $0.title, scenes: $0.scenes) }
    }
}

extension RemoteSceneIndex {
    nonisolated func entry(_ id: SceneID) -> Entry? {
        self.scenes.first { $0.id == id }
    }
}

extension PracticeScene {
    /// Every photo and prop its staging names.
    nonisolated var imageNames: Set<String> {
        var names = Set<String>()
        for step in (self.stage?.steps ?? [:]).values {
            names.insert(step.background)
            names.formUnion(step.props ?? [])
            names.formUnion((step.replies ?? []).flatMap { $0.show ?? [] })
        }
        return names
    }
}
