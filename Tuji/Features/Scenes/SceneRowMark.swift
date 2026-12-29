// The one thing a 場面's row in the list says after its name. A 場面 not
// visited yet says nothing, so what is in sight is where the learner has been.

import SwiftUI

nonisolated enum SceneRowMark: Hashable {
    /// Due today: the list's only yellow.
    case today
    /// Half done: the 問句 practice resumes on.
    case resume(Int)
    case later(LocalDay)
    case complete
    /// 永久會員 only, for an account that is not one.
    case locked
    case downloading
    case notHere
    case none

    /// A lock comes first, since nothing behind it can be practised; then where
    /// the learner stands, which matters more than whether the files are here.
    init(_ status: SceneStatus, resumesAt question: Int, isLocked: Bool, download: SceneDownload?) {
        guard !isLocked else {
            self = .locked
            return
        }
        self = switch (status, download) {
        case (.reviewDue, _): .today
        case (.inProgress, _): .resume(question)
        case let (.reviewLater(due), _): .later(due)
        case (.complete, _): .complete
        case (.notStarted, .downloading): .downloading
        case (.notStarted, .some): .notHere
        case (.notStarted, .none): .none
        }
    }

    /// In words, which VoiceOver reads for the symbols too.
    @MainActor
    var words: LocalizedStringKey? {
        switch self {
        case .today: "今天複習"
        case let .resume(question): "練到第 \(question) 句"
        case let .later(due): due.reviewLabel()
        case .complete: "複習完了"
        case .locked: "永久會員"
        case .downloading: "下載中"
        case .notHere: "還沒下載"
        case .none: nil
        }
    }
}

struct SceneRowMarkView: View {
    let mark: SceneRowMark

    var body: some View {
        switch self.mark {
        case .locked:
            self.symbol("lock")
        case .notHere:
            self.symbol("arrow.down.to.line")
        default:
            if let words = self.mark.words { self.text(Text(words)).fixedSize() }
        }
    }

    @ViewBuilder
    private func text(_ words: Text) -> some View {
        switch self.mark {
        case .today:
            words
                .font(.tujiLabel)
                .foregroundStyle(.tujiInk)
                .padding(.horizontal, Space.s2)
                .padding(.vertical, 2)
                .background(.tujiCurrent)
        case .resume:
            words.font(.tujiLabel).foregroundStyle(.tujiInk)
        default:
            words.font(.scene(13, bold: false)).foregroundStyle(.tujiInk2)
        }
    }

    private func symbol(_ name: String) -> some View {
        Image(systemName: name)
            .font(.tujiIcon(16, weight: .semibold))
            .foregroundStyle(.tujiInk2)
    }
}
