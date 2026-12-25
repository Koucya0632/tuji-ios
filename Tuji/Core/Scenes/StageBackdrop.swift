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
    /// Where they stand, across the photo: clear of what is on the counter.
    var clerkX: CGFloat = 0.4
    /// The outline of what stands on the counter in front of them (a till, a
    /// scanner), drawn over them. Empty: nothing does.
    var front: [UnitPoint] = []

    /// The lowest point of what stands on the counter.
    func lowest(props: Int, card: Bool) -> CGFloat {
        let places = self.spots.prefix(props).map { $0.y + self.propWidth * 0.27 }
        return max(
            (self.counterEdge ?? 0) + 0.1,
            places.max() ?? 0,
            card ? self.slipSpot.y + 0.1 : 0
        )
    }

    /// Where the slip lies with someone behind the counter: on it, not over them.
    var slipSpot: UnitPoint {
        UnitPoint(x: self.cardSpot.x, y: max(self.cardSpot.y, (self.counterEdge ?? 0) + 0.11))
    }

    static func named(_ name: String) -> StageBackdrop {
        self.table[name] ?? StageBackdrop(focus: .center, spots: [UnitPoint(x: 0.5, y: 0.8)], propWidth: 0.25)
    }

    /// Wave 2 photos: the focus is the counter or machine the scene happens
    /// at, and the card sits where the materials table puts it.
    private static func counter(
        _ x: CGFloat,
        _ y: CGFloat,
        edge: CGFloat? = nil,
        clerk: CGFloat = 0.4
    )
        -> StageBackdrop
    {
        StageBackdrop(
            focus: UnitPoint(x: x, y: y - 0.06),
            spots: [UnitPoint(x: x, y: y)],
            propWidth: 0.24,
            cardSpot: UnitPoint(x: x, y: y),
            counterEdge: edge,
            clerkX: clerk
        )
    }

    /// The scanner, the screen and the counter they stand on.
    private static let konbiniFront: [UnitPoint] = [
        (0, 0.558), (0.269, 0.558), (0.266, 0.482), (0.23, 0.473), (0.214, 0.455), (0.225, 0.426), (0.26, 0.413),
        (0.32, 0.412), (0.35, 0.43), (0.356, 0.45), (0.345, 0.47), (0.333, 0.482), (0.338, 0.558), (0.698, 0.558),
        (0.702, 0.518), (0.628, 0.516), (0.608, 0.498), (0.582, 0.25), (0.593, 0.24), (1, 0.24), (1, 1), (0, 1)
    ].map { UnitPoint(x: $0.0, y: $0.1) }

    private static let table: [String: StageBackdrop] = [
        "bg-konbini-register": StageBackdrop(
            focus: UnitPoint(x: 0.5, y: 0.66),
            spots: [UnitPoint(x: 0.43, y: 0.7), UnitPoint(x: 0.8, y: 0.67), UnitPoint(x: 0.17, y: 0.7)],
            propWidth: 0.28,
            counterEdge: 0.558,
            front: konbiniFront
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
        "scene-bg-hotel-check-in": counter(0.53, 0.58, edge: 0.485),
        "scene-bg-taxi": counter(0.5, 0.78),
        "scene-bg-fast-food": counter(0.72, 0.75),
        "scene-bg-ryokan": counter(0.52, 0.67, edge: 0.58),
        "scene-bg-cafe": counter(0.5, 0.68, edge: 0.46, clerk: 0.62),
        "scene-bg-izakaya": counter(0.49, 0.68, edge: 0.47),
        "scene-bg-conveyor-sushi": counter(0.48, 0.72, edge: 0.6, clerk: 0.58),
        "scene-bg-station-ticket-office": counter(0.49, 0.63, edge: 0.54),
        "scene-bg-airport-check-in": counter(0.49, 0.7, edge: 0.465),
        "scene-bg-car-rental": counter(0.49, 0.62, edge: 0.65),
        "scene-bg-drugstore-checkout": counter(0.49, 0.68, edge: 0.52),
        "scene-bg-clothing-store": counter(0.54, 0.73),
        "scene-bg-electronics-store": counter(0.47, 0.69, edge: 0.56),
        "scene-bg-department-tax-refund": counter(0.5, 0.72, edge: 0.53),
        "scene-bg-post-office": counter(0.58, 0.7, edge: 0.557, clerk: 0.42),
        "scene-bg-hair-salon": counter(0.49, 0.69, edge: 0.595),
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
        case focus, spots, propWidth, cardSpot, counterEdge, clerkX, front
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
        self.clerkX = try c.decodeIfPresent(CGFloat.self, forKey: .clerkX) ?? 0.4
        self.front = try c.decodeIfPresent([[CGFloat]].self, forKey: .front)?.map { try point($0, .front) } ?? []
    }
}
