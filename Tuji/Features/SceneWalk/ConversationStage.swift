// A photo backdrop with Moira standing in it, a name tag and a dialogue box.
//
// Shared on purpose: it knows nothing about 走一遍, so topic chat can use it
// too. The caller supplies the photo, the pose, the tag and the line.

import SwiftUI

enum ConversationStageLayout {
    /// The stage takes this share of the screen; the answer area gets the rest.
    static let heightFraction: CGFloat = 0.45
    /// The dialogue box never grows past this share of the stage; a longer
    /// line scrolls inside it so Moira's face stays in view.
    static let dialogueShare: CGFloat = 0.36
    /// Sprite canvas is square; the widest pose spans this much of it.
    private static let widestPose: CGFloat = 0.75
    /// Head-to-feet height of a figure, as a multiple of the frame's width.
    private static let figureAspect: CGFloat = 0.8911 / widestPose
    /// How much of the figure (from the head) is showing when the counter hides the rest.
    private static let visibleShare: CGFloat = 0.5

    /// Where the figure stands. `minY` is the head-top line shared by every pose.
    /// Behind the counter the frame ends at `counterY` (the rest is cropped);
    /// otherwise it ends at the figure's feet.
    static func spriteFrame(stage: CGSize, counterY: CGFloat, behindCounter: Bool) -> CGRect {
        let top = stage.height * 0.04
        let maxWidth = stage.width * 0.6
        let width: CGFloat
        let height: CGFloat
        if behindCounter {
            height = max(1, counterY - top)
            width = min(maxWidth, height / self.visibleShare / self.figureAspect)
        } else {
            let room = max(1, stage.height - top - Space.s2)
            width = min(maxWidth, room / self.figureAspect)
            height = width * self.figureAspect
        }
        return CGRect(x: (stage.width - width) / 2, y: top, width: width, height: height)
    }

    /// The square sprite canvas that puts the pose's head top on `frame.minY`
    /// and its body in the middle of the frame.
    static func canvas(for pose: StoryStagePresentation.Action, in frame: CGRect) -> CGRect {
        let bounds = StorySpriteMetrics.bounds(for: pose)
        let side = frame.width / self.widestPose
        return CGRect(
            x: frame.midX - (bounds.left + bounds.right) / 2 * side,
            y: frame.minY - bounds.top * side,
            width: side,
            height: side
        )
    }
}

struct ConversationStage<Line: View>: View {
    let background: String
    let pose: StoryStagePresentation.Action
    let nameTag: String
    let behindCounter: Bool
    var media: SceneMedia = .bundled
    @ViewBuilder let line: () -> Line
    @State private var lineHeight: CGFloat = 40
    @State private var tagHeight: CGFloat = 28

    var body: some View {
        GeometryReader { geo in
            let stage = geo.size
            let image = self.media.image(self.background)?.size ?? CGSize(width: 2, height: 3)
            let backdrop = self.media.backdrop(self.background)
            let photo = StageBackdropView.Layout(container: stage, image: image, backdrop: backdrop)
            // A photo with no counter to stand behind (a kiosk, a table) shows
            // her in full rather than cropped at a wrong line.
            let edge = backdrop.counterEdge
            let behind = self.behindCounter && edge != nil
            let counterY = edge.map { photo.point(UnitPoint(x: 0.5, y: $0)).y } ?? stage.height
            let frame = ConversationStageLayout.spriteFrame(
                stage: stage, counterY: counterY, behindCounter: behind
            )
            let canvas = ConversationStageLayout.canvas(for: self.pose, in: frame)
            ZStack(alignment: .topLeading) {
                StageBackdropView(background: self.background, props: [], media: self.media)
                Image(self.pose.imageName)
                    .resizable()
                    .scaledToFit()
                    .frame(width: canvas.width, height: canvas.height)
                    // Cropping at the counter line hides the legs, so she
                    // reads as standing behind it. Cropped in the sprite's
                    // own space, before it is moved into place.
                    .mask(alignment: .top) {
                        Rectangle()
                            .frame(height: behind ? max(0, counterY - canvas.minY) : canvas.height)
                    }
                    .offset(x: canvas.minX, y: canvas.minY)
                    .id(self.pose)
                    .transition(.opacity)
                    .accessibilityHidden(true)
                    .allowsHitTesting(false)
                self.dialogue(maxHeight: stage.height * ConversationStageLayout.dialogueShare)
                    .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .bottom)
                    .padding(.horizontal, Space.s3)
                    .padding(.bottom, Space.s3)
            }
            .frame(width: stage.width, height: stage.height, alignment: .topLeading)
            .clipped()
        }
        .containerRelativeFrame(.vertical) { height, _ in height * ConversationStageLayout.heightFraction }
    }

    private func dialogue(maxHeight: CGFloat) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Text(verbatim: self.nameTag)
                .font(.tujiBodySm(.strong))
                .lineLimit(1)
                .minimumScaleFactor(0.8)
                .foregroundStyle(.tujiInk)
                .padding(.horizontal, Space.s3)
                .padding(.vertical, Space.s1)
                .background(Color.tujiAccumulationSoft)
                .overlay(Rectangle().stroke(.tujiInk, lineWidth: Border.bw1))
                .offset(x: Space.s3, y: 1)
                .zIndex(1)
                .onGeometryChange(for: CGFloat.self, of: \.size.height) { self.tagHeight = $0 }
            ScrollView {
                self.line()
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .fixedSize(horizontal: false, vertical: true)
                    .onGeometryChange(for: CGFloat.self, of: \.size.height) { self.lineHeight = $0 }
            }
            .scrollBounceBehavior(.basedOnSize)
            .frame(height: min(self.lineHeight, max(1, maxHeight - self.tagHeight - Space.s3 * 2)))
            .padding(Space.s3)
            .background(Color.tujiPaper)
            .overlay(Rectangle().stroke(.tujiInk, lineWidth: Border.bw1))
        }
    }
}

#if DEBUG
#Preview("Conversation stage") {
    VStack(spacing: 0) {
        ConversationStage(
            background: "scene-bg-cafe", pose: .listen, nameTag: "店員 · Moira", behindCounter: true
        ) { Text(verbatim: "いらっしゃいませ。ご注文は？") }
        ConversationStage(
            background: "bg-konbini-register", pose: .think, nameTag: "店員 · Moira", behindCounter: true
        ) { Text(verbatim: "ポイントカードはお持ちですか？") }
        ConversationStage(
            background: "scene-bg-post-office", pose: .goodbye, nameTag: "職員 · Moira", behindCounter: true
        ) { Text(verbatim: "ありがとうございました。") }
    }
    .background(Color.tujiPaper)
}
#endif
