// 故事推薦 — which words a finished session offers to 情境故事, and whether the
// row is there at all.
//
// Assertions are on decisions (ids, nil or not), never on a sentence: CI reads
// English and a laptop reads 繁體中文.

import Foundation
import Testing
@testable import Tuji

@MainActor
private final class OfferOnlyWriter: AssistantStoryWriting {
    var offer: Result<StoryOffer, Error>
    private(set) var reads = 0

    init(available: Int) {
        self.offer = .success(Self.offer(available: available))
    }

    static func offer(available: Int) -> StoryOffer {
        StoryOffer(minPoints: 3, maxPoints: 10, available: available, scenes: [], levels: [])
    }

    func storyOffer(uiLanguage _: String) async throws -> StoryOffer {
        self.reads += 1
        return try self.offer.get()
    }

    func writeStory(_: StoryPayload) async throws -> AsyncThrowingStream<StoryEvent, Error> {
        Issue.record("故事推薦 must never write a story")
        return AsyncThrowingStream { $0.finish() }
    }
}

@MainActor
struct StorySuggestionTests {
    private let everything: (String) -> Bool = { _ in true }

    // MARK: - Which words

    @Test
    func missedWordsComeFirstMostMissesFirst() {
        let picked = StorySuggestion.pick(
            order: ["a", "b", "c", "d", "e"],
            misses: ["d": 1, "b": 3, "e": 2],
            usable: self.everything
        )
        #expect(picked == ["b", "e", "d"])
    }

    @Test
    func equalMissesKeepTheSessionOrder() {
        let picked = StorySuggestion.pick(
            order: ["a", "b", "c", "d"],
            misses: ["d": 1, "b": 1],
            usable: self.everything
        )
        #expect(picked == ["b", "d", "a"])
    }

    @Test
    func theRestFillInSessionOrder() {
        let picked = StorySuggestion.pick(order: ["a", "b", "c", "d"], misses: [:], usable: self.everything)
        #expect(picked == ["a", "b", "c"])
    }

    @Test
    func aShortSessionUsesEveryWord() {
        #expect(StorySuggestion.pick(order: ["a", "b"], misses: [:], usable: self.everything) == ["a", "b"])
        #expect(StorySuggestion.pick(order: ["a"], misses: ["a": 2], usable: self.everything) == ["a"])
    }

    @Test
    func wordsAStoryCannotUseAreSkippedAndReplaced() {
        let picked = StorySuggestion.pick(
            order: ["a", "b", "c", "d", "e"],
            misses: ["b": 2],
            usable: { $0 != "b" && $0 != "c" }
        )
        #expect(picked == ["a", "d", "e"])
    }

    @Test
    func noUsableWordMeansNoWords() {
        #expect(StorySuggestion.pick(order: ["a", "b"], misses: ["a": 1], usable: { _ in false }).isEmpty)
    }

    @Test
    func aWordSeenTwiceCountsOnce() {
        let picked = StorySuggestion.pick(order: ["a", "a", "b", "b", "c"], misses: [:], usable: self.everything)
        #expect(picked == ["a", "b", "c"])
    }

    // MARK: - Whether it shows

    @Test
    func onlyAnOfferReadThisLaunchThatCoversAStoryCounts() {
        let covers = StoryOfferCache.Entry(offer: OfferOnlyWriter.offer(available: 10), current: true)
        let short = StoryOfferCache.Entry(offer: OfferOnlyWriter.offer(available: 9), current: true)
        let remembered = StoryOfferCache.Entry(offer: OfferOnlyWriter.offer(available: 500), current: false)
        #expect(StorySuggestion.canStart(covers))
        #expect(!StorySuggestion.canStart(short))
        #expect(!StorySuggestion.canStart(remembered))
        #expect(!StorySuggestion.canStart(nil))
    }

    private func offer(
        writer: OfferOnlyWriter,
        order: [String] = ["apple", "banana", "pen", "cup"],
        misses: [String: Int] = ["pen": 1],
        blocked: String? = nil
    ) async
        -> StorySuggestion.Offer?
    {
        let defaults = UserDefaults(suiteName: "story-suggestion-\(UUID().uuidString)") ?? .standard
        return await StorySuggestion.offer(
            order: order,
            misses: misses,
            uiLanguage: "zh-Hant",
            cache: StoryOfferCache(defaults: defaults),
            repository: writer,
            dictionary: AssistantDictionary([
                AssistantFixture.word("apple"),
                AssistantFixture.word("banana"),
                AssistantFixture.word("pen"),
                AssistantFixture.word("cup"),
                AssistantFixture.word("saved:blocked-card", category: "community", authorHandle: "TJ00000002")
            ]),
            isBlocked: { $0 == blocked }
        )
    }

    @Test
    func anAccountThatCanStartAStoryGetsTheRow() async {
        let offer = await self.offer(writer: OfferOnlyWriter(available: 150))
        #expect(offer == StorySuggestion.Offer(wordIds: ["pen", "apple", "banana"], minPoints: 3, maxPoints: 10))
    }

    @Test
    func tooFewPointsHidesTheRow() async {
        #expect(await self.offer(writer: OfferOnlyWriter(available: 9)) == nil)
    }

    @Test
    func anAccountWithoutPointsIsNeverSentAnywhere() async {
        // Not a 罐頭點數 account, or signed out: the offer cannot be read.
        let writer = OfferOnlyWriter(available: 0)
        writer.offer = .failure(APIError.transport(URLError(.notConnectedToInternet)))
        #expect(await self.offer(writer: writer) == nil)
    }

    @Test
    func wordsNotInTheDictionaryOrBlockedAreLeftOut() async {
        let offer = await self.offer(
            writer: OfferOnlyWriter(available: 150),
            order: ["gone", "saved:blocked-card", "cup"],
            misses: ["saved:blocked-card": 2],
            blocked: "TJ00000002"
        )
        #expect(offer?.wordIds == ["cup"])
    }

    @Test
    func aSessionWithNothingUsableHasNoRow() async {
        let offer = await self.offer(writer: OfferOnlyWriter(available: 150), order: ["gone"], misses: [:])
        #expect(offer == nil)
    }

    // MARK: - What 情境故事 opens with

    private func builder() -> StoryBuilderModel {
        StoryBuilderModel(
            repository: OfferOnlyWriter(available: 150),
            offerCache: StoryOfferCache(defaults: UserDefaults(suiteName: "story-builder-\(UUID().uuidString)") ??
                .standard),
            dictionary: AssistantDictionary([
                AssistantFixture.word("apple"),
                AssistantFixture.word("banana"),
                AssistantFixture.word("pen"),
                AssistantFixture.word("cup"),
                AssistantFixture.word("saved:blocked-card", category: "community", authorHandle: "TJ00000002")
            ]),
            language: FakeLanguageContext(uiLang: "zh-Hant", learningDirection: .zhJa),
            isBlocked: { $0 == "TJ00000002" }
        )
    }

    @Test
    func theStoryOpensWithTheHandedInWordsPicked() {
        let model = self.builder()
        model.pick(ids: ["pen", "missing", "saved:blocked-card", "apple", "cup", "banana"])
        #expect(model.picked.map(\.id) == ["pen", "apple", "cup"])
    }

    @Test
    func handedInWordsAreNotPickedTwice() {
        let model = self.builder()
        model.pick(ids: ["pen", "pen"])
        model.pick(ids: ["pen"])
        #expect(model.picked.map(\.id) == ["pen"])
    }

    @Test(arguments: ["3–10 點", "3〜10ポイント", "3–10 pts"])
    func thePriceReadsTheSameButCannotBreak(price: String) {
        let kept = StorySuggestion.unbreakable(price)
        #expect(!kept.contains(" "))
        #expect(Self.shown(kept) == price)
        #expect(kept.count == price.count * 2 - 1)
    }

    @Test
    func theLineCanOnlyWrapBetweenTheWords() {
        let line = StorySuggestion.detail(words: "With street sign", price: "3–10 pts")
        #expect(Self.shown(line) == "With street sign · 3–10 pts")
        // The only ordinary spaces left are the words' own.
        #expect(line.count(where: { $0 == " " }) == 2)
    }

    private static func shown(_ text: String) -> String {
        text.replacingOccurrences(of: "\u{2060}", with: "").replacingOccurrences(of: "\u{00A0}", with: " ")
    }
}
