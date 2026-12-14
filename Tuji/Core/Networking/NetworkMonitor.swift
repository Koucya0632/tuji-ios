// Device-wide reachability via NWPathMonitor. Complements APIClient's
// reactive error handling (which only learns about connectivity loss when a
// request actually fails) with a proactive signal the UI can show ahead of
// time, and a hook to flush offline-queued work the moment the network
// comes back rather than waiting for the next launch/foreground.

import Network
import Observation
import OSLog

/// What 場面 downloads need to know about the network.
@MainActor
protocol SceneNetwork: AnyObject {
    var isConnected: Bool { get }
    /// Whether files may be fetched without asking: not on mobile data, a
    /// personal hotspot or Low Data Mode.
    var allowsAutoDownload: Bool { get }
}

@MainActor
@Observable
final class NetworkMonitor: SceneNetwork {
    static let shared = NetworkMonitor()

    /// False until the first path update arrives, so the offline banner
    /// doesn't flash on cold launch before NWPathMonitor reports a status.
    private(set) var hasStatus = false
    private(set) var isConnected = true
    /// False until the first path update: unknown is not free.
    private(set) var allowsAutoDownload = false

    private let monitor = NWPathMonitor()
    private let queue = DispatchQueue(label: "app.tuji.ios.network-monitor")
    private let log = Logger(subsystem: "app.tuji.ios", category: "network")

    private init() {
        monitor.pathUpdateHandler = { [weak self] path in
            let connected = path.status == .satisfied
            let free = connected && !path.isExpensive && !path.isConstrained
            Task { @MainActor in
                self?.apply(connected: connected, free: free)
            }
        }
        monitor.start(queue: queue)
    }

    private func apply(connected: Bool, free: Bool) {
        let wasConnected = isConnected
        hasStatus = true
        isConnected = connected
        allowsAutoDownload = free
        guard connected, !wasConnected else { return }
        log.info("network restored, flushing offline outbox")
        Task { await StudyAnswerOutbox.shared.replay() }
    }
}
