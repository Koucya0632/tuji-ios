// 場面走一遍 — what opens over the walk: 幫我接話 and 履歷.

import SwiftUI

/// 幫我接話 — 幫我表達 (what the person wants to say, typed in Chinese, comes
/// back in Japanese in the field, not sent) and 看示範回答. 換個問題 and
/// 簡單一點 are not here: what the other person asks is the 場面's.
struct SceneWalkAssistSheet: View {
    let model: SceneWalkModel
    let close: () -> Void

    @State private var idea = ""
    /// Why the last 幫我表達 did not come back.
    @State private var failure: SceneWalkModel.Failure?
    @FocusState private var ideaFocused: Bool

    private var assistsLeft: Int {
        self.model.state?.assistsLeft ?? 0
    }

    private var writing: Bool {
        self.model.work == .express
    }

    private var canExpress: Bool {
        !self.idea.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
            && self.model.canAnswer && self.assistsLeft > 0
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Space.s4) {
                    self.express
                    Rectangle().fill(.tujiRule).frame(height: Border.bw1)
                    self.exampleButton
                }
                .padding(Space.s4)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .scrollBounceBehavior(.basedOnSize)
            .background(Color.tujiPaper)
            .navigationTitle(Text("幫我接話"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("關閉", action: self.close)
                }
            }
        }
        .presentationDetents([.medium, .large])
    }

    private var express: some View {
        VStack(alignment: .leading, spacing: Space.s2) {
            Text("用中文打想說的，Moira 幫你說成日文。")
                .font(.tujiBodySm)
                .foregroundStyle(.tujiInk2)
                .fixedSize(horizontal: false, vertical: true)
            TextField("想說什麼？", text: self.$idea, axis: .vertical)
                .lineLimit(1...3)
                .focused(self.$ideaFocused)
                .font(.tujiBody)
                .foregroundStyle(.tujiInk)
                .tint(.tujiInk)
                .padding(Space.s3)
                .frame(minHeight: 52, alignment: .leading)
                .background(.tujiPaper2)
                .overlay {
                    if self.ideaFocused {
                        Rectangle().stroke(.tujiCurrent, lineWidth: Border.bw2)
                    }
                }
                .disabled(self.writing)
            if let failure {
                Text(verbatim: SceneWalkView.sentence(for: failure))
                    .font(.tujiBodySm)
                    .foregroundStyle(.tujiInk2)
                    .fixedSize(horizontal: false, vertical: true)
            }
            HStack(spacing: Space.s3) {
                Text("剩 \(self.assistsLeft) 次")
                    .font(.tujiLabel)
                    .monospacedDigit()
                    .foregroundStyle(.tujiInk3)
                Spacer(minLength: Space.s2)
                if self.writing {
                    TujiProgressBar(progress: nil).frame(width: 40)
                }
                BBtn(title: "幫我表達", action: self.submit)
                    .disabled(!self.canExpress || self.writing)
                    .accessibilityIdentifier("sceneWalk.express")
            }
        }
    }

    /// What comes back fills the field; the sheet gets out of the way of it.
    private func submit() {
        self.ideaFocused = false
        self.failure = nil
        Task {
            await self.model.express(self.idea)
            if let failure = self.model.actionFailure {
                self.failure = failure
            } else {
                self.close()
            }
        }
    }

    /// Opens under the answer area, where the 回應 are.
    private var exampleButton: some View {
        Button {
            self.model.showExample()
            self.close()
        } label: {
            Label("看示範回答", systemImage: "text.bubble")
                .font(.tujiBody(.strong))
                .foregroundStyle(.tujiInk)
                .frame(maxWidth: .infinity, minHeight: 48, alignment: .leading)
                .padding(.horizontal, Space.s3)
                .background(.tujiPaper2)
                .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .disabled(self.model.latestTurn?.turn.example == nil)
        .opacity(self.model.latestTurn?.turn.example == nil ? 0.5 : 1)
    }
}

/// 履歷 — what was said so far: Moira's lines with their reading and meaning,
/// and the person's answers.
struct SceneWalkLogSheet: View {
    let messages: [SceneWalkMessage]
    /// 「店員 · Moira」.
    let partner: String
    let close: () -> Void

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(alignment: .leading, spacing: Space.s4) {
                    ForEach(self.messages) { message in
                        VStack(alignment: .leading, spacing: 2) {
                            if let ai = message.ai {
                                Text(verbatim: self.partner)
                                    .font(.tujiLabel)
                                    .foregroundStyle(.tujiInk3)
                                ChatSentence(text: ai.line)
                            } else if let user = message.user {
                                Text("你")
                                    .font(.tujiLabel)
                                    .foregroundStyle(.tujiInk3)
                                Text(verbatim: user.text)
                                    .font(.tujiBody(.strong))
                                    .foregroundStyle(.tujiInk)
                                    .fixedSize(horizontal: false, vertical: true)
                                    .textSelection(.enabled)
                            }
                        }
                        .frame(maxWidth: .infinity, alignment: .leading)
                    }
                }
                .padding(Space.s4)
                .frame(maxWidth: .infinity, alignment: .leading)
            }
            .background(Color.tujiPaper)
            .navigationTitle(Text("履歷"))
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .confirmationAction) {
                    Button("關閉", action: self.close)
                }
            }
        }
        .presentationDetents([.medium, .large])
    }
}
