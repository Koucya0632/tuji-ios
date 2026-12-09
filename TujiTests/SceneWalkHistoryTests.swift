// 對話紀錄 lists walks beside topic chats, newest first. A walk list that
// fails to load never hides the topic chats.

import Foundation
import Testing
@testable import Tuji

@MainActor
private final class WalkListFake: SceneWalking {
    var walks: [SceneWalkSummary] = []
    var fails = false
    private(set) var deleted: [String] = []

    struct Boom: Error {}

    func list(uiLanguage: String) async throws -> SceneWalkList {
        if self.fails { throw Boom() }
        return SceneWalkList(walks: self.walks, offer: TopicChatOffer(minPoints: 1, maxPoints: 5, available: 0))
    }

    func delete(id: String) async throws {
        if self.fails { throw Boom() }
        self.deleted.append(id)
    }

    func start(
        requestId: String,
        uiLanguage: String,
        sceneId: SceneID,
        sceneRevision: Int,
        entry: SceneWalkEntry,
        fresh: Bool
    ) async throws
        -> SceneWalkState
    {
        throw Boom()
    }

    func read(id: String, uiLanguage: String) async throws -> SceneWalkState {
        throw Boom()
    }

    func opening(id: String, requestId: String, uiLanguage: String) async throws -> SceneWalkState {
        throw Boom()
    }

    func reply(
        id: String,
        requestId: String,
        uiLanguage: String,
        text: String,
        replyTo: String,
        support: [WalkSupport]
    ) async throws
        -> SceneWalkState
    {
        throw Boom()
    }

    func express(
        id: String,
        requestId: String,
        uiLanguage: String,
        idea: String
    ) async throws
        -> SceneWalkState
    {
        throw Boom()
    }

    func stop(id: String, requestId: String) async throws -> Bool {
        throw Boom()
    }

    func end(id: String, requestId: String, uiLanguage: String) async throws -> SceneWalkState {
        throw Boom()
    }
}

private func topic(_ id: String, updatedAt: String) -> TopicChatSummary {
    TopicChatSummary(
        id: id, learningDirection: "zh-ja", topicId: "street", topicName: "街上", topicVersion: 1,
        status: "ended", updatedAt: updatedAt, answers: 2, spent: 0, review: nil
    )
}

private func walk(_ id: String, updatedAt: String) -> SceneWalkSummary {
    SceneWalkSummary(
        id: id, sceneId: "konbini-checkout", sceneTitle: "便利商店結帳", routeId: "bento",
        routeTitle: "買便當", status: "ended", createdAt: updatedAt, updatedAt: updatedAt, answers: 3, spent: 4
    )
}

@MainActor
struct SceneWalkHistoryTests {
    @Test
    func `merged lists newest first across topics and walks`() {
        let items = ChatHistoryItem.merged(
            topics: [
                topic("t-old", updatedAt: "2026-12-01T00:00:00Z"),
                topic("t-new", updatedAt: "2026-12-06T00:00:00Z")
            ],
            walks: [walk("w-mid", updatedAt: "2026-12-04T00:00:00.000Z")]
        )
        #expect(items.map(\.id) == ["t-new", "w-mid", "t-old"])
    }

    @Test
    func `a walk row is titled by the scene and subtitled by the route`() {
        let item = ChatHistoryItem.walk(walk("w1", updatedAt: "2026-12-04T00:00:00.000Z"))
        #expect(item.title == "便利商店結帳")
        #expect(item.walkRoute == "買便當")
        #expect(ChatHistoryItem.topic(topic("t", updatedAt: "2026-12-01T00:00:00Z")).title == "街上")
    }

    @Test
    func `a failing walk list leaves the topic chats showing`() async {
        let fake = WalkListFake()
        fake.fails = true
        let loaded = await ChatHistoryWalks(repository: fake).load(uiLanguage: "zh-Hant")
        #expect(loaded == nil)
        let items = ChatHistoryItem.merged(
            topics: [topic("t1", updatedAt: "2026-12-01T00:00:00Z")],
            walks: loaded ?? []
        )
        #expect(items.map(\.id) == ["t1"])
    }
}
