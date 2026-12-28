// 進店前看一眼: what they will ask, one line each. Tapping a line plays it and
// opens what you say back and the words in it, one line at a time.

import SwiftUI

struct SceneLookList: View {
    let scene: PracticeScene
    @Binding var glossed: GlossToken?

    @Environment(SettingsStore.self) private var settings
    @Environment(WordsStore.self) private var words
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var opened: SceneQuestionID?

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text("進店前看一眼")
                .font(.tujiH3)
                .foregroundStyle(.tujiInk)
                .accessibilityAddTraits(.isHeader)
                .padding(.top, Space.s4)
                .padding(.bottom, 14)
            ForEach(self.scene.questions) { question in
                self.rule
                self.row(question)
                if self.opened == question.id {
                    self.inside(question)
                        .transition(.opacity)
                }
            }
            if self.scene.media.isReady {
                self.rule
                SceneOfflineNote(words: "不用網路也能看、能播。")
                    .padding(.top, Space.s3)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, Space.s4)
        .padding(.bottom, Space.s4)
    }

    private var language: UILanguage {
        self.settings.current.uiLanguage
    }

    private var rule: some View {
        Rectangle().fill(.tujiRule).frame(height: 1)
    }

    // MARK: - A line

    private func row(_ question: SceneQuestion) -> some View {
        let isOpen = self.opened == question.id
        let tokens = isOpen ? question.lookLine.flatMap { self.scene.gloss($0.text) } : nil
        return HStack(spacing: 12) {
            VStack(alignment: .leading, spacing: 2) {
                // A screen with nothing said over it goes by what is on it.
                GlossedLine(
                    text: question.lookLine?.text ?? question.firstPhrasing?.screen?.heading ?? "",
                    tokens: tokens,
                    picked: self.$glossed
                )
                .font(.tujiH3)
                .foregroundStyle(.tujiInk)
                if let meaning = question.meaning {
                    Text(verbatim: meaning.resolved(self.language))
                        .font(.tujiBodySm)
                        .foregroundStyle(.tujiInk2)
                }
            }
            .fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity, alignment: .leading)
            Image(systemName: question.lookLine == nil ? "rectangle.portrait" : "speaker.wave.2.fill")
                .font(.tujiIcon(15, weight: .semibold))
                .foregroundStyle(isOpen ? .tujiInk : .tujiInk3)
                .opacity(question.lookLine == nil || self.scene.media.isReady ? 1 : 0)
                .frame(width: 22)
        }
        .padding(.vertical, 10)
        .frame(minHeight: 68)
        .contentShape(.rect)
        // Not a Button: that would take the taps on the words in the line.
        .onTapGesture { self.tapped(question) }
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(.isButton)
        .accessibilityValue(isOpen ? Text("已展開") : Text(verbatim: ""))
        .accessibilityAction { self.tapped(question) }
        .accessibilityActions {
            ForEach(Array((tokens ?? []).filter { $0.m != nil }.enumerated()), id: \.offset) { _, token in
                Button { self.glossed = token } label: { Text(verbatim: token.t) }
            }
        }
    }

    private func tapped(_ question: SceneQuestion) {
        let opens = self.opened != question.id
        withAnimation(Motion.ease(Motion.d2, reduceMotion: self.reduceMotion)) {
            self.opened = opens ? question.id : nil
        }
        if opens, self.scene.media.isReady, let line = question.lookLine {
            SceneAudio.play(line, in: self.scene)
        } else {
            SpeechService.shared.stop()
        }
    }

    // MARK: - What it opens

    private func inside(_ question: SceneQuestion) -> some View {
        let related = question.relatedWords(
            of: self.scene,
            in: self.words,
            learner: self.settings.current.learningDirection.destination
        )
        return VStack(alignment: .leading, spacing: 10) {
            self.part("回應") {
                VStack(alignment: .leading, spacing: 0) {
                    ForEach(Array(self.scene.ways(of: question.response).enumerated()), id: \.offset) { _, way in
                        GlossedLine(text: way.text, tokens: way.tokens, picked: self.$glossed)
                            .font(.tujiBody(.strong))
                            .foregroundStyle(.tujiInk)
                            .fixedSize(horizontal: false, vertical: true)
                    }
                    if question.kind == .screen {
                        if question.lookLine == nil, let screen = question.firstPhrasing?.screen {
                            ScreenMockThumbnail(screen: screen, correctId: question.correctChoice?.id)
                                .padding(.vertical, 6)
                        }
                        Text("畫面依店家不同")
                            .font(.scene(13, bold: false))
                            .foregroundStyle(.tujiInk2)
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                if question.response.clip != nil, self.scene.media.isReady {
                    ScenePlayButton(label: "播放回應", fill: nil) { SceneAudio.play(question.response, in: self.scene) }
                        .padding(.vertical, -10)
                        .padding(.trailing, -11)
                }
            }
            ForEach(Array(related.enumerated()), id: \.element.id) { index, word in
                NavigationLink(value: NavRoute.sceneWord(id: word.word.id, from: self.scene.id)) {
                    self.part("詞條", isNamed: index == 0) { SceneWordRow(item: word) }
                }
                .buttonStyle(.plain)
            }
        }
        .padding(.bottom, 14)
    }

    /// What it is, in a column of its own, then the thing itself.
    private func part(
        _ name: LocalizedStringKey,
        isNamed: Bool = true,
        @ViewBuilder _ content: () -> some View
    )
        -> some View
    {
        HStack(alignment: .firstTextBaseline, spacing: 12) {
            Text(name)
                .font(.scene(13, bold: false))
                .foregroundStyle(.tujiInk2)
                .frame(width: 40, alignment: .leading)
                .opacity(isNamed ? 1 : 0)
                .accessibilityHidden(!isNamed)
            content()
        }
    }
}

/// ✈ and what holds without a network, under the list and under a page.
struct SceneOfflineNote: View {
    let words: LocalizedStringKey

    var body: some View {
        Label(self.words, systemImage: "airplane")
            .font(.scene(13, bold: false))
            .foregroundStyle(.tujiInk2)
            .frame(maxWidth: .infinity, alignment: .leading)
    }
}
