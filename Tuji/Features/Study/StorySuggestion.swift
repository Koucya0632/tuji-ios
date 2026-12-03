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

    /// The row's second line: the words, then the price, 「用 sidewalk · 3–10 點」.
    ///
    /// The price and the dot before it never break apart: wrapped, it read as
    /// 「3–」 ending one line and 「10 點」 starting the next, or as a line
    /// opening with 「·」. A long line wraps between the words instead.
    static func detail(words: String, price: String) -> String {
        words + "\u{00A0}·\u{00A0}" + self.unbreakable(price)
    }

    /// `text` kept on one line: a word joiner between every character and
    /// no-break spaces.
    static func unbreakable(_ text: String) -> String {
        text.replacingOccurrences(of: " ", with: "\u{00A0}").map(String.init).joined(separator: "\u{2060}")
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

/// The row itself: Moira asking, then the picked words and the price range.
///
/// It is where the page goes next, so it sits on the current colour's tint.
/// A plain row between two rules read as part of the word list and was passed
/// over (2026-12-04). Still no cat and no card.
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

    /// The words, then what a story costs: 「用 sidewalk、crosswalk · 3–10 點」.
    private var detail: String {
        StorySuggestion.detail(
            words: tujiLocalized("用 \(self.headwords)"),
            price: tujiLocalized("\(self.offer.minPoints)–\(self.offer.maxPoints) 點")
        )
    }

    var body: some View {
        Button {
            self.openStory(self.offer.wordIds)
        } label: {
            HStack(spacing: Space.s3) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("要不要跟 Moira 來一段故事？")
                        .font(.tujiH3)
                        .foregroundStyle(.tujiInk)
                        .multilineTextAlignment(.leading)
                    Text(verbatim: self.detail)
                        .font(.tujiBodySm)
                        .foregroundStyle(.tujiInk2)
                        .lineLimit(2)
                        .multilineTextAlignment(.leading)
                }
                // The words take the width up to the arrow. A spacer here took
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
