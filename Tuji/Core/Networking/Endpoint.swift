// Single source of truth for backend endpoint paths.
//
// Adding an endpoint = adding a case + adding its path here. Don't
// fabricate URL strings at call sites — APIClient won't build them.

import Foundation

enum Endpoint {
    // MARK: - Auth-protected user endpoints

    case usersMe
    case usersProfile
    case usersSettings
    case usersFavorites
    /// 連勝 + 熱力圖 + 各主題完成度, all of it scoped to one learning direction.
    case usersProgress(learning: String)
    /// 清除學習進度 — every direction at once, so it names none.
    case usersProgressClear
    /// 打卡月曆: which days of one month had a word-card answer, plus the
    /// streak. `month` is YYYY-MM; nil asks for the server's current month.
    case usersStudyCalendar(month: String?, learning: String)
    case usersMastery(learning: String)
    case usersCustomWords(lang: String, learning: String)
    /// Saved 公開圖鑑 items, shaped as words for the 圖鑑 page's 物見 theme.
    case usersSavedWords(lang: String, learning: String)
    case usersTopWords(type: String, limit: Int)
    case usersDeleteAccount
    case usersPushToken
    case usersPushTokenDelete(deviceId: String)
    case usersFeedback
    /// 封鎖名單 (GET) and 封鎖 (POST). Stored server-side so it follows the
    /// account across devices; applied client-side so the public 物見 feeds keep
    /// their shared CDN cache.
    case usersBlocks
    /// 解除封鎖 (DELETE).
    case usersBlock(handle: String)
    /// 個人詞表: list + create (`word` marks lists holding it); one list (GET/PATCH/DELETE).
    case usersWordLists(learning: String, word: String?)
    case usersWordList(id: String)
    case usersWordListWords(id: String)
    case usersWordListOrder(learning: String)
    /// 個人筆記: all of them; one (POST writes, DELETE removes).
    case usersWordNotes
    case usersWordNote(wordId: String)

    // MARK: - Study (auth-protected)

    case studyQueue(mode: String, limit: Int, new: Int, categories: [String], lang: String, learning: String)
    /// The study queue scoped to one 個人詞表 (`?list=`); replaces the theme filter.
    case studyWordListQueue(listId: String, mode: String, limit: Int, lang: String, learning: String)
    /// One 景點's words — tuji-web `/api/study/queue?spot=`.
    case studySpotQueue(spotId: String, mode: String, limit: Int, lang: String, learning: String)
    case studyAnswer
    case studyStats(learning: String)
    case studyReports

    // MARK: - Custom Atlas (auth-protected)

    case atlasImage(id: String)
    case atlasItemCards(id: String)
    case atlasItemDetail(id: String)
    case atlasItemWithdraw(id: String)
    /// POST: 發佈到物見, the single card through the machine gate.
    case atlasItemPublish(id: String)
    /// The card's 景點: PUT `{spotId, shared}` tags it, DELETE takes the tag off.
    case atlasItemSpot(id: String)
    case atlasSync(since: String?, limit: Int)
    case atlasEntitlement

    // MARK: - Community collections 合集 (auth-protected authoring)

    /// GET the current user's collections / POST to create a draft.
    case atlasCollections
    /// GET (edit view) / PATCH / DELETE a single owned collection.
    case atlasCollection(id: String)
    /// POST a private, square collection avatar and receive its public color.
    case atlasCollectionAvatar(id: String)
    /// POST to add one of the owner's confirmed source items.
    case atlasCollectionItems(id: String)
    /// DELETE a member from a collection.
    case atlasCollectionItem(id: String, publicItemId: String)
    /// POST to submit a collection for review.
    case atlasCollectionPublish(id: String)
    /// POST to take an approved collection back off the browse feed.
    case atlasCollectionWithdraw(id: String)
    /// GET the user's confirmed public, pending and private items (add-member picker).
    case atlasCollectionCandidates(lang: String)

    // MARK: - Public 圖鑑 (community; no auth)

    /// Other users' approved public items for one lemma — the word detail
    /// page's 「大家的圖鑑」 section.
    case atlasPublicByLemma(lemma: String, lang: String, limit: Int)
    /// The community wall.
    case atlasPublicFeed(limit: Int)
    /// A community author's profile + their public items. `cacheBust` (a nonce
    /// the self-view always sends) makes the request a distinct edge-cache key,
    /// so an author who just edited their public identity sees the new one
    /// instead of Vercel's 30-minute copy. Visitors send nil and keep the cache.
    case atlasPublicAuthor(handle: String, cacheBust: String?)
    /// One public item by slug — the 圖鑑 page's 物見 cards open through this.
    case atlasPublicItem(slug: String, lang: String)
    /// Save / unsave a community item (auth required; consumption quota).
    case atlasPublicSave(slug: String)
    /// Report a community item (auth required).
    case atlasPublicReport(slug: String)
    /// Report a public 合集 — its title / 簡介 / 頭像, not its members.
    case atlasPublicCollectionReport(slug: String)
    /// Report an author identity — 暱稱 / 簽名 / 頭像.
    case atlasPublicAuthorReport(handle: String)
    /// Language-scoped public collection browse feed. `cacheBust` (a nonce on
    /// force-reload) makes the request a distinct edge-cache key so pull-to-refresh
    /// and post-publish bypass Vercel's CDN copy, not just the on-device cache.
    case atlasPublicCollections(lang: String, limit: Int, cacheBust: String?)
    /// 物見 search — 合集 and public cards matching `q`, in one learning language.
    case atlasPublicSearch(q: String, lang: String)
    /// A public collection's detail (meta + author + member items).
    case atlasPublicCollection(slug: String)
    /// Signed-in reader's saved collection shelf.
    case atlasSavedCollections(lang: String, limit: Int)
    /// Save state / save / unsave for one public collection.
    case atlasPublicCollectionSave(slug: String)
    /// Add every remaining unlocked collection item to the study queue.
    case atlasPublicCollectionLearn(slug: String)

    // MARK: - Billing (auth-protected)

    case billingVerify
    case creditPurchaseVerify
    case creditCatalog
    case creditWallet
    #if TUJI_CREDITS_SANDBOX
    case sandboxCreditLedger
    #endif
    case creditMonthlyClaim
    case creditCheckIn
    case creditImages
    case aiQuotes
    /// 點數明細: the newest page of point movements, with the wallet beside it.
    case creditLedger
    /// 助手's one paid call. GET reads the price range and the balance; POST asks.
    case vocabularyOffer
    case vocabularyGenerate
    /// 查詞紀錄 is per learning direction only; a card keeps the language it was explained in.
    case vocabularyRecords(learning: String, favorite: Bool, cursor: String?)
    case vocabularyRecord(id: String)
    /// AI 語法: the same shape as 查詞, its own records. 語法紀錄 can narrow to one 模版.
    case grammarOffer
    case grammarGenerate
    case grammarRecords(learning: String, favorite: Bool, mode: String?, cursor: String?)
    case grammarRecord(id: String)
    case assistantStoryOffer(uiLanguage: String)
    case assistantStory
    /// 圖鑑主題對話: saved chats in one direction (GET).
    case topicChats(learning: String, uiLanguage: String)
    /// A new chat with its opening (POST).
    case topicChatStart
    /// One chat (GET reads, DELETE removes). `uiLanguage` names its topics.
    case topicChat(id: String, uiLanguage: String?)
    /// topic · opening · reply · assist · stop · end (POST).
    case topicChatAction(id: String, action: String)
    /// 場面走一遍: the person's walks (GET).
    case sceneWalks(uiLanguage: String)
    /// A new walk (POST).
    case sceneWalkStart
    /// One walk (GET reads, DELETE removes). `uiLanguage` titles its scene.
    case sceneWalk(id: String, uiLanguage: String?)
    /// opening · reply · express · stop · end (POST).
    case sceneWalkAction(id: String, action: String)
    case aiOperations
    case aiOperation(id: String)
    case aiOperationCancel(id: String)
    case aiOperationConfirm(id: String)

    // MARK: - Public

    case search(q: String, lang: String, learning: String)
    case events
    case words(lang: String, learning: String)
    case word(id: String, lang: String, learning: String)
    /// 詞條延伸內容 for one word — membership-aware, so kept off the cached detail.
    case wordInsights(id: String, lang: String, learning: String)
    case categories(lang: String, learning: String)
    /// 跟著 Moira 去旅遊: destinations, maps and 景點. Empty unless learning 日文.
    case travel(lang: String, learning: String)
    /// 「大家拍的」 at one 景點: 物見 cards their owners shared there.
    case travelSpotPhotos(spotId: String)
    /// Published 場面: which revision of each, and where its files are.
    case scenes
    #if DEBUG
    /// The same with drafts, for the accounts the server lists.
    case sceneDrafts
    #endif

    // MARK: - Smoke (temporary; delete with the backend endpoint)

    case smokeWhoami

    // MARK: -

    /// One switch, one endpoint, every fact about it in one arm.
    ///
    /// This replaced six parallel exhaustive switches over the same 61 cases
    /// (`path`, `queryItems`, `cachePolicy`, `access`,
    /// `timeout`). Adding an endpoint meant editing up to six of them, and one
    /// endpoint's facts were smeared across 354 lines — which is how ten
    /// endpoints came to have their cache policy decided by a `default:` arm.
    ///
    /// No `default:` here, and none in `EndpointPolicy.cachePolicy`: a new case
    /// does not compile until someone has answered every question about it.
    var descriptor: EndpointDescriptor {
        switch self {
        // MARK: Auth-protected user endpoints

        case .usersMe:
            EndpointDescriptor(path: "/api/users/me", policy: .privateServerCached)
        case .usersProfile:
            EndpointDescriptor(path: "/api/users/profile", policy: .privateServerCached)
        case .usersSettings:
            EndpointDescriptor(path: "/api/users/settings", policy: .privateServerCached)
        case .usersFavorites:
            EndpointDescriptor(path: "/api/users/favorites", policy: .privateServerCached)
        case let .usersProgress(learning):
            // Same rule as the custom-words pair below: the direction the user
            // just picked wins over the one the server still has stored. These
            // are re-fetched the instant 學習語言 changes — ahead of the
            // debounced settings POST — so without it 完成度 and 連勝 answered
            // for the deck the user had just left, and the client's 30s
            // freshness window kept that answer on screen.
            EndpointDescriptor(
                path: "/api/users/progress",
                queryItems: [URLQueryItem(name: "learning", value: learning)],
                policy: .privateServerCached
            )
        case .usersProgressClear:
            EndpointDescriptor(path: "/api/users/progress", policy: .privateFresh)
        case let .usersStudyCalendar(month, learning):
            // Fresh: a claim decision is made from it, and the server already
            // caches the query behind the tag study/answer busts.
            EndpointDescriptor(path: "/api/users/study-calendar", queryItems: [
                URLQueryItem(name: "learning", value: learning)
            ] + (month.map { [URLQueryItem(name: "month", value: $0)] } ?? []), policy: .privateFresh)
        case let .usersMastery(learning):
            EndpointDescriptor(
                path: "/api/users/mastery",
                queryItems: [URLQueryItem(name: "learning", value: learning)],
                policy: .privateFresh
            )
        case let .usersCustomWords(lang, learning):
            // ?lang= / ?learning= win over the server-stored setting right after
            // an in-app switch (the settings save is debounced). Without the
            // live learning direction the custom 圖鑑 comes back for the *old*
            // target language until the debounced POST lands.
            EndpointDescriptor(
                path: "/api/users/custom-words",
                queryItems: [
                    URLQueryItem(name: "lang", value: lang),
                    URLQueryItem(name: "learning", value: learning)
                ],
                policy: .privateFresh
            )
        case let .usersSavedWords(lang, learning):
            EndpointDescriptor(
                path: "/api/users/saved-words",
                queryItems: [
                    URLQueryItem(name: "lang", value: lang),
                    URLQueryItem(name: "learning", value: learning)
                ],
                policy: .privateFresh
            )
        case let .usersTopWords(type, limit):
            EndpointDescriptor(
                path: "/api/users/top-words",
                queryItems: [
                    URLQueryItem(name: "type", value: type),
                    URLQueryItem(name: "limit", value: String(limit))
                ],
                policy: .privateServerCached
            )
        case .usersDeleteAccount:
            EndpointDescriptor(path: "/api/users/delete-account", policy: .privateFresh)
        case .usersPushToken:
            EndpointDescriptor(path: "/api/users/push-token", policy: .privateFresh)
        case let .usersPushTokenDelete(deviceId):
            EndpointDescriptor(
                path: "/api/users/push-token",
                queryItems: [URLQueryItem(name: "deviceId", value: deviceId)],
                policy: .privateFresh
            )
        case .usersFeedback:
            EndpointDescriptor(path: "/api/users/feedback", policy: .privateFresh)
        case .usersBlocks:
            EndpointDescriptor(path: "/api/users/blocks", policy: .privateFresh)
        case let .usersBlock(handle):
            EndpointDescriptor(path: "/api/users/blocks/\(handle)", policy: .privateFresh)
        case .usersWordLists, .usersWordList, .usersWordListWords, .usersWordListOrder,
             .studyWordListQueue:
            self.wordListDescriptor
        case .travel, .studySpotQueue, .travelSpotPhotos:
            self.travelDescriptor
        case .scenes:
            self.scenesDescriptor
        #if DEBUG
        case .sceneDrafts:
            self.scenesDescriptor
        #endif
        case .sceneWalks, .sceneWalkStart, .sceneWalk, .sceneWalkAction:
            self.sceneWalkDescriptor
        case .wordInsights:
            self.wordInsightsDescriptor
        case .usersWordNotes:
            EndpointDescriptor(path: "/api/users/word-notes", policy: .privateFresh)
        case let .usersWordNote(wordId):
            EndpointDescriptor(path: "/api/users/word-notes/\(wordId)", policy: .privateFresh)

        // MARK: Study
        case let .studyQueue(mode, limit, new, categories, lang, learning):
            EndpointDescriptor(
                path: "/api/study/queue",
                queryItems: [
                    URLQueryItem(name: "mode", value: mode),
                    URLQueryItem(name: "limit", value: String(limit)),
                    URLQueryItem(name: "new", value: String(new)),
                    // Comma-separated category ids; empty = no filter (study all).
                    // Backend strips empty / "all" sentinels for us.
                    URLQueryItem(name: "category", value: categories.joined(separator: ",")),
                    // Gloss language follows the live UI language, not the
                    // debounced server settings.
                    URLQueryItem(name: "lang", value: lang),
                    // And the deck follows the live learning direction, for the
                    // same reason — a queue built seconds after a switch would
                    // otherwise come from the language the user just left.
                    URLQueryItem(name: "learning", value: learning)
                ],
                policy: .privateServerCached
            )
        case .studyAnswer:
            EndpointDescriptor(path: "/api/study/answer", policy: .privateFresh)
        case let .studyStats(learning):
            EndpointDescriptor(
                path: "/api/study/stats",
                queryItems: [URLQueryItem(name: "learning", value: learning)],
                policy: .privateServerCached
            )
        case .studyReports:
            EndpointDescriptor(path: "/api/study/reports", policy: .privateFresh)

        // MARK: Custom Atlas
        case let .atlasImage(id):
            EndpointDescriptor(path: "/api/atlas/images/\(id)", policy: .privateFresh)
        case let .atlasItemCards(id):
            EndpointDescriptor(path: "/api/atlas/items/\(id)/cards", policy: .privateFresh)
        case let .atlasItemDetail(id):
            // A plain read now: the server no longer enriches on open.
            EndpointDescriptor(path: "/api/atlas/items/\(id)/detail", policy: .privateFresh)
        case let .atlasItemWithdraw(id):
            EndpointDescriptor(path: "/api/atlas/items/\(id)/withdraw", policy: .privateFresh)
        case let .atlasItemPublish(id):
            EndpointDescriptor(path: "/api/atlas/items/\(id)/publish", policy: .privateFresh)
        case let .atlasItemSpot(id):
            EndpointDescriptor(path: "/api/atlas/items/\(id)/spot", policy: .privateFresh)
        case let .atlasSync(since, limit):
            EndpointDescriptor(
                path: "/api/atlas/sync",
                queryItems: [
                    since.map { URLQueryItem(name: "since", value: $0) },
                    URLQueryItem(name: "limit", value: String(limit))
                ].compactMap(\.self),
                policy: .privateFresh
            )
        case .atlasEntitlement:
            EndpointDescriptor(path: "/api/atlas/entitlement", policy: .privateFresh)

        // MARK: Community collections 合集 (authoring)
        case .atlasCollections:
            EndpointDescriptor(path: "/api/atlas/collections", policy: .privateFresh)
        case let .atlasCollection(id):
            EndpointDescriptor(path: "/api/atlas/collections/\(id)", policy: .privateFresh)
        case let .atlasCollectionAvatar(id):
            EndpointDescriptor(
                path: "/api/atlas/collections/\(id)/avatar",
                policy: .privateFreshSlow
            )
        case let .atlasCollectionItems(id):
            EndpointDescriptor(path: "/api/atlas/collections/\(id)/items", policy: .privateFresh)
        case let .atlasCollectionItem(id, publicItemId):
            EndpointDescriptor(
                path: "/api/atlas/collections/\(id)/items/\(publicItemId)",
                policy: .privateFresh
            )
        case let .atlasCollectionPublish(id):
            EndpointDescriptor(path: "/api/atlas/collections/\(id)/publish", policy: .privateFresh)
        case let .atlasCollectionWithdraw(id):
            EndpointDescriptor(path: "/api/atlas/collections/\(id)/withdraw", policy: .privateFresh)
        case let .atlasCollectionCandidates(lang):
            EndpointDescriptor(
                path: "/api/atlas/collections/candidates",
                queryItems: [URLQueryItem(name: "lang", value: lang)],
                policy: .privateFresh
            )

        // MARK: Public 圖鑑 (community)
        case let .atlasPublicByLemma(lemma, lang, limit):
            // `lang` is required by the backend: the same spelling can exist in
            // both decks, so omitting it would mix languages into one list.
            EndpointDescriptor(
                path: "/api/atlas/public/by-lemma",
                queryItems: [
                    URLQueryItem(name: "lemma", value: lemma),
                    URLQueryItem(name: "lang", value: lang),
                    URLQueryItem(name: "limit", value: String(limit))
                ],
                policy: .publicCached
            )
        case let .atlasPublicFeed(limit):
            EndpointDescriptor(
                path: "/api/atlas/public",
                queryItems: [URLQueryItem(name: "limit", value: String(limit))],
                policy: .publicCached
            )
        case let .atlasPublicAuthor(handle, cacheBust):
            EndpointDescriptor(
                path: "/api/atlas/public/authors/\(handle)",
                queryItems: cacheBust.map { [URLQueryItem(name: "_cb", value: $0)] } ?? [],
                policy: .publicCached
            )
        case let .atlasPublicItem(slug, lang):
            EndpointDescriptor(
                path: "/api/atlas/public/\(slug)",
                queryItems: [URLQueryItem(name: "lang", value: lang)],
                policy: .publicCached
            )
        case let .atlasPublicSave(slug):
            EndpointDescriptor(path: "/api/atlas/public/\(slug)/save", policy: .privateFresh)
        case let .atlasPublicReport(slug):
            EndpointDescriptor(path: "/api/atlas/public/\(slug)/report", policy: .privateFresh)
        case let .atlasPublicCollectionReport(slug):
            EndpointDescriptor(
                path: "/api/atlas/public/collections/\(slug)/report",
                policy: .privateFresh
            )
        case let .atlasPublicAuthorReport(handle):
            EndpointDescriptor(
                path: "/api/atlas/public/authors/\(handle)/report",
                policy: .privateFresh
            )
        case let .atlasPublicCollections(lang, limit, cacheBust):
            // `lang` scopes the browse feed to the user's current learning
            // direction, so it's required (the backend 400s without it).
            EndpointDescriptor(
                path: "/api/atlas/public/collections",
                queryItems: [
                    URLQueryItem(name: "lang", value: lang),
                    URLQueryItem(name: "limit", value: String(limit))
                ] + (cacheBust.map { [URLQueryItem(name: "_cb", value: $0)] } ?? []),
                policy: .publicCached
            )
        case let .atlasPublicSearch(q, lang):
            // Public and edge-cached like the browse feed; `lang` is required
            // for the same reason (the backend 400s without it).
            EndpointDescriptor(
                path: "/api/atlas/public/search",
                queryItems: [
                    URLQueryItem(name: "q", value: q),
                    URLQueryItem(name: "lang", value: lang)
                ],
                policy: .publicCached
            )
        case let .atlasPublicCollection(slug):
            EndpointDescriptor(
                path: "/api/atlas/public/collections/\(slug)",
                policy: .publicFreshOptionalAuth
            )
        case let .atlasSavedCollections(lang, limit):
            EndpointDescriptor(
                path: "/api/atlas/public/collections/saved",
                queryItems: [
                    URLQueryItem(name: "lang", value: lang),
                    URLQueryItem(name: "limit", value: String(limit))
                ],
                policy: .privateFresh
            )
        case let .atlasPublicCollectionSave(slug):
            EndpointDescriptor(
                path: "/api/atlas/public/collections/\(slug)/save",
                policy: .privateFresh
            )
        case let .atlasPublicCollectionLearn(slug):
            EndpointDescriptor(
                path: "/api/atlas/public/collections/\(slug)/learn",
                policy: .privateFresh
            )

        // MARK: Billing
        case .billingVerify:
            EndpointDescriptor(path: "/api/billing/verify", policy: .privateFresh)
        case .creditPurchaseVerify:
            EndpointDescriptor(path: "/api/credits/purchases/verify", policy: .privateFresh)
        case .creditCatalog:
            EndpointDescriptor(path: "/api/credits/catalog", policy: .privateFresh)
        case .creditWallet:
            EndpointDescriptor(path: "/api/credits/wallet", policy: .privateFresh)
        #if TUJI_CREDITS_SANDBOX
        case .sandboxCreditLedger:
            EndpointDescriptor(path: "/api/credits/ledger", policy: .privateFresh)
        #endif
        case .creditMonthlyClaim:
            EndpointDescriptor(path: "/api/credits/benefits/monthly/claim", policy: .privateFresh)
        case .creditCheckIn:
            EndpointDescriptor(path: "/api/credits/check-in", policy: .privateFresh)
        case .creditImages:
            EndpointDescriptor(path: "/api/ai/images", policy: .privateFresh)
        case .aiQuotes:
            EndpointDescriptor(path: "/api/ai/quotes", policy: .privateFresh)
        case .creditLedger:
            EndpointDescriptor(path: "/api/credits/ledger", policy: .privateFresh)
        case .vocabularyOffer:
            EndpointDescriptor(path: "/api/assistant/vocabulary", policy: .privateFresh)
        case .vocabularyGenerate:
            EndpointDescriptor(path: "/api/assistant/vocabulary", policy: .privateFreshSlow)
        case let .vocabularyRecord(id):
            EndpointDescriptor(path: "/api/assistant/vocabulary/records/\(id)", policy: .privateFresh)
        case .grammarOffer:
            EndpointDescriptor(path: "/api/assistant/grammar", policy: .privateFresh)
        case .grammarGenerate:
            EndpointDescriptor(path: "/api/assistant/grammar", policy: .privateFreshLong)
        case let .grammarRecord(id):
            EndpointDescriptor(path: "/api/assistant/grammar/records/\(id)", policy: .privateFresh)
        case let .grammarRecords(learning, favorite, mode, cursor):
            EndpointDescriptor(
                path: "/api/assistant/grammar/records",
                queryItems: [
                    URLQueryItem(name: "learningDirection", value: learning),
                    URLQueryItem(name: "favorite", value: favorite ? "true" : "false")
                ] + (mode.map { [URLQueryItem(name: "mode", value: $0)] } ?? [])
                    + (cursor.map { [URLQueryItem(name: "cursor", value: $0)] } ?? []),
                policy: .privateFresh
            )
        case let .vocabularyRecords(learning, favorite, cursor):
            EndpointDescriptor(path: "/api/assistant/vocabulary/records", queryItems: [
                URLQueryItem(name: "learningDirection", value: learning),
                URLQueryItem(name: "favorite", value: favorite ? "true" : "false")
            ] + (cursor.map { [URLQueryItem(name: "cursor", value: $0)] } ?? []), policy: .privateFresh)
        case let .assistantStoryOffer(uiLanguage):
            EndpointDescriptor(
                path: "/api/assistant/story",
                queryItems: [URLQueryItem(name: "uiLanguage", value: uiLanguage)],
                policy: .privateFresh
            )
        case .assistantStory:
            // A model call writing a whole scene: up to tens of seconds.
            EndpointDescriptor(path: "/api/assistant/story", policy: .privateFreshSlow)
        case let .topicChats(learning, uiLanguage):
            EndpointDescriptor(
                path: "/api/topic-chat",
                queryItems: [
                    URLQueryItem(name: "learningDirection", value: learning),
                    URLQueryItem(name: "uiLanguage", value: uiLanguage)
                ],
                policy: .privateFresh
            )
        case .topicChatStart:
            // Writes the opening: one model call.
            EndpointDescriptor(path: "/api/topic-chat", policy: .privateFreshSlow)
        case let .topicChat(id, uiLanguage):
            EndpointDescriptor(
                path: "/api/topic-chat/\(id)",
                queryItems: uiLanguage.map { [URLQueryItem(name: "uiLanguage", value: $0)] } ?? [],
                policy: .privateFresh
            )
        case let .topicChatAction(id, action):
            EndpointDescriptor(path: "/api/topic-chat/\(id)/\(action)", policy: .privateFreshSlow)
        case .aiOperations:
            EndpointDescriptor(path: "/api/ai/operations", policy: .privateFresh)
        case let .aiOperation(id):
            EndpointDescriptor(path: "/api/ai/operations/\(id)", policy: .privateFresh)
        case let .aiOperationCancel(id):
            EndpointDescriptor(path: "/api/ai/operations/\(id)/cancel", policy: .privateFresh)
        case let .aiOperationConfirm(id):
            EndpointDescriptor(path: "/api/ai/operations/\(id)/confirm", policy: .privateFresh)

        // MARK: Public
        case let .search(q, lang, learning):
            // Direction is part of the URL; the local HTTP cache is bypassed
            // so old catalogue snapshots cannot survive a release or rollback.
            EndpointDescriptor(
                path: "/api/search",
                queryItems: [
                    URLQueryItem(name: "q", value: q),
                    URLQueryItem(name: "lang", value: lang),
                    URLQueryItem(name: "learning", value: learning)
                ],
                policy: .publicFresh
            )
        case .events:
            EndpointDescriptor(path: "/api/events", policy: .publicFresh)
        case let .words(lang, learning):
            EndpointDescriptor(
                path: "/api/words",
                queryItems: [
                    URLQueryItem(name: "lang", value: lang),
                    URLQueryItem(name: "learning", value: learning),
                    URLQueryItem(name: "catalogueImages", value: "1")
                ],
                policy: .publicFresh
            )
        case let .word(id, lang, learning):
            EndpointDescriptor(
                path: "/api/words/\(id)",
                queryItems: [
                    URLQueryItem(name: "lang", value: lang),
                    URLQueryItem(name: "learning", value: learning)
                ],
                policy: .publicFresh
            )
        case let .categories(lang, learning):
            EndpointDescriptor(
                path: "/api/categories",
                queryItems: [URLQueryItem(name: "lang", value: lang), URLQueryItem(name: "learning", value: learning)],
                policy: .publicFresh
            )

        // MARK: Smoke
        // Technically anonymous-friendly (returns null), but kept authed so the
        // 我的 debug button actually exercises the Bearer path. The backend
        // tolerates either.
        case .smokeWhoami:
            EndpointDescriptor(path: "/api/test_smoke/whoami", policy: .privateServerCached)
        }
    }

    /// Kept because logging wants exactly this one fact.
    /// `APIClient.buildRequest` reads the whole descriptor once instead.
    ///
    /// The `isPublic` forward that used to sit beside it is gone: its *name*
    /// was what hid the fact that it answered two different questions — see
    /// `EndpointAccess`.
    var path: String {
        self.descriptor.path
    }
}
