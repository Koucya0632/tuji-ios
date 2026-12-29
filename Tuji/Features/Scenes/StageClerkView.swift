// Moira behind the counter of a staged 場面.
//
// She is a sticker cut off at the counter's edge, so the photo reads as having
// her behind it. The pose follows the answer: listening, puzzled, nodding.

import SwiftUI

struct StageClerkView: View {
    /// The figure's width as a share of its square picture.
    private static let pictureShare: CGFloat = 0.625

    let pose: StoryStagePresentation.Action
    /// From the top of her head down to the counter.
    let figure: CGRect

    var body: some View {
        let bounds = StorySpriteMetrics.bounds(for: self.pose)
        let side = self.figure.width / Self.pictureShare
        let top = self.figure.minY - bounds.top * side
        Image(decorative: self.pose.imageName)
            .resizable()
            .frame(width: side, height: side)
            .mask(alignment: .top) { Rectangle().frame(height: max(0, self.figure.maxY - top)) }
            .offset(x: self.figure.midX - (bounds.left + bounds.right) / 2 * side, y: top)
            .id(self.pose)
            .transition(.opacity)
            .accessibilityHidden(true)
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
