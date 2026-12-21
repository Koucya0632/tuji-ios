import Foundation

struct GlossSpan: Codable, Hashable {}
enum TargetLanguage { case en, ja }
struct LearningDirection { var targetLanguage: TargetLanguage = .en }
struct UserSettings { var accent: String = "us"
    var learningDirection = LearningDirection()
}

struct StudyQueueWord { let word: String
    let taggedLanguage: TargetLanguage?
    let id: String
}

struct CardWord { let word: String
    let taggedLanguage: TargetLanguage?
    let id: String
    let audioUrls: [String: String]?
}

struct Word { let word: String
    let taggedLanguage: TargetLanguage?
    let id: String
    let audioUrls: [String: String]?
}

@MainActor
final class WordsStore {
    static let shared = WordsStore()
    func find(id: String) -> CardWord? {
        fatalError("sentence must not look up headword")
    }
}
