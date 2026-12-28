#!/bin/bash
set -euo pipefail
# Usage: run-android.sh <Android git repository> <fixed scene JSON>
[[ $# == 2 ]] || { echo 'Usage: run-android.sh <Android repository> <fixed scene JSON>' >&2; exit 2; }
pkg=$(cd "$(dirname "$0")" && pwd -P)
repo=$(cd "$1" && pwd -P)
fixture=$(cd "$(dirname "$2")" && pwd -P)/$(basename "$2")
sha=491f20ea22363fa93e5c0125efc6280d5c77faad339c0192dab503bd87729e03
commit=60d74a20b97237e6309ebd4d416a2a11b6d51746
[[ $(shasum -a 256 "$fixture" | awk '{print $1}') == "$sha" ]] || { echo 'Fixture SHA mismatch' >&2; exit 1; }
: "${JAVA_HOME:?Set JAVA_HOME to JDK 21}" "${ANDROID_HOME:?Set ANDROID_HOME to the Android SDK}"
git -C "$repo" cat-file -e "$commit^{commit}"
tmp=$(mktemp -d -t tuji-clockin-android-audit)
pid=''; serial=''; owned_serial=''
cleanup() {
  if [[ -n "$owned_serial" ]]; then "$ANDROID_HOME/platform-tools/adb" -s "$owned_serial" emu kill >/dev/null 2>&1 || true; fi
  if [[ -n "$pid" ]]; then kill "$pid" 2>/dev/null || true; wait "$pid" 2>/dev/null || true; fi
  rm -rf "$tmp"
}
trap cleanup EXIT HUP INT TERM
mkdir "$tmp/repo" "$tmp/avd"
git -C "$repo" archive "$commit" | tar -x -C "$tmp/repo"
cd "$tmp/repo"
cp "$pkg/AndroidModelAuditTest.kt" core/scenes/src/test/kotlin/app/tuji/android/core/scenes/TemporaryClockInAuditTest.kt
cp "$pkg/AndroidUiAuditTest.kt" app/src/androidTest/kotlin/app/tuji/android/scenes/TemporaryClockInUiAuditTest.kt
cp "$fixture" app/src/androidTest/assets/temporary-clockin-audit.json
TUJI_AUDIT_FIXTURE="$fixture" ./gradlew :core:scenes:test --tests '*TemporaryClockInAuditTest' --no-daemon
export ANDROID_AVD_HOME="$tmp/avd"
avd_name="tuji_clockin_audit_$$"
printf 'no\n' | "$ANDROID_HOME/cmdline-tools/latest/bin/avdmanager" create avd -n "$avd_name" \
 -k 'system-images;android-36;google_apis;arm64-v8a' --path "$tmp/device"
# Avoid using or modifying any existing emulator or its user data.
port=$(python3 - <<'PY'
import socket
for n in range(5560,5680,2):
 a=socket.socket(); b=socket.socket()
 try:
  a.bind(('127.0.0.1',n)); b.bind(('127.0.0.1',n+1)); print(n); break
 except OSError: pass
 finally: a.close(); b.close()
else: raise SystemExit('no free emulator port')
PY
)
serial="emulator-$port"
"$ANDROID_HOME/emulator/emulator" -avd "$avd_name" -port "$port" -no-window -no-audio \
 -no-snapshot -no-boot-anim -no-metrics -no-snapshot-save >"$tmp/emulator.log" 2>&1 & pid=$!
"$ANDROID_HOME/platform-tools/adb" -s "$serial" wait-for-device
name=$("$ANDROID_HOME/platform-tools/adb" -s "$serial" emu avd name | tr -d '\r' | head -1)
[[ "$name" == "$avd_name" ]] || { echo 'Emulator identity mismatch; refusing to touch device' >&2; exit 1; }
owned_serial="$serial"
"$ANDROID_HOME/platform-tools/adb" -s "$serial" shell 'until [ "$(getprop sys.boot_completed)" = 1 ]; do sleep 2; done'
./gradlew :app:assembleDebug :app:assembleDebugAndroidTest --no-daemon
adb="$ANDROID_HOME/platform-tools/adb"
"$adb" -s "$owned_serial" install -t app/build/outputs/apk/debug/app-debug.apk
"$adb" -s "$owned_serial" install -t app/build/outputs/apk/androidTest/debug/app-debug-androidTest.apk
# adb always targets the AVD whose unique name was verified above. The runner's
# raw statuses, not its unreliable shell exit code, are the test result.
"$adb" -s "$owned_serial" shell am instrument -w -r \
 -e class app.tuji.android.scenes.TemporaryClockInUiAuditTest \
 app.tuji.android.debug.test/androidx.test.runner.AndroidJUnitRunner >"$tmp/instrumentation.txt"
cat "$tmp/instrumentation.txt"
python3 - "$tmp/instrumentation.txt" "$tmp/result.xml" <<'PYRESULT'
from pathlib import Path
from collections import Counter
import re, sys, xml.etree.ElementTree as ET
text=Path(sys.argv[1]).read_text(errors='strict').replace('\r','')
expected={'firstTraditional','reviewSimplified','fastReviewTraditional','rosterAfterResolution'}
assert 'INSTRUMENTATION_FAILED' not in text and 'FAILURES!!!' not in text, 'instrumentation failed'
assert re.search(r'INSTRUMENTATION_CODE:\s*-1\s*$', text), 'missing successful instrumentation end'
started=[]; passed=[]; current=None
for line in text.splitlines():
 if line.startswith('INSTRUMENTATION_STATUS: test='): current=line.split('=',1)[1]
 if line.startswith('INSTRUMENTATION_STATUS_CODE:'):
  code=int(line.split(':',1)[1].strip())
  assert code in (0,1), f'unexpected instrumentation status: {code}'
  assert current in expected, f'unexpected test: {current}'
  (started if code==1 else passed).append(current)
  current=None
assert Counter(started)==Counter({name:1 for name in expected}), f'unexpected starts: {started}'
assert Counter(passed)==Counter({name:1 for name in expected}), f'unexpected passes: {passed}'
# Derived local XML is generated only from the verified instrumentation statuses.
suite=ET.Element('testsuite',name='TemporaryClockInUiAuditTest',tests='4',failures='0',errors='0',skipped='0')
for name in sorted(passed): ET.SubElement(suite,'testcase',name=name)
ET.ElementTree(suite).write(sys.argv[2],encoding='utf-8',xml_declaration=True)
check=ET.parse(sys.argv[2]).getroot()
assert check.attrib['tests']=='4' and len(check.findall('testcase'))==4
print('Android fixed-source practice UI: verified 4 distinct passes, 0 failures, 0 skipped (derived XML)')
PYRESULT
