// 場面練習's content, decoded from the bundled `Resources/Scenes/<id>.json`.
//
// The JSON is shared with the audio pipeline (scripts/scenes/README.md), so its shape is
// flat: a phrasing carries `text`, `voice` and `audio` side by side, each nullable.
// Decoding folds those three into one optional `SpokenLine`, so "a voice with no
// text" fails to load instead of reaching a screen that would have to guess.
//
// The top-level type is `PracticeScene`, not `Scene`: a `Scene` in this module
// would shadow SwiftUI's, and `TujiApp.body` is `some Scene`.

import Foundation

nonisolated struct SceneID: RawRepresentable, Hashable, Codable, CodingKeyRepresentable {
    let rawValue: String
}

nonisolated struct SceneQuestionID: RawRepresentable, Hashable, Codable, CodingKeyRepresentable {
    let rawValue: String
}

nonisolated struct PhrasingID: RawRepresentable, Hashable, Codable, CodingKeyRepresentable {
    let rawValue: String
}

/// Copy written for the content languages. A Japanese interface reads the
/// English: nobody using Tuji in Japanese is learning to understand a Japanese
/// clerk. Australian 場面 are explained in Chinese only, so an English or
/// Japanese interface reads their 繁中.
nonisolated struct LocalizedText: Hashable, Codable {
    let zhHant: String
    let zhHans: String
    let en: String?

    private enum CodingKeys: String, CodingKey {
        case zhHant = "zh-Hant"
        case zhHans = "zh-Hans"
        case en
    }

    func resolved(_ language: UILanguage) -> String {
        switch language {
        case .zhHant: self.zhHant
        case .zhHans: self.zhHans
        case .en, .ja: self.en ?? self.zhHant
        }
    }

    /// Every language written.
    var all: [String] {
        [self.zhHant, self.zhHans] + [self.en].compactMap(\.self)
    }
}

/// 客群: who a 場面 is for, by the ids the 主題組合 use.
nonisolated enum SceneAudience: String, Decodable, CaseIterable {
    case student
    case workingHoliday = "working-holiday"
    case travel
}

/// Each 場面 is made once for one 客群 and may be tagged as also useful to others.
nonisolated struct SceneAudiences: Hashable, Decodable {
    let primary: SceneAudience
    let also: [SceneAudience]

    private enum CodingKeys: String, CodingKey {
        case primary, also
    }

    init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.primary = try c.decode(SceneAudience.self, forKey: .primary)
        self.also = try c.decodeIfPresent([SceneAudience].self, forKey: .also) ?? []
    }
}

nonisolated enum SceneAccess: String, Decodable {
    case free
    case lifetime
}

/// Localizable string key describing the language shown by the transcript button.
nonisolated enum SceneTranscriptLabel {
    static func key(for destination: Destination) -> String {
        switch destination {
        case .japan: "顯示日文"
        case .australia: "顯示英文"
        }
    }
}

/// Resolve an existing walk's scene before exposing its state or allowing actions.
@MainActor
enum SceneWalkSceneResolver {
    static func accepts(_ scene: PracticeScene, id: SceneID) -> Bool {
        scene.id == id && SceneShelf.supportedSchemas.contains(scene.schemaVersion) && scene.destination == .japan
            && scene.media.isReady && !scene.hasUnsupportedWalkSpeaker
    }

    static func resolve(
        id: SceneID,
        lookup: @MainActor () -> PracticeScene?,
        load: @MainActor () async -> Void
    ) async
        -> PracticeScene?
    {
        if let current = lookup() {
            if current.hasUnsupportedWalkSpeaker || current.id != id || current.destination != .japan
                || !SceneShelf.supportedSchemas.contains(current.schemaVersion) { return nil }
            if current.media.isReady { return current }
        }
        await load()
        guard !Task.isCancelled, let loaded = lookup(), self.accepts(loaded, id: id) else { return nil }
        return loaded
    }
}

nonisolated struct PracticeScene: Identifiable, Hashable, Decodable {
    let schemaVersion: Int
    let id: SceneID
    let revision: Int
    /// The 地區 it happens in. Its lines are in that 地區's language and its
    /// `wordIds` name that 地區's 圖鑑, so only a learner there is offered it.
    let destination: Destination
    let audience: SceneAudiences
    let access: SceneAccess
    let title: LocalizedText
    let summary: LocalizedText
    let questions: [SceneQuestion]
    /// The immersive staging: where the traveller stands and what they can
    /// do at each 問句. A scene without one keeps the plain practice screen.
    let stage: SceneStage?
    /// Every line this scene says, split into words, keyed by the line's exact
    /// text so a phrasing, a 回應 and a reply share one entry.
    let gloss: [String: [GlossToken]]?
    /// Where its clips and photos are. Not in the file: whoever loads a
    /// downloaded 場面 says so.
    var media: SceneMedia = .bundled

    private enum CodingKeys: String, CodingKey {
        case schemaVersion, id, revision, destination, audience, access, title, summary, questions, stage, gloss
    }

    init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.schemaVersion = try c.decode(Int.self, forKey: .schemaVersion)
        self.id = try c.decode(SceneID.self, forKey: .id)
        self.revision = try c.decode(Int.self, forKey: .revision)
        self.destination = try c.decode(Destination.self, forKey: .destination)
        self.audience = try c.decode(SceneAudiences.self, forKey: .audience)
        self.access = try c.decode(SceneAccess.self, forKey: .access)
        self.title = try c.decode(LocalizedText.self, forKey: .title)
        self.summary = try c.decode(LocalizedText.self, forKey: .summary)
        self.questions = try c.decode([SceneQuestion].self, forKey: .questions)
        self.stage = try c.decodeIfPresent(SceneStage.self, forKey: .stage)
        self.gloss = try c.decodeIfPresent([String: [GlossToken]].self, forKey: .gloss)
        try self.validateReadOnlyAndContext(c)
        try self.validateSchemaSpeakersAndSafety(c)
        try self.validateSafetyAndResponse(c)
    }

    private func validateReadOnlyAndContext(_ c: KeyedDecodingContainer<CodingKeys>) throws {
        if self.schemaVersion != 4, self.questions.contains(where: { $0.wordReveal != nil }) {
            throw DecodingError.dataCorruptedError(
                forKey: .questions,
                in: c,
                debugDescription: "wordReveal requires schema 4"
            )
        }
        if self.schemaVersion != 4, self.questions.contains(where: { $0.beforeQuestion != nil }) {
            throw DecodingError.dataCorruptedError(
                forKey: .questions,
                in: c,
                debugDescription: "beforeQuestion requires schema 4"
            )
        }
        for question in self.questions {
            if question.wordReveal != nil, question.kind == .screen, question.beforeQuestion == nil {
                throw DecodingError.dataCorruptedError(
                    forKey: .questions,
                    in: c,
                    debugDescription: "protected screen requires beforeQuestion"
                )
            }
            for phrasing in question.phrasings {
                guard let screen = phrasing.screen else { continue }
                if screen.interaction == .readOnly {
                    guard self.schemaVersion == 4, question.kind == .screen,
                          !screen.heading.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
                          screen.detail.map({ !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }) ?? true,
                          self.stage?.steps[question.id.rawValue]?.machine == nil,
                          question.choices
                          .allSatisfy({ !$0.id.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }),
                          question.choices.filter(\.correct).count == 1,
                          question.choices.allSatisfy({ choice in
                              choice.text.all.allSatisfy { !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }
                                  && (self.destination != .japan || choice.text.en != nil)
                          }),
                          screen.buttons.isEmpty, let order = screen.choiceOrder,
                          order.count == question.choices.count,
                          Set(order).count == order.count,
                          Set(order) == Set(question.choices.map(\.id))
                    else {
                        throw DecodingError.dataCorruptedError(
                            forKey: .questions, in: c,
                            debugDescription: "read-only screen requires schema 4, no buttons and a complete choiceOrder"
                        )
                    }
                } else if screen.interaction == .contextOnly {
                    let choiceIDs = question.choices.map(\.id)
                    let buttonIDs = screen.buttons.map(\.choiceId)
                    guard self.schemaVersion == 4, question.kind == .listening,
                          self.stage?.steps[question.id.rawValue] == nil,
                          !screen.heading.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty,
                          screen.detail.map({ !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }) ?? true,
                          screen.choiceOrder == nil, !choiceIDs.isEmpty,
                          choiceIDs.allSatisfy({ !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }),
                          Set(choiceIDs).count == choiceIDs.count,
                          question.choices.filter(\.correct).count == 1,
                          buttonIDs.count == choiceIDs.count, Set(buttonIDs).count == buttonIDs.count,
                          Set(buttonIDs) == Set(choiceIDs),
                          screen.buttons
                          .allSatisfy({ !$0.text.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty })
                    else {
                        throw DecodingError.dataCorruptedError(
                            forKey: .questions, in: c,
                            debugDescription: "context-only requires schema 4 listening, distinct complete noninteractive items"
                        )
                    }
                } else if screen.choiceOrder != nil {
                    throw DecodingError.dataCorruptedError(
                        forKey: .questions, in: c,
                        debugDescription: "choiceOrder requires a read-only screen"
                    )
                }
            }
            if let before = question.beforeQuestion {
                guard before.all.allSatisfy({ !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }),
                      self.destination != .japan || before.en != nil
                else {
                    throw DecodingError.dataCorruptedError(
                        forKey: .questions,
                        in: c,
                        debugDescription: "beforeQuestion requires nonempty localized text"
                    )
                }
            }
        }
    }

    private func validateSchemaSpeakersAndSafety(_ c: KeyedDecodingContainer<CodingKeys>) throws {
        if self.schemaVersion != 4, self.questions.contains(where: { $0.safetyAfterAttempt != nil }) {
            throw DecodingError.dataCorruptedError(
                forKey: .questions,
                in: c,
                debugDescription: "safetyAfterAttempt requires schema 4"
            )
        }
        if self.schemaVersion != 4,
           self.questions.contains(where: { $0.phrasings.contains(where: { $0.speaker == .lifeguard }) })
        {
            throw DecodingError.dataCorruptedError(
                forKey: .questions,
                in: c,
                debugDescription: "lifeguard speaker requires schema 4"
            )
        }
        if self.schemaVersion != 4,
           self.questions.contains(where: { $0.phrasings.contains(where: { $0.speaker == .customer }) })
        {
            throw DecodingError.dataCorruptedError(
                forKey: .questions,
                in: c,
                debugDescription: "customer speaker requires schema 4"
            )
        }
        if self.schemaVersion != 4,
           self.questions.contains(where: { $0.phrasings.contains(where: { $0.speaker == .manager }) })
        {
            throw DecodingError.dataCorruptedError(
                forKey: .questions,
                in: c,
                debugDescription: "manager speaker requires schema 4"
            )
        }
        if self.schemaVersion != 4,
           self.questions.contains(where: { $0.phrasings.contains(where: { $0.speaker == .supervisor }) })
        {
            throw DecodingError.dataCorruptedError(
                forKey: .questions,
                in: c,
                debugDescription: "supervisor speaker requires schema 4"
            )
        }
        if self.schemaVersion != 4,
           self.questions.contains(where: { $0.phrasings.contains(where: { $0.speaker == .guest }) })
        {
            throw DecodingError.dataCorruptedError(
                forKey: .questions,
                in: c,
                debugDescription: "guest speaker requires schema 4"
            )
        }
        if self.schemaVersion != 4,
           self.questions.contains(where: { $0.phrasings.contains(where: { $0.speaker == .tutor }) })
        {
            throw DecodingError.dataCorruptedError(
                forKey: .questions,
                in: c,
                debugDescription: "tutor speaker requires schema 4"
            )
        }
        if self.schemaVersion != 4,
           self.questions.contains(where: { $0.phrasings.contains(where: { $0.speaker == .headTenant }) })
        {
            throw DecodingError.dataCorruptedError(
                forKey: .questions,
                in: c,
                debugDescription: "headTenant speaker requires schema 4"
            )
        }
        if self.schemaVersion != 4,
           self.questions.contains(where: { $0.phrasings.contains(where: { $0.speaker == .coworker }) })
        {
            throw DecodingError.dataCorruptedError(
                forKey: .questions,
                in: c,
                debugDescription: "coworker speaker requires schema 4"
            )
        }
        if self.schemaVersion != 4,
           self.questions.contains(where: { $0.phrasings.contains(where: { $0.speaker == .stationStaff }) })
        {
            throw DecodingError.dataCorruptedError(
                forKey: .questions,
                in: c,
                debugDescription: "stationStaff speaker requires schema 4"
            )
        }
        try self.validateTransportSpeakers(c)
        try self.validateEducationSpeakers(c)
    }

    private func validateEducationSpeakers(_ c: KeyedDecodingContainer<CodingKeys>) throws {
        if self.schemaVersion != 4,
           self.questions
           .contains(where: {
               $0.phrasings.contains(where: { $0.speaker == .teacher || $0.speaker == .seniorColleague })
           })
        {
            throw DecodingError.dataCorruptedError(
                forKey: .questions,
                in: c,
                debugDescription: "teacher and seniorColleague speakers require schema 4"
            )
        }
    }

    private func validateTransportSpeakers(_ c: KeyedDecodingContainer<CodingKeys>) throws {
        if self.schemaVersion != 4,
           self.questions
           .contains(where: { $0.phrasings.contains(where: { $0.speaker == .driver || $0.speaker == .announcement }) })
        {
            throw DecodingError.dataCorruptedError(
                forKey: .questions,
                in: c,
                debugDescription: "driver and announcement speakers require schema 4"
            )
        }
    }

    private func validateSafetyAndResponse(_ c: KeyedDecodingContainer<CodingKeys>) throws {
        for question in self.questions {
            if let safety = question.safetyAfterAttempt {
                guard safety.all.allSatisfy({ !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }),
                      self.destination != .japan || safety.en != nil
                else {
                    throw DecodingError.dataCorruptedError(
                        forKey: .questions,
                        in: c,
                        debugDescription: "safetyAfterAttempt requires nonempty localized text"
                    )
                }
            }
        }
        for question in self.questions where question.response.answer != nil {
            let answer = question.response.answer
            let correct = question.choices.filter(\.correct)
            guard self.schemaVersion == 4, question.kind == .screen,
                  question.wordReveal == .afterResolution, question.beforeQuestion != nil,
                  !question.phrasings.isEmpty,
                  question.phrasings.allSatisfy({ $0.screen?.interaction == .readOnly }),
                  correct.count == 1, answer == correct.first?.text,
                  self.destination != .japan || answer?.en != nil
            else {
                throw DecodingError.dataCorruptedError(
                    forKey: .questions, in: c,
                    debugDescription: "answer requires protected read-only schema 4 and the exact correct choice"
                )
            }
        }
        if self.schemaVersion != 4, self.questions.contains(where: { $0.response.action != nil }) {
            throw DecodingError.dataCorruptedError(
                forKey: .questions,
                in: c,
                debugDescription: "action responses require schema 4"
            )
        }
        if self.schemaVersion == 4,
           self.questions
           .contains(where: {
               $0.response.action == nil && $0.response.answer == nil && $0.response.text
                   .trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
           })
        {
            throw DecodingError.dataCorruptedError(
                forKey: .questions,
                in: c,
                debugDescription: "schema 4 response text must be nonempty"
            )
        }
        if self.schemaVersion == 4, self.destination == .japan,
           self.questions.contains(where: { $0.response.action?.en == nil && $0.response.action != nil })
        {
            throw DecodingError.dataCorruptedError(
                forKey: .questions,
                in: c,
                debugDescription: "Japanese scene action requires English text"
            )
        }
    }

    var hasLifeguard: Bool {
        self.questions.contains { $0.phrasings.contains { $0.speaker == .lifeguard } }
    }

    var hasUnsupportedWalkSpeaker: Bool {
        self.questions
            .contains {
                $0.phrasings
                    .contains {
                        $0.speaker == .lifeguard || $0.speaker == .customer || $0.speaker == .manager || $0
                            .speaker == .supervisor || $0.speaker == .guest || $0.speaker == .tutor || $0
                            .speaker == .headTenant || $0.speaker == .coworker || $0.speaker == .stationStaff || $0
                            .speaker == .driver || $0.speaker == .announcement || $0.speaker == .teacher || $0
                            .speaker == .seniorColleague
                    }
            }
    }

    func stageStep(_ question: SceneQuestionID) -> StageStep? {
        self.stage?.steps[question.rawValue]
    }

    /// The words of `line`, when they are written and add up to it exactly.
    func gloss(_ line: String) -> [GlossToken]? {
        guard let tokens = self.gloss?[line], tokens.map(\.t).joined() == line else { return nil }
        return tokens
    }
}

/// One piece of a glossed line. A piece with no meaning (a particle,
/// punctuation) is glue between the words and cannot be tapped.
nonisolated struct GlossToken: Hashable, Decodable {
    let t: String
    /// The reading in kana, when the piece has kanji.
    let r: String?
    let m: LocalizedText?
}

nonisolated struct SceneQuestion: Identifiable, Hashable, Decodable {
    enum Kind: String, Decodable {
        /// Play a phrasing, pick what it means.
        case listening
        /// Look at a register or ordering screen, tap the button to press.
        case screen
    }

    let id: SceneQuestionID
    let kind: Kind
    let goal: LocalizedText
    /// Optional context displayed and acknowledged before this question begins.
    let beforeQuestion: LocalizedText?
    /// Safety shown only after this question receives an answer.
    let safetyAfterAttempt: LocalizedText?
    let phrasings: [Phrasing]
    let choices: [SceneChoice]
    let response: SceneResponse
    let explanation: LocalizedText
    let wordIds: [String]
    enum WordReveal: String, Decodable { case afterResolution }
    let wordReveal: WordReveal?

    /// Preview surfaces must not reveal the answer or its playback before practice.
    var hidesPreviewContent: Bool {
        self.wordReveal != nil || self.phrasings.contains { $0.screen?.interaction == .contextOnly }
    }

    var previewMeaning: LocalizedText? {
        guard !self.hidesPreviewContent else { return nil }
        return self.kind == .listening ? self.choices.first(where: \.correct)?.text : self.goal
    }

    var lookLine: SpokenLine? {
        guard !self.hidesPreviewContent else { return nil }
        return (self.phrasings.filter { $0.role == .first } + self.phrasings.filter { $0.role == .review })
            .lazy.compactMap(\.spoken).first
    }

    func protectedDetailLabel(_ language: UILanguage) -> String {
        switch language {
        case .zhHant: "題目內容於練習中顯示"
        case .zhHans: "题目内容在练习中显示"
        case .en: "Question content appears in practice"
        case .ja: "問題の内容は練習中に表示されます"
        }
    }

    func protectedRecapLabel(_ language: UILanguage) -> String {
        switch language {
        case .zhHant: "受保護的題目"
        case .zhHans: "受保护的题目"
        case .en: "Protected question"
        case .ja: "保護された問題"
        }
    }

    /// The legacy screen goal is hidden when separate pre-question context exists.
    var showsPracticeGoal: Bool {
        self.beforeQuestion == nil && self.wordReveal == nil
    }

    /// The one phrasing first practice uses.
    var firstPhrasing: Phrasing? {
        self.phrasings.first { $0.role == .first }
    }

    func phrasing(_ id: PhrasingID) -> Phrasing? {
        self.phrasings.first { $0.id == id }
    }
}

/// One recorded line: what is said, by which TTS voice, in which bundled file.
nonisolated struct SpokenLine: Hashable {
    let text: String
    let voice: String
    let audio: String
}

nonisolated struct Phrasing: Identifiable, Hashable, Decodable {
    enum Role: String, Decodable {
        case first
        case review
    }

    enum Speaker: String, Decodable {
        case clerk
        /// Counter staff who are not shop clerks, such as at a post office (職員).
        case staff
        case lifeguard
        case customer
        case manager
        case supervisor
        case guest
        case tutor
        case headTenant
        case coworker
        case stationStaff
        case driver
        case announcement
        case teacher
        case seniorColleague
        case register
        case screen
    }

    enum Speed: String, Decodable {
        case normal
        case fast
    }

    let id: PhrasingID
    let role: Role
    let speaker: Speaker
    let speed: Speed
    let ambience: Bool
    /// Nil only for a screen shown with nothing said over it.
    let spoken: SpokenLine?
    let screen: ScreenMock?

    /// Review prefers these: the version furthest from the clear first practice.
    var isHardest: Bool {
        self.speed == .fast && self.ambience
    }

    private enum CodingKeys: String, CodingKey {
        case id, role, speaker, text, voice, speed, ambience, screen, audio
    }

    init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        self.id = try c.decode(PhrasingID.self, forKey: .id)
        self.role = try c.decode(Role.self, forKey: .role)
        self.speaker = try c.decode(Speaker.self, forKey: .speaker)
        self.speed = try c.decode(Speed.self, forKey: .speed)
        self.ambience = try c.decode(Bool.self, forKey: .ambience)
        self.screen = try c.decodeIfPresent(ScreenMock.self, forKey: .screen)
        let text = try c.decodeIfPresent(String.self, forKey: .text)
        let voice = try c.decodeIfPresent(String.self, forKey: .voice)
        let audio = try c.decodeIfPresent(String.self, forKey: .audio)
        switch (text, voice, audio) {
        case let (text?, voice?, audio?):
            self.spoken = SpokenLine(text: text, voice: voice, audio: audio)
        case (nil, nil, nil):
            self.spoken = nil
        default:
            throw DecodingError.dataCorruptedError(
                forKey: .text,
                in: c,
                debugDescription: "\(self.id.rawValue): text, voice and audio must be all set or all null"
            )
        }
    }
}

nonisolated struct SceneChoice: Identifiable, Hashable, Decodable {
    /// Unique within its question. On a screen question it also names the
    /// button its `ScreenMock` draws for it.
    let id: String
    let text: LocalizedText
    let correct: Bool
}

nonisolated struct SceneResponse: Hashable, Decodable {
    /// What to say, or the label of the button to press.
    let text: String
    /// A localized action to show after answering; never a recorded line.
    let action: LocalizedText?
    /// A localized answer shown only after the question is correctly resolved.
    let answer: LocalizedText?
    /// Nil when the answer is a button press with nothing to say.
    let clip: Clip?

    struct Clip: Hashable {
        let audio: String
        let voice: String
    }

    private enum CodingKeys: String, CodingKey {
        case text, action, answer, audio, voice
    }

    init(from decoder: any Decoder) throws {
        let c = try decoder.container(keyedBy: CodingKeys.self)
        let text = try c.decodeIfPresent(String.self, forKey: .text)
        self.action = try c.decodeIfPresent(LocalizedText.self, forKey: .action)
        self.answer = try c.decodeIfPresent(LocalizedText.self, forKey: .answer)
        let nonblank = { (s: String) in !s.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }
        if let action = self.action {
            guard text == nil, self.answer == nil, action.all.allSatisfy(nonblank),
                  try c.decodeIfPresent(String.self, forKey: .audio) == nil, try c.decodeIfPresent(
                      String.self,
                      forKey: .voice
                  ) == nil
            else {
                throw DecodingError.dataCorruptedError(
                    forKey: .action,
                    in: c,
                    debugDescription: "action must be nonempty and cannot include text or audio"
                )
            }
            self.text = ""
        } else if let answer = self.answer {
            guard text == nil, answer.all.allSatisfy(nonblank),
                  try c.decodeIfPresent(String.self, forKey: .audio) == nil,
                  try c.decodeIfPresent(String.self, forKey: .voice) == nil
            else {
                throw DecodingError.dataCorruptedError(
                    forKey: .answer, in: c,
                    debugDescription: "answer must be nonempty and cannot include text or audio"
                )
            }
            self.text = ""
        } else {
            guard let text else {
                throw DecodingError.dataCorruptedError(
                    forKey: .text,
                    in: c,
                    debugDescription: "response text must be nonempty"
                )
            }
            self.text = text
        }
        let audio = try c.decodeIfPresent(String.self, forKey: .audio)
        let voice = try c.decodeIfPresent(String.self, forKey: .voice)
        switch (audio, voice) {
        case let (audio?, voice?): self.clip = Clip(audio: audio, voice: voice)
        case (nil, nil): self.clip = nil
        default:
            throw DecodingError.dataCorruptedError(
                forKey: .audio,
                in: c,
                debugDescription: "response audio and voice must be both set or both null"
            )
        }
    }
}
