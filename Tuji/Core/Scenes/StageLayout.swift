// Where a 場面's photo goes on a phone, and where its counter ends up.
//
// One photo carries a visit from the door to the goodbye. It is drawn at one
// size for the phone, wider than the screen and taller than what shows. At the
// counter, the counter's back edge keeps one distance above the words: room on
// it for the replies, and a face above it.

import SwiftUI

nonisolated struct StageLayout: Equatable {
    /// The whole photo as drawn, in the space it is given. Parts of it are off
    /// the screen, or under the words.
    let photo: CGRect
    /// Moira, from the top of her head down to the counter. Nil with no
    /// counter to stand behind, or no room for a face.
    let figure: CGRect?

    /// How tall the part of her above the counter is for its width: the head
    /// and the start of the chest.
    static let aspect: CGFloat = 0.8

    struct Screen: Equatable {
        /// The whole screen, status bar and home indicator included.
        let size: CGSize
        /// The status bar's height, which the photo starts below.
        let top: CGFloat

        /// An SE, or a larger phone with its display zoomed.
        var isShort: Bool {
            self.size.height < 700
        }
    }

    /// At the counter, in the space under the status bar. `words` is the height
    /// of the box under the photo, down to the bottom of the screen.
    static func counter(_ backdrop: StageBackdrop, on screen: Screen, words: CGFloat) -> StageLayout {
        let shown = screen.size.height - words - screen.top
        // From the counter's back edge down to the words: three replies.
        let reach = max(0.238 * screen.size.height, 205)
        let scale = Scale(width: screen.size.width, figure: shown - reach - 64, covering: shown)
        let top = if let edge = backdrop.counterEdge {
            // As far as the photo's own top and bottom allow.
            min(max(shown - reach - edge * scale.photo.height, shown - scale.photo.height), 0)
        } else {
            max(shown - scale.photo.height, 0)
        }
        return StageLayout(backdrop, scale: scale, top: top, width: screen.size.width)
    }

    /// At the door: the photo as wide as it is at the counter, as much of it
    /// as `height` shows.
    static func door(_ backdrop: StageBackdrop, width: CGFloat, height: CGFloat) -> StageLayout {
        let counter = 0.8 * height
        let scale = Scale(width: width, figure: (counter - 64) / self.aspect, covering: height)
        let top = if let edge = backdrop.counterEdge {
            max(height - scale.photo.height, min(0, counter - edge * scale.photo.height))
        } else {
            max(height - scale.photo.height, -0.08 * scale.photo.height)
        }
        return StageLayout(backdrop, scale: scale, top: top, width: width)
    }

    /// Whether something on the counter, `top` being where it starts, covers
    /// only part of the paw she points with. What is left of it reads as a
    /// stray white shape.
    func splitsPaw(at top: CGFloat) -> Bool {
        guard let figure else { return false }
        return top < figure.maxY && top > figure.maxY - 0.15 * figure.height
    }

    func point(_ unit: UnitPoint) -> CGPoint {
        CGPoint(x: self.photo.minX + unit.x * self.photo.width, y: self.photo.minY + unit.y * self.photo.height)
    }

    /// The sizes one phone gives everything.
    private struct Scale {
        let figure: CGFloat
        let photo: CGSize

        /// `figure` is the widest she can be and keep her head clear of the
        /// top; `covering` the height the photo has to fill.
        init(width: CGFloat, figure: CGFloat, covering height: CGFloat) {
            self.figure = min(0.5725 * width, figure)
            // As wide as she needs to look her size beside a till, in whole
            // points so that no edge of it falls short.
            let wide = (max(1.12 * width, self.figure / 0.45, height / 1.5) / 2).rounded(.up) * 2
            self.photo = CGSize(width: wide, height: wide * 1.5)
        }
    }

    private init(_ backdrop: StageBackdrop, scale: Scale, top: CGFloat, width: CGFloat) {
        let hasCounter = backdrop.counterEdge != nil
        // She stands left of the middle; with nobody there, what the photo is
        // about goes in the middle.
        let left = hasCounter
            ? 0.355 * width - backdrop.clerkX * scale.photo.width
            : 0.5 * width - backdrop.focus.x * scale.photo.width
        self.photo = CGRect(
            origin: CGPoint(
                x: max(width - scale.photo.width, min(0, left)).rounded(.down),
                y: top.rounded(.down)
            ),
            size: scale.photo
        )
        guard let edge = backdrop.counterEdge, scale.figure >= 100 else {
            self.figure = nil
            return
        }
        let height = scale.figure * Self.aspect
        self.figure = CGRect(
            x: self.photo.minX + backdrop.clerkX * scale.photo.width - scale.figure / 2,
            y: self.photo.minY + edge * scale.photo.height - height,
            width: scale.figure,
            height: height
        )
    }
}
