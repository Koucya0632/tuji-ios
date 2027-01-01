import AppTrackingTransparency
import Testing
@testable import Tuji

@MainActor
struct MetaInstallTrackingTests {
    @Test
    func deniedDoesNotStartSDK() async {
        var starts = 0
        var requests = 0
        let tracker = MetaInstallTracking(isActive: { true }, status: { .denied }, request: {
            requests += 1
            return .authorized
        }, activate: { starts += 1 })
        await tracker.startIfAllowed()
        #expect(starts == 0)
        #expect(requests == 0)
    }

    @Test
    func permissionRefusedDoesNotStartSDK() async {
        var starts = 0
        let tracker = MetaInstallTracking(isActive: { true }, status: { .notDetermined }, request: {
            .denied
        }, activate: { starts += 1 })
        await tracker.startIfAllowed()
        #expect(starts == 0)
    }

    @Test
    func permissionGrantedStartsOnce() async {
        var starts = 0
        var requests = 0
        let tracker = MetaInstallTracking(isActive: { true }, status: { .notDetermined }, request: {
            requests += 1
            return .authorized
        }, activate: { starts += 1 })
        await tracker.startIfAllowed()
        await tracker.startIfAllowed()
        #expect(starts == 1)
        #expect(requests == 1)
    }

    @Test
    func inactiveDoesNotPromptOrStart() async {
        var starts = 0
        var requests = 0
        let tracker = MetaInstallTracking(isActive: { false }, status: { .notDetermined }, request: {
            requests += 1
            return .authorized
        }, activate: { starts += 1 })
        await tracker.startIfAllowed()
        #expect(starts == 0)
        #expect(requests == 0)
    }

    @Test
    func revokedPermissionDisablesAdvertiserIDCollection() async {
        var authorization: ATTrackingManager.AuthorizationStatus = .authorized
        var starts = 0
        var stops = 0
        let tracker = MetaInstallTracking(
            isActive: { true }, status: { authorization }, request: { .denied },
            activate: { starts += 1 }, deactivate: { stops += 1 }
        )
        await tracker.startIfAllowed()
        authorization = .denied
        await tracker.startIfAllowed()
        await tracker.startIfAllowed()
        #expect(starts == 1)
        #expect(stops == 1)
    }
}
