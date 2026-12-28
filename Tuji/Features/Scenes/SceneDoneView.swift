// 完成頁: how the visit went, on paper laid on the same counter, with Moira
// saying goodbye behind it. The ones missed come first; the rest are folded
// away. Under them, where to go next: 走一遍, and for a non-member the 永久會員
// offer with only what it already gives (場面練習方案 §3: no scene that is not
// out yet).

import SwiftUI

/// The paper on the counter.
struct SceneDonePaper: View {
    let scene: PracticeScene
    let summary: ScenePracticeSession.Summary

    @Environment(SettingsStore.self) private var settings
    @Environment(\.presentPaywall) private var presentPaywall
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.dynamicTypeSize) private var typeSize
    @State private var showsAll = false

    private typealias Result = ScenePracticeSession.QuestionResult

    var body: some View {
        let results = self.summary.results
        let again = results.filter(\.needsAnotherLook)
        // Nothing to fold with only one, or when all of them need another look.
        let folds = results.count > 1 && again.count < results.count
        StagePaper {
            VStack(alignment: .leading, spacing: 0) {
                self.heading
                ForEach(folds && !self.showsAll ? again : results) { result in
                    StagePaperRule()
                    self.row(result)
                }
                if folds {
                    StagePaperFold(title: "看全部 \(results.count) 句", isOpen: self.showsAll, toggle: self.toggleAll)
                }
                SceneWalkSlot(scene: self.scene, page: .done)
                    // The band runs to the paper's edges.
                    .padding(.horizontal, 1.5 - Space.s3)
                if LiveEffectiveEntitlement.shared.tier == .free { self.memberOffer }
            }
        }
    }

    private var language: UILanguage {
        self.settings.current.uiLanguage
    }

    private func toggleAll() {
        withAnimation(Motion.ease(Motion.d2, reduceMotion: self.reduceMotion)) { self.showsAll.toggle() }
    }

    // MARK: - How it went

    private var heading: some View {
        VStack(alignment: .leading, spacing: 2) {
            self.score
                .font(.tujiH3)
                .foregroundStyle(.tujiInk)
                .accessibilityAddTraits(.isHeader)
            if let standing = self.standing {
                standing
                    .font(.tujiBodySm)
                    .foregroundStyle(.tujiInk2)
            }
        }
        .fixedSize(horizontal: false, vertical: true)
        .padding(.bottom, 10)
    }

    private var score: Text {
        guard let score = self.summary.score else {
            return Text("\(self.scene.title.resolved(self.language))練完了")
        }
        let isAll = score.understood == score.total
        if self.isOne {
            return Text(!isAll ? "這一句再練一次" : self.summary.isRetry ? "這一句現在對了" : "這一句第一次就對了")
        }
        return switch (self.summary.isRetry, isAll) {
        case (false, true): Text("\(score.total) 句第一次就全對")
        case (false, false): Text("\(score.total) 句裡有 \(score.understood) 句第一次就對")
        case (true, true): Text("\(score.total) 句現在全對了")
        case (true, false): Text("\(score.total) 句裡有 \(score.understood) 句現在對了")
        }
    }

    /// When they come back, and how it went last time.
    private var standing: Text? {
        // One line has no tally to set beside the last one.
        let last = self.isOne ? nil : self.summary.before.map { Text("上次對了 \($0) 句") }
        guard let next = self.next else { return last }
        return last.map { next + Text(verbatim: " · ") + $0 } ?? next
    }

    private var isOne: Bool {
        self.summary.results.count == 1
    }

    private var next: Text? {
        if self.summary.dueTomorrow > 0 {
            return self.isOne ? Text("明天複習") : Text("\(self.summary.dueTomorrow) 句明天再複習")
        }
        return switch self.summary.status {
        case let .reviewLater(due): Text(due.reviewLabel())
        case .complete: Text("複習完了")
        case .notStarted, .inProgress, .reviewDue: nil
        }
    }

    // MARK: - One 問句

    /// What was said, what it asks, how it went, and the line to hear again.
    private func row(_ result: Result) -> some View {
        // In very large type it would leave the line no room beside it.
        let isUnder = self.typeSize.isAccessibilitySize
        return HStack(spacing: Space.s2) {
            HStack(spacing: Space.s2) {
                VStack(alignment: .leading, spacing: 0) {
                    // A screen with nothing said over it goes by what is on it.
                    Text(verbatim: result.line?.text ?? result.question.firstPhrasing?.screen?.heading ?? "")
                        .font(.tujiBodySm(.strong))
                        .foregroundStyle(.tujiInk)
                    if let meaning = result.question.meaning {
                        Text(verbatim: meaning.resolved(self.language))
                            .font(.scene(13, bold: false))
                            .foregroundStyle(.tujiInk2)
                    }
                    if isUnder { self.mark(result) }
                }
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
                if !isUnder { self.mark(result) }
            }
            .accessibilityElement(children: .combine)
            if let line = result.line {
                ScenePlayButton(label: "播放") { SceneAudio.play(line, in: self.scene) }
            } else {
                Color.clear.frame(width: 44, height: 44)
            }
        }
        .padding(.vertical, Space.s1)
    }

    private func mark(_ result: Result) -> some View {
        Text(self.standing(result))
            .font(.tujiLabel)
            .foregroundStyle(
                result.wrongTries > 0 ? .tujiAlertDeep : result.usedHint ? .tujiInk2 : .tujiAccumulationDeep
            )
            .fixedSize()
    }

    private func standing(_ result: Result) -> LocalizedStringKey {
        let listening = result.question.kind == .listening
        if result.wrongTries > 0 { return listening ? "沒聽懂" : "答錯 \(result.wrongTries) 次" }
        if result.usedHint { return "用了提示" }
        return listening ? "聽懂了" : "做對了"
    }

    // MARK: - 永久會員

    private var memberOffer: some View {
        VStack(spacing: 0) {
            StagePaperRule()
            Button { self.presentPaywall() } label: {
                HStack(spacing: Space.s2) {
                    VStack(alignment: .leading, spacing: 2) {
                        Text("看永久會員方案")
                            .font(.tujiBodySm(.strong))
                            .foregroundStyle(.tujiInk)
                        Text("全部官方主題都能學，例如旅遊組合裡的餐廳、溫泉旅館、交通工具。另外有自製圖鑑和點數。")
                            .font(.scene(13, bold: false))
                            .foregroundStyle(.tujiInk2)
                    }
                    .multilineTextAlignment(.leading)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    Image(systemName: "chevron.right")
                        .font(.tujiIcon(13, weight: .bold))
                        .foregroundStyle(.tujiInk)
                }
                .padding(.vertical, 10)
                .contentShape(.rect)
            }
            .buttonStyle(.plain)
        }
    }
}

/// The box under it: the goodbye, and what to do now.
struct SceneDoneWords: View {
    let scene: PracticeScene
    let summary: ScenePracticeSession.Summary
    /// Go over the missed 問句 now.
    let onRetry: () -> Void
    let onDone: () -> Void

    var body: some View {
        let missed = self.summary.results.count(where: \.canRetry)
        let meaning = tujiLocalized("謝謝您。")
        StageRows {
            StageSaid(text: self.goodbye, meaning: meaning == self.goodbye ? nil : meaning)
        } doing: {
            EmptyView()
        } why: {
            Spacer(minLength: 0)
            if missed > 0 {
                HStack(spacing: Space.s2) {
                    StageAside(title: Text("完成"), action: self.onDone)
                    StageGo(title: Text("只練沒聽懂的 \(missed) 句"), action: self.onRetry)
                }
            } else {
                StageGo(title: Text("完成"), action: self.onDone)
            }
        }
    }

    private var goodbye: String {
        switch self.scene.destination {
        case .japan: "ありがとうございました。"
        case .australia: "Thank you."
        }
    }
}

extension PracticeScene {
    /// Who serves the traveller here: the first person to speak.
    var host: Phrasing.Speaker {
        self.questions.lazy.flatMap(\.phrasings).map(\.speaker).first { $0 == .clerk || $0 == .staff } ?? .clerk
    }
}
