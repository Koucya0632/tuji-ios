# 場面練習

## The two folders

- `scenes/` is where 場面 are written and changed. It is outside `Tuji/`, so nothing in it is built into the app; `npm run scenes` in tuji-web reads it and publishes to the server (`docs/SCENES_RELEASE.md` there).
- `Tuji/Resources/Scenes/` is the app's own copy: the first 22 場面 at revision 1, so a fresh install works offline. It does not change (`SceneContentTests.theBundledScenesAreTheFirstRelease`), and new 場面 are not added to it.

To change a 場面, edit `scenes/<id>.json` and raise `revision` by one. When a line changes, regenerate its clip. When what a 問句 means changes, give it a new id, so a learner's progress on the old one is not carried over.

`scenes/index.json` lists the 場面 by group, in the order the app shows them. A new 場面 has to be in a group or the app cannot list it. `released` is read only for the app's own copy.

New photos and props go in `scenes/images/<name>.jpg` or `.png`, and `scenes/images/index.json` says what the app cannot know about them. Pictures already in `Tuji/Assets.xcassets` need nothing. A changed picture needs a new name, because an app that has the old one under that name keeps using it.

```json
{
  "bg-post-counter": {
    "backdrop": { "focus": [0.5, 0.45], "spots": [[0.42, 0.7]], "propWidth": 0.24, "counterEdge": 0.62 },
    "source": "自己拍的"
  },
  "prop-parcel": { "label": { "zh-Hant": "包裹", "zh-Hans": "包裹", "en": "Parcel" }, "source": "https://example.com/parcel (CC0)" }
}
```

Every new picture says in `source` where it is from and why it may be used: a URL and its licence, or 「自己拍的」. The server will not take a new picture without one; the app never reads it.

A backdrop is 2:3 portrait. Positions are fractions of the photo: `focus` is the point kept in view when the photo is cropped, `spots` where props stand, in order, `propWidth` a prop's width, `cardSpot` where a paper slip sits (`[0.5, 0.72]` when left out), and `counterEdge` the height of the counter's back edge, which hides whoever stands behind it. Leave `counterEdge` out when there is no counter. `clerkX` is where they stand across the photo (0.4 when left out), and `front` the outline of whatever stands on the counter in front of them, as a list of points.

## Audio

`generate-scene-audio.mjs` reads every `scenes/*.json` and writes one MP3 per 問法 with text and one per 回應 with audio into `scenes/audio/`. The file name is the `audio` field. All audio is Google Chirp3-HD TTS, in the language of the scene's `destination` (`japan` is `ja-JP`, `australia` is `en-AU`); a `voice` field names the voice only, such as `Aoede`. Australia has no voice yet for the traveller's staged replies: add one to `DESTINATIONS` in the script before its first staged scene.

```sh
node scripts/scenes/generate-scene-audio.mjs --dry-run   # list jobs as new / changed / unchanged
node scripts/scenes/generate-scene-audio.mjs --check     # exit 1 listing the clips that need generating
node scripts/scenes/generate-scene-audio.mjs             # generate, then validate every file
```

Options: `--scenes <dir>`, `--out <dir>`, `--ambience <file>`, `--limit N`, `--dry-run`, `--check`.

Needs Node 20 or later, plus `ffmpeg` and `ffprobe` on `PATH`. The key comes from `GOOGLE_TTS_API_KEY`. When that is empty, the script reads the same variable from `tuji-web/.env.local` in a parent directory. Dry runs and `--check` need no key.

`audio/manifest.json` records a digest of text, voice, speaking rate and ambience source for each file. A rerun regenerates only files whose inputs changed or whose bytes no longer match. After generating, every file must decode and last 0.3 to 8 seconds (a bare 「はい」 is about 0.35 s), or the script exits non-zero with the list. Two scene entries that share an `audio` name with different inputs are an error before any API call.

`speed: "fast"` is speaking rate 1.25. `ambience: true` mixes a store bed about 18 dB under the voice, with 0.4 s of bed before and after, as mono 80 kbps MP3.

**`ambience-placeholder.mp3` is a synthetic placeholder, not a store recording.** `make-ambience-placeholder.sh` builds it from filtered noise and two faint beeps. Before release, replace it with a licensed recording via `--ambience <file>` (or by overwriting the file). The digest includes the ambience file's hash, so every ambience MP3 regenerates on the next run.

`fixtures/fixture-konbini.json` is a two-question scene for testing the script. Point `--out` at a scratch directory when you run it so its MP3s stay out of git.

## Word ids

`node scripts/scenes/check-word-ids.mjs` checks every 問句's `wordIds` against the production 圖鑑 of the scene's `destination` (`/api/words`, host from `Config/Release.xcconfig`): a Japanese scene against the 日文圖鑑, an Australian one against the 英文圖鑑. It prints each id with its topic and exits non-zero listing any id that does not exist. Run it after editing `wordIds`. Options: `--scenes <dir>`, `--base <url>`.

## Checking a scene

`node scripts/scenes/validate-scenes.mjs` checks every scene JSON in `scenes/` against the same rules as `TujiTests/SceneContentTests.swift`, in about a second and without Xcode. It prints one line per problem and exits 1, or prints `ok N scenes, M questions`. Use `--dir <path>` for a folder of drafts and `--words <tsv>` (one word id per line in the first tab-separated column) to check `wordIds` against a word list. The Swift tests stay the authority. When one changes, change the matching check in the script.

A new scene is `<id>.json` in `scenes/` plus its id in `index.json`. Schema 3 names where the scene happens and who it is for; the app offers a scene only to a learner in its `destination`, and the scenes of one `index.json` group share one:

```json
"destination": "australia",
"audience": { "primary": "student", "also": ["working-holiday"] }
```

`audience` uses the 主題組合 ids `student`, `working-holiday` and `travel`; `also` may be left out. A Japanese scene's copy is written in `zh-Hant`, `zh-Hans` and `en`. An Australian scene's copy may leave out `en`, and an English or Japanese interface then reads its `zh-Hant`. What is said or pressed is `text` in the scene's language: a phrasing, a 回應, a staged reply, a screen button. A screen 問法 writes its screen out in full. Each button's `choiceId` is one of the question's choice ids, one button per choice:

```json
"screen": {
  "heading": "お支払い方法を選択してください",
  "detail": "合計 ¥1,280",
  "buttons": [
    { "choiceId": "cash", "text": "現金" },
    { "choiceId": "credit", "text": "クレジット" }
  ]
}
```

`detail` is optional.

A 問法 may also say what its line means and who is speaking, in the scene's copy languages:

```json
"speakerName": { "zh-Hant": "司機", "zh-Hans": "司机", "en": "Driver" },
"meaning": { "zh-Hant": "請在後面的螢幕上付款", "zh-Hans": "请在后面的屏幕上付款", "en": "Please pay on the screen in the back" }
```

`meaning` translates `text`. Write one for every line said over a screen: without it the app has only `goal` to show, which is what to do, not what was said. A listening 問句 can do without, because its right answer says what the line means. Write it for all the spoken lines of a 問句 or for none.

`speakerName` is for a `clerk` or `staff` who is not called 店員 or 職員, and every line they have in a 問句 carries the same one. Do not add a new `speaker` instead: an app that shipped before it could not open the scene. An app that shipped before these two fields skips them and shows the scene as it always has.
