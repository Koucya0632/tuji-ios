#!/bin/bash
set -euo pipefail
# Usage: run-ios.sh <iOS git repository> <fixed scene JSON>
[[ $# == 2 ]] || { echo 'Usage: run-ios.sh <iOS repository> <fixed scene JSON>' >&2; exit 2; }
pkg=$(cd "$(dirname "$0")" && pwd -P)
repo=$(cd "$1" && pwd -P)
fixture=$(cd "$(dirname "$2")" && pwd -P)/$(basename "$2")
sha=3c1289cb09fa7aef31a6d5b70be9b053001173da953110649795a1b2f6886293
commit=3b2ebdb0a45b6019b5f0a35450ebacf13eb7f10b
[[ $(shasum -a 256 "$fixture" | awk '{print $1}') == "$sha" ]] || { echo 'Fixture SHA mismatch' >&2; exit 1; }
git -C "$repo" cat-file -e "$commit^{commit}"
tmp=$(mktemp -d -t tuji-clockin-ios-audit)
trap 'rm -rf "$tmp"' EXIT
git -C "$repo" archive "$commit" | tar -x -C "$tmp"
cd "$tmp"
cp "$pkg/iOSHostApp.swift" scripts/scenes/ui-host/HostApp.swift
cp "$pkg/iOSUITests.swift" scripts/scenes/ui-host/ScenePracticeUITests.swift
cp "$fixture" scripts/scenes/model-tests/fixtures/clockin.json
python3 - <<'PY'
from pathlib import Path
p=Path('scripts/scenes/ui-host/project.yml')
s=p.read_text(); old='../model-tests/fixtures/au-tutorial-action-schema4.json'
assert old in s
p.write_text(s.replace(old,'../model-tests/fixtures/clockin.json'))
PY
swiftc -parse-as-library -swift-version 6 Tuji/Core/Speech/SpeechRequestGate.swift \
 Tuji/Core/Scenes/SceneContent.swift Tuji/Core/Scenes/SceneStage.swift Tuji/Core/Scenes/SceneMachines.swift \
 Tuji/Core/Scenes/SceneProgress.swift Tuji/Core/Scenes/SceneProgressStore.swift \
 Tuji/Core/Scenes/ScenePracticeSession.swift Tuji/Core/Scenes/ScreenMock.swift \
 scripts/scenes/model-tests/Stubs.swift "$pkg/iOSModelAudit.swift" -o "$tmp/model-audit"
TUJI_AUDIT_FIXTURE="$fixture" "$tmp/model-audit"
# Creates and removes its own simulator; host has fake audio and no AV/SpeechService.
scripts/scenes/ui-host/run.sh
