// 拍照新增的入口 (presented as a fullScreenCover from the tab bar's camera, and
// from a 景點 page's 去拍照).
//
// There is one capture flow — 罐頭點數 (`CreditCaptureView`) — and this decides
// whether the account gets it. It used to be two screens in one file: the
// pre-credit flow lived here in full and the credit flow was an `if` at the top
// of its body, read off a singleton. The pre-credit flow is retired
// (docs/adr/0016): no account could reach it, and every rule of the correction
// form existed twice and had drifted.

import SwiftUI

/// What tapping the camera opens.
enum CaptureEntry: Equatable {
    /// A 罐頭點數 account: the capture flow.
    case capture
    /// Not a member. 自製圖鑑 is a membership feature, so the only useful thing
    /// to show is how to become one.
    case membership
    /// The entitlement has not arrived. Guessing would show a member the
    /// membership page, or a non-member a flow the server refuses.
    case resolving

    init(_ entitlement: AtlasEntitlement?) {
        guard let entitlement else {
            self = .resolving
            return
        }
        self = entitlement.billingMode == "credits" ? .capture : .membership
    }
}

/// The 景點 page 拍照 was opened from. A camera photo carries no location, so
/// this is what puts its card on that page.
struct CaptureSpot: Identifiable, Equatable {
    let spot: TravelSpot
    /// The destination's: only a card in it may sit there. nil from an older server.
    let language: String?
    /// Whether 公開景點圖鑑 starts ticked: opened from 「大家在這裡拍的」.
    let publish: Bool

    var id: String {
        self.spot.id
    }
}

struct AtlasCaptureView: View {
    /// A capture was handed to 生成佇列; the host shows 我做的, where its tile is.
    var onCardQueued: () -> Void
    /// The capture flow's 圖鑑管理 link; nil hides it.
    var onManage: (() -> Void)?
    /// Open on this photo's unpicked result instead of the newest one.
    private let resume: String?
    private let spot: CaptureSpot?

    @Environment(\.dismiss) private var dismiss
    private let store: AtlasStore
    /// The entitlement was asked for and still did not arrive.
    @State private var unreachable = false

    init(
        store: AtlasStore = .shared,
        resume: String? = nil,
        spot: CaptureSpot? = nil,
        onCardQueued: @escaping () -> Void = {},
        onManage: (() -> Void)? = nil
    ) {
        self.store = store
        self.resume = resume
        self.spot = spot
        self.onCardQueued = onCardQueued
        self.onManage = onManage
    }

    var body: some View {
        switch CaptureEntry(self.store.entitlement) {
        case .capture:
            CreditCaptureView(
                resume: self.resume,
                spot: self.spot,
                onCardQueued: self.onCardQueued,
                onManage: self.onManage
            )
        case .membership:
            PaywallView()
        case .resolving:
            TujiFormSheet(title: "拍照新增", closeDisabled: false, onClose: { self.dismiss() }, content: {
                VStack(alignment: .leading, spacing: Space.s3) {
                    if self.unreachable {
                        Text("暫時無法連線，請重試同步。")
                            .font(.tujiBody)
                            .foregroundStyle(.tujiInk)
                        BBtn(title: "重試", fullWidth: true) {
                            Task { await self.resolve() }
                        }
                    } else {
                        TujiProgressBar(progress: nil)
                    }
                }
                .padding(.horizontal, Space.s4)
                .padding(.vertical, Space.s3)
            })
            .task { await self.resolve() }
        }
    }

    private func resolve() async {
        self.unreachable = false
        await self.store.refreshEntitlement()
        self.unreachable = self.store.entitlement == nil
    }
}

#Preview {
    AtlasCaptureView()
        .environment(AuthService.shared)
}
