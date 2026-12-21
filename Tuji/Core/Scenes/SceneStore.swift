// Downloaded 場面: Application Support/scene-packages, with the catalogue last
// read, the 場面檔 and the files they name.
//
// Files are named by the sha256 of their bytes. Verify on write and when
// reopening the cache, since files on disk can become damaged after download.
// The folder stays out of backups: everything can be downloaded again.

import CryptoKit
import Foundation
import OSLog

nonisolated enum SceneStoreError: Error, Equatable {
    /// The bytes are not what the name says.
    case corrupt(String)
    case badName(String)
}

/// A 場面檔 on this phone.
nonisolated struct StoredScenePackage {
    let file: String
    let package: ScenePackage
}

nonisolated struct SceneStore {
    private let root: URL
    private let log = Logger(subsystem: "app.tuji.ios", category: "scenes")

    init(directory: URL? = nil) {
        self.root = directory ?? FileManager.default
            .urls(for: .applicationSupportDirectory, in: .userDomainMask)[0]
            .appendingPathComponent("scene-packages", isDirectory: true)
    }

    private var indexURL: URL {
        self.root.appendingPathComponent("index.json")
    }

    private var packagesFolder: URL {
        self.root.appendingPathComponent("packages", isDirectory: true)
    }

    private var filesFolder: URL {
        self.root.appendingPathComponent("files", isDirectory: true)
    }

    // MARK: - The catalogue

    /// The catalogue last saved, nil when there is none yet.
    func index() -> RemoteSceneIndex? {
        guard let data = try? Data(contentsOf: self.indexURL) else { return nil }
        do {
            return try JSONDecoder().decode(RemoteSceneIndex.self, from: data)
        } catch {
            self.log.error("scene catalogue unreadable: \(error, privacy: .public)")
            return nil
        }
    }

    func save(_ index: RemoteSceneIndex) throws {
        try self.makeFolder(self.root)
        try JSONEncoder().encode(index).write(to: self.indexURL, options: .atomic)
    }

    // MARK: - 場面檔

    /// Every 場面檔 this app can read. One it cannot (from a newer format) is
    /// left out, and the app goes on with what it has.
    func packages() -> [StoredScenePackage] {
        self.names(in: self.packagesFolder).sorted().compactMap { file in
            do {
                let data = try Data(contentsOf: self.packagesFolder.appendingPathComponent(file))
                guard file.hasPrefix(self.digest(data)) else { throw SceneStoreError.corrupt(file) }
                return try StoredScenePackage(file: file, package: JSONDecoder().decode(ScenePackage.self, from: data))
            } catch {
                self.log.error("scene package \(file, privacy: .public) skipped: \(error, privacy: .public)")
                return nil
            }
        }
    }

    func savePackage(_ data: Data, as file: String) throws {
        try self.save(data, as: file, in: self.packagesFolder)
    }

    // MARK: - Clips and photos

    func files() -> Set<String> {
        Set(self.names(in: self.filesFolder).filter { file in
            do {
                let input = try FileHandle(forReadingFrom: self.filesFolder.appendingPathComponent(file))
                defer { try? input.close() }
                var hash = SHA256()
                while let chunk = try input.read(upToCount: 64 * 1024), !chunk.isEmpty {
                    hash.update(data: chunk)
                }
                let digest = hash.finalize().map { String(format: "%02x", $0) }.joined()
                guard file.hasPrefix(digest) else { throw SceneStoreError.corrupt(file) }
                return true
            } catch {
                self.log.error("scene file \(file, privacy: .public) skipped: \(error, privacy: .public)")
                return false
            }
        })
    }

    func saveFile(_ data: Data, as file: String) throws {
        try self.save(data, as: file, in: self.filesFolder)
    }

    func url(_ file: String) -> URL {
        self.filesFolder.appendingPathComponent(file)
    }

    /// Delete everything but these 場面檔 and the files they name.
    func prune(keeping packages: Set<String>) {
        self.prune(keeping: self.packages().filter { packages.contains($0.file) })
    }

    /// The same, for 場面檔 already read.
    func prune(keeping kept: [StoredScenePackage]) {
        self.delete(in: self.packagesFolder, except: Set(kept.map(\.file)))
        self.delete(in: self.filesFolder, except: Set(kept.flatMap { $0.package.media.map(\.file) }))
    }

    // MARK: - Files

    private func save(_ data: Data, as file: String, in folder: URL) throws {
        guard SceneFileName.isValid(file) else { throw SceneStoreError.badName(file) }
        guard file.hasPrefix(self.digest(data)) else { throw SceneStoreError.corrupt(file) }
        try self.makeFolder(folder)
        // Atomic: written beside its place, then given its name.
        try data.write(to: folder.appendingPathComponent(file), options: .atomic)
    }

    private func digest(_ data: Data) -> String {
        SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined()
    }

    private func makeFolder(_ folder: URL) throws {
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: true)
        var root = self.root
        var values = URLResourceValues()
        values.isExcludedFromBackup = true
        try root.setResourceValues(values)
    }

    private func names(in folder: URL) -> Set<String> {
        let found = (try? FileManager.default.contentsOfDirectory(atPath: folder.path)) ?? []
        return Set(found.filter(SceneFileName.isValid))
    }

    private func delete(in folder: URL, except kept: Set<String>) {
        for name in (try? FileManager.default.contentsOfDirectory(atPath: folder.path)) ?? []
            where !kept.contains(name)
        {
            do {
                try FileManager.default.removeItem(at: folder.appendingPathComponent(name))
            } catch {
                self.log.error("scene file \(name, privacy: .public) not deleted: \(error, privacy: .public)")
            }
        }
    }
}
