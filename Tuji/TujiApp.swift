// App entry. Wires AuthService + PushNotificationService + OnboardingState
// into the environment so any view can read state via @Environment(...).
//
// PushAppDelegate is bridged in via @UIApplicationDelegateAdaptor — it's
// the only way to receive APNs registration callbacks from a SwiftUI
// lifecycle.

import GoogleSignIn
import SwiftUI

@main
struct TujiApp: App {
    @UIApplicationDelegateAdaptor(PushAppDelegate.self) private var pushDelegate

    /// Install the custom Nuke pipeline before any LazyImage renders —
    /// ImagePipeline.shared is read at first use, so it must be set
    /// before SwiftUI mounts the view tree.
    @MainActor
    init() {
        TujiImagePipeline.install()
        self.launch = LaunchCoordinator(
            minimumSplashDuration: .milliseconds(600),
            resolveAuthentication: {
                await AuthService.shared.resolveSession()
                if case let .signedIn(user) = AuthService.shared.state {
                    return .signedIn(userID: user.id)
                }
                return .signedOut
            },
            hydrateProfile: {
                await AuthService.shared.refreshResolvedProfile()
            },
            // Was two closures here, carrying the same eight lines twice —
            // see `CatalogWarming`, which now owns what a launch loads.
            catalog: LiveCatalogWarmer(),
            replayOutbox: {
                await StudyAnswerOutbox.shared.replay()
                await StoreKitService.shared.reconcileUnfinished()
            },
            trackAppOpen: {
                AnalyticsService.shared.track(.appOpen)
            },
            sleep: { duration in
                try? await Task.sleep(for: duration)
            }
        )
    }

    @Environment(\.scenePhase) private var scenePhase

    @State private var auth = AuthService.shared
    @State private var push = PushNotificationService.shared
    @State private var onboarding = OnboardingState.shared
    @State private var words = WordsStore.shared
    @State private var categories = CategoriesStore.shared
    @State private var settings = SettingsStore.shared
    @State private var progress = ProgressStore.shared
    @State private var studyStats = StudyStatsStore.shared
    @State private var studyFocus = StudyFocus.shared
    @State private var deepLinks = DeepLinkCoordinator.shared
    @State private var network = NetworkMonitor.shared
    @State private var appUpdates = AppUpdateStore.shared
    @State private var reminders = StudyReminders.shared
    @State private var wordLists = WordListsStore.shared
    @State private var wordNotes = WordNotesStore.shared
    /// RootView observes this App-owned reference through the environment.
    private let launch: LaunchCoordinator
    @State private var feedRefresh = CommunityFeedRefresh()
    @State private var collectionBookmarks = CollectionBookmarkStore()
    @State private var collectionIdentities = CollectionIdentityStore()

    var body: some Scene {
        WindowGroup {
            self.rootContent
                .environment(auth)
                .environment(push)
                .environment(onboarding)
                .environment(words)
                .environment(categories)
                .environment(studyFocus)
                .environment(deepLinks)
                .environment(network)
                .environment(appUpdates)
                .environment(launch)
                .environment(feedRefresh)
                .environment(collectionBookmarks)
                .environment(collectionIdentities)
                // Everything on the sign-out roster that screens read — listed
                // beside the roster, so enrolling a store is one file.
                .accountScopedEnvironment()
                .environment(\.locale, settings.current.uiLanguage.locale)
                // 當前圖鑑語言, supplied once. Every screen that scopes itself to
                // the learning direction reads it from here rather than deriving
                // it again from the store — see TargetLanguageScope.swift.
                .environment(\.targetLanguage, settings.current.learningDirection.targetLanguage)
                .task {
                    await push.refreshAuthorization()
                    await MetaInstallTracking.shared.startIfAllowed()
                }
                // Re-send SRS answers that failed offline (see
                // StudyAnswerOutbox). LaunchCoordinator replays only after a
                // signed-in session resolves, without blocking navigation; the
                // foreground trigger covers "came back online mid-day".
                .onChange(of: scenePhase) { _, phase in
                    guard phase == .active else { return }
                    Task { await MetaInstallTracking.shared.startIfAllowed() }
                    // A still-open app must recheck catalogue releases when it
                    // returns. A failed same-context refresh keeps the last
                    // good snapshot; an active app is not a live subscription.
                    if words.loaded || categories.loaded {
                        Task {
                            async let wordsReload: Void = words.reload()
                            async let categoriesReload: Void = categories.reload()
                            _ = await (wordsReload, categoriesReload)
                        }
                    }
                    guard case .signedIn = auth.state else { return }
                    Task { await StudyAnswerOutbox.shared.replay() }
                    Task { await StoreKitService.shared.reconcileUnfinished() }
                    Task { await reminders.reschedule() }
                }
                // 每日提醒 is laid out a week ahead, and today's entry depends
                // on the due count, on whether today has been studied, and on
                // the language its text was resolved in.
                .onChange(of: StudyReminderSignature(
                    due: studyStats.stats?.due,
                    studiedToday: (progress.streak?.todayCount ?? 0) > 0,
                    uiLanguage: settings.current.uiLanguage
                )) {
                    guard reminders.isEnabled else { return }
                    Task { await reminders.reschedule() }
                }
                // A purchase, a refund or the v2 cutover changes what the member
                // features may do; their stores reload so the lock a person just
                // paid to lift is gone without a relaunch (`MemberAccess`).
                .onChange(of: LiveMemberAccess().signature) {
                    guard case .signedIn = auth.state, LiveMemberAccess().policy == .v2 else { return }
                    Task {
                        await wordLists.reload()
                        await wordNotes.reload()
                    }
                }
                .onOpenURL { url in
                    // ASWebAuthenticationSession captures the OAuth callback
                    // internally, but forward here as a safety net for any
                    // out-of-band URL the system delivers.
                    GIDSignIn.sharedInstance.handle(url)
                    // Then try our own tuji:// + universal-link handler.
                    if let link = TujiDeepLink.from(url) {
                        deepLinks.receive(link)
                    }
                }
        }
    }

    #if DEBUG
    private static let isHostingUnitTests = ProcessInfo.processInfo.environment["XCTestConfigurationFilePath"] != nil
    #endif

    @ViewBuilder
    private var rootContent: some View {
        #if DEBUG
        if Self.isHostingUnitTests {
            // The unit tests open their own windows. The app's own screens
            // would sign in, load and later tear down 物見 and 我 underneath
            // them, and freeing those models while XCTest runs crashed the
            // host (see AnimatedMascotRenderingTests).
            Color.clear
        } else if let scene = StoryStageDemo.requestedScene {
            StoryStageDemo(sceneId: scene)
        } else {
            RootView().paywallHost()
        }
        #else
        // Every lock outside a sheet opens 付費頁 from here — see `PaywallHost`.
        RootView().paywallHost()
        #endif
    }
}
