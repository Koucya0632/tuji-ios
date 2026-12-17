// The network half of 場面 delivery: the catalogue from the API, the files
// from storage.

import Foundation

protocol SceneRemote: Sendable {
    func index() async throws -> RemoteSceneIndex
    /// The bytes at `<base>/<name>`. Anything but a 200 throws. Not
    /// `onAnyNetwork`, it never goes over mobile data or Low Data Mode, even
    /// when the phone leaves Wi-Fi halfway: it throws `SceneNetworkRefused`.
    func file(_ name: String, base: URL, onAnyNetwork: Bool) async throws -> Data
}

/// The system would not send a file the app may not fetch on this network.
nonisolated struct SceneNetworkRefused: Error {}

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

    func file(_ name: String, base: URL, onAnyNetwork: Bool) async throws -> Data {
        let (data, response): (Data, URLResponse)
        do {
            (data, response) = try await self.urlSession.data(for: Self.request(
                for: name,
                base: base,
                onAnyNetwork: onAnyNetwork
            ))
        } catch {
            throw Self.refusal(error, onAnyNetwork: onAnyNetwork)
        }
        try APIError.check(response, data: data)
        return data
    }

    static func request(for name: String, base: URL, onAnyNetwork: Bool) -> URLRequest {
        var request = URLRequest(url: base.appendingPathComponent(name))
        // `SceneStore` keeps what is downloaded; a second copy in the cache is waste.
        request.cachePolicy = .reloadIgnoringLocalCacheData
        request.timeoutInterval = 30
        request.allowsExpensiveNetworkAccess = onAnyNetwork
        request.allowsConstrainedNetworkAccess = onAnyNetwork
        return request
    }

    /// `SceneNetworkRefused` for a request kept off mobile data that the
    /// system held back because of the network it is on; anything else as it
    /// is. One sent on any network was not refused for being off Wi-Fi (the
    /// app's own mobile data switched off, say): that is a failure, or an
    /// opened 場面 would ask again for ever.
    static func refusal(_ error: any Error, onAnyNetwork: Bool) -> any Error {
        !onAnyNetwork && (error as? URLError)?.networkUnavailableReason != nil ? SceneNetworkRefused() : error
    }
}
