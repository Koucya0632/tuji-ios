// What a staged 問句 is showing. The photo, what lies on the counter and the
// black box all read this one value, so they change together.

enum StageMoment: Hashable {
    /// Before anything plays: what the traveller is here to do.
    case door
    /// A line plays, with nothing to answer by until it ends. `again` after a
    /// first miss.
    case listening(again: Bool)
    /// The traveller's turn.
    case acting
    /// Their turn once more, after a second miss gave away what was said.
    case told
    /// They did what the trip wanted, and this follows.
    case happening
    /// What was said, to read, hear again and say.
    case paper

    /// - Parameters:
    ///   - isWaiting: the line has not been heard to its end.
    ///   - isSettled: what followed has been on show long enough.
    init(
        entered: Bool,
        phase: ScenePracticeSession.QuestionPhase,
        kind: SceneQuestion.Kind,
        isWaiting: Bool,
        isSettled: Bool
    ) {
        guard entered else {
            self = .door
            return
        }
        self = switch phase {
        case .presenting: isWaiting ? .listening(again: false) : .acting
        // Only a line can be given away: a machine says nothing to explain.
        case let .answeredWrong(tried) where kind == .listening && tried.count > 1: .told
        case .answeredWrong: isWaiting ? .listening(again: true) : .acting
        case .revealed: isSettled ? .paper : .happening
        }
    }
}
