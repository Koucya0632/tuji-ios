#!/bin/sh
set -eu
cd "$(dirname "$0")/../../.."
binary="$(mktemp -t tuji-scene-store-integrity)"
trap 'rm -f "$binary"' EXIT
swiftc -swift-version 6 Tuji/Core/Scenes/SceneStore.swift scripts/scenes/store-integrity-tests/Main.swift -o "$binary"
"$binary"
