// 地區 — the country a user's 圖鑑, 場面 and 旅遊 belong to (parent repo
// ADR 0004). It is not the language being learned: two 地區 can share one, so
// code that decides by place reads this and code that decides by language
// reads `TargetLanguage`. Decide by 地區 with an exhaustive `switch`, never
// `== .japan ? … : …`, so a new case is a compile error at every place that
// has to answer for it.
//
// The server does not send a 地區 yet. Until it does, it is read off the
// learning direction, in `LearningDirection.destination` and nowhere else.

nonisolated enum Destination: String, Codable, Hashable, CaseIterable {
    case japan
    case australia

    /// The language this 地區's 場面 are spoken in.
    var language: TargetLanguage {
        switch self {
        case .japan: .ja
        case .australia: .en
        }
    }
}

extension LearningDirection {
    var destination: Destination {
        switch self {
        case .zhJa: .japan
        case .zhEn: .australia
        }
    }
}
