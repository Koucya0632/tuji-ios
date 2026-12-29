// The screen a visit happens on: one photo, what lies on the counter in front
// of the traveller, and every word in one black box under it.
//
// The box keeps room for its usual rows through the whole visit, so the photo
// has one place from the door to the goodbye. When a moment needs more words
// the box grows up over the photo; it never pushes it.

import SwiftUI

extension EnvironmentValues {
    /// An SE, or a larger phone with its display zoomed: everything on the
    /// counter sits a little closer.
    @Entry var stageIsShort = false
    /// The words have had to scroll: the box has no room to keep for what is
    /// not on show.
    @Entry var stageIsCrowded = false
}

/// Under the status bar, where the photo starts.
private nonisolated let stageSpace = "stage"

struct StageScreen<Counter: View, Words: View>: View {
    /// Nil on a 場面 with no photo.
    let place: StagePlace?
    /// What the traveller is here to do. The box keeps room for it.
    let intent: String
    /// Who is speaking, on the tab over the box.
    let tab: LocalizedStringKey?
    /// How far along the visit is, for the corner.
    let count: String?
    let closeLabel: LocalizedStringKey
    let onClose: () -> Void
    @ViewBuilder let counter: Counter
    @ViewBuilder let words: Words

    /// Where what lies on the counter starts, from the top of the photo's space.
    @State private var counterTop: CGFloat?

    var body: some View {
        GeometryReader { geo in
            let screen = StageLayout.Screen(
                size: CGSize(
                    width: geo.size.width,
                    height: geo.size.height + geo.safeAreaInsets.top + geo.safeAreaInsets.bottom
                ),
                top: geo.safeAreaInsets.top
            )
            // A phone with no home indicator still wants air under the words.
            let foot = max(0, Space.s3 - geo.safeAreaInsets.bottom)
            let corners = screen.isShort ? 12 : Space.s3
            StageColumn(head: corners + 44 + 12, edge: screen.isShort ? 23 : 27) {
                self.photo(screen)
                // Over a clear ground: with nothing on it, the counter still
                // has its place.
                Color.clear
                    .overlay(alignment: .bottom) {
                        self.counter
                            .padding(.horizontal, Space.s4)
                            .onGeometryChange(for: CGFloat.self) { $0.frame(in: .named(stageSpace)).minY } action: {
                                self.counterTop = $0
                            }
                    }
                    .accessibilityElement(children: .contain)
                self.inBox(foot: foot, isShort: screen.isShort) { self.ruler }
                    .hidden()
                    .accessibilityHidden(true)
                self.box(foot: foot, isShort: screen.isShort)
                    // The words come before what they are about.
                    .accessibilityElement(children: .contain)
                    .accessibilitySortPriority(1)
            }
            .coordinateSpace(.named(stageSpace))
            .overlay(alignment: .top) {
                self.corners
                    .padding(.horizontal, Space.s4)
                    .padding(.top, corners)
                    .accessibilityElement(children: .contain)
                    .accessibilitySortPriority(2)
            }
            .environment(\.stageIsShort, screen.isShort)
        }
        .background(.tujiInk)
    }

    @ViewBuilder
    private func photo(_ screen: StageLayout.Screen) -> some View {
        if let place {
            GeometryReader { space in
                let layout = StageLayout.counter(
                    place.media.backdrop(place.name),
                    on: screen,
                    words: screen.size.height - screen.top - space.size.height
                )
                StagePhoto(place: self.pointing(place, in: layout), layout: layout)
            }
        } else {
            Color.clear
        }
    }

    /// She points at a machine only with her whole paw in sight, or none of it.
    private func pointing(_ place: StagePlace, in layout: StageLayout) -> StagePlace {
        guard place.pose == .point, self.counterTop.map(layout.splitsPaw) ?? true else { return place }
        var place = place
        place.pose = .listen
        return place
    }

    private var corners: some View {
        HStack {
            StageCornerButton(systemName: "xmark", label: self.closeLabel, action: self.onClose)
            Spacer()
            if let count {
                Text(verbatim: count)
                    .font(.tujiLabel.monospacedDigit())
                    .foregroundStyle(.tujiPaper)
                    .padding(.horizontal, 12)
                    .frame(minHeight: 44)
                    .background(.tujiInk)
            }
        }
    }

    // MARK: - The box

    /// The rows it always has room for.
    private var ruler: some View {
        StageRows {
            Color.clear
        } doing: {
            EmptyView()
        } why: {
            StagePremise(intent: self.intent)
        }
    }

    private func inBox(foot: CGFloat, isShort: Bool, @ViewBuilder _ rows: () -> some View) -> some View {
        rows()
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(.top, isShort ? Space.s3 : Space.s4)
            .padding(.horizontal, Space.s4)
            .padding(.bottom, foot)
    }

    private func box(foot: CGFloat, isShort: Bool) -> some View {
        let words = self.inBox(foot: foot, isShort: isShort) { self.words }
        return ViewThatFits(in: .vertical) {
            words
            words.environment(\.stageIsCrowded, true)
            ScrollView { words }.scrollBounceBehavior(.basedOnSize)
                .environment(\.stageIsCrowded, true)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(.tujiInk)
        .overlay(alignment: .topLeading) {
            if let tab {
                Text(tab)
                    .font(.tujiLabel)
                    .foregroundStyle(.tujiInk)
                    .padding(.horizontal, 12)
                    .frame(minHeight: 30)
                    .background(.tujiPaper)
                    // Centred on the box's edge, half of it on the photo.
                    .fixedSize()
                    .frame(height: 0)
                    .padding(.leading, Space.s4)
            }
        }
    }
}

/// The photo, what lies on the counter, the ruler and the box, in that order.
/// The box stands on the bottom, as tall as the ruler or as its own words; the
/// photo ends where the ruler begins, and the counter where the box does.
private struct StageColumn: Layout {
    /// Kept clear at the top, for the buttons in the corners.
    let head: CGFloat
    /// Between what lies on the counter and the box.
    let edge: CGFloat

    func sizeThatFits(proposal: ProposedViewSize, subviews _: Subviews, cache _: inout ()) -> CGSize {
        proposal.replacingUnspecifiedDimensions()
    }

    func placeSubviews(in bounds: CGRect, proposal _: ProposedViewSize, subviews: Subviews, cache _: inout ()) {
        // Past this the words scroll, and the counter keeps the rest.
        let most = bounds.height * 0.55
        func height(_ view: LayoutSubview) -> CGFloat {
            min(most, view.sizeThatFits(ProposedViewSize(width: bounds.width, height: nil)).height)
        }
        func place(_ view: LayoutSubview, from top: CGFloat, to bottom: CGFloat) {
            view.place(
                at: CGPoint(x: bounds.minX, y: bounds.minY + top),
                proposal: ProposedViewSize(width: bounds.width, height: max(0, bottom - top))
            )
        }
        let resting = height(subviews[2])
        let box = max(resting, height(subviews[3]))
        place(subviews[0], from: 0, to: bounds.height - resting)
        place(subviews[1], from: self.head, to: bounds.height - box - self.edge)
        place(subviews[2], from: bounds.height - resting, to: bounds.height)
        place(subviews[3], from: bounds.height - box, to: bounds.height)
    }
}
