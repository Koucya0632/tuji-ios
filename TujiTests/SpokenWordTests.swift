// Which recording a word plays.
//
// The rule had no home and no test: `words.find(id:)?.audioUrls` was written at
// eight call sites, and the two twenty-eight lines apart on the 學新字 teach
// card disagreed — the auto-play consulted the prefetched detail as well as the
// catalogue, the speaker button under it consulted only the catalogue. Nothing
// could have caught that, because there was nothing to call.

import Foundation
import Testing
@testable import Tuji

@MainActor
private struct StubClips: WordClipReading {
    var byWordId: [String: [String: String]] = [:]
    func clips(forWordId id: String) -> [String: String]? {
        self.byWordId[id]
    }
}

@MainActor
struct SpokenWordTests {
    private let catalogue = StubClips(byWordId: [
        "w-fork": ["en-US": "catalogue-us.mp3", "en-GB": "catalogue-uk.mp3"]
    ])

    private func queueWord(id: String = "w-fork") throws -> StudyQueueWord {
        let json = """
        {
          "id": "\(id)", "word": "fork", "chinese": "叉子", "imageUrl": "",
          "pronunciation": "", "reading": null, "targetLanguage": "en", "category": "kitchen"
        }
        """
        return try JSONDecoder.tuji.decode(StudyQueueWord.self, from: Data(json.utf8))
    }

    /// The queue payload is lean and carries no clips, so a study card's word
    /// has to be looked up. This is the lookup the six study call sites were
    /// each writing out.
    @Test
    func aQueuedWordTakesItsRecordingFromTheCatalogue() throws {
        let subject = try SpokenWord(self.queueWord())
        #expect(subject.clips == nil)
        #expect(subject.clip(voice: .us, catalogue: self.catalogue) == "catalogue-us.mp3")
        #expect(subject.clip(voice: .uk, catalogue: self.catalogue) == "catalogue-uk.mp3")
    }

    /// The divergence this module exists to remove: the auto-play preferred the
    /// prefetched detail, the button beside it never saw it. One precedence,
    /// stated once — what the caller holds wins, because a freshly fetched
    /// detail may carry clips the catalogue has not merged.
    @Test
    func aCallerSuppliedClipWinsOverTheCatalogue() throws {
        let subject = try SpokenWord(
            self.queueWord(),
            clips: ["en-US": "detail-us.mp3"]
        )
        #expect(subject.clip(voice: .us, catalogue: self.catalogue) == "detail-us.mp3")
    }

    /// A voice the recording does not cover falls through to synthesis rather
    /// than to another accent's clip.
    @Test
    func aMissingVoiceHasNoRecordingRatherThanTheWrongOne() throws {
        let subject = try SpokenWord(self.queueWord())
        #expect(subject.clip(voice: .japanese, catalogue: self.catalogue) == nil)
    }

    @Test
    func australianVoiceUsesItsOwnClipAndSynthesizesWhenMissing() throws {
        var settings = UserSettings.default
        settings.accent = "au"
        #expect(SpeechService.Voice.preferred(for: settings, language: .en) == .australian)
        let subject = try SpokenWord(self.queueWord(), clips: ["en-AU": "australia.mp3"])
        #expect(subject.clip(voice: .australian, catalogue: self.catalogue) == "australia.mp3")
        let missing = try SpokenWord(self.queueWord())
        #expect(missing.clip(voice: .australian, catalogue: self.catalogue) == nil)
        #expect(SpeechService.Voice.australian.acceptsSynthesis(language: "en-AU"))
        #expect(!SpeechService.Voice.australian.acceptsSynthesis(language: "en-US"))
        #expect(!SpeechService.Voice.australian.acceptsSynthesis(language: nil))
    }

    @Test
    func australianVoiceLabelsAndFailureActionAreLocalized() {
        for lang in ["en", "ja", "zh-Hans", "zh-Hant"] {
            #expect(tujiLocalized("en-AU", lang: lang) == "en-AU")
        }
        #expect(tujiLocalized("好", lang: "en") == "OK")
        #expect(tujiLocalized("好", lang: "ja") == "OK")
        #expect(tujiLocalized("好", lang: "zh-Hans") == "好")
        #expect(tujiLocalized("好", lang: "zh-Hant") == "好")
    }

    @Test
    func unavailablePlaybackIsReportedOnlyToItsOwnButton() {
        let failed = SpeechService.PlaybackState(requestID: 42, phase: .failed, usedFallback: true)
        #expect(PronunciationButton.shouldShowFailure(failed, request: 42))
        #expect(!PronunciationButton.shouldShowFailure(failed, request: 41))
        #expect(!PronunciationButton.shouldShowFailure(nil, request: 42))
    }

    /// A word the catalogue does not know — a just-captured 自製圖鑑 card whose
    /// row has not merged yet — is synthesised, not silent.
    @Test
    func anUnknownWordHasNoRecording() throws {
        let subject = try SpokenWord(self.queueWord(id: "atlas:brand-new"))
        #expect(subject.clip(voice: .us, catalogue: self.catalogue) == nil)
        #expect(subject.text == "fork", "and there is still something to say")
    }

    /// Sentences look nothing up: their clips arrive on the payload that
    /// carries the sentence, and a 詞塊 deliberately passes none — its `wordId`
    /// is matched on the 原形, so the catalogue's recording would say a
    /// different word than the one on screen.
    @Test
    func aSentenceLooksNothingUp() {
        let spoken = SpokenWord.sentence("Pass me the fork.", language: .en)
        #expect(spoken.wordId == nil)
        #expect(spoken.clip(voice: .us, catalogue: self.catalogue) == nil)

        let chunk = SpokenWord.headword("documents", language: .en)
        #expect(chunk.wordId == nil)
        #expect(chunk.clip(voice: .us, catalogue: self.catalogue) == nil)
    }

    /// A word's own tag wins over the session direction when picking a voice,
    /// so a JA word speaks Japanese outside a JA session.
    @Test
    func theSubjectCarriesTheWordsOwnLanguage() throws {
        let subject = try SpokenWord(self.queueWord())
        #expect(subject.language == .en)
    }

    @Test
    func detailExamplesDecodeAndKeepTheirOwnLocaleClips() throws {
        let json = #"""
        [
          {"en":"First sentence.","target":"First sentence.","audioUrls":{"en-US":"first-us.mp3","en-GB":"first-gb.mp3","en-AU":"first-au.mp3"}},
          {"en":"Second sentence.","target":"Second sentence.","audioUrls":{"en-US":"second-us.mp3","en-AU":"second-au.mp3"}},
          {"en":"Old sentence."},
          {"en":"Null sentence.","audioUrls":null}
        ]
        """#
        let examples = try JSONDecoder.tuji.decode([WordExample].self, from: Data(json.utf8))
        #expect(examples.count == 4)
        #expect(examples[0].audioUrls?["en-AU"] == "first-au.mp3")
        #expect(examples[1].audioUrls?["en-AU"] == "second-au.mp3")
        #expect(examples[2].audioUrls == nil && examples[3].audioUrls == nil)
        let first = SpokenWord.example(examples[0], language: .en)
        let second = SpokenWord.example(examples[1], language: .en)
        let old = SpokenWord.example(examples[2], language: .en)
        #expect(first.wordId == nil && second.wordId == nil && old.wordId == nil)
        #expect(first.clip(voice: .australian, catalogue: self.catalogue) == nil)
        #expect(first.clip(voice: .uk, catalogue: self.catalogue) == nil)
        #expect(second.clip(voice: .australian, catalogue: self.catalogue) == nil)
        #expect(second.clip(voice: .uk, catalogue: self.catalogue) == nil)
        #expect(old.clip(voice: .us, catalogue: self.catalogue) == nil)
        #expect(old.text == "Old sentence.")
        let mismatched = try JSONDecoder.tuji.decode(
            WordExample.self,
            from: Data(#"{"en":"Original.","target":"Changed.","audioUrls":{"en-AU":"old-clip"}}"#.utf8)
        )
        let mismatchSubject = SpokenWord.example(mismatched, language: .en)
        #expect(mismatchSubject.text == "Changed.")
        #expect(mismatchSubject.clip(voice: .australian, catalogue: self.catalogue) == nil)
        let japaneseMissing = SpokenWord.example(examples[2], language: .ja)
        #expect(japaneseMissing.text.isEmpty && japaneseMissing
            .clip(voice: .japanese, catalogue: self.catalogue) == nil)
    }

    @Test
    func blankExampleTargetsUseSafeDisplayFallback() throws {
        for target in ["null", "\"\"", "\"   \"", "\"\\t\""] {
            let raw = "{\"en\":\"English.\",\"target\":\(target),\"audioUrls\":{\"en-AU\":\"example\"}}"
            let item = try JSONDecoder.tuji.decode(WordExample.self, from: Data(raw.utf8))
            let english = SpokenWord.example(item, language: .en)
            #expect(english.text == "English.")
            #expect(SpokenWord.example(item, language: .ja).text.isEmpty)
            #expect(english.clip(voice: .australian, catalogue: self.catalogue) == nil)
        }
        let missing = try JSONDecoder.tuji.decode(
            WordExample.self,
            from: Data(#"{"en":"English.","audioUrls":{"en-AU":"example"}}"#.utf8)
        )
        let fallback = SpokenWord.example(missing, language: .en)
        #expect(fallback.text == "English.")
        #expect(fallback.clip(voice: .australian, catalogue: self.catalogue) == nil)
        #expect(SpokenWord.example(missing, language: .ja).text.isEmpty)
        let blank = try JSONDecoder.tuji.decode(WordExample.self, from: Data(#"{"en":"  ","target":" "}"#.utf8))
        #expect(SpokenWord.example(blank, language: .en).text.isEmpty)
    }

    @Test
    func exampleTapUsesCurrentAccentAndFakePlaybackWithoutHeadwordFallback() throws {
        let raw = #"{"en":"Try again.","target":"Try again.","audioUrls":{"en-US":"example-us.mp3","en-AU":"example-au.mp3"}}"#
        let example = try JSONDecoder.tuji.decode(WordExample.self, from: Data(raw.utf8))
        let subject = SpokenWord.example(example, language: .en)
        var settings = UserSettings.default
        struct Call {
            let clip: String?
            let text: String
            let voice: SpeechService.Voice
        }
        var observed: [Call] = []
        func fake(_ clip: String?, _ text: String, _ voice: SpeechService.Voice) -> Int {
            observed.append(Call(clip: clip, text: text, voice: voice))
            return observed.count
        }
        settings.accent = "us"
        let first = PronunciationRequest(subject: subject, settings: settings, catalogue: self.catalogue)
        #expect(first.start(using: fake) == 1)
        settings.accent = "au"
        let second = PronunciationRequest(subject: subject, settings: settings, catalogue: self.catalogue)
        #expect(second.start(using: fake) == 2)
        settings.accent = "uk"
        let missing = PronunciationRequest(subject: subject, settings: settings, catalogue: self.catalogue)
        #expect(missing.start(using: fake) == 3)
        #expect(observed[0].clip == nil && observed[0].text == "Try again." && observed[0].voice == .us)
        #expect(observed[1].clip == nil && observed[1].voice == .australian)
        #expect(observed[2].clip == nil && observed[2].voice == .uk)
        let absent = try JSONDecoder.tuji.decode(WordExample.self, from: Data(#"{"en":"No clip."}"#.utf8))
        settings.accent = "au"
        let fallback = PronunciationRequest(
            subject: .example(absent, language: .en),
            settings: settings,
            catalogue: self.catalogue
        )
        #expect(fallback.start(using: fake) == 4)
        #expect(observed[3].clip == nil && observed[3].text == "No clip." && observed[3].voice == .australian)
        #expect(!SpeechService.Voice.australian.acceptsSynthesis(language: nil))
        #expect(!SpeechService.Voice.australian.acceptsSynthesis(language: "en-US"))
        #expect(SpeechService.Voice.australian.acceptsSynthesis(language: "en-AU"))
        let failure = SpeechService.PlaybackState(requestID: 4, phase: .failed, usedFallback: true)
        #expect(PronunciationButton.shouldShowFailure(failure, request: 4))
        #expect(!PronunciationButton.shouldShowFailure(failure, request: 3))
    }
}
