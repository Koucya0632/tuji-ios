import Darwin
import Foundation
import Observation
import CryptoKit

@main
struct Main {
    @MainActor
    static func main() async throws {
        func check(_ condition: @autoclosure () -> Bool, _ message: String) {
            guard condition() else { fatalError(message) }
        }
        // This fixed unapproved content is isolated to one question; the missing
        // atlas dependency is supplied only in memory for decoder tests.
        let answerURL = URL(fileURLWithPath: "scripts/scenes/model-tests/fixtures/ic-topup05-answer.json")
        let answerBytes = try Data(contentsOf: answerURL)
        check(SHA256.hash(data: answerBytes).map { String(format: "%02x", $0) }.joined() == "445caeed20a4e0c8ce58f3ee0cae225df0b43a4e8e56e3d07a2e46df51796141", "answer fixture changed")
        var answerRoot = try JSONSerialization.jsonObject(with: answerBytes) as! [String: Any]
        let answerQuestions = answerRoot["questions"] as! [[String: Any]]
        var answerQuestion = answerQuestions.first { ($0["id"] as! String).hasSuffix("topup-05") }!
        answerQuestion["wordIds"] = [String]()
        answerRoot["questions"] = [answerQuestion]
        func decodeAnswer(_ root: [String: Any]) throws -> PracticeScene {
            try JSONDecoder().decode(PracticeScene.self, from: JSONSerialization.data(withJSONObject: root))
        }
        let answerScene = try decodeAnswer(answerRoot)
        let aq = answerScene.questions[0]
        check(aq.response.answer == aq.choices.first(where: { $0.correct })?.text, "answer differs from correct choice")
        check(aq.hidesPreviewContent && aq.lookLine == nil && aq.previewMeaning == nil, "answer preview is not protected")
        func rejectsAnswer(_ update: (inout [String: Any], inout [String: Any]) -> Void) {
            var root = answerRoot
            var q = answerQuestion
            update(&root, &q)
            root["questions"] = [q]
            check((try? decodeAnswer(root)) == nil, "invalid answer contract accepted")
        }
        rejectsAnswer { root, _ in root["schemaVersion"] = 3 }
        rejectsAnswer { _, q in q.removeValue(forKey: "wordReveal") }
        rejectsAnswer { _, q in q.removeValue(forKey: "beforeQuestion") }
        rejectsAnswer { _, q in q["kind"] = "listening" }
        rejectsAnswer { _, q in q["phrasings"] = [] }
        rejectsAnswer { _, q in
            var response = q["response"] as! [String: Any]
            response["text"] = "extra"
            q["response"] = response
        }
        rejectsAnswer { _, q in
            var response = q["response"] as! [String: Any]
            response["action"] = response["answer"]
            q["response"] = response
        }
        rejectsAnswer { _, q in
            var response = q["response"] as! [String: Any]
            response["audio"] = "extra.mp3"
            response["voice"] = "voice"
            q["response"] = response
        }
        rejectsAnswer { _, q in
            var response = q["response"] as! [String: Any]
            var answer = response["answer"] as! [String: Any]
            answer["en"] = "wrong"
            response["answer"] = answer
            q["response"] = response
        }
        check(SceneTranscriptLabel.key(for: .japan) == "顯示日文", "Japanese transcript label")
        check(SceneTranscriptLabel.key(for: .australia) == "顯示英文", "Australian transcript label")
        // The fake stop callback may synchronously start a newer request.
        var stoppedRequests: [Int] = []
        var reentrantLease: ScenePlaybackLease?
        let newerPresentation = UUID()
        let lease = ScenePlaybackLease { request in
            stoppedRequests.append(request)
            if request == 1 { reentrantLease?.retain(2, presentation: newerPresentation) }
        }
        reentrantLease = lease
        lease.retain(1, presentation: UUID())
        lease.revoke()
        check(stoppedRequests == [1], "old lease was not revoked")
        check(lease.request == 2 && lease.presentation == newerPresentation, "new request lost during reentrant stop")
        lease.revoke()
        check(stoppedRequests == [1, 2] && lease.request == nil, "new request was not subsequently revoked")

        let safety = "這是救生員在此例中的指示。若被離岸流困住，保持冷靜、漂浮，舉手並呼救，不要逆流硬游。"
        let safetyHans = "这是救生员在此例中的指示。如果被离岸流困住，保持冷静、漂浮，举手并呼救，不要逆流硬游。"
        func question(_ id: String, includeSafety: Bool) -> [String: Any] {
            var q: [String: Any] = [
                "id": id, "kind": "listening", "goal": ["zh-Hant": "g", "zh-Hans": "g"],
                "phrasings": [
                    [
                        "id": "\(id).p1",
                        "role": "first",
                        "speaker": "staff",
                        "text": "question",
                        "voice": "v",
                        "speed": "normal",
                        "ambience": false,
                        "audio": "x.mp3"
                    ],
                    [
                        "id": "\(id).p2",
                        "role": "review",
                        "speaker": "staff",
                        "text": "question",
                        "voice": "v",
                        "speed": "normal",
                        "ambience": false,
                        "audio": "y.mp3"
                    ],
                    [
                        "id": "\(id).p3",
                        "role": "review",
                        "speaker": "staff",
                        "text": "question",
                        "voice": "v",
                        "speed": "fast",
                        "ambience": true,
                        "audio": "z.mp3"
                    ]
                ],
                "choices": [
                    ["id": "a", "text": ["zh-Hant": "a", "zh-Hans": "a"], "correct": true],
                    ["id": "b", "text": ["zh-Hant": "b", "zh-Hans": "b"], "correct": false],
                    ["id": "c", "text": ["zh-Hant": "c", "zh-Hans": "c"], "correct": false]
                ],
                "response": ["text": "ok"], "explanation": ["zh-Hant": "e", "zh-Hans": "e"], "wordIds": []
            ]
            if includeSafety { q["safetyAfterAttempt"] = ["zh-Hant": safety, "zh-Hans": safetyHans] }
            return q
        }
        let reply: [String: Any] = [
            "id": "ok",
            "text": "ok",
            "meaning": ["zh-Hant": "好", "zh-Hans": "好"],
            "fits": true,
            "result": ["zh-Hant": "好", "zh-Hans": "好"]
        ]
        let step: [String: Any] = ["background": "x", "replies": [reply], "machine": ["kind": "payment"]]
        var sceneJSON: [String: Any] = [
            "schemaVersion": 4,
            "id": "s",
            "revision": 1,
            "destination": "australia",
            "audience": ["primary": "travel"],
            "access": "free",
            "title": ["zh-Hant": "t", "zh-Hans": "t"],
            "summary": ["zh-Hant": "s", "zh-Hans": "s"],
            "questions": [question("s.q0", includeSafety: true), question("s.q1", includeSafety: false)],
            "stage": ["routes": [], "steps": ["s.q0": step, "s.q1": step]]
        ]
        func decode(_ json: [String: Any]) throws -> PracticeScene {
            try JSONDecoder().decode(
                PracticeScene.self,
                from: JSONSerialization.data(withJSONObject: json)
            )
        }
        // Context-only illustrations are passive and valid only on schema 4 listening.
        var passiveContextJSON = sceneJSON
        passiveContextJSON.removeValue(forKey: "stage")
        var passiveContextQuestion = question("s.context", includeSafety: false)
        var passiveContextPhrasings = passiveContextQuestion["phrasings"] as! [[String: Any]]
        let passiveContextScreen: [String: Any] = [
            "heading": "Example app", "interaction": "context-only",
            "buttons": [
                ["choiceId": "a", "text": "Clock in"],
                ["choiceId": "b", "text": "Roster"],
                ["choiceId": "c", "text": "Help"]
            ]
        ]
        passiveContextPhrasings[0]["screen"] = passiveContextScreen
        passiveContextQuestion["phrasings"] = passiveContextPhrasings
        passiveContextJSON["questions"] = [passiveContextQuestion]
        let passiveContextScene = try decode(passiveContextJSON)
        check(passiveContextScene.questions[0].phrasings[0].screen?.interaction == .contextOnly, "context decode")
        check(passiveContextScene.questions[0].phrasings[1].screen == nil, "review no screen")
        for version in [3, 5] {
            var invalid = passiveContextJSON
            invalid["schemaVersion"] = version
            do { _ = try decode(invalid)
                fatalError("accepted context version")
            } catch is DecodingError {}
        }
        var passiveBadContext = passiveContextScreen
        passiveBadContext["choiceOrder"] = ["a", "b", "c"]
        passiveContextPhrasings[0]["screen"] = passiveBadContext
        passiveContextQuestion["phrasings"] = passiveContextPhrasings
        var passiveBadContextJSON = passiveContextJSON
        passiveBadContextJSON["questions"] = [passiveContextQuestion]
        do { _ = try decode(passiveBadContextJSON)
            fatalError("accepted context choice order")
        } catch is DecodingError {}
        passiveBadContext.removeValue(forKey: "choiceOrder")
        passiveBadContext["buttons"] = [["choiceId": "a", "text": "One"], ["choiceId": "a", "text": "Two"]]
        passiveContextPhrasings[0]["screen"] = passiveBadContext
        passiveContextQuestion["phrasings"] = passiveContextPhrasings
        passiveBadContextJSON["questions"] = [passiveContextQuestion]
        do { _ = try decode(passiveBadContextJSON)
            fatalError("accepted duplicate context choices")
        } catch is DecodingError {}
        // Read-only screens show separate localized choices in per-phrasing order.
        var readOnlyJSON = sceneJSON
        readOnlyJSON.removeValue(forKey: "stage")
        var readOnlyQuestion = question("s.readonly", includeSafety: false)
        readOnlyQuestion["kind"] = "screen"
        var readOnlyPhrasings = readOnlyQuestion["phrasings"] as! [[String: Any]]
        let orders = [["a", "c", "b"], ["b", "a", "c"], ["c", "b", "a"]]
        for index in readOnlyPhrasings.indices {
            readOnlyPhrasings[index]["speaker"] = "screen"
            readOnlyPhrasings[index]["text"] = NSNull()
            readOnlyPhrasings[index]["voice"] = NSNull()
            readOnlyPhrasings[index]["audio"] = NSNull()
            readOnlyPhrasings[index]["screen"] = [
                "heading": "Tap card",
                "buttons": [],
                "interaction": "read-only",
                "choiceOrder": orders[index]
            ]
        }
        readOnlyQuestion["phrasings"] = readOnlyPhrasings
        readOnlyJSON["questions"] = [readOnlyQuestion]
        let readOnlyScene = try decode(readOnlyJSON)
        for (index, phrasing) in readOnlyScene.questions[0].phrasings.enumerated() {
            check(
                readOnlyScene.questions[0].choices(for: phrasing.id).map(\.id) == orders[index],
                "read-only choice order"
            )
        }
        var voicedJSON = readOnlyJSON
        var voicedQuestion = readOnlyQuestion
        var voicedPhrasings = readOnlyPhrasings
        voicedPhrasings[0]["text"] = "Tap card"
        voicedPhrasings[0]["voice"] = "voice"
        voicedPhrasings[0]["audio"] = "s.readonly.p1.mp3"
        voicedQuestion["phrasings"] = voicedPhrasings
        voicedJSON["questions"] = [voicedQuestion]
        let voicedScene = try decode(voicedJSON)
        check(voicedScene.questions[0].phrasings[0].spoken?.text == "Tap card", "read-only speech incorrectly rejected")
        func rejectReadOnly(_ json: [String: Any], _ reason: String) throws {
            do { _ = try decode(json)
                fatalError("accepted invalid read-only: \(reason)")
            } catch is DecodingError {}
        }
        for schema in [3, 5] {
            var other = readOnlyJSON
            other["schemaVersion"] = schema
            try rejectReadOnly(other, "schema")
        }
        func modifiedScreen(_ mutate: (inout [String: Any]) -> Void) -> [String: Any] {
            var json = readOnlyJSON, q = readOnlyQuestion, ps = readOnlyPhrasings
            var screen = ps[0]["screen"] as! [String: Any]
            mutate(&screen)
            ps[0]["screen"] = screen
            q["phrasings"] = ps
            json["questions"] = [q]
            return json
        }
        try rejectReadOnly(modifiedScreen { $0["heading"] = " \n" }, "blank heading")
        try rejectReadOnly(modifiedScreen { $0["detail"] = " \n" }, "blank detail")
        var blankIDJSON = readOnlyJSON
        var blankIDQuestion = readOnlyQuestion
        var blankIDChoices = blankIDQuestion["choices"] as! [[String: Any]]
        blankIDChoices[0]["id"] = " \n"
        var blankIDPhrasings = readOnlyPhrasings
        for index in blankIDPhrasings.indices {
            var screen = blankIDPhrasings[index]["screen"] as! [String: Any]
            screen["choiceOrder"] = orders[index].map { $0 == "a" ? " \n" : $0 }
            blankIDPhrasings[index]["screen"] = screen
        }
        blankIDQuestion["choices"] = blankIDChoices
        blankIDQuestion["phrasings"] = blankIDPhrasings
        blankIDJSON["questions"] = [blankIDQuestion]
        try rejectReadOnly(blankIDJSON, "blank choice ID")
        try rejectReadOnly(modifiedScreen { $0["choiceOrder"] = ["a", "a", "b"] }, "duplicate order")
        try rejectReadOnly(modifiedScreen { $0["choiceOrder"] = ["a", "b"] }, "missing choice")
        try rejectReadOnly(modifiedScreen { $0["choiceOrder"] = NSNull() }, "null order")
        try rejectReadOnly(modifiedScreen { $0["interaction"] = "other" }, "unknown interaction")
        try rejectReadOnly(modifiedScreen { $0["interaction"] = NSNull() }, "order without mode")
        try rejectReadOnly(modifiedScreen { $0["buttons"] = [["choiceId": "a", "text": "a"]] }, "nonempty buttons")
        var badKind = readOnlyJSON
        var badQuestion = readOnlyQuestion
        badQuestion["kind"] = "listening"
        badKind["questions"] = [badQuestion]
        try rejectReadOnly(badKind, "kind")
        var badCorrect = readOnlyJSON
        badQuestion = readOnlyQuestion
        var badChoices = badQuestion["choices"] as! [[String: Any]]
        badChoices[0]["correct"] = false
        badQuestion["choices"] = badChoices
        badCorrect["questions"] = [badQuestion]
        try rejectReadOnly(badCorrect, "correct choice")
        var badText = readOnlyJSON
        badQuestion = readOnlyQuestion
        badChoices = badQuestion["choices"] as! [[String: Any]]
        badChoices[0]["text"] = ["zh-Hant": "", "zh-Hans": "x"]
        badQuestion["choices"] = badChoices
        badText["questions"] = [badQuestion]
        try rejectReadOnly(badText, "blank translation")
        var badMachine = readOnlyJSON
        badMachine["stage"] = ["routes": [], "steps": ["s.readonly": step]]
        try rejectReadOnly(badMachine, "machine")
        var nullLegacy = readOnlyJSON
        var legacyQuestion = readOnlyQuestion
        var legacyPhrasings = readOnlyPhrasings
        for index in legacyPhrasings.indices {
            var screen = legacyPhrasings[index]["screen"] as! [String: Any]
            screen["interaction"] = NSNull()
            screen["choiceOrder"] = NSNull()
            screen["heading"] = " \n"
            screen["detail"] = " \n"
            legacyPhrasings[index]["screen"] = screen
        }
        legacyQuestion["phrasings"] = legacyPhrasings
        nullLegacy["questions"] = [legacyQuestion]
        nullLegacy["schemaVersion"] = 3
        _ = try decode(nullLegacy)
        let action = #"{"action":{"zh-Hant":"傳講義","zh-Hans":"传讲义","en":"Pass the handout"},"text":null,"audio":null,"voice":null}"#
        let actionResponse = try JSONDecoder().decode(SceneResponse.self, from: Data(action.utf8))
        check(actionResponse.action?.zhHant == "傳講義" && actionResponse.clip == nil, "action decoding")
        let both = #"{"action":{"zh-Hant":"傳","zh-Hans":"传"},"text":"say"}"#
        do { _ = try JSONDecoder().decode(SceneResponse.self, from: Data(both.utf8))
            fatalError("action and text accepted")
        } catch is DecodingError {}
        var speakerJSON = sceneJSON
        var speakerQuestions = [question("s.q0", includeSafety: false), question("s.q1", includeSafety: false)]
        var firstPhrasings = speakerQuestions[0]["phrasings"] as! [[String: Any]]
        firstPhrasings[0]["speaker"] = "lifeguard"
        speakerQuestions[0]["phrasings"] = firstPhrasings
        speakerJSON["questions"] = speakerQuestions
        let lifeguardScene = try decode(speakerJSON)
        check(lifeguardScene.hasLifeguard, "schema4 lifeguard not detected")
        for version in [3, 5] {
            speakerJSON["schemaVersion"] = version
            do { _ = try decode(speakerJSON)
                fatalError("non-schema4 accepted lifeguard")
            } catch is DecodingError {}
        }
        speakerJSON["schemaVersion"] = 4
        firstPhrasings[0]["speaker"] = "unknown-future-role"
        speakerQuestions[0]["phrasings"] = firstPhrasings
        speakerJSON["questions"] = speakerQuestions
        do { _ = try decode(speakerJSON)
            fatalError("unknown speaker accepted")
        } catch is DecodingError {}
        var normalJSON = sceneJSON
        normalJSON["schemaVersion"] = 3
        normalJSON["destination"] = "japan"
        normalJSON["questions"] = [question("s.q0", includeSafety: false), question("s.q1", includeSafety: false)]
        let normal = try decode(normalJSON)
        var cached: PracticeScene?
        var loads = 0
        let loaded = await SceneWalkSceneResolver.resolve(id: normal.id, lookup: { cached }, load: {
            loads += 1
            cached = normal
        })
        check(loaded?.id == normal.id && loads == 1, "empty catalog did not await normal scene")
        let missing = await SceneWalkSceneResolver.resolve(id: normal.id, lookup: { nil }, load: { loads += 1 })
        check(missing == nil, "unknown scene accepted")
        let rejected = await SceneWalkSceneResolver.resolve(id: lifeguardScene.id, lookup: { lifeguardScene }, load: {
            fatalError("unsupported scene triggered loading")
        })
        check(rejected == nil, "lifeguard scene accepted")
        var customerJSON = sceneJSON
        var customerQuestions = [question("s.q0", includeSafety: false), question("s.q1", includeSafety: false)]
        var customerPhrasings = customerQuestions[0]["phrasings"] as! [[String: Any]]
        for i in customerPhrasings.indices {
            customerPhrasings[i]["speaker"] = "customer"
        }
        customerQuestions[0]["phrasings"] = customerPhrasings
        customerJSON["questions"] = customerQuestions
        let customerScene = try decode(customerJSON)
        check(customerScene.hasUnsupportedWalkSpeaker, "customer walk restriction missing")
        check(customerScene.questions[0].firstPhrasing?.speaker == .customer, "first customer speaker missing")
        check(
            customerScene.questions[0].phrasings.filter { $0.role == .review }.allSatisfy { $0.speaker == .customer },
            "review customer speaker missing"
        )
        let customerQuestion = customerScene.questions[0]
        let firstCustomer = ScenePractice.phrasing(for: customerQuestion, progress: QuestionProgress(), mode: .first)
        var dueCustomer = QuestionProgress()
        dueCustomer.stage = .awaitingReview(due: LocalDay(year: 2000, month: 1, day: 1))
        let reviewCustomer = ScenePractice.phrasing(for: customerQuestion, progress: dueCustomer, mode: .review)
        check(
            firstCustomer?.speaker == .customer && reviewCustomer?.speaker == .customer,
            "customer speaker lost in first or review planner"
        )
        for schema in [3, 5] {
            customerJSON["schemaVersion"] = schema
            do { _ = try decode(customerJSON)
                fatalError("non-schema4 accepted customer")
            } catch is DecodingError {}
        }
        var managerJSON = sceneJSON
        var managerQuestions = [question("s.q0", includeSafety: false), question("s.q1", includeSafety: false)]
        var managerPhrasings = managerQuestions[0]["phrasings"] as! [[String: Any]]
        for i in managerPhrasings.indices {
            managerPhrasings[i]["speaker"] = "manager"
        }
        managerQuestions[0]["phrasings"] = managerPhrasings
        managerJSON["questions"] = managerQuestions
        let managerScene = try decode(managerJSON)
        check(managerScene.hasUnsupportedWalkSpeaker, "manager walk restriction missing")
        check(managerScene.questions[0].firstPhrasing?.speaker == .manager, "first manager speaker missing")
        check(
            managerScene.questions[0].phrasings.filter { $0.role == .review }.allSatisfy { $0.speaker == .manager },
            "review manager speaker missing"
        )
        let managerQuestion = managerScene.questions[0]
        let firstManager = ScenePractice.phrasing(for: managerQuestion, progress: QuestionProgress(), mode: .first)
        var dueManager = QuestionProgress()
        dueManager.stage = .awaitingReview(due: LocalDay(year: 2000, month: 1, day: 1))
        let reviewManager = ScenePractice.phrasing(for: managerQuestion, progress: dueManager, mode: .review)
        check(
            firstManager?.speaker == .manager && reviewManager?.speaker == .manager,
            "manager speaker lost in first or review planner"
        )
        for schema in [3, 5] {
            managerJSON["schemaVersion"] = schema
            do { _ = try decode(managerJSON)
                fatalError("non-schema4 accepted manager")
            } catch is DecodingError {}
        }
        var supervisorJSON = sceneJSON
        var supervisorQuestions = [question("s.q0", includeSafety: false), question("s.q1", includeSafety: false)]
        var supervisorPhrasings = supervisorQuestions[0]["phrasings"] as! [[String: Any]]
        for i in supervisorPhrasings.indices {
            supervisorPhrasings[i]["speaker"] = "supervisor"
        }
        supervisorQuestions[0]["phrasings"] = supervisorPhrasings
        supervisorJSON["questions"] = supervisorQuestions
        let supervisorScene = try decode(supervisorJSON)
        check(supervisorScene.hasUnsupportedWalkSpeaker, "supervisor walk restriction missing")
        check(supervisorScene.questions[0].firstPhrasing?.speaker == .supervisor, "first supervisor speaker missing")
        check(
            supervisorScene.questions[0].phrasings.filter { $0.role == .review }
                .allSatisfy { $0.speaker == .supervisor },
            "review supervisor speaker missing"
        )
        let supervisorQuestion = supervisorScene.questions[0]
        let firstSupervisor = ScenePractice.phrasing(
            for: supervisorQuestion,
            progress: QuestionProgress(),
            mode: .first
        )
        var dueSupervisor = QuestionProgress()
        dueSupervisor.stage = .awaitingReview(due: LocalDay(year: 2000, month: 1, day: 1))
        let reviewSupervisor = ScenePractice.phrasing(for: supervisorQuestion, progress: dueSupervisor, mode: .review)
        check(
            firstSupervisor?.speaker == .supervisor && reviewSupervisor?.speaker == .supervisor,
            "supervisor speaker lost in first or review planner"
        )
        for schema in [3, 5] {
            supervisorJSON["schemaVersion"] = schema
            do { _ = try decode(supervisorJSON)
                fatalError("non-schema4 accepted supervisor")
            } catch is DecodingError {}
        }
        var guestJSON = sceneJSON
        var guestQuestions = [question("s.q0", includeSafety: false), question("s.q1", includeSafety: false)]
        var guestPhrasings = guestQuestions[0]["phrasings"] as! [[String: Any]]
        for i in guestPhrasings.indices {
            guestPhrasings[i]["speaker"] = "guest"
        }
        guestQuestions[0]["phrasings"] = guestPhrasings
        guestJSON["questions"] = guestQuestions
        let guestScene = try decode(guestJSON)
        check(guestScene.hasUnsupportedWalkSpeaker, "guest walk restriction missing")
        check(guestScene.questions[0].firstPhrasing?.speaker == .guest, "first guest speaker missing")
        check(
            guestScene.questions[0].phrasings.filter { $0.role == .review }
                .allSatisfy { $0.speaker == .guest },
            "review guest speaker missing"
        )
        let guestQuestion = guestScene.questions[0]
        let firstGuest = ScenePractice.phrasing(
            for: guestQuestion,
            progress: QuestionProgress(),
            mode: .first
        )
        var dueGuest = QuestionProgress()
        dueGuest.stage = .awaitingReview(due: LocalDay(year: 2000, month: 1, day: 1))
        let reviewGuest = ScenePractice.phrasing(for: guestQuestion, progress: dueGuest, mode: .review)
        check(
            firstGuest?.speaker == .guest && reviewGuest?.speaker == .guest,
            "guest speaker lost in first or review planner"
        )
        for schema in [3, 5] {
            guestJSON["schemaVersion"] = schema
            do { _ = try decode(guestJSON)
                fatalError("non-schema4 accepted guest")
            } catch is DecodingError {}
        }
        var tutorJSON = sceneJSON
        var tutorQuestions = [question("s.q0", includeSafety: false), question("s.q1", includeSafety: false)]
        var tutorPhrasings = tutorQuestions[0]["phrasings"] as! [[String: Any]]
        for i in tutorPhrasings.indices {
            tutorPhrasings[i]["speaker"] = "tutor"
        }
        tutorQuestions[0]["phrasings"] = tutorPhrasings
        tutorJSON["questions"] = tutorQuestions
        let tutorScene = try decode(tutorJSON)
        check(tutorScene.hasUnsupportedWalkSpeaker, "tutor walk restriction missing")
        check(tutorScene.questions[0].firstPhrasing?.speaker == .tutor, "first tutor speaker missing")
        check(
            tutorScene.questions[0].phrasings.filter { $0.role == .review }
                .allSatisfy { $0.speaker == .tutor },
            "review tutor speaker missing"
        )
        let tutorQuestion = tutorScene.questions[0]
        let firstTutor = ScenePractice.phrasing(
            for: tutorQuestion,
            progress: QuestionProgress(),
            mode: .first
        )
        var dueTutor = QuestionProgress()
        dueTutor.stage = .awaitingReview(due: LocalDay(year: 2000, month: 1, day: 1))
        let reviewTutor = ScenePractice.phrasing(for: tutorQuestion, progress: dueTutor, mode: .review)
        check(
            firstTutor?.speaker == .tutor && reviewTutor?.speaker == .tutor,
            "tutor speaker lost in first or review planner"
        )
        for schema in [3, 5] {
            tutorJSON["schemaVersion"] = schema
            do { _ = try decode(tutorJSON)
                fatalError("non-schema4 accepted tutor")
            } catch is DecodingError {}
        }
        var headTenantJSON = sceneJSON
        var headTenantQuestions = [question("s.q0", includeSafety: false), question("s.q1", includeSafety: false)]
        var headTenantPhrasings = headTenantQuestions[0]["phrasings"] as! [[String: Any]]
        for i in headTenantPhrasings.indices {
            headTenantPhrasings[i]["speaker"] = "headTenant"
        }
        headTenantQuestions[0]["phrasings"] = headTenantPhrasings
        headTenantJSON["questions"] = headTenantQuestions
        let headTenantScene = try decode(headTenantJSON)
        check(headTenantScene.hasUnsupportedWalkSpeaker, "headTenant walk restriction missing")
        check(headTenantScene.questions[0].firstPhrasing?.speaker == .headTenant, "first headTenant speaker missing")
        check(
            headTenantScene.questions[0].phrasings.filter { $0.role == .review }
                .allSatisfy { $0.speaker == .headTenant },
            "review headTenant speaker missing"
        )
        let headTenantQuestion = headTenantScene.questions[0]
        let firstHeadTenant = ScenePractice.phrasing(
            for: headTenantQuestion,
            progress: QuestionProgress(),
            mode: .first
        )
        var dueHeadTenant = QuestionProgress()
        dueHeadTenant.stage = .awaitingReview(due: LocalDay(year: 2000, month: 1, day: 1))
        let reviewHeadTenant = ScenePractice.phrasing(for: headTenantQuestion, progress: dueHeadTenant, mode: .review)
        check(
            firstHeadTenant?.speaker == .headTenant && reviewHeadTenant?.speaker == .headTenant,
            "headTenant speaker lost in first or review planner"
        )
        for schema in [3, 5] {
            headTenantJSON["schemaVersion"] = schema
            do { _ = try decode(headTenantJSON)
                fatalError("non-schema4 accepted headTenant")
            } catch is DecodingError {}
        }
        var coworkerJSON = sceneJSON
        var coworkerQuestions = [question("s.q0", includeSafety: false), question("s.q1", includeSafety: false)]
        var coworkerPhrasings = coworkerQuestions[0]["phrasings"] as! [[String: Any]]
        for i in coworkerPhrasings.indices {
            coworkerPhrasings[i]["speaker"] = "coworker"
        }
        coworkerQuestions[0]["phrasings"] = coworkerPhrasings
        coworkerJSON["questions"] = coworkerQuestions
        let coworkerScene = try decode(coworkerJSON)
        check(coworkerScene.hasUnsupportedWalkSpeaker, "coworker walk restriction missing")
        check(coworkerScene.questions[0].firstPhrasing?.speaker == .coworker, "first coworker speaker missing")
        check(
            coworkerScene.questions[0].phrasings.filter { $0.role == .review }
                .allSatisfy { $0.speaker == .coworker },
            "review coworker speaker missing"
        )
        let coworkerQuestion = coworkerScene.questions[0]
        let firstCoworker = ScenePractice.phrasing(
            for: coworkerQuestion,
            progress: QuestionProgress(),
            mode: .first
        )
        var dueCoworker = QuestionProgress()
        dueCoworker.stage = .awaitingReview(due: LocalDay(year: 2000, month: 1, day: 1))
        let reviewCoworker = ScenePractice.phrasing(for: coworkerQuestion, progress: dueCoworker, mode: .review)
        check(
            firstCoworker?.speaker == .coworker && reviewCoworker?.speaker == .coworker,
            "coworker speaker lost in first or review planner"
        )
        for schema in [3, 5] {
            coworkerJSON["schemaVersion"] = schema
            do { _ = try decode(coworkerJSON)
                fatalError("non-schema4 accepted coworker")
            } catch is DecodingError {}
        }
        var stationStaffJSON = sceneJSON
        var stationStaffQuestions = [question("s.q0", includeSafety: false), question("s.q1", includeSafety: false)]
        var stationStaffPhrasings = stationStaffQuestions[0]["phrasings"] as! [[String: Any]]
        for i in stationStaffPhrasings.indices {
            stationStaffPhrasings[i]["speaker"] = "stationStaff"
        }
        stationStaffQuestions[0]["phrasings"] = stationStaffPhrasings
        stationStaffJSON["questions"] = stationStaffQuestions
        let stationStaffScene = try decode(stationStaffJSON)
        check(stationStaffScene.hasUnsupportedWalkSpeaker, "stationStaff walk restriction missing")
        check(
            stationStaffScene.questions[0].firstPhrasing?.speaker == .stationStaff,
            "first stationStaff speaker missing"
        )
        check(
            stationStaffScene.questions[0].phrasings.filter { $0.role == .review }
                .allSatisfy { $0.speaker == .stationStaff },
            "review stationStaff speaker missing"
        )
        let stationStaffQuestion = stationStaffScene.questions[0]
        let firstStationStaff = ScenePractice.phrasing(
            for: stationStaffQuestion,
            progress: QuestionProgress(),
            mode: .first
        )
        var dueStationStaff = QuestionProgress()
        dueStationStaff.stage = .awaitingReview(due: LocalDay(year: 2000, month: 1, day: 1))
        let reviewStationStaff = ScenePractice.phrasing(
            for: stationStaffQuestion,
            progress: dueStationStaff,
            mode: .review
        )
        check(
            firstStationStaff?.speaker == .stationStaff && reviewStationStaff?.speaker == .stationStaff,
            "stationStaff speaker lost in first or review planner"
        )
        for schema in [3, 5] {
            stationStaffJSON["schemaVersion"] = schema
            do { _ = try decode(stationStaffJSON)
                fatalError("non-schema4 accepted stationStaff")
            } catch is DecodingError {}
        }
        for (wire, expected) in [
            ("driver", Phrasing.Speaker.driver),
            ("announcement", .announcement),
            ("teacher", .teacher),
            ("seniorColleague", .seniorColleague)
        ] {
            var transportJSON = sceneJSON
            var transportQuestions = [question("s.q0", includeSafety: false), question("s.q1", includeSafety: false)]
            var transportPhrasings = transportQuestions[0]["phrasings"] as! [[String: Any]]
            for i in transportPhrasings.indices {
                transportPhrasings[i]["speaker"] = wire
            }
            transportQuestions[0]["phrasings"] = transportPhrasings
            transportJSON["questions"] = transportQuestions
            let scene = try decode(transportJSON)
            check(scene.hasUnsupportedWalkSpeaker, "transport speaker must reject walk")
            let q = scene.questions[0]
            check(q.firstPhrasing?.speaker == expected, "first transport speaker missing")
            check(
                q.phrasings.filter { $0.role == .review }.allSatisfy { $0.speaker == expected },
                "review speaker missing"
            )
            check(
                ScenePractice.phrasing(for: q, progress: QuestionProgress(), mode: .first)?.speaker == expected,
                "first planner"
            )
            var due = QuestionProgress()
            due.stage = .awaitingReview(due: LocalDay(year: 2000, month: 1, day: 1))
            check(ScenePractice.phrasing(for: q, progress: due, mode: .review)?.speaker == expected, "review planner")
            for schema in [3, 5] {
                transportJSON["schemaVersion"] = schema
                do { _ = try decode(transportJSON)
                    fatalError("non-schema4 accepted transport role")
                } catch is DecodingError {}
            }
        }
        check(
            Phrasing.Speaker.driver != .stationStaff && Phrasing.Speaker.announcement != .driver,
            "distinct transport roles"
        )
        check(Phrasing.Speaker.stationStaff != .staff, "stationStaff and staff must be distinct")
        check(Phrasing.Speaker.coworker != .manager, "coworker and manager must be distinct")
        check(Phrasing.Speaker.headTenant != .guest, "headTenant and guest must be distinct")
        check(Phrasing.Speaker.tutor != .staff, "tutor and staff must be distinct")
        check(Phrasing.Speaker.guest != .customer, "guest and customer must be distinct")
        check(Phrasing.Speaker.supervisor != .manager, "supervisor and manager must be distinct")
        var debtBook = SceneProgressBook()
        let debtSceneID = SceneID(rawValue: "s")
        let debtQuestionID = SceneQuestionID(rawValue: "s.q0")
        debtBook.skippedQuestions[debtSceneID] = [debtQuestionID]
        let debtBytes = try JSONEncoder().encode(debtBook)
        let debtRoundTrip = try JSONDecoder().decode(SceneProgressBook.self, from: debtBytes)
        check(debtRoundTrip.skippedQuestions[debtSceneID] == [debtQuestionID], "existing skip debt lost")
        var legacyBook = try JSONSerialization.jsonObject(with: debtBytes) as! [String: Any]
        legacyBook.removeValue(forKey: "skippedQuestions")
        let oldBook = try JSONDecoder().decode(
            SceneProgressBook.self,
            from: JSONSerialization.data(withJSONObject: legacyBook)
        )
        check(oldBook.skippedQuestions.isEmpty, "legacy progress did not default empty debt")
        let scene = try decode(sceneJSON)
        sceneJSON["schemaVersion"] = 3
        do { _ = try decode(sceneJSON)
            fatalError("schema3 accepted safety")
        } catch is DecodingError {}
        sceneJSON["schemaVersion"] = 5
        do { _ = try decode(sceneJSON)
            fatalError("schema5 accepted safety")
        } catch is DecodingError {}
        let dir = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        defer { try? FileManager.default.removeItem(at: dir) }

        // Existing skipped debt remains readable and is cleared only when the
        // normal completion event occurs; this branch offers no skip operation.
        var debtSceneJSON = sceneJSON
        debtSceneJSON["schemaVersion"] = 4
        debtSceneJSON.removeValue(forKey: "stage")
        let debtScene = try decode(debtSceneJSON)
        let debtDirectory = dir.appendingPathComponent("preserved-debt")
        let debtAccount = UUID()
        let debtStore = SceneProgressStore(directory: debtDirectory)
        debtStore.use(account: debtAccount)
        debtStore.update { book in book.skippedQuestions[debtScene.id] = [debtScene.questions[0].id] }
        let debtSession = ScenePracticeSession(scene: debtScene, store: debtStore)
        check(debtSession.currentQuestion?.id == debtScene.questions[0].id, "existing debt not planned")
        check(debtSession.answer("a", presentation: debtSession.presentationID), "normal debt completion rejected")
        check(debtStore.book.skippedQuestions[debtScene.id] == nil, "completed debt not cleared")
        debtSession.close()
        let debtReopened = SceneProgressStore(directory: debtDirectory)
        debtReopened.use(account: debtAccount)
        check(debtReopened.book.skippedQuestions[debtScene.id] == nil, "completed debt not cleared on disk")

        /// A different or empty route cannot mark a scene complete while a
        /// previously stored skipped question remains owed.
        func makeRoute(_ questions: [String]) throws -> StageRoute {
            let copy = ["zh-Hant": "route", "zh-Hans": "route"]
            let json: [String: Any] = [
                "id": "other",
                "title": copy,
                "intent": copy,
                "enter": copy,
                "questions": questions
            ]
            return try JSONDecoder().decode(StageRoute.self, from: JSONSerialization.data(withJSONObject: json))
        }
        let otherRoute = try makeRoute([debtScene.questions[1].id.rawValue])
        let emptyRoute = try makeRoute([])
        for hasDebt in [true, false] {
            let routeStore = SceneProgressStore(directory: dir.appendingPathComponent("route-\(hasDebt)"))
            routeStore.use(account: UUID())
            if hasDebt { routeStore.update { $0.skippedQuestions[debtScene.id] = [debtScene.questions[0].id] } }
            let routeSession = ScenePracticeSession(scene: debtScene, store: routeStore, route: otherRoute)
            let token = routeSession.presentationID
            check(routeSession.answer("a", presentation: token), "other route answer")
            routeSession.next(presentation: token)
            guard case let .finished(summary) = routeSession.phase else { fatalError("other route not finished") }
            check(summary.pendingSkipCount == (hasDebt ? 1 : 0), "other route debt summary")
            check(
                routeStore.book.finishedScenes.contains(debtScene.id) == !hasDebt,
                "other route completion ignored debt"
            )
            routeSession.close()
            let emptyStore = SceneProgressStore(directory: dir.appendingPathComponent("empty-route-\(hasDebt)"))
            emptyStore.use(account: UUID())
            if hasDebt { emptyStore.update { $0.skippedQuestions[debtScene.id] = [debtScene.questions[0].id] } }
            let emptySession = ScenePracticeSession(scene: debtScene, store: emptyStore, route: emptyRoute)
            guard case let .finished(emptySummary) = emptySession.phase else { fatalError("empty route phase") }
            check(emptySummary.pendingSkipCount == (hasDebt ? 1 : 0), "empty route debt summary")
            check(
                emptyStore.book.finishedScenes.contains(debtScene.id) == !hasDebt,
                "empty route completion ignored debt"
            )
            emptySession.close()
        }
        let historyStore = SceneProgressStore(directory: dir.appendingPathComponent("debt-history"))
        historyStore.use(account: UUID())
        historyStore.update { book in
            book.finishedScenes.insert(debtScene.id)
            book.skippedQuestions[debtScene.id] = [debtScene.questions[0].id]
        }
        let historySession = ScenePracticeSession(scene: debtScene, store: historyStore, route: emptyRoute)
        check(historyStore.book.finishedScenes.contains(debtScene.id), "historical completion was erased")
        guard case let .finished(historySummary) = historySession.phase else { fatalError("history phase") }
        check(historySummary.pendingSkipCount == 1, "historical completion hid pending debt")
        historySession.close()

        // Shared fixture is intentionally incomplete: never mutate its bytes or
        // pretend missing word IDs exist. Test-only placeholders enable the real
        // decoder/session after asserting that unmodified decoding must fail.
        let fixturePath = "scripts/scenes/model-tests/fixtures/au-tutorial-action-schema4.json"
        let fixtureBytes = try Data(contentsOf: URL(fileURLWithPath: fixturePath))
        let fixtureSHA = SHA256.hash(data: fixtureBytes).map { String(format: "%02x", $0) }.joined()
        check(fixtureSHA == "8ea87f98dd950a44001d2a407c0132a8146ec451a7ce69e34c6fe02b602efc53", "fixture SHA mismatch")
        do {
            _ = try JSONDecoder().decode(PracticeScene.self, from: fixtureBytes)
            fatalError("incomplete fixture unexpectedly decoded")
        } catch let DecodingError.keyNotFound(key, _) {
            check(key.stringValue == "wordIds", "raw fixture failed for unexpected missing key")
        }
        var fixtureObject = try JSONSerialization.jsonObject(with: fixtureBytes) as! [String: Any]
        var fixtureQuestions = fixtureObject["questions"] as! [[String: Any]]
        var missingWordIDs = Set<String>()
        for i in fixtureQuestions.indices where fixtureQuestions[i]["wordIds"] == nil {
            missingWordIDs.insert(fixtureQuestions[i]["id"] as! String)
            fixtureQuestions[i]["wordIds"] = [String]()
        }
        check(
            missingWordIDs == Set([
                "au-tutorial.tutorial-01",
                "au-tutorial.tutorial-02",
                "au-tutorial.tutorial-04",
                "au-tutorial.tutorial-05",
                "au-tutorial.tutorial-06"
            ]),
            "fixture wordIds gap changed"
        )
        let portalQuestion = fixtureQuestions.first { ($0["id"] as? String) == "au-tutorial.tutorial-03" }!
        check((portalQuestion["wordIds"] as? [String]) == ["student-portal"], "existing portal word ID changed")
        fixtureObject["questions"] = fixtureQuestions
        var reverted = fixtureObject
        var revertedQuestions = fixtureQuestions
        for i in revertedQuestions.indices where missingWordIDs.contains(revertedQuestions[i]["id"] as! String) {
            revertedQuestions[i].removeValue(forKey: "wordIds")
        }
        reverted["questions"] = revertedQuestions
        let originalObject = try JSONSerialization.jsonObject(with: fixtureBytes)
        let originalCanonical = try JSONSerialization.data(withJSONObject: originalObject, options: [.sortedKeys])
        let revertedCanonical = try JSONSerialization.data(withJSONObject: reverted, options: [.sortedKeys])
        check(originalCanonical == revertedCanonical, "memory scaffold altered other fixture fields")
        let tutorial = try JSONDecoder().decode(
            PracticeScene.self,
            from: JSONSerialization.data(withJSONObject: fixtureObject)
        )
        check(SceneShelf.supportedSchemas == 3...3, "schema4 shelf unexpectedly enabled")
        check(tutorial.questions.count == 6, "tutorial question count")
        let expectedActions: [String: (String, String)] = [
            "au-tutorial.tutorial-01": ("與另外兩人組隊", "与另外两人组队"),
            "au-tutorial.tutorial-02": ("看第 4 張", "看第 4 张"),
            "au-tutorial.tutorial-03": ("上傳至 student portal", "上传至 student portal"),
            "au-tutorial.tutorial-05": ("透過 portal 申請延期", "通过 portal 申请延期")
        ]
        let tutorialStore = SceneProgressStore(directory: dir.appendingPathComponent("tutorial"))
        tutorialStore.use(account: UUID())
        let tutorialSession = ScenePracticeSession(scene: tutorial, store: tutorialStore)
        var visited = Set<String>()
        while let q = tutorialSession.currentQuestion {
            let id = q.id.rawValue
            check(visited.insert(id).inserted, "tutorial repeated first practice")
            check(
                tutorialSession.currentStep?.mode == .first && tutorialSession.currentStep?.phrasing.speaker == .tutor,
                "tutorial first mode/speaker"
            )
            let token = tutorialSession.presentationID
            check(!tutorialSession.canReplayResponse(presentation: token), "response revealed before answer")
            let wrong = q.choices.first { !$0.correct }!
            let right = q.choices.first { $0.correct }!
            check(tutorialSession.answer(wrong.id, presentation: token), "tutorial wrong answer rejected")
            if case .practising(_, .answeredWrong) = tutorialSession.phase {}
            else { fatalError("wrong answer did not remain retryable") }
            check(!tutorialSession.canReplayResponse(presentation: token), "response revealed on wrong answer")
            check(tutorialSession.answer(right.id, presentation: token), "tutorial retry rejected")
            if case .practising(_, .revealed(firstTry: false)) = tutorialSession.phase {}
            else { fatalError("retry did not reveal") }
            check(tutorialSession.canReplayResponse(presentation: token), "response not revealed after correct")
            if let expected = expectedActions[id] {
                check(
                    q.response.action?.zhHant == expected.0 && q.response.action?.zhHans == expected.1,
                    "action content mismatch"
                )
                check(q.response.clip == nil && q.response.text.isEmpty, "action invented spoken response")
            } else {
                let spoken = ["au-tutorial.tutorial-04": "Friday, five p.m.", "au-tutorial.tutorial-06": "Here."]
                check(
                    q.response.action == nil && q.response.clip != nil && q.response.text == spoken[id],
                    "spoken response lost"
                )
            }
            tutorialSession.next(presentation: token)
            check(!tutorialSession.canReplayResponse(presentation: token), "old response available after next")
        }
        check(visited.count == 6, "tutorial first session incomplete")
        tutorialSession.close()
        tutorialStore.update { book in
            for q in tutorial.questions {
                var progress = book.progress(q.id)
                progress.stage = .awaitingReview(due: LocalDay(year: 2000, month: 1, day: 1))
                book.questions[q.id] = progress
            }
        }
        let tutorialReview = ScenePracticeSession(scene: tutorial, store: tutorialStore)
        check(
            tutorialReview.steps.count == 6 && tutorialReview.steps
                .allSatisfy { $0.mode == .review && $0.phrasing.speaker == .tutor },
            "tutorial review planning"
        )
        var reviewed = Set<String>()
        while let q = tutorialReview.currentQuestion {
            check(reviewed.insert(q.id.rawValue).inserted, "tutorial repeated review")
            let token = tutorialReview.presentationID
            check(!tutorialReview.canReplayResponse(presentation: token), "review response visible before answer")
            check(
                tutorialReview.answer(q.choices.first { $0.correct }!.id, presentation: token),
                "review answer rejected"
            )
            check(tutorialReview.canReplayResponse(presentation: token), "review response not revealed")
            if expectedActions[q.id.rawValue] != nil { check(q.response.clip == nil, "review action gained audio") }
            tutorialReview.next(presentation: token)
            check(!tutorialReview.canReplayResponse(presentation: token), "stale review response")
        }
        check(reviewed.count == 6, "tutorial review incomplete")
        tutorialReview.close()
        // Synthetic before-question contexts, including a screen and staged machine.
        let context: [String: Any] = ["zh-Hant": "context", "zh-Hans": "context"]
        var contextQ0 = question("s.q0", includeSafety: true)
        contextQ0["beforeQuestion"] = context
        var contextQ1 = question("s.q1", includeSafety: false)
        contextQ1["beforeQuestion"] = context
        contextQ1["kind"] = "screen"
        var screenPhrasings = contextQ1["phrasings"] as! [[String: Any]]
        for i in screenPhrasings.indices {
            screenPhrasings[i]["screen"] = ["heading": "example", "buttons": [["choiceId": "a", "text": "a"]]]
        }
        contextQ1["phrasings"] = screenPhrasings
        var contextJSON = sceneJSON
        contextJSON["schemaVersion"] = 4
        contextJSON["questions"] = [contextQ0, contextQ1]
        let contextScene = try decode(contextJSON)
        check(!contextScene.questions[1].showsPracticeGoal, "screen goal exposed with context")
        check(scene.questions[1].showsPracticeGoal, "legacy screen goal hidden")
        for schema in [3, 5] {
            var other = contextJSON
            other["schemaVersion"] = schema
            do { _ = try decode(other)
                fatalError("context accepted outside schema4")
            } catch is DecodingError {}
        }
        var missingEnglish = contextJSON
        missingEnglish["destination"] = "japan"
        do { _ = try decode(missingEnglish)
            fatalError("Japanese context without English accepted")
        } catch is DecodingError {}
        var blankQuestion = contextQ0
        blankQuestion["beforeQuestion"] = ["zh-Hant": " \n", "zh-Hans": "context"]
        var blankJSON = contextJSON
        blankJSON["questions"] = [blankQuestion, contextQ1]
        do { _ = try decode(blankJSON)
            fatalError("blank context accepted")
        } catch is DecodingError {}
        var nullQuestion = question("s.q0", includeSafety: false)
        nullQuestion["beforeQuestion"] = NSNull()
        var legacyJSON = sceneJSON
        legacyJSON["schemaVersion"] = 3
        legacyJSON["questions"] = [nullQuestion, question("s.q1", includeSafety: false)]
        let legacy = try decode(legacyJSON)
        check(legacy.questions[0].beforeQuestion == nil, "legacy null rejected")
        let contextStore = SceneProgressStore(directory: dir.appendingPathComponent("context"))
        contextStore.use(account: UUID())
        let contextual = ScenePracticeSession(scene: contextScene, store: contextStore)
        let firstContext = contextual.presentationID
        let beforeBook = contextStore.book
        check(contextual.awaitingBeforeQuestion, "context missing before first question")
        check(!contextual.isCurrentPresentation(firstContext), "audio allowed before start")
        check(!contextual.skip(presentation: firstContext), "skip accepted before context confirmation")
        check(!contextual.answer("a", presentation: firstContext), "choice accepted before start")
        check(!contextual.reply("ok", presentation: firstContext), "staged reply accepted before start")
        check(!contextual.finish(.paid(.card, change: 0), presentation: firstContext), "machine accepted before start")
        check(!contextual.noteHint(presentation: firstContext), "hint accepted before start")
        check(contextual.askAgain(presentation: firstContext) == nil, "replay allowed before start")
        check(contextStore.book == beforeBook, "context events changed progress")
        check(contextual.beginQuestion(presentation: firstContext), "valid start rejected")
        check(!contextual.beginQuestion(presentation: firstContext), "duplicate start accepted")
        check(contextual.answer("b", presentation: firstContext), "wrong rejected after start")
        check(
            !contextual.awaitingBeforeQuestion && contextual.visibleSafetyAfterAttempt != nil,
            "retry re-gated or safety hidden"
        )
        check(contextual.answer("a", presentation: firstContext), "retry rejected")
        contextual.next(presentation: firstContext)
        let secondContext = contextual.presentationID
        check(contextual.awaitingBeforeQuestion, "screen context missing after next")
        check(!contextual.beginQuestion(presentation: firstContext), "old start accepted on new screen")
        check(!contextual.answer("a", presentation: secondContext), "screen choice accepted before start")
        check(contextual.beginQuestion(presentation: secondContext), "screen start rejected")
        check(contextual.answer("a", presentation: secondContext), "screen answer rejected after start")
        // A real staged route with both a reply and a machine: the route's
        // entry and the context confirmation are separate gates.
        let routeText: [String: String] = ["zh-Hant": "route intent", "zh-Hans": "route intent"]
        let enterText: [String: String] = ["zh-Hant": "enter route", "zh-Hans": "enter route"]
        let route: [String: Any] = [
            "id": "r", "title": routeText, "intent": routeText, "enter": enterText,
            "questions": ["s.q0", "s.q1"]
        ]
        var stagedJSON = contextJSON
        stagedJSON["stage"] = ["routes": [route], "steps": ["s.q0": step, "s.q1": step]]
        let stagedScene = try decode(stagedJSON)
        guard let stagedRoute = stagedScene.stage?.defaultRoute else { fatalError("missing staged route") }
        check(
            stagedRoute.intent.zhHant == "route intent" && stagedRoute.enter.zhHant == "enter route",
            "route copy lost"
        )
        let stagedStore = SceneProgressStore(directory: dir.appendingPathComponent("staged-context"))
        stagedStore.use(account: UUID())
        let staged = ScenePracticeSession(scene: stagedScene, store: stagedStore, route: stagedRoute)
        let stagedToken = staged.presentationID
        let stagedBook = stagedStore.book
        var fakePlayback = 0
        func tryStagedPlayback() {
            if staged.isCurrentPresentation(stagedToken) { fakePlayback += 1 }
        }
        check(staged.awaitingStageEntry && staged.awaitingBeforeQuestion, "route entry gate missing")
        tryStagedPlayback()
        check(!staged.skip(presentation: stagedToken), "staged skip accepted before context")
        check(!staged.beginQuestion(presentation: stagedToken), "context started before route entry")
        check(!staged.reply("ok", presentation: stagedToken), "staged reply before entry")
        check(!staged.finish(.paid(.card, change: 0), presentation: stagedToken), "staged machine before entry")
        check(stagedStore.book == stagedBook && fakePlayback == 0, "entry gate allowed side effect")
        check(staged.enterStage(presentation: stagedToken), "route entry rejected")
        check(!staged.awaitingStageEntry && staged.awaitingBeforeQuestion, "context skipped after entry")
        tryStagedPlayback()
        check(!staged.reply("ok", presentation: stagedToken), "staged reply before context confirmation")
        check(!staged.finish(.paid(.card, change: 0), presentation: stagedToken), "machine before context confirmation")
        check(stagedStore.book == stagedBook && fakePlayback == 0, "context gate allowed side effect")
        check(staged.beginQuestion(presentation: stagedToken), "staged context start rejected")
        tryStagedPlayback()
        check(fakePlayback == 1, "staged playback positive control failed")
        check(staged.reply("ok", presentation: stagedToken), "valid staged reply rejected")
        staged.next(presentation: stagedToken)
        let stagedScreenToken = staged.presentationID
        check(staged.awaitingBeforeQuestion && !staged.awaitingStageEntry, "next context repeated route entry")
        check(!staged.currentQuestion!.showsPracticeGoal, "staged screen leaked legacy goal")
        check(!staged.finish(.paid(.card, change: 0), presentation: stagedScreenToken), "next machine before context")
        check(staged.beginQuestion(presentation: stagedScreenToken), "next screen start rejected")
        check(staged.finish(.paid(.card, change: 0), presentation: stagedScreenToken), "valid machine finish rejected")
        let switchedStore = SceneProgressStore(directory: dir.appendingPathComponent("switched-context"))
        switchedStore.use(account: UUID())
        let switched = ScenePracticeSession(scene: contextScene, store: switchedStore)
        let oldContext = switched.presentationID
        switchedStore.use(account: UUID())
        let newAccountBook = switchedStore.book
        check(!switched.beginQuestion(presentation: oldContext), "old account began context")
        check(switchedStore.book == newAccountBook, "old context mutated new account")
        let legacyStore = SceneProgressStore(directory: dir.appendingPathComponent("legacy-context"))
        legacyStore.use(account: UUID())
        let legacySession = ScenePracticeSession(scene: legacy, store: legacyStore)
        check(!legacySession.awaitingBeforeQuestion, "legacy question unexpectedly gated")
        check(legacySession.isCurrentPresentation(legacySession.presentationID), "legacy question cannot start")
        let reviewStore = SceneProgressStore(directory: dir.appendingPathComponent("review-context"))
        reviewStore.use(account: UUID())
        reviewStore.update { book in
            for question in contextScene.questions {
                var progress = QuestionProgress()
                progress.stage = .awaitingReview(due: LocalDay(year: 2000, month: 1, day: 1))
                book.questions[question.id] = progress
            }
        }
        let reviewing = ScenePracticeSession(scene: contextScene, store: reviewStore)
        check(reviewing.currentStep?.mode == .review && reviewing.awaitingBeforeQuestion, "review lacked context")
        check(reviewing.beginQuestion(presentation: reviewing.presentationID), "review start rejected")
        reviewing.close()
        check(!reviewing.beginQuestion(presentation: reviewing.presentationID), "closed context start accepted")
        // An injected sink and scheduler exercise the production request gate and
        // lease without loading AVFoundation or starting any audio.
        var gate = SpeechRequestGate()
        var output: [String] = []
        var scheduled: [() -> Void] = []
        func schedule(_ request: Int, _ value: String) {
            scheduled.append { if gate.permits(request) { output.append(value) } }
        }
        let playback = ScenePlaybackLease { request in
            if gate.permits(request) { gate.cancel()
                output.append("stop")
            }
        }
        let audioStore = SceneProgressStore(directory: dir.appendingPathComponent("audio"))
        let audioA = UUID(), audioB = UUID()
        audioStore.use(account: audioA)
        let audioSession = ScenePracticeSession(scene: scene, store: audioStore, onInvalidate: { playback.revoke() })
        let token = audioSession.presentationID
        let oldRequest = gate.begin()
        playback.retain(oldRequest, presentation: token)
        schedule(oldRequest, "late success")
        schedule(oldRequest, "late fallback")
        schedule(oldRequest, "late completion")
        check(audioSession.answer("a", presentation: token), "audio fixture answer")
        audioSession.next(presentation: token)
        scheduled.forEach { $0() }
        check(output == ["stop"], "old question delayed playback escaped")
        let replay = gate.begin()
        playback.retain(replay, presentation: audioSession.presentationID)
        let sameQuestionReplay = gate.begin()
        playback.retain(sameQuestionReplay, presentation: audioSession.presentationID)
        check(!gate.permits(replay) && gate.permits(sameQuestionReplay), "same-question replay generation")
        audioStore.use(account: audioB)
        check(!gate.permits(sameQuestionReplay), "account switch retained audio")
        audioStore.use(account: audioA)
        check(!gate.permits(sameQuestionReplay), "A-B-A revived audio")
        let previous = ScenePracticeSession(scene: scene, store: audioStore, onInvalidate: { playback.revoke() })
        let previousAudio = gate.begin()
        playback.retain(previousAudio, presentation: previous.presentationID)
        let otherFeature = gate.begin()
        playback.revoke()
        check(gate.permits(otherFeature), "old scene stopped another feature")
        let beforeTakeover = gate.begin()
        playback.retain(beforeTakeover, presentation: previous.presentationID)
        let newLease = ScenePlaybackLease { request in if gate.permits(request) { gate.cancel() } }
        let newSession = ScenePracticeSession(scene: scene, store: audioStore, onInvalidate: { newLease.revoke() })
        check(!gate.permits(beforeTakeover), "practice takeover did not stop prior request")
        let newAudio = gate.begin()
        newLease.retain(newAudio, presentation: UUID())
        playback.revoke()
        check(gate.permits(newAudio), "old page close stopped new practice")
        newSession.close()
        check(!gate.permits(newAudio), "current practice did not stop")
        check(!newSession.isCurrentPresentation(newSession.presentationID), "closed presentation revived")
        let currentRequest = gate.begin()
        schedule(currentRequest, "current fallback")
        scheduled.last?()
        check(output.last == "current fallback", "current fallback rejected")
        schedule(currentRequest, "current success")
        scheduled.last?()
        check(output.last == "current success", "current success rejected")
        // A fake click checks the actual detail appearance/owner guard before
        // it reaches the fake player; no SpeechService or AV code is compiled.
        var detail = SceneDetailPlaybackGuard()
        let detailA = detail.generation
        let detailOwnerA = UUID(), detailOwnerB = UUID()
        var fakeStarts = 0
        func click(_ generation: UUID, _ owner: UUID, _ currentOwner: UUID) {
            if detail.permits(generation: generation, owner: owner, currentOwner: currentOwner) { fakeStarts += 1 }
        }
        click(detailA, detailOwnerA, detailOwnerA)
        check(fakeStarts == 1, "detail current click rejected")
        click(detailA, detailOwnerA, detailOwnerB)
        check(fakeStarts == 1, "detail old account click started audio")
        check(
            detail.disappear(generation: detailA, owner: detailOwnerA, currentOwner: detailOwnerA),
            "detail disappear rejected"
        )
        click(detailA, detailOwnerA, detailOwnerA)
        check(fakeStarts == 1, "hidden detail click started audio")
        detail.appear()
        let detailB = detail.generation
        click(detailA, detailOwnerA, detailOwnerA)
        check(fakeStarts == 1, "old detail click revived")
        click(detailB, detailOwnerB, detailOwnerB)
        check(fakeStarts == 2, "new detail click rejected")
        check(
            !detail.disappear(generation: detailB, owner: detailOwnerA, currentOwner: detailOwnerB),
            "old account dispose closed current appearance"
        )
        let detailNewRequest = gate.begin()
        let detailLease = ScenePlaybackLease { request in if gate.permits(request) { gate.cancel() } }
        detailLease.retain(detailNewRequest, presentation: detailB)
        if detail
            .disappear(generation: detailA, owner: detailOwnerA, currentOwner: detailOwnerB) { detailLease.revoke() }
        check(gate.permits(detailNewRequest), "old dispose stopped new owner playback")
        check(
            detail.permits(generation: detailB, owner: detailOwnerB, currentOwner: detailOwnerB),
            "old dispose invalidated new owner"
        )
        let store = SceneProgressStore(directory: dir)
        store.use(account: UUID())
        let session = ScenePracticeSession(scene: scene, store: store)
        let old = session.presentationID
        check(session.visibleSafetyAfterAttempt == nil, "before safety")
        check(!session.canReplayResponse(presentation: old), "response playable before reveal")
        check(session.answer("b", presentation: old), "wrong accepted")
        check(session.visibleSafetyAfterAttempt?.zhHant == safety, "wrong safety")
        check(session.answer("a", presentation: old), "retry accepted")
        check(session.visibleSafetyAfterAttempt?.zhHans == safetyHans, "correct safety")
        check(session.canReplayResponse(presentation: old), "current revealed response rejected")
        let revealedBook = store.book
        let revealedPhase = session.phase
        check(session.askAgain(presentation: old) == nil, "revealed askAgain returned spoken line")
        check(!session.noteHint(presentation: old), "revealed hint accepted")
        check(store.book == revealedBook && session.phase == revealedPhase, "revealed hint/replay changed state")
        session.next(presentation: session.presentationID)
        let phase = session.phase
        let book = store.book
        check(!session.answer("a", presentation: old), "stale choice accepted")
        check(!session.reply("ok", presentation: old), "stale reply accepted")
        check(!session.finish(.paid(.card, change: 0), presentation: old), "stale machine accepted")
        check(!session.noteHint(presentation: old), "stale hint accepted")
        check(session.askAgain(presentation: old) == nil, "stale replay returned audio line")
        check(!session.isCurrentPresentation(old), "stale playback still authorized")
        check(!session.canReplayResponse(presentation: old), "stale response playback authorized")
        check(
            session.phase == phase && store.book == book && session.visibleSafetyAfterAttempt == nil,
            "stale changed state"
        )
        let current = session.presentationID
        check(session.isCurrentPresentation(current), "current playback incorrectly rejected")
        check(session.askAgain(presentation: current) != nil, "current replay positive control failed")
        check(session.noteHint(presentation: current), "current hint positive control failed")
        check(!session.reply("bad", presentation: current), "unknown reply accepted")
        check(!session.finish(.age(.yes), presentation: current), "wrong machine accepted")
        check(session.reply("ok", presentation: current), "valid reply rejected")
        let bRevealed = session.phase
        let bBook = store.book
        session.next(presentation: old)
        check(session.phase == bRevealed && store.book == bBook, "stale next advanced revealed next question")
        let other = ScenePracticeSession(scene: scene, store: store)
        let afterTakeover = store.book
        check(!session.reply("ok", presentation: current), "old session remained owner")
        session.next(presentation: session.presentationID)
        check(store.book == afterTakeover, "old session changed takeover progress")
        let otherPhase = other.phase
        check(!other.answer("a", presentation: current) && other.phase == otherPhase, "cross-session accepted")
        func hintState(_ session: ScenePracticeSession) -> [String] {
            let values = Mirror(reflecting: session).children.filter { ["hinted", "helped"].contains($0.label ?? "") }
            check(values.count == 2, "hint state unavailable to test")
            return values.map { String(reflecting: $0.value) }
        }
        let ownerA = UUID(), ownerB = UUID()
        let ownershipStore = SceneProgressStore(directory: dir.appendingPathComponent("owners"))
        ownershipStore.use(account: ownerA)
        let oldSession = ScenePracticeSession(scene: scene, store: ownershipStore)
        let oldToken = oldSession.presentationID
        check(oldSession.answer("b", presentation: oldToken), "owner wrong")
        check(oldSession.visibleSafetyAfterAttempt != nil, "owner safety missing")
        check(
            oldSession.askAgain(presentation: oldSession.presentationID) != nil,
            "valid replay positive control returned nil"
        )
        let ownerDir = dir.appendingPathComponent("owners")
        let fileA = ownerDir.appendingPathComponent(ownerA.uuidString.lowercased() + ".json")
        let fileB = ownerDir.appendingPathComponent(ownerB.uuidString.lowercased() + ".json")
        let bytesA = try Data(contentsOf: fileA)
        ownershipStore.use(account: ownerB)
        let activeB = ScenePracticeSession(scene: scene, store: ownershipStore)
        let bytesB = try Data(contentsOf: fileB)
        let bookB = ownershipStore.book
        let oldPhase = oldSession.phase
        let oldHints = hintState(oldSession)
        check(oldSession.visibleSafetyAfterAttempt == nil, "old safety visible under B")
        check(!oldSession.answer("a", presentation: oldToken), "old session answered B")
        oldSession.next(presentation: oldSession.presentationID)
        oldSession.noteHint(presentation: oldSession.presentationID)
        check(
            oldSession.askAgain(presentation: oldSession.presentationID) == nil,
            "old session returned spoken line under B"
        )
        check(oldSession.phase == oldPhase, "old session changed phase under B")
        check(hintState(oldSession) == oldHints, "old session changed hints under B")
        check(ownershipStore.book == bookB, "old session mutated B")
        let afterBFileA = try Data(contentsOf: fileA)
        let afterBFileB = try Data(contentsOf: fileB)
        check(afterBFileA == bytesA && afterBFileB == bytesB, "old events modified A/B files")
        check(activeB.phase == .practising(step: 0, .presenting), "old event changed active B")
        ownershipStore.use(account: ownerA)
        let bookA = ownershipStore.book
        check(!oldSession.answer("a", presentation: oldToken), "old session revived after A-B-A")
        oldSession.next(presentation: oldSession.presentationID)
        oldSession.noteHint(presentation: oldSession.presentationID)
        check(
            oldSession.askAgain(presentation: oldSession.presentationID) == nil,
            "old session returned spoken line after A-B-A"
        )
        check(oldSession.phase == oldPhase, "old session changed phase after A-B-A")
        check(hintState(oldSession) == oldHints, "old session changed hints after A-B-A")
        check(ownershipStore.book == bookA && oldSession.visibleSafetyAfterAttempt == nil, "A-B-A leaked")
        let afterAFileA = try Data(contentsOf: fileA)
        let afterAFileB = try Data(contentsOf: fileB)
        check(afterAFileA == bytesA && afterAFileB == bytesB, "A-B-A stale event modified files")
        let freshOwner = ScenePracticeSession(scene: scene, store: ownershipStore)
        let beforeOld = ownershipStore.book
        oldSession.next(presentation: oldSession.presentationID)
        check(ownershipStore.book == beforeOld, "old next changed fresh session")
        check(freshOwner.answer("a", presentation: freshOwner.presentationID), "fresh owner rejected")
        ownershipStore.reset()
        let signedOutBook = ownershipStore.book
        check(!freshOwner.answer("a", presentation: freshOwner.presentationID), "reset session accepted")
        check(ownershipStore.book == signedOutBook, "reset session mutated store")

        // Skip leaves progress owed; it does not reveal an answer or complete the pass.
        var skipJSON = sceneJSON
        skipJSON["schemaVersion"] = 4
        skipJSON.removeValue(forKey: "stage")
        let skipScene = try decode(skipJSON)
        let skipDir = dir.appendingPathComponent("skip")
        let account = UUID()
        let skipStore = SceneProgressStore(directory: skipDir)
        skipStore.use(account: account)
        let skipped = ScenePracticeSession(scene: skipScene, store: skipStore)
        let originalToken = skipped.presentationID
        let originalQuestion = skipped.currentQuestion!.id
        let originalProgress = skipStore.book.progress(originalQuestion)
        check(skipped.skip(presentation: originalToken), "skip rejected")
        check(skipped.visibleSafetyAfterAttempt?.zhHant == safety, "skip safety not immediate")
        check(skipStore.book.progress(originalQuestion) == originalProgress, "skip changed question progress")
        check(skipStore.book.skippedQuestions[skipScene.id]?.contains(originalQuestion) == true, "skip debt missing")
        check(!skipped.answer("a", presentation: originalToken), "old answer after skip")
        check(skipped.askAgain(presentation: skipped.presentationID) == nil, "skip allowed replay")
        check(!skipped.noteHint(presentation: skipped.presentationID), "skip allowed hint")
        check(!skipped.canReplayResponse(presentation: skipped.presentationID), "skip revealed response")
        skipped.next(presentation: skipped.presentationID)
        check(skipped.currentQuestion?.id != originalQuestion, "skip failed to advance")
        check(skipped.visibleSafetyAfterAttempt == nil, "skip safety leaked to next question")
        let second = skipped.presentationID
        check(skipped.answer("a", presentation: second), "second question answer")
        skipped.next(presentation: second)
        guard case let .finished(summary) = skipped.phase else { fatalError("skip pass did not finish") }
        check(summary.pendingSkipCount == 1 && summary.results.count == 1, "skipped question appeared as completed")
        check(!skipStore.book.finishedScenes.contains(skipScene.id), "skipped pass marked scene complete")
        skipped.close()
        let reopenedStore = SceneProgressStore(directory: skipDir)
        reopenedStore.use(account: account)
        let reopened = ScenePracticeSession(scene: skipScene, store: reopenedStore)
        check(reopened.currentQuestion?.id == originalQuestion, "skipped question not owed after reopen")
        check(reopened.answer("a", presentation: reopened.presentationID), "answer skipped question")
        check(reopenedStore.book.skippedQuestions[skipScene.id] == nil, "completed question still owed")
        reopened.close()
        let wrongStore = SceneProgressStore(directory: dir.appendingPathComponent("skip-after-wrong"))
        wrongStore.use(account: UUID())
        let wrongSkip = ScenePracticeSession(scene: skipScene, store: wrongStore)
        let wrongToken = wrongSkip.presentationID
        let wrongQuestion = wrongSkip.currentQuestion!.id
        check(wrongSkip.answer("b", presentation: wrongToken), "wrong before skip rejected")
        check(wrongSkip.skip(presentation: wrongToken), "skip after wrong rejected")
        check(wrongStore.book.progress(wrongQuestion).stage == .new, "wrong then skip counted completion")
        check(wrongSkip.visibleSafetyAfterAttempt?.zhHant == safety, "wrong then skip safety missing")
        wrongSkip.close()
        // The final skipped question must show safety before ending this pass.
        var lastJSON = skipJSON
        lastJSON["questions"] = [question("last.q0", includeSafety: false), question("last.q1", includeSafety: true)]
        let lastScene = try decode(lastJSON)
        let lastStore = SceneProgressStore(directory: dir.appendingPathComponent("skip-last"))
        lastStore.use(account: UUID())
        let last = ScenePracticeSession(scene: lastScene, store: lastStore)
        let firstToken = last.presentationID
        check(last.answer("a", presentation: firstToken), "last-skip first answer")
        last.next(presentation: firstToken)
        let lastToken = last.presentationID
        check(last.skip(presentation: lastToken), "last skip rejected")
        check(last.visibleSafetyAfterAttempt?.zhHant == safety, "last skip ended before safety")
        check(!last.answer("a", presentation: lastToken), "last skip accepted stale answer")
        last.next(presentation: last.presentationID)
        guard case let .finished(lastSummary) = last.phase else { fatalError("last skip did not finish") }
        check(
            lastSummary.pendingSkipCount == 1 && !lastStore.book.finishedScenes.contains(lastScene.id),
            "last skip marked complete"
        )
        last.close()
        // Obsolete account callbacks cannot skip the new account's question.
        let staleStore = SceneProgressStore(directory: dir.appendingPathComponent("skip-owner"))
        staleStore.use(account: UUID())
        let staleSkip = ScenePracticeSession(scene: skipScene, store: staleStore)
        let staleToken = staleSkip.presentationID
        staleStore.use(account: UUID())
        let currentBook = staleStore.book
        check(
            !staleSkip.skip(presentation: staleToken) && staleStore.book == currentBook,
            "old owner skipped new account"
        )
        staleSkip.close()
        // Audio cancellation may synchronously switch owner; the old skip must stop.
        let audioSwitchStore = SceneProgressStore(directory: dir.appendingPathComponent("skip-audio-owner"))
        let audioOwnerA = UUID()
        let audioOwnerB = UUID()
        audioSwitchStore.use(account: audioOwnerA)
        var audioSwitched = false
        var audioSwitchArmed = false
        let audioSwitch = ScenePracticeSession(scene: skipScene, store: audioSwitchStore, onInvalidate: {
            guard audioSwitchArmed, !audioSwitched else { return }
            audioSwitched = true
            audioSwitchStore.use(account: audioOwnerB)
        })
        audioSwitchArmed = true
        check(!audioSwitch.skip(presentation: audioSwitch.presentationID), "old skip survived audio owner switch")
        check(audioSwitchStore.accountId == audioOwnerB, "audio switch owner lost")
        check(audioSwitchStore.book.skippedQuestions.isEmpty, "old skip altered new account")
        audioSwitch.close()
        // A pending ID not present in this pass cannot be silently completed.
        let pendingStore = SceneProgressStore(directory: dir.appendingPathComponent("skip-other-route"))
        pendingStore.use(account: UUID())
        pendingStore.update { $0.skippedQuestions[skipScene.id] = [SceneQuestionID(rawValue: "other-route-question")] }
        let pendingSession = ScenePracticeSession(scene: skipScene, store: pendingStore)
        while pendingSession.currentQuestion != nil {
            let token = pendingSession.presentationID
            check(pendingSession.answer("a", presentation: token), "pending route answer")
            pendingSession.next(presentation: token)
        }
        guard case let .finished(pendingSummary) = pendingSession.phase else { fatalError("pending pass") }
        check(
            pendingSummary.pendingSkipCount == 1 && !pendingStore.book.finishedScenes.contains(skipScene.id),
            "other pending skip silently completed"
        )
        pendingSession.close()
        // A previously mastered rehearsal remains owed without erasing earned progress.
        let rehearsalStore = SceneProgressStore(directory: dir.appendingPathComponent("skip-rehearsal"))
        rehearsalStore.use(account: UUID())
        rehearsalStore.update { book in
            for q in skipScene.questions {
                book.questions[q.id] = QuestionProgress(stage: .reviewed)
            }
            book.finishedScenes.insert(skipScene.id)
        }
        let rehearsal = ScenePracticeSession(scene: skipScene, store: rehearsalStore)
        let mastered = rehearsal.currentQuestion!.id
        let priorProgress = rehearsalStore.book.progress(mastered)
        check(rehearsal.skip(presentation: rehearsal.presentationID), "rehearsal skip rejected")
        check(rehearsalStore.book.progress(mastered) == priorProgress, "rehearsal skip erased earned progress")
        check(rehearsalStore.book.finishedScenes.contains(skipScene.id), "rehearsal skip erased history")
        check(
            ScenePractice.plan(skipScene, book: rehearsalStore.book, today: LocalDay(year: 2026, month: 12, day: 20))
                .contains { skipScene.questions[$0.questionIndex].id == mastered },
            "skipped rehearsal not planned"
        )
        rehearsal.close()
        let blocked = dir.appendingPathComponent("blocked")
        try FileManager.default.createDirectory(at: blocked, withIntermediateDirectories: true)
        let failure = SceneProgressStore(directory: blocked)
        failure.use(account: UUID())
        try FileManager.default.removeItem(at: blocked)
        try Data("x".utf8).write(to: blocked)
        let failed = ScenePracticeSession(scene: scene, store: failure)
        check(failed.answer("a", presentation: failed.presentationID), "failed-store answer")
        check(failed.visibleSafetyAfterAttempt?.zhHant == safety, "failed-store safety hidden")
        let skipBlocked = dir.appendingPathComponent("skip-blocked")
        try FileManager.default.createDirectory(at: skipBlocked, withIntermediateDirectories: true)
        let skipFailure = SceneProgressStore(directory: skipBlocked)
        skipFailure.use(account: UUID())
        try FileManager.default.removeItem(at: skipBlocked)
        try Data("x".utf8).write(to: skipBlocked)
        let failedSkip = ScenePracticeSession(scene: skipScene, store: skipFailure)
        check(failedSkip.skip(presentation: failedSkip.presentationID), "failed-store skip rejected")
        check(failedSkip.visibleSafetyAfterAttempt?.zhHant == safety, "failed-store skip safety hidden")
        check(skipFailure.progressSaveFailed, "failed skip must report unsaved progress")
        let morePending = SceneID(rawValue: "more-pending")
        skipFailure.update { $0.finishedScenes.insert(morePending) }
        check(skipFailure.progressSaveFailed, "additional pending change cleared warning")
        try FileManager.default.removeItem(at: skipBlocked)
        try FileManager.default.createDirectory(at: skipBlocked, withIntermediateDirectories: true)
        skipFailure.update { _ in }
        check(skipFailure.progressSaveFailed, "unsaved progress should await an explicit retry")
        skipFailure.retrySave(account: skipFailure.accountId!, ownerEpoch: skipFailure.ownerEpoch)
        check(!skipFailure.progressSaveFailed, "successful retry did not clear warning")
        check(skipFailure.book.skippedQuestions[skipScene.id]?.isEmpty == false, "later save lost skipped debt")
        let recoveredSkip = SceneProgressStore(directory: skipBlocked)
        recoveredSkip.use(account: skipFailure.accountId!)
        check(recoveredSkip.book.finishedScenes.contains(morePending), "retry lost later pending change")
        check(recoveredSkip.book.skippedQuestions[skipScene.id]?.isEmpty == false, "retry did not save skipped debt")
        check((try? FileManager.default.contentsOfDirectory(atPath: blocked.path)) == nil, "failure fixture invalid")
        let corruptDirectory = dir.appendingPathComponent("corrupt")
        try FileManager.default.createDirectory(at: corruptDirectory, withIntermediateDirectories: true)
        let missingProgress = SceneProgressStore(directory: corruptDirectory)
        missingProgress.use(account: UUID())
        check(!missingProgress.progressReadFailed, "missing file must start a new book")
        let unreadableAccount = UUID()
        let unreadablePath = corruptDirectory
            .appendingPathComponent(unreadableAccount.uuidString.lowercased() + ".json")
        try FileManager.default.createDirectory(at: unreadablePath, withIntermediateDirectories: true)
        let unreadable = SceneProgressStore(directory: corruptDirectory)
        unreadable.use(account: unreadableAccount)
        check(unreadable.progressReadFailed, "read I/O failure not rejected")
        unreadable.update { $0.finishedScenes.insert(scene.id) }
        var remainsDirectory: ObjCBool = false
        check(
            FileManager.default
                .fileExists(atPath: unreadablePath.path, isDirectory: &remainsDirectory) && remainsDirectory.boolValue,
            "unreadable file path was overwritten"
        )
        let corruptAccount = UUID()
        let corruptFile = corruptDirectory.appendingPathComponent(corruptAccount.uuidString.lowercased() + ".json")
        let corruptBytes = Data("{broken".utf8)
        try corruptBytes.write(to: corruptFile)
        let corrupt = SceneProgressStore(directory: corruptDirectory)
        corrupt.use(account: corruptAccount)
        check(corrupt.progressReadFailed, "corrupt book not rejected")
        corrupt.update { $0.finishedScenes.insert(scene.id) }
        let corruptSession = ScenePracticeSession(scene: scene, store: corrupt)
        check(
            !corruptSession.answer("a", presentation: corruptSession.presentationID),
            "corrupt store accepted an answer"
        )
        let afterCorrupt = try Data(contentsOf: corruptFile)
        check(afterCorrupt == corruptBytes, "corrupt bytes overwritten")
        let failedEpoch = corrupt.ownerEpoch
        corrupt.use(account: corruptAccount)
        check(corrupt.ownerEpoch == failedEpoch, "same-account appearance invalidated the error page")
        let restored = try JSONEncoder().encode(SceneProgressBook())
        try restored.write(to: corruptFile)
        corrupt.retryRead(account: corruptAccount, ownerEpoch: UUID())
        check(corrupt.progressReadFailed, "stale retry unexpectedly recovered")
        corrupt.retryRead(account: corruptAccount, ownerEpoch: failedEpoch)
        check(!corrupt.progressReadFailed, "read retry did not recover")
        check(!corruptSession.answer("a", presentation: corruptSession.presentationID), "retry revived old session")
        let reentrantA = UUID()
        let reentrantB = UUID()
        let reentrantFile = corruptDirectory.appendingPathComponent(reentrantA.uuidString.lowercased() + ".json")
        try corruptBytes.write(to: reentrantFile)
        let reentrantStore = SceneProgressStore(directory: corruptDirectory)
        reentrantStore.use(account: reentrantB)
        reentrantStore.update { $0.finishedScenes.insert(scene.id) }
        reentrantStore.use(account: reentrantA)
        let reentrantEpoch = reentrantStore.ownerEpoch
        try restored.write(to: reentrantFile)
        _ = reentrantStore.claimPractice { reentrantStore.use(account: reentrantB) }
        reentrantStore.retryRead(account: reentrantA, ownerEpoch: reentrantEpoch)
        check(reentrantStore.accountId == reentrantB, "retry changed newer owner")
        check(reentrantStore.book.finishedScenes.contains(scene.id), "retry replaced newer owner's book")
        _ = reentrantStore.claimPractice { reentrantStore.use(account: reentrantA) }
        reentrantStore.use(account: UUID())
        check(reentrantStore.accountId == reentrantA, "older use replaced newer callback owner")
        _ = reentrantStore.claimPractice { reentrantStore.use(account: reentrantB) }
        reentrantStore.reset()
        check(reentrantStore.accountId == reentrantB, "older reset signed out newer callback owner")
        check(reentrantStore.book.finishedScenes.contains(scene.id), "reset lost newer callback owner's book")
        let observeDirectory = dir.appendingPathComponent("reentrant-load-observation")
        let observeA = UUID()
        let observeB = UUID()
        let seedObserve = SceneProgressStore(directory: observeDirectory)
        seedObserve.use(account: observeA)
        seedObserve.update { $0.finishedScenes.insert(SceneID(rawValue: "only-a")) }
        seedObserve.use(account: observeB)
        seedObserve.update { $0.finishedScenes.insert(SceneID(rawValue: "only-b")) }
        let observedStore = SceneProgressStore(directory: observeDirectory)
        observedStore.use(account: UUID())
        withObservationTracking {
            _ = observedStore.book
        } onChange: {
            MainActor.assumeIsolated { observedStore.use(account: observeB) }
        }
        observedStore.use(account: observeA)
        check(observedStore.accountId == observeB, "observer's newer owner lost")
        check(observedStore.book.finishedScenes == [SceneID(rawValue: "only-b")], "observer's newer book overwritten")
        let epochObserved = SceneProgressStore(directory: observeDirectory)
        epochObserved.use(account: UUID())
        var epochObserverFired = false
        withObservationTracking {
            _ = epochObserved.ownerEpoch
        } onChange: {
            MainActor.assumeIsolated {
                guard !epochObserverFired else { return }
                epochObserverFired = true
                epochObserved.use(account: observeB)
            }
        }
        epochObserved.use(account: observeA)
        check(epochObserved.accountId == observeB, "owner-epoch observer's newer account overwritten")
        check(
            epochObserved.book.finishedScenes == [SceneID(rawValue: "only-b")],
            "owner-epoch observer's book overwritten"
        )
        let accountObserved = SceneProgressStore(directory: observeDirectory)
        accountObserved.use(account: UUID())
        var accountObserverFired = false
        withObservationTracking {
            _ = accountObserved.accountId
        } onChange: {
            MainActor.assumeIsolated {
                guard !accountObserverFired else { return }
                accountObserverFired = true
                accountObserved.use(account: observeB)
            }
        }
        accountObserved.use(account: observeA)
        check(accountObserved.accountId == observeB, "account observer's newer owner overwritten")
        check(
            accountObserved.book.finishedScenes == [SceneID(rawValue: "only-b")],
            "account observer's book overwritten"
        )
        let competingDirectory = dir.appendingPathComponent("competing")
        let competingAccount = UUID()
        let competingFirst = SceneProgressStore(directory: competingDirectory)
        let competingStale = SceneProgressStore(directory: competingDirectory)
        competingFirst.use(account: competingAccount)
        competingStale.use(account: competingAccount)
        competingFirst.update { $0.finishedScenes.insert(scene.id) }
        let competingFile = competingDirectory
            .appendingPathComponent(competingAccount.uuidString.lowercased() + ".json")
        let currentBytes = try Data(contentsOf: competingFile)
        competingStale.update { $0.finishedScenes.insert(SceneID(rawValue: "pending-scene")) }
        let afterCompeting = try Data(contentsOf: competingFile)
        check(afterCompeting == currentBytes, "stale store overwrote newer progress")
        check(competingStale.progressSaveFailed, "stale store did not report unsaved progress")
        check(competingStale.saveStatus == .conflict, "stale store did not report conflict")
        competingStale.retrySave(account: competingAccount, ownerEpoch: UUID())
        check(competingStale.saveStatus == .conflict, "stale epoch changed conflict")
        competingStale.retrySave(account: competingAccount, ownerEpoch: competingStale.ownerEpoch)
        let afterConflictRetry = try Data(contentsOf: competingFile)
        check(afterConflictRetry == currentBytes, "conflict retry overwrote newer progress")
        let competingLock = competingFile.appendingPathExtension("lock")
        let heldConflict = open(competingLock.path, O_CREAT | O_RDWR, mode_t(0o600))
        check(heldConflict >= 0 && flock(heldConflict, LOCK_EX | LOCK_NB) == 0, "cannot hold conflict lock")
        competingStale.retrySave(account: competingAccount, ownerEpoch: competingStale.ownerEpoch)
        check(competingStale.saveStatus == .conflict, "busy lock hid existing conflict")
        _ = flock(heldConflict, LOCK_UN)
        _ = close(heldConflict)
        let staleSaveEpoch = competingStale.ownerEpoch
        competingStale.use(account: UUID())
        competingStale.use(account: competingAccount)
        competingStale.retrySave(account: competingAccount, ownerEpoch: staleSaveEpoch)
        let afterStaleRetry = try Data(contentsOf: competingFile)
        check(afterStaleRetry == currentBytes, "old save retry after ABA overwrote progress")
        let lockDirectory = dir.appendingPathComponent("lock-test")
        let lockAccount = UUID()
        let lockStore = SceneProgressStore(directory: lockDirectory)
        lockStore.use(account: lockAccount)
        try FileManager.default.createDirectory(at: lockDirectory, withIntermediateDirectories: true)
        let lockURL = lockDirectory.appendingPathComponent(lockAccount.uuidString.lowercased() + ".json.lock")
        let held = open(lockURL.path, O_CREAT | O_RDWR, mode_t(0o600))
        check(held >= 0 && flock(held, LOCK_EX | LOCK_NB) == 0, "cannot hold synthetic lock")
        lockStore.update { $0.finishedScenes.insert(scene.id) }
        check(lockStore.progressSaveFailed, "busy lock did not report unsaved progress")
        _ = flock(held, LOCK_UN)
        _ = close(held)
        lockStore.retrySave(account: lockAccount, ownerEpoch: lockStore.ownerEpoch)
        check(!lockStore.progressSaveFailed, "retry after lock release did not save")
        let lockReload = SceneProgressStore(directory: lockDirectory)
        lockReload.use(account: lockAccount)
        check(lockReload.book.finishedScenes.contains(scene.id), "retry did not preserve pending progress")
        let processDirectory = dir.appendingPathComponent("process-lock")
        let processAccount = UUID()
        let processStore = SceneProgressStore(directory: processDirectory)
        processStore.use(account: processAccount)
        try FileManager.default.createDirectory(at: processDirectory, withIntermediateDirectories: true)
        let processLock = processDirectory.appendingPathComponent(processAccount.uuidString.lowercased() + ".json.lock")
        let holder = Process()
        holder.executableURL = URL(fileURLWithPath: "/usr/bin/python3")
        holder.arguments = [
            "-c",
            "import fcntl,sys; f=open(sys.argv[1],'a'); fcntl.flock(f,fcntl.LOCK_EX); print('ready',flush=True); sys.stdin.readline()",
            processLock.path
        ]
        let holderInput = Pipe()
        let holderOutput = Pipe()
        holder.standardInput = holderInput
        holder.standardOutput = holderOutput
        try holder.run()
        let readiness = holderOutput.fileHandleForReading.readData(ofLength: 6)
        check(String(data: readiness, encoding: .utf8) == "ready\n", "separate lock process did not start")
        processStore.update { $0.finishedScenes.insert(scene.id) }
        check(processStore.progressSaveFailed, "separate process lock was ignored")
        holderInput.fileHandleForWriting.write(Data("release\n".utf8))
        holderInput.fileHandleForWriting.closeFile()
        holder.waitUntilExit()
        check(holder.terminationStatus == 0, "separate lock process failed")
        processStore.retrySave(account: processAccount, ownerEpoch: processStore.ownerEpoch)
        check(!processStore.progressSaveFailed, "retry after separate process lock failed")
        print(
            "ok real SceneContent/Session/ProgressStore: schema guard, safety, stale events, retry, A-B-A ownership, reset, write failure"
        )
    }
}
