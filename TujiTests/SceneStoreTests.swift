// The folder downloaded 場面 live in: only whole, checked files ever get a name there.

import CryptoKit
import Foundation
import Testing
@testable import Tuji

struct SceneStoreTests {
    private let directory = FileManager.default.temporaryDirectory
        .appendingPathComponent("scene-store-\(UUID().uuidString)", isDirectory: true)

    private var store: SceneStore {
        SceneStore(directory: self.directory)
    }

    private func name(_ data: Data, _ ext: String) -> String {
        SHA256.hash(data: data).map { String(format: "%02x", $0) }.joined() + "." + ext
    }

    /// A 場面檔 of `id` that lists `media`, and its name.
    private func package(_ id: String, media: [String]) -> (data: Data, file: String) {
        let text = #"{"zh-Hant":"t","zh-Hans":"t"}"#
        let files = media.map { #"{"name":"\#($0).mp3","file":"\#($0)","bytes":4}"# }.joined(separator: ",")
        let data = Data("""
        {"packageVersion":1,"media":[\(files)],
         "scene":{"schemaVersion":3,"id":"\(id)","revision":2,"destination":"japan",
          "audience":{"primary":"travel"},"access":"free","title":\(text),"summary":\(text),"questions":[]}}
        """.utf8)
        return (data, self.name(data, "json"))
    }

    private func everything() -> [String] {
        (FileManager.default.subpaths(atPath: self.directory.path) ?? []).filter {
            var isFolder: ObjCBool = false
            let path = self.directory.appendingPathComponent($0).path
            return FileManager.default.fileExists(atPath: path, isDirectory: &isFolder) && !isFolder.boolValue
        }
    }

    @Test
    func aWholeFileIsKeptUnderItsName() throws {
        defer { try? FileManager.default.removeItem(at: self.directory) }
        let clip = Data("clip".utf8)
        try self.store.saveFile(clip, as: self.name(clip, "mp3"))
        #expect(self.store.files() == [self.name(clip, "mp3")])
        #expect(try Data(contentsOf: self.store.url(self.name(clip, "mp3"))) == clip)
        // The same file again, from another 場面.
        try self.store.saveFile(clip, as: self.name(clip, "mp3"))
        #expect(self.everything().count == 1)
    }

    @Test
    func aFileWhoseBytesDoNotMatchItsNameIsRefused() throws {
        defer { try? FileManager.default.removeItem(at: self.directory) }
        let file = self.name(Data("clip".utf8), "mp3")
        #expect(throws: SceneStoreError.corrupt(file)) { try self.store.saveFile(Data("cli".utf8), as: file) }
        let package = self.package("cafe", media: [])
        #expect(throws: SceneStoreError.corrupt(package.file)) {
            try self.store.savePackage(package.data.dropLast(), as: package.file)
        }
        #expect(self.everything().isEmpty)
    }

    @Test
    func aWriteThatFailsLeavesNoHalfFile() throws {
        let files = self.directory.appendingPathComponent("files", isDirectory: true)
        defer {
            try? FileManager.default.setAttributes([.posixPermissions: 0o755], ofItemAtPath: files.path)
            try? FileManager.default.removeItem(at: self.directory)
        }
        try FileManager.default.createDirectory(at: files, withIntermediateDirectories: true)
        try FileManager.default.setAttributes([.posixPermissions: 0o555], ofItemAtPath: files.path)
        let clip = Data("clip".utf8)
        #expect(throws: CocoaError.self) { try self.store.saveFile(clip, as: self.name(clip, "mp3")) }
        #expect(self.store.files().isEmpty)
        #expect(self.everything().isEmpty)
    }

    @Test(arguments: ["../x.mp3", "x.mp3", "/etc/passwd"])
    func aNameThatLeavesTheFolderDoesNotDecode(name: String) throws {
        defer { try? FileManager.default.removeItem(at: self.directory) }
        #expect(throws: SceneStoreError.badName(name)) { try self.store.saveFile(Data("x".utf8), as: name) }
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(SceneMediaFile.self, from: Data(#"{"name":"a","file":"\#(name)","bytes":1}"#.utf8))
        }
        let entry = #"{"id":"a","revision":1,"schemaVersion":3,"destination":"japan","package":"\#(name)"}"#
        #expect(throws: DecodingError.self) {
            try JSONDecoder().decode(RemoteSceneIndex.Entry.self, from: Data(entry.utf8))
        }
    }

    @Test
    func theIndexSurvivesARelaunch() throws {
        defer { try? FileManager.default.removeItem(at: self.directory) }
        #expect(self.store.index() == nil)
        let hash = String(repeating: "a", count: 64)
        let json = """
        {"channel":"draft","catalogRevision":12,"code":"1a2b3c4d","filesBase":"https://img.example.com/scene-media/files",
         "groups":[{"id":"town","title":{"zh-Hant":"在街上","zh-Hans":"在街上","en":"Around town"},"scenes":["cafe"]}],
         "scenes":[{"id":"cafe","revision":2,"schemaVersion":3,"destination":"japan","package":"\(
             hash
         ).json","draft":true}]}
        """
        let index = try JSONDecoder().decode(RemoteSceneIndex.self, from: Data(json.utf8))
        try self.store.save(index)
        #expect(self.store.index() == index)
        #expect(self.store.index()?.scenes.first?.draft == true)
        #expect(self.store.index()?.groups.first?.title.en == "Around town")
        #expect(self.store.index()?.catalogRevision == 12)
    }

    @Test
    func anUnreadablePackageIsSkippedAndTheRestStillLoad() throws {
        defer { try? FileManager.default.removeItem(at: self.directory) }
        let cafe = self.package("cafe", media: [])
        try self.store.savePackage(cafe.data, as: cafe.file)
        // A format from the future, whole and correctly named.
        let future = Data(#"{"packageVersion":9,"hologram":true}"#.utf8)
        try self.store.savePackage(future, as: self.name(future, "json"))
        #expect(self.store.packages().map(\.file) == [cafe.file])
        #expect(self.store.packages().first?.package.scene.id.rawValue == "cafe")
    }

    @Test
    func pruningKeepsWhatTheKeptPackagesName() throws {
        defer { try? FileManager.default.removeItem(at: self.directory) }
        let clips = ["both", "cafe", "taxi"].map { Data($0.utf8) }
        let names = clips.map { self.name($0, "mp3") }
        for (clip, name) in zip(clips, names) {
            try self.store.saveFile(clip, as: name)
        }
        let cafe = self.package("cafe", media: [names[0], names[1]])
        let taxi = self.package("taxi", media: [names[0], names[2]])
        try self.store.savePackage(cafe.data, as: cafe.file)
        try self.store.savePackage(taxi.data, as: taxi.file)

        self.store.prune(keeping: [cafe.file])

        #expect(self.store.packages().map(\.file) == [cafe.file])
        #expect(self.store.files() == [names[0], names[1]])
    }

    @Test
    func theFolderIsLeftOutOfBackups() throws {
        defer { try? FileManager.default.removeItem(at: self.directory) }
        let clip = Data("clip".utf8)
        try self.store.saveFile(clip, as: self.name(clip, "mp3"))
        let values = try self.directory.resourceValues(forKeys: [.isExcludedFromBackupKey])
        #expect(values.isExcludedFromBackup == true)
    }
}
