// 場面走一遍 — the answer bar under the stage. `SceneWalkView` places it;
// every action in it is the model's.

import SwiftUI

/// The bottom of the screen: what became of the last answer, 語音輸入's state,
/// and the field — 語音輸入 or 送出 inside it, 幫我接話 or 停止 beside it.
struct SceneWalkAnswerBar: View {
    @Bindable var model: SceneWalkModel
    let dictation: Dictation
    let language: TargetLanguage
    var fieldFocused: FocusState<Bool>.Binding
    /// Why the last 結束 did not go through.
    let endFailure: SceneWalkModel.Failure?
    /// Before the mic opens: Moira and 跟讀 go quiet.
    let beforeListening: () -> Void
    let assist: () -> Void
    let end: () async -> Void

    @Environment(\.openURL) private var openURL

    var body: some View {
        VStack(spacing: Space.s2) {
            self.notices
            if self.dictation.phase != .idle {
                self.dictationBar
            }
            HStack(alignment: .bottom, spacing: Space.s2) {
                HStack(alignment: .bottom, spacing: 0) {
                    TextField("自己回…", text: self.$model.draft, axis: .vertical)
                        .lineLimit(1...3)
                        .focused(self.fieldFocused)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .font(.tujiBody)
                        .foregroundStyle(.tujiInk)
                        .tint(.tujiInk)
                        .padding(.leading, Space.s3)
                        .padding(.vertical, Space.s3)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .accessibilityIdentifier("sceneWalk.field")
                    self.fieldButton
                }
                .frame(minHeight: 52)
                .background(.tujiPaper2)
                .overlay {
                    if self.fieldFocused.wrappedValue || self.dictation.isListening {
                        Rectangle().stroke(.tujiCurrent, lineWidth: Border.bw2)
                    }
                }
                .disabled(!self.model.canAnswer)
                .opacity(self.model.canAnswer ? 1 : 0.5)
                self.cornerButton
            }
        }
        .padding(.horizontal, Space.s4)
        .padding(.vertical, Space.s2)
        .background(alignment: .top) {
            Rectangle().fill(.tujiRule).frame(height: Border.bw1)
        }
    }

    /// Inside the field, on the right: 語音輸入 while it is empty, 送出 once it holds an answer.
    @ViewBuilder
    private var fieldButton: some View {
        if self.dictation.isListening
            || self.model.draft.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty
        {
            self.micButton
        } else {
            Button {
                self.stopDictation()
                self.fieldFocused.wrappedValue = false
                Task { await self.model.send() }
            } label: {
                Image(systemName: "arrow.up")
                    .font(.tujiIcon(17, weight: .bold))
                    .foregroundStyle(Color.tujiPaper)
                    .frame(width: 44, height: 52)
                    .background(Color.tujiInk)
                    .contentShape(.rect)
            }
            .buttonStyle(.plain)
            .accessibilityLabel(Text("送出"))
            .accessibilityIdentifier("sceneWalk.send")
        }
    }

    /// The bottom right: 幫我接話, or 停止 while an answer is on its way.
    @ViewBuilder
    private var cornerButton: some View {
        if self.model.outgoing?.status == .sending {
            Button {
                Task { await self.model.stop() }
            } label: {
                Label("停止", systemImage: "stop.fill")
                    .font(.tujiBodySm(.strong))
                    .foregroundStyle(Color.tujiPaper)
                    .padding(.horizontal, Space.s3)
                    .frame(minHeight: 52)
                    .background(Color.tujiInk)
                    .contentShape(.rect)
            }
            .buttonStyle(.plain)
            .accessibilityIdentifier("sceneWalk.stop")
        } else {
            Button {
                self.assist()
            } label: {
                Label("幫我接話", systemImage: "lightbulb")
                    .font(.tujiBodySm(.strong))
                    .foregroundStyle(self.model.canAnswer ? .tujiInk : .tujiInk3)
                    .lineLimit(1)
                    .padding(.horizontal, Space.s3)
                    .frame(minHeight: 52)
                    .background(.tujiPaper2)
                    .contentShape(.rect)
            }
            .buttonStyle(.plain)
            .disabled(!self.model.canAnswer)
            .accessibilityIdentifier("sceneWalk.assist")
        }
    }

    // MARK: - 送出後

    /// The answer on its way or the one that did not get there, an opening that
    /// did not arrive, and a 結束 that did not go through.
    @ViewBuilder
    private var notices: some View {
        if let outgoing = self.model.outgoing {
            VStack(alignment: .trailing, spacing: Space.s1) {
                UserTurnRow(text: outgoing.text)
                    .opacity(outgoing.status == .sending ? 0.6 : 1)
                switch outgoing.status {
                case .sending:
                    EmptyView()
                case .stopped:
                    self.notice(tujiLocalized("已停止，這則沒有送到 Moira。")) { self.retryButton }
                case .unsent:
                    self.notice(tujiLocalized("這則沒有送到 Moira，沒有扣點。")) { self.retryButton }
                case .failed(.notEnoughPoints):
                    self.notice(tujiLocalized("點數不夠了")) { self.endButton }
                case let .failed(failure):
                    self.notice(SceneWalkView.answerSentence(for: failure)) { self.retryButton }
                }
            }
        }
        if self.model.state?.needsOpening == true, !self.model.isWriting, self.model.work == nil {
            let failure = self.model.actionFailure
            self.notice(failure.map(SceneWalkView.sentence(for:)) ?? tujiLocalized("開場沒有出現。")) {
                if failure == .notEnoughPoints { self.endButton } else { self.retryButton }
            }
        }
        if let endFailure, self.model.work == nil {
            self.notice(SceneWalkView.sentence(for: endFailure)) {
                Button("結束") { Task { await self.end() } }
            }
        }
    }

    private var retryButton: some View {
        Button("再試一次") { Task { await self.model.retry() } }
    }

    /// Out of points: the walk stays, to end it and read the recap. Nothing to buy here.
    private var endButton: some View {
        Button("結束並看回顧") { Task { await self.end() } }
    }

    private func notice(_ text: String, @ViewBuilder actions: () -> some View) -> some View {
        HStack(spacing: Space.s3) {
            Text(verbatim: text)
                .font(.tujiBodySm)
                .foregroundStyle(.tujiInk2)
                .fixedSize(horizontal: false, vertical: true)
                .frame(maxWidth: .infinity, alignment: .leading)
            actions()
                .font(.tujiBodySm(.strong))
                .foregroundStyle(.tujiInk)
                .buttonStyle(.plain)
                .frame(minHeight: 44)
        }
        .padding(.horizontal, Space.s3)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(.tujiPaper2)
    }

    // MARK: - 語音輸入

    private var micButton: some View {
        Button {
            UIImpactFeedbackGenerator(style: .light).impactOccurred()
            if self.dictation.isListening {
                self.dictation.stop()
            } else {
                self.startDictation()
            }
        } label: {
            Image(systemName: self.dictation.isListening ? "stop.fill" : "mic.fill")
                .font(.tujiIcon(15, weight: .semibold))
                .foregroundStyle(.tujiInk)
                .frame(width: 44, height: 52)
                .background(self.dictation.isListening ? Color.tujiCurrent : .clear)
                .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityLabel(self.dictation.isListening ? Text("停止語音輸入") : Text("語音輸入"))
    }

    private var dictationBar: some View {
        HStack(spacing: Space.s3) {
            switch self.dictation.phase {
            case .idle:
                EmptyView()
            case .listening:
                Text(self.language == .ja ? "正在聽日文…" : "正在聽英文…")
                    .foregroundStyle(.tujiInk2)
                Spacer(minLength: Space.s2)
                Button("完成") { self.dictation.stop() }
                    .font(.tujiBodySm(.strong))
            case .denied:
                Text("語音輸入需要麥克風和語音辨識的權限。")
                    .foregroundStyle(.tujiInk2)
                Spacer(minLength: Space.s2)
                Button("打開設定") {
                    if let url = URL(string: UIApplication.openSettingsURLString) { self.openURL(url) }
                }
                .font(.tujiBodySm(.strong))
                self.dismissDictationProblem
            case .unavailable:
                Text("這台裝置不支援這個語言的語音辨識。")
                    .foregroundStyle(.tujiInk2)
                Spacer(minLength: Space.s2)
                self.dismissDictationProblem
            case .offline:
                Text("現在連不上語音辨識，請確認網路後再試。")
                    .foregroundStyle(.tujiInk2)
                Spacer(minLength: Space.s2)
                self.dismissDictationProblem
            case .failed:
                Text("沒辦法開始錄音，請再試一次。")
                    .foregroundStyle(.tujiInk2)
                Spacer(minLength: Space.s2)
                self.dismissDictationProblem
            }
        }
        .font(.tujiBodySm)
        .lineLimit(2)
        .buttonStyle(.plain)
        .foregroundStyle(.tujiInk)
        .frame(minHeight: 44)
    }

    private var dismissDictationProblem: some View {
        Button {
            self.stopDictation()
        } label: {
            Image(systemName: "xmark")
                .font(.tujiIcon(13, weight: .semibold))
                .frame(width: 44, height: 44)
                .contentShape(.rect)
        }
        .accessibilityLabel(Text("關閉"))
    }

    /// Listens in the 場面's language and writes what is heard after what the
    /// field already holds. Starting again replaces the try.
    private func startDictation() {
        self.fieldFocused.wrappedValue = false
        self.beforeListening()
        // What the field held when 語音輸入 started; what is heard goes after it.
        let base = self.model.draft.trimmingCharacters(in: .whitespacesAndNewlines)
        let spaced = self.language != .ja
        let model = self.model
        let locale = Locale(identifier: self.language == .ja ? "ja-JP" : "en-US")
        Task {
            await self.dictation.start(locale: locale) { heard in
                model.draft = base.isEmpty ? heard : base + (spaced ? " " : "") + heard
            }
        }
    }

    private func stopDictation() {
        self.dictation.cancel()
    }
}
