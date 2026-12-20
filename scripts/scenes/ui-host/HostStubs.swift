import SwiftUI
import Observation

struct SessionUser { let id: UUID }
@MainActor @Observable
final class SettingsStore { static let shared = SettingsStore()
    var current = Current()
    struct Current { var uiLanguage: UILanguage = .zhHant
        var learningDirection = Direction()
        struct Direction { var destination: Destination = .australia }
    }
}

@MainActor @Observable
final class WordsStore {}
@MainActor @Observable
final class StudyFocus { func enter() {}
    func exit() {}
}

@MainActor
final class SceneLibrary { static let shared = SceneLibrary()
    var catalog = SceneCatalog.bundled
}

struct CardWord: Identifiable, Hashable { let id: String
    var chinese: String = ""
    var audioUrls: [URL] = []
}

struct SceneWord: Identifiable { var id: String = "" }
@MainActor
final class SpeechService { static let shared = SpeechService()
    func stop(requestID: Int) {
        fatalError("audio prohibited")
    }
}

@MainActor
enum SceneAudio {
    static func play(_ line: SpokenLine, in scene: PracticeScene, rate: Float) -> Int {
        fatalError("audio prohibited")
    }

    static func say(_ reply: StageReply, in scene: PracticeScene) -> Int {
        fatalError("audio prohibited")
    }

    static func play(_ response: SceneResponse, in scene: PracticeScene) -> Int? {
        fatalError("audio prohibited")
    }
}

extension View { func glossSheet(_ token: Binding<GlossToken?>) -> some View {
    self
}

func tujiSheet(
    isPresented: Binding<Bool>,
    title: String,
    height: CGFloat,
    @ViewBuilder content: () -> some View
)
    -> some View
{
    self
}
}

extension Phrasing.Speaker { var label: LocalizedStringKey {
    "speaker"
}

var asking: LocalizedStringKey {
    "question"
}

var symbol: String {
    "person"
}
}

extension SceneQuestion { var correctChoice: SceneChoice? {
    choices.first(where: \.correct)
}

func relatedWords(of scene: PracticeScene, in store: WordsStore, learner: Destination) -> [SceneWord] {
    []
}
}

struct GlossedLine: View { let text: String
    let tokens: [GlossToken]?
    @Binding var picked: GlossToken?
    var body: some View {
        Text(text)
    }
}

struct ScenePlayButton: View { let label: LocalizedStringKey
    var systemImage: String = "play"
    var fill: Color?
    let action: () -> Void
    var body: some View {
        Button(label, action: action)
    }
}

struct SceneSegments: View { enum Segment { case done, current, todo }
    let segments: [Segment]
    let spacing: CGFloat
    var body: some View {
        EmptyView()
    }
}

struct SceneWordList: View { enum Opening { case present((CardWord) -> Void) }
    let words: [SceneWord]
    let opening: Opening
    var body: some View {
        EmptyView()
    }
}

struct WordDetailSheet: View { let word: CardWord
    let wordId: String
    let gloss: String
    let audioUrls: [URL]
    var body: some View {
        EmptyView()
    }
}

struct SceneDoneView: View { let scene: PracticeScene
    let summary: ScenePracticeSession.Summary
    var body: some View {
        EmptyView()
    }
}

struct ScreenMockView: View { let screen: ScreenMock
    let tried: Set<String>
    let correctId: String?
    let onTap: (String) -> Bool
    var body: some View {
        EmptyView()
    }
}

struct StagedQuestionView: View { let session: ScenePracticeSession
    let presentation: UUID
    let step: PracticeStep
    let question: SceneQuestion
    let stage: StageStep
    let phase: ScenePracticeSession.QuestionPhase
    let route: StageRoute
    let entered: Bool
    let onEnter: () -> Void
    let playLine: (SpokenLine, Float) -> Void
    let sayReply: (StageReply) -> Void
    let openWord: (CardWord) -> Void
    var body: some View {
        EmptyView()
    }
}

extension Font { static func scene(_ size: CGFloat, bold: Bool = true) -> Font {
    .system(size: size)
} }
