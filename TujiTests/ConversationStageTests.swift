import CoreGraphics
import Testing
@testable import Tuji

struct ConversationStageTests {
    private let stage = CGSize(width: 390, height: 360)

    @Test func behindCounterVisibleHeightEndsAtCounter() {
        let counterY: CGFloat = 250
        let frame = ConversationStageLayout.spriteFrame(stage: self.stage, counterY: counterY, behindCounter: true)
        #expect(abs(frame.height - (counterY - frame.minY)) < 0.001)
        #expect(frame.maxY <= counterY + 0.001)
    }

    @Test func spriteWidthNeverExceedsSixtyPercentOfStage() {
        for behind in [true, false] {
            for counterY in [120, 250, 340] as [CGFloat] {
                let frame = ConversationStageLayout.spriteFrame(
                    stage: self.stage, counterY: counterY, behindCounter: behind
                )
                #expect(frame.width <= self.stage.width * 0.6 + 0.001)
            }
        }
    }

    @Test func standingInFrontKeepsFeetInsideStage() {
        let frame = ConversationStageLayout.spriteFrame(stage: self.stage, counterY: 250, behindCounter: false)
        #expect(frame.maxY <= self.stage.height)
        #expect(frame.minX >= 0 && frame.maxX <= self.stage.width)
    }

    @Test func headTopLineIsTheSameForEveryPose() {
        let frame = ConversationStageLayout.spriteFrame(stage: self.stage, counterY: 250, behindCounter: true)
        let tops = StoryStagePresentation.Action.allCases.map {
            ConversationStageLayout.canvas(for: $0, in: frame).minY
                + StorySpriteMetrics.bounds(for: $0).top * ConversationStageLayout.canvas(for: $0, in: frame).height
        }
        for top in tops { #expect(abs(top - frame.minY) < 0.001) }
    }
}
