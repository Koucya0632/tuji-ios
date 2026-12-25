// 練完: how many 問句 were understood the first time, each one to hear again,
// a way to go over only the missed ones, when the review is, and for a non-member the 永久會員 offer with only what it
// already gives
// (場面練習方案 §3: no scene that is not out yet).

import SwiftUI

struct SceneDoneView: View {
    let scene: PracticeScene
    let summary: ScenePracticeSession.Summary
    /// Go over the missed 問句 now.
    let onRetry: () -> Void

    @Environment(SettingsStore.self) private var settings
    @Environment(TabNavigator.self) private var navigator
    @Environment(\.presentPaywall) private var presentPaywall
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: 0) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("場面練習")
                            .font(.tujiLabel)
                            .tracking(1)
                            .foregroundStyle(.tujiInk2)
                        Text("\(self.scene.title.resolved(self.language))練完了")
                            .font(.tujiH2)
                            .foregroundStyle(.tujiInk)
                    }
                    .padding(.top, Space.s4)
                    if let score = self.summary.score {
                        self.scoreLine(score).padding(.top, Space.s3)
                    } else {
                        let flags = self.scene.practised(in: SceneProgressStore.shared.book)
                        HStack(spacing: Space.s3) {
                            SceneSegments(practised: flags)
                            Text(verbatim: "\(flags.count(where: \.self)) / \(flags.count)")
                                .font(.tujiBodySm(.strong))
                                .foregroundStyle(.tujiAccumulation)
                        }
                        .padding(.top, Space.s3)
                    }
                    self.results.padding(.top, Space.s3)
                    if LiveEffectiveEntitlement.shared.tier == .free {
                        self.memberOffer.padding(.top, 12)
                    }
                    SceneWalkSlot(scene: self.scene, page: .done).padding(.top, Space.s3)
                }
                .padding(.horizontal, Space.s4)
                .padding(.bottom, Space.s4)
            }
            VStack(spacing: Space.s1) {
                let missed = self.summary.results.count(where: \.canRetry)
                if missed > 0 {
                    self.mainButton("只練沒聽懂的 \(missed) 句", action: self.onRetry)
                    HStack(spacing: 0) {
                        self.textButton("進店前看一眼") { self.dismiss() }
                        self.textButton("完成") { self.navigator.popToRoot() }
                    }
                } else {
                    self.textButton("進店前看一眼") { self.dismiss() }
                    self.mainButton("完成") { self.navigator.popToRoot() }
                }
            }
            .padding(.horizontal, Space.s4)
            .padding(.bottom, Space.s3)
        }
        .background(.tujiPaper)
    }

    private var language: UILanguage {
        self.settings.current.uiLanguage
    }

    private func mainButton(_ title: LocalizedStringKey, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.tujiH3)
                .foregroundStyle(.tujiInk)
                .frame(maxWidth: .infinity)
                .padding(.vertical, Space.s3)
                .background(.tujiCurrent)
                .contentShape(.rect)
        }
        .buttonStyle(.plain)
    }

    private func textButton(_ title: LocalizedStringKey, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.tujiLabel)
                .underline()
                .foregroundStyle(.tujiInk2)
                .frame(maxWidth: .infinity, minHeight: 44)
                .contentShape(.rect)
        }
        .buttonStyle(.plain)
    }

    private func scoreLine(_ score: SceneScore) -> some View {
        VStack(alignment: .leading, spacing: Space.s2) {
            HStack(alignment: .firstTextBaseline, spacing: Space.s2) {
                Text(verbatim: "\(score.understood)")
                    .font(.scene(56))
                    .foregroundStyle(.tujiAccumulation)
                Text(self.summary.isRetry ? "句，現在聽懂了" : "句，第一次就聽懂")
                    .font(.tujiH3)
                    .foregroundStyle(.tujiInk)
            }
            .accessibilityElement(children: .combine)
            SceneSegments(practised: (0..<score.total).map { $0 < score.understood }, height: 8)
            Group {
                if let before = self.summary.before {
                    Text("共 \(score.total) 句，上次聽懂 \(before) 句")
                } else {
                    Text("共 \(score.total) 句")
                }
            }
            .font(.tujiBodySm)
            .foregroundStyle(.tujiInk2)
        }
    }

    /// One 問句 to hear again: what was said, what it asks, how it went.
    private func row(_ result: ScenePracticeSession.QuestionResult) -> some View {
        Button {
            if let line = result.line { SceneAudio.play(line, in: self.scene) }
        } label: {
            HStack(spacing: 12) {
                Image(systemName: result.line == nil ? "rectangle.portrait" : "speaker.wave.2.fill")
                    .font(.tujiIcon(17, weight: .semibold))
                    .foregroundStyle(.tujiInk)
                    .frame(width: 44, height: 44)
                    .background(result.needsAnotherLook ? .tujiCurrent : .tujiAccumulationSoft)
                    .accessibilityHidden(true)
                VStack(alignment: .leading, spacing: 2) {
                    if let line = result.line {
                        Text(verbatim: line.text).font(.tujiBody(.strong)).foregroundStyle(.tujiInk)
                    }
                    if let meaning = result.question.meaning {
                        Text(verbatim: meaning.resolved(self.language)).font(.tujiBodySm).foregroundStyle(.tujiInk2)
                    }
                }
                .multilineTextAlignment(.leading)
                Spacer(minLength: Space.s2)
                Text(self.standing(result))
                    .font(.tujiLabel)
                    .foregroundStyle(
                        result.wrongTries > 0 ? .tujiAlert : result.usedHint ? .tujiInk2 : .tujiAccumulation
                    )
                    .fixedSize()
            }
            .padding(.vertical, Space.s2)
            .frame(minHeight: 60)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .disabled(result.line == nil)
    }

    private func standing(_ result: ScenePracticeSession.QuestionResult) -> LocalizedStringKey {
        let listening = result.question.kind == .listening
        if result.wrongTries > 0 { return listening ? "沒聽懂" : "答錯 \(result.wrongTries) 次" }
        if result.usedHint { return "用了提示" }
        return listening ? "聽懂了" : "做對了"
    }

    private var results: some View {
        VStack(spacing: 0) {
            Rectangle().fill(.tujiRule).frame(height: 1)
            ForEach(self.summary.results) { result in
                self.row(result)
                Rectangle().fill(.tujiRule).frame(height: 1)
            }
            let back = self.summary.results.count(where: \.comesBack)
            if back > 0 {
                Text("\(back) 句明天再複習")
                    .font(.tujiLabel)
                    .foregroundStyle(.tujiInk2)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.top, Space.s2)
            }
        }
    }

    private var memberOffer: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("永久會員")
                .font(.tujiLabel)
                .tracking(1)
                .foregroundStyle(.tujiInk2)
            Text("全部官方主題都能學，例如旅遊組合裡的餐廳、溫泉旅館、交通工具。另外有自製圖鑑和點數。")
                .font(.tujiBodySm)
                .foregroundStyle(.tujiInk)
                .fixedSize(horizontal: false, vertical: true)
            Button { self.presentPaywall() } label: {
                Text("看永久會員方案")
                    .font(.tujiBody(.strong))
                    .foregroundStyle(.tujiPaper)
                    .frame(maxWidth: .infinity, minHeight: 48)
                    .background(.tujiInk)
                    .contentShape(.rect)
            }
            .buttonStyle(.plain)
        }
        .padding(Space.s3)
        .overlay(Rectangle().strokeBorder(.tujiRule, lineWidth: 1))
    }
}
