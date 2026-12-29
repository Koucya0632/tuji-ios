// Where a 場面's photo and its counter end up, over every photo the app ships
// and every phone it runs on.

import SwiftUI
import Testing
@testable import Tuji

struct StageLayoutTests {
    /// Every size iOS 18 runs on, zoomed ones too.
    nonisolated static let screens: [StageLayout.Screen] = [
        .init(size: CGSize(width: 320, height: 568), top: 20),
        .init(size: CGSize(width: 320, height: 693), top: 47),
        .init(size: CGSize(width: 375, height: 667), top: 20),
        .init(size: CGSize(width: 375, height: 812), top: 50),
        .init(size: CGSize(width: 390, height: 844), top: 47),
        .init(size: CGSize(width: 402, height: 874), top: 62),
        .init(size: CGSize(width: 440, height: 956), top: 62)
    ]

    private static let photos = [
        "bg-konbini-register", "story-restaurant-dining", "story-restaurant-checkout", "scene-bg-ramen-shop",
        "scene-bg-hotel-check-in", "scene-bg-taxi", "scene-bg-fast-food", "scene-bg-ryokan", "scene-bg-cafe",
        "scene-bg-izakaya", "scene-bg-conveyor-sushi", "scene-bg-station-ticket-office", "scene-bg-airport-check-in",
        "scene-bg-car-rental", "scene-bg-drugstore-checkout", "scene-bg-clothing-store", "scene-bg-electronics-store",
        "scene-bg-department-tax-refund", "scene-bg-post-office", "scene-bg-hair-salon", "story-restaurant-entrance"
    ]

    @Test(arguments: screens)
    func atTheCounterThePhotoReachesFromTheStatusBarToTheWords(screen: StageLayout.Screen) {
        for name in Self.photos {
            for words: CGFloat in [186, 206, 226, 246] {
                let photo = StageLayout.counter(.named(name), on: screen, words: words).photo
                #expect(photo.minX <= 0 && photo.maxX >= screen.size.width, "\(name) \(words)")
                #expect(
                    photo.minY <= 0 && photo.maxY >= screen.size.height - screen.top - words - 1,
                    "\(name) \(words)"
                )
                #expect(abs(photo.height - photo.width * 1.5) < 0.01)
            }
        }
    }

    @Test(arguments: screens)
    func atTheDoorThePhotoFillsItsSpace(screen: StageLayout.Screen) {
        for name in Self.photos {
            for height: CGFloat in [160, 259, 390, 472] {
                let photo = StageLayout.door(.named(name), width: screen.size.width, height: height).photo
                #expect(photo.minX <= 0 && photo.maxX >= screen.size.width, "\(name) \(height)")
                #expect(photo.minY <= 0 && photo.maxY >= height - 1, "\(name) \(height)")
            }
        }
    }

    /// Three replies lie on the counter, and the buttons in the top corners
    /// stay clear of her.
    @Test(arguments: screens)
    func sheStandsAtTheCounterWithRoomForTheRepliesAndTheButtons(screen: StageLayout.Screen) {
        for name in Self.photos {
            let backdrop = StageBackdrop.named(name)
            let layout = StageLayout.counter(backdrop, on: screen, words: 226)
            guard let edge = backdrop.counterEdge else {
                #expect(layout.figure == nil, "\(name)")
                continue
            }
            guard let figure = layout.figure else {
                #expect(screen.size.height < 700, "\(name): only a short phone has no room for her")
                continue
            }
            #expect(abs(figure.maxY - layout.point(UnitPoint(x: 0, y: edge)).y) < 0.5, "\(name)")
            #expect(figure.width >= 100 && figure.height == figure.width * StageLayout.aspect)
            #expect(figure.minY >= 60, "\(name)")
            #expect(figure.midX > 0 && figure.midX < screen.size.width, "\(name)")
        }
    }

    @Test
    func herPawIsSplitOnlyBySomethingThatStopsHalfwayDownIt() throws {
        let screen = StageLayout.Screen(size: CGSize(width: 402, height: 874), top: 62)
        let layout = StageLayout.counter(.named("scene-bg-hotel-check-in"), on: screen, words: 226)
        let figure = try #require(layout.figure)
        #expect(layout.splitsPaw(at: figure.maxY - 10))
        #expect(!layout.splitsPaw(at: figure.maxY))
        #expect(!layout.splitsPaw(at: figure.midY))
        let empty = StageLayout.counter(.named("scene-bg-taxi"), on: screen, words: 226)
        #expect(!empty.splitsPaw(at: 300))
    }

    /// As far as each photo goes: one with little above its counter starts at
    /// the status bar and leaves the counter a little higher.
    @Test
    func theCounterKeepsItsPlaceForEveryShop() {
        let screen = StageLayout.Screen(size: CGSize(width: 402, height: 874), top: 62)
        for name in Self.photos {
            let backdrop = StageBackdrop.named(name)
            guard let edge = backdrop.counterEdge else { continue }
            let back = StageLayout.counter(backdrop, on: screen, words: 226).point(UnitPoint(x: 0, y: edge)).y
            #expect(back <= 379 && back >= 352, "\(name) \(back)")
        }
    }
}
