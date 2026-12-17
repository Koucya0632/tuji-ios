// What a 場面 that is not all on the phone yet says: its page's button, the
// tag on its list row, and the line under the list.

import SwiftUI

nonisolated enum SceneDownloadLook {
    /// The 場面頁's start button.
    enum Call: Equatable {
        case practise
        case busy(percent: Int)
        case retry
        case offline
    }

    static func call(_ download: SceneDownload?) -> Call {
        switch download {
        case nil:
            .practise
        case .waiting:
            .busy(percent: 0)
        case let .downloading(fraction):
            // Never 100: the 場面 changes over the moment the last file is in.
            .busy(percent: min(99, max(0, Int((fraction * 100).rounded(.down)))))
        case .failed:
            .retry
        case .offline:
            .offline
        }
    }

    /// Under the list. 「不用網路」 holds only for what is on the phone, so
    /// once something this account can open is not, the line says so.
    static func listNote(_ scenes: [PracticeScene], canPractise: (PracticeScene) -> Bool) -> LocalizedStringKey {
        scenes.filter(canPractise).allSatisfy(\.media.isReady)
            ? "不用網路也能看、能播。"
            : "已下載的場面，不用網路也能看、能播。"
    }
}

/// 「還沒下載」 or 「下載中」 beside a list row's count. Nothing for a 場面
/// that is here, or behind a lock.
struct SceneDownloadTag: View {
    let scene: PracticeScene

    var body: some View {
        if self.scene.canPractise(LiveEffectiveEntitlement.shared.tier),
           let download = SceneLibrary.shared.download(of: self.scene)
        {
            if case .downloading = download {
                Text("下載中")
            } else {
                Text("還沒下載")
            }
        }
    }
}
