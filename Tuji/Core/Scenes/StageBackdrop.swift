// Where things are in a 場面's background photos. The photos the app ships with
// are measured here; one that came with a published 場面 brings its own places.

import SwiftUI

/// Where things are in one background photo, as fractions of its size.
nonisolated struct StageBackdrop: Hashable {
    /// The point kept in view when the photo is cropped.
    let focus: UnitPoint
    /// Where props stand, in order: the first prop takes the first spot.
    let spots: [UnitPoint]
    /// A prop's width as a fraction of the photo's width.
    let propWidth: CGFloat
    /// Where a paper slip (`StageCard`) sits.
    var cardSpot = UnitPoint(x: 0.5, y: 0.72)

    /// The line, as a fraction of the photo's height, where the counter's
    /// back edge meets what is behind it. Someone standing behind the counter
    /// shows above it and is hidden below it. nil: no counter to stand behind
    /// (a kiosk, a table), so nobody is cropped.
    var counterEdge: CGFloat?

    static func named(_ name: String) -> StageBackdrop {
        self.table[name] ?? StageBackdrop(focus: .center, spots: [UnitPoint(x: 0.5, y: 0.8)], propWidth: 0.25)
    }

    /// Wave 2 photos: the focus is the counter or machine the scene happens
    /// at, and the card sits where the materials table puts it.
    private static func counter(_ x: CGFloat, _ y: CGFloat, edge: CGFloat? = nil) -> StageBackdrop {
        StageBackdrop(
            focus: UnitPoint(x: x, y: y - 0.06),
            spots: [UnitPoint(x: x, y: y)],
            propWidth: 0.24,
            cardSpot: UnitPoint(x: x, y: y),
            counterEdge: edge
        )
    }

    private static let table: [String: StageBackdrop] = [
        "bg-konbini-register": StageBackdrop(
            focus: UnitPoint(x: 0.5, y: 0.66),
            spots: [UnitPoint(x: 0.43, y: 0.71), UnitPoint(x: 0.76, y: 0.8), UnitPoint(x: 0.17, y: 0.76)],
            propWidth: 0.28,
            counterEdge: 0.55
        ),
        "story-restaurant-dining": StageBackdrop(
            focus: UnitPoint(x: 0.74, y: 0.45),
            spots: [UnitPoint(x: 0.8, y: 0.425)],
            propWidth: 0.12
        ),
        "story-restaurant-checkout": StageBackdrop(
            focus: UnitPoint(x: 0.8, y: 0.45),
            spots: [UnitPoint(x: 0.86, y: 0.392)],
            propWidth: 0.075
        ),
        "scene-bg-ramen-shop": counter(0.68, 0.74),
        "scene-bg-hotel-check-in": counter(0.53, 0.58, edge: 0.46),
        "scene-bg-taxi": counter(0.5, 0.78),
        "scene-bg-fast-food": counter(0.72, 0.75),
        "scene-bg-ryokan": counter(0.52, 0.67, edge: 0.58),
        "scene-bg-cafe": counter(0.5, 0.68, edge: 0.46),
        "scene-bg-izakaya": counter(0.49, 0.68, edge: 0.47),
        "scene-bg-conveyor-sushi": counter(0.48, 0.72, edge: 0.6),
        "scene-bg-station-ticket-office": counter(0.49, 0.63, edge: 0.54),
        "scene-bg-airport-check-in": counter(0.49, 0.7, edge: 0.43),
        "scene-bg-car-rental": counter(0.49, 0.62, edge: 0.65),
        "scene-bg-drugstore-checkout": counter(0.49, 0.68, edge: 0.52),
        "scene-bg-clothing-store": counter(0.54, 0.73),
        "scene-bg-electronics-store": counter(0.47, 0.69, edge: 0.56),
        "scene-bg-department-tax-refund": counter(0.5, 0.72, edge: 0.53),
        "scene-bg-post-office": counter(0.58, 0.7, edge: 0.58),
        "scene-bg-hair-salon": counter(0.49, 0.69, edge: 0.65),
        "story-restaurant-entrance": StageBackdrop(
            focus: UnitPoint(x: 0.5, y: 0.45),
            spots: [UnitPoint(x: 0.83, y: 0.41)],
            propWidth: 0.1
        )
    ]
}

/// As `scenes/images/index.json` writes it: every point is `[x, y]`.
extension StageBackdrop: Decodable {
    private nonisolated enum CodingKeys: String, CodingKey {
        case focus, spots, propWidth, cardSpot, counterEdge
    }

    nonisolated init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        func point(_ pair: [CGFloat], _ key: CodingKeys) throws -> UnitPoint {
            guard pair.count == 2 else {
                throw DecodingError.dataCorruptedError(forKey: key, in: c, debugDescription: "a point is [x, y]")
            }
            return UnitPoint(x: pair[0], y: pair[1])
        }
        self.focus = try point(c.decode([CGFloat].self, forKey: .focus), .focus)
        self.spots = try c.decode([[CGFloat]].self, forKey: .spots).map { try point($0, .spots) }
        self.propWidth = try c.decode(CGFloat.self, forKey: .propWidth)
        if let card = try c.decodeIfPresent([CGFloat].self, forKey: .cardSpot) {
            self.cardSpot = try point(card, .cardSpot)
        }
        self.counterEdge = try c.decodeIfPresent(CGFloat.self, forKey: .counterEdge)
    }
}
