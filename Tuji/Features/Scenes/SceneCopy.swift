// What the 場面 screens say about progress, and how they play a line.

import SwiftUI

extension SceneStatus {
    /// The scene page's call to action.
    var startTitle: LocalizedStringKey {
        switch self {
        case .notStarted: "開始練習"
        case .inProgress: "繼續練習"
        case .reviewDue: "開始複習"
        case .reviewLater, .complete: "再練一次"
        }
    }
}

extension LocalDay {
    /// When a review due on this day is, as the list and 今天's card say it.
    func reviewLabel(today: LocalDay = LocalDay(Date(), calendar: .current)) -> LocalizedStringKey {
        let days = today.days(until: self, calendar: .current)
        return days <= 1 ? "明天複習" : "\(days) 天後複習"
    }
}

extension Phrasing.Speaker {
    var label: LocalizedStringKey {
        switch self {
        case .clerk: "店員"
        case .staff: "職員"
        case .register: "收銀機"
        case .screen: "螢幕"
        }
    }

    /// The practice screen's question over the choices.
    var asking: LocalizedStringKey {
        switch self {
        case .clerk: "店員在問什麼？"
        case .staff: "職員在問什麼？"
        case .register: "收銀機在問什麼？"
        case .screen: "畫面上要按哪一個？"
        }
    }

    /// Said after two misses, with what the 問句 means.
    func asked(_ meaning: String) -> LocalizedStringKey {
        switch self {
        case .clerk: "店員在問：\(meaning)"
        case .staff: "職員在問：\(meaning)"
        case .register: "收銀機在問：\(meaning)"
        case .screen: "畫面在問：\(meaning)"
        }
    }

    var symbol: String {
        switch self {
        case .clerk, .staff: "person.fill"
        case .register: "printer.fill"
        case .screen: "rectangle.portrait"
        }
    }
}

extension Phrasing {
    /// Who says it.
    func speakerLabel(_ language: UILanguage) -> Text {
        self.speakerName.map { Text(verbatim: $0.resolved(language)) } ?? Text(self.speaker.label)
    }

    /// `speaker.asking`, by the name the 場面 has for them.
    func asking(_ language: UILanguage) -> Text {
        guard let name = self.speakerName?.resolved(language) else { return Text(self.speaker.asking) }
        return Text(verbatim: tujiLocalized("\(name)在問什麼？", lang: language.rawValue))
    }
}

extension SceneQuestion {
    /// The phrasing 進店前看一眼 shows and plays: the first practice's, or for a
    /// screen with nothing said over it, the first that does speak.
    var lookPhrasing: Phrasing? {
        (self.phrasings.filter { $0.role == .first } + self.phrasings.filter { $0.role == .review })
            .first { $0.spoken != nil }
    }

    var lookLine: SpokenLine? {
        self.lookPhrasing?.spoken
    }

    /// What `line` means. Where the 場面 does not write it, a listening 問句
    /// has it in its right answer; a screen's only says which button to press.
    func meaning(of line: SpokenLine?) -> LocalizedText? {
        line?.meaning ?? (self.kind == .listening ? self.correctChoice?.text : nil)
    }

    /// Under `line` in a list: what it means, or what there is to do where
    /// nobody has written that.
    func caption(for line: SpokenLine?) -> LocalizedText {
        self.meaning(of: line) ?? self.goal
    }

    var correctChoice: SceneChoice? {
        self.choices.first(where: \.correct)
    }
}

@MainActor
enum SceneAudio {
    /// A bundled clip, or on-device synthesis while the clip does not exist yet.
    @discardableResult
    static func play(_ line: SpokenLine, in scene: PracticeScene, rate: Float = 1) -> Int {
        SpeechService.shared.play(
            bundledFile: scene.media.audioURL(line.audio),
            fallbackText: line.text,
            voice: self.voice(scene),
            rate: rate
        )
    }

    /// A reply the traveller says on a staged 問句, from its bundled clip when
    /// there is one and read by the device otherwise.
    static func say(_ reply: StageReply, in scene: PracticeScene) {
        SpeechService.shared.play(
            bundledFile: scene.media.audioURL(reply.clip),
            fallbackText: reply.text,
            voice: self.voice(scene)
        )
    }

    static func play(_ response: SceneResponse, in scene: PracticeScene) {
        guard let clip = response.clip else { return }
        SpeechService.shared.play(
            bundledFile: scene.media.audioURL(clip.audio),
            fallbackText: response.text,
            voice: self.voice(scene)
        )
    }

    /// Who reads a line on the device: someone from where the scene happens.
    private static func voice(_ scene: PracticeScene) -> SpeechService.Voice {
        switch scene.destination {
        case .japan: .japanese
        case .australia: .australian
        }
    }
}

/// The square speaker button the 場面 screens use for every line.
struct ScenePlayButton: View {
    let label: LocalizedStringKey
    var systemImage = "speaker.wave.2.fill"
    var fill: Color? = .tujiPaper2
    let action: () -> Void

    var body: some View {
        Button(action: self.action) {
            Image(systemName: self.systemImage)
                .font(.tujiIcon(17, weight: .semibold))
                .foregroundStyle(.tujiInk)
                .frame(width: 44, height: 44)
                .background(self.fill ?? .clear)
                .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(Text(self.label))
    }
}

/// One segment per question: practised, the one on screen, still to come.
struct SceneSegments: View {
    enum Segment {
        case done
        case current
        case todo
    }

    let segments: [Segment]
    var spacing: CGFloat = 3

    var body: some View {
        HStack(spacing: self.spacing) {
            ForEach(Array(self.segments.enumerated()), id: \.offset) { _, segment in
                Rectangle().fill(self.color(segment)).frame(height: 4)
            }
        }
        .accessibilityHidden(true)
    }

    private func color(_ segment: Segment) -> Color {
        switch segment {
        case .done: .tujiAccumulation
        case .current: .tujiCurrent
        case .todo: .tujiPaper3
        }
    }

    init(practised: [Bool]) {
        self.segments = practised.map { $0 ? .done : .todo }
    }

    init(segments: [Segment], spacing: CGFloat = 3) {
        self.segments = segments
        self.spacing = spacing
    }
}

/// 店員／收銀機／螢幕 over a line.
struct SceneSpeakerTag: View {
    let name: Text

    var body: some View {
        self.name
            .font(.tujiLabel)
            .foregroundStyle(.tujiInk2)
            .padding(.horizontal, 6)
            .padding(.vertical, 1)
            .background(.tujiPaper2)
    }
}

extension Font {
    /// The 場面 screens' sizes the type scale has no step for (20, 19, 15),
    /// in the app's faces.
    static func scene(_ size: CGFloat, bold: Bool = true) -> Font {
        TujiTypeface.font(latin: bold ? "PlusJakartaSans-Bold" : "PlusJakartaSans-Regular", size: size)
    }
}
