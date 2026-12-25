// One 問句 on a staged 場面 (tuji@1b8fac93:docs/SCENE_PRACTICE_IMMERSIVE_DESIGN.md): the photo
// says where the traveller stands, props sit on the counter, and the panel
// at the bottom is where they listen and act. A listening 問句 is answered
// by picking what to say back; a screen 問句 by working the machine.
//
// The view is rebuilt for every 問句 (`.id` on the step), so the machine, the
// last reply and the play count start fresh with it.

import SwiftUI

struct StagedQuestionView: View {
    let session: ScenePracticeSession
    let step: PracticeStep
    let question: SceneQuestion
    let stage: StageStep
    let phase: ScenePracticeSession.QuestionPhase
    let route: StageRoute
    /// False until the traveller walks in; nothing plays before that.
    let entered: Bool
    let onEnter: () -> Void
    let openWord: (CardWord) -> Void

    @Environment(SettingsStore.self) private var settings
    @Environment(WordsStore.self) private var words
    @State private var line: SpokenLine?
    @State private var subtitles = false
    /// The line has been heard to its end, so the replies may show. Before
    /// that they would say what it is about.
    @State private var heard = false
    /// The playback `heard` waits for.
    @State private var listening: Int?
    @State private var showsMeaning = false
    @State private var showsWholeIntent = false
    @State private var chosen: StageReply?
    /// The playback of the clerk's line.
    @State private var asking: Int?
    /// How much of the photo's top the strip and the note cover.
    @State private var coveredTop: CGFloat = 0
    @State private var glossed: GlossToken?
    @State private var machine: SceneMachine?
    /// The panel's natural height; it scrolls only past what the photo can spare.
    @State private var lowerHeight: CGFloat = 0

    private var language: UILanguage {
        self.settings.current.uiLanguage
    }

    private var revealed: Bool {
        self.phase.isRevealed
    }

    var body: some View {
        GeometryReader { geo in
            VStack(spacing: 0) {
                ZStack(alignment: .topLeading) {
                    StageBackdropView(
                        background: self.stage.background,
                        props: self.shownProps,
                        card: self.stage.card,
                        media: self.session.scene.media,
                        away: self.away,
                        clerk: self.clerk,
                        topInset: self.entered ? self.coveredTop : 0
                    )
                    if self.entered {
                        VStack(alignment: .leading, spacing: 0) {
                            self.intentStrip
                            if let note = self.stage.note {
                                Text(verbatim: note.resolved(self.language))
                                    .font(.tujiBodySm(.strong))
                                    .foregroundStyle(.tujiPaper)
                                    .padding(.horizontal, Space.s3)
                                    .padding(.vertical, Space.s2)
                                    .background(.tujiInk.opacity(0.78))
                                    .padding(Space.s3)
                            }
                        }
                        .onGeometryChange(for: CGFloat.self) { $0.size.height } action: { self.coveredTop = $0 }
                    }
                }
                .frame(minHeight: 150, maxHeight: .infinity)
                ScrollView {
                    self.lower
                        .onGeometryChange(for: CGFloat.self) { $0.size.height } action: { self.lowerHeight = $0 }
                }
                .scrollBounceBehavior(.basedOnSize)
                .defaultScrollAnchor(.bottom)
                .frame(height: min(self.lowerHeight, max(200, geo.size.height - 150)))
                .background(.tujiPaper)
            }
        }
        .glossSheet(self.$glossed)
        .task(id: self.entered) {
            if self.machine == nil, let kind = self.stage.machine {
                self.machine = kind.makeMachine()
            }
            if self.entered, self.line == nil, let line = self.step.phrasing.spoken {
                self.listen(line)
            }
        }
        .onChange(of: SpeechService.shared.playback) { _, state in
            if let state, state.requestID == self.listening, state.isOver { self.heard = true }
        }
        // A phone call or another app can end a clip without a word about it.
        // The longest one is under 6 seconds.
        .task(id: self.listening) {
            guard self.listening != nil, await (try? Task.sleep(for: .seconds(10))) != nil else { return }
            self.heard = true
        }
    }

    @ViewBuilder
    private var lower: some View {
        if self.entered {
            self.panel
        } else {
            self.enterCard
        }
    }

    /// Before anything plays: what the traveller is here to do, and the step in.
    private var enterCard: some View {
        VStack(alignment: .leading, spacing: Space.s3) {
            Text("這一次")
                .font(.tujiLabel)
                .tracking(1)
                .foregroundStyle(.tujiInk2)
            Text(verbatim: self.route.intent.resolved(self.language))
                .font(.tujiH3)
                .foregroundStyle(.tujiInk)
                .fixedSize(horizontal: false, vertical: true)
            Button(action: self.onEnter) {
                HStack {
                    Text(verbatim: self.route.enter.resolved(self.language)).font(.tujiH3)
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
        .padding(Space.s3)
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    /// What the traveller is after, in sight for the whole trip: the replies
    /// are judged by it. Two lines, or all of it when tapped.
    private var intentStrip: some View {
        Button { self.showsWholeIntent.toggle() } label: {
            HStack(alignment: .firstTextBaseline, spacing: 10) {
                Text("這次")
                    .foregroundStyle(.tujiCurrent)
                Text(verbatim: self.route.intent.resolved(self.language))
                    .foregroundStyle(.tujiPaper)
                    .multilineTextAlignment(.leading)
                    .lineLimit(self.showsWholeIntent ? nil : 2)
            }
            .font(.scene(13))
            .padding(.horizontal, Space.s3)
            .padding(.vertical, Space.s2)
            .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
            .background(.tujiInk)
            .contentShape(.rect)
        }
        .buttonStyle(.plain)
    }

    private var tried: Set<String> {
        if case let .answeredWrong(tried) = self.phase { tried } else { [] }
    }

    /// The line and what it asks are given away only after a second miss.
    private var explains: Bool {
        self.tried.count > 1
    }

    private var waits: Bool {
        !self.revealed && !self.heard && self.step.phrasing.spoken != nil
    }

    private var shownProps: [String] {
        let props = self.session.props(at: self.stage)
        let extra = self.revealed || self.explains ? self.chosen?.show ?? [] : []
        return props + extra.filter { !props.contains($0) }
    }

    private var away: Set<String> {
        self.revealed ? Set(self.chosen?.hide ?? []) : []
    }

    /// Moira, where the photo has a counter to stand behind.
    private var clerk: StageClerk? {
        guard self.session.scene.media.backdrop(self.stage.background).counterEdge != nil else { return nil }
        let pose: StoryStagePresentation.Action = if self.revealed { .nod } else if self.tried.isEmpty { .listen }
        else { .confused }
        return StageClerk(pose: pose, bubble: self.bubble)
    }

    private var bubble: StageBubble.Content? {
        if self.revealed, let answer = self.chosen?.answer { return .answer(answer) }
        guard [.clerk, .staff].contains(self.step.phrasing.speaker), let asking,
              let state = SpeechService.shared.playback, state.requestID == asking, !state.isOver
        else { return nil }
        return .speaking
    }

    @discardableResult
    private func play(_ line: SpokenLine, rate: Float = 1) -> Int {
        self.line = line
        let id = SceneAudio.play(line, in: self.session.scene, rate: rate)
        self.asking = id
        return id
    }

    /// Play `line` with the replies out of sight until it ends.
    private func listen(_ line: SpokenLine) {
        self.heard = false
        self.listening = self.play(line)
    }

    private func choose(_ reply: StageReply) {
        let isFirstMiss = self.tried.isEmpty
        self.chosen = reply
        self.session.reply(reply)
        if reply.fits {
            if reply.isSpoken { SceneAudio.say(reply, in: self.session.scene) }
        } else if let line = self.step.phrasing.spoken {
            // Hear it again. The first time with nothing else to go by.
            if isFirstMiss { self.listen(line) } else { self.play(line) }
        }
    }

    // MARK: - Panel

    private var panel: some View {
        VStack(alignment: .leading, spacing: Space.s3) {
            switch self.question.kind {
            case .listening:
                self.hearing
            case .screen:
                self.screen
            }
            if self.revealed {
                self.reveal
                Button { self.session.next() } label: {
                    HStack {
                        Text(self.session.position?.current == self.session.position?.total ? "看結果" : "下一句")
                            .font(.tujiH3)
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
        }
        .padding(Space.s3)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.tujiPaper)
    }

    // MARK: Listening

    @ViewBuilder
    private var hearing: some View {
        let shown = self.line ?? self.step.phrasing.spoken
        VStack(alignment: .leading, spacing: Space.s2) {
            HStack(spacing: 6) {
                Image(systemName: self.step.phrasing.speaker.symbol).font(.tujiIcon(13, weight: .semibold))
                Text(self.step.phrasing.speaker.label).font(.tujiLabel)
                if self.step.mode == .review {
                    Text(verbatim: "·").font(.tujiLabel)
                    Text("複習").font(.tujiLabel)
                }
                Spacer()
            }
            .foregroundStyle(.tujiInk2)
            if let shown, self.subtitles || self.explains || self.revealed {
                // Words open only once answered: before that they give it away.
                GlossedLine(
                    text: shown.text,
                    tokens: self.revealed ? self.session.scene.gloss(shown.text) : nil,
                    picked: self.$glossed
                )
                .font(.scene(19))
                .foregroundStyle(.tujiInk)
            }
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: Space.s2) {
                    if let original = self.step.phrasing.spoken {
                        self.pill("重聽", systemImage: "arrow.counterclockwise") { self.play(original) }
                    }
                    if !self.revealed {
                        self.pill("請再說一次", systemImage: "bubble.left") {
                            if let again = self.session.askAgain() { self.play(again) }
                        }
                        if let shown {
                            self.pill("慢速", systemImage: "tortoise") {
                                self.session.noteHint()
                                self.play(shown, rate: 0.8)
                            }
                        }
                        self.pill("字幕", systemImage: "captions.bubble", pressed: self.subtitles) {
                            self.subtitles.toggle()
                            if self.subtitles { self.session.noteHint() }
                        }
                    }
                }
            }
            .opacity(self.waits ? 0 : 1)
            .allowsHitTesting(!self.waits)
            .accessibilityHidden(self.waits)
        }
        if !self.revealed {
            // Laid out all along, so the photo keeps its size when they show.
            self.replies
                .opacity(self.waits ? 0 : 1)
                .allowsHitTesting(!self.waits)
                .accessibilityHidden(self.waits)
                .overlay { if self.waits { self.listenFirst } }
        }
    }

    private var listenFirst: some View {
        VStack(spacing: Space.s1) {
            Text(self.tried.isEmpty ? "先聽" : "再聽一次")
                .font(.tujiH2)
                .foregroundStyle(.tujiInk)
            Text(self.tried.isEmpty ? "說完才會出現選項" : "剛才選的不對。說完再選一次。")
                .font(.tujiBodySm)
                .foregroundStyle(.tujiInk2)
                .multilineTextAlignment(.center)
        }
        .accessibilityElement(children: .combine)
    }

    private var replies: some View {
        VStack(alignment: .leading, spacing: Space.s2) {
            if self.explains, let chosen {
                if let meaning = self.question.meaning {
                    Text(self.step.phrasing.speaker.asked(meaning.resolved(self.language)))
                        .font(.tujiBody(.strong))
                        .foregroundStyle(.tujiInk)
                }
                self.result(chosen.result, fits: false, again: "再選一次")
            }
            if self.tried.count == 1 {
                Text("再選一次").font(.tujiLabel).foregroundStyle(.tujiInk2)
            }
            HStack {
                Text(self.stage.replies?.contains { !$0.isSpoken } == true ? "你要怎麼做？" : "你要怎麼回？")
                    .font(.tujiH3)
                    .foregroundStyle(.tujiInk)
                Spacer()
                if self.step.mode == .review, self.stage.replies?.contains(where: \.isSpoken) == true {
                    self.pill("看中文", systemImage: "character.bubble", pressed: self.showsMeaning) {
                        self.showsMeaning.toggle()
                        if self.showsMeaning { self.session.noteMeaning() }
                    }
                }
            }
            ForEach(self.stage.replies(for: self.step.phrasing.id)) { reply in
                let missed = self.tried.contains("reply:" + reply.id)
                Button {
                    self.choose(reply)
                } label: {
                    VStack(alignment: .leading, spacing: 2) {
                        if reply.isSpoken {
                            Text(verbatim: reply.text)
                                .font(.tujiH3)
                                .foregroundStyle(missed ? .tujiInk3 : .tujiInk)
                            // A review gives the Japanese alone, as the shop does.
                            if self.step.mode != .review || self.showsMeaning {
                                Text(verbatim: reply.prompt(self.language))
                                    .font(.scene(13, bold: false))
                                    .foregroundStyle(.tujiInk2)
                            }
                        } else {
                            Text(verbatim: reply.prompt(self.language))
                                .font(.tujiH3)
                                .foregroundStyle(missed ? .tujiInk3 : .tujiInk)
                        }
                    }
                    .frame(maxWidth: .infinity, minHeight: 56, alignment: .leading)
                    .padding(.horizontal, Space.s3)
                    .padding(.vertical, Space.s2)
                    .background(.tujiPaper2)
                    .overlay(Rectangle().strokeBorder(missed ? .tujiAlert : .clear, lineWidth: 3))
                    .contentShape(.rect)
                }
                .buttonStyle(.plain)
                .allowsHitTesting(!missed)
                .accessibilityValue(missed ? Text("答錯") : Text(verbatim: ""))
            }
        }
    }

    // MARK: Screen

    @ViewBuilder
    private var screen: some View {
        if let spoken = self.step.phrasing.spoken {
            VStack(alignment: .leading, spacing: Space.s2) {
                HStack(spacing: Space.s2) {
                    Image(systemName: self.step.phrasing.speaker.symbol).font(.tujiIcon(13, weight: .semibold))
                    Text(self.step.phrasing.speaker.label).font(.tujiLabel)
                    Spacer()
                    self.pill("重聽", systemImage: "arrow.counterclockwise") { self.play(spoken) }
                    self.pill("字幕", systemImage: "captions.bubble", pressed: self.subtitles || self.revealed) {
                        self.subtitles.toggle()
                        if self.subtitles { self.session.noteHint() }
                    }
                }
                .foregroundStyle(.tujiInk2)
                if self.subtitles || self.revealed {
                    Text(verbatim: spoken.text)
                        .font(.tujiBody(.strong))
                        .foregroundStyle(.tujiInk)
                }
            }
        }
        if let spec = self.stage.machine, let machine = self.machine {
            MachineView(machine: machine, brandOverride: spec.brand) { action in
                guard var next = self.machine else { return }
                next.send(action)
                self.machine = next
                if let outcome = next.outcome {
                    self.session.finish(outcome, fits: spec.fits(outcome))
                }
            }
            if !self.tried.isEmpty, !self.revealed {
                self.result(self.question.goal, fits: false)
                Button {
                    self.machine = spec.makeMachine()
                } label: {
                    Label("重來", systemImage: "arrow.counterclockwise")
                        .font(.tujiBody(.strong))
                        .foregroundStyle(.tujiInk)
                        .frame(maxWidth: .infinity, minHeight: 48)
                        .background(.tujiPaper2)
                        .contentShape(.rect)
                }
                .buttonStyle(.plain)
            }
        } else if let screen = self.step.phrasing.screen {
            Text(verbatim: self.question.goal.resolved(self.language))
                .font(.scene(13, bold: false))
                .foregroundStyle(.tujiInk2)
            ScreenMockView(
                screen: screen,
                tried: self.tried,
                correctId: self.revealed ? self.question.correctChoice?.id : nil,
                onTap: { self.session.answer($0) }
            )
        }
    }

    // MARK: Reveal

    private var reveal: some View {
        VStack(alignment: .leading, spacing: Space.s2) {
            if let chosen {
                if chosen.isSpoken {
                    ReplyReadAlong(reply: chosen, scene: self.session.scene, glossed: self.$glossed)
                }
                self.result(chosen.result, fits: true)
            }
            if let meaning = self.question.meaning {
                Text(verbatim: meaning.resolved(self.language))
                    .font(.tujiBodySm(.strong))
                    .foregroundStyle(.tujiInk2)
            }
            Text(verbatim: self.question.explanation.resolved(self.language))
                .font(.scene(13, bold: false))
                .foregroundStyle(.tujiInk2)
                .fixedSize(horizontal: false, vertical: true)
            let related = self.question.relatedWords(
                of: self.session.scene,
                in: self.words,
                learner: self.settings.current.learningDirection.destination
            )
            if !related.isEmpty {
                SceneWordList(words: related, opening: .present(self.openWord))
            }
        }
    }

    /// What happened after the traveller acted: plain when it went the way
    /// the trip wanted, marked when they should try again.
    private func result(
        _ text: LocalizedText,
        fits: Bool,
        again: LocalizedStringKey = "這不是這次想要的。再試一次。"
    )
        -> some View
    {
        HStack(alignment: .top, spacing: Space.s2) {
            Rectangle().fill(fits ? .tujiAccumulation : .tujiAlert).frame(width: 3)
            VStack(alignment: .leading, spacing: 2) {
                Text(verbatim: text.resolved(self.language))
                    .font(.tujiBody(.strong))
                    .foregroundStyle(.tujiInk)
                if !fits {
                    Text(again)
                        .font(.scene(13, bold: false))
                        .foregroundStyle(.tujiInk2)
                }
            }
        }
        .fixedSize(horizontal: false, vertical: true)
    }

    private func pill(
        _ title: LocalizedStringKey,
        systemImage: String,
        pressed: Bool = false,
        action: @escaping () -> Void
    )
        -> some View
    {
        Button(action: action) {
            Label(title, systemImage: systemImage)
                .font(.tujiLabel)
                .foregroundStyle(pressed ? .tujiPaper : .tujiInk2)
                .padding(.horizontal, 12)
                .frame(height: 36)
                .background(pressed ? Color.tujiInk : Color.tujiPaper2, in: .capsule)
                .contentShape(.capsule)
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(pressed ? .isSelected : [])
    }
}

/// The names VoiceOver reads for the props on the counter.
enum StageProp {
    private static let labels: [String: LocalizedStringKey] = [
        "prop-bento": "便當",
        "prop-utensils": "餐具",
        "prop-bag": "購物袋",
        "prop-loyalty-card": "集點卡",
        "prop-credit-card": "信用卡",
        "prop-receipt": "收據",
        "prop-menu": "菜單",
        "prop-bill": "帳單"
    ]

    static func label(_ asset: String) -> LocalizedStringKey {
        self.labels[asset] ?? "道具"
    }
}
