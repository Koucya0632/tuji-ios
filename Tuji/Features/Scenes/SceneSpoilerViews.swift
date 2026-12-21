import SwiftUI

/// The complete detail preview is withheld, including its playback controls.
struct SceneProtectedDetail<Content: View>: View {
    let question: SceneQuestion
    let language: UILanguage
    @ViewBuilder let content: () -> Content

    var body: some View {
        if !question.hidesPreviewContent {
            self.content()
        } else {
            Text(verbatim: question.protectedDetailLabel(self.language))
                .font(.tujiLabel)
                .foregroundStyle(.tujiInk3)
        }
    }
}

/// A walk's asked/understood flags do not prove a correct answer.
struct SceneWalkRecapGoalText: View {
    let question: SceneQuestion
    let language: UILanguage

    var body: some View {
        Text(verbatim: !self.question.hidesPreviewContent
            ? self.question.goal.resolved(self.language) : self.question.protectedRecapLabel(self.language))
    }
}
