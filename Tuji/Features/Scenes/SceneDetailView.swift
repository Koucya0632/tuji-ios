// One 場面's page: its photo, one black box with the way in, then 進店前看一眼
// on paper. It reads only files on the phone, so it works offline and before
// any practice. Opening it fetches a downloaded 場面's clips and photos, on any
// network; until they are all here the lines open without sound and the button
// says how far it has got.

import SwiftUI

struct SceneDetailView: View {
    let sceneId: SceneID
    let user: SessionUser?
    /// Nil reads `SceneLibrary`, so a newer version shows once it is all here.
    var catalog: SceneCatalog?

    @Environment(SettingsStore.self) private var settings
    @Environment(NetworkMonitor.self) private var network
    @Environment(\.dismiss) private var dismiss
    @Environment(\.presentPaywall) private var presentPaywall
    private let store = SceneProgressStore.shared
    @State private var glossed: GlossToken?
    @State private var cover = Cover.photo
    @State private var boxHeight: CGFloat = 0

    /// What is at the top as the words come up over the photo.
    private enum Cover {
        case photo
        /// The black box has reached the ←: the bar beside it closes.
        case bar
        /// The name has gone under it and comes back in the bar.
        case name
    }

    /// The bar beside the ←: 16 over it, 8 under.
    private static let bar: CGFloat = 68

    var body: some View {
        GeometryReader { geo in
            ZStack(alignment: .topLeading) {
                if let scene = (self.catalog ?? SceneLibrary.shared.catalog).scene(self.sceneId) {
                    let photo = self.photoHeight(scene, page: geo.size.height)
                    self.door(scene, width: geo.size.width, height: photo)
                    self.words(scene, under: photo, page: geo.size.height)
                    self.top(scene.title.resolved(self.language), cover: self.cover, status: geo.safeAreaInsets.top)
                } else {
                    self.top("", cover: .bar, status: geo.safeAreaInsets.top)
                }
            }
        }
        .background(.tujiPaper)
        .glossSheet(self.$glossed)
        .inkStatusBar()
        .navigationTitle("場面練習")
        .toolbar(.hidden, for: .navigationBar)
        .task {
            if let user { self.store.use(account: user.id) }
        }
        // Again when the network comes back, for one that could not start.
        .task(id: self.network.isConnected) { await self.fetch() }
        .onDisappear { SpeechService.shared.stop() }
    }

    private var language: UILanguage {
        self.settings.current.uiLanguage
    }

    private func fetch() async {
        let tier = LiveEffectiveEntitlement.shared.tier
        guard let scene = SceneLibrary.shared.catalog.scene(self.sceneId), scene.canPractise(tier) else { return }
        await SceneLibrary.shared.open(self.sceneId, tier: tier)
    }

    /// The photo, with its files on the phone.
    private func photoName(_ scene: PracticeScene) -> String? {
        scene.stage?.doorPhoto.flatMap { scene.media.image($0) == nil ? nil : $0 }
    }

    // MARK: - The photo

    /// It leaves the box, the walk and the first words of the page in view, and
    /// gives way when larger text makes the box taller. With no photo to come
    /// there is only the bar.
    private func photoHeight(_ scene: PracticeScene, page: CGFloat) -> CGFloat {
        let isComing = scene.stage != nil && scene.canPractise(LiveEffectiveEntitlement.shared.tier)
        guard isComing || self.photoName(scene) != nil else { return Self.bar }
        return max(160, min(page - 324, page - self.boxHeight))
    }

    @ViewBuilder
    private func door(_ scene: PracticeScene, width: CGFloat, height: CGFloat) -> some View {
        if let name = self.photoName(scene) {
            StagePhoto(
                place: StagePlace(name: name, media: scene.media, pose: .greet),
                layout: .door(scene.media.backdrop(name), width: width, height: height)
            )
            // Past the bottom the page bounces, and it would show there.
            .opacity(self.cover == .photo ? 1 : 0)
        } else {
            Color.tujiPaper3.frame(height: height)
        }
    }

    // MARK: - What scrolls over it

    private func words(_ scene: PracticeScene, under photo: CGFloat, page: CGFloat) -> some View {
        // A locked 場面's lines are what 永久會員 buys; reached anyway (a
        // downgrade, a link), the page is its photo and its box.
        let canPractise = scene.canPractise(LiveEffectiveEntitlement.shared.tier)
        return ScrollView {
            VStack(spacing: 0) {
                self.box(scene, canPractise: canPractise)
                    .onGeometryChange(for: CGFloat.self) { $0.size.height } action: { self.boxHeight = $0 }
                VStack(spacing: 0) {
                    if self.user != nil, scene.media.isReady {
                        SceneWalkSlot(scene: scene, page: .detail)
                    }
                    if canPractise {
                        SceneLookList(scene: scene, glossed: self.$glossed)
                    }
                }
                .frame(maxWidth: .infinity)
                // Tall enough that the box can always go wholly under the bar.
                .frame(
                    minHeight: canPractise ? page - Self.bar : max(0, page - photo - self.boxHeight),
                    alignment: .top
                )
                .background(.tujiPaper)
            }
            .padding(.top, photo)
        }
        .scrollBounceBehavior(.basedOnSize)
        .onScrollGeometryChange(for: Cover.self) { scroll in
            let over = scroll.contentOffset.y + scroll.contentInsets.top - (photo - Self.bar)
            return over < 0 ? .photo : over < 56 ? .bar : .name
        } action: { _, cover in
            self.cover = cover
        }
    }

    private func top(_ title: String, cover: Cover, status: CGFloat) -> some View {
        HStack(spacing: Space.s2) {
            StageCornerButton(systemName: "arrow.left", label: "返回") { self.dismiss() }
            Text(verbatim: title)
                .font(.tujiH3)
                .foregroundStyle(.tujiPaper)
                .lineLimit(1)
                .opacity(cover == .name ? 1 : 0)
                .animation(Motion.ease(Motion.d1), value: cover)
                .accessibilityHidden(cover != .name)
            Spacer(minLength: 0)
        }
        .padding(.horizontal, Space.s4)
        .padding(.top, Space.s3)
        .frame(height: Self.bar, alignment: .top)
        .background { Color.tujiInk.opacity(cover == .photo ? 0 : 1) }
        .background(alignment: .top) { Color.tujiInk.frame(height: status).offset(y: -status) }
    }

    // MARK: - The box

    /// Its name, one line on where you are with it, and the way in.
    private func box(_ scene: PracticeScene, canPractise: Bool) -> some View {
        let today = LocalDay(Date(), calendar: .current)
        let status = ScenePractice.status(scene, book: self.store.book, today: today)
        return VStack(alignment: .leading, spacing: 0) {
            Text(verbatim: scene.title.resolved(self.language))
                .font(.scene(30))
                .foregroundStyle(.tujiPaper)
                .accessibilityAddTraits(.isHeader)
            HStack(spacing: Space.s3) {
                self.standing(scene, status: status, canPractise: canPractise)
                    .font(.tujiBodySm)
                    .foregroundStyle(.tujiPaper3)
                    .frame(maxWidth: .infinity, alignment: .leading)
                if self.user != nil, canPractise, scene.media.isReady, status != .notStarted {
                    self.otherTrips(scene)
                }
            }
            .frame(minHeight: 44)
            .padding(.top, -4)
            .padding(.bottom, 6)
            if self.user != nil {
                self.wayIn(scene, status: status, canPractise: canPractise)
            }
        }
        .padding(.top, 20)
        .padding(.horizontal, Space.s4)
        .padding(.bottom, Space.s4)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.tujiInk)
    }

    private func standing(_ scene: PracticeScene, status: SceneStatus, canPractise: Bool) -> Text {
        guard canPractise else { return Text("這個場面需要永久會員。") }
        return switch status {
        case .notStarted: Text(verbatim: scene.summary.resolved(self.language))
        case .inProgress: Text("練到第 \(scene.resumeNumber(in: self.store.book)) 句")
        case .reviewDue: Text("今天複習")
        case let .reviewLater(due): Text(due.reviewLabel())
        case .complete: Text("複習完了")
        }
    }

    /// The trips practised only when chosen, once the usual one is under way.
    private func otherTrips(_ scene: PracticeScene) -> some View {
        let trips = scene.stage?.routes.filter(\.isOptional) ?? []
        return VStack(alignment: .trailing, spacing: 0) {
            ForEach(trips) { trip in
                let title = trip.title.resolved(self.language)
                NavigationLink(value: NavRoute.scenePractice(id: scene.id, route: trip.id)) {
                    HStack(spacing: Space.s1) {
                        if trips.count == 1 { Text("另一趟") } else { Text(verbatim: title) }
                        Image(systemName: "chevron.right").font(.tujiIcon(12, weight: .bold))
                    }
                    .font(.tujiBodySm(.strong))
                    .foregroundStyle(.tujiPaper)
                    .frame(minHeight: 44)
                    .contentShape(.rect)
                }
                .buttonStyle(.plain)
                .accessibilityLabel(Text("另一趟：\(title)"))
            }
        }
    }

    // MARK: - The way in

    @ViewBuilder
    private func wayIn(_ scene: PracticeScene, status: SceneStatus, canPractise: Bool) -> some View {
        if canPractise {
            switch SceneDownloadLook.call(SceneLibrary.shared.download(of: scene)) {
            case .practise:
                NavigationLink(value: NavRoute.scenePractice(id: scene.id, route: nil)) {
                    self.call(status.startTitle) { self.callTrailing(scene, status: status) }
                }
                .buttonStyle(.plain)
            case let .busy(percent):
                self.call("下載中 \(percent)%") {}
                    .opacity(0.6)
                    .accessibilityAddTraits(.updatesFrequently)
            case .retry:
                Button { Task { await self.fetch() } } label: { self.call("沒下載完，再試一次") {} }
                    .buttonStyle(.plain)
            case .offline:
                self.call("沒有網路，還不能下載") {}
                    .opacity(0.6)
            }
        } else {
            Button { self.presentPaywall() } label: { self.call("看永久會員方案") {} }
                .buttonStyle(.plain)
        }
    }

    @ViewBuilder
    private func callTrailing(_ scene: PracticeScene, status: SceneStatus) -> some View {
        switch status {
        case .inProgress: Text("第 \(scene.resumeNumber(in: self.store.book)) 句")
        case let .reviewDue(count): Text("\(count) 句")
        case .notStarted: Text("約 \(scene.minutes) 分鐘")
        case .reviewLater, .complete: Image(systemName: "arrow.right").font(.tujiIcon(18, weight: .semibold))
        }
    }

    private func call(_ title: LocalizedStringKey, @ViewBuilder trailing: () -> some View) -> some View {
        HStack(spacing: Space.s2) {
            Text(title)
                .font(.tujiH3)
                .frame(maxWidth: .infinity, alignment: .leading)
            trailing()
                .font(.tujiBodySm(.strong))
        }
        .foregroundStyle(.tujiInk)
        .padding(.vertical, Space.s2)
        .padding(.horizontal, 20)
        .frame(minHeight: 56)
        .background(.tujiCurrent)
        .contentShape(.rect)
    }
}
