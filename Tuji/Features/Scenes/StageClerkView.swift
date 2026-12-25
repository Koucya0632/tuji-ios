// Moira behind the counter of a staged 問句, and what she says beside her.
//
// She is a sticker cut off at the counter's edge, so the photo reads as having
// her behind it. The pose follows the answer: listening, puzzled, nodding.

import SwiftUI

struct StageClerk: Hashable {
    let pose: StoryStagePresentation.Action
    let bubble: StageBubble.Content?
}

struct StageClerkView: View {
    /// The most of the stage's width the figure takes, arms and all.
    static let widestShare: CGFloat = 0.46
    /// How tall the part above the counter is for its width: the head and the
    /// start of the chest.
    static let aspect: CGFloat = 0.8
    /// Below this there is no room for a face.
    static let shortest: CGFloat = 60
    /// The figure's width as a share of its square picture.
    private static let pictureShare: CGFloat = 0.625

    let clerk: StageClerk
    let figure: CGRect
    let onLeft: Bool
    let stage: CGSize

    var body: some View {
        let bounds = StorySpriteMetrics.bounds(for: self.clerk.pose)
        let side = self.figure.width / Self.pictureShare
        let top = self.figure.minY - bounds.top * side
        Image(decorative: self.clerk.pose.imageName)
            .resizable()
            .frame(width: side, height: side)
            .mask(alignment: .top) { Rectangle().frame(height: max(0, self.figure.maxY - top)) }
            .offset(x: self.figure.midX - (bounds.left + bounds.right) / 2 * side, y: top)
            .id(self.clerk.pose)
            .transition(.opacity)
            .accessibilityHidden(true)
    }

    /// Wide enough for 「かしこまりました。」 on one line, over a whisker if need be.
    private static let narrowest: CGFloat = 146

    static func bubbleWidth(figure: CGRect, onLeft: Bool, stage: CGSize) -> CGFloat {
        let room = onLeft ? stage.width - figure.maxX : figure.minX
        return min(160, max(self.narrowest, room - Space.s3))
    }

    static func bubbleCentre(figure: CGRect, onLeft: Bool, stage: CGSize) -> CGPoint {
        let half = self.bubbleWidth(figure: figure, onLeft: onLeft, stage: stage) / 2
        return CGPoint(
            x: onLeft ? min(figure.maxX + half + 6, stage.width - half - Space.s2) : max(
                figure.minX - half - 6,
                half + Space.s2
            ),
            y: figure.minY + figure.height * 0.45
        )
    }
}

/// What the clerk is saying: bars while the line plays (the words would give
/// it away), then the words of what is said back.
struct StageBubble: View {
    enum Content: Hashable {
        case speaking
        case answer(StageAnswer)
    }

    let content: Content
    /// The clerk is to the bubble's left.
    let onLeft: Bool
    @Environment(SettingsStore.self) private var settings

    var body: some View {
        Group {
            switch self.content {
            case .speaking:
                SpeakingBars()
                    .accessibilityElement()
                    .accessibilityLabel("店員在說話")
            case let .answer(answer):
                VStack(alignment: .leading, spacing: 2) {
                    Text(verbatim: answer.text)
                        .font(.scene(14))
                        .foregroundStyle(.tujiInk)
                        .environment(\.locale, Locale(identifier: "ja"))
                    Text(verbatim: answer.meaning.resolved(self.settings.current.uiLanguage))
                        .font(.tujiBodySm)
                        .foregroundStyle(.tujiInk2)
                }
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
                .accessibilityElement(children: .combine)
            }
        }
        .padding(8)
        .frame(maxWidth: .infinity, minHeight: 52)
        .background(.tujiPaper)
        .overlay(Rectangle().strokeBorder(.tujiInk, lineWidth: Border.bw1))
        .overlay(alignment: self.onLeft ? .leading : .trailing) {
            BubbleTail()
                .frame(width: 10, height: 16)
                .scaleEffect(x: self.onLeft ? 1 : -1)
                .offset(x: self.onLeft ? -9 : 9)
        }
    }
}

private struct BubbleTail: View {
    var body: some View {
        Canvas { context, size in
            var path = Path()
            path.move(to: CGPoint(x: size.width, y: 1))
            path.addLine(to: CGPoint(x: 1, y: size.height / 2))
            path.addLine(to: CGPoint(x: size.width, y: size.height - 1))
            context.fill(path, with: .color(.tujiPaper))
            context.stroke(path, with: .color(.tujiInk), lineWidth: Border.bw1)
        }
        .accessibilityHidden(true)
    }
}

private struct SpeakingBars: View {
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    private static let heights: [CGFloat] = [12, 22, 30, 18, 28, 20, 12]

    var body: some View {
        TimelineView(.animation(minimumInterval: 1 / 30, paused: self.reduceMotion)) { time in
            let now = time.date.timeIntervalSinceReferenceDate
            HStack(spacing: 5) {
                ForEach(Self.heights.indices, id: \.self) { index in
                    let wave = self.reduceMotion ? 1 : 0.65 + 0.35 * sin(now * 9 + Double(index) * 1.1)
                    Capsule()
                        .fill(.tujiInk)
                        .frame(width: 4, height: Self.heights[index] * wave)
                }
            }
            .frame(height: 32)
        }
    }
}

/// An outline given as fractions of the photo.
nonisolated struct StageOutline: Shape {
    let points: [UnitPoint]

    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.addLines(self.points.map { CGPoint(x: rect.minX + $0.x * rect.width, y: rect.minY + $0.y * rect.height) })
        path.closeSubpath()
        return path
    }
}
