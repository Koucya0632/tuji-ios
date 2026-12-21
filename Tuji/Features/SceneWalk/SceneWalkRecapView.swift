// 場面走一遍 — the recap when a walk ends: which 問句 came up and whether each
// was understood the first time, then 再走一遍 or 回場面.
//
// The server's recap says what happened. The 場面 gives each 問句 its words.
// A 問句 the app does not know (the server is newer) is left out.

import SwiftUI

extension SceneQuestion {
    /// Walk recap does not prove a correct resolution; keep protected goals hidden.
    var walkRecapGoal: LocalizedText {
        self.wordReveal == nil ? self.goal : LocalizedText(
            zhHant: "受保護的題目", zhHans: "受保护的题目", en: "Protected question"
        )
    }
}

enum SceneWalkRecapRow: Equatable {
    case understood(SceneQuestion)
    case missed(SceneQuestion)
    case notAsked(SceneQuestion)
}

enum SceneWalkRecapLines {
    /// The recap in the server's order. 「要看畫面的」 questions only say whether they came up.
    static func rows(_ recap: SceneWalkRecap, scene: PracticeScene)
        -> (listening: [SceneWalkRecapRow], screen: [(SceneQuestion, asked: Bool)])
    {
        let known = Dictionary(scene.questions.map { ($0.id.rawValue, $0) }, uniquingKeysWith: { first, _ in first })
        let listening = recap.listening.compactMap { entry -> SceneWalkRecapRow? in
            guard let question = known[entry.questionId], question.kind == .listening else { return nil }
            if !entry.asked { return .notAsked(question) }
            return entry.understood ? .understood(question) : .missed(question)
        }
        let screen = recap.screen.compactMap { entry -> (SceneQuestion, asked: Bool)? in
            guard let question = known[entry.questionId], question.kind == .screen else { return nil }
            return (question, entry.asked)
        }
        return (listening, screen)
    }
}

/// The end of a walk. Settles a walk that only ended on Moira's goodbye, then
/// shows what `model.state?.recap` holds.
struct SceneWalkRecapView: View {
    let model: SceneWalkModel
    let scene: PracticeScene?
    let back: () -> Void

    @Environment(SettingsStore.self) private var settings
    @State private var triedAgain = false

    var body: some View {
        let lines = self.scene.flatMap { scene in
            self.model.state.map { SceneWalkRecapLines.rows($0.recap, scene: scene) }
        }
        SceneWalkRecapContent(
            listening: lines?.listening ?? [],
            screen: lines?.screen ?? [],
            language: self.settings.current.uiLanguage,
            busy: self.model.work == .starting,
            failure: self.triedAgain ? self.model.actionFailure : nil,
            // Without points for an answer, only 回場面: nothing to buy here.
            again: self.model.canWalkAgain ? {
                self.triedAgain = true
                Task { await self.model.walkAgain() }
            } : nil,
            back: self.back
        )
        .task(id: self.model.state?.walk.id) {
            // Ended on a goodbye while the walk still says active: close it, free.
            if self.model.state?.walk.isActive == true { await self.model.end() }
        }
    }
}

struct SceneWalkRecapContent: View {
    let listening: [SceneWalkRecapRow]
    let screen: [(SceneQuestion, asked: Bool)]
    let language: UILanguage
    let busy: Bool
    let failure: SceneWalkModel.Failure?
    /// 再走一遍, when it is offered.
    let again: (() -> Void)?
    let back: () -> Void

    var body: some View {
        VStack(spacing: 0) {
            ScrollView {
                VStack(alignment: .leading, spacing: Space.s4) {
                    Text("這一趟走完了。")
                        .font(.tujiBody(.strong))
                        .foregroundStyle(.tujiInk)
                    if !self.listening.isEmpty {
                        VStack(spacing: 0) {
                            ForEach(Array(self.listening.enumerated()), id: \.offset) { _, row in
                                self.listeningRow(row)
                            }
                        }
                    }
                    if !self.screen.isEmpty {
                        VStack(alignment: .leading, spacing: 0) {
                            Text("要看畫面的")
                                .font(.tujiLabel)
                                .foregroundStyle(.tujiInk3)
                                .padding(.bottom, Space.s1)
                            ForEach(Array(self.screen.enumerated()), id: \.offset) { _, item in
                                self.row(
                                    goal: item.0.walkRecapGoal, label: item.asked ? nil : Text("這次沒問到"), asked: item.asked
                                )
                            }
                        }
                    }
                }
                .padding(Space.s4)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            self.buttons
        }
    }

    @ViewBuilder
    private func listeningRow(_ row: SceneWalkRecapRow) -> some View {
        switch row {
        case let .understood(question):
            self.row(goal: question.walkRecapGoal, label: Text("一次聽懂"), asked: true)
        case let .missed(question):
            self.row(goal: question.walkRecapGoal, label: Text("要再聽"), asked: true, emphasis: true)
        case let .notAsked(question):
            self.row(goal: question.walkRecapGoal, label: Text("這次沒問到"), asked: false)
        }
    }

    private func row(
        goal: LocalizedText, label: Text? = nil, asked: Bool, emphasis: Bool = false
    )
        -> some View
    {
        HStack(alignment: .firstTextBaseline, spacing: Space.s3) {
            Text(verbatim: goal.resolved(self.language))
                .font(.tujiBody)
                .foregroundStyle(asked ? .tujiInk : .tujiInk3)
                .frame(maxWidth: .infinity, alignment: .leading)
                .fixedSize(horizontal: false, vertical: true)
            if let label {
                label
                    .font(.tujiLabel)
                    .foregroundStyle(emphasis ? .tujiInk : .tujiInk3)
                    .fontWeight(emphasis ? .bold : .regular)
            }
        }
        .padding(.vertical, Space.s3)
        .overlay(alignment: .bottom) { Rectangle().fill(.tujiRule).frame(height: Border.bw1) }
        .accessibilityElement(children: .combine)
    }

    private var buttons: some View {
        VStack(spacing: Space.s2) {
            if let failure {
                Text(verbatim: SceneWalkView.sentence(for: failure))
                    .font(.tujiBodySm)
                    .foregroundStyle(.tujiInk2)
                    .multilineTextAlignment(.center)
            }
            HStack(spacing: Space.s3) {
                BBtn(title: "回場面", bg: .tujiPaper2, fullWidth: true, action: self.back)
                    .disabled(self.busy)
                if let again {
                    BBtn(title: "再走一遍", fullWidth: true, action: again)
                        .disabled(self.busy)
                }
            }
        }
        .padding(Space.s4)
        .background(Color.tujiPaper)
        .overlay(alignment: .top) { Rectangle().fill(.tujiRule).frame(height: Border.bw1) }
    }
}

#if DEBUG
private func previewQuestion(_ id: String, _ zh: String, _ kind: String = "listening") -> SceneQuestion {
    let json = """
    {"id":"\(id)","kind":"\(kind)","goal":{"zh-Hant":"\(zh)","zh-Hans":"\(zh)","en":"\(zh)"},
     "phrasings":[],"choices":[],"response":{"text":"はい","audio":null,"voice":null},
     "explanation":{"zh-Hant":"e","zh-Hans":"e","en":"e"},"wordIds":[]}
    """
    // swiftlint:disable:next force_try
    return try! JSONDecoder().decode(SceneQuestion.self, from: Data(json.utf8))
}

private struct SceneWalkRecapPreview: View {
    var failure: SceneWalkModel.Failure?
    var walksAgain = true

    var body: some View {
        SceneWalkRecapContent(
            listening: [
                .understood(previewQuestion("a", "聽懂店員問位子找好了沒")),
                .missed(previewQuestion("b", "聽懂店員問在店裡喝還是外帶")),
                .understood(previewQuestion("c", "聽懂店員問要熱的還是冰的")),
                .notAsked(previewQuestion("d", "聽懂店員問要不要奶精、糖漿"))
            ],
            screen: [
                (previewQuestion("s1", "在點餐機選內用", "screen"), asked: true),
                (previewQuestion("s2", "在螢幕上選付款方式", "screen"), asked: false)
            ],
            language: .zhHant, busy: false, failure: self.failure, again: self.walksAgain ? {} : nil, back: {}
        )
        .background(Color.tujiPaper)
    }
}

#Preview("回顧") { SceneWalkRecapPreview() }
#Preview("再走一遍失敗") { SceneWalkRecapPreview(failure: .unavailable) }
#Preview("沒有點數") { SceneWalkRecapPreview(walksAgain: false) }
#endif
