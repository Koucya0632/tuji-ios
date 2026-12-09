import Foundation
import Testing
@testable import Tuji

struct SceneWalkWireTests {
    /// A reply's answer: the server's `WalkState` plus `charged`, no `express`.
    private static let replyJSON = """
    {
      "walk": {"id": "w1", "sceneId": "konbini-checkout", "sceneTitle": "便利商店結帳",
               "routeId": "r1", "routeTitle": "買便當", "status": "active",
               "createdAt": "2026-12-07T01:00:00.000Z", "updatedAt": "2026-12-07T01:02:00.000Z",
               "answers": 1, "spent": 12},
      "partner": "clerk",
      "intent": "買便當",
      "messages": [
        {"id": "m1", "kind": "ai", "createdAt": "2026-12-07T01:00:00.000Z",
         "ai": {"line": {"text": "温めますか？", "reading": "あたためますか", "translation": "要加熱嗎？"},
                "options": [{"label": "はい", "answer": {"text": "はい、お願いします。"}}],
                "closing": false}},
        {"id": "m2", "kind": "user", "createdAt": "2026-12-07T01:01:00.000Z",
         "user": {"text": "はい", "support": ["subtitles", "again"]}}
      ],
      "needsOpening": false,
      "assistsLeft": 2,
      "offer": {"minPoints": 5, "maxPoints": 20, "available": 300},
      "recap": {"listening": [{"questionId": "q1", "asked": true, "understood": true}],
                "screen": [{"questionId": "q2", "asked": false}]},
      "charged": 12
    }
    """

    private func decode(_ json: String) throws -> SceneWalkState {
        try JSONDecoder.tuji.decode(SceneWalkState.self, from: Data(json.utf8))
    }

    @Test("decodes a reply state with recap and charged")
    func decodesReply() throws {
        let state = try self.decode(Self.replyJSON)
        #expect(state.walk.sceneId == "konbini-checkout")
        #expect(state.walk.isActive)
        #expect(state.walk.spent == 12)
        #expect(state.partner == .clerk)
        #expect(state.charged == 12)
        #expect(state.express == nil)
        #expect(state.openingError == nil)
        #expect(state.pending == nil)
        #expect(state.messages.count == 2)
        #expect(state.messages[0].ai?.options.first?.label == "はい")
        #expect(state.messages[0].ai?.example == nil)
        #expect(state.messages[0].ai?.closing == false)
        #expect(state.messages[1].user?.support == [.subtitles, .again])
        #expect(state.recap.listening == [.init(questionId: "q1", asked: true, understood: true)])
        #expect(state.recap.screen == [.init(questionId: "q2", asked: false)])
        #expect(state.offer.available == 300)
    }

    @Test("an unknown partner reads as the clerk")
    func unknownPartner() throws {
        let json = Self.replyJSON.replacingOccurrences(of: "\"partner\": \"clerk\"", with: "\"partner\": \"pilot\"")
        #expect(try self.decode(json).partner == .clerk)
        let manager = Self.replyJSON.replacingOccurrences(
            of: "\"partner\": \"clerk\"",
            with: "\"partner\": \"manager\""
        )
        #expect(try self.decode(manager).partner == .manager)
    }

    @Test("a support this app does not know is left out, and the walk still reads")
    func unknownSupport() throws {
        let json = Self.replyJSON.replacingOccurrences(
            of: "\"support\": [\"subtitles\", \"again\"]",
            with: "\"support\": [\"subtitles\", \"translate\", \"again\"]"
        )
        #expect(json != Self.replyJSON)
        let state = try self.decode(json)
        #expect(state.messages[1].user?.support == [.subtitles, .again])
        #expect(state.messages[1].user?.text == "はい")
    }

    @Test("reply body encodes the server's keys")
    func replyBody() throws {
        let body = SceneWalkReplyBody(
            requestId: "r1", uiLanguage: "zh-Hant", text: "はい", replyTo: "m1",
            support: [.subtitles, .again]
        )
        let data = try JSONEncoder.tuji.encode(body)
        let object = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
        #expect(Set(object.keys) == ["requestId", "uiLanguage", "text", "replyTo", "support"])
        #expect(object["support"] as? [String] == ["subtitles", "again"])
        #expect(object["text"] as? String == "はい")
        #expect(object["replyTo"] as? String == "m1")
    }

    @Test("start body encodes the scene and entry")
    func startBody() throws {
        let body = SceneWalkStartBody(
            requestId: "r1", uiLanguage: "en", sceneId: SceneID(rawValue: "konbini-checkout"),
            sceneRevision: 2, entry: .detail, fresh: true
        )
        let data = try JSONEncoder.tuji.encode(body)
        let object = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
        #expect(object["sceneId"] as? String == "konbini-checkout")
        #expect(object["sceneRevision"] as? Int == 2)
        #expect(object["entry"] as? String == "detail")
        #expect(object["fresh"] as? Bool == true)
    }

    @Test("express body names the idea")
    func expressBody() throws {
        let data = try JSONEncoder.tuji.encode(SceneWalkExpressBody(requestId: "r1", uiLanguage: "en", idea: "袋は要りません"))
        let object = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
        #expect(object["idea"] as? String == "袋は要りません")
    }

    @Test("endpoints route to the scene-walk paths")
    func endpoints() {
        let list = Endpoint.sceneWalks(uiLanguage: "zh-Hant").descriptor
        #expect(list.path == "/api/scene-walk")
        #expect(list.queryItems == [URLQueryItem(name: "uiLanguage", value: "zh-Hant")])
        #expect(list.policy.cachePolicy == .reloadIgnoringLocalCacheData)

        let start = Endpoint.sceneWalkStart.descriptor
        #expect(start.path == "/api/scene-walk")
        #expect(start.queryItems.isEmpty)
        #expect(start.policy.timeout > list.policy.timeout)

        let one = Endpoint.sceneWalk(id: "w1", uiLanguage: "en").descriptor
        #expect(one.path == "/api/scene-walk/w1")
        #expect(one.queryItems == [URLQueryItem(name: "uiLanguage", value: "en")])
        #expect(one.policy.cachePolicy == .reloadIgnoringLocalCacheData)
        #expect(Endpoint.sceneWalk(id: "w1", uiLanguage: nil).descriptor.queryItems.isEmpty)

        let action = Endpoint.sceneWalkAction(id: "w1", action: "reply").descriptor
        #expect(action.path == "/api/scene-walk/w1/reply")
        #expect(action.policy.timeout > list.policy.timeout)
    }
}
