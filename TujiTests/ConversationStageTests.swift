import CoreGraphics
import Testing
@testable import Tuji

struct ConversationStageTests {
    private let stage = CGSize(width: 390, height: 360)

    @Test
    func behindCounterVisibleHeightEndsAtCounter() {
        let counterY: CGFloat = 250
        let frame = ConversationStageLayout.spriteFrame(stage: self.stage, counterY: counterY, behindCounter: true)
        #expect(abs(frame.height - (counterY - frame.minY)) < 0.001)
        #expect(frame.maxY <= counterY + 0.001)
    }

    @Test
    func spriteWidthNeverExceedsSixtyPercentOfStage() {
        for behind in [true, false] {
            for counterY in [120, 250, 340] as [CGFloat] {
                let frame = ConversationStageLayout.spriteFrame(
                    stage: self.stage, counterY: counterY, behindCounter: behind
                )
                #expect(frame.width <= self.stage.width * 0.6 + 0.001)
            }
        }
    }

    @Test
    func standingInFrontKeepsFeetInsideStage() {
        let frame = ConversationStageLayout.spriteFrame(stage: self.stage, counterY: 250, behindCounter: false)
        #expect(frame.maxY <= self.stage.height)
        #expect(frame.minX >= 0 && frame.maxX <= self.stage.width)
    }

    @Test
    func headTopLineIsTheSameForEveryPose() {
        let frame = ConversationStageLayout.spriteFrame(stage: self.stage, counterY: 250, behindCounter: true)
        let tops = StoryStagePresentation.Action.allCases.map {
            ConversationStageLayout.canvas(for: $0, in: frame).minY
                + StorySpriteMetrics.bounds(for: $0).top * ConversationStageLayout.canvas(for: $0, in: frame).height
        }
        for top in tops {
            #expect(abs(top - frame.minY) < 0.001)
        }
    }
}

struct ConversationStageBackdropTests {
    /// Photos with no counter to stand behind (a kiosk, a table, a fitting room).
    private static let noCounter: Set<String> = [
        "scene-bg-fast-food", "scene-bg-ramen-shop", "scene-bg-taxi", "scene-bg-clothing-store",
        "story-restaurant-entrance", "story-restaurant-checkout", "story-restaurant-dining"
    ]

    private func releasedBackgrounds() throws -> Set<String> {
        var names = Set<String>()
        for id in try SceneCatalog.index(bundle: .main).released {
            let scene = try SceneCatalog.decode(id, bundle: .main)
            for step in scene.stage?.steps.values ?? [:].values {
                names.insert(step.background)
            }
        }
        return names
    }

    @Test
    func everyReleasedBackdropHasACounterEdgeOrIsKnownToHaveNone() throws {
        let names = try self.releasedBackgrounds()
        #expect(names.count > 15)
        for name in names {
            let edge = StageBackdrop.named(name).counterEdge
            if Self.noCounter.contains(name) {
                #expect(edge == nil, "\(name) should not crop")
            } else {
                #expect(edge != nil, "\(name) needs an explicit counterEdge")
                if let edge { #expect((0.35...0.8).contains(edge), "\(name) edge \(edge) out of range") }
            }
        }
    }

    @Test
    func unknownBackdropIsNotCropped() {
        #expect(StageBackdrop.named("no-such-photo").counterEdge == nil)
    }
}
