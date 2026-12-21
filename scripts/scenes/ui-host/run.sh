#!/bin/sh
set -eu
cd "$(dirname "$0")/../../.."
base="scripts/scenes/ui-host"
project="$base/IsolatedSceneHost.xcodeproj"
if [ -e "$project" ]; then
  echo "Refusing to overwrite existing generated project: $project" >&2
  exit 1
fi
derived="$(mktemp -d -t tuji-scene-ui-host)"
device=""
cleanup() {
  if [ -n "$device" ]; then
    xcrun simctl shutdown "$device" >/dev/null 2>&1 || true
    xcrun simctl delete "$device" >/dev/null 2>&1 || true
  fi
  python3 - "$project" "$derived" <<'PY_CLEAN'
import shutil, sys
for path in sys.argv[1:]:
    shutil.rmtree(path, ignore_errors=True)
PY_CLEAN
}
trap cleanup EXIT HUP INT TERM
xcodegen generate --spec "$base/project.yml" --project "$base"
xcodebuild -project "$project" -scheme IsolatedSceneHost -configuration Debug \
  -destination 'generic/platform=iOS Simulator' -derivedDataPath "$derived" \
  CODE_SIGNING_ALLOWED=NO build-for-testing
# The host references no real SpeechService, SceneAudio or AV framework; those
# app-shell calls are fail-fast stubs. The simulator is newly created for this run.
device="$(xcrun simctl create 'Tuji isolated no-audio UI test' com.apple.CoreSimulator.SimDeviceType.iPhone-17-Pro com.apple.CoreSimulator.SimRuntime.iOS-26-3)"
if [ "${SCENE_UI_READ_FAILURE_ONLY:-0}" = 1 ]; then
  set -- -only-testing:IsolatedSceneUITests/ScenePracticeUITests/testCorruptProgressShowsErrorAndCanRetryAfterRepair \
    -only-testing:IsolatedSceneUITests/ScenePracticeUITests/testOldRetryCannotReopenAfterAccountABA \
    -only-testing:IsolatedSceneUITests/ScenePracticeUITests/testUnrecoverableReadFailureCanExit
fi
xcodebuild -project "$project" -scheme IsolatedSceneHost -configuration Debug \
  -destination "platform=iOS Simulator,id=$device" -derivedDataPath "$derived" \
  CODE_SIGNING_ALLOWED=NO test-without-building "$@"
