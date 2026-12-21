// A drawn register or ordering screen. The Japanese on it is the machine's, so
// it is never translated; the caption under it says real screens differ.

import SwiftUI

struct ScreenMockView: View {
    let screen: ScreenMock
    /// Buttons already tried and wrong.
    var tried: Set<String> = []
    /// Set once answered, to mark the right button.
    var correctId: String?
    var onTap: ((String) -> Void)?

    private let columns = [GridItem(.flexible(), spacing: 10), GridItem(.flexible(), spacing: 10)]

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(verbatim: self.screen.heading)
                .accessibilityIdentifier("scene-screen-heading")
                .font(.tujiBodySm(.strong))
                .foregroundStyle(.tujiMachineFace)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 14)
                .padding(.vertical, 10)
                .background(.tujiMachineBar)
            VStack(alignment: .leading, spacing: 10) {
                if let detail = self.screen.detail {
                    Text(verbatim: detail)
                        .font(.tujiBody(.strong))
                        .foregroundStyle(.tujiMachineBezel)
                }
                LazyVGrid(columns: self.columns, spacing: 10) {
                    ForEach(self.screen.buttons, id: \.choiceId) { button in
                        self.machineButton(button)
                    }
                }
            }
            .padding(14)
        }
        .background(.tujiMachineFace)
        .padding(12)
        .background(.tujiMachineBezel)
    }

    private func machineButton(_ button: ScreenMock.Button) -> some View {
        let isCorrect = self.correctId == button.choiceId
        let isTried = self.tried.contains(button.choiceId)
        return Button {
            self.onTap?(button.choiceId)
        } label: {
            Text(verbatim: button.text)
                .font(.tujiBody(.strong))
                .foregroundStyle(isCorrect ? .tujiPaper : .tujiMachineBezel)
                .multilineTextAlignment(.center)
                .frame(maxWidth: .infinity, minHeight: 64)
                .padding(.horizontal, Space.s1)
                .background(isCorrect ? .tujiInk : .tujiMachineFace)
                .overlay(Rectangle().strokeBorder(.tujiMachineEdge, lineWidth: 1))
                .overlay(Rectangle().strokeBorder(
                    isTried ? .tujiAlert : isCorrect ? .tujiAccumulation : .clear,
                    lineWidth: 3
                ))
        }
        .buttonStyle(.plain)
        .allowsHitTesting(self.onTap != nil && !isTried && self.correctId == nil)
        .accessibilityLabel(Text(verbatim: button.text))
        .accessibilityValue(isTried ? Text("答錯") : isCorrect ? Text("正確") : Text(verbatim: ""))
    }
}

/// The same screen at a glance, for 進店前看一眼: the heading and the buttons,
/// the right one outlined.
struct ScreenMockThumbnail: View {
    let screen: ScreenMock
    let correctId: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(verbatim: self.screen.heading)
                .font(.scene(11))
                .foregroundStyle(.tujiMachineFace)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, Space.s2)
                .padding(.vertical, Space.s1)
                .background(.tujiMachineBar)
            VStack(alignment: .leading, spacing: Space.s2) {
                if let detail = self.screen.detail {
                    Text(verbatim: detail)
                        .font(.scene(13))
                        .foregroundStyle(.tujiMachineBezel)
                }
                LazyVGrid(columns: [GridItem(.flexible(), spacing: 6), GridItem(.flexible(), spacing: 6)], spacing: 6) {
                    ForEach(self.screen.buttons, id: \.choiceId) { button in
                        let isCorrect = button.choiceId == self.correctId
                        Text(verbatim: button.text)
                            .font(.scene(12))
                            .foregroundStyle(isCorrect ? .tujiInk : .tujiMachineBar)
                            .lineLimit(1)
                            .minimumScaleFactor(0.7)
                            .frame(maxWidth: .infinity)
                            .padding(.vertical, 5)
                            .overlay(Rectangle().strokeBorder(
                                isCorrect ? .tujiInk : .tujiMachineEdge,
                                lineWidth: isCorrect ? 2 : 1
                            ))
                    }
                }
            }
            .padding(Space.s2)
        }
        .background(.tujiMachineFace)
        .padding(6)
        .background(.tujiMachineBezel)
        .frame(width: 220, alignment: .leading)
        .accessibilityElement(children: .combine)
    }
}

/// A non-interactive contextual illustration; it never receives answer callbacks.
struct SceneContextScreenView: View {
    let screen: ScreenMock
    let demonstratedChoiceID: String?
    let language: UILanguage

    static func notice(_ language: UILanguage) -> String {
        switch language {
        case .zhHant: "示意畫面，無法操作"
        case .zhHans: "示意画面，无法操作"
        case .en: "Illustration only; not interactive"
        case .ja: "操作できない画面の例です"
        }
    }

    static func demonstrated(_ language: UILanguage) -> String {
        switch language {
        case .zhHant: "示範操作"
        case .zhHans: "示范操作"
        case .en: "Example action"
        case .ja: "操作例"
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            Text(verbatim: Self.notice(self.language)).font(.tujiLabel)
            Text(verbatim: self.screen.heading).font(.tujiBodySm(.strong))
            if let detail = self.screen.detail { Text(verbatim: detail).font(.tujiBody(.strong)) }
            ForEach(self.screen.buttons, id: \.choiceId) { item in
                let selected = self.demonstratedChoiceID == item.choiceId
                HStack {
                    Text(verbatim: item.text).font(.tujiBody(.strong))
                    Spacer()
                    if selected {
                        Text(verbatim: Self.demonstrated(self.language))
                            .font(.tujiLabel)
                            .accessibilityIdentifier("scene-context-demonstrated")
                    }
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(12)
                .overlay(Rectangle().strokeBorder(
                    selected ? Color.tujiAccumulation : Color.tujiRule,
                    lineWidth: selected ? 3 : 1
                ))
            }
        }
        .padding(14)
        .background(.tujiPaper2)
    }
}
