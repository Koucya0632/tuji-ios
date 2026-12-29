// 場面走一遍 — the screen. `SceneWalkModel` holds the walk; this draws it.
//
// Top: close (a walk still going asks first), the 場面, the points this walk
// has taken, and 履歷. Then the stage: the 場面's photo, Moira behind the
// counter, her line in the box. The line starts closed — a walk practises
// listening — and opens with 字幕. Below, the answer area: 重播、請再說一次、
// 慢速、字幕; what the person is here to do, until they first answer; Moira's
// three 回應; the field with 語音輸入; 幫我接話.
//
// Every action is the model's. Nothing here decides what was used, what was
// sent or what it cost.

import SwiftUI

struct SceneWalkView: View {
    @Environment(StudyFocus.self) private var studyFocus
    @Environment(SettingsStore.self) private var settings
    @Environment(\.scenePhase) private var scenePhase
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.dismiss) private var dismiss

    @State private var model: SceneWalkModel
    @State private var recorder = ShadowingRecorder()
    @State private var dictation = Dictation()
    @State private var assisting = false
    @State private var readingLog = false
    @State private var confirmingClose = false
    /// Why the last 結束 did not go through, until the next try.
    @State private var endFailure: SceneWalkModel.Failure?
    @FocusState private var fieldFocused: Bool

    /// Nil reads `SceneLibrary`.
    private let catalog: SceneCatalog?
    private var speech: SpeechService = .shared

    init(open: SceneWalkOpen, catalog: SceneCatalog? = nil) {
        let scene: PracticeScene? = if case let .scene(id, _) = open {
            (catalog ?? SceneLibrary.shared.catalog).scene(id)
        } else {
            nil
        }
        _model = State(initialValue: SceneWalkModel(open: open, scene: scene))
        self.catalog = catalog
    }

    init(model: SceneWalkModel, catalog: SceneCatalog? = nil) {
        _model = State(initialValue: model)
        self.catalog = catalog
    }

    var body: some View {
        VStack(spacing: 0) {
            self.navBar
            self.content
        }
        .background(Color.tujiPaper.ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)
        .onAppear {
            self.studyFocus.enter()
            self.model.appear()
        }
        .onDisappear {
            self.studyFocus.exit()
            self.stopDictation()
            self.recorder.cancel()
            self.model.leave()
        }
        .task {
            // First time in: start or read the walk. Back again: what changed
            // meanwhile, including a reply whose wait ran out.
            if self.model.state == nil {
                await self.model.load()
            } else {
                await self.model.refresh()
            }
        }
        .onChange(of: self.scenePhase) { _, phase in
            if phase == .active { Task { await self.model.refresh() } }
        }
        // A saved walk on a 場面 not downloaded yet: fetch it, as its page would.
        .task(id: self.model.state?.walk.sceneId) {
            guard self.model.scene == nil, let id = self.model.state?.walk.sceneId, self.scene == nil else { return }
            await SceneLibrary.shared.open(SceneID(rawValue: id), tier: LiveEffectiveEntitlement.shared.tier)
        }
        .onChange(of: self.model.latestTurn?.id) {
            // A new line: 跟讀 on the last one is over, and so is a 結束 that did not go through.
            self.recorder.cancel()
            self.endFailure = nil
        }
        .onChange(of: self.model.isWriting) { _, writing in
            // Answering instead of ending: the failed 結束 is no longer the last thing.
            if writing { self.endFailure = nil }
        }
        .onChange(of: self.fieldFocused) { _, focused in
            // Typing takes the field over from the mic.
            if focused { self.stopDictation() }
        }
        .sheet(isPresented: self.$assisting) {
            SceneWalkAssistSheet(model: self.model) { self.assisting = false }
        }
        .sheet(isPresented: self.$readingLog) {
            SceneWalkLogSheet(messages: self.logMessages, partner: self.nameTag) { self.readingLog = false }
        }
        .tujiPrompt(
            isPresented: self.$confirmingClose,
            style: .confirmation,
            title: "要結束這一趟嗎？",
            message: "先離開的話，下次可以接著走。",
            primary: TujiPromptAction("結束") { Task { await self.end() } },
            alternative: TujiPromptAction("先離開") { self.dismiss() },
            secondary: TujiPromptAction("取消", role: .cancel) {}
        )
    }

    // MARK: - 讀

    /// The 場面 this walk is on: the one it was opened with, or a saved walk's.
    /// One whose photos are not on the phone yet counts as not found.
    private var scene: PracticeScene? {
        self.model.scene ?? self.savedScene.flatMap { $0.media.isReady ? $0 : nil }
    }

    private var savedScene: PracticeScene? {
        self.model.state
            .flatMap { (self.catalog ?? SceneLibrary.shared.catalog).scene(SceneID(rawValue: $0.walk.sceneId)) }
    }

    private var language: TargetLanguage {
        self.scene?.destination.language ?? .ja
    }

    private var hasAnswered: Bool {
        (self.model.state?.walk.answers ?? 0) > 0 || self.model.outgoing != nil
    }

    /// Moira is writing: the walk loading, her opening, or a reply.
    private var isThinking: Bool {
        self.model.state == nil || self.model.isWriting || self.model.work == .opening
            || self.model.work == .starting
    }

    private var pose: StoryStagePresentation.Action {
        if self.model.isEnded { return .goodbye }
        if self.isThinking { return .think }
        return self.hasAnswered ? .listen : .greet
    }

    private var nameTag: String {
        let partner = self.model.state?.partner ?? self.scene.map(SceneWalkOffer.partner(of:)) ?? .clerk
        return "\(SceneWalkOffer.partnerName(partner, in: self.scene, lang: self.settings.uiLang)) · Moira"
    }

    /// The photo of the route's first 問句. Before the walk says which route,
    /// the one first practice takes.
    private var background: String {
        guard let scene, let stage = scene.stage,
              let question = (stage.route(self.model.state?.walk.routeId) ?? stage.defaultRoute)?.questions.first
        else { return "" }
        return scene.stageStep(question)?.background ?? ""
    }

    private var title: String {
        self.model.state?.walk.sceneTitle ?? self.scene?.title.resolved(self.settings.current.uiLanguage) ?? ""
    }

    /// 跟讀 keys its result by line; Moira's newest is its place in the walk.
    private var lineIndex: Int {
        self.model.state?.messages.lastIndex { $0.kind == "ai" } ?? 0
    }

    private var isSpeaking: Bool {
        switch self.speech.playback?.phase {
        case .loading, .playing: true
        default: false
        }
    }

    /// The line being answered stays out while 字幕 is closed: reading it here
    /// would be 字幕 the answer never said it used.
    private var logMessages: [SceneWalkMessage] {
        let messages = self.model.state?.messages ?? []
        guard !self.model.subtitlesShown, !self.model.isEnded, let latest = self.model.latestTurn?.id
        else { return messages }
        return messages.filter { $0.id != latest }
    }

    // MARK: - 標題列

    private var navBar: some View {
        TujiNavBar(
            leading: .close,
            compactTitle: Text(verbatim: self.title),
            showsRule: true,
            onLeading: self.close
        ) {
            HStack(spacing: Space.s2) {
                if let spent = self.model.state?.walk.spent {
                    Text("已用 \(spent) 點")
                        .font(.tujiLabel)
                        .monospacedDigit()
                        .foregroundStyle(.tujiInk2)
                        .lineLimit(1)
                        .fixedSize()
                }
                Button {
                    self.readingLog = true
                } label: {
                    Text("履歷")
                        .font(.tujiBodySm(.strong))
                        .foregroundStyle(.tujiInk)
                        .lineLimit(1)
                        .fixedSize()
                        .padding(.horizontal, Space.s3)
                        .frame(minHeight: 36)
                        .overlay(Rectangle().stroke(.tujiInk, lineWidth: Border.bw1))
                        .frame(minHeight: 44)
                        .contentShape(.rect)
                }
                .buttonStyle(.plain)
                .disabled(self.logMessages.isEmpty)
                .opacity(self.logMessages.isEmpty ? 0.4 : 1)
            }
        }
    }

    private func close() {
        if self.model.state == nil || self.model.isEnded {
            self.dismiss()
        } else {
            self.confirmingClose = true
        }
    }

    // MARK: - 狀態

    @ViewBuilder
    private var content: some View {
        if case let .failed(failure) = self.model.phase {
            self.failedState(failure)
        } else {
            if self.model.isEnded {
                SceneWalkRecapView(model: self.model, scene: self.scene) { self.dismiss() }
            } else {
                // The keyboard leaves no room for the stage: while typing, only her line stays.
                if self.fieldFocused {
                    self.compactLine
                } else {
                    self.stage
                }
                self.answers
                SceneWalkAnswerBar(
                    model: self.model,
                    dictation: self.dictation,
                    language: self.language,
                    fieldFocused: self.$fieldFocused,
                    endFailure: self.endFailure,
                    beforeListening: {
                        self.recorder.cancel()
                        self.speech.stop()
                    },
                    assist: {
                        self.stopDictation()
                        self.fieldFocused = false
                        self.assisting = true
                    },
                    end: { await self.end() }
                )
            }
        }
    }

    private func failedState(_ failure: SceneWalkModel.Failure) -> some View {
        VStack(spacing: Space.s3) {
            Mascot(pose: .sleep, size: 96)
            Text(verbatim: Self.sentence(for: failure))
                .font(.tujiBody)
                .foregroundStyle(.tujiInk2)
                .multilineTextAlignment(.center)
                .fixedSize(horizontal: false, vertical: true)
            if failure == .offline || failure == .unavailable {
                BBtn(title: "再試一次") {
                    Task { await self.model.retry() }
                }
            }
        }
        .padding(Space.s5)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: - 舞台

    private var stage: some View {
        ConversationStage(
            background: self.background, pose: self.pose, nameTag: self.nameTag, behindCounter: true,
            media: self.scene?.media ?? .bundled
        ) {
            self.line
        }
        .animation(Motion.ease(Motion.d2, reduceMotion: self.reduceMotion), value: self.pose)
    }

    private var compactLine: some View {
        VStack(alignment: .leading, spacing: Space.s1) {
            Text(verbatim: self.nameTag)
                .font(.tujiLabel)
                .foregroundStyle(.tujiInk3)
            self.line
        }
        .padding(Space.s3)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.tujiPaper2)
    }

    /// Her line: closed, a button to hear it again; with 字幕, the words, their
    /// reading and meaning, and 跟讀.
    @ViewBuilder
    private var line: some View {
        if let latest = self.model.latestTurn {
            if self.model.subtitlesShown {
                HStack(alignment: .top, spacing: Space.s2) {
                    VStack(alignment: .leading, spacing: Space.s1) {
                        ChatSentence(text: latest.turn.line)
                        ShadowingFeedback(recorder: self.recorder, line: self.lineIndex, language: self.language)
                    }
                    .frame(maxWidth: .infinity, alignment: .leading)
                    ShadowingButton(
                        recorder: self.recorder,
                        line: self.lineIndex,
                        target: latest.turn.line.text,
                        language: self.language
                    )
                    .simultaneousGesture(TapGesture().onEnded { self.stopDictation() })
                }
            } else {
                Button {
                    self.replay()
                } label: {
                    HStack(spacing: Space.s2) {
                        Image(systemName: "speaker.wave.2.fill")
                            .font(.tujiIcon(15, weight: .semibold))
                        Text(self.isSpeaking ? "正在說…" : "再聽一次")
                            .font(.tujiBody(.strong))
                    }
                    .foregroundStyle(.tujiInk)
                    .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
                    .contentShape(.rect)
                }
                .buttonStyle(.plain)
                .accessibilityLabel(Text("再聽一次"))
            }
        } else {
            HStack(spacing: Space.s2) {
                TujiProgressBar(progress: nil).frame(width: 40)
                if self.isThinking {
                    Text("Moira 正在開場…")
                        .font(.tujiBodySm)
                        .foregroundStyle(.tujiInk3)
                }
            }
            .frame(minHeight: 44)
        }
    }

    // MARK: - 回答區

    private var answers: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: Space.s3) {
                if !self.hasAnswered, let intent = self.model.state?.intent, !intent.isEmpty {
                    Text("你想要：\(intent)")
                        .font(.tujiBodySm(.strong))
                        .foregroundStyle(.tujiInk2)
                        .fixedSize(horizontal: false, vertical: true)
                }
                self.supports
                if self.model.exampleShown, let example = self.model.latestTurn?.turn.example {
                    self.example(example)
                }
                if let options = self.model.latestTurn?.turn.options, !options.isEmpty {
                    VStack(alignment: .leading, spacing: Space.s2) {
                        Text("你要怎麼回？")
                            .font(.tujiH3)
                            .foregroundStyle(.tujiInk)
                        ForEach(options, id: \.self) { option in
                            self.optionButton(option)
                        }
                    }
                }
            }
            .padding(.horizontal, Space.s4)
            .padding(.vertical, Space.s2)
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .scrollBounceBehavior(.basedOnSize)
        .scrollDismissesKeyboard(.interactively)
    }

    /// 重播、請再說一次、慢速、字幕. Only 請再說一次 is an answer, and costs like one.
    private var supports: some View {
        let hasLine = self.model.latestTurn != nil
        // They wrap rather than scroll: 字幕 must not sit off-screen in a longer language.
        return FlowLayout(spacing: Space.s2) {
            self.pill("重播", systemImage: "arrow.counterclockwise", enabled: hasLine) { self.replay() }
            self.pill("請再說一次", systemImage: "bubble.left", enabled: self.model.canAnswer) {
                self.stopDictation()
                Task { await self.model.askAgain() }
            }
            self.pill("慢速", systemImage: "tortoise", enabled: hasLine) {
                self.stopListening()
                self.model.playSlow()
            }
            self.pill(
                "字幕", systemImage: "captions.bubble", enabled: hasLine, pressed: self.model.subtitlesShown
            ) {
                self.model.toggleSubtitles()
            }
            .accessibilityIdentifier("sceneWalk.subtitles")
        }
    }

    private func optionButton(_ option: ChatOption) -> some View {
        Button {
            self.stopDictation()
            self.fieldFocused = false
            Task { await self.model.choose(option) }
        } label: {
            VStack(alignment: .leading, spacing: 2) {
                Text(verbatim: option.answer.text)
                    .font(.tujiBody(.strong))
                    .foregroundStyle(.tujiInk)
                    .fixedSize(horizontal: false, vertical: true)
                if let translation = option.answer.translation {
                    Text(verbatim: translation)
                        .font(.tujiBodySm)
                        .foregroundStyle(.tujiInk2)
                        .fixedSize(horizontal: false, vertical: true)
                }
            }
            .frame(maxWidth: .infinity, minHeight: 48, alignment: .leading)
            .padding(.horizontal, Space.s3)
            .padding(.vertical, Space.s2)
            .background(.tujiPaper2)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .disabled(!self.model.canAnswer)
        .opacity(self.model.canAnswer ? 1 : 0.5)
        .accessibilityIdentifier("sceneWalk.option")
    }

    private func example(_ example: ChatTargetText) -> some View {
        VStack(alignment: .leading, spacing: Space.s2) {
            Text("示範回答")
                .font(.tujiLabel)
                .tracking(0.5)
                .foregroundStyle(.tujiInk3)
            ChatSentence(text: example)
            Button {
                self.model.draft = example.text
            } label: {
                Text("填進輸入框")
                    .font(.tujiBodySm(.strong))
                    .foregroundStyle(.tujiInk)
                    .frame(minHeight: 44)
            }
            .buttonStyle(.plain)
            .disabled(!self.model.canAnswer)
        }
        .padding(Space.s3)
        .frame(maxWidth: .infinity, alignment: .leading)
        .overlay(alignment: .leading) {
            Rectangle().fill(.tujiBrandSecondary).frame(width: Border.bw2)
        }
    }

    private func pill(
        _ title: LocalizedStringKey,
        systemImage: String,
        enabled: Bool,
        pressed: Bool = false,
        action: @escaping () -> Void
    )
        -> some View
    {
        Button(action: action) {
            HStack(spacing: Space.s1) {
                Image(systemName: systemImage)
                Text(title)
            }
            .font(.tujiLabel)
            .lineLimit(1)
            .foregroundStyle(pressed ? .tujiPaper : enabled ? .tujiInk2 : .tujiInk3)
            .padding(.horizontal, 10)
            .frame(height: 36)
            .background(pressed ? Color.tujiInk : Color.tujiPaper2, in: .capsule)
            // 36 pt to look at, 44 pt to tap, as 履歷.
            .frame(minHeight: 44)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .disabled(!enabled)
        .accessibilityAddTraits(pressed ? .isSelected : [])
    }

    // MARK: - 動作

    private func end() async {
        self.stopDictation()
        self.endFailure = nil
        await self.model.end()
        if !self.model.isEnded { self.endFailure = self.model.actionFailure }
    }

    private func replay() {
        self.stopListening()
        self.model.replay()
    }

    /// Her voice and a mic open at once would hear each other.
    private func stopListening() {
        self.stopDictation()
        self.recorder.cancel()
    }

    private func stopDictation() {
        self.dictation.cancel()
    }

    // MARK: - 文案

    /// Why the walk, its opening or its end did not happen.
    static func sentence(for failure: SceneWalkModel.Failure) -> String {
        switch failure {
        case .offline: tujiLocalized("連不上網路，等一下再試。")
        case .unavailable: tujiLocalized("現在走不了，等一下再試。")
        case .assistLimit: tujiLocalized("這句的兩次用完了，回答之後又有兩次。")
        case .notEnoughPoints: tujiLocalized("點數不夠了")
        case .sceneUnavailable: tujiLocalized("這個場面現在不能走。")
        }
    }

    /// Why an answer did not get there. It is still here to send again, and a
    /// resend under the same request id is never charged twice.
    static func answerSentence(for failure: SceneWalkModel.Failure) -> String {
        switch failure {
        case .offline: tujiLocalized("連不上網路。你的回答還在，可以再送一次。")
        case .unavailable: tujiLocalized("Moira 這次沒有回好，再試一次。不會重複扣點。")
        case .notEnoughPoints, .sceneUnavailable, .assistLimit: self.sentence(for: failure)
        }
    }
}

#if DEBUG
#Preview("開場") { SceneWalkPreviewHost(preview: .opening) }
#Preview("等回答") { SceneWalkPreviewHost(preview: .waiting) }
#Preview("字幕打開") { SceneWalkPreviewHost(preview: .subtitles) }
#Preview("送出中") { SceneWalkPreviewHost(preview: .sending) }
#Preview("點數不夠") { SceneWalkPreviewHost(preview: .outOfPoints) }
#endif
