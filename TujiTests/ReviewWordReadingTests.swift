// The headword read after a right answer, and the card behind it.
//
// 聽句 plays its sentence unasked and the app has one speaker, so advancing on
// the flash beat alone cut the word off halfway. Every test here holds the
// word mid-read and asks what the session does about it.

import Foundation
import Testing
@testable import Tuji

@MainActor
struct ReviewWordReadingTests {
    /// `w-cup` is asked as 選字 and `w-mug` as 聽句: the ids are what decides
    /// (`ListeningQuestion.fallsOnSlot`), and both are required below.
    private func item(_ id: String) throws -> StudyQueueItem {
        let word = String(id.dropFirst(2))
        let json = """
        {
          "card": { "id": "c-\(word)", "cardType": "flashcard", "deckKey": "core" },
          "word": {
            "id": "\(id)", "word": "\(word)", "chinese": "—", "imageUrl": "https://x/\(word).webp",
            "pronunciation": "", "reading": null, "targetLanguage": "en", "category": "kitchen"
          },
          "choices": ["\(word)", "spoon", "ladle", "whisk"],
          "spellingChoices": null,
          "mastery": 10,
          "examples": [
            { "sentence": "Here is the \(word).", "cefrLevel": "A2",
              "audioUrls": { "en-US": "https://a/\(word).mp3" },
              "mentionedWordIds": ["\(id)"] }
          ]
        }
        """
        return try JSONDecoder.tuji.decode(StudyQueueItem.self, from: Data(json.utf8))
    }

    private let pool = [
        CardWord(
            id: "w-plate", word: "plate", chinese: "盤子",
            imageUrl: "https://x/plate.webp", category: "kitchen",
            pronunciation: "", targetLanguage: .en
        )
    ]

    private func waitUntil(_ condition: () -> Bool) async throws {
        let deadline = ContinuousClock.now + .seconds(60)
        while !condition(), ContinuousClock.now < deadline {
            try await Task.sleep(for: .milliseconds(50))
        }
    }

    private func prepare(_ coord: ReviewFlowCoordinator) async {
        await coord.prepareQuestion(pool: self.pool, session: .en, online: true, voice: .us)
    }

    /// Answer `w-cup` right with `next` behind it, and stop while the word is
    /// still being read. The flash beat is instant; the waiting limit never
    /// comes round unless the test asks for it.
    private func readingTheWord(
        before next: String,
        audio: HeldSpeech,
        limitPasses: Bool = false
    ) async throws
        -> ReviewFlowCoordinator
    {
        let coord = try ReviewFlowCoordinator(
            queue: [self.item("w-cup"), self.item(next)],
            writer: SilentWriter(),
            audio: audio,
            beat: { delay in
                guard delay == ReviewFlowCoordinator.wordReadingLimit, !limitPasses else { return }
                try? await Task.sleep(for: .seconds(3600))
            }
        )
        await self.prepare(coord)
        try #require(coord.question?.kind == .pickWord)
        audio.holds = true
        coord.pick("cup")
        try await self.waitUntil { audio.isHolding }
        try #require(audio.texts == ["cup"])
        for _ in 0..<50 {
            await Task.yield()
        }
        return coord
    }

    /// The reported bug.
    @Test
    func aListeningCardWaitsForTheWord() async throws {
        let audio = HeldSpeech()
        let coord = try await self.readingTheWord(before: "w-mug", audio: audio)
        #expect(coord.current?.word.id == "w-cup", "the answered card stays up while its word is read")

        audio.holds = false
        audio.release(.finished)
        try await self.waitUntil { coord.current?.word.id == "w-mug" }
        #expect(coord.current?.word.id == "w-mug")
        await self.prepare(coord)
        try #require(coord.question?.kind == .hearSentence)
        #expect(audio.texts == ["cup", "Here is the mug."])
        #expect(audio.cutOff.isEmpty)
        coord.leave()
    }

    /// 選字 starts no audio, so the word plays on over it and nothing waits.
    @Test
    func aPickWordCardDoesNotWait() async throws {
        let audio = HeldSpeech()
        let coord = try await self.readingTheWord(before: "w-cup", audio: audio)
        try await self.waitUntil { coord.question?.phase == .answer }
        #expect(coord.question?.phase == .answer, "the session moved on")
        #expect(audio.isHolding, "and the word is still being read")
        #expect(audio.cutOff.isEmpty)
        audio.release(.finished)
    }

    /// A clip that is still downloading must not hold the session up.
    @Test
    func theWaitIsBounded() async throws {
        let audio = HeldSpeech()
        let coord = try await self.readingTheWord(before: "w-mug", audio: audio, limitPasses: true)
        try await self.waitUntil { coord.current?.word.id == "w-mug" }
        #expect(coord.current?.word.id == "w-mug")
        audio.release(.finished)
    }

    /// The word ending *because* the user left is not a reason to move on.
    @Test
    func leavingWhileTheWordIsReadDoesNotAdvance() async throws {
        let audio = HeldSpeech()
        let coord = try await self.readingTheWord(before: "w-mug", audio: audio)
        coord.leave()
        for _ in 0..<50 {
            await Task.yield()
        }
        #expect(!audio.isHolding)
        #expect(coord.current?.word.id == "w-cup")
    }
}

/// The one speaker: a new play cuts the previous one off and says so.
@MainActor
private final class HeldSpeech: SpeechPlaying {
    var holds = false
    private(set) var texts: [String] = []
    /// What was still playing when something else took the speaker.
    private(set) var cutOff: [String] = []
    private var held: CheckedContinuation<SpeechPlayback, Never>?

    var isHolding: Bool {
        self.held != nil
    }

    func release(_ outcome: SpeechPlayback) {
        let pending = self.held
        self.held = nil
        pending?.resume(returning: outcome)
    }

    func stop() {
        self.release(.stopped)
    }

    func canPlay(_ urlString: String?, online: Bool) -> Bool {
        urlString != nil && online
    }

    func play(
        _: String?,
        text: String,
        voice _: SpeechService.Voice,
        rate _: Float,
        onStart: @escaping @MainActor () -> Void
    ) async
        -> SpeechPlayback
    {
        if self.isHolding, let last = self.texts.last { self.cutOff.append(last) }
        self.release(.superseded)
        self.texts.append(text)
        onStart()
        guard self.holds else { return .finished }
        return await withCheckedContinuation { self.held = $0 }
    }
}

@MainActor
private final class SilentWriter: DurableAnswerWriting {
    func submitAnswer(_: StudyAnswerPayload) async -> StudyWriteOutcome {
        .synced(StudyAnswerResponse(ok: true, milestone: nil, mastery: nil))
    }
}
