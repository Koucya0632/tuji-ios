// The network half of 場面 delivery: the catalogue from the API, the files
// from storage.

import Foundation

protocol SceneRemote: Sendable {
    func index() async throws -> RemoteSceneIndex
    /// The bytes at `<base>/<name>`. Anything but a 200 throws.
    func file(_ name: String, base: URL) async throws -> Data
}

struct LiveSceneRemote: SceneRemote {
    private let api: APIClient
    private let urlSession: URLSession

    init(api: APIClient = .shared, urlSession: URLSession = .shared) {
        self.api = api
        self.urlSession = urlSession
    }

    func index() async throws -> RemoteSceneIndex {
        #if DEBUG
        // Whoever may see drafts sees them here; for everyone else, and signed
        // out, this fails and the published ones are read.
        if let drafts = try? await self.api.get(.sceneDrafts, as: RemoteSceneIndex.self) { return drafts }
        #endif
        return try await self.api.get(.scenes)
    }

    func file(_ name: String, base: URL) async throws -> Data {
        var request = URLRequest(url: base.appendingPathComponent(name))
        // `SceneStore` keeps what is downloaded; a second copy in the cache is waste.
        request.cachePolicy = .reloadIgnoringLocalCacheData
        request.timeoutInterval = 30
        let (data, response) = try await self.urlSession.data(for: request)
        try APIError.check(response, data: data)
        return data
    }
}
