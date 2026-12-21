// 場面練習 itself: one 問句 at a time, then a summary. The screen renders
// `ScenePracticeSession.phase`; every decision about what comes next is there.

import SwiftUI

/// Injected by isolated UI tests; live closures do not access audio until called.
@MainActor
struct ScenePracticePlayback {
    var playLine: (SpokenLine, PracticeScene, Float) -> Int
    var sayReply: (StageReply, PracticeScene) -> Int
    var playResponse: (SceneResponse, PracticeScene) -> Int?
    var stop: (Int) -> Void

    static let live = ScenePracticePlayback(
        playLine: { SceneAudio.play($0, in: $1, rate: $2) },
        sayReply: { SceneAudio.say($0, in: $1) },
        playResponse: { SceneAudio.play($0, in: $1) },
        stop: { SpeechService.shared.stop(requestID: $0) }
    )
}

struct ScenePracticeView: View {
    let sceneId: SceneID
    var routeId: String?
    let user: SessionUser?
    /// Nil reads `SceneLibrary`.
    var catalog: SceneCatalog?

    private let playback: ScenePracticePlayback
    private let progressStore: SceneProgressStore
    @State private var session: ScenePracticeSession?
    @State private var playbackLease: ScenePlaybackLease
    @State private var showsTranscript = false
    @State private var progressReadFailed = false
    @State private var sceneUnavailable = false
    @State private var failedOwnerEpoch: UUID?
    @State private var saveOwnerEpoch: UUID?
    @State private var isVisible = false
    @State private var openWord: CardWord?
    @State private var glossed: GlossToken?
    /// A staged scene waits for the traveller to walk in before anything plays.
    @State private var entered = false
    @Environment(SettingsStore.self) private var settings
    @Environment(WordsStore.self) private var words
    @Environment(\.dismiss) private var dismiss
    @Environment(StudyFocus.self) private var studyFocus

    init(
        sceneId: SceneID,
        routeId: String? = nil,
        user: SessionUser?,
        catalog: SceneCatalog? = nil,
        injectedSession: ScenePracticeSession? = nil,
        playback: ScenePracticePlayback = .live,
        progressStore: SceneProgressStore = .shared
    ) {
        self.sceneId = sceneId
        self.routeId = routeId
        self.user = user
        self.catalog = catalog
        self.playback = playback
        self.progressStore = progressStore
        self._session = State(initialValue: injectedSession)
        self._saveOwnerEpoch = State(initialValue: injectedSession == nil ? nil : progressStore.ownerEpoch)
        self._playbackLease = State(initialValue: ScenePlaybackLease(stop: playback.stop))
    }

    var body: some View {
        let accessAllowed = self.accessAllowed
        return VStack(spacing: 0) {
            if !accessAllowed {
                // Do not render a stale session while the dismissal is queued.
                Color.clear
            } else if let session {
                if self.progressStore.progressSaveFailed {
                    ScrollView {
                        VStack(alignment: .leading, spacing: Space.s1) {
                            Text("進度尚未儲存。重新啟動或切換帳號可能遺失這次進度。")
                                .font(.tujiBodySm)
                                .foregroundStyle(.tujiInk)
                                .accessibilityIdentifier("scene-progress-save-warning")
                            if self.progressStore.saveStatus == .conflict {
                                Text("已儲存的進度有變動，重試已暫停以避免覆寫。")
                                    .font(.tujiBodySm)
                                    .foregroundStyle(.tujiInk)
                                    .accessibilityIdentifier("scene-progress-save-conflict")
                            }
                            Button("重試") { self.retrySave() }
                                .accessibilityIdentifier("scene-progress-save-retry")
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                    .frame(maxHeight: 72)
                    .padding(.horizontal, Space.s4)
                    .accessibilityIdentifier("scene-progress-save-scroll")
                }
                switch session.phase {
                case let .practising(index, phase):
                    if let step = session.currentStep, let question = session.currentQuestion {
                        if phase == .skipped {
                            self.topBar(session, index: index, revealed: false)
                            self.skippedQuestion(session)
                        } else if session.awaitingStageEntry, let route = session.route {
                            self.topBar(session, index: index, revealed: false)
                            self.stageEntry(route, session: session)
                        } else if session.awaitingBeforeQuestion, let context = question.beforeQuestion {
                            self.topBar(session, index: index, revealed: false)
                            self.beforeQuestion(context, session: session)
                        } else if let route = session.route, let stageStep = session.scene.stageStep(question.id) {
                            self.staged(
                                session,
                                route: route,
                                stageStep: stageStep,
                                step: step,
                                question: question,
                                index: index,
                                phase: phase
                            )
                        } else {
                            self.topBar(session, index: index, revealed: phase.isRevealed)
                            self.practising(session, step: step, question: question, phase: phase)
                        }
                    }
                case let .finished(summary):
                    SceneDoneView(scene: session.scene, summary: summary)
                }
            } else if self.sceneUnavailable {
                VStack(spacing: Space.s3) {
                    Text("找不到資源")
                        .accessibilityIdentifier("scene-unavailable")
                    Button("返回") { self.dismiss() }
                        .accessibilityIdentifier("scene-unavailable-exit")
                }
                .padding()
            } else if self.progressReadFailed {
                VStack(spacing: Space.s3) {
                    Text("無法讀取練習進度，原有紀錄未被覆寫。")
                        .accessibilityIdentifier("scene-progress-read-error")
                    Button("重試") { self.startPractice(isRetry: true) }
                        .accessibilityIdentifier("scene-progress-read-retry")
                    Button("返回") { self.dismiss() }
                        .accessibilityIdentifier("scene-progress-read-exit")
                }
                .padding()
            } else {
                Spacer()
            }
        }
        .background(.tujiPaper)
        .navigationTitle("場面練習")
        .toolbar(.hidden, for: .navigationBar)
        .task {
            self.startPractice()
        }
        .task(id: self.session?.currentStep) {
            self.showsTranscript = false
            if let session = self.session, session.scene.stage == nil, session.currentQuestion?.beforeQuestion == nil,
               let line = session.currentStep?.phrasing.spoken
            {
                let presentation = session.presentationID
                self.play(line, session: session, presentation: presentation)
            }
        }
        .onChange(of: accessAllowed) { _, allowed in
            guard !allowed else { return }
            self.session?.close()
            self.playbackLease.revoke()
            self.session = nil
            self.dismiss()
        }
        // Full screen like a study session: the tab bar goes while practising.
        .onAppear { self.isVisible = true
            self.studyFocus.enter()
        }
        .onDisappear {
            self.isVisible = false
            self.studyFocus.exit()
            self.session?.close()
            self.playbackLease.revoke()
            self.session = nil
        }
        .glossSheet(self.$glossed)
        .tujiSheet(
            isPresented: Binding(get: { self.openWord != nil }, set: { if !$0 { self.openWord = nil } }),
            title: "單字詳情",
            height: 520
        ) {
            if let word = self.openWord {
                WordDetailSheet(word: word, wordId: word.id, gloss: word.chinese, audioUrls: word.audioUrls)
            }
        }
    }

    private var language: UILanguage {
        self.settings.current.uiLanguage
    }

    private var accessAllowed: Bool {
        guard let scene = (self.catalog ?? SceneLibrary.shared.catalog).scene(self.sceneId) else { return true }
        return scene.canPractise(LiveEffectiveEntitlement.shared.tier)
    }

    private func startPractice(isRetry: Bool = false) {
        guard self.session == nil else { return }
        guard let user, let scene = (self.catalog ?? SceneLibrary.shared.catalog).scene(self.sceneId) else {
            self.sceneUnavailable = true
            return
        }
        guard scene.media.isReady, scene.canPractise(LiveEffectiveEntitlement.shared.tier) else {
            self.dismiss()
            return
        }
        let store = self.progressStore
        // An old error page must not switch a later account back on retry.
        if isRetry {
            guard self.isVisible, let failedOwnerEpoch = self.failedOwnerEpoch,
                  store.accountId == user.id, store.ownerEpoch == failedOwnerEpoch
            else { return }
            store.retryRead(account: user.id, ownerEpoch: failedOwnerEpoch)
        } else {
            store.use(account: user.id)
        }
        self.progressReadFailed = store.progressReadFailed
        self.failedOwnerEpoch = store.progressReadFailed ? store.ownerEpoch : nil
        guard !store.progressReadFailed else { return }
        self.saveOwnerEpoch = store.ownerEpoch
        let lease = self.playbackLease
        self.session = ScenePracticeSession(
            scene: scene, store: store, route: scene.stage?.route(self.routeId),
            onInvalidate: { lease.revoke() }
        )
    }

    private func retrySave() {
        guard self.isVisible, let ownerEpoch = self.saveOwnerEpoch,
              let account = self.user?.id ?? self.progressStore.accountId
        else { return }
        self.progressStore.retrySave(account: account, ownerEpoch: ownerEpoch)
    }

    private func play(_ line: SpokenLine, session: ScenePracticeSession, presentation: UUID, rate: Float = 1) {
        guard session.isCurrentPresentation(presentation) else { return }
        let request = self.playback.playLine(line, session.scene, rate)
        self.playbackLease.retain(request, presentation: presentation)
    }

    private func stageEntry(_ route: StageRoute, session: ScenePracticeSession) -> some View {
        let presentation = session.presentationID
        return ScrollView {
            VStack(alignment: .leading, spacing: Space.s3) {
                Text("這一次")
                    .font(.tujiLabel)
                    .tracking(1)
                    .foregroundStyle(.tujiInk2)
                Text(verbatim: route.intent.resolved(self.language))
                    .font(.tujiH3)
                    .fixedSize(horizontal: false, vertical: true)
                Button {
                    guard session.enterStage(presentation: presentation) else { return }
                    self.entered = true
                } label: {
                    HStack {
                        Text(verbatim: route.enter.resolved(self.language)).font(.tujiH3)
                        Spacer()
                        Image(systemName: "arrow.right").font(.tujiIcon(18, weight: .bold))
                    }
                    .foregroundStyle(.tujiInk)
                    .padding(.vertical, Space.s3)
                    .padding(.horizontal, 20)
                    .background(.tujiCurrent)
                    .contentShape(.rect)
                }
                .buttonStyle(.plain)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(Space.s4)
        }
    }

    private func beforeQuestion(_ context: LocalizedText, session: ScenePracticeSession) -> some View {
        let presentation = session.presentationID
        return ScrollView {
            VStack(alignment: .leading, spacing: Space.s3) {
                Text(verbatim: context.resolved(self.language))
                    .font(.tujiH3)
                    .fixedSize(horizontal: false, vertical: true)
                Button("\u{958b}\u{59cb}") {
                    guard session.beginQuestion(presentation: presentation) else { return }
                    if session.route == nil || session.currentQuestion
                        .flatMap({ session.scene.stageStep($0.id) }) == nil
                    {
                        if let line = session.currentStep?.phrasing.spoken {
                            self.play(line, session: session, presentation: presentation)
                        }
                    }
                }
                .buttonStyle(.borderedProminent)
                .accessibilityIdentifier("scene-before-question-start")
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(Space.s4)
        }
    }

    private func skippedQuestion(_ session: ScenePracticeSession) -> some View {
        let presentation = session.presentationID
        return ScrollView {
            VStack(alignment: .leading, spacing: Space.s3) {
                if let safety = session.visibleSafetyAfterAttempt {
                    Text(verbatim: safety.resolved(self.language))
                        .font(.tujiBody(.strong))
                        .fixedSize(horizontal: false, vertical: true)
                        .accessibilityIdentifier("scene-skip-safety")
                }
                Text("已跳過這題。").font(.tujiH3)
                Button("繼續") { session.next(presentation: presentation) }
                    .buttonStyle(.borderedProminent)
                    .accessibilityIdentifier("scene-skip-continue")
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(Space.s3)
        }
    }

    // MARK: - Staged

    private func staged(
        _ session: ScenePracticeSession,
        route: StageRoute,
        stageStep: StageStep,
        step: PracticeStep,
        question: SceneQuestion,
        index: Int,
        phase: ScenePracticeSession.QuestionPhase
    )
        -> some View
    {
        let presentation = session.presentationID
        return VStack(spacing: 0) {
            self.topBar(session, index: index, revealed: phase.isRevealed)
                .background(.tujiPaper)
            if let safety = session.visibleSafetyAfterAttempt {
                Text(verbatim: safety.resolved(self.language))
                    .font(.tujiBody(.strong))
                    .foregroundStyle(.tujiInk)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(Space.s3)
            }
            StagedQuestionView(
                session: session,
                presentation: presentation,
                step: step,
                question: question,
                stage: stageStep,
                phase: phase,
                route: route,
                entered: self.entered,
                onEnter: {
                    guard session.enterStage(presentation: presentation) else { return }
                    self.entered = true
                },
                playLine: { line, rate in self.play(line, session: session, presentation: presentation, rate: rate) },
                sayReply: { reply in
                    guard session.isCurrentPresentation(presentation) else { return }
                    let request = self.playback.sayReply(reply, session.scene)
                    self.playbackLease.retain(request, presentation: presentation)
                },
                openWord: { self.openWord = $0 }
            )
            .id(step)
        }
    }

    // MARK: - Top bar

    private func topBar(_ session: ScenePracticeSession, index: Int, revealed: Bool) -> some View {
        HStack(spacing: 12) {
            Button { self.dismiss() } label: {
                Image(systemName: "xmark")
                    .font(.tujiIcon(18, weight: .bold))
                    .foregroundStyle(.tujiInk)
                    .frame(width: 44, height: 44)
                    .contentShape(.rect)
            }
            .buttonStyle(.plain)
            .accessibilityLabel(Text(session.currentStep?.mode == .review ? "結束複習" : "結束練習"))
            SceneSegments(
                segments: session.steps.indices.map { step -> SceneSegments.Segment in
                    if session.wasSkipped(step) { return .todo }
                    if step < index || (step == index && revealed) { return .done }
                    return step == index ? .current : .todo
                },
                spacing: 4
            )
            if !revealed, !session.awaitingBeforeQuestion, !session.awaitingStageEntry,
               case let .practising(_, questionPhase) = session.phase, questionPhase != .skipped
            {
                let presentation = session.presentationID
                Button("跳過這題") { session.skip(presentation: presentation) }
                    .accessibilityIdentifier("scene-skip")
            }
            Text(verbatim: "\(index + 1) / \(session.steps.count)")
                .font(.tujiLabel)
                .foregroundStyle(.tujiInk2)
                .frame(minWidth: 32, alignment: .trailing)
        }
        .padding(.leading, Space.s2)
        .padding(.trailing, Space.s3)
        .frame(height: 44)
    }

    // MARK: - One 問句

    private func practising(
        _ session: ScenePracticeSession,
        step: PracticeStep,
        question: SceneQuestion,
        phase: ScenePracticeSession.QuestionPhase
    )
        -> some View
    {
        let tried: Set<String> = if case let .answeredWrong(tried) = phase { tried } else { [] }
        let revealed = phase.isRevealed
        let presentation = session.presentationID
        return VStack(spacing: 0) {
            if let safety = session.visibleSafetyAfterAttempt {
                Text(verbatim: safety.resolved(self.language))
                    .font(.tujiBody(.strong))
                    .foregroundStyle(.tujiInk)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(Space.s3)
            }
            ScrollViewReader { proxy in
                ScrollView {
                    VStack(alignment: .leading, spacing: 0) {
                        if let context = question.beforeQuestion {
                            SceneQuestionContext(context: context, language: self.language)
                                .padding(.bottom, Space.s3)
                        }
                        switch question.kind {
                        case .listening:
                            if let screen = step.phrasing.screen, screen.interaction == .contextOnly {
                                SceneContextScreenView(
                                    screen: screen,
                                    demonstratedChoiceID: revealed ? question.correctChoice?.id : nil,
                                    language: self.language
                                )
                                .padding(.bottom, Space.s3)
                                .id("context-screen")
                            }
                            if revealed {
                                self.revealPanel(question, step: step, session: session)
                            } else if let line = step.phrasing.spoken {
                                self.listenPanel(line, step: step, session: session)
                            }
                            Text(step.phrasing.speaker.asking)
                                .font(.tujiH3)
                                .foregroundStyle(.tujiInk)
                                .padding(.horizontal, Space.s2)
                                .padding(.top, 20)
                            self.choices(question, step: step, tried: tried, revealed: revealed, session: session)
                                .padding(.top, Space.s3)
                        case .screen:
                            self.screenQuestion(
                                question,
                                step: step,
                                tried: tried,
                                revealed: revealed,
                                session: session
                            )
                        }
                    }
                    .padding(.horizontal, Space.s3)
                    .padding(.top, Space.s3)
                    .padding(.bottom, Space.s4)
                }
                .onChange(of: revealed) { _, didReveal in
                    if didReveal, step.phrasing.screen?.interaction == .contextOnly {
                        proxy.scrollTo("context-screen", anchor: .top)
                    }
                }
            }
            if revealed {
                let last = session.position?.current == session.position?.total
                Button { session.next(presentation: presentation) } label: {
                    HStack {
                        Text(last ? "看結果" : "下一句").font(.tujiH3)
                        Spacer()
                        Image(systemName: "arrow.right").font(.tujiIcon(18, weight: .bold))
                    }
                    .foregroundStyle(.tujiInk)
                    .padding(.vertical, Space.s3)
                    .padding(.horizontal, 20)
                    .background(.tujiCurrent)
                    .contentShape(.rect)
                }
                .buttonStyle(.plain)
                .accessibilityIdentifier("scene-next")
                .padding(.horizontal, Space.s3)
                .padding(.bottom, Space.s3)
            }
        }
    }

    /// Before the answer: the replay button, and for
    /// first practice slow playback and the transcript. A review has none of
    /// those helps, and says what is new about this phrasing instead.
    private func listenPanel(_ line: SpokenLine, step: PracticeStep, session: ScenePracticeSession) -> some View {
        let presentation = session.presentationID
        let review = step.mode == .review
        return VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: 6) {
                Image(systemName: step.phrasing.speaker.symbol).font(.tujiIcon(13, weight: .semibold))
                Text(step.phrasing.speaker.label).font(.tujiLabel)
                Spacer()
                if review { Text("複習").font(.tujiLabel) }
            }
            .foregroundStyle(.tujiInk2)
            if review {
                HStack(spacing: 6) {
                    self.reviewLabel("沒聽過的問法")
                    if step.phrasing.speed == .fast { self.reviewLabel("語速快") }
                    if step.phrasing.ambience { self.reviewLabel("店內環境音") }
                }
                .padding(.top, 10)
            }
            VStack(spacing: 12) {
                Button { self.play(line, session: session, presentation: presentation) } label: {
                    Image(systemName: "arrow.counterclockwise")
                        .font(.tujiIcon(32, weight: .bold))
                        .foregroundStyle(review ? .tujiInk : .tujiPaper)
                        .frame(width: 88, height: 88)
                        .background(review ? .tujiCurrent : .tujiInk)
                }
                .buttonStyle(.plain)
                .accessibilityLabel(Text("再聽一次"))
                if self.showsTranscript {
                    Text(verbatim: line.text)
                        .font(.scene(19))
                        .foregroundStyle(.tujiInk)
                        .multilineTextAlignment(.center)
                } else if review {
                    Text("再聽一次").font(.tujiLabel).foregroundStyle(.tujiInk)
                }
            }
            .frame(maxWidth: .infinity, minHeight: 190)
            if !review {
                HStack(spacing: Space.s2) {
                    self.pill("慢速", pressed: false) {
                        guard session.noteHint(presentation: presentation) else { return }
                        self.play(line, session: session, presentation: presentation, rate: 0.8)
                    }
                    self.pill(
                        LocalizedStringKey(SceneTranscriptLabel.key(for: session.scene.destination)),
                        pressed: self.showsTranscript
                    ) {
                        guard session.isCurrentPresentation(presentation) else { return }
                        self.showsTranscript.toggle()
                        if self.showsTranscript { session.noteHint(presentation: presentation) }
                    }
                }
                .frame(maxWidth: .infinity)
            }
        }
        .padding(18)
        .frame(minHeight: 298, alignment: .top)
        .background(.tujiPaper2)
    }

    private func reviewLabel(_ title: LocalizedStringKey) -> some View {
        Text(title)
            .font(.tujiLabel)
            .foregroundStyle(.tujiInk2)
            .padding(.horizontal, Space.s2)
            .padding(.vertical, 2)
            .background(.tujiPaper)
            .overlay(Rectangle().strokeBorder(.tujiRule, lineWidth: 1))
    }

    private func pill(_ title: LocalizedStringKey, pressed: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            Text(title)
                .font(.tujiLabel)
                .foregroundStyle(pressed ? .tujiPaper : .tujiInk2)
                .padding(.horizontal, Space.s3)
                .frame(height: 36)
                .background(pressed ? Color.tujiInk : Color.tujiPaper, in: .capsule)
                .overlay(Capsule().strokeBorder(.tujiRule, lineWidth: 1))
                .contentShape(.capsule)
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(pressed ? .isSelected : [])
    }

    private func choices(
        _ question: SceneQuestion,
        step: PracticeStep,
        tried: Set<String>,
        revealed: Bool,
        session: ScenePracticeSession
    )
        -> some View
    {
        let presentation = session.presentationID
        let letters = ["A", "B", "C", "D"]
        let ordered = question.choices(for: step.phrasing.id)
        let shown = revealed ? ordered.filter(\.correct) : ordered
        return VStack(spacing: Space.s2) {
            ForEach(shown) { choice in
                let letter = letters[ordered.firstIndex(of: choice) ?? 0]
                let isTried = tried.contains(choice.id)
                Button { session.answer(choice.id, presentation: presentation) } label: {
                    HStack(spacing: Space.s3) {
                        Text(verbatim: letter)
                            .font(.tujiLabel)
                            .foregroundStyle(revealed ? .tujiInk : .tujiInk2)
                            .frame(width: 32, height: 32)
                            .background(revealed ? .tujiCurrent : .tujiPaper3)
                        Text(verbatim: choice.text.resolved(self.language))
                            .font(.tujiH3)
                            .foregroundStyle(revealed ? .tujiPaper : isTried ? .tujiInk3 : .tujiInk)
                            .multilineTextAlignment(.leading)
                        Spacer(minLength: 0)
                    }
                    .padding(.horizontal, Space.s3)
                    .padding(.vertical, 10)
                    .frame(minHeight: 64)
                    .background(revealed ? .tujiInk : .tujiPaper2)
                    .overlay(Rectangle().strokeBorder(
                        revealed ? .tujiAccumulation : isTried ? .tujiAlert : .clear,
                        lineWidth: 3
                    ))
                    .contentShape(.rect)
                }
                .buttonStyle(.plain)
                .allowsHitTesting(!isTried && !revealed)
                .accessibilityValue(isTried ? Text("答錯") : revealed ? Text("正確") : Text(verbatim: ""))
                .accessibilityIdentifier("scene-choice-\(choice.id)")
            }
        }
    }
}

extension ScenePracticeView {
    // MARK: - Screen question

    private func screenQuestion(
        _ question: SceneQuestion,
        step: PracticeStep,
        tried: Set<String>,
        revealed: Bool,
        session: ScenePracticeSession
    )
        -> some View
    {
        let presentation = session.presentationID
        return VStack(alignment: .leading, spacing: 0) {
            if let line = step.phrasing.spoken {
                VStack(alignment: .leading, spacing: Space.s2) {
                    HStack(spacing: 12) {
                        Button { self.play(line, session: session, presentation: presentation) } label: {
                            Image(systemName: "arrow.counterclockwise")
                                .font(.tujiIcon(18, weight: .bold))
                                .foregroundStyle(.tujiPaper)
                                .frame(width: 48, height: 48)
                                .background(.tujiInk)
                        }
                        .buttonStyle(.plain)
                        .accessibilityLabel(Text("重播"))
                        .accessibilityIdentifier("scene-screen-replay")
                        Text(step.phrasing.speaker.label).font(.tujiLabel).foregroundStyle(.tujiInk2)
                        Spacer(minLength: 0)
                        if step.mode != .review, !revealed {
                            self.pill(
                                LocalizedStringKey(SceneTranscriptLabel.key(for: session.scene.destination)),
                                pressed: self.showsTranscript
                            ) {
                                guard session.isCurrentPresentation(presentation) else { return }
                                self.showsTranscript.toggle()
                            }
                        }
                    }
                    if self.showsTranscript || revealed {
                        Text(verbatim: line.text)
                            .font(.tujiH3)
                            .foregroundStyle(.tujiInk)
                    }
                }
                .padding(14)
                .background(.tujiPaper2)
            }
            VStack(alignment: .leading, spacing: Space.s1) {
                if question.showsPracticeGoal, step.phrasing.screen?.interaction != .readOnly {
                    Text(verbatim: question.goal.resolved(self.language))
                        .font(.scene(13, bold: false))
                        .foregroundStyle(.tujiInk2)
                }
                Text(Phrasing.Speaker.screen.asking)
                    .font(.tujiH3)
                    .foregroundStyle(.tujiInk)
            }
            .padding(.horizontal, Space.s2)
            .padding(.top, 20)
            if let screen = step.phrasing.screen {
                ScreenMockView(
                    screen: screen,
                    tried: tried,
                    correctId: revealed ? question.correctChoice?.id : nil,
                    onTap: { session.answer($0, presentation: presentation) }
                )
                .padding(.top, Space.s3)
                if screen.interaction == .readOnly {
                    self.choices(question, step: step, tried: tried, revealed: revealed, session: session)
                        .padding(.top, Space.s3)
                }
            }
            Text("畫面依店家不同")
                .font(.scene(13, bold: false))
                .foregroundStyle(.tujiInk3)
                .padding(.horizontal, Space.s2)
                .padding(.top, 12)
            if revealed {
                self.revealPanel(question, step: step, session: session)
                    .padding(.top, Space.s3)
            }
        }
    }

    // MARK: - Reveal

    private func revealPanel(
        _ question: SceneQuestion,
        step: PracticeStep,
        session: ScenePracticeSession
    )
        -> some View
    {
        let scene = session.scene
        let presentation = session.presentationID
        return self.revealContent(question, step: step, scene: scene, session: session, presentation: presentation)
    }

    private func revealContent(
        _ question: SceneQuestion,
        step: PracticeStep,
        scene: PracticeScene,
        session: ScenePracticeSession,
        presentation: UUID
    )
        -> some View
    {
        VStack(alignment: .leading, spacing: 0) {
            if question.kind == .listening, let line = step.phrasing.spoken {
                HStack(spacing: 6) {
                    Image(systemName: step.phrasing.speaker.symbol).font(.tujiIcon(13, weight: .semibold))
                    Text(step.phrasing.speaker.label).font(.tujiLabel)
                    if step.phrasing.speaker == .register {
                        Text("· 機器自動播報").font(.scene(13, bold: false)).foregroundStyle(.tujiInk3)
                    }
                }
                .foregroundStyle(.tujiInk2)
                HStack(spacing: Space.s1) {
                    GlossedLine(text: line.text, tokens: scene.gloss(line.text), picked: self.$glossed)
                        .font(.scene(19))
                        .foregroundStyle(.tujiInk)
                        .frame(maxWidth: .infinity, alignment: .leading)
                    ScenePlayButton(label: "重播", systemImage: "arrow.counterclockwise", fill: .tujiPaper) {
                        self.play(line, session: session, presentation: presentation)
                    }
                }
                .padding(.top, Space.s2)
            }
            if question.kind == .screen,
               let screen = step.phrasing.screen,
               let correct = question.correctChoice,
               let label = screen.label(for: correct.id)
            {
                Text("按「\(label)」")
                    .font(.scene(19))
                    .foregroundStyle(.tujiInk)
            }
            if let meaning = question.correctChoice?.text {
                Text(verbatim: meaning.resolved(self.language))
                    .font(.tujiBodySm(.strong))
                    .foregroundStyle(.tujiInk2)
            }
            Text(verbatim: question.explanation.resolved(self.language))
                .font(.scene(13, bold: false))
                .foregroundStyle(.tujiInk2)
                .fixedSize(horizontal: false, vertical: true)
                .padding(.top, Space.s2)
                .padding(.trailing, 10)
            self.rule
            Text(LocalizedStringKey(question.response.answer != nil ? "正確答案" : question.response
                    .action == nil ? "你可以回" : "你可以做"))
                .accessibilityIdentifier("scene-response-label")
                .font(.scene(13, bold: false))
                .foregroundStyle(.tujiInk3)
            HStack(spacing: Space.s2) {
                if let answer = question.response.answer {
                    Text(verbatim: answer.resolved(self.language))
                        .accessibilityIdentifier("scene-response-answer")
                        .font(.tujiBody(.strong))
                        .foregroundStyle(.tujiInk)
                        .frame(maxWidth: .infinity, alignment: .leading)
                } else if let action = question.response.action {
                    Text(verbatim: action.resolved(self.language))
                        .accessibilityIdentifier("scene-response-action")
                        .font(.tujiBody(.strong))
                        .foregroundStyle(.tujiInk)
                        .frame(maxWidth: .infinity, alignment: .leading)
                } else {
                    GlossedLine(
                        text: question.response.text,
                        tokens: scene.gloss(question.response.text),
                        picked: self.$glossed
                    )
                    .font(.tujiBody(.strong))
                    .foregroundStyle(.tujiInk)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    if question.response.clip != nil {
                        ScenePlayButton(label: "播放回應", fill: nil) {
                            guard session.canReplayResponse(presentation: presentation) else { return }
                            if let request = self.playback.playResponse(question.response, scene) {
                                self.playbackLease.retain(request, presentation: presentation)
                            }
                        }
                        .accessibilityIdentifier("scene-response-play")
                    }
                }
            }
            .frame(minHeight: 44)
            let words = question.relatedWords(
                of: scene,
                in: self.words,
                learner: self.settings.current.learningDirection.destination
            )
            if !words.isEmpty {
                self.rule
                SceneWordList(words: words, opening: .present { word in
                    guard session.canOpenRelatedWord(word.id, questionID: question.id, presentation: presentation)
                    else { return }
                    self.openWord = word
                })
                .padding(.trailing, 10)
            }
        }
        .padding(.top, Space.s3)
        .padding(.leading, 18)
        .padding(.trailing, Space.s2)
        .padding(.bottom, Space.s2)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.tujiPaper2)
    }

    private var rule: some View {
        Rectangle()
            .fill(.tujiRule)
            .frame(height: 1)
            .padding(.trailing, 10)
            .padding(.vertical, 10)
    }
}

extension ScenePracticeSession.QuestionPhase {
    var isRevealed: Bool {
        if case .revealed = self { true } else { false }
    }
}

/// Keeps the acknowledged setting available while the learner answers.
struct SceneQuestionContext: View {
    let context: LocalizedText
    let language: UILanguage

    var body: some View {
        Text(verbatim: self.context.resolved(self.language))
            .font(.tujiBodySm(.strong))
            .foregroundStyle(.tujiInk2)
            .fixedSize(horizontal: false, vertical: true)
            .frame(maxWidth: .infinity, alignment: .leading)
            .accessibilityIdentifier("scene-question-context")
    }
}
