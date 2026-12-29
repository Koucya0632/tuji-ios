// What was said, on one sheet of paper: at the reveal of a 問句, and as the
// list at the end of a visit. It never climbs past the buttons in the corners;
// what does not fit scrolls inside it.

import SwiftUI

struct StagePaper<Rows: View>: View {
    /// At its foot, always in sight.
    var fold: StagePaperFold?
    @ViewBuilder let rows: Rows

    var body: some View {
        VStack(spacing: 0) {
            UpToContent {
                ScrollView {
                    self.rows
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .padding(.top, 12)
                        .padding(.horizontal, Space.s3)
                }
                .scrollBounceBehavior(.basedOnSize)
                .scrollIndicatorsFlash(onAppear: true)
            }
            // The rows are what gives way.
            .layoutPriority(-1)
            self.fold.padding(.horizontal, Space.s3)
        }
        .background(.tujiPaper)
        .overlay(Rectangle().strokeBorder(.tujiInk, lineWidth: 1.5))
    }
}

/// A scroll view as tall as what is in it, while there is room for that.
private struct UpToContent: Layout {
    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache _: inout ()) -> CGSize {
        let whole = subviews.first?.sizeThatFits(ProposedViewSize(width: proposal.width, height: nil)) ?? .zero
        return CGSize(width: whole.width, height: min(whole.height, proposal.height ?? .infinity))
    }

    func placeSubviews(in bounds: CGRect, proposal _: ProposedViewSize, subviews: Subviews, cache _: inout ()) {
        subviews.first?.place(at: bounds.origin, proposal: ProposedViewSize(bounds.size))
    }
}

/// The row that folds the rest of the paper away, or opens it.
struct StagePaperFold: View {
    let title: LocalizedStringKey
    let isOpen: Bool
    let toggle: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            StagePaperRule()
            Button(action: self.toggle) {
                HStack(spacing: Space.s2) {
                    Text(self.isOpen ? "收起來" : self.title)
                        .font(.tujiLabel)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    Image(systemName: self.isOpen ? "chevron.down" : "chevron.up")
                        .font(.tujiIcon(13, weight: .bold))
                }
                .foregroundStyle(.tujiInk)
                .frame(minHeight: 44)
                .contentShape(.rect)
            }
            .buttonStyle(.plain)
        }
    }
}

struct StagePaperRule: View {
    var body: some View {
        Rectangle().fill(.tujiRule).frame(height: 1)
    }
}

/// The reveal of a 問句: what they said and what you said, then why, and the
/// 圖鑑 words in it.
struct StageAnswerPaper: View {
    let scene: PracticeScene
    let question: SceneQuestion
    let speaker: Phrasing.Speaker
    /// The line as it was last heard. Nil for a screen with nothing said over it.
    let line: SpokenLine?
    /// What the traveller said. Nil for something done.
    let said: StageReply?
    /// Open from the start after a miss or a hint.
    let opensAtOnce: Bool
    let openWord: (CardWord) -> Void
    @Binding var glossed: GlossToken?

    @Environment(SettingsStore.self) private var settings
    @Environment(WordsStore.self) private var words
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var toggled = false
    @State private var recorder = ShadowingRecorder()

    private var language: UILanguage {
        self.settings.current.uiLanguage
    }

    /// With neither line to keep in sight there is nothing to fold down to.
    private var hasLines: Bool {
        self.line != nil || self.said != nil
    }

    var body: some View {
        let related = self.question.relatedWords(
            of: self.scene,
            in: self.words,
            learner: self.settings.current.learningDirection.destination
        )
        let isOpen = !self.hasLines || self.opensAtOnce != self.toggled
        StagePaper(fold: self.hasLines ? StagePaperFold(
            title: related.isEmpty ? "說明" : "說明和相關詞條",
            isOpen: isOpen,
            toggle: {
                withAnimation(Motion.ease(Motion.d2, reduceMotion: self.reduceMotion)) { self.toggled.toggle() }
            }
        ) : nil) {
            Grid(alignment: .topLeading, horizontalSpacing: Space.s2, verticalSpacing: 0) {
                if let line { self.theirs(line) }
                if let said { self.mine(said) }
                if isOpen {
                    self.explanation
                    ForEach(Array(related.enumerated()), id: \.element.id) { index, item in
                        self.word(item, isNamed: index == 0)
                    }
                }
            }
        }
        // Any clip, their line included; `stop()` keeps the id, so the mic
        // silencing a clip does not come back here.
        .onChange(of: SpeechService.shared.playback?.requestID) { _, started in
            if started != nil { self.recorder.yieldToPlayback() }
        }
        .onDisappear { self.recorder.cancel() }
    }

    // MARK: - Rows

    private func row(
        _ name: LocalizedStringKey,
        isFirst: Bool = false,
        isNamed: Bool = true,
        @ViewBuilder _ content: () -> some View
    )
        -> some View
    {
        Group {
            if !isFirst { StagePaperRule().gridCellUnsizedAxes(.horizontal) }
            GridRow {
                Text(name)
                    .font(.tujiLabel)
                    .foregroundStyle(.tujiInk)
                    .frame(minWidth: 32, minHeight: 22, alignment: .leading)
                    .opacity(isNamed ? 1 : 0)
                    .accessibilityHidden(!isNamed)
                content()
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(.top, isFirst ? 0 : Space.s2)
            .padding(.bottom, Space.s2)
        }
    }

    private func theirs(_ line: SpokenLine) -> some View {
        self.row(self.speaker.label, isFirst: true) {
            HStack(alignment: .top, spacing: Space.s2) {
                self.pair(line.text, meaning: self.question.kind == .listening ? self.question.meaning : nil)
                ScenePlayButton(label: "重聽") { SceneAudio.play(line, in: self.scene) }
            }
        }
    }

    private func mine(_ reply: StageReply) -> some View {
        self.row("你", isFirst: self.line == nil) {
            VStack(alignment: .leading, spacing: 0) {
                HStack(alignment: .top, spacing: Space.s1) {
                    self.pair(reply.text, meaning: reply.meaning).padding(.trailing, Space.s1)
                    ScenePlayButton(label: "重播") { SceneAudio.say(reply, in: self.scene) }
                    ShadowingButton(
                        recorder: self.recorder,
                        line: 0,
                        target: reply.text,
                        language: self.scene.destination.language,
                        size: 44,
                        fill: .tujiPaper2
                    )
                }
                ShadowingFeedback(
                    recorder: self.recorder,
                    line: 0,
                    language: self.scene.destination.language,
                    score: { "手機聽懂 \($0)%" }
                )
            }
        }
    }

    private func pair(_ text: String, meaning: LocalizedText?) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            GlossedLine(text: text, tokens: self.scene.gloss(text), picked: self.$glossed)
                .font(.tujiBody(.strong))
                .foregroundStyle(.tujiInk)
                .frame(minHeight: 22)
            if let meaning {
                Text(verbatim: meaning.resolved(self.language))
                    .font(.scene(13, bold: false))
                    .foregroundStyle(.tujiInk2)
            }
        }
        .fixedSize(horizontal: false, vertical: true)
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    private var explanation: some View {
        self.row("說明", isFirst: !self.hasLines) {
            Text(verbatim: self.question.explanation.resolved(self.language))
                .font(.tujiBodySm)
                .lineSpacing(4)
                .foregroundStyle(.tujiInk)
                .fixedSize(horizontal: false, vertical: true)
        }
    }

    private func word(_ item: SceneWord, isNamed: Bool) -> some View {
        self.row("詞條", isNamed: isNamed) {
            Button { self.openWord(item.word) } label: { SceneWordRow(item: item, opens: true) }
                .buttonStyle(.plain)
        }
    }
}
