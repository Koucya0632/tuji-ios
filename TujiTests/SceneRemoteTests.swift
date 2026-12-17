// The catalogue as the server writes it (tuji-web lib/scenes/http.ts), and the
// files beside it.

import Foundation
import Testing
@testable import Tuji

@MainActor
struct SceneRemoteTests {
    private nonisolated static let hash = String(repeating: "a", count: 64)
    private nonisolated static let published = """
    {"channel":"published","catalogRevision":4,
     "filesBase":"https://img.example.com/scene-media/files","added_later":{"x":1},
     "groups":[{"id":"town","title":{"zh-Hant":"在街上","zh-Hans":"在街上","en":"Around town"},
                "scenes":["cafe"],"icon":"pin"}],
     "scenes":[{"id":"cafe","revision":2,"schemaVersion":3,"destination":"moon","package":"\(hash).json","size":9}]}
    """

    private func remote(
        auth: any AccessTokenProviding = FakeAuth(),
        handler: @escaping @Sendable (URLRequest) -> StubResponse
    )
        -> LiveSceneRemote
    {
        let key = StubRegistry.register(handler)
        let config = URLSessionConfiguration.ephemeral
        config.protocolClasses = [StubURLProtocol.self]
        config.httpAdditionalHeaders = [StubURLProtocol.headerKey: key]
        let session = URLSession(configuration: config)
        return LiveSceneRemote(
            api: APIClient(auth: auth, urlSession: session, baseURL: URL(string: "https://stub.invalid")!),
            urlSession: session
        )
    }

    @Test
    func theCatalogueDecodesAndIgnoresWhatItDoesNotKnow() async throws {
        let index = try await self.remote { request in
            request.url?.path == "/api/scenes"
                ? StubResponse(status: 200, body: Self.published)
                : StubResponse(status: 403, body: "")
        }.index()
        #expect(index.filesBase.absoluteString == "https://img.example.com/scene-media/files")
        #expect(index.groups.map(\.id) == ["town"])
        #expect(index.groups.first?.title.zhHant == "在街上")
        // A 地區 this app has never heard of does not break the rest.
        #expect(index.scenes.map(\.destination) == ["moon"])
        #expect(index.scenes.first?.package == Self.hash + ".json")
        #expect(index.scenes.first?.draft == nil)
        #expect(index.channel == .published)
        #expect(index.catalogRevision == 4)
        #expect(index.code == nil)
    }

    @Test
    func anEmptyCatalogueIsStillACatalogue() async throws {
        let index = try await self.remote { _ in
            StubResponse(
                status: 200,
                body: #"{"channel":"published","catalogRevision":0,"filesBase":"https://img.example.com/f","groups":[],"scenes":[]}"#
            )
        }.index()
        #expect(index.scenes.isEmpty)
        #expect(index.groups.isEmpty)
    }

    @Test
    func aDebugBuildShowsDraftsToWhoeverMaySeeThem() async throws {
        let drafts = Self.published.replacing(#""size":9"#, with: #""draft":true"#)
            .replacing(#""channel":"published""#, with: #""channel":"draft","code":"1a2b3c4d""#)
        let handler: @Sendable (URLRequest) -> StubResponse = { request in
            request.url?.path == "/api/scenes/draft"
                ? StubResponse(status: 200, body: drafts)
                : StubResponse(status: 200, body: Self.published)
        }
        #expect(try await self.remote(handler: handler).index().scenes.first?.draft == true)
        // Signed out, there is nobody to ask for drafts as.
        let signedOut = self.remote(auth: FakeAuth(tokens: [], isSignedIn: false), handler: handler)
        #expect(try await signedOut.index().scenes.first?.draft == nil)
    }

    @Test
    func theDraftCatalogueGivesWayOnlyToAnAccountItTurnsAway() async throws {
        let published = SceneFixture.index([], groups: [("town", [])], number: 3)
        let drafts = SceneFixture.index([], groups: [("town", [])], channel: .draft, number: 9)
        for refusal in [APIError.unauthorized, .forbidden] {
            let read = try await LiveSceneRemote.pick(drafts: { throw refusal }, published: { published })
            #expect(read == published)
        }
        let read = try await LiveSceneRemote.pick(drafts: { drafts }, published: {
            Issue.record("the published catalogue was asked for")
            return published
        })
        #expect(read == drafts)
        // Offline is not "no drafts": nothing is read, and the list stays as it is.
        await #expect(throws: APIError.self) {
            try await LiveSceneRemote.pick(
                drafts: { throw APIError.transport(URLError(.notConnectedToInternet)) },
                published: { published }
            )
        }
    }

    @Test
    func aFailedCatalogueThrows() async {
        await #expect(throws: APIError.self) {
            try await self.remote { _ in StubResponse(status: 503, body: "") }.index()
        }
    }

    @Test
    func aFileIsReadFromBesideTheCatalogue() async throws {
        let base = try #require(URL(string: "https://img.example.com/scene-media/files"))
        let name = Self.hash + ".mp3"
        let remote = self.remote { request in
            request.url?.absoluteString == "https://img.example.com/scene-media/files/\(name)"
                && request.cachePolicy == .reloadIgnoringLocalCacheData
                ? StubResponse(status: 200, body: "clip")
                : StubResponse(status: 404, body: "not found")
        }
        #expect(try await remote.file(name, base: base, onAnyNetwork: true) == Data("clip".utf8))
        // An error page must never be taken for a clip.
        await #expect(throws: APIError.self) { try await remote.file("other.mp3", base: base, onAnyNetwork: true) }
    }

    @Test
    func aFileFetchedWithoutBeingAskedNeverGoesOverMobileData() throws {
        let base = try #require(URL(string: "https://img.example.com/scene-media/files"))
        let name = Self.hash + ".mp3"
        let wifi = LiveSceneRemote.request(for: name, base: base, onAnyNetwork: false)
        #expect(!wifi.allowsExpensiveNetworkAccess)
        #expect(!wifi.allowsConstrainedNetworkAccess)
        #expect(wifi.url?.absoluteString == "https://img.example.com/scene-media/files/\(name)")
        let any = LiveSceneRemote.request(for: name, base: base, onAnyNetwork: true)
        #expect(any.allowsExpensiveNetworkAccess)
        #expect(any.allowsConstrainedNetworkAccess)
    }

    @Test
    func theSystemRefusingMobileDataIsToldApartFromAFailure() {
        let refused = URLError(
            .notConnectedToInternet,
            userInfo: [NSURLErrorNetworkUnavailableReasonKey: URLError.NetworkUnavailableReason.expensive.rawValue]
        )
        #expect(LiveSceneRemote.refusal(refused, onAnyNetwork: false) is SceneNetworkRefused)
        #expect(!(LiveSceneRemote.refusal(URLError(.timedOut), onAnyNetwork: false) is SceneNetworkRefused))
        // Sent on any network, it was not held back for being off Wi-Fi (the app's own
        // mobile data switched off, say): a failure like any other, never retried as a refusal.
        #expect(LiveSceneRemote.refusal(refused, onAnyNetwork: true) is URLError)
    }
}
