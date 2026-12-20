import Foundation

@main
struct Main {
    @MainActor
    static func main() async throws {
        func check(_ condition: @autoclosure () -> Bool, _ message: String) {
            guard condition() else { fatalError(message) }
        }
        check(SceneTranscriptLabel.key(for: .japan) == "顯示日文", "Japanese transcript label")
        check(SceneTranscriptLabel.key(for: .australia) == "顯示英文", "Australian transcript label")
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
