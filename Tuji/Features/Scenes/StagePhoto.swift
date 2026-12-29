// A place, Moira behind its counter and what stands on it, drawn where
// `StageLayout` puts them. One photo from the page at the door to the goodbye.

import SwiftUI

/// A place, and what is going on in it.
struct StagePlace: Equatable {
    /// The photo's asset name.
    let name: String
    let media: SceneMedia
    /// Nobody is drawn where there is no counter to stand behind.
    var pose: StoryStagePresentation.Action
    /// On the counter, each in the photo's next place for one.
    var props: [String] = []
    /// Props the clerk has taken away. They keep their places.
    var away: Set<String> = []
}

struct StagePhoto: View {
    let place: StagePlace
    let layout: StageLayout

    @Environment(SettingsStore.self) private var settings
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    private var backdrop: StageBackdrop {
        self.place.media.backdrop(self.place.name)
    }

    var body: some View {
        // Over a clear ground, so a photo wider than the screen does not make
        // the page as wide as itself.
        Color.clear
            .overlay(alignment: .topLeading) {
                ZStack(alignment: .topLeading) {
                    self.photo
                    if let figure = self.layout.figure {
                        StageClerkView(pose: self.place.pose, figure: figure)
                        if !self.backdrop.front.isEmpty {
                            self.photo.mask(alignment: .topLeading) {
                                StageOutline(points: self.backdrop.front)
                                    .frame(width: self.layout.photo.width, height: self.layout.photo.height)
                                    .offset(x: self.layout.photo.minX, y: self.layout.photo.minY)
                            }
                        }
                    }
                    ForEach(Array(self.place.props.enumerated()), id: \.element) { index, name in
                        self.prop(name, at: index)
                    }
                }
            }
            .clipped()
            .animation(Motion.ease(Motion.d2, reduceMotion: self.reduceMotion), value: self.place)
            .allowsHitTesting(false)
    }

    private var photo: some View {
        Image(uiImage: self.place.media.image(self.place.name) ?? UIImage())
            .resizable()
            .frame(width: self.layout.photo.width, height: self.layout.photo.height)
            .offset(x: self.layout.photo.minX, y: self.layout.photo.minY)
            .accessibilityHidden(true)
    }

    private func prop(_ name: String, at index: Int) -> some View {
        let spots = self.backdrop.spots
        let spot = self.layout.point(spots.isEmpty ? UnitPoint(x: 0.5, y: 0.8) : spots[min(index, spots.count - 1)])
        let width = self.backdrop.propWidth * self.layout.photo.width
        let isAway = self.place.away.contains(name)
        return Image(uiImage: self.place.media.image(name) ?? UIImage())
            .resizable()
            .scaledToFit()
            .frame(width: width)
            // Taken back over the counter, or handed across it.
            .scaleEffect(isAway ? 0.6 : 1)
            .opacity(isAway ? 0 : 1)
            .position(x: spot.x, y: spot.y - (isAway ? width * 0.5 : 0))
            .transition(.scale(scale: 0.6).combined(with: .opacity))
            .accessibilityLabel(self.place.media.propLabel(name, self.settings.current.uiLanguage))
            .accessibilityHidden(isAway)
    }
}

/// The black square in the corner of a photo: ← or ✕.
struct StageCornerButton: View {
    let systemName: String
    let label: LocalizedStringKey
    let action: () -> Void

    var body: some View {
        Button(action: self.action) {
            Image(systemName: self.systemName)
                .font(.tujiIcon(17, weight: .semibold))
                .foregroundStyle(.tujiPaper)
                .frame(width: 44, height: 44)
                .background(.tujiInk)
                .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(Text(self.label))
    }
}

/// The names VoiceOver reads for the props on the counter.
enum StageProp {
    private static let labels: [String: LocalizedStringKey] = [
        "prop-bento": "便當",
        "prop-utensils": "餐具",
        "prop-bag": "購物袋",
        "prop-loyalty-card": "集點卡",
        "prop-credit-card": "信用卡",
        "prop-receipt": "收據",
        "prop-menu": "菜單",
        "prop-bill": "帳單"
    ]

    static func label(_ asset: String) -> LocalizedStringKey {
        self.labels[asset] ?? "道具"
    }
}
