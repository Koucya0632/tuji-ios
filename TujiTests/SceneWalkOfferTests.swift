// 走一遍's entry row: when it shows, who Moira plays, and the line under it.
//
// Assertions are on decisions, never on a sentence that follows the language.

import Foundation
import Testing
@testable import Tuji

@MainActor
struct SceneWalkOfferTests {
    private typealias Entry = AssistantOfferCache<TopicChatOffer>.Entry

    private static func entry(available: Int, current: Bool = true) -> Entry {
        Entry(offer: TopicChatOffer(minPoints: 1, maxPoints: 5, available: available), current: current)
    }

    private static func scene(
        _ id: String,
        access: String = "free",
        speakers: [String],
        schema: Int = 3
    )
        -> PracticeScene
    {
        let phrasing = { (n: Int, speaker: String) in
            """
            {"id":"\(id).p\(n)","role":"\(n == 0 ? "first" : "review")","speaker":"\(speaker)","text":"いらっしゃいませ",
             "voice":"Aoede","speed":"normal","ambience":false,"screen":null,"audio":"\(id).p\(n).mp3"}
            """
        }
        let question = """
        {"id":"\(id).q","kind":"listening","goal":{"zh-Hant":"g","zh-Hans":"g","en":"g"},
         "phrasings":[\(speakers.enumerated().map { phrasing($0.offset, $0.element) }.joined(separator: ","))],
         "choices":[{"id":"a","text":{"zh-Hant":"a","zh-Hans":"a","en":"a"},"correct":true},
                    {"id":"b","text":{"zh-Hant":"b","zh-Hans":"b","en":"b"},"correct":false},
                    {"id":"c","text":{"zh-Hant":"c","zh-Hans":"c","en":"c"},"correct":false}],
         "response":{"text":"はい","audio":null,"voice":null},
         "explanation":{"zh-Hant":"e","zh-Hans":"e","en":"e"},"wordIds":[]}
        """
        let json = """
        {"schemaVersion":\(schema),"id":"\(id)","revision":1,"destination":"japan",
         "audience":{"primary":"travel"},"access":"\(access)",
         "title":{"zh-Hant":"t","zh-Hans":"t","en":"t"},"summary":{"zh-Hant":"s","zh-Hans":"s","en":"s"},
         "questions":[\(question)]}
        """
        do {
            return try JSONDecoder().decode(PracticeScene.self, from: Data(json.utf8))
        } catch {
            fatalError("scene fixture: \(error)")
        }
    }

    private let konbini = SceneWalkOfferTests.scene("konbini", speakers: ["clerk", "clerk"])

    @Test
    func hiddenWithoutACurrentOffer() {
        let args = (scene: self.konbini, finished: Set<SceneID>())
        #expect(!SceneWalkOffer.canOffer(nil, scene: args.scene, hasLifetime: true, on: .done, finished: args.finished))
        let remembered = Self.entry(available: 500, current: false)
        #expect(!SceneWalkOffer.canOffer(
            remembered, scene: args.scene, hasLifetime: true, on: .done, finished: args.finished
        ))
    }

    @Test
    func onlyAJapaneseSceneThatIsAllHereIsWalked() {
        let offer = Self.entry(available: 5)
        var notHere = self.konbini
        notHere.media = SceneMedia(missing: [SceneMediaFile(
            name: "konbini.p0.mp3", file: SceneFixture.file("clip", "mp3"), bytes: 4, backdrop: nil, label: nil
        )])
        #expect(!SceneWalkOffer.canOffer(offer, scene: notHere, hasLifetime: true, on: .done, finished: []))
        let sydney = SceneFixture.scene(SceneFixture.sceneJSON("post", destination: "australia"))
        #expect(!SceneWalkOffer.canOffer(offer, scene: sydney, hasLifetime: true, on: .done, finished: []))
    }

    @Test
    func lifeguardNeverBecomesAWalkPartner() {
        let mixed = Self.scene("mixed", speakers: ["staff", "lifeguard"], schema: 4)
        #expect(SceneWalkOffer.partner(of: mixed) == nil)
        #expect(!SceneWalkOffer.canOffer(
            Self.entry(available: 5),
            scene: mixed,
            hasLifetime: true,
            on: .done,
            finished: []
        ))
    }

    @Test
    func customerNeverBecomesAWalkPartner() {
        let mixed = Self.scene("mixed-customer", speakers: ["staff", "customer"], schema: 4)
        #expect(SceneWalkOffer.partner(of: mixed) == nil)
        #expect(!SceneWalkOffer.canOffer(
            Self.entry(available: 5),
            scene: mixed,
            hasLifetime: true,
            on: .done,
            finished: []
        ))
        let customer = Self.scene("customer-detail", speakers: ["customer", "customer"], schema: 4)
        #expect(customer.questions[0].lookSpeaker == .customer)
    }

    @Test
    func managerNeverBecomesAWalkPartner() {
        let mixed = Self.scene("mixed-manager", speakers: ["staff", "manager"], schema: 4)
        #expect(SceneWalkOffer.partner(of: mixed) == nil)
        #expect(!SceneWalkOffer.canOffer(
            Self.entry(available: 5),
            scene: mixed,
            hasLifetime: true,
            on: .done,
            finished: []
        ))
        let manager = Self.scene("manager-detail", speakers: ["manager", "manager"], schema: 4)
        #expect(manager.questions[0].lookSpeaker == .manager)
    }

    @Test
    func supervisorNeverBecomesAWalkPartner() {
        let mixed = Self.scene("mixed-supervisor", speakers: ["staff", "supervisor"], schema: 4)
        #expect(SceneWalkOffer.partner(of: mixed) == nil)
        #expect(!SceneWalkOffer.canOffer(
            Self.entry(available: 5),
            scene: mixed,
            hasLifetime: true,
            on: .done,
            finished: []
        ))
        let mixedRoles = Self.scene("mixed-supervisor-manager", speakers: ["manager", "supervisor"], schema: 4)
        #expect(SceneWalkOffer.partner(of: mixedRoles) == nil)
        #expect(!SceneWalkOffer.canOffer(
            Self.entry(available: 5),
            scene: mixedRoles,
            hasLifetime: true,
            on: .done,
            finished: []
        ))
        let supervisor = Self.scene("supervisor-detail", speakers: ["supervisor", "supervisor"], schema: 4)
        #expect(supervisor.questions[0].lookSpeaker == .supervisor)
    }

    @Test
    func guestNeverBecomesAWalkPartner() {
        let mixed = Self.scene("mixed-guest", speakers: ["staff", "guest"], schema: 4)
        #expect(SceneWalkOffer.partner(of: mixed) == nil)
        #expect(!SceneWalkOffer.canOffer(
            Self.entry(available: 5),
            scene: mixed,
            hasLifetime: true,
            on: .done,
            finished: []
        ))
        let mixedRoles = Self.scene("mixed-guest-manager", speakers: ["customer", "guest"], schema: 4)
        #expect(SceneWalkOffer.partner(of: mixedRoles) == nil)
        #expect(!SceneWalkOffer.canOffer(
            Self.entry(available: 5),
            scene: mixedRoles,
            hasLifetime: true,
            on: .done,
            finished: []
        ))
        let guest = Self.scene("guest-detail", speakers: ["guest", "guest"], schema: 4)
        #expect(guest.questions[0].lookSpeaker == .guest)
    }

    @Test
    func tutorNeverBecomesAWalkPartner() {
        let mixed = Self.scene("mixed-tutor", speakers: ["staff", "tutor"], schema: 4)
        #expect(SceneWalkOffer.partner(of: mixed) == nil)
        #expect(!SceneWalkOffer.canOffer(
            Self.entry(available: 5),
            scene: mixed,
            hasLifetime: true,
            on: .done,
            finished: []
        ))
        let mixedRoles = Self.scene("mixed-tutor-manager", speakers: ["staff", "tutor"], schema: 4)
        #expect(SceneWalkOffer.partner(of: mixedRoles) == nil)
        #expect(!SceneWalkOffer.canOffer(
            Self.entry(available: 5),
            scene: mixedRoles,
            hasLifetime: true,
            on: .done,
            finished: []
        ))
        let tutor = Self.scene("tutor-detail", speakers: ["tutor", "tutor"], schema: 4)
        #expect(tutor.questions[0].lookSpeaker == .tutor)
    }

    @Test
    func headTenantNeverBecomesAWalkPartner() {
        let mixed = Self.scene("mixed-headTenant", speakers: ["staff", "headTenant"], schema: 4)
        #expect(SceneWalkOffer.partner(of: mixed) == nil)
        #expect(!SceneWalkOffer.canOffer(
            Self.entry(available: 5),
            scene: mixed,
            hasLifetime: true,
            on: .done,
            finished: []
        ))
        let mixedRoles = Self.scene("mixed-headTenant-manager", speakers: ["staff", "headTenant"], schema: 4)
        #expect(SceneWalkOffer.partner(of: mixedRoles) == nil)
        #expect(!SceneWalkOffer.canOffer(
            Self.entry(available: 5),
            scene: mixedRoles,
            hasLifetime: true,
            on: .done,
            finished: []
        ))
        let headTenant = Self.scene("headTenant-detail", speakers: ["headTenant", "headTenant"], schema: 4)
        #expect(headTenant.questions[0].lookSpeaker == .headTenant)
    }

    @Test
    func coworkerNeverBecomesAWalkPartner() {
        let mixed = Self.scene("mixed-coworker", speakers: ["manager", "coworker"], schema: 4)
        #expect(SceneWalkOffer.partner(of: mixed) == nil)
        #expect(!SceneWalkOffer.canOffer(
            Self.entry(available: 5),
            scene: mixed,
            hasLifetime: true,
            on: .done,
            finished: []
        ))
        let mixedRoles = Self.scene("mixed-coworker-manager", speakers: ["manager", "coworker"], schema: 4)
        #expect(SceneWalkOffer.partner(of: mixedRoles) == nil)
        #expect(!SceneWalkOffer.canOffer(
            Self.entry(available: 5),
            scene: mixedRoles,
            hasLifetime: true,
            on: .done,
            finished: []
        ))
        let coworker = Self.scene("coworker-detail", speakers: ["coworker", "coworker"], schema: 4)
        #expect(coworker.questions[0].lookSpeaker == .coworker)
    }

    @Test
    func transportRolesNeverBecomeWalkPartners() {
        for role in ["driver", "announcement", "teacher", "seniorColleague"] {
            let mixed = Self.scene("mixed-" + role, speakers: ["staff", role], schema: 4)
            #expect(mixed.questions[0].phrasings[1].speaker.rawValue == role)
            #expect(SceneWalkOffer.partner(of: mixed) == nil)
            #expect(!SceneWalkOffer.canOffer(
                Self.entry(available: 5), scene: mixed, hasLifetime: true, on: .done, finished: []
            ))
        }
    }

    @Test
    func stationStaffNeverBecomesAWalkPartner() {
        let mixed = Self.scene("mixed-stationStaff", speakers: ["staff", "stationStaff"], schema: 4)
        #expect(SceneWalkOffer.partner(of: mixed) == nil)
        #expect(!SceneWalkOffer.canOffer(
            Self.entry(available: 5),
            scene: mixed,
            hasLifetime: true,
            on: .done,
            finished: []
        ))
        let mixedRoles = Self.scene("mixed-stationStaff-manager", speakers: ["staff", "stationStaff"], schema: 4)
        #expect(SceneWalkOffer.partner(of: mixedRoles) == nil)
        #expect(!SceneWalkOffer.canOffer(
            Self.entry(available: 5),
            scene: mixedRoles,
            hasLifetime: true,
            on: .done,
            finished: []
        ))
        let stationStaff = Self.scene("stationStaff-detail", speakers: ["stationStaff", "stationStaff"], schema: 4)
        #expect(stationStaff.questions[0].lookSpeaker == .stationStaff)
    }

    @Test
    func mixedCustomerAndManagerNeverBecomeWalkPartner() {
        let mixed = Self.scene("mixed-customer-manager", speakers: ["customer", "manager"], schema: 4)
        #expect(SceneWalkOffer.partner(of: mixed) == nil)
        #expect(!SceneWalkOffer.canOffer(
            Self.entry(available: 5),
            scene: mixed,
            hasLifetime: true,
            on: .done,
            finished: []
        ))
    }

    @Test
    func hiddenBelowOneReplysCeiling() {
        #expect(!SceneWalkOffer.canOffer(
            Self.entry(available: 4), scene: self.konbini, hasLifetime: true, on: .done, finished: []
        ))
    }

    @Test
    func aReplyIsCoveredFromItsCeilingUp() {
        // The entry rows and the recap's 再走一遍 both go by this.
        #expect(!SceneWalkOffer.coversAReply(TopicChatOffer(minPoints: 1, maxPoints: 5, available: 4)))
        #expect(SceneWalkOffer.coversAReply(TopicChatOffer(minPoints: 1, maxPoints: 5, available: 5)))
    }

    @Test
    func shownOnTheDonePageWithFivePoints() {
        #expect(SceneWalkOffer.canOffer(
            Self.entry(available: 5), scene: self.konbini, hasLifetime: false, on: .done, finished: []
        ))
    }

    @Test
    func detailPageNeedsTheSceneFinishedOnce() {
        let entry = Self.entry(available: 50)
        #expect(!SceneWalkOffer.canOffer(
            entry, scene: self.konbini, hasLifetime: false, on: .detail, finished: []
        ))
        #expect(SceneWalkOffer.canOffer(
            entry, scene: self.konbini, hasLifetime: false, on: .detail, finished: [self.konbini.id]
        ))
    }

    @Test
    func lifetimeSceneNeedsLifetime() {
        let locked = Self.scene("onsen", access: "lifetime", speakers: ["clerk"])
        let entry = Self.entry(available: 50)
        #expect(!SceneWalkOffer.canOffer(entry, scene: locked, hasLifetime: false, on: .done, finished: []))
        #expect(SceneWalkOffer.canOffer(entry, scene: locked, hasLifetime: true, on: .done, finished: []))
    }

    @Test
    func onlyALifetimePurchaseCountsAsLifetime() {
        #expect(SceneWalkOffer.hasLifetime(.lifetime))
        #expect(!SceneWalkOffer.hasLifetime(.pro))
        #expect(!SceneWalkOffer.hasLifetime(.free))
    }

    @Test
    func partnerIsTheClerkAtTheKonbiniAndStaffAtThePostOffice() {
        #expect(SceneWalkOffer.partner(of: self.konbini) == .clerk)
        let post = Self.scene("post", speakers: ["screen", "register", "staff", "clerk"])
        #expect(SceneWalkOffer.partner(of: post) == .staff)
    }

    @Test
    func detailKeepsThePriceOnOneLine() {
        #expect(
            SceneWalkOffer.detail(partner: "店員", minPoints: 1, maxPoints: 5)
                == "她演店員，換個問法問你" + "\u{00A0}·\u{00A0}" + StorySuggestion.unbreakable("每回 1–5 點")
        )
    }
}
