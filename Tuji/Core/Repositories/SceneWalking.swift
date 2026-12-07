// 場面走一遍 — tuji-web `/api/scene-walk`.
//
// Moira plays the other person in a 場面 (the clerk, the staff) and the person
// answers in their own words. Like the topic chat, the server keeps the
// conversation and decides every race, so each action answers with the whole
// walk as the server now holds it, and the app draws that. Every generation
// carries a request id made here; sending the same id again never makes a
// second message or a second charge.

import Foundation

/// What the person leaned on for one line, in the server's order.
enum WalkSupport: String, Codable, Hashable, CaseIterable {
    case subtitles, slow, example, express, option, again
}

/// Who Moira plays. A value this app does not know reads as the clerk.
enum WalkPartner: String, Codable {
    case clerk, staff, customer, manager

    init(from decoder: Decoder) throws {
        let raw = try decoder.singleValueContainer().decode(String.self)
        self = WalkPartner(rawValue: raw) ?? .clerk
    }
}

/// Where the person came into the walk from.
enum SceneWalkEntry: String, Codable, Hashable {
    case done, detail, again
}

struct SceneWalkTurn: Codable, Equatable {
    let line: ChatTargetText
    let options: [ChatOption]
    let example: ChatTargetText?
    /// The line that ends the walk.
    let closing: Bool
}

struct SceneWalkUserLine: Codable, Equatable {
    let text: String
    let support: [WalkSupport]
}

extension SceneWalkUserLine {
    private enum CodingKeys: String, CodingKey {
        case text, support
    }

    /// A support this app does not know (the server is newer) is left out, so
    /// the walk still reads, as an unknown partner reads as the clerk.
    init(from decoder: Decoder) throws {
        let container = try decoder.container(keyedBy: CodingKeys.self)
        self.text = try container.decode(String.self, forKey: .text)
        self.support = try container.decode([String].self, forKey: .support).compactMap(WalkSupport.init(rawValue:))
    }
}

struct SceneWalkMessage: Codable, Equatable, Identifiable {
    let id: String
    /// "ai" or "user".
    let kind: String
    let createdAt: String
    let ai: SceneWalkTurn?
    let user: SceneWalkUserLine?
}

/// What the walk showed about the person's listening, in route order.
struct SceneWalkRecap: Codable, Equatable {
    struct Listening: Codable, Equatable {
        let questionId: String
        let asked: Bool
        let understood: Bool
    }

    /// 「要看畫面的」 questions.
    struct Screen: Codable, Equatable {
        let questionId: String
        let asked: Bool
    }

    let listening: [Listening]
    let screen: [Screen]
}

struct SceneWalkSummary: Codable, Equatable, Identifiable {
    let id: String
    let sceneId: String
    let sceneTitle: String
    let routeId: String
    let routeTitle: String
    /// "active" or "ended".
    let status: String
    let createdAt: String
    let updatedAt: String
    /// How many times the person answered.
    let answers: Int
    /// Points this walk's replies took.
    let spent: Int

    var isActive: Bool {
        self.status == "active"
    }
}

/// The walk as the server holds it, and what the last action added.
struct SceneWalkState: Codable, Equatable {
    let walk: SceneWalkSummary
    let partner: WalkPartner
    let intent: String
    let messages: [SceneWalkMessage]
    let pending: TopicChatPending?
    /// The walk has no opening yet: the last one failed.
    let needsOpening: Bool
    /// Free 幫我表達 left before the next answer.
    let assistsLeft: Int
    let offer: TopicChatOffer
    let recap: SceneWalkRecap
    /// Points a reply took.
    let charged: Int?
    /// 幫我表達's sentence.
    let express: ChatTargetText?
    /// Why the opening this action tried did not arrive.
    let openingError: String?
}

struct SceneWalkList: Codable, Equatable {
    let walks: [SceneWalkSummary]
    let offer: TopicChatOffer
}

struct SceneWalkStartBody: Encodable, Equatable {
    let requestId: String
    let uiLanguage: String
    let sceneId: SceneID
    let sceneRevision: Int
    let entry: SceneWalkEntry
    let fresh: Bool
}

struct SceneWalkReplyBody: Encodable, Equatable {
    let requestId: String
    let uiLanguage: String
    let text: String
    let replyTo: String
    let support: [WalkSupport]
}

struct SceneWalkExpressBody: Encodable, Equatable {
    let requestId: String
    let uiLanguage: String
    let idea: String
}

@MainActor
protocol SceneWalking {
    func list(uiLanguage: String) async throws -> SceneWalkList
    func start(
        requestId: String,
        uiLanguage: String,
        sceneId: SceneID,
        sceneRevision: Int,
        entry: SceneWalkEntry,
        fresh: Bool
    ) async throws
        -> SceneWalkState
    func read(id: String, uiLanguage: String) async throws -> SceneWalkState
    func delete(id: String) async throws
    func opening(id: String, requestId: String, uiLanguage: String) async throws -> SceneWalkState
    func reply(
        id: String,
        requestId: String,
        uiLanguage: String,
        text: String,
        replyTo: String,
        support: [WalkSupport]
    ) async throws
        -> SceneWalkState
    func express(id: String, requestId: String, uiLanguage: String, idea: String) async throws -> SceneWalkState
    /// True when the server stopped it; false when it had already landed or failed.
    func stop(id: String, requestId: String) async throws -> Bool
    func end(id: String, requestId: String, uiLanguage: String) async throws -> SceneWalkState
}

@MainActor
struct LiveSceneWalkRepository: SceneWalking {
    private let api: APIClient

    init(api: APIClient = .shared) {
        self.api = api
    }

    private struct OpeningBody: Encodable {
        let requestId: String
        let uiLanguage: String
    }

    private struct StopBody: Encodable {
        let requestId: String
    }

    private struct Stopped: Decodable {
        let stopped: Bool
    }

    func list(uiLanguage: String) async throws -> SceneWalkList {
        try await self.api.get(.sceneWalks(uiLanguage: uiLanguage))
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
        try await self.api.post(
            .sceneWalkStart,
            body: SceneWalkStartBody(
                requestId: requestId, uiLanguage: uiLanguage, sceneId: sceneId,
                sceneRevision: sceneRevision, entry: entry, fresh: fresh
            )
        )
    }

    func read(id: String, uiLanguage: String) async throws -> SceneWalkState {
        try await self.api.get(.sceneWalk(id: id, uiLanguage: uiLanguage))
    }

    func delete(id: String) async throws {
        try await self.api.delete(.sceneWalk(id: id, uiLanguage: nil))
    }

    func opening(id: String, requestId: String, uiLanguage: String) async throws -> SceneWalkState {
        try await self.api.post(
            .sceneWalkAction(id: id, action: "opening"),
            body: OpeningBody(requestId: requestId, uiLanguage: uiLanguage)
        )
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
        try await self.api.post(
            .sceneWalkAction(id: id, action: "reply"),
            body: SceneWalkReplyBody(
                requestId: requestId, uiLanguage: uiLanguage, text: text,
                replyTo: replyTo, support: support
            )
        )
    }

    func express(id: String, requestId: String, uiLanguage: String, idea: String) async throws -> SceneWalkState {
        try await self.api.post(
            .sceneWalkAction(id: id, action: "express"),
            body: SceneWalkExpressBody(requestId: requestId, uiLanguage: uiLanguage, idea: idea)
        )
    }

    func stop(id: String, requestId: String) async throws -> Bool {
        let result: Stopped = try await self.api.post(
            .sceneWalkAction(id: id, action: "stop"),
            body: StopBody(requestId: requestId)
        )
        return result.stopped
    }

    func end(id: String, requestId: String, uiLanguage: String) async throws -> SceneWalkState {
        try await self.api.post(
            .sceneWalkAction(id: id, action: "end"),
            body: OpeningBody(requestId: requestId, uiLanguage: uiLanguage)
        )
    }
}
