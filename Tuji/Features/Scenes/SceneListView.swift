// 場面練習 — every 場面, by name. Its photo waits until you are at the door.
// Up to six it is one plain list; past that it groups by where on the trip
// they happen, with tags that filter to one group.

import SwiftUI

struct SceneListView: View {
    let user: SessionUser?
    /// Nil reads `SceneLibrary`, so a 場面 that arrives shows up here.
    var catalog: SceneCatalog?

    @Environment(SettingsStore.self) private var settings
    /// The group the tags filter to; nil is 全部.
    @State private var filter: String?
    private let store = SceneProgressStore.shared

    /// Only the scenes of the learner's 地區.
    private var shown: SceneCatalog {
        (self.catalog ?? SceneLibrary.shared.catalog).scenes(in: self.settings.current.learningDirection.destination)
    }

    private var grouped: Bool {
        self.shown.scenes.count > 6
    }

    var body: some View {
        VStack(spacing: 0) {
            TujiNavBar(leading: .back)
            ScrollView {
                VStack(spacing: 0) {
                    self.title
                    if self.grouped {
                        self.chips
                        ForEach(self.shown.groups.filter { self.filter == nil || $0.id == self.filter }) { group in
                            VStack(alignment: .leading, spacing: 0) {
                                Text(verbatim: group.title.resolved(self.language))
                                    .font(.tujiLabel)
                                    .tracking(1)
                                    .foregroundStyle(.tujiInk2)
                                    .accessibilityAddTraits(.isHeader)
                                    .padding(.bottom, Space.s2)
                                self.rows(group.scenes)
                            }
                            .padding(.horizontal, Space.s4)
                            .padding(.top, 32)
                        }
                    } else {
                        self.rows(self.shown.scenes).padding(.horizontal, Space.s4).padding(.top, 12)
                    }
                    SceneOfflineNote(words: SceneDownloadLook.listNote(self.shown.scenes) {
                        $0.canPractise(LiveEffectiveEntitlement.shared.tier)
                    })
                    .padding(Space.s4)
                }
            }
        }
        .background(.tujiPaper)
        .navigationTitle("場面練習")
        .toolbar(.hidden, for: .navigationBar)
        .task {
            if let user { self.store.use(account: user.id) }
        }
    }

    private var language: UILanguage {
        self.settings.current.uiLanguage
    }

    private var title: some View {
        VStack(alignment: .leading, spacing: 0) {
            #if DEBUG
            // What is approved before `npm run scenes -- publish` (tuji-web docs/SCENES_RELEASE.md).
            if self.catalog == nil,
               let label = SceneLibrary.shared.catalogLabel(in: self.settings.current.learningDirection.destination)
            {
                Text(verbatim: label)
                    .font(.tujiLabel)
                    .foregroundStyle(.tujiCurrent)
            }
            #endif
            Text("場面練習")
                .font(.tujiH2)
                .foregroundStyle(.tujiInk)
            Text("結帳、點餐時，店員會問你的話。")
                .font(.tujiBodySm)
                .foregroundStyle(.tujiInk2)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(.horizontal, Space.s4)
        .padding(.bottom, 12)
    }

    /// 全部 and one tag per group. The selected tag is filled.
    private var chips: some View {
        ScrollViewReader { proxy in
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: Space.s2) {
                    self.chip(Text("全部"), selected: self.filter == nil) { self.filter = nil }
                        .id("all")
                    ForEach(self.shown.groups) { group in
                        self.chip(
                            Text(verbatim: group.title.resolved(self.language)),
                            selected: self.filter == group.id
                        ) { self.filter = group.id }
                            .id(group.id)
                    }
                }
                .padding(.horizontal, Space.s4)
            }
            .onChange(of: self.filter) { _, selected in
                withAnimation { proxy.scrollTo(selected ?? "all", anchor: .center) }
            }
        }
        // The tags are 36 high to look at and 44 to touch.
        .padding(.bottom, -12)
    }

    private func chip(_ title: Text, selected: Bool, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            title
                .font(.tujiLabel)
                .foregroundStyle(selected ? .tujiPaper : .tujiInk2)
                .padding(.horizontal, Space.s3)
                .frame(height: 36)
                .background(selected ? Color.tujiInk : Color.clear, in: .capsule)
                .overlay(Capsule().strokeBorder(selected ? Color.clear : Color.tujiRule, lineWidth: 1))
                .frame(minHeight: 44)
                .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(selected ? .isSelected : [])
    }

    private func rows(_ scenes: [PracticeScene]) -> some View {
        VStack(spacing: 0) {
            ForEach(scenes) { scene in
                let mark = self.mark(scene)
                SceneLink(scene: scene) {
                    HStack(spacing: Space.s3) {
                        Text(verbatim: scene.title.resolved(self.language))
                            .font(.tujiBody(.strong))
                            .foregroundStyle(.tujiInk)
                            .multilineTextAlignment(.leading)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        SceneRowMarkView(mark: mark)
                    }
                    .padding(.vertical, Space.s2)
                    .frame(minHeight: 52)
                    .overlay(alignment: .top) { Rectangle().fill(.tujiRule).frame(height: 1) }
                    .contentShape(.rect)
                }
                .buttonStyle(.plain)
                .accessibilityLabel(Text(verbatim: scene.title.resolved(self.language)))
                .accessibilityValue(Text(mark.words ?? "\(scene.practiceCount) 句"))
            }
        }
    }

    private func mark(_ scene: PracticeScene) -> SceneRowMark {
        SceneRowMark(
            ScenePractice.status(scene, book: self.store.book, today: LocalDay(Date(), calendar: .current)),
            resumesAt: scene.resumeNumber(in: self.store.book),
            isLocked: !scene.canPractise(LiveEffectiveEntitlement.shared.tier),
            download: SceneLibrary.shared.download(of: scene)
        )
    }
}

/// The one line 今天's card says about where a scene stands.
struct SceneStatusText: View {
    let scene: PracticeScene
    let status: SceneStatus
    let book: SceneProgressBook

    var body: some View {
        switch self.status {
        case .notStarted:
            Text("\(self.scene.practiceCount) 句 · 約 \(self.scene.minutes) 分鐘")
        case .inProgress:
            Text("練到第 \(self.scene.resumeNumber(in: self.book)) 句")
        case .reviewDue:
            Text("今天複習")
        case let .reviewLater(due):
            Text(due.reviewLabel())
        case .complete:
            Text("複習完了")
        }
    }
}
