import Foundation

@main
struct Main {
    @MainActor
    static func main() throws {
        func check(_ condition: @autoclosure () -> Bool, _ message: String) {
            guard condition() else { fatalError(message) }
        }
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
        let action = #"{"action":{"zh-Hant":"傳講義","zh-Hans":"传讲义","en":"Pass the handout"},"text":null,"audio":null,"voice":null}"#
        let actionResponse = try JSONDecoder().decode(SceneResponse.self, from: Data(action.utf8))
        check(actionResponse.action?.zhHant == "傳講義" && actionResponse.clip == nil, "action decoding")
        let both = #"{"action":{"zh-Hant":"傳","zh-Hans":"传"},"text":"say"}"#
        do { _ = try JSONDecoder().decode(SceneResponse.self, from: Data(both.utf8))
            fatalError("action and text accepted")
        } catch is DecodingError {}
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

        let blocked = dir.appendingPathComponent("blocked")
        try Data("x".utf8).write(to: blocked)
        let failure = SceneProgressStore(directory: blocked)
        failure.use(account: UUID())
        let failed = ScenePracticeSession(scene: scene, store: failure)
        check(failed.answer("a", presentation: failed.presentationID), "failed-store answer")
        check(failed.visibleSafetyAfterAttempt?.zhHant == safety, "failed-store safety hidden")
        check((try? FileManager.default.contentsOfDirectory(atPath: blocked.path)) == nil, "failure fixture invalid")
        print(
            "ok real SceneContent/Session/ProgressStore: schema guard, safety, stale events, retry, A-B-A ownership, reset, write failure"
        )
    }
}
