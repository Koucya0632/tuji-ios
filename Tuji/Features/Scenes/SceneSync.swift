// Keeps 場面 up to date while someone is signed in. It hangs on the shell
// because it has to run whichever tab is showing.

import SwiftUI

extension View {
    func sceneSync() -> some View {
        modifier(SceneSyncModifier())
    }
}

private struct SceneSyncModifier: ViewModifier {
    @Environment(SettingsStore.self) private var settings
    @Environment(NetworkMonitor.self) private var network
    @Environment(\.scenePhase) private var scenePhase

    func body(content: Content) -> some View {
        content
            // On launch, and whenever the answer could change: another 地區, a
            // purchase, or Wi-Fi arriving or going.
            .task(id: self.key) { await self.refresh() }
            .onChange(of: self.scenePhase) { _, phase in
                guard phase == .active else { return }
                Task { await self.refresh() }
            }
    }

    private struct Key: Hashable {
        let destination: Destination
        let tier: MembershipTier
        let isConnected: Bool
        let allowsAutoDownload: Bool
    }

    private var key: Key {
        Key(
            destination: self.settings.current.learningDirection.destination,
            tier: LiveEffectiveEntitlement.shared.tier,
            isConnected: self.network.isConnected,
            allowsAutoDownload: self.network.allowsAutoDownload
        )
    }

    private func refresh() async {
        await SceneLibrary.shared.refresh(destination: self.key.destination, tier: self.key.tier)
    }
}
