// 相關詞條 under a 問句: picture, headword, reading and meaning, one row per
// word. 進店前看一眼 pushes the word page; the practice screen opens a sheet,
// so coming back does not land on a fresh `.task` that replays the line.

import NukeUI
import SwiftUI

extension SceneQuestion {
    /// Reading `LiveEffectiveEntitlement` and the store from a view body keeps
    /// the locks and rows current as either loads.
    func relatedWords(of scene: PracticeScene, in store: WordsStore, learner: Destination) -> [SceneWord] {
        SceneWords.resolve(
            ids: self.wordIds,
            in: store.words,
            studyable: LiveEffectiveEntitlement.shared.membership?.studyableCategories,
            scene: scene.destination,
            learner: learner
        )
    }
}

/// A 圖鑑 word beside a 問句: the word, how it reads and what it means, and its
/// picture.
struct SceneWordRow: View {
    let item: SceneWord
    /// Ends in ›, where nothing else says it can be opened.
    var opens = false

    var body: some View {
        let word = self.item.word
        let reading = word.reading.flatMap { $0 == word.word ? nil : $0 }
        HStack(alignment: .firstTextBaseline, spacing: 12) {
            VStack(alignment: .leading, spacing: 0) {
                HStack(spacing: Space.s1) {
                    Text(verbatim: word.word)
                        .font(.tujiBody(.strong))
                        .foregroundStyle(.tujiInk)
                    if self.item.isLocked {
                        Image(systemName: "lock.fill")
                            .font(.tujiIcon(11, weight: .semibold))
                            .foregroundStyle(.tujiInk3)
                            .accessibilityLabel(Text("學習這個主題需要永久會員"))
                    }
                }
                Text(verbatim: [reading, word.chinese].compactMap(\.self).joined(separator: " · "))
                    .font(.scene(13, bold: false))
                    .foregroundStyle(.tujiInk2)
                    .lineLimit(2)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            if self.opens {
                Image(systemName: "chevron.right")
                    .font(.tujiIcon(12, weight: .bold))
                    .foregroundStyle(.tujiInk)
                    .padding(.trailing, -6)
            }
            LazyImage(url: word.imageURL) { state in
                if let image = state.image {
                    image.resizable().aspectRatio(contentMode: .fill)
                } else {
                    Color.tujiPaper2
                }
            }
            .frame(width: 44, height: 44)
            .clipped()
            // Its top sits with the top of the word.
            .alignmentGuide(.firstTextBaseline) { _ in 16 }
        }
        .contentShape(.rect)
        .accessibilityElement(children: .combine)
    }
}

struct SceneWordList: View {
    let words: [SceneWord]
    let open: (CardWord) -> Void

    var body: some View {
        VStack(alignment: .leading, spacing: Space.s1) {
            Text("相關詞條")
                .font(.tujiLabel)
                .tracking(0.5)
                .foregroundStyle(.tujiInk3)
            ForEach(self.words) { item in
                Button { self.open(item.word) } label: { self.row(item) }
                    .buttonStyle(.plain)
            }
        }
    }

    private func row(_ item: SceneWord) -> some View {
        let word = item.word
        let reading = word.reading.flatMap { $0 == word.word ? nil : $0 }
        return HStack(spacing: Space.s3) {
            LazyImage(url: word.imageURL) { state in
                if let image = state.image {
                    image.resizable().aspectRatio(contentMode: .fill)
                } else {
                    Color.tujiPaper2
                }
            }
            .frame(width: 44, height: 44)
            .clipped()
            VStack(alignment: .leading, spacing: 2) {
                HStack(spacing: Space.s1) {
                    Text(verbatim: word.word)
                        .font(.scene(15))
                        .foregroundStyle(.tujiInk)
                    if item.isLocked {
                        Image(systemName: "lock.fill")
                            .font(.tujiIcon(11, weight: .semibold))
                            .foregroundStyle(.tujiInk3)
                            .accessibilityLabel(Text("學習這個主題需要永久會員"))
                    }
                }
                Text(verbatim: [reading, word.chinese].compactMap(\.self).joined(separator: " · "))
                    .font(.tujiLabel)
                    .foregroundStyle(.tujiInk3)
                    .lineLimit(1)
            }
            Spacer(minLength: Space.s2)
            TujiRowAccessory()
        }
        .frame(minHeight: 56)
        .contentShape(.rect)
    }
}
