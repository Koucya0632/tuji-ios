#!/bin/sh
set -eu
# Compile actual production data/session/store code, never Tuji.app or audio.
cd "$(dirname "$0")/../../.."
binary="$(mktemp -t tuji-scene-model-tests)"
trap 'rm -f "$binary"' EXIT
swiftc -swift-version 6 \
  Tuji/Core/Speech/SpeechRequestGate.swift Tuji/Core/Scenes/SceneContent.swift Tuji/Core/Scenes/SceneStage.swift \
  Tuji/Core/Scenes/SceneMachines.swift Tuji/Core/Scenes/SceneProgress.swift \
  Tuji/Core/Scenes/SceneProgressStore.swift Tuji/Core/Scenes/ScenePracticeSession.swift \
  Tuji/Core/Scenes/ScreenMock.swift scripts/scenes/model-tests/Stubs.swift \
  scripts/scenes/model-tests/Main.swift -o "$binary"
"$binary"
