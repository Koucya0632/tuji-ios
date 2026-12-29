// White clock text, for a page whose top is ink.
//
// The app is light everywhere, so the status bar's text is dark and would
// vanish on ink. The only way to turn it from SwiftUI is the scheme of the
// whole window, so it is asked for only while the page is the one on show:
// not under a page pushed over it, and not while another tab is up (every
// tab's page stays mounted).

import SwiftUI

extension EnvironmentValues {
    /// Whether the tab a page sits in is the one on show.
    @Entry var tabIsOnShow = true
}

extension View {
    func inkStatusBar(_ isOn: Bool = true) -> some View {
        self.modifier(InkStatusBar(isOn: isOn))
    }
}

private struct InkStatusBar: ViewModifier {
    let isOn: Bool
    @Environment(\.tabIsOnShow) private var tabIsOnShow
    @State private var isOnShow = false

    func body(content: Content) -> some View {
        content
            .environment(\.colorScheme, .light)
            .onAppear { self.isOnShow = true }
            .onDisappear { self.isOnShow = false }
            .preferredColorScheme(self.isOn && self.isOnShow && self.tabIsOnShow ? .dark : nil)
    }
}
