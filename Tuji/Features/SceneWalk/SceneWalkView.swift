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

    private let catalog: SceneCatalog
    private var speech: SpeechService = .shared

    init(open: SceneWalkOpen, catalog: SceneCatalog = .bundled) {
        let scene: PracticeScene? = if case let .scene(id, _) = open { catalog.scene(id) } else { nil }
        _model = State(initialValue: SceneWalkModel(open: open, scene: scene))
        self.catalog = catalog
    }

    init(model: SceneWalkModel, catalog: SceneCatalog = .bundled) {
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
        .onAppear { self.studyFocus.enter() }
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
    private var scene: PracticeScene? {
        self.model.scene ?? self.model.state.flatMap { self.catalog.scene(SceneID(rawValue: $0.walk.sceneId)) }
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
        return "\(SceneWalkOffer.partnerName(partner, lang: self.settings.uiLang)) · Moira"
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
            // The keyboard leaves no room for the stage: while typing, only her line stays.
            if self.fieldFocused {
                self.compactLine
            } else {
                self.stage
            }
            if self.model.isEnded {
                self.ended
            } else {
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

    /// Stands in until the recap lands.
    private var ended: some View {
        VStack(spacing: Space.s3) {
            Text("這一趟走完了。")
                .font(.tujiBody)
                .foregroundStyle(.tujiInk2)
            BBtn(title: "關閉") { self.dismiss() }
        }
        .padding(Space.s4)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: - 舞台

    private var stage: some View {
        ConversationStage(
            background: self.background, pose: self.pose, nameTag: self.nameTag, behindCounter: true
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
            .contentShape(.capsule)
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
        case .notEnoughPoints: tujiLocalized("點數不夠了")
        case .sceneUnavailable: tujiLocalized("這個場面現在不能走。")
        }
    }

    /// Why an answer did not get there. It is still here to send again, uncharged.
    static func answerSentence(for failure: SceneWalkModel.Failure) -> String {
        switch failure {
        case .offline: tujiLocalized("連不上網路。你的回答還在，可以再送一次。")
        case .unavailable: tujiLocalized("Moira 這次沒有回好，再試一次。沒有扣點。")
        case .notEnoughPoints, .sceneUnavailable: self.sentence(for: failure)
        }
    }
}

/// The bottom of the screen: what became of the last answer, 語音輸入's state,
/// and the field — 語音輸入 or 送出 inside it, 幫我接話 or 停止 beside it.
private struct SceneWalkAnswerBar: View {
    @Bindable var model: SceneWalkModel
    let dictation: Dictation
    let language: TargetLanguage
    var fieldFocused: FocusState<Bool>.Binding
    /// Why the last 結束 did not go through.
    let endFailure: SceneWalkModel.Failure?
    /// Before the mic opens: Moira and 跟讀 go quiet.
    let beforeListening: () -> Void
    let assist: () -> Void
    let end: () async -> Void

    @Environment(\.openURL) private var openURL

    var body: some View {
        VStack(spacing: Space.s2) {
            self.notices
            if self.dictation.phase != .idle {
                self.dictationBar
            }
            HStack(alignment: .bottom, spacing: Space.s2) {
                HStack(alignment: .bottom, spacing: 0) {
                    TextField("自己回…", text: self.$model.draft, axis: .vertical)
                        .lineLimit(1...3)
                        .focused(self.fieldFocused)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .font(.tujiBody)
                        .foregroundStyle(.tujiInk)
                        .tint(.tujiInk)
                        .padding(.leading, Space.s3)
                        .padding(.vertical, Space.s3)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .accessibilityIdentifier("sceneWalk.field")
                    self.fieldButton
                }
                .frame(minHeight: 52)
                .background(.tujiPaper2)
                .overlay {
                    if self.fieldFocused.wrappedValue || self.dictation.isListening {
                        Rectangle().stroke(.tujiCurrent, lineWidth: Border.bw2)
                    }
                }
                .disabled(!self.model.canAnswer)
                .opacity(self.model.canAnswer ? 1 : 0.5)
                self.cornerButton
            }
        }
        .padding(.horizontal, Space.s4)
        .padding(.vertical, Space.s2)
        .background(alignment: .top) {
            Rectangle().fill(.tujiRule).frame(height: Border.bw1)
        }
    }

    /// Inside the field, on the right: 語音輸入 while it is empty, 送出 once it holds an answer.
    @ViewBuilder
    private var fieldButton: some View {
        if self.dictation.isListening
            || self.model.draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        {
            self.micButton
        } else {
            Button {
                self.stopDictation()
                self.fieldFocused.wrappedValue = false
                Task { await self.model.send() }
            } label: {
                Image(systemName: "arrow.up")
                    .font(.tujiIcon(17, weight: .bold))
                    .foregroundStyle(Color.tujiPaper)
                    .frame(width: 44, height: 52)
                    .background(Color.tujiInk)
                    .contentShape(.rect)
            }
            .buttonStyle(.plain)
            .accessibilityLabel(Text("送出"))
            .accessibilityIdentifier("sceneWalk.send")
        }
    }

    /// The bottom right: 幫我接話, or 停止 while an answer is on its way.
    @ViewBuilder
    private var cornerButton: some View {
        if self.model.outgoing?.status == .sending {
            Button {
                Task { await self.model.stop() }
            } label: {
                Label("停止", systemImage: "stop.fill")
                    .font(.tujiBodySm(.strong))
                    .foregroundStyle(Color.tujiPaper)
                    .padding(.horizontal, Space.s3)
                    .frame(minHeight: 52)
                    .background(Color.tujiInk)
                    .contentShape(.rect)
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier("sceneWalk.stop")
        } else {
            Button {
                self.assist()
            } label: {
                Label("幫我接話", systemImage: "lightbulb")
                    .font(.tujiBodySm(.strong))
                    .foregroundStyle(self.model.canAnswer ? .tujiInk : .tujiInk3)
                    .lineLimit(1)
                    .padding(.horizontal, Space.s3)
                    .frame(minHeight: 52)
                    .background(.tujiPaper2)
                    .contentShape(.rect)
            }
            .buttonStyle(.plain)
            .disabled(!self.model.canAnswer)
            .accessibilityIdentifier("sceneWalk.assist")
        }
    }

    // MARK: - 送出後

    /// The answer on its way or the one that did not get there, an opening that
    /// did not arrive, and a 結束 that did not go through.
    @ViewBuilder
    private var notices: some View {
        if let outgoing = self.model.outgoing {
            VStack(alignment: .trailing, spacing: Space.s1) {
                UserTurnRow(text: outgoing.text)
                    .opacity(outgoing.status == .sending ? 0.6 : 1)
                switch outgoing.status {
                case .sending:
                    EmptyView()
                case .stopped:
                    self.notice(tujiLocalized("已停止，這則沒有送到 Moira。")) { self.retryButton }
                case .failed(.notEnoughPoints):
                    self.notice(tujiLocalized("點數不夠了")) { self.endButton }
                case let .failed(failure):
                    self.notice(SceneWalkView.answerSentence(for: failure)) { self.retryButton }
                }
            }
        }
        if self.model.state?.needsOpening == true, !self.model.isWriting, self.model.work == nil {
            let failure = self.model.actionFailure
            self.notice(failure.map(SceneWalkView.sentence(for:)) ?? tujiLocalized("開場沒有出現。")) {
                if failure == .notEnoughPoints { self.endButton } else { self.retryButton }
            }
        }
        if let endFailure, self.model.work == nil {
            self.notice(SceneWalkView.sentence(for: endFailure)) {
                Button("結束") { Task { await self.end() } }
            }
        }
    }

    private var retryButton: some View {
        Button("再試一次") { Task { await self.model.retry() } }
    }

    /// Out of points: the walk stays, to end it and read the recap. Nothing to buy here.
    private var endButton: some View {
        Button("結束並看回顧") { Task { await self.end() } }
    }

    private func notice(_ text: String, @ViewBuilder actions: () -> some View) -> some View {
        HStack(spacing: Space.s3) {
            Text(verbatim: text)
                .font(.tujiBodySm)
                .foregroundStyle(.tujiInk2)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
            actions()
                .font(.tujiBodySm(.strong))
                .foregroundStyle(.tujiInk)
                .buttonStyle(.plain)
                .frame(minHeight: 44)
        }
        .padding(.horizontal, Space.s3)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.tujiPaper2)
    }

    // MARK: - 語音輸入

    private var micButton: some View {
        Button {
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
            if self.dictation.isListening {
                self.dictation.stop()
            } else {
                self.startDictation()
            }
        } label: {
            Image(systemName: self.dictation.isListening ? "stop.fill" : "mic.fill")
                .font(.tujiIcon(15, weight: .semibold))
                .foregroundStyle(.tujiInk)
                .frame(width: 44, height: 52)
                .background(self.dictation.isListening ? Color.tujiCurrent : .clear)
                .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(self.dictation.isListening ? Text("停止語音輸入") : Text("語音輸入"))
    }

    private var dictationBar: some View {
        HStack(spacing: Space.s3) {
            switch self.dictation.phase {
            case .idle:
                EmptyView()
            case .listening:
                Text(self.language == .ja ? "正在聽日文…" : "正在聽英文…")
                    .foregroundStyle(.tujiInk2)
                Spacer(minLength: Space.s2)
                Button("完成") { self.dictation.stop() }
                    .font(.tujiBodySm(.strong))
            case .denied:
                Text("語音輸入需要麥克風和語音辨識的權限。")
                    .foregroundStyle(.tujiInk2)
                Spacer(minLength: Space.s2)
                Button("打開設定") {
                    if let url = URL(string: UIApplication.openSettingsURLString) { self.openURL(url) }
                }
                .font(.tujiBodySm(.strong))
                self.dismissDictationProblem
            case .unavailable:
                Text("這台裝置不支援這個語言的語音辨識。")
                    .foregroundStyle(.tujiInk2)
                Spacer(minLength: Space.s2)
                self.dismissDictationProblem
            case .offline:
                Text("現在連不上語音辨識，請確認網路後再試。")
                    .foregroundStyle(.tujiInk2)
                Spacer(minLength: Space.s2)
                self.dismissDictationProblem
            case .failed:
                Text("沒辦法開始錄音，請再試一次。")
                    .foregroundStyle(.tujiInk2)
                Spacer(minLength: Space.s2)
                self.dismissDictationProblem
            }
        }
        .font(.tujiBodySm)
        .lineLimit(2)
        .buttonStyle(.plain)
        .foregroundStyle(.tujiInk)
        .frame(minHeight: 44)
    }

    private var dismissDictationProblem: some View {
        Button {
            self.stopDictation()
        } label: {
            Image(systemName: "xmark")
                .font(.tujiIcon(13, weight: .semibold))
                .frame(width: 44, height: 44)
                .contentShape(.rect)
        }
        .accessibilityLabel(Text("關閉"))
    }

    /// Listens in the 場面's language and writes what is heard after what the
    /// field already holds. Starting again replaces the try.
    private func startDictation() {
        self.fieldFocused.wrappedValue = false
        self.beforeListening()
        // What the field held when 語音輸入 started; what is heard goes after it.
        let base = self.model.draft.trimmingCharacters(in: .whitespacesAndNewlines)
        let spaced = self.language != .ja
        let model = self.model
        let locale = Locale(identifier: self.language == .ja ? "ja-JP" : "en-US")
        Task {
            await self.dictation.start(locale: locale) { heard in
                model.draft = base.isEmpty ? heard : base + (spaced ? " " : "") + heard
            }
        }
    }

    private func stopDictation() {
        self.dictation.cancel()
    }
}

#if DEBUG
#Preview("開場") { SceneWalkPreviewHost(preview: .opening) }
#Preview("等回答") { SceneWalkPreviewHost(preview: .waiting) }
#Preview("字幕打開") { SceneWalkPreviewHost(preview: .subtitles) }
#Preview("送出中") { SceneWalkPreviewHost(preview: .sending) }
#Preview("點數不夠") { SceneWalkPreviewHost(preview: .outOfPoints) }
#endif
