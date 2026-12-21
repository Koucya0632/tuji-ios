// 場面走一遍's entry: the row on a 場面's 完成頁 and 場面頁 that asks 「要不要跟
// Moira 走一遍？」 (docs/SCENE_WALKTHROUGH_DESIGN.md §5 in the parent repo).
//
// Like 故事推薦 it is there only when a walk can be started now: the offer was
// read this launch and its balance covers the dearest reply. Nobody is sent to
// 付費頁 from here; an account without points sees nothing. The 場面頁 asks for
// one finished practice first, so the row is not the first thing a new scene
// shows.

import SwiftUI

/// Where a walk is opened from: a 場面's entry, or one the person already has.
enum SceneWalkOpen: Hashable {
    case scene(SceneID, entry: SceneWalkEntry)
    case saved(walkId: String)
}

enum SceneWalkOffer {
    /// Who Moira plays: the first speaker of a 問句's lines that is not a
    /// screen or the register. The server's `partnerOf` reads the same way.
    /// This bundle's speakers are the clerk and counter staff, so the other
    /// partners the server knows (customer, manager) cannot come from here.
    static func partner(of scene: PracticeScene) -> WalkPartner? {
        guard !scene.hasUnsupportedWalkSpeaker else { return nil }
        for question in scene.questions {
            for phrasing in question.phrasings {
                switch phrasing.speaker {
                case .screen, .register, .lifeguard, .customer, .manager, .supervisor, .guest, .tutor,
                     .headTenant, .coworker, .stationStaff, .driver, .announcement, .teacher, .seniorColleague: continue
                case .staff: return .staff
                case .clerk: return .clerk
                }
            }
        }
        return .clerk
    }

    /// Whether the row is there. The offer must have been read this launch
    /// (one kept from an earlier launch may be another account's balance), cover
    /// the dearest reply, and the account must be able to practise the 場面.
    /// The 場面 must be in Japan, where the walk's partner and prices are set,
    /// and on the phone, since the walk shows its photos. The 場面頁 also wants
    /// one finished practice.
    static func canOffer(
        _ entry: AssistantOfferCache<TopicChatOffer>.Entry?,
        scene: PracticeScene,
        hasLifetime: Bool,
        on page: SceneWalkEntry,
        finished: Set<SceneID>
    )
        -> Bool
    {
        guard let entry, entry.current, self.coversAReply(entry.offer) else { return false }
        guard scene.destination == .japan, scene.media.isReady, !scene.hasUnsupportedWalkSpeaker else { return false }
        if scene.access == .lifetime, !hasLifetime { return false }
        if page == .detail, !finished.contains(scene.id) { return false }
        return true
    }

    /// The balance covers the dearest reply. A walk is offered only then: its
    /// start costs nothing, so without this the first answer would be the one
    /// to say 點數不夠了.
    static func coversAReply(_ offer: TopicChatOffer) -> Bool {
        offer.available >= offer.maxPoints
    }

    /// Whether the account counts as 永久會員 for a walk. Only `.lifetime`: the
    /// server checks a lifetime purchase, which a legacy `.pro` does not have,
    /// though `.pro` can practise the 場面 itself.
    static func hasLifetime(_ tier: MembershipTier) -> Bool {
        tier == .lifetime
    }

    /// 「她演店員」 in the interface language, `partner` being 店員／職員／客人／主管.
    static func partnerName(_ partner: WalkPartner, lang: String = "zh-Hant") -> String {
        switch partner {
        case .clerk: tujiLocalized("店員", lang: lang)
        case .staff: tujiLocalized("職員", lang: lang)
        case .customer: tujiLocalized("客人", lang: lang)
        case .manager: tujiLocalized("主管", lang: lang)
        }
    }

    /// The row's second line, 「她演店員，換個問法問你 · 每回 1–5 點」. The price
    /// and the dot before it never break apart (see `StorySuggestion.detail`).
    static func detail(partner: String, minPoints: Int, maxPoints: Int, lang: String = "zh-Hant") -> String {
        StorySuggestion.detail(
            words: tujiLocalized("她演\(partner)，換個問法問你", lang: lang),
            price: tujiLocalized("每回 \(minPoints)–\(maxPoints) 點", lang: lang)
        )
    }
}

/// The offer 走一遍 reads, kept like 助手's: one read per launch, the list
/// endpoint's `offer` filling it.
@MainActor
enum SceneWalkOfferCache {
    static let shared = AssistantOfferCache<TopicChatOffer>(defaultsKey: "tuji.sceneWalk.offer.v1")

    static func prefetch(uiLanguage: String, repository: SceneWalking = LiveSceneWalkRepository()) async {
        await self.shared.prefetch(owner: AuthService.shared.uid) {
            try await repository.list(uiLanguage: uiLanguage).offer
        }
    }
}

/// The frame of a row that says where the page goes next: a question, a line
/// under it, an arrow, all on the current colour's tint.
///
/// It is where the page goes next, so it sits on the tint. A plain row between
/// two rules read as part of the list above it and was passed over (2026-12-04).
struct NextStepRow: View {
    let title: LocalizedStringKey
    let detail: String
    let action: () -> Void

    var body: some View {
        Button(action: self.action) {
            HStack(spacing: Space.s3) {
                VStack(alignment: .leading, spacing: 2) {
                    Text(self.title)
                        .font(.tujiH3)
                        .foregroundStyle(.tujiInk)
                        .multilineTextAlignment(.leading)
                    Text(verbatim: self.detail)
                        .font(.tujiBodySm)
                        .foregroundStyle(.tujiInk2)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                }
                // The text takes the width up to the arrow. A spacer here took
                // half of it, and the line wrapped well short of the arrow.
                .frame(maxWidth: .infinity, alignment: .leading)
                Image(systemName: "arrow.right")
                    .font(.tujiIcon(13, weight: .semibold))
                    .foregroundStyle(.tujiPaper)
                    .frame(width: 28, height: 28)
                    .background(.tujiInk, in: .circle)
                    .accessibilityHidden(true)
            }
            .padding(.horizontal, Space.s4)
            .padding(.vertical, Space.s3)
            .frame(maxWidth: .infinity, minHeight: 64, alignment: .leading)
            .background(Color.tujiCurrent.opacity(0.2))
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
    }
}

/// The row. Its tap is the page's own: the 完成頁 swaps itself for the walk,
/// the 場面頁 pushes it.
struct SceneWalkRow: View {
    let scene: PracticeScene
    let offer: TopicChatOffer
    let page: SceneWalkEntry

    @Environment(SettingsStore.self) private var settings
    @Environment(TabNavigator.self) private var navigator
    /// One `shown` per appearance of the row, not one per scroll past it.
    @State private var reported = false

    private func detail(partner: WalkPartner) -> String {
        let lang = self.settings.uiLang
        return SceneWalkOffer.detail(
            partner: SceneWalkOffer.partnerName(partner, lang: lang),
            minPoints: self.offer.minPoints,
            maxPoints: self.offer.maxPoints,
            lang: lang
        )
    }

    var body: some View {
        if let partner = SceneWalkOffer.partner(of: self.scene) {
            NextStepRow(title: "要不要跟 Moira 走一遍？", detail: self.detail(partner: partner)) {
                self.tapped()
            }
            .accessibilityIdentifier("scene.walkRow")
            .onAppear {
                guard !self.reported else { return }
                self.reported = true
                let event: AnalyticsEvent = self.page == .done ? .sceneWalkDoneShown : .sceneWalkDetailShown
                AnalyticsService.shared.track(event, category: self.scene.id.rawValue)
            }
        }
    }

    private func tapped() {
        let open = NavRoute.sceneWalk(.scene(self.scene.id, entry: self.page))
        switch self.page {
        case .done:
            AnalyticsService.shared.track(.sceneWalkDoneTapped, category: self.scene.id.rawValue)
            // The walk takes the practice's place, so back goes to the 場面頁 —
            // put under it when the practice was not opened from there (the tour).
            self.navigator.replaceTop(with: open, over: .sceneDetail(id: self.scene.id))
        case .detail, .again:
            AnalyticsService.shared.track(.sceneWalkDetailTapped, category: self.scene.id.rawValue)
            self.navigator.push(open)
        }
    }
}

/// Where a page puts the row: reads the offer, then shows the row or nothing.
struct SceneWalkSlot: View {
    let scene: PracticeScene
    let page: SceneWalkEntry

    @Environment(SettingsStore.self) private var settings
    @State private var entry: AssistantOfferCache<TopicChatOffer>.Entry?

    private var hasLifetime: Bool {
        SceneWalkOffer.hasLifetime(LiveEffectiveEntitlement.shared.tier)
    }

    var body: some View {
        // A VStack, not a Group: a Group with nothing in it runs no `.task`, so
        // the offer the row waits for would never be read.
        VStack(spacing: 0) {
            if let entry, SceneWalkOffer.canOffer(
                entry, scene: self.scene, hasLifetime: self.hasLifetime,
                on: self.page, finished: SceneProgressStore.shared.book.finishedScenes
            ) {
                SceneWalkRow(scene: self.scene, offer: entry.offer, page: self.page)
            }
        }
        .task(id: SceneWalkOfferCache.shared.revision) {
            let language = UILanguage(code: self.settings.uiLang).rawValue
            await SceneWalkOfferCache.prefetch(uiLanguage: language)
            self.entry = AuthService.shared.uid.flatMap { SceneWalkOfferCache.shared.entry(owner: $0) }
        }
    }
}
