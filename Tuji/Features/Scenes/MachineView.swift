// A machine on the counter: its touch screen, with the keys in the machine's
// own Japanese, and what it lets out under it. The parts the traveller uses
// with their hands (card reader, coin slot, tray) are buttons in the box.

import SwiftUI

struct MachineView: View {
    let machine: SceneMachine
    /// The scene's own title bar text, when it has one.
    var brandOverride: String?
    let send: (MachineAction) -> Void

    @AccessibilityFocusState private var titleFocused: Bool

    var body: some View {
        let screen = self.machine.screen
        MachineFace(title: self.brand, slip: screen.paper) {
            // At the till the amount comes first, as the register shows it.
            if self.isTotal, let info = screen.info { MachineInfo(text: info, isLarge: true) }
            Text(verbatim: screen.headline)
                .font(.tujiBody(.strong))
                .fixedSize(horizontal: false, vertical: true)
                .accessibilityAddTraits(.isHeader)
                .accessibilityFocused(self.$titleFocused)
            if !self.isTotal, let info = screen.info { MachineInfo(text: info) }
            if !screen.buttons.isEmpty {
                MachineKeys(items: screen.buttons) { control in
                    Button { self.send(control.action) } label: {
                        MachineKey(text: control.title, look: control.isSelected ? .lit : .plain)
                    }
                    .buttonStyle(.plain)
                    .disabled(!control.isEnabled)
                    .opacity(control.isEnabled ? 1 : 0.45)
                }
            }
        }
        .onChange(of: screen.headline) { self.titleFocused = true }
    }

    private var isTotal: Bool {
        if case .payment = self.machine { self.machine.screen.info?.contains("¥") == true } else { false }
    }

    private var brand: String {
        if let brandOverride { return brandOverride }
        return switch self.machine {
        case .payment: "お会計"
        case .ageConfirm: "年齢確認"
        case .foodTicket: "食券販売機"
        case .orderTablet: "テーブル 08"
        case .kiosk: "セルフオーダー"
        }
    }
}

extension MachineControl {
    /// What its key says. Hardware has none.
    var title: String {
        if case let .onScreen(text) = self.role { text } else { "" }
    }
}

// MARK: - The face every machine shares

/// A touch screen in its bezel, and the slip coming out under it.
struct MachineFace<Content: View>: View {
    /// The Japanese on the title bar.
    let title: String
    /// Lines of a receipt or a ticket.
    var slip: String?
    @ViewBuilder let content: Content

    var body: some View {
        VStack(spacing: 0) {
            VStack(alignment: .leading, spacing: 0) {
                Text(verbatim: self.title)
                    .font(.tujiBodySm(.strong))
                    .foregroundStyle(.tujiMachineFace)
                    .frame(maxWidth: .infinity, minHeight: 32, alignment: .leading)
                    .padding(.horizontal, 12)
                    .background(.tujiMachineBar)
                VStack(alignment: .leading, spacing: Space.s1) { self.content }
                    .foregroundStyle(.tujiInk)
                    .padding(.horizontal, 12)
                    .padding(.top, Space.s2)
                    .padding(.bottom, 12)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .background(.tujiMachineFace)
            .padding(8)
            .background(.tujiMachineBezel)
            if let slip { self.feeding(slip) }
        }
        .environment(\.locale, Locale(identifier: "ja"))
    }

    private func feeding(_ slip: String) -> some View {
        VStack(spacing: 0) {
            Rectangle()
                .fill(.tujiInk)
                .frame(height: 8)
                .padding(.horizontal, Space.s3)
                .background(.tujiMachineBezel)
            MachineSlip(lines: slip.split(separator: "\n").map(String.init))
                .padding(.horizontal, 48)
        }
    }
}

/// A line of the machine's: what it is on the left, the amount on the right.
private struct MachinePair: View {
    let text: String
    var isLarge = false

    var body: some View {
        let (name, value) = Self.split(self.text)
        HStack(alignment: .firstTextBaseline, spacing: Space.s2) {
            Text(verbatim: name).font(.tujiBodySm)
            if let value {
                Spacer(minLength: 0)
                Text(verbatim: value)
                    .font(self.isLarge ? .scene(22) : .tujiBodySm(.strong))
                    .monospacedDigit()
            }
        }
        .fixedSize(horizontal: false, vertical: true)
        .accessibilityElement(children: .combine)
    }

    /// At the wide space, or before a lone amount.
    private static func split(_ text: String) -> (String, String?) {
        let cut = text.lastIndex(of: "　") ?? text.lastIndex(of: "¥")
        guard let cut, cut > text.startIndex else { return (text, nil) }
        let value = text[cut...].drop { $0 == "　" }
        return (String(text[..<cut]).trimmingCharacters(in: .whitespaces), String(value))
    }
}

private struct MachineInfo: View {
    let text: String
    var isLarge = false

    var body: some View {
        let lines = self.text.split(separator: "\n").map(String.init)
        VStack(alignment: .leading, spacing: 2) {
            ForEach(Array(lines.enumerated()), id: \.offset) { _, line in
                MachinePair(text: line, isLarge: self.isLarge && lines.count == 1)
            }
        }
    }
}

/// Paper, torn off at the foot. It slides out from under the machine.
private struct MachineSlip: View {
    let lines: [String]

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @State private var isOut = false

    var body: some View {
        VStack(alignment: .leading, spacing: Space.s1) {
            ForEach(Array(self.lines.enumerated()), id: \.offset) { index, line in
                if index == 0, !line.contains("　") {
                    Text(verbatim: line).font(.tujiBodySm(.strong))
                } else {
                    MachinePair(text: line)
                }
            }
        }
        .foregroundStyle(.tujiInk)
        .padding(.top, 12)
        .padding(.horizontal, 20)
        .padding(.bottom, 20)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.tujiMachineFace)
        .clipShape(TornFoot())
        .visualEffect { [isOut] content, slip in content.offset(y: isOut ? 0 : -slip.size.height) }
        .clipped()
        .onAppear {
            withAnimation(Motion.ease(Motion.d3, reduceMotion: self.reduceMotion)) { self.isOut = true }
        }
        .accessibilityElement(children: .combine)
    }
}

private nonisolated struct TornFoot: Shape {
    func path(in rect: CGRect) -> Path {
        let teeth = max(1, (rect.width / 20).rounded())
        let half = rect.width / teeth / 2
        var path = Path()
        path.move(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - 8))
        for tooth in 0..<Int(teeth) {
            let right = rect.maxX - CGFloat(tooth) * half * 2
            path.addLine(to: CGPoint(x: right - half, y: rect.maxY))
            path.addLine(to: CGPoint(x: right - half * 2, y: rect.maxY - 8))
        }
        path.closeSubpath()
        return path
    }
}

/// Keys two to a row.
struct MachineKeys<Item: Hashable, Key: View>: View {
    let items: [Item]
    @ViewBuilder let key: (Item) -> Key

    var body: some View {
        Grid(horizontalSpacing: 8, verticalSpacing: 8) {
            ForEach(Array(stride(from: 0, to: self.items.count, by: 2)), id: \.self) { index in
                GridRow {
                    self.key(self.items[index])
                    if index + 1 < self.items.count {
                        self.key(self.items[index + 1])
                    } else if self.items.count > 1 {
                        Color.clear.gridCellUnsizedAxes(.vertical)
                    }
                }
            }
        }
        .padding(.top, Space.s1)
    }
}

struct MachineKey: View {
    enum Look {
        case plain
        /// Selected, or the right one.
        case lit
        /// Tried, and not what was wanted.
        case wrong
    }

    let text: String
    var look = Look.plain

    @Environment(\.stageIsShort) private var isShort

    var body: some View {
        HStack(spacing: Space.s1) {
            if self.look == .wrong {
                Image(systemName: "xmark").font(.tujiIcon(12, weight: .bold)).foregroundStyle(.tujiAlertDeep)
            }
            // On one row, or broken at the wide space before an amount.
            ViewThatFits(in: .horizontal) {
                Text(verbatim: self.text).lineLimit(1)
                Text(verbatim: self.text.replacing("　", with: "\n")).minimumScaleFactor(0.8)
            }
            .font(self.isShort ? .tujiBodySm(.strong) : .tujiBody(.strong))
            .multilineTextAlignment(.center)
        }
        .foregroundStyle(self.look == .lit ? .tujiMachineFace : self.look == .wrong ? .tujiInk2 : .tujiInk)
        .padding(.vertical, Space.s1)
        .padding(.horizontal, 6)
        .frame(maxWidth: .infinity, minHeight: 56)
        .background(self.look == .lit ? .tujiMachineBar : self.look == .wrong ? .tujiPaper2 : .tujiMachineFace)
        .overlay(Rectangle().strokeBorder(self.look == .wrong ? .tujiMachineEdge : .tujiMachineBar, lineWidth: 1.5))
        .contentShape(.rect)
    }
}
