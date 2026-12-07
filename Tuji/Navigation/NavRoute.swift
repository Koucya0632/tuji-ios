// Routes pushed onto the MainTabsView NavigationStack. Adding a new
// destination = adding a case here + a switch arm in MainTabsView's
// .navigationDestination block.

import Foundation

// Four cases used to sit here — `cards`, `today`, `atlasPublic` and
// `atlasMyCollections` — each with a live arm in the shared destination table
// that stood up a whole screen. None was ever constructed. `cards` and `today`
// are tab roots, not pushes; `atlasPublic` became one too; and
// `atlasMyCollections` was documented as a deep-link target that no deep link
// ever produced. A route nothing routes to is a destination that cannot be
// reached and cannot be wrong.

enum NavRoute: Hashable {
    case search(query: String?)
    /// 點數明細 — the balance, where it came from and where it went. Reached
    /// from 今天's 和 Moira 一起, the one block that spends points a few at a time.
    case creditStatement
    /// 情境故事 — pick 圖鑑 items, a place and a difficulty; Moira, the cat, writes a
    /// short dialogue around them. Reached from 助手.
    case assistantStory
    case vocabulary(query: String)
    /// AI 語法 — explain, compare and practise grammar with Moira. Reached from 助手, under AI 查詞.
    case grammar
    /// 圖鑑主題對話 — chat with Moira about a 圖鑑 category. Reached from a
    /// category page's 「用這個主題聊聊」, or a saved conversation.
    case topicChat(TopicChatEntry)
    /// 對話紀錄 — saved 主題對話 in the language being learned.
    case topicChatHistory
    case settings
    /// 圖鑑管理 — opens on the current user's 圖鑑卡片.
    case atlasManage
    /// 編輯合集 — create/edit a single collection (add members, cover, submit).
    case atlasCollectionEdit(id: String)
    /// 公開合集詳情.
    ///
    /// `preview` carries the row the user tapped so the header renders
    /// instantly. It is the capability the three sites that bypassed this table
    /// were reaching `navigationDestination(item:)` for — two passed a preview
    /// and one did not, which is exactly the kind of divergence a single case
    /// makes impossible.
    case atlasCollectionDetail(slug: String, preview: AtlasCollection?)
    /// 作者主頁. `isSelf` adds the edit entry point — 我的 pushes its own page
    /// with it set; 物見 opens other people's from the feed.
    case authorProfile(handle: String, isSelf: Bool)
    /// 物見 item detail. Carries the tapped item because the screen renders it
    /// immediately and refreshes in place; four sites used to construct this
    /// destination themselves.
    case atlasPublicItem(item: AtlasPublicItem)
    /// 物見搜尋 — 合集 and public cards, in the current learning language.
    case atlasSearch
    case studyCategories
    /// 學習統計 — 我 的完成度、熟練度、連續天數、熱力圖和主題明細，從 今天
    /// 墨塊右上角的折線圖進來。同一組 section，兩個宿主。
    case progressStats
    case studyLanding(mode: StudyMode)
    case wordDetail(id: String)
    case categoryDetail(id: String)
    /// 場面練習 — every 場面, then one 場面's 進店前看一眼 page, then its practice.
    /// Reached from 今天's 場面 card, and from topic and word pages.
    case sceneList
    case sceneDetail(id: SceneID)
    /// `route` names the trip (`StageRoute.id`); nil takes the suggested one.
    case scenePractice(id: SceneID, route: String?)
    /// A word page opened from a scene, which leaves that scene out of its
    /// 場面 section.
    case sceneWord(id: String, from: SceneID)
    /// 場面走一遍 — Moira plays the other person in a 場面.
    case sceneWalk(SceneWalkOpen)
}
