// What the black box under the photo is made of: what is being said, what the
// traveller can do about it, and why they are here.

import SwiftUI

/// The box's three rows, at the heights they keep through a visit.
struct StageRows<Saying: View, Doing: View, Why: View>: View {
    @ViewBuilder let saying: Saying
    @ViewBuilder let doing: Doing
    @ViewBuilder let why: Why

    @ScaledMetric private var sayingHeight = 64.0
    @ScaledMetric private var doingHeight = 44.0

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            StageRow(height: self.sayingHeight) {
                ZStack(alignment: .leading) { self.saying }
            }
            // The stack keeps the row when there is nothing in it.
            ZStack(alignment: .leading) { self.doing }
                .frame(maxWidth: .infinity, minHeight: self.doingHeight, alignment: .leading)
                .padding(.top, Space.s1)
            self.why
        }
    }
}

/// As tall as asked, or as tall as its words need. They are offered only the
/// height asked for, so a `ViewThatFits` in them tries a smaller size first.
private struct StageRow: Layout {
    let height: CGFloat

    private func size(_ subviews: Subviews, width: CGFloat?) -> CGSize {
        subviews.first?.sizeThatFits(ProposedViewSize(width: width, height: self.height)) ?? .zero
    }

    func sizeThatFits(proposal: ProposedViewSize, subviews: Subviews, cache _: inout ()) -> CGSize {
        let size = self.size(subviews, width: proposal.width)
        return CGSize(width: proposal.width ?? size.width, height: max(self.height, size.height))
    }

    func placeSubviews(in bounds: CGRect, proposal _: ProposedViewSize, subviews: Subviews, cache _: inout ()) {
        let size = self.size(subviews, width: bounds.width)
        subviews.first?.place(
            at: CGPoint(x: bounds.minX, y: bounds.midY - size.height / 2),
            proposal: ProposedViewSize(width: bounds.width, height: self.height)
        )
    }
}

// MARK: - What is being said

/// A line as it is heard: bars, because the words would give it away.
struct StageBars: View {
    /// It is playing.
    let isLoud: Bool

    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    private static let heights = [0.4, 0.72, 1, 0.56, 0.88, 0.66, 0.94, 0.48, 0.78, 0.6, 0.9, 0.5, 0.36]
    private static let step: CGFloat = 13
    private static let bar: CGFloat = 5

    var body: some View {
        TimelineView(.animation(minimumInterval: 1 / 30, paused: !self.isLoud || self.reduceMotion)) { time in
            let now = time.date.timeIntervalSinceReferenceDate
            Canvas { context, size in
                let count = Int((size.width + Self.step - Self.bar) / Self.step)
                let left = (size.width - CGFloat(count) * Self.step + Self.step - Self.bar) / 2
                for index in 0..<count {
                    let wave = self.isLoud && !self.reduceMotion ? 0.7 + 0.3 * sin(now * 9 + Double(index) * 1.1) : 1
                    let height = size.height * Self.heights[index % Self.heights.count] * wave
                    let bar = CGRect(
                        x: left + CGFloat(index) * Self.step,
                        y: (size.height - height) / 2,
                        width: Self.bar,
                        height: height
                    )
                    context.fill(Path(bar), with: .color(.tujiPaper.opacity(self.isLoud ? 1 : 0.36)))
                }
            }
        }
        .frame(height: 44)
        .accessibilityHidden(true)
    }
}

/// The line written out, a size smaller when it would take a third row.
struct StageLine: View {
    let text: String

    var body: some View {
        ViewThatFits(in: .vertical) {
            self.words(24, spacing: 1.6)
            self.words(18, spacing: 3)
        }
        .foregroundStyle(.tujiPaper)
    }

    private func words(_ size: CGFloat, spacing: CGFloat) -> some View {
        Text(verbatim: self.text)
            .font(.scene(size))
            .lineSpacing(spacing)
            .fixedSize(horizontal: false, vertical: true)
    }
}

/// What the clerk says back, with what it means under it.
struct StageSaid: View {
    let text: String
    /// Nil when it would only say the same again.
    let meaning: String?

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(verbatim: self.text)
                .font(.scene(24))
                .foregroundStyle(.tujiPaper)
            if let meaning {
                Text(verbatim: meaning)
                    .font(.tujiBody)
                    .foregroundStyle(.tujiPaper3)
            }
        }
        .fixedSize(horizontal: false, vertical: true)
        .accessibilityElement(children: .combine)
    }
}

/// What happened, or what to do, in the traveller's own language.
struct StageNews: View {
    let text: Text
    /// Added between its rows.
    var leading: CGFloat = 3

    var body: some View {
        self.text
            .font(.tujiH3)
            .lineSpacing(self.leading)
            .foregroundStyle(.tujiPaper)
            .fixedSize(horizontal: false, vertical: true)
    }
}

// MARK: - Why they are here

/// 「這次」 in sight for the whole trip, because the replies are judged by it.
struct StagePremise: View {
    let intent: String
    /// What is different at this 問句.
    var now: String?
    /// The words of the slip on the counter, once something lies over it.
    var slip: StageCard?

    var body: some View {
        VStack(alignment: .leading, spacing: Space.s1) {
            if let now { self.line(Text("現在"), now) }
            if let slip {
                // It wraps between its lines, not inside one.
                self.line(
                    Text(verbatim: slip.title),
                    slip.lines.map(StorySuggestion.unbreakable).joined(separator: "　")
                )
                .accessibilityLabel(Text(verbatim: ([slip.title] + slip.lines).joined(separator: "　")))
            }
            self.line(Text("這次"), self.intent)
        }
        .frame(minHeight: 40, alignment: .top)
        .padding(.top, Space.s3)
    }

    private func line(_ name: Text, _ words: String) -> some View {
        (name.font(.scene(13)).foregroundStyle(.tujiPaper) + Text(verbatim: "　" + words))
            .font(.scene(13, bold: false))
            .foregroundStyle(.tujiPaper3)
            .lineSpacing(3.5)
            .fixedSize(horizontal: false, vertical: true)
    }
}

/// Buttons where the premise was, so the box keeps its height while a machine
/// is worked, unless that would push them out of sight.
struct StageInPlace<Premise: View, Buttons: View>: View {
    let premise: Premise
    @ViewBuilder let buttons: Buttons

    @Environment(\.stageIsCrowded) private var isCrowded

    var body: some View {
        if self.isCrowded {
            self.buttons.padding(.top, Space.s3)
        } else {
            self.premise
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .hidden()
                .overlay(alignment: .bottom) { self.buttons }
        }
    }
}

// MARK: - Buttons

/// Hear it again.
struct StageReplay: View {
    let action: () -> Void

    var body: some View {
        Button(action: self.action) {
            Image(systemName: "arrow.counterclockwise")
                .font(.tujiIcon(19, weight: .bold))
                .foregroundStyle(.tujiInk)
                .frame(width: 44, height: 44)
                .background(.tujiPaper)
                .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(Text("重聽"))
    }
}

struct StageTool: View {
    let title: LocalizedStringKey
    /// Nil where the words alone have to do.
    let systemImage: String?
    var isOn = false
    /// 8 on each side, or less on a phone with no room for it.
    var air: CGFloat = 8
    let action: () -> Void

    var body: some View {
        Button(action: self.action) {
            HStack(spacing: self.air - 2) {
                if let systemImage { Image(systemName: systemImage).font(.tujiIcon(16, weight: .semibold)) }
                Text(self.title).font(.tujiLabel).lineLimit(1)
            }
            .foregroundStyle(self.isOn ? .tujiInk : .tujiPaper)
            .padding(.horizontal, self.air)
            .frame(minHeight: 44)
            .background(self.isOn ? .tujiPaper : .clear)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .fixedSize(horizontal: true, vertical: false)
        .accessibilityAddTraits(self.isOn ? .isSelected : [])
    }
}

/// The one thing to do next, in the one bright yellow on the screen.
struct StageGo: View {
    let title: Text
    let action: () -> Void

    var body: some View {
        Button(action: self.action) {
            HStack(spacing: Space.s2) {
                self.title
                    .font(.tujiH3)
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, alignment: .leading)
                Image(systemName: "arrow.right").font(.tujiIcon(18, weight: .bold))
            }
            .foregroundStyle(.tujiInk)
            .padding(.vertical, Space.s2)
            .padding(.horizontal, 20)
            .frame(minHeight: 56)
            // It may stand right over the home indicator.
            .background(.tujiCurrent, ignoresSafeAreaEdges: [])
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
    }
}

/// A choice beside the yellow one, or one of several alike.
struct StageAside: View {
    let title: Text
    /// One of several that share the row.
    var isShared = false
    let action: () -> Void

    var body: some View {
        Button(action: self.action) {
            self.title
                .font(.tujiH3)
                .lineLimit(1)
                .minimumScaleFactor(0.7)
                .foregroundStyle(.tujiPaper)
                .padding(.horizontal, self.isShared ? 6 : 20)
                .frame(maxWidth: self.isShared ? .infinity : nil, minHeight: 56)
                .overlay(Rectangle().strokeBorder(.tujiPaper, lineWidth: 1.5))
                .contentShape(.rect)
        }
        .buttonStyle(.plain)
    }
}
