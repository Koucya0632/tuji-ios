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
        return try await Self.pick(
            drafts: { try await self.api.get(.sceneDrafts) },
            published: { try await self.api.get(.scenes) }
        )
        #else
        return try await self.api.get(.scenes)
        #endif
    }

    /// The draft catalogue for whoever may see it, the published one for an
    /// account it turns away (signed out, not on the list). Any other failure
    /// is a failure: offline is not "no drafts".
    static func pick(
        drafts: () async throws -> RemoteSceneIndex,
        published: () async throws -> RemoteSceneIndex
    ) async throws
        -> RemoteSceneIndex
    {
        do {
            return try await drafts()
        } catch APIError.unauthorized, APIError.forbidden {
            return try await published()
        }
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
