// A 問句's 相關詞條: its `wordIds` looked up in the dictionary `WordsStore`
// already holds. Nothing is bundled, so offline or before the first load the
// list is shorter or empty, and the screens hide it rather than explain.
//
// A lock only marks a topic this account may not study. Browsing is never
// gated, so a locked word still opens.

import Foundation

struct SceneWord: Identifiable, Hashable {
    let word: CardWord
    /// Studying this word's topic needs 永久會員.
    let isLocked: Bool

    var id: String {
        self.word.id
    }
}

enum SceneWords {
    /// Ids the dictionary does not have are dropped; the rest keep the JSON's order.
    ///
    /// - Parameter studyable: `Membership.studyableCategories`. nil = no gate,
    ///   so nothing is locked.
    /// - Parameter scene: the 地區 the scene happens in. Its ids name words of
    ///   that 地區's 圖鑑, and `words` is the learner's, so a learner in
    ///   another 地區 gets none.
    static func resolve(
        ids: [String],
        in words: [CardWord],
        studyable: [String]?,
        scene: Destination,
        learner: Destination
    )
        -> [SceneWord]
    {
        guard scene == learner else { return [] }
        let allowed = studyable.map(Set.init)
        return ids.compactMap { id in
            guard let word = words.first(where: { $0.id == id }) else { return nil }
            return SceneWord(word: word, isLocked: allowed.map { !$0.contains(word.category) } ?? false)
        }
    }
}
