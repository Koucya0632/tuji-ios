import SwiftUI

/// Do not open a saved scene or resolve its access against the temporary bundle.
struct SceneCacheGate<Content: View>: View {
    let ready: Bool
    @ViewBuilder var content: () -> Content
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        if self.ready {
            self.content()
        } else {
            VStack(spacing: Space.s3) {
                ProgressView("載入中…")
                    .accessibilityIdentifier("scene-cache-loading")
                Button("返回") { self.dismiss() }
                    .accessibilityIdentifier("scene-cache-exit")
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            .background(.tujiPaper)
            .toolbar(.hidden, for: .navigationBar)
        }
    }
}
