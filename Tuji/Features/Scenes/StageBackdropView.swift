// The photo a staged 問句 happens in, with its props placed on it.
//
// The photo fills the space above the panel. How much of it shows depends on
// the screen and on how tall the panel is (larger text makes it taller), so
// each background names the point that must stay in view (the counter, the
// table) and the spots props sit on, both as fractions of the photo. Props
// are placed in the photo's own coordinates, so a menu stays on the table
// however the photo is cropped.

import SwiftUI

struct StageBackdropView: View {
    let background: String
    let props: [String]
    var card: StageCard?
    var media: SceneMedia = .bundled
    /// Props the clerk has taken away. They keep their places.
    var away: Set<String> = []
    /// Who stands behind the counter, where there is one.
    var clerk: StageClerk?
    /// How much of the top is covered by what the caller lays over it.
    var topInset: CGFloat = 0
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(SettingsStore.self) private var settings

    var body: some View {
        GeometryReader { geo in
            let photo = self.media.image(self.background)
            let backdrop = self.media.backdrop(self.background)
            let layout = Layout(
                container: geo.size,
                image: photo?.size ?? CGSize(width: 2, height: 3),
                backdrop: backdrop,
                standing: self.clerk == nil ? nil : Layout.Standing(
                    topInset: self.topInset,
                    lowest: backdrop.lowest(props: self.props.count, card: self.card != nil)
                )
            )
            ZStack(alignment: .topLeading) {
                Image(uiImage: photo ?? UIImage())
                    .resizable()
                    .frame(width: layout.drawn.width, height: layout.drawn.height)
                    .offset(x: layout.origin.x, y: layout.origin.y)
                    .accessibilityHidden(true)
                if let clerk = self.clerk, let figure = layout.figure {
                    StageClerkView(clerk: clerk, figure: figure, onLeft: backdrop.clerkX <= 0.5, stage: geo.size)
                    if !backdrop.front.isEmpty {
                        Image(uiImage: photo ?? UIImage())
                            .resizable()
                            .clipShape(StageOutline(points: backdrop.front))
                            .frame(width: layout.drawn.width, height: layout.drawn.height)
                            .offset(x: layout.origin.x, y: layout.origin.y)
                            .accessibilityHidden(true)
                    }
                    if let bubble = clerk.bubble {
                        StageBubble(content: bubble, onLeft: backdrop.clerkX <= 0.5)
                            .frame(width: StageClerkView.bubbleWidth(
                                figure: figure,
                                onLeft: backdrop.clerkX <= 0.5,
                                stage: geo.size
                            ))
                            .position(StageClerkView.bubbleCentre(
                                figure: figure,
                                onLeft: backdrop.clerkX <= 0.5,
                                stage: geo.size
                            ))
                            .transition(.opacity)
                    }
                }
                ForEach(Array(self.props.enumerated()), id: \.element) { index, name in
                    let spot = layout.spot(index)
                    let isAway = self.away.contains(name)
                    Image(uiImage: self.media.image(name) ?? UIImage())
                        .resizable()
                        .scaledToFit()
                        .frame(width: layout.propWidth)
                        .shadow(color: .tujiInk.opacity(0.25), radius: 4, y: 2)
                        // Taken back over the counter, or handed across it.
                        .scaleEffect(isAway ? 0.6 : 1)
                        .opacity(isAway ? 0 : 1)
                        .position(x: spot.x, y: spot.y - (isAway ? layout.propWidth * 0.5 : 0))
                        .transition(.scale(scale: 0.6).combined(with: .opacity))
                        .accessibilityLabel(self.media.propLabel(name, self.settings.current.uiLanguage))
                        .accessibilityHidden(isAway)
                }
                if let card = self.card {
                    StageCardView(card: card)
                        .frame(width: min(210, geo.size.width * 0.55))
                        .position(layout.point(self.clerk == nil ? backdrop.cardSpot : backdrop.slipSpot))
                }
            }
            .frame(width: geo.size.width, height: geo.size.height, alignment: .topLeading)
            .clipped()
            .animation(Motion.ease(Motion.d2, reduceMotion: self.reduceMotion), value: self.props)
            .animation(Motion.ease(Motion.d2, reduceMotion: self.reduceMotion), value: self.away)
            .animation(Motion.ease(Motion.d2, reduceMotion: self.reduceMotion), value: self.clerk)
            // Clipping hides the photo's overflow but still hit-tests it, and
            // the part above the stage covers the top bar's close button.
            .allowsHitTesting(false)
        }
    }

    /// The photo scaled to fill the container, shifted so its focus point
    /// sits as close to the container's middle as the photo's edges allow.
    struct Layout {
        let drawn: CGSize
        let origin: CGPoint
        let propWidth: CGFloat
        /// The box the clerk shows in, from the top of the head down to the
        /// counter. Nil when nobody stands there, or there is no room to.
        let figure: CGRect?
        private let spots: [UnitPoint]

        struct Standing {
            let topInset: CGFloat
            /// The lowest thing to keep in view, as a fraction of the photo.
            let lowest: CGFloat
        }

        init(container: CGSize, image: CGSize, backdrop: StageBackdrop, standing: Standing? = nil) {
            let scale = max(container.width / max(image.width, 1), container.height / max(image.height, 1))
            self.drawn = CGSize(width: image.width * scale, height: image.height * scale)
            func place(_ length: CGFloat, _ drawn: CGFloat, _ focus: CGFloat) -> CGFloat {
                min(0, max(length - drawn, length / 2 - focus * drawn))
            }
            let x = place(container.width, self.drawn.width, backdrop.focus.x)
            if let standing, let edge = backdrop.counterEdge {
                // Lower the counter until the whole head fits above it, as long
                // as what is on the counter stays in view. On a short stage a
                // small head comes before the foot of a prop.
                let tallest = container.width * StageClerkView.widestShare * StageClerkView.aspect
                let top = standing.topInset + Space.s2
                let edgeY = edge * self.drawn.height
                let y = max(
                    top + StageClerkView.shortest - edgeY,
                    min(top + tallest - edgeY, container.height - standing.lowest * self.drawn.height)
                )
                self.origin = CGPoint(x: x, y: min(0, max(container.height - self.drawn.height, y)))
                let counterY = self.origin.y + edge * self.drawn.height
                let height = min(tallest, counterY - top)
                let width = height / StageClerkView.aspect
                self.figure = height < StageClerkView.shortest - 0.5 ? nil : CGRect(
                    x: x + backdrop.clerkX * self.drawn.width - width / 2,
                    y: counterY - height,
                    width: width,
                    height: height
                )
            } else {
                self.origin = CGPoint(x: x, y: place(container.height, self.drawn.height, backdrop.focus.y))
                self.figure = nil
            }
            self.propWidth = min(160, backdrop.propWidth * self.drawn.width)
            self.spots = backdrop.spots
        }

        func point(_ unit: UnitPoint) -> CGPoint {
            CGPoint(x: self.origin.x + unit.x * self.drawn.width, y: self.origin.y + unit.y * self.drawn.height)
        }

        func spot(_ index: Int) -> CGPoint {
            let unit = self.spots.isEmpty ? UnitPoint(x: 0.5, y: 0.8) : self.spots[min(index, self.spots.count - 1)]
            return CGPoint(x: self.origin.x + unit.x * self.drawn.width, y: self.origin.y + unit.y * self.drawn.height)
        }
    }
}

/// A paper slip on the counter. The Japanese is the paper's own.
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
        .padding(10)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.tujiPaper)
        .overlay(Rectangle().strokeBorder(.tujiRule, lineWidth: 1))
        .shadow(color: .tujiInk.opacity(0.25), radius: 5, y: 2)
        .environment(\.locale, Locale(identifier: "ja"))
        .accessibilityElement(children: .combine)
    }
}
