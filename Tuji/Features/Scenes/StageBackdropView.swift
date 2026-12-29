// The photo 走一遍 happens in, filling the space above the answers.
//
// How much of it shows depends on the screen and on how tall the answers are
// (larger text makes them taller), so each photo names the point that must
// stay in view: the counter, the table.

import SwiftUI

struct StageBackdropView: View {
    let background: String
    var media: SceneMedia = .bundled

    var body: some View {
        GeometryReader { geo in
            let photo = self.media.image(self.background)
            let layout = Layout(
                container: geo.size,
                image: photo?.size ?? CGSize(width: 2, height: 3),
                backdrop: self.media.backdrop(self.background)
            )
            Image(uiImage: photo ?? UIImage())
                .resizable()
                .frame(width: layout.drawn.width, height: layout.drawn.height)
                .offset(x: layout.origin.x, y: layout.origin.y)
                .frame(width: geo.size.width, height: geo.size.height, alignment: .topLeading)
                .clipped()
                .accessibilityHidden(true)
                // Clipping hides the photo's overflow but still hit-tests it.
                .allowsHitTesting(false)
        }
    }

    /// The photo scaled to fill the container, shifted so its focus point
    /// sits as close to the container's middle as the photo's edges allow.
    struct Layout {
        let drawn: CGSize
        let origin: CGPoint

        init(container: CGSize, image: CGSize, backdrop: StageBackdrop) {
            let scale = max(container.width / max(image.width, 1), container.height / max(image.height, 1))
            let drawn = CGSize(width: image.width * scale, height: image.height * scale)
            func place(_ length: CGFloat, _ drawn: CGFloat, _ focus: CGFloat) -> CGFloat {
                min(0, max(length - drawn, length / 2 - focus * drawn))
            }
            self.drawn = drawn
            self.origin = CGPoint(
                x: place(container.width, drawn.width, backdrop.focus.x),
                y: place(container.height, drawn.height, backdrop.focus.y)
            )
        }

        func point(_ unit: UnitPoint) -> CGPoint {
            CGPoint(x: self.origin.x + unit.x * self.drawn.width, y: self.origin.y + unit.y * self.drawn.height)
        }
    }
}
