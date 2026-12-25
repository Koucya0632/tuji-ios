// When the account-scoped stores start over, and when they must not.
// See DeviceAccount.

import Foundation
import Testing
@testable import Tuji

@MainActor
struct DeviceAccountTests {
    private final class Resets {
        var times = 0
    }

    private let accountA = UUID(uuidString: "00000000-0000-0000-0000-0000000000A1")!
    private let accountB = UUID(uuidString: "00000000-0000-0000-0000-0000000000B2")!

    private func withDefaults(_ body: (UserDefaults) throws -> Void) throws {
        let suite = "DeviceAccountTests.\(UUID().uuidString)"
        let defaults = try #require(UserDefaults(suiteName: suite))
        defer { defaults.removePersistentDomain(forName: suite) }
        try body(defaults)
    }

    /// The owner outlives a relaunch, so a change of account is noticed.
    @Test
    func aDifferentAccountStartsFromEmptyStores() throws {
        try self.withDefaults { defaults in
            let resets = Resets()
            DeviceAccount(defaults: defaults) { resets.times += 1 }.claim(self.accountA)
            let relaunched = DeviceAccount(defaults: defaults) { resets.times += 1 }
            #expect(resets.times == 0)
            relaunched.claim(self.accountB)
            #expect(resets.times == 1)
            relaunched.claim(self.accountB)
            #expect(resets.times == 1)
        }
    }

    /// Every launch restores the same account; its queued answers must survive.
    @Test
    func theSameAccountKeepsItsData() throws {
        try self.withDefaults { defaults in
            let resets = Resets()
            let account = DeviceAccount(defaults: defaults) { resets.times += 1 }
            account.claim(self.accountA)
            account.claim(self.accountA)
            #expect(resets.times == 0)
        }
    }

    /// Themes picked before the first sign-in are the new account's own.
    @Test
    func aFirstSignInClearsNothing() throws {
        try self.withDefaults { defaults in
            let resets = Resets()
            DeviceAccount(defaults: defaults) { resets.times += 1 }.claim(self.accountA)
            #expect(resets.times == 0)
        }
    }

    /// Forgetting clears once; the next account has nothing left to clear.
    @Test
    func forgettingClearsAndReleasesThePhone() throws {
        try self.withDefaults { defaults in
            let resets = Resets()
            let account = DeviceAccount(defaults: defaults) { resets.times += 1 }
            account.claim(self.accountA)
            account.forget()
            #expect(resets.times == 1)
            account.claim(self.accountB)
            #expect(resets.times == 1)
        }
    }
}
