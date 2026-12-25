// 跟讀 in a 場面: the reply the traveller just picked, to hear again and to say
// themselves. Optional, and it touches nothing about the answer. The number is
// how much the phone made out, which is all a recogniser can tell.

import SwiftUI

struct ReplyReadAlong: View {
    let reply: StageReply
    let scene: PracticeScene
    @Binding var glossed: GlossToken?

    @State private var recorder = ShadowingRecorder()

    private static let line = 0

    private var language: TargetLanguage {
        self.scene.destination.language
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 0) {
            HStack(spacing: Space.s2) {
                VStack(alignment: .leading, spacing: 2) {
                    Text("你說的")
                        .font(.tujiLabel)
                        .foregroundStyle(.tujiInk2)
                    GlossedLine(
                        text: self.reply.text,
                        tokens: self.scene.gloss(self.reply.text),
                        picked: self.$glossed
                    )
                    .font(.scene(17))
                    .foregroundStyle(.tujiInk)
                    .fixedSize(horizontal: false, vertical: true)
                }
                .frame(maxWidth: .infinity, alignment: .leading)
                ScenePlayButton(label: "重播", fill: .tujiPaper) {
                    SceneAudio.say(self.reply, in: self.scene)
                }
                ShadowingButton(
                    recorder: self.recorder,
                    line: Self.line,
                    target: self.reply.text,
                    language: self.language,
                    size: 44
                )
            }
            ShadowingFeedback(
                recorder: self.recorder,
                line: Self.line,
                language: self.language,
                score: { "手機聽懂 \($0)%" }
            )
        }
        .padding(Space.s2)
        .background(.tujiPaper2)
        // Any clip, the clerk's 重聽 included; `stop()` keeps the id, so the
        // mic silencing a clip does not come back here.
        .onChange(of: SpeechService.shared.playback?.requestID) { _, started in
            if started != nil { self.recorder.yieldToPlayback() }
        }
        .onDisappear { self.recorder.cancel() }
    }
}
