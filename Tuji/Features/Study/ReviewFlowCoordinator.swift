// The 複習 session (§III.Q): a cursor over the due queue, the beats between
// cards, and what a finished answer is worth.
//
// **One card's own state is not here.** What it asks, what the user has done to
// it and what that adds up to live in `ReviewQuestion`, which this rebuilds on
// every advance — see that file for why the per-item reset is a construction.
// This keeps only what outlives a card: the queue and where we are in it, the
// requeue set, the session's 聽句 opt-out, the primed haptics, `AnswerBeat`,
// and the writer.
//
// Per card:
//   .answer — the user may flip the image over for the 釋義 (求救提示, see
//     `toggleHint`), then picks among the 4 MCQ choices. In 看圖選字 a wrong
//     option is only *ruled out* — marked, taken out of play, question still
//     open — so the item resolves on the pick that lands, down one of three
//     paths (聽句 has two pictures, so its first tap resolves either way):
//     • fast correct  → the suggested rating is applied automatically and a
//       flash capsule confirms it — no reveal sheet, no extra tap. Manual
//       rating only remains where the user's judgment adds signal.
//     • slow correct  → reveal sheet with rating buttons (困難/穩定/熟練).
//     • wrong         → reveal sheet with 重來/困難 (困難 = "按錯了，其實記得";
//       anything higher would let a missed word skip its relearn). "Wrong"
//       means anything was ruled out first, not that the final tap missed.
//       Only 重來 brings the word back this session.
//   Either sheet arrives a beat (`revealDelay`) after the options resolve, so
//   the result is readable before a modal covers it.
//
//   A hinted item takes the wrong-answer rating table either way — see
//   `ReviewQuestion.toggleHint` and docs/adr/0007-review-hint-costs-a-downgrade.md.
//
//   Retests (a word requeued because it was rated 重來) NEVER write SRS —
//   the first attempt's 重來 already rescheduled the word, and rating a
//   just-revealed answer again would stretch the relearn interval. Correct
//   retests flash-advance; wrong ones show the sheet as study material with
//   a single 下一題.
//
// Rating writes are optimistic: the UI advances immediately while the write
// goes to the DurableAnswerWriter in the background. The writer retries and, on
// exhaustion, parks the answer in the durable StudyAnswerOutbox (replayed on
// next launch/foreground) and reports `.parked`, which bumps `unsyncedCount`
// for CompleteView's notice.

import Observation
import SwiftUI

enum ReviewPhase: Hashable {
    case answer
    case review
}

/// What the reveal sheet is for (nil ⇒ no sheet, flash-advance path).
enum ReviewRevealMode: Hashable {
    /// Manual SRS rating buttons.
    case rate
    /// Retest wrong: study material + a single 下一題 (no write).
    case continueOnly
}

/// Feedback capsule shown while auto-advancing without the sheet.
enum ReviewFlash: Hashable {
    case autoRated(SRSRating)
    case retestPassed
}

@MainActor
@Observable
final class ReviewFlowCoordinator: StudySession {
    @ObservationIgnored let choiceSession = StudyChoiceSession()
    /// Mutable so a 重來 can requeue the word once (appended to the tail for
    /// an in-session re-test, mirroring NewFlow).
    private(set) var queue: [StudyQueueItem]
    /// Distinct word count at start — the stable progress denominator so
    /// requeued re-tests don't inflate it.
    let originalCount: Int
    private(set) var index: Int = 0
    var finished: Bool = false

    /// The card in front of the user. Nil only for an empty queue, which the
    /// launcher does not present.
    private(set) var question: ReviewQuestion?

    private(set) var revealMode: ReviewRevealMode?
    private(set) var flash: ReviewFlash?
    /// Items the user actually answered (one per cleared item). Drives the
    /// "今天複習" tile row on CompleteView.
    private(set) var answered: [StudyQueueItem] = []
    /// Words already requeued once — enforces "one extra re-test per word".
    private(set) var retriedIds: Set<String> = []
    /// Words answered wrong, whatever they were rated — CompleteView's 答錯過
    /// marker. Not `retriedIds`: a miss rated 困難 does not come back, and a
    /// hinted hit rated 重來 does.
    private(set) var missedIds: Set<String> = []
    /// Distinct words fully done (won't reappear). Drives the progress bar.
    private(set) var passedCount: Int = 0
    /// Times each word has been presented *and left* — becomes the next
    /// question's `variant`.
    private var presentedCounts: [String: Int] = [:]

    // MARK: - 聽句, the parts that belong to the session

    /// The user asked for no more listening questions this session.
    ///
    /// This is an "I cannot hear right now" escape, not a "this is too hard"
    /// one — 聽句 is the only question in the app that cannot be answered
    /// without audio, and no headphones on a train is not a difficulty problem.
    /// That is also why it carries no rating cost: switching to 選字 reveals
    /// nothing, it asks a different question.
    ///
    /// Session-scoped on purpose, matching what the button says (這輪). 再來一輪
    /// builds a fresh coordinator, so the next round starts asking again rather
    /// than silently inheriting a decision made about a different sitting.
    private(set) var listeningOptedOut: Bool = false
    /// The kind the previous presentation used — "no two 聽句 in a row".
    private var previousKind: ReviewQuestionKind?
    /// Words already asked as 聽句 this session, so their re-test keeps the
    /// question instead of being demoted by the spacing rule.
    private var heardWordIds: Set<String> = []

    private let audio: SpeechPlaying
    private let catalogue: WordClipReading
    /// The headword's voice for the card on screen, as `prepareQuestion` was
    /// handed it. 選字 keeps no voice on the question, and a correct answer of
    /// either kind reads the word.
    private var wordVoice: SpeechService.Voice?
    /// The headword being read after a right answer, until its audio ends.
    private var wordReading: UUID?
    /// The presentation whose advance is waiting for `wordReading`.
    private var heldAdvance: UUID?

    /// Held and primed rather than built at the tap — see `StudyHaptics`.
    @ObservationIgnored private let haptics = StudyHaptics()

    /// Everything that happens to an answer after it is handed to the writer:
    /// the drain, the mastery fold, the milestone, the parked count. Shared with
    /// 學新字 — see StudySessionWrites.
    let writes: StudySessionWrites

    private let queueProvider: StudyQueueProviding

    /// Where "now" comes from.
    ///
    /// Injected for the same reason the beats are. The rating suggestion turns
    /// on how long an answer took, and the only way to reach the slow branch
    /// used to be to reach into the coordinator and backdate `startedAt` — one
    /// of two properties left mutable purely for that, in tests that then
    /// carried a comment about it. A clock the caller supplies is the seam
    /// those pokes were standing in for.
    ///
    /// Not `@Sendable`: this class is `@MainActor` and so is every read.
    @ObservationIgnored private let clock: () -> Date

    // How long the flow pauses before advancing past an answered item.
    //
    // Injected for the same reason 學新字 injects its own: the advance beats
    // are 300–800 ms of real `Task.sleep`, and CI runs every `@MainActor`
    // suite in parallel on one actor — a starved run turned a 300 ms beat into
    // a minute and failed every assertion after it.

    /// The advances in flight — see `AnswerBeat`, which 學新字 holds too. 複習
    /// was the fourth copy of that machinery and the one with no cancellation
    /// at all: it spawned an untracked `Task`, so leaving mid-answer still ran
    /// `advance()` — and `drainPendingWrites`, and `finished = true` — on a
    /// coordinator whose screen was gone.
    private let beats: AnswerBeat
    /// ADR-0014: a first play that has not started by now starts the clock and
    /// marks the answer as not evidence about listening.
    private let audioStartTimeout: Duration

    init(
        queue: [StudyQueueItem],
        writer: DurableAnswerWriting = DurableAnswerWriter(),
        queueProvider: StudyQueueProviding = StudyQueueStore.shared,
        audio: SpeechPlaying = LiveSpeechPlaying(),
        catalogue: WordClipReading = CatalogueClips(),
        beat: @escaping @Sendable (Duration) async -> Void = { try? await Task.sleep(for: $0) },
        now: @escaping () -> Date = { .now },
        audioStartTimeout: Duration = .seconds(3)
    ) {
        self.audioStartTimeout = audioStartTimeout
        self.queue = queue
        self.originalCount = queue.count
        self.writes = StudySessionWrites(writer: writer)
        self.queueProvider = queueProvider
        self.audio = audio
        self.catalogue = catalogue
        self.beats = AnswerBeat(sleep: beat)
        self.clock = now
        // Nothing has been missed yet, so the first card is never a re-test.
        self.question = queue.first.map {
            ReviewQuestion(item: $0, isRetest: false, variant: 0, now: now())
        }
    }

    // MARK: - Choosing the question

    /// Decide what to ask about the current card, and start its audio if the
    /// answer is 聽句.
    ///
    /// The catalogue, the session language and connectivity arrive as arguments
    /// rather than injected stores because all three move: freezing them at
    /// `init` would decide the whole session's questions against the network as
    /// it was when the queue loaded.
    func prepareQuestion(
        pool: [CardWord],
        session: TargetLanguage,
        online: Bool,
        voice: SpeechService.Voice
    ) async {
        guard var q = self.question else { return }
        self.wordVoice = voice
        let item = q.item
        let presentation = q.variant
        let example = ListeningQuestion.example(
            for: item,
            mastery: item.mastery,
            presentation: presentation
        )
        let clip = example?.audioUrls?[voice.rawValue]
        var kind = ListeningQuestion.kind(
            wordId: item.word.id,
            canHear: !self.listeningOptedOut
                && example != nil
                && self.audio.canPlay(clip, online: online),
            previous: self.previousKind,
            alreadyHeard: self.heardWordIds.contains(item.word.id)
        )

        // Two pictures or it is not this question. A pool that cannot produce a
        // fair distractor sends the card to 選字 — the same fallback every
        // other ineligible card takes.
        var options: [ImageChoiceOption]?
        if kind == .hearSentence {
            options = ImageChoicePair.options(
                for: item,
                pool: pool,
                session: session,
                mentionedWordIds: Set(example?.mentionedWordIds ?? []),
                queuedWordIds: self.upcomingWordIds,
                variant: presentation
            )
            if options == nil { kind = .pickWord }
        }

        // Ready *before* the audio: the card is fully drawn and answerable
        // while the sentence plays. Only the clock waits for the audio.
        q.present(
            kind: kind,
            example: example,
            voice: voice,
            imageOptions: options,
            awaitsAudio: true
        )
        self.question = q
        // The next thing that happens on this card is a tap; warm the engine
        // for it while the question is still being drawn.
        self.haptics.prime()

        guard q.kind == .hearSentence else { return }
        self.heardWordIds.insert(item.word.id)
        await self.playSentence(isReplay: false)
    }

    /// How much slower 慢讀 is than the recording. A time-stretch on the same
    /// clip rather than a second recording — it costs nothing, and if it turns
    /// out to sound wrong it can be swapped for a Chirp-generated slow take
    /// behind this same number.
    static let slowRate: Float = 0.8

    /// The play button, and the first automatic play. Replays are free by
    /// design: the suggestion no longer turns on a stopwatch the user can game,
    /// so hearing it again should never feel expensive.
    ///
    /// 慢讀 counts as a replay, because it is one: reaching for it says the
    /// sentence did not land at speed, which is the same thing pressing play
    /// again says. It carries no *rating* cost for the same reason replays
    /// don't — the clock does not restart (ADR-0014).
    ///
    /// No voice argument: the question resolved it once when it was decided,
    /// so a replay cannot come out in a different recording from the first play.
    func replaySentence(slow: Bool = false) async {
        await self.playSentence(isReplay: true, rate: slow ? Self.slowRate : 1)
    }

    private func playSentence(isReplay: Bool, rate: Float = 1) async {
        guard var q = self.question,
              let example = q.example,
              let voice = q.voice,
              let token = q.beginPlayback(isReplay: isReplay)
        else { return }
        // Which presentation asked. The await below can outlive it — an
        // advance, a re-test of the same card, or 這輪不做聽句題 — and the
        // outcome belongs to the question that asked, not to whatever is on
        // screen when it lands.
        let askedBy = q.presentationId
        self.question = q
        if !isReplay, q.awaitingAudio {
            self.beats.schedule(after: self.audioStartTimeout) { [weak self] in
                guard let self else { return }
                let now = self.clock()
                self.updateQuestion(askedBy) { $0.audioStartTimedOut(now: now) }
            }
        }
        let outcome = await self.audio.play(
            q.sentenceClip,
            text: example.sentence,
            voice: voice,
            rate: rate,
            onStart: { [weak self] in self?.updateQuestion(askedBy) { $0.playbackStarted(token) } }
        )
        let now = self.clock()
        self.updateQuestion(askedBy) { $0.playbackEnded(token: token, outcome, now: now) }
    }

    /// Apply `change` to the question on screen, if it is still `presentation`.
    private func updateQuestion(_ presentation: UUID, _ change: (inout ReviewQuestion) -> Void) {
        guard var q = self.question, q.presentationId == presentation else { return }
        change(&q)
        self.question = q
    }

    /// Word ids still to be asked this session. An image distractor drawn from
    /// them would be a free look at a question the user has not reached.
    private var upcomingWordIds: Set<String> {
        guard self.index < self.queue.count else { return [] }
        return Set(self.queue[self.index...].map(\.word.id))
    }

    /// 這輪不做聽句題. Silences the rest of the session as well as the card in
    /// front of the user — see `ReviewQuestion.optOutOfListening` for why the
    /// current card is converted too. The audio is cut for the same reason
    /// leaving cuts it.
    func optOutOfListening() {
        guard var q = self.question, q.optOutOfListening(now: self.clock()) else { return }
        self.listeningOptedOut = true
        self.audio.stop()
        self.question = q
    }

    /// Lift the blur (ADR-0014).
    func revealSentence() {
        guard var q = self.question else { return }
        q.revealSentence()
        self.question = q
    }

    /// Flip the image over to read the gloss, and back (ADR-0007).
    func toggleHint() {
        guard var q = self.question else { return }
        q.toggleHint()
        self.question = q
    }

    /// Fetch the next round's due queue for 再來一輪; empty ⇒ nothing left. The
    /// view uses this to spin up a fresh coordinator (a clean full reset), so the
    /// fetch is injected and testable instead of the view reaching
    /// `StudyQueueStore.shared`.
    func fetchAnotherRound() async -> [StudyQueueItem] {
        await (try? self.queueProvider.fetch(mode: .review)) ?? []
    }

    var current: StudyQueueItem? {
        self.question?.item
    }

    /// 報錯: the card on screen, whether it has been answered, and what was
    /// chosen — the pick that ended it, or the options ruled out so far.
    var reportSubject: StudyReportSubject? {
        guard let q = self.question else { return nil }
        return StudyReportSubject(
            item: q.item,
            phase: q.phase == .answer ? "answer" : "reveal",
            selectedAnswer: q.reportedSelection
        )
    }

    var progress: Double {
        guard self.originalCount > 0 else { return 0 }
        // Based on distinct words completed (passedCount) so requeued re-tests
        // never push the bar backward. A half-step while revealing keeps it
        // feeling responsive.
        let boost = self.question?.phase == .review ? 0.5 : 0
        return min(1, (Double(self.passedCount) + boost) / Double(self.originalCount))
    }

    // MARK: - Answering

    /// One of the two pictures in 聽句.
    func pickImage(_ option: ImageChoiceOption) {
        guard var q = self.question else { return }
        let tap = q.pickImage(option, now: self.clock())
        self.question = q
        self.perform(tap)
    }

    /// 看圖選字.
    func pick(_ choice: String) {
        guard var q = self.question else { return }
        let tap = q.pick(choice, now: self.clock())
        self.question = q
        self.perform(tap)
    }

    private func perform(_ tap: ReviewTap) {
        switch tap {
        case .ignored:
            break
        case .ruledOut:
            self.haptics.firm()
            // The question is still open, so another tap may be seconds away.
            self.haptics.prime()
        case let .resolved(resolution):
            self.settle(resolution)
        }
    }

    private func settle(_ resolution: ReviewResolution) {
        guard let q = self.question else { return }
        if q.wasCorrect {
            self.haptics.soft()
            self.sayWord(q.item.word)
        } else {
            self.haptics.firm()
        }
        self.recordAnswered(q.item)
        if !q.wasCorrect { self.missedIds.insert(q.item.word.id) }
        switch resolution {
        case .flashRetestPassed:
            self.countSettledWord()
            self.flash = .retestPassed
            self.scheduleAdvance(after: .milliseconds(700))
        case let .autoRated(rating):
            self.applyRating(rating)
            self.countSettledWord()
            self.flash = .autoRated(rating)
            self.scheduleAdvance(after: .milliseconds(700))
        case let .reveal(mode):
            // A retest is done either way — nothing rates it, so this is the
            // only moment it can be counted. Everything else waits for the
            // rating, because 重來 puts the word back on the tail.
            self.countSettledWord()
            self.scheduleReveal(mode)
        }
    }

    /// Read the headword once, as the right answer lands. In 聽句 it cuts the
    /// sentence off, which is fine: the question is answered. The other way
    /// round is not — see `scheduleAdvance`. `leave()` stops it, so the
    /// untracked task only ever waits on audio someone can cut.
    private func sayWord(_ word: StudyQueueWord) {
        guard let voice = self.wordVoice else { return }
        let spoken = SpokenWord(word)
        let clip = spoken.clip(voice: voice, catalogue: self.catalogue)
        let reading = UUID()
        self.wordReading = reading
        Task {
            _ = await self.audio.play(clip, text: spoken.text, voice: voice, rate: 1, onStart: {})
            guard self.wordReading == reading else { return }
            self.wordReading = nil
            self.releaseHeldAdvance()
        }
    }

    /// How long the answered options stay uncovered before the sheet rises.
    ///
    /// The sheet used to go up in the same frame the options resolved, so the
    /// ink block and the frame that say *what just happened* were on screen for
    /// no time at all before a modal slid over them — the user was asked to
    /// rate an answer they had not been shown. It is shorter than the 700 ms
    /// flash-advance on purpose: that beat ends an item, this one is a pause on
    /// the way to something the user still has to act on.
    static let revealDelay: Duration = .milliseconds(600)

    /// Raise the sheet, a beat after the options have shown their result.
    ///
    /// Through `AnswerBeat` rather than a bare `Task` for the reason the beat
    /// exists: 先離開 during the pause must not raise a sheet over the screen
    /// the user just left for.
    private func scheduleReveal(_ mode: ReviewRevealMode) {
        self.beats.schedule(after: Self.revealDelay) { self.revealMode = mode }
    }

    /// Manual rating from the reveal sheet (revealMode == .rate only).
    func rate(_ r: SRSRating) {
        guard let q = self.question, q.phase == .review,
              self.revealMode == .rate, q.rated == nil
        else { return }
        self.haptics.soft()
        self.applyRating(r)
        // 重來 → requeue the word once for an in-session re-test (appended to
        // the tail). The re-test itself is never rated, so it never requeues.
        if self.question?.needsRetest == true {
            self.retriedIds.insert(q.item.word.id)
            self.queue.append(q.item)
        }
        self.countSettledWord()
        // Fixed, network-independent beat so the button fill registers.
        self.scheduleAdvance(after: .milliseconds(300))
    }

    /// 下一題 on the retest-wrong sheet (revealMode == .continueOnly).
    func continueFromReveal() {
        guard self.question?.phase == .review, self.revealMode == .continueOnly else { return }
        self.scheduleAdvance(after: .zero)
    }

    // MARK: - Internals

    /// One row per word on CompleteView, even when re-tested twice.
    private func recordAnswered(_ item: StudyQueueItem) {
        if !self.answered.contains(where: { $0.word.id == item.word.id }) {
            self.answered.append(item)
        }
    }

    /// Move the progress bar on, if this presentation has finished with its
    /// word.
    ///
    /// It used to be three `passedCount += 1` sites under three different
    /// conditions. The condition is one — `ReviewQuestion.settled` — and it is
    /// asked at the two moments a presentation can end: when it resolves, and
    /// when a rating comes back. The `counted` flag is what keeps one rule from
    /// becoming two counters.
    private func countSettledWord() {
        guard var q = self.question, q.settled, !q.counted else { return }
        q.markCounted()
        self.question = q
        self.passedCount += 1
    }

    /// Record + persist one SRS rating (optimistically, in the background).
    private func applyRating(_ r: SRSRating) {
        guard var q = self.question, q.applyRating(r) else { return }
        self.question = q
        self.writes.submit(
            q.payload(rating: r, listeningOptedOut: self.listeningOptedOut),
            wordId: q.item.word.id
        )
    }

    /// How long past its beat an advance will wait for the headword. A clip
    /// still downloading must not hold the session up.
    static let wordReadingLimit: Duration = .seconds(2)

    /// Move on after `delay` — later if the headword is still being read and
    /// the next card would talk over it.
    ///
    /// The app has one speaker and 聽句 plays its sentence unasked, so a 700 ms
    /// flash followed by a listening card used to cut the word off halfway.
    /// The wait is on the *answered* card: heard over the next one's two
    /// pictures, the word would read as a clue. 選字 starts no audio, so the
    /// word plays on over it and nothing waits.
    private func scheduleAdvance(after delay: Duration) {
        guard let leaving = self.question?.presentationId else { return }
        self.beats.schedule(after: delay) {
            // Whatever else moved the session on has already done this.
            guard self.question?.presentationId == leaving else { return }
            guard self.wordReading != nil, self.nextCardMayListen else {
                self.advance()
                return
            }
            self.heldAdvance = leaving
            self.beats.schedule(after: Self.wordReadingLimit) {
                guard self.heldAdvance == leaving else { return }
                self.releaseHeldAdvance()
            }
        }
    }

    private func releaseHeldAdvance() {
        guard let held = self.heldAdvance else { return }
        self.heldAdvance = nil
        guard self.question?.presentationId == held else { return }
        self.advance()
    }

    /// Whether the next card may be 聽句. `prepareQuestion` has the last word —
    /// it has the catalogue and the network, and can still fall back to 選字 —
    /// so this only has to never say no to a card that will play.
    private var nextCardMayListen: Bool {
        guard self.index + 1 < self.queue.count else { return false }
        let next = self.queue[self.index + 1]
        let kind = ListeningQuestion.kind(
            wordId: next.word.id,
            canHear: !self.listeningOptedOut
                && (next.examples ?? []).contains { $0.audioUrls?.isEmpty == false },
            previous: self.question?.kind,
            alreadyHeard: self.heardWordIds.contains(next.word.id)
        )
        return kind == .hearSentence
    }

    /// Drops everything this session still has in flight, and is what leaving
    /// calls. Without it the beat outlives the screen — and, since 聽句
    /// auto-plays, so does the sentence: walking out mid-clip used to narrate
    /// whichever screen the user went to instead.
    ///
    /// `awaitTerminal` is built on `withCheckedContinuation`, which is not
    /// cancellation-aware, so cancelling the view's `.task` does **not** reach
    /// the audio. It has to be told.
    func leave() {
        self.beats.cancelAll()
        self.heldAdvance = nil
        self.audio.stop()
    }

    private func advance() {
        if let leaving = self.question {
            // A sentence still playing belongs to the card being left. The next
            // card may be 選字 and start nothing, and it would narrate over it.
            if leaving.isPlayingSentence { self.audio.stop() }
            self.presentedCounts[leaving.item.word.id, default: 0] += 1
            // Remembered across the rebuild below: "no two 聽句 in a row" is
            // the one piece of per-item state whose whole job is to outlive
            // its item.
            self.previousKind = leaving.kind
        }
        if self.index + 1 >= self.queue.count {
            // Last item: give outstanding SRS writes a brief window to land so
            // CompleteView's mastery deltas are populated, but cap it so a slow
            // or dead network can't hang the summary.
            Task {
                await self.writes.drainPendingWrites(within: .milliseconds(800))
                self.finished = true
            }
        } else {
            self.index += 1
            self.revealMode = nil
            self.flash = nil
            // The whole per-item reset. A new value starts at its start values,
            // so there is no list of fields to keep in step with the next
            // question kind someone adds.
            let item = self.queue[self.index]
            self.question = ReviewQuestion(
                item: item,
                isRetest: self.retriedIds.contains(item.word.id),
                variant: self.presentedCounts[item.word.id] ?? 0,
                now: self.clock()
            )
        }
    }
}
