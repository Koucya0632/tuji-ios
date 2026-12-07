// 對話紀錄 — one list for topic chats and 走一遍 walks, newest first.

import Foundation

enum ChatHistoryItem: Identifiable, Equatable {
    case topic(TopicChatSummary)
    case walk(SceneWalkSummary)

    var id: String {
        switch self {
        case let .topic(chat): chat.id
        case let .walk(walk): walk.id
        }
    }

    /// A topic chat's topic, a walk's scene.
    var title: String {
        switch self {
        case let .topic(chat): chat.topicName
        case let .walk(walk): walk.sceneTitle
        }
    }

    /// The route a walk took; nil for a topic chat.
    var walkRoute: String? {
        if case let .walk(walk) = self { walk.routeTitle } else { nil }
    }

    var isActive: Bool {
        switch self {
        case let .topic(chat): chat.isActive
        case let .walk(walk): walk.isActive
        }
    }

    private var updatedAt: String {
        switch self {
        case let .topic(chat): chat.updatedAt
        case let .walk(walk): walk.updatedAt
        }
    }

    /// The two lists use different ISO-8601 shapes (with and without
    /// fractional seconds), so order by the parsed instant, not the string.
    static func merged(topics: [TopicChatSummary], walks: [SceneWalkSummary]) -> [ChatHistoryItem] {
        let items = topics.map(ChatHistoryItem.topic) + walks.map(ChatHistoryItem.walk)
        return items
            .map { ($0, Self.instant($0.updatedAt)) }
            .enumerated()
            .sorted { a, b in
                a.element.1 == b.element.1 ? a.offset < b.offset : a.element.1 > b.element.1
            }
            .map(\.element.0)
    }

    private static func instant(_ iso: String) -> Date {
        let plain = ISO8601DateFormatter()
        let fractional = ISO8601DateFormatter()
        fractional.formatOptions = [.withInternetDateTime, .withFractionalSeconds]
        return fractional.date(from: iso) ?? plain.date(from: iso) ?? .distantPast
    }
}

/// Reads the walk list for the history page. A failure answers nil, so the
/// page keeps what it has and the topic chats still show.
@MainActor
struct ChatHistoryWalks {
    let repository: SceneWalking

    init(repository: SceneWalking = LiveSceneWalkRepository()) {
        self.repository = repository
    }

    func load(uiLanguage: String) async -> [SceneWalkSummary]? {
        try? await self.repository.list(uiLanguage: uiLanguage).walks
    }
}
