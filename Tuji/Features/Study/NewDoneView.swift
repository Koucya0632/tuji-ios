// Completion celebration shown after Step 3 wraps. Lists the words
// learned this session and a 完成 CTA back to the previous screen.
//
// Studying is the check-in, so this is one of the two places (with
// CompleteView) where 今天已打卡 gets said — see SessionCheckInCard.

import SwiftUI

struct NewDoneView: View {
    let coord: NewFlowCoordinator
    let queue: [StudyQueueItem]
    /// Whether the finish's refresh has landed; the check-in line waits for it.
    var refreshed = false
    let onFinish: () -> Void

    @Environment(SettingsStore.self) private var settings
    /// 故事推薦, once it is known a story can be started now; nil hides it.
    @State private var storyOffer: StorySuggestion.Offer?

    var body: some View {
        ScrollView {
            VStack(spacing: Space.s4) {
                self.hero
                SessionCheckInCard(refreshed: self.refreshed)
                    .padding(.horizontal, Space.s4)
                UnsyncedAnswersNotice(unsyncedCount: self.coord.writes.parkedCount)
                    .padding(.horizontal, Space.s4)
                if let storyOffer {
                    StorySuggestionRow(offer: storyOffer, words: self.queue.map(\.word))
                }
                StudyWordGrid(items: self.queue, mistakeCounts: self.coord.mistakeCounts)
            }
            .padding(.bottom, Space.s5)
        }
        .safeAreaInset(edge: .bottom) {
            BBtn(
                title: "完成",
                bg: .tujiBrandPrimary,
                fg: .tujiInk,
                fullWidth: true,
                icon: "checkmark",
                action: self.onFinish
            )
            .padding(.horizontal, Space.s4)
            .padding(.bottom, Space.s3)
        }
        // A round of new words counts toward "has used the app for a while",
        // but the ask itself waits for a review round (CompleteView).
        .task { AppStoreRatingRecord.shared.countRound() }
        .task {
            self.storyOffer = await StorySuggestion.offer(
                order: self.queue.map(\.word.id),
                misses: self.coord.mistakeCounts,
                uiLanguage: UILanguage(code: self.settings.uiLang).rawValue
            )
        }
    }

    private var hero: some View {
        MascotCelebrationCard(title: "這節學了 \(self.queue.count) 個新字") {
            Text("它們已加入你的圖鑑")
                .font(.tujiBodySm)
                .foregroundStyle(.tujiPaper.opacity(0.7))
        }
        .padding(.top, Space.s5)
    }
}

/// Shown on both completion screens (new-word and review) when some SRS
/// ratings couldn't be sent and were parked in the durable outbox (offline /
/// server down). They replay automatically on the next launch/foreground, so
/// this is reassurance, not an error. Hidden when `count` is 0.
struct UnsyncedAnswersNotice: View {
    let unsyncedCount: Int

    var body: some View {
        if self.unsyncedCount > 0 {
            HStack(spacing: Space.s2) {
                Image(systemName: "icloud.slash")
                    .foregroundStyle(.tujiAlert)
                Text("有 \(self.unsyncedCount) 筆評分還沒送出，已排入待同步，連上網路後會自動補送。")
                    .font(.tujiLabel)
                    .foregroundStyle(.tujiInk2)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(Space.s3)
            .background(.tujiAlert.opacity(0.12), in: .rect(cornerRadius: Radius.r0))
        }
    }
}

/// Two-column word grid shown on the study-complete screens (new-word and
/// review), so both celebrate the session's words with the same tile style.
struct StudyWordGrid: View {
    let items: [StudyQueueItem]
    /// Session mistakes by word id; words with retries get a 答錯 badge so
    /// the recap points at what to watch. Empty (the default) shows none.
    var mistakeCounts: [String: Int] = [:]

    @Environment(SettingsStore.self) private var settings

    var body: some View {
        LazyVGrid(
            columns: [
                GridItem(.flexible(), spacing: Space.s2),
                GridItem(.flexible(), spacing: Space.s2)
            ],
            spacing: Space.s4
        ) {
            ForEach(self.items) { item in
                self.tile(for: item)
            }
        }
        .padding(.horizontal, Space.s4)
    }

    /// No card and no border (D.2). The tile used to be a bordered white box
    /// around a white-backdrop cut-out — two nested rectangles, both lighter
    /// than the page, framing a picture that was already the only thing there.
    /// The `tujiPaper2` square is the container now, and the picture multiplies
    /// into it, so what you see is the object and its name.
    private func tile(for item: StudyQueueItem) -> some View {
        VStack(alignment: .leading, spacing: 0) {
            Color.tujiPaper2
                .aspectRatio(1, contentMode: .fit)
                .overlay {
                    WordPicture(url: item.word.imageURL, kind: item.word.imageKind)
                }
                .clipped()

            Text(item.word.word)
                .font(.tujiH3)
                .foregroundStyle(.tujiInk)
                .lineLimit(1)
                .padding(.top, Space.s2)
            if let wrongs = self.mistakeCounts[item.word.id], wrongs > 0 {
                TujiStatusEdgeLabel(text: Text("答錯 \(wrongs) 次"), edge: .tujiAlert)
                    .padding(.top, Space.s1)
            } else if self.settings.current.showZh {
                Text(item.word.chinese)
                    .font(.tujiBodySm)
                    .foregroundStyle(.tujiInk3)
                    .lineLimit(1)
                    .padding(.top, 2)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
    }
}
