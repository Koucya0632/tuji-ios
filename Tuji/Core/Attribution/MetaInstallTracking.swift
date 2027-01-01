import AppTrackingTransparency
import FacebookCore
import UIKit

/// Meta attribution starts only after Apple's tracking permission is granted.
/// Automatic event, purchase, metadata, and product-improvement logging remain off.
@MainActor
final class MetaInstallTracking {
    static let shared = MetaInstallTracking(
        isActive: { UIApplication.shared.applicationState == .active },
        status: { ATTrackingManager.trackingAuthorizationStatus },
        request: { await ATTrackingManager.requestTrackingAuthorization() },
        activate: {
            ApplicationDelegate.shared.initializeSDK()
            Settings.shared.isAdvertiserIDCollectionEnabled = true
            AppEvents.shared.activateApp()
        },
        deactivate: { Settings.shared.isAdvertiserIDCollectionEnabled = false }
    )

    private let isActive: () -> Bool
    private let status: () -> ATTrackingManager.AuthorizationStatus
    private let request: () async -> ATTrackingManager.AuthorizationStatus
    private let activate: () -> Void
    private let deactivate: () -> Void
    private var requesting = false
    private var started = false

    init(
        isActive: @escaping () -> Bool,
        status: @escaping () -> ATTrackingManager.AuthorizationStatus,
        request: @escaping () async -> ATTrackingManager.AuthorizationStatus,
        activate: @escaping () -> Void,
        deactivate: @escaping () -> Void = {}
    ) {
        self.isActive = isActive
        self.status = status
        self.request = request
        self.activate = activate
        self.deactivate = deactivate
    }

    func startIfAllowed() async {
        #if DEBUG
        // Debug builds must not send developer installs to the production app
        // unless a developer opts in for a controlled integration test.
        if self === Self.shared,
           ProcessInfo.processInfo.environment["TUJI_META_TEST_EVENTS"] != "1" { return }
        #endif
        guard !requesting, isActive() else { return }
        if started {
            if status() != .authorized {
                deactivate()
                started = false
            }
            return
        }
        requesting = true
        defer { requesting = false }

        var authorization = status()
        if authorization == .notDetermined {
            authorization = await request()
        }
        guard authorization == .authorized else { return }
        activate()
        started = true
    }
}
