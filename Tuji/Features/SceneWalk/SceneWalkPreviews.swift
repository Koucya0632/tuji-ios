// 場面走一遍 — a walk that answers from memory, for the screen's previews.

#if DEBUG
import SwiftUI

/// The five states the screen is checked in.
enum SceneWalkPreview: String, CaseIterable {
    case opening, waiting, subtitles, sending, outOfPoints

    /// A walk on the bundled café 場面, loaded and put in this state. Moira stays quiet.
    func makeModel() async -> SceneWalkModel {
        let repository = SceneWalkPreviewRepository(
            state: self == .opening ? .previewOpening : .previewWaiting,
            reply: self == .outOfPoints ? .outOfPoints : .hangs
        )
        let id = SceneID(rawValue: "cafe")
        let model = SceneWalkModel(
            open: .scene(id, entry: .done),
            scene: SceneCatalog.bundled.scene(id),
            repository: repository,
            speech: SceneWalkPreviewSilence()
        )
        await model.load()
        switch self {
        case .opening, .waiting:
            break
        case .subtitles:
            model.toggleSubtitles()
        case .sending:
            model.draft = "アイスラテのMを、店内で。"
            Task { await model.send() }
            await Task.yield()
        case .outOfPoints:
            model.draft = "アイスラテのMを、店内で。"
            await model.send()
        }
        return model
    }
}

struct SceneWalkPreviewHost: View {
    let preview: SceneWalkPreview
    @State private var model: SceneWalkModel?

    var body: some View {
        NavigationStack {
            if let model {
                SceneWalkView(model: model)
            }
        }
        .environment(StudyFocus.shared)
        .environment(SettingsStore.shared)
        .task { self.model = await self.preview.makeModel() }
    }
}

@MainActor
private final class SceneWalkPreviewRepository: SceneWalking {
    enum Reply { case hangs, outOfPoints }

    var state: SceneWalkState
    let reply: Reply

    init(state: SceneWalkState, reply: Reply) {
        self.state = state
        self.reply = reply
    }

    func list(uiLanguage: String) async throws -> SceneWalkList {
        SceneWalkList(walks: [self.state.walk], offer: self.state.offer)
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
        self.state
    }

    func read(id: String, uiLanguage: String) async throws -> SceneWalkState {
        self.state
    }

    func delete(id: String) async throws {}

    func opening(id: String, requestId: String, uiLanguage: String) async throws -> SceneWalkState {
        self.state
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
        switch self.reply {
        case .hangs:
            // As the server does while it writes: the walk says the answer is pending.
            self.state = self.state.pending(TopicChatPending(requestId: requestId, kind: "reply", text: text))
            try await Task.sleep(for: .seconds(3600))
            return self.state
        case .outOfPoints:
            throw APIError.conflict(reason: "insufficient_credits", message: nil)
        }
    }

    func express(id: String, requestId: String, uiLanguage: String, idea: String) async throws -> SceneWalkState {
        self.state
    }

    func stop(id: String, requestId: String) async throws -> Bool {
        true
    }

    func end(id: String, requestId: String, uiLanguage: String) async throws -> SceneWalkState {
        self.state
    }
}

private struct SceneWalkPreviewSilence: SpeechPlaying {
    func canPlay(_ urlString: String?, online: Bool) -> Bool {
        false
    }

    func play(
        _ urlString: String?,
        text: String,
        voice: SpeechService.Voice,
        rate: Float,
        onStart: @escaping @MainActor () -> Void
    ) async
        -> SpeechPlayback
    {
        .finished
    }

    func stop() {}
}

private extension SceneWalkState {
    func pending(_ pending: TopicChatPending?) -> SceneWalkState {
        SceneWalkState(
            walk: self.walk, partner: self.partner, intent: self.intent, messages: self.messages,
            pending: pending, needsOpening: self.needsOpening, assistsLeft: self.assistsLeft,
            offer: self.offer, recap: self.recap, charged: self.charged, express: self.express,
            openingError: self.openingError
        )
    }

    private static func line(
        _ text: String, _ translation: String, furigana: [FuriganaSegment]? = nil
    )
        -> ChatTargetText
    {
        ChatTargetText(text: text, furigana: furigana, reading: nil, translation: translation)
    }

    private static func ai(_ id: String, _ line: ChatTargetText, options: [ChatOption]) -> SceneWalkMessage {
        SceneWalkMessage(
            id: id, kind: "ai", createdAt: "2026-12-07T01:00:00.000Z",
            ai: SceneWalkTurn(
                line: line,
                options: options,
                example: self.line("アイスラテのMサイズを、店内でお願いします。", "麻煩給我冰拿鐵 M 杯，內用。"),
                closing: false
            ),
            user: nil
        )
    }

    private static func option(_ text: String, _ translation: String) -> ChatOption {
        ChatOption(label: text, answer: self.line(text, translation))
    }

    /// Positional, so the localization check does not read these Japanese
    /// fixtures as copy the screen shows.
    private static func seg(_ text: String, _ ruby: String? = nil) -> FuriganaSegment {
        FuriganaSegment(text: text, ruby: ruby)
    }

    private static func answer(_ text: String, support: [WalkSupport]) -> SceneWalkUserLine {
        SceneWalkUserLine(text: text, support: support)
    }

    private static func walk(answers: Int, spent: Int, messages: [SceneWalkMessage]) -> SceneWalkState {
        SceneWalkState(
            walk: SceneWalkSummary(
                id: "walk-preview", sceneId: "cafe", sceneTitle: "咖啡廳", routeId: "main",
                routeTitle: "內用冰拿鐵", status: "active", createdAt: "2026-12-07T01:00:00.000Z",
                updatedAt: "2026-12-07T01:00:00.000Z", answers: answers, spent: spent
            ),
            partner: .clerk,
            intent: "在店裡喝一杯冰拿鐵，M 杯，不加奶精和糖漿。",
            messages: messages,
            pending: nil,
            needsOpening: false,
            assistsLeft: 2,
            offer: TopicChatOffer(minPoints: 1, maxPoints: 5, available: 120),
            recap: SceneWalkRecap(listening: [], screen: []),
            charged: nil,
            express: nil,
            openingError: nil
        )
    }

    private static let opening = ai(
        "a1",
        line(
            "いらっしゃいませ。店内でお召し上がりですか？",
            "歡迎光臨。在店裡用嗎？",
            furigana: [
                seg("いらっしゃいませ。"),
                seg("店内", "てんない"),
                seg("でお"),
                seg("召", "め"),
                seg("し"),
                seg("上", "あ"),
                seg("がりですか？")
            ]
        ),
        options: [
            option("持ち帰りでお願いします。", "麻煩外帶。"),
            option("はい、店内で。", "對，在店裡用。"),
            option("袋は大丈夫です。", "不用袋子。")
        ]
    )

    static let previewOpening = walk(answers: 0, spent: 2, messages: [opening])

    static let previewWaiting = walk(answers: 1, spent: 5, messages: [
        opening,
        SceneWalkMessage(
            id: "u1", kind: "user", createdAt: "2026-12-07T01:01:00.000Z", ai: nil,
            user: answer("はい、店内で。", support: [.option])
        ),
        ai(
            "a2",
            line(
                "ご注文はお決まりですか？",
                "決定好要點什麼了嗎？",
                furigana: [
                    seg("ご"),
                    seg("注文", "ちゅうもん"),
                    seg("はお"),
                    seg("決", "き"),
                    seg("まりですか？")
                ]
            ),
            options: [
                option("ホットコーヒーをください。", "請給我熱咖啡。"),
                option("アイスラテのMをください。", "請給我冰拿鐵 M 杯。"),
                option("トイレはどこですか？", "廁所在哪裡？")
            ]
        )
    ])
}
#endif
