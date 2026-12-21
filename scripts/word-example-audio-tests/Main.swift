import Foundation

@MainActor
struct RejectCatalogue: WordClipReading {
    func clips(forWordId id: String) -> [String: String]? {
        fatalError("sentence touched headword catalogue")
    }
}

@main
struct Main {
    @MainActor
    static func main() throws {
        func check(_ ok: Bool, _ message: String) {
            if !ok { fatalError(message) }
        }
        let json = #"""
        [{"en":"First.","target":"First.","audioUrls":{"en-US":"first-us","en-GB":"first-gb","en-AU":"first-au"}},
         {"en":"Second.","target":"Second.","audioUrls":{"en-US":"second-us","en-AU":"second-au"}},
         {"en":"Legacy."},{"en":"Null.","audioUrls":null}]
        """#
        let examples = try JSONDecoder().decode([WordExample].self, from: Data(json.utf8))
        check(examples[0].audioUrls?["en-AU"] == "first-au" && examples[1].audioUrls?["en-AU"] == "second-au", "decode")
        check(examples[2].audioUrls == nil && examples[3].audioUrls == nil, "legacy/null")
        let first = SpokenWord.example(examples[0], language: .en)
        let second = SpokenWord.example(examples[1], language: .en)
        let legacy = SpokenWord.example(examples[2], language: .en)
        let jaExample = try JSONDecoder().decode(
            WordExample.self,
            from: Data(
                #"{"en":"English.","target":"日本語。","translations":{"ja":"日本語。"},"audioUrls":{"ja-JP":"ja-example"}}"#
                    .utf8
            )
        )
        let jaSubject = SpokenWord.example(jaExample, language: .ja)
        check(
            jaSubject.text == "日本語。" && jaSubject.clip(voice: .japanese, catalogue: RejectCatalogue()) == nil,
            "JA target locale"
        )
        check(first.wordId == nil && second.wordId == nil, "sentence owner")
        check(first.clip(voice: .uk, catalogue: RejectCatalogue()) == nil, "unverified GB example")
        let catalogue = RejectCatalogue()
        var settings = UserSettings()
        var recorded: [(String?, String, SpeechService.Voice)] = []
        func fake(_ clip: String?, _ text: String, _ voice: SpeechService.Voice) -> Int {
            recorded.append((clip, text, voice))
            return recorded.count
        }
        settings.accent = "us"
        check(
            PronunciationRequest(subject: first, settings: settings, catalogue: catalogue).start(using: fake) == 1,
            "first request"
        )
        settings.accent = "au"
        check(
            PronunciationRequest(subject: second, settings: settings, catalogue: catalogue).start(using: fake) == 2,
            "second request"
        )
        settings.accent = "uk"
        check(
            PronunciationRequest(subject: second, settings: settings, catalogue: catalogue).start(using: fake) == 3,
            "missing GB"
        )
        settings.accent = "au"
        check(
            PronunciationRequest(subject: legacy, settings: settings, catalogue: catalogue).start(using: fake) == 4,
            "missing AU"
        )
        check(recorded[0].0 == nil && recorded[0].1 == "First." && recorded[0].2 == .us, "first locale")
        check(
            recorded[1].0 == nil && recorded[1].1 == "Second." && recorded[1].2 == .australian,
            "second locale"
        )
        check(
            recorded[2].0 == nil && recorded[2].2 == .uk && recorded[3].0 == nil && recorded[3].2 == .australian,
            "no cross locale or owner"
        )
        check(
            !SpeechService.Voice.australian.acceptsSynthesis(language: nil) && !SpeechService.Voice.australian
                .acceptsSynthesis(language: "en-US") && SpeechService.Voice.australian
                .acceptsSynthesis(language: "en-AU"),
            "AU synthesis gate"
        )
        let mismatched = try JSONDecoder().decode(
            WordExample.self,
            from: Data(#"{"en":"Original.","target":"Changed.","audioUrls":{"en-AU":"old-clip"}}"#.utf8)
        )
        let mismatchedSubject = SpokenWord.example(mismatched, language: .en)
        check(
            mismatchedSubject.text == "Changed." && mismatchedSubject
                .clip(voice: .australian, catalogue: catalogue) == nil,
            "mismatched target"
        )
        let noJapaneseTranslation = try JSONDecoder().decode(
            WordExample.self,
            from: Data(#"{"en":"English.","target":"日本語。","audioUrls":{"ja-JP":"unproven"}}"#.utf8)
        )
        check(
            SpokenWord.example(noJapaneseTranslation, language: .ja)
                .clip(voice: .japanese, catalogue: catalogue) == nil,
            "unproven JA source"
        )
        let failed = SpeechService.PlaybackState(requestID: 4, phase: .failed, usedFallback: true)
        check(ButtonFailure.shouldShowFailure(failed, request: 4), "own fake failure visible")
        check(!ButtonFailure.shouldShowFailure(failed, request: 3), "other request failure hidden")
        let noTarget = try JSONDecoder().decode(
            WordExample.self,
            from: Data(#"{"en":"English.","audioUrls":{"ja-JP":"wrong"}}"#.utf8)
        )
        let noTargetEnglish = SpokenWord.example(noTarget, language: .en)
        check(
            noTargetEnglish.text == "English." && noTargetEnglish.clip(voice: .australian, catalogue: catalogue) == nil,
            "missing target uses synthesis"
        )
        let japanese = SpokenWord.example(noTarget, language: .ja)
        check(japanese.text.isEmpty && japanese.clip(voice: .japanese, catalogue: catalogue) == nil, "empty target")
        for target in ["null", "\"\"", "\"   \"", "\"\\t\""] {
            let raw = "{\"en\":\"English.\",\"target\":\(target),\"audioUrls\":{\"en-AU\":\"example\"}}"
            let item = try JSONDecoder().decode(WordExample.self, from: Data(raw.utf8))
            let english = SpokenWord.example(item, language: .en)
            check(english.text == "English.", "blank English fallback")
            check(SpokenWord.example(item, language: .ja).text.isEmpty, "blank Japanese hidden")
            check(english.clip(voice: .australian, catalogue: catalogue) == nil, "blank target clip unproven")
        }
        let blankBoth = try JSONDecoder().decode(WordExample.self, from: Data(#"{"en":"  ","target":" "}"#.utf8))
        check(SpokenWord.example(blankBoth, language: .en).text.isEmpty, "blank fallback hidden")
        print(
            "OK: unverified example clips ignored; fallback, locale and owner isolation verified"
        )
    }
}
