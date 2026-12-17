// What a 場面 that is not all here yet says: on its page's button, and under the list.

import Foundation
import SwiftUI
import Testing
@testable import Tuji

@MainActor
struct SceneDownloadLookTests {
    private static let missing = SceneMediaFile(
        name: "bank.q0.p1.mp3", file: SceneFixture.file("clip", "mp3"), bytes: 4, backdrop: nil, label: nil
    )

    private static func scene(_ id: String, access: String = "free", here: Bool) -> PracticeScene {
        var scene = SceneFixture.scene(SceneFixture.sceneJSON(id, access: access))
        if !here { scene.media = SceneMedia(missing: [Self.missing]) }
        return scene
    }

    @Test
    func theButtonSaysWhereTheDownloadIs() {
        #expect(SceneDownloadLook.call(nil) == .practise)
        #expect(SceneDownloadLook.call(.waiting) == .busy(percent: 0))
        #expect(SceneDownloadLook.call(.downloading(0.426)) == .busy(percent: 42))
        // 100% would be a promise the button cannot keep until the 場面 changes over.
        #expect(SceneDownloadLook.call(.downloading(0.999)) == .busy(percent: 99))
        #expect(SceneDownloadLook.call(.downloading(1)) == .busy(percent: 99))
        #expect(SceneDownloadLook.call(.failed) == .retry)
        #expect(SceneDownloadLook.call(.offline) == .offline)
    }

    @Test
    func theListSaysOfflineWorksOnlyForWhatIsHere() {
        let free: (PracticeScene) -> Bool = { $0.canPractise(.free) }
        let here = Self.scene("cafe", here: true)
        let notHere = Self.scene("bank", here: false)
        let lockedNotHere = Self.scene("visa", access: "lifetime", here: false)
        #expect(SceneDownloadLook.listNote([here], canPractise: free) == "不用網路也能看、能播。")
        #expect(SceneDownloadLook.listNote([here, notHere], canPractise: free) == "已下載的場面，不用網路也能看、能播。")
        // A 場面 this account cannot open does not count against what it can.
        #expect(SceneDownloadLook.listNote([here, lockedNotHere], canPractise: free) == "不用網路也能看、能播。")
    }

    @Test
    func everyLineIsInEveryLanguage() {
        let lines: [(String.LocalizationValue, [String: String])] = [
            ("還沒下載", ["zh-Hans": "还没下载", "en": "Not downloaded", "ja": "未ダウンロード"]),
            ("下載中", ["zh-Hans": "下载中", "en": "Downloading", "ja": "ダウンロード中"]),
            ("下載中 \(42)%", ["zh-Hans": "下载中 42%", "en": "Downloading 42%", "ja": "ダウンロード中 42%"]),
            ("沒下載完，再試一次", [
                "zh-Hans": "没下载完，再试一次", "en": "Couldn't finish. Try again", "ja": "ダウンロードできませんでした。もう一度"
            ]),
            ("沒有網路，還不能下載", [
                "zh-Hans": "没有网络，还不能下载", "en": "Offline. Can't download yet", "ja": "オフラインのためダウンロードできません"
            ]),
            ("已下載的場面，不用網路也能看、能播。", [
                "zh-Hans": "已下载的场景，不用网络也能看、能播。",
                "en": "Downloaded scenes work offline, audio too.",
                "ja": "ダウンロード済みの場面は、オフラインでも見られて、再生できます。"
            ])
        ]
        for (key, translations) in lines {
            for (lang, value) in translations {
                #expect(tujiLocalized(key, lang: lang) == value)
            }
        }
        #expect(tujiLocalized("下載中 \(42)%", lang: "zh-Hant") == "下載中 42%")
    }
}
