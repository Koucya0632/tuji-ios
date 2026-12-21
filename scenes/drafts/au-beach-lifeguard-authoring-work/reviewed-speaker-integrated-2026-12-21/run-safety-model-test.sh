#!/bin/sh
set -eu
here=$(CDPATH= cd -- "$(dirname "$0")" && pwd)
ios=/Users/rex/.codex/worktrees/scene-readonly-screen-ios-20261221/tuji-ios
binary=$(mktemp -t tuji-beach-safety-model)
trap 'rm -f "$binary"' EXIT
cd "$ios"
swiftc -swift-version 6 Tuji/Core/Speech/SpeechRequestGate.swift Tuji/Core/Scenes/SceneContent.swift \
  Tuji/Core/Scenes/SceneStage.swift Tuji/Core/Scenes/SceneMachines.swift Tuji/Core/Scenes/SceneProgress.swift \
  Tuji/Core/Scenes/SceneProgressStore.swift Tuji/Core/Scenes/ScenePracticeSession.swift Tuji/Core/Scenes/ScreenMock.swift \
  scripts/scenes/model-tests/Stubs.swift "$here/safety-model-test.swift" -o "$binary"
"$binary" "$here/scene-after.json"
