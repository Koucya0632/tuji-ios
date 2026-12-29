// What the traveller can say, as slips of paper laid on the counter, and the
// paper the shop itself hands over.

import SwiftUI

/// The replies, one slip each. Once one of them has worked, only that one is
/// passed, and it slides to the front.
struct StageSlips: View {
    let replies: [StageReply]
    /// The ids of those already tried and wrong.
    var missed: Set<String> = []
    /// The one missed last: what it led to takes the place of its meaning.
    var told: StageReply?
    /// A review gives the Japanese alone, as the shop does, until asked.
    var showsMeaning = true
    /// 「看中文」. Nil when there is nothing more to show.
    var askMeaning: (() -> Void)?
    /// Nil once answered.
    let choose: ((StageReply) -> Void)?

    @Environment(\.stageIsShort) private var isShort
    @Environment(SettingsStore.self) private var settings

    var body: some View {
        ViewThatFits(in: .vertical) {
            self.slips
            ScrollView { self.slips }
                .scrollIndicators(.hidden)
        }
    }

    private var slips: some View {
        VStack(alignment: .trailing, spacing: self.isShort ? 6 : 8) {
            if let askMeaning {
                self.tab(askMeaning).padding(.bottom, self.isShort ? -6 : -8)
            }
            ForEach(self.replies) { reply in
                let isMissed = self.missed.contains(reply.id)
                Button { self.choose?(reply) } label: { self.slip(reply, isMissed: isMissed) }
                    .buttonStyle(StageStill())
                    .allowsHitTesting(self.choose != nil && !isMissed)
                    .accessibilityValue(isMissed ? Text("答錯") : Text(verbatim: ""))
            }
        }
    }

    /// On the first slip's top edge; what it can be pressed by reaches up.
    private func tab(_ action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text("看中文")
                .font(.tujiLabel)
                .foregroundStyle(.tujiPaper)
                .padding(.horizontal, 12)
                .frame(minHeight: 30)
                .background(.tujiInk)
                .frame(minHeight: 44, alignment: .bottom)
                .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .padding(.trailing, 12)
        .transition(.opacity)
    }

    private func slip(_ reply: StageReply, isMissed: Bool) -> some View {
        let language = self.settings.current.uiLanguage
        let under: String? = if self.told?.id == reply.id {
            reply.result.resolved(language)
        } else if reply.isSpoken, self.showsMeaning {
            reply.prompt(language)
        } else {
            nil
        }
        return HStack(spacing: Space.s2) {
            VStack(alignment: .leading, spacing: 0) {
                Text(verbatim: reply.isSpoken ? reply.text : reply.prompt(language))
                    .font(.tujiH3)
                if let under {
                    Text(verbatim: under)
                        .font(.scene(13, bold: false))
                        .foregroundStyle(.tujiInk2)
                }
            }
            .multilineTextAlignment(.leading)
            .fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity, alignment: .leading)
            if isMissed { StageWrong() }
        }
        .foregroundStyle(isMissed ? .tujiInk2 : .tujiInk)
        .padding(.vertical, self.isShort ? 6 : 8)
        .padding(.horizontal, Space.s3)
        .frame(minHeight: self.isShort ? 52 : 56)
        .background(isMissed ? .tujiPaper2 : .tujiPaper)
        .overlay(Rectangle().strokeBorder(isMissed ? .tujiInk3 : .tujiInk, lineWidth: 1.5))
        .contentShape(.rect)
    }
}

/// ✕ 不對, on what was tried.
struct StageWrong: View {
    var body: some View {
        HStack(spacing: Space.s1) {
            Image(systemName: "xmark").font(.tujiIcon(12, weight: .bold))
            Text("不對").font(.tujiLabel)
        }
        .foregroundStyle(.tujiAlertDeep)
        .fixedSize()
        .accessibilityHidden(true)
    }
}

/// A button that looks the same when it can no longer be pressed.
struct StageStill: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
    }
}

/// A slip the shop hands over. The Japanese is the paper's own.
struct StageCardView: View {
    let card: StageCard

    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(verbatim: self.card.title)
                .font(.tujiLabel)
                .foregroundStyle(.tujiInk2)
            ForEach(self.card.lines, id: \.self) { line in
                Text(verbatim: line)
                    .font(.tujiBodySm(.strong))
                    .monospacedDigit()
                    .foregroundStyle(.tujiInk)
                    .fixedSize(horizontal: false, vertical: true)
            }
        }
        .padding(12)
        .frame(minWidth: 180, alignment: .leading)
        .fixedSize()
        .background(.tujiPaper)
        .overlay(Rectangle().strokeBorder(.tujiInk, lineWidth: 1.5))
        .environment(\.locale, Locale(identifier: "ja"))
        .accessibilityElement(children: .combine)
    }
}
