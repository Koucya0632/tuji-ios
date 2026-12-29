// A visit to a staged 場面, from the door to the goodbye, on one screen: the
// photo and Moira stay, and each 問句 changes only what lies on the counter and
// what the box says. A listening 問句 is answered by picking what to say back;
// a screen 問句 by working the machine.

import SwiftUI

struct StagedPracticeView: View {
    let session: ScenePracticeSession
    let openWord: (CardWord) -> Void
    /// Go over the missed 問句 again.
    let onRetry: (ScenePracticeSession.Summary) -> Void
    let onClose: () -> Void

    @Environment(SettingsStore.self) private var settings
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    @Environment(\.accessibilityVoiceOverEnabled) private var voiceOver
    /// Nothing plays until the traveller walks in.
    @State private var entered = false
    @State private var turn = Turn()
    @State private var glossed: GlossToken?

    /// What has happened at the 問句 on screen. The next one starts afresh.
    private struct Turn {
        /// The line last played. Another phrasing takes the first one's place.
        var line: SpokenLine?
        /// The playback of that line.
        var saying: Int?
        /// The playback the traveller's turn waits for.
        var hearing: Int?
        /// It has been heard to its end. Before that, the replies would say
        /// what it is about.
        var heard = false
        var subtitles = false
        var showsMeaning = false
        var chosen: StageReply?
        var machine: SceneMachine?
        /// What followed the answer has been on show long enough.
        var settled = false
    }

    /// The 問句 on screen.
    private struct Ask {
        let step: PracticeStep
        let question: SceneQuestion
        let stage: StageStep
        let phase: ScenePracticeSession.QuestionPhase

        var tried: Set<String> {
            if case let .answeredWrong(tried) = self.phase { tried } else { [] }
        }

        /// What to know here beyond the intent. A screen with one key to press
        /// says which; a machine is worked by the intent.
        var note: LocalizedText? {
            self.question.kind == .screen && self.stage.machine == nil ? self.question.goal : self.stage.note
        }
    }

    private var ask: Ask? {
        guard case let .practising(_, phase) = self.session.phase,
              let step = self.session.currentStep, let question = self.session.currentQuestion,
              let stage = self.session.scene.stageStep(question.id)
        else { return nil }
        return Ask(step: step, question: question, stage: stage, phase: phase)
    }

    private var summary: ScenePracticeSession.Summary? {
        if case let .finished(summary) = self.session.phase { summary } else { nil }
    }

    /// Nil once the visit is over.
    private var moment: StageMoment? {
        self.ask.map { ask in
            StageMoment(
                entered: self.entered,
                phase: ask.phase,
                kind: ask.question.kind,
                isWaiting: !self.turn.heard && ask.step.phrasing.spoken != nil,
                isSettled: self.turn.settled
            )
        }
    }

    private var language: UILanguage {
        self.settings.current.uiLanguage
    }

    private var intent: String {
        self.session.route?.intent.resolved(self.language) ?? ""
    }

    var body: some View {
        StageScreen(
            place: self.place,
            intent: self.intent,
            tab: self.tab,
            count: self.moment == .door ? nil : self.session.position.map { "\($0.current) / \($0.total)" },
            closeLabel: self.ask?.step.mode == .review ? "結束複習" : "結束練習",
            onClose: self.onClose
        ) {
            self.counter
                .transition(self.reduceMotion ? .opacity : .asymmetric(
                    insertion: .offset(y: 20).combined(with: .opacity),
                    removal: .opacity
                ))
        } words: {
            self.words
        }
        .animation(Motion.ease(Motion.d2, reduceMotion: self.reduceMotion), value: self.moment)
        .contentShape(.rect)
        // No need to sit through what happened.
        .gesture(TapGesture().onEnded { self.turn.settled = true }, isEnabled: self.moment == .happening)
        .glossSheet(self.$glossed)
        .task(id: Cue(
            session: ObjectIdentifier(self.session),
            at: self.session.position?.current,
            entered: self.entered
        )) {
            await self.speakFirst()
        }
        .onChange(of: SpeechService.shared.playback) { _, state in
            if let state, state.requestID == self.turn.hearing, state.isOver { self.turn.heard = true }
        }
        // A phone call or another app can end a clip without a word about it.
        // The longest one is under 6 seconds.
        .task(id: self.turn.hearing) {
            guard self.turn.hearing != nil, await (try? Task.sleep(for: .seconds(10))) != nil else { return }
            self.turn.heard = true
        }
        .task(id: self.moment == .happening) {
            guard self.moment == .happening else { return }
            if !self.voiceOver { guard await (try? Task.sleep(for: .seconds(2))) != nil else { return } }
            self.turn.settled = true
        }
    }

    // MARK: - What happens

    /// When a first line is due: on walking in, then once for each 問句.
    private struct Cue: Hashable {
        let session: ObjectIdentifier
        let at: Int?
        let entered: Bool
    }

    private func speakFirst() async {
        guard self.entered, self.turn.line == nil, let line = self.ask?.step.phrasing.spoken else { return }
        let pause = self.session.position?.current == 1 ? 0.9 : 0.5
        guard await (try? Task.sleep(for: .seconds(pause))) != nil else { return }
        self.listen(line)
    }

    private func play(_ line: SpokenLine, rate: Float = 1) {
        self.turn.line = line
        self.turn.saying = SceneAudio.play(line, in: self.session.scene, rate: rate)
    }

    /// Play `line` with nothing to answer by until it ends.
    private func listen(_ line: SpokenLine) {
        self.play(line)
        self.turn.heard = false
        self.turn.hearing = self.turn.saying
    }

    private func choose(_ reply: StageReply) {
        guard let ask else { return }
        self.turn.chosen = reply
        self.session.reply(reply)
        if reply.fits {
            if reply.isSpoken { SceneAudio.say(reply, in: self.session.scene) }
        } else if let line = ask.step.phrasing.spoken {
            // Hear it again. The first time with nothing else to go by.
            if ask.tried.isEmpty { self.listen(line) } else { self.play(line) }
        }
    }

    private func machine(_ spec: StageMachine) -> SceneMachine {
        self.turn.machine ?? spec.makeMachine()
    }

    private func send(_ action: MachineAction, to spec: StageMachine) {
        var machine = self.machine(spec)
        machine.send(action)
        self.turn.machine = machine
        if let outcome = machine.outcome { self.session.finish(outcome, fits: spec.fits(outcome)) }
    }

    private func next() {
        // Together: the next 問句 must not open on this one's words.
        self.turn = Turn()
        self.session.next()
    }

    // MARK: - The place

    private var place: StagePlace? {
        let scene = self.session.scene
        guard let ask else {
            let last = self.session.steps.last.flatMap { scene.stageStep(scene.questions[$0.questionIndex].id) }
            return (last?.background ?? scene.stage?.doorPhoto).map {
                StagePlace(name: $0, media: scene.media, pose: .goodbye)
            }
        }
        let pose: StoryStagePresentation.Action = switch self.moment {
        case .door: .greet
        case .listening(again: false): .listen
        case .acting where ask.stage.machine != nil:
            self.isRunOut(ask) ? .confused : self.tray(ask) == nil ? .point : .nod
        case .acting where ask.tried.isEmpty: ask.question.kind == .screen ? .point : .listen
        case .happening, .paper: .nod
        case .listening, .acting, .told: .confused
        case nil: .goodbye
        }
        // What lies on the counter for the traveller takes the props' place. A
        // machine stands among them.
        let showsProps = switch self.moment {
        case .door, .listening, .happening: true
        case .acting: ask.question.kind == .screen
        case .told, .paper, nil: false
        }
        return StagePlace(
            name: ask.stage.background,
            media: scene.media,
            pose: pose,
            props: showsProps ? self.session.props(at: ask.stage) : [],
            away: self.moment == .happening ? Set(self.turn.chosen?.hide ?? []) : []
        )
    }

    // MARK: - On the counter

    @ViewBuilder
    private var counter: some View {
        if let ask {
            switch self.moment {
            case .listening:
                if let card = ask.stage.card { StageCardView(card: card).padding(.bottom, 28) }
            case .acting, .told, .happening:
                if ask.question.kind == .listening {
                    self.slips(ask)
                } else {
                    self.screen(ask)
                }
            case .paper:
                StageAnswerPaper(
                    scene: self.session.scene,
                    question: ask.question,
                    speaker: ask.step.phrasing.speakerLabel(self.language),
                    line: self.turn.line ?? ask.step.phrasing.spoken,
                    said: self.turn.chosen.flatMap { $0.isSpoken ? $0 : nil },
                    opensAtOnce: self.session.neededHelp || self.turn.chosen?.isSpoken != true,
                    openWord: self.openWord,
                    glossed: self.$glossed
                )
            case .door, nil:
                EmptyView()
            }
        } else if let summary {
            SceneDonePaper(scene: self.session.scene, summary: summary)
        }
    }

    private func slips(_ ask: Ask) -> some View {
        let replies = ask.stage.replies(for: ask.step.phrasing.id)
        let isDone = self.moment == .happening
        let hidesMeaning = ask.step.mode == .review && !self.turn.showsMeaning && !isDone
        return StageSlips(
            replies: isDone ? [self.turn.chosen].compactMap(\.self) : replies,
            missed: Set(replies.map(\.id).filter { ask.tried.contains("reply:" + $0) }),
            told: self.moment == .told ? self.turn.chosen : nil,
            showsMeaning: !hidesMeaning,
            askMeaning: hidesMeaning && replies.contains(where: \.isSpoken) ? {
                self.turn.showsMeaning = true
                self.session.noteMeaning()
            } : nil,
            choose: isDone ? nil : { self.choose($0) }
        )
    }

    /// In large type a machine can be taller than its room. Its keys are at
    /// its foot, so it scrolls from there.
    private func screen(_ ask: Ask) -> some View {
        ViewThatFits(in: .vertical) {
            self.machine(ask)
            ScrollView { self.machine(ask) }
                .scrollIndicators(.hidden)
                .defaultScrollAnchor(.bottom)
        }
    }

    @ViewBuilder
    private func machine(_ ask: Ask) -> some View {
        if let spec = ask.stage.machine {
            MachineView(machine: self.machine(spec), brandOverride: spec.brand) { self.send($0, to: spec) }
        } else if let screen = ask.step.phrasing.screen {
            ScreenMockView(
                screen: screen,
                tried: ask.tried,
                correctId: ask.phase.isRevealed ? ask.question.correctChoice?.id : nil,
                onTap: { self.session.answer($0) }
            )
        }
    }
}

// MARK: - In the box

extension StagedPracticeView {
    /// Whose words the box shows. None when it only says what happened.
    private var tab: Text? {
        guard let ask else {
            return self.session.scene.host?.speakerLabel(self.language) ?? Text(Phrasing.Speaker.clerk.label)
        }
        let speaker = ask.step.phrasing.speakerLabel(self.language)
        return switch self.moment {
        case .door: Text("這次")
        case .listening, .told: speaker
        case .acting: self.isRunOut(ask) || self.tray(ask) != nil ? nil : speaker
        case .happening, .paper: self.turn.chosen?.answer == nil ? nil : speaker
        case nil: nil
        }
    }

    @ViewBuilder
    private var words: some View {
        if let ask {
            switch self.moment {
            case .door: self.door
            case let .listening(again): self.listening(ask, again: again)
            case .acting where self.isRunOut(ask): self.startOver(ask)
            case .acting: self.acting(ask)
            case .told: self.told(ask)
            case .happening: self.outcome(ask) { self.premise(ask) }
            case .paper:
                self.outcome(ask) {
                    Spacer(minLength: 0)
                    let isLast = self.session.position?.current == self.session.position?.total
                    StageGo(title: Text(isLast ? "看結果" : "下一句"), action: self.next)
                }
            case nil: EmptyView()
            }
        } else if let summary {
            SceneDoneWords(scene: self.session.scene, summary: summary, onRetry: {
                self.turn = Turn()
                self.onRetry(summary)
            }, onDone: self.onClose)
        }
    }

    private var door: some View {
        VStack(alignment: .leading, spacing: 0) {
            StageNews(text: Text(verbatim: self.intent), leading: 5)
                .frame(maxHeight: .infinity, alignment: .leading)
                .padding(.top, Space.s2)
                .padding(.bottom, Space.s3)
            StageGo(title: Text(verbatim: self.session.route?.enter.resolved(self.language) ?? "")) {
                self.entered = true
            }
        }
    }

    private func premise(_ ask: Ask) -> some View {
        StagePremise(
            intent: self.intent,
            // With nothing said, the first row has it.
            now: ask.step.phrasing.spoken == nil ? nil : ask.note?.resolved(self.language),
            // It lies on the counter itself until something covers it.
            slip: self.moment == .acting || self.moment == .told ? ask.stage.card : nil
        )
    }

    private func inPlaceOfPremise(_ ask: Ask, @ViewBuilder _ buttons: () -> some View) -> some View {
        StageInPlace(premise: self.premise(ask), buttons: buttons)
    }

    private var bars: some View {
        let playback = SpeechService.shared.playback
        return StageBars(isLoud: playback?.requestID == self.turn.saying && playback?.phase == .playing)
    }

    private func listening(_ ask: Ask, again: Bool) -> some View {
        StageRows {
            self.bars
        } doing: {
            Text(again ? "剛才選的不對。說完再選一次。"
                : ask.question.kind == .screen ? "先聽。說完換你按螢幕。" : "先聽。說完換你回。")
                .font(again ? .tujiBodySm(.strong) : .tujiBodySm)
                .foregroundStyle(again ? .tujiPaper : .tujiPaper3)
        } why: {
            self.premise(ask)
        }
    }

    private func acting(_ ask: Ask) -> some View {
        StageRows {
            if self.tray(ask) != nil {
                StageNews(text: Text(self.issued(ask)))
            } else if ask.step.phrasing.spoken == nil {
                StageNews(text: Text(verbatim: (ask.note ?? ask.question.goal).resolved(self.language)))
            } else if self.turn.subtitles, let line = self.turn.line {
                StageLine(text: line.text)
            } else {
                self.bars
            }
        } doing: {
            if ask.step.phrasing.spoken != nil, self.tray(ask) == nil { self.tools }
        } why: {
            let hardware = self.hardware(ask)
            if hardware.isEmpty {
                self.premise(ask)
            } else {
                self.inPlaceOfPremise(ask) { self.controls(hardware, ask) }
            }
        }
    }

    private func told(_ ask: Ask) -> some View {
        StageRows {
            if let line = self.turn.line { StageLine(text: line.text) }
        } doing: {
            HStack(spacing: 12) {
                self.replay
                Text(verbatim: ask.question.meaning(of: self.turn.line)?.resolved(self.language) ?? "")
                    .font(.tujiBody(.strong))
                    .foregroundStyle(.tujiPaper)
                    .fixedSize(horizontal: false, vertical: true)
                    .frame(maxWidth: .infinity, alignment: .leading)
                self.slower()
            }
        } why: {
            self.premise(ask)
        }
    }

    /// What the clerk says back and what happens, then `rest`.
    private func outcome(_ ask: Ask, @ViewBuilder rest: () -> some View) -> some View {
        let happened = self.happened(ask)
        return StageRows {
            if let answer = self.turn.chosen?.answer {
                StageSaid(text: answer.text, meaning: answer.meaning.resolved(self.language))
            } else {
                StageNews(text: happened)
            }
        } doing: {
            if self.turn.chosen?.answer != nil {
                happened
                    .font(.tujiBodySm(.strong))
                    .foregroundStyle(.tujiPaper)
                    .fixedSize(horizontal: false, vertical: true)
            }
        } why: {
            rest()
        }
    }

    private func happened(_ ask: Ask) -> Text {
        if let chosen = self.turn.chosen { return Text(verbatim: chosen.result.resolved(self.language)) }
        if ask.stage.machine == nil, let correct = ask.question.correctChoice,
           let key = ask.step.phrasing.screen?.label(for: correct.id)
        {
            return Text("按「\(key)」")
        }
        return Text("做對了")
    }

    // MARK: Hearing it again

    private var replay: some View {
        StageReplay { if let line = self.ask?.step.phrasing.spoken { self.play(line) } }
    }

    private func slower(air: CGFloat = 8, hasIcon: Bool = true) -> some View {
        StageTool(title: "慢速", systemImage: hasIcon ? "tortoise" : nil, air: air) {
            self.session.noteHint()
            if let line = self.turn.line { self.play(line, rate: 0.8) }
        }
    }

    private var tools: some View {
        ViewThatFits(in: .horizontal) {
            self.toolRow()
            self.toolRow(air: 4)
            self.toolRow(air: 4, hasIcons: false)
            ScrollView(.horizontal, showsIndicators: false) { self.toolRow() }
        }
    }

    private func toolRow(air: CGFloat = 8, hasIcons: Bool = true) -> some View {
        HStack(spacing: 0) {
            self.replay
            if self.session.canAskAgain {
                Spacer(minLength: Space.s1)
                StageTool(title: "請再說一次", systemImage: hasIcons ? "bubble.left" : nil, air: air) {
                    if let line = self.session.askAgain() { self.play(line) }
                }
            }
            Spacer(minLength: Space.s1)
            self.slower(air: air, hasIcon: hasIcons)
            Spacer(minLength: Space.s1)
            StageTool(
                title: "字幕",
                systemImage: hasIcons ? "captions.bubble" : nil,
                isOn: self.turn.subtitles,
                air: air
            ) {
                self.turn.subtitles.toggle()
                if self.turn.subtitles { self.session.noteHint() }
            }
        }
    }

    // MARK: At a machine

    /// The machine was run to its end, and not the way the trip wanted.
    private func isRunOut(_ ask: Ask) -> Bool {
        self.turn.machine?.outcome != nil && !ask.phase.isRevealed
    }

    private func startOver(_ ask: Ask) -> some View {
        StageRows {
            StageNews(text: Text(verbatim: ask.question.goal.resolved(self.language)))
        } doing: {
            Text("這不是這次想要的。再試一次。")
                .font(.tujiBodySm)
                .foregroundStyle(.tujiPaper3)
        } why: {
            self.inPlaceOfPremise(ask) {
                StageGo(title: Text("重來")) { self.turn.machine = nil }
            }
        }
    }

    /// The parts of the machine the traveller uses with their hands.
    private func hardware(_ ask: Ask) -> [MachineControl] {
        ask.stage.machine.map { self.machine($0).screen.hardware } ?? []
    }

    /// Where the machine put what it has let out.
    private func tray(_ ask: Ask) -> MachineControl.Hardware? {
        self.hardware(ask).lazy.compactMap { control -> MachineControl.Hardware? in
            switch control.role {
            case let .hardware(part): part
            case .onScreen: nil
            }
        }
        .first { part in
            switch part {
            case .tray, .ticketTray: true
            case .cardReader, .coinSlot: false
            }
        }
    }

    private func issued(_ ask: Ask) -> LocalizedStringKey {
        switch self.tray(ask) {
        case .ticketTray: "付好了，食券和找零從機器出來。"
        case .tray(withChange: true): "付好了，找零和收據從機器出來。"
        default: "付好了，收據從機器出來。"
        }
    }

    @ViewBuilder
    private func controls(_ hardware: [MachineControl], _ ask: Ask) -> some View {
        if let spec = ask.stage.machine {
            if let only = hardware.first, hardware.count == 1 {
                StageGo(title: Text(only.partTitle)) { self.send(only.action, to: spec) }
            } else {
                HStack(spacing: Space.s2) {
                    ForEach(hardware) { control in
                        StageAside(
                            title: control.coin.map { Text(verbatim: yen($0)) } ?? Text(control.partTitle),
                            isShared: true
                        ) {
                            self.send(control.action, to: spec)
                        }
                        .accessibilityLabel(Text(control.partTitle))
                    }
                }
            }
        }
    }
}

extension MachineControl {
    /// What it takes. Beside others like it, that is all that tells them apart.
    var coin: Int? {
        if case let .hardware(.coinSlot(amount)) = self.role { amount } else { nil }
    }

    /// What the traveller does with it, in their own language.
    var partTitle: LocalizedStringKey {
        switch self.role {
        case .hardware(.cardReader): "感應信用卡"
        case let .hardware(.coinSlot(amount)): "投入 \(yen(amount))"
        case .hardware(.tray(withChange: true)): "取找零與收據"
        case .hardware(.tray(withChange: false)): "取收據"
        case .hardware(.ticketTray): "取食券與找零"
        case .onScreen: ""
        }
    }
}
