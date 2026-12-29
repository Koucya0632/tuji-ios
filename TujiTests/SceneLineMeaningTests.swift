// What a line means and who says it: as the 場面 writes them, or as the App
// has always shown them where it does not.

import Foundation
import SwiftUI
import Testing
@testable import Tuji

struct SceneLineMeaningTests {
    private typealias JSON = [String: Any]

    private func copy(_ zhHant: String, _ en: String = "en") -> JSON {
        ["zh-Hant": zhHant, "zh-Hans": "\(zhHant) (简)", "en": en]
    }

    /// One phrasing. The first of a 問句 is its first practice's.
    private func phrasing(
        _ text: String?,
        meaning: JSON? = nil,
        by speaker: String = "clerk",
        named name: JSON? = nil
    )
        -> JSON
    {
        var json: JSON = ["speaker": speaker, "speed": "normal", "ambience": false]
        if let text { json.merge(["text": text, "voice": "csagent-7", "audio": "a.mp3"]) { $1 } }
        json["meaning"] = meaning
        json["speakerName"] = name
        return json
    }

    private func scene(_ questions: (kind: String, phrasings: [JSON])...) throws -> PracticeScene {
        let questions = questions.enumerated().map { index, question -> JSON in
            [
                "id": "s.q\(index)", "kind": question.kind, "goal": self.copy("聽懂先付款"),
                "phrasings": question.phrasings.enumerated().map { place, phrasing in
                    phrasing.merging(["id": "s.q\(index).p\(place)", "role": place == 0 ? "first" : "review"]) { $1 }
                },
                "choices": [
                    ["id": "a", "text": self.copy("怎麼付款"), "correct": true],
                    ["id": "b", "text": self.copy("要去哪裡"), "correct": false]
                ],
                "response": ["text": "カードで"], "explanation": self.copy("e"), "wordIds": [String]()
            ]
        }
        let scene: JSON = [
            "schemaVersion": 3, "id": "s", "revision": 1, "destination": "japan",
            "audience": ["primary": "travel"], "access": "free",
            "title": self.copy("t"), "summary": self.copy("s"), "questions": questions
        ]
        return try JSONDecoder().decode(PracticeScene.self, from: JSONSerialization.data(withJSONObject: scene))
    }

    // MARK: - What it means

    @Test
    func aScreenQuestionShowsWhatTheLineOverItMeans() throws {
        let question = try #require(self.scene(("screen", [
            self.phrasing(
                "お支払いは後ろの画面でお願いします。",
                meaning: self.copy("付款請用後面的螢幕。", "Please pay on the screen in the back.")
            )
        ])).questions.first)
        let line = question.firstPhrasing?.spoken

        #expect(question.meaning(of: line)?.zhHant == "付款請用後面的螢幕。")
        #expect(question.caption(for: line).zhHant == "付款請用後面的螢幕。")
        #expect(question.caption(for: line).resolved(.en) == "Please pay on the screen in the back.")
    }

    /// Each way of asking says it a little differently, and the one heard last
    /// is the one on show.
    @Test
    func eachPhrasingBringsItsOwnTranslation() throws {
        let question = try #require(self.scene(("screen", [
            self.phrasing("お支払いは後ろの画面でお願いします。", meaning: self.copy("付款請用後面的螢幕。")),
            self.phrasing("お支払いは現金ですか、カードですか？", meaning: self.copy("付現金還是刷卡？"))
        ])).questions.first)

        #expect(question.phrasings.map { question.meaning(of: $0.spoken)?.zhHant } == ["付款請用後面的螢幕。", "付現金還是刷卡？"])
    }

    @Test
    func aListeningLineWithATranslationShowsItOverTheRightAnswer() throws {
        let question = try #require(self.scene(("listening", [
            self.phrasing("お支払いはどうなさいますか？", meaning: self.copy("您要怎麼付？"))
        ])).questions.first)

        #expect(question.meaning(of: question.firstPhrasing?.spoken)?.zhHant == "您要怎麼付？")
        #expect(question.caption(for: question.firstPhrasing?.spoken).zhHant == "您要怎麼付？")
    }

    /// The 場面 every App so far has come with say neither.
    @Test
    func aSceneThatSaysNeitherReadsAsItDid() throws {
        for question in try SceneCatalog.load(bundle: .main).scenes.flatMap(\.questions) {
            let id = question.id.rawValue
            for phrasing in question.phrasings {
                switch question.kind {
                case .listening:
                    #expect(question.meaning(of: phrasing.spoken) == question.correctChoice?.text, "\(id)")
                    #expect(question.caption(for: phrasing.spoken) == question.correctChoice?.text, "\(id)")
                case .screen:
                    // What there is to do is no translation of what was said.
                    #expect(question.meaning(of: phrasing.spoken) == nil, "\(id)")
                    #expect(question.caption(for: phrasing.spoken) == question.goal, "\(id)")
                }
                #expect(phrasing.speakerLabel(.zhHant) == Text(phrasing.speaker.label), "\(id)")
                #expect(phrasing.asking(.zhHant) == Text(phrasing.speaker.asking), "\(id)")
            }
        }
    }

    // MARK: - Who says it

    @Test
    func aSpeakerGoesByWhatTheSceneCallsThem() throws {
        let driver = try #require(self.scene(("listening", [
            self.phrasing("どちらまで行かれますか？", named: self.copy("司機", "Driver"))
        ])).questions.first?.firstPhrasing)

        #expect(driver.speakerLabel(.zhHant) == Text(verbatim: "司機"))
        #expect(driver.speakerLabel(.en) == Text(verbatim: "Driver"))
        #expect(driver.asking(.zhHant) == Text(verbatim: "司機在問什麼？"))
        #expect(driver.asking(.en) == Text(verbatim: "What is the Driver asking?"))
    }

    /// 進店前看一眼 passes over a screen with nothing said, for the first
    /// phrasing that does speak: its line and whoever says it.
    @Test
    func theLookListNamesWhoSaysTheLineItShows() throws {
        let question = try #require(self.scene(("screen", [
            self.phrasing(nil, by: "screen"),
            self.phrasing("お支払いは後ろの画面でお願いします。", named: self.copy("司機"))
        ])).questions.first)

        #expect(question.lookLine?.text == "お支払いは後ろの画面でお願いします。")
        #expect(question.lookPhrasing?.speakerLabel(.zhHant) == Text(verbatim: "司機"))
    }

    /// At a salon the desk takes the name and the stylist does the rest.
    @Test
    func whoeverSpeaksLastSaysGoodbye() throws {
        let salon = try self.scene(
            ("listening", [self.phrasing("お名前をお願いします。")]),
            ("listening", [self.phrasing("お湯加減はいかがですか？", named: self.copy("設計師"))]),
            ("screen", [self.phrasing(nil, by: "screen")]),
            ("listening", [self.phrasing("お会計は千円です。", by: "register")])
        )
        #expect(salon.host?.speakerLabel(.zhHant) == Text(verbatim: "設計師"))
        #expect(try self.scene(("screen", [self.phrasing(nil, by: "screen")])).host == nil)
    }
}
