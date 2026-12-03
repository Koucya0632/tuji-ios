// 故事推薦 — the row on a 學新字 or 複習 完成頁 that takes this session's words
// into 情境故事 (docs/STORY_SUGGESTION_DECISIONS.md in the parent repo).
//
// It is there only when a story can be started now: the offer was read this
// launch and its balance covers what a story needs to start. Nobody is sent to
// 付費頁 from here. An account without points sees nothing, which is also how a
// free account starts seeing it once 試用點數 is switched on, with no release.
//
// Tapping it ends the session. 情境故事 takes the session's place
// (`SuggestedStoryAction`), so back goes where 完成 would have gone. The
// words are only picked in advance: the place, the situation and the
// difficulty are still the person's, and only the button that says what it
// costs spends anything.

import OSLog
import SwiftUI

enum StorySuggestion {
    /// What the row offers: the words it picked and the price range it says.
    struct Offer: Equatable {
        let wordIds: [String]
        let minPoints: Int
        let maxPoints: Int
    }

    /// Missed words first, most misses first and ties in session order, then
    /// the rest in session order, leaving out words a story cannot use. Fixed
    /// rather than random, so the same session always offers the same words.
    static func pick(
        order: [String],
        misses: [String: Int],
        usable: (String) -> Bool,
        limit: Int = StoryBuilderModel.maxItems
    )
        -> [String]
    {
        var seen = Set<String>()
        let session = order.filter { seen.insert($0).inserted && usable($0) }
        let position = Dictionary(uniqueKeysWithValues: session.enumerated().map { ($1, $0) })
        let missCount = { (id: String) in misses[id] ?? 0 }
        let missed = session.filter { missCount($0) > 0 }.sorted { lhs, rhs in
            missCount(lhs) != missCount(rhs)
                ? missCount(lhs) > missCount(rhs)
                : position[lhs, default: 0] < position[rhs, default: 0]
        }
        let rest = session.filter { missCount($0) == 0 }
        return Array((missed + rest).prefix(limit))
    }

    /// Whether a story can be started now, judged by the offer kept for this
    /// launch. One remembered from an earlier launch may be another account's
    /// balance, so it does not count.
    static func canStart(_ entry: StoryOfferCache.Entry?) -> Bool {
        guard let entry, entry.current else { return false }
        return entry.offer.available >= entry.offer.maxPoints
    }

    /// The row for a finished session, or nil when it should not be there.
    @MainActor
    static func offer(
        order: [String],
        misses: [String: Int],
        uiLanguage: String,
        cache: StoryOfferCache = .shared,
        repository: AssistantStoryWriting = LiveAssistantStoryRepository(),
        dictionary: LocalDictionaryReading = WordsStore.shared,
        isBlocked: @MainActor (String?) -> Bool = { BlockStore.shared.isBlocked($0) }
    ) async
        -> Offer?
    {
        await cache.prefetch(uiLanguage: uiLanguage, using: repository)
        guard let entry = cache.entry(uiLanguage: uiLanguage), self.canStart(entry) else { return nil }
        let usable = Set(StoryBuilderModel.candidates(in: dictionary.words, isBlocked: isBlocked).map(\.id))
        let ids = self.pick(order: order, misses: misses, usable: usable.contains)
        guard !ids.isEmpty else { return nil }
        return Offer(wordIds: ids, minPoints: entry.offer.minPoints, maxPoints: entry.offer.maxPoints)
    }
}

/// The row itself: the feature's name, the picked words, the price range.
///
/// A plain row between two rules: no cat, no card. It appears after every
/// finished session that qualifies, so it has to sit in the page like
/// the rest of the page rather than ask for attention.
struct StorySuggestionRow: View {
    let offer: StorySuggestion.Offer
    /// The session's words, to print the picked ones as they were studied.
    let words: [StudyQueueWord]

    @Environment(\.openSuggestedStory) private var openStory
    @Environment(SettingsStore.self) private var settings

    /// 頓號 between the words, a comma in an English interface. Not a catalogue
    /// entry: a key that is only punctuation cannot be one.
    private var headwords: String {
        let byId = Dictionary(self.words.map { ($0.id, $0.word) }, uniquingKeysWith: { first, _ in first })
        let separator = UILanguage(code: self.settings.uiLang) == .en ? ", " : "、"
        return self.offer.wordIds.compactMap { byId[$0] }.joined(separator: separator)
    }

    var body: some View {
        Button {
            self.openStory(self.offer.wordIds)
        } label: {
            HStack(spacing: Space.s3) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("情境故事")
                        .font(.tujiLabel)
                        .tracking(0.5)
                        .foregroundStyle(.tujiInk3)
                    Text(verbatim: self.headwords)
                        .font(.tujiH3)
                        .foregroundStyle(.tujiInk)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                }
                Spacer(minLength: Space.s2)
                Text(verbatim: tujiLocalized("\(self.offer.minPoints)–\(self.offer.maxPoints) 點"))
                    .font(.tujiBodySm)
                    .foregroundStyle(.tujiInk3)
                    .fixedSize()
                Image(systemName: "chevron.right")
                    .font(.tujiIcon(13, weight: .semibold))
                    .foregroundStyle(.tujiInk3)
                    .accessibilityHidden(true)
            }
            .padding(.horizontal, Space.s4)
            .padding(.vertical, Space.s3)
            .frame(maxWidth: .infinity, minHeight: 64, alignment: .leading)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .overlay(alignment: .top) { Rectangle().fill(.tujiRule).frame(height: Border.bw1) }
        .overlay(alignment: .bottom) { Rectangle().fill(.tujiRule).frame(height: Border.bw1) }
        .accessibilityIdentifier("study.storySuggestion")
    }
}

/// 故事推薦's tap: 情境故事 takes the finished session's place with `picked`
/// already chosen, so back from it goes where 完成 would have gone.
///
/// The study launcher answers it, because the session is the launcher's own
/// destination, not an element of the tab's path. Swapping the launcher's route
/// on the path for 情境故事 instead did not hold: on the simulator the story
/// never showed and the tap landed on 今天.
struct SuggestedStoryAction {
    let run: @MainActor ([String]) -> Void

    @MainActor
    func callAsFunction(_ picked: [String]) {
        self.run(picked)
    }
}

extension EnvironmentValues {
    /// No launcher above: a summary shown on its own (a preview). Logged, not
    /// silent, so a missing launcher is findable.
    @Entry var openSuggestedStory = SuggestedStoryAction { _ in
        Logger(subsystem: "app.tuji.ios", category: "study-launcher")
            .error("openSuggestedStory called with no study launcher above it")
    }
}
