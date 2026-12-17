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
    @Environment(SettingsStore.self) private var settings

    var body: some View {
        GeometryReader { geo in
            let photo = self.media.image(self.background)
            let backdrop = self.media.backdrop(self.background)
            let layout = Layout(
                container: geo.size,
                image: photo?.size ?? CGSize(width: 2, height: 3),
                backdrop: backdrop
            )
            ZStack(alignment: .topLeading) {
                Image(uiImage: photo ?? UIImage())
                    .resizable()
                    .frame(width: layout.drawn.width, height: layout.drawn.height)
                    .offset(x: layout.origin.x, y: layout.origin.y)
                    .accessibilityHidden(true)
                ForEach(Array(self.props.enumerated()), id: \.element) { index, name in
                    let spot = layout.spot(index)
                    Image(uiImage: self.media.image(name) ?? UIImage())
                        .resizable()
                        .scaledToFit()
                        .frame(width: layout.propWidth)
                        .shadow(color: .tujiInk.opacity(0.25), radius: 4, y: 2)
                        .position(spot)
                        .accessibilityLabel(self.media.propLabel(name, self.settings.current.uiLanguage))
                }
                if let card = self.card {
                    StageCardView(card: card)
                        .frame(width: min(210, geo.size.width * 0.55))
                        .position(layout.point(backdrop.cardSpot))
                }
            }
            .frame(width: geo.size.width, height: geo.size.height, alignment: .topLeading)
            .clipped()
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
        private let spots: [UnitPoint]

        init(container: CGSize, image: CGSize, backdrop: StageBackdrop) {
            let scale = max(container.width / max(image.width, 1), container.height / max(image.height, 1))
            self.drawn = CGSize(width: image.width * scale, height: image.height * scale)
            func place(_ length: CGFloat, _ drawn: CGFloat, _ focus: CGFloat) -> CGFloat {
                min(0, max(length - drawn, length / 2 - focus * drawn))
            }
            self.origin = CGPoint(
                x: place(container.width, self.drawn.width, backdrop.focus.x),
                y: place(container.height, self.drawn.height, backdrop.focus.y)
            )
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
