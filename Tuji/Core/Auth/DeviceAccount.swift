// Which account the account-scoped stores belong to.
//
// `AccountScopedStores.resetAll()` answers "the account is gone"; this decides
// when that is true. Signing out is the obvious case. A session can also end
// while the app is closed, so the phone remembers the owner: that is the only
// way to tell the same person coming back — whose queued answers are worth
// keeping — from a different account.

import Foundation

@MainActor
struct DeviceAccount {
    private static let key = "account.deviceOwner"

    private let defaults: UserDefaults
    private let reset: @MainActor () -> Void

    init(
        defaults: UserDefaults = .standard,
        reset: @escaping @MainActor () -> Void = { AccountScopedStores.resetAll() }
    ) {
        self.defaults = defaults
        self.reset = reset
    }

    /// An account is about to become the signed-in one. Call before publishing
    /// `.signedIn`, so every screen starts from this account's stores.
    ///
    /// No recorded owner means a first sign-in, or an install from before this
    /// was recorded: nothing to compare with, so what a guest picked during
    /// onboarding is left alone.
    func claim(_ id: UUID) {
        if let owner = self.defaults.string(forKey: Self.key), owner != id.uuidString {
            self.reset()
        }
        self.defaults.set(id.uuidString, forKey: Self.key)
    }

    /// The account is gone from this phone: drop what belonged to it.
    func forget() {
        self.reset()
        self.defaults.removeObject(forKey: Self.key)
    }
}
