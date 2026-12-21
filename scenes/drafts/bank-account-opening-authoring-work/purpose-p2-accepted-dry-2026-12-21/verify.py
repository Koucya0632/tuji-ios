#!/usr/bin/env python3
"""Read-only verification of this working-scene integration and prior pins."""
from pathlib import Path
import hashlib
import json
import shutil
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
PKG = HERE.parent
ROOT = HERE.parents[3]


def require(value, message):
    if not value:
        raise ValueError(message)


def sha(path):
    h = hashlib.sha256()
    with path.open("rb") as f:
        for chunk in iter(lambda: f.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


evidence_path = HERE / "evidence.json"
require(sha(evidence_path) == "cd5210da18bf7b39e303bf2d85243e370f80fd0508d4ac313fc5a27472927dfb", "evidence pin")
e = json.loads(evidence_path.read_text())
require(sha(HERE / e["candidate_readme_historical_copy"]) == e["candidate_readme_sha256"], "historical candidate README pin")
require(sha(HERE / "evidence-before-readme-rebind.json") == e["prior_evidence_sha256"], "historical evidence pin")
blob = subprocess.run(["git", "show", e["candidate_readme_historical_commit"] + ":" + e["candidate_readme_historical_path"]], cwd=ROOT, check=True, capture_output=True).stdout
require(hashlib.sha256(blob).hexdigest() == e["candidate_readme_sha256"] and blob == (HERE / e["candidate_readme_historical_copy"]).read_bytes(), "historical git blob")
before_path = (HERE / e["source_before_copy"]).resolve()
before = json.loads(before_path.read_text())
scene_path = PKG / "scene-working.json"
side_path = PKG / "review-sidecar.json"
readme_path = PKG / "README.md"
if sha(scene_path) != e["scene_after_sha256"]:
    historical = PKG / "reviewed-normal-purpose-speaker-2026-12-21"
    scene_path = historical / "scene-before.json"
    side_path = historical / "sidecar-before.json"
    readme_path = historical / "readme-before.md"
    require(sha(scene_path) == "4611c0c0673f6777f7abdd86733ccc537c07b268a814ac42bfa0274613ee8c11", "historical scene pin")
    require(sha(side_path) == "543ab82784bc750292567094f8e777148aeebfcdf45b8cc31edb05e5b1adf6b4", "historical sidecar pin")
    require(sha(readme_path) == "638319f838de6c94d7834f961648407593e5af8c07e0c9d6ae2590d702a29d79", "historical README pin")
    print("checking historical scene/sidecar/README only; current working scene is not validated by this fallback")
after = json.loads(scene_path.read_text())
require(sha(before_path) == e["source_scene_before_sha256"] and sha(scene_path) == e["scene_after_sha256"], "scene versions")
qid = e["question_id"]
old = next(q for q in before["questions"] if q["id"] == qid)["phrasings"][1]
part = next(q for q in after["questions"] if q["id"] == qid)["phrasings"][1]
require(part == {**old, "audio":Path(e["audio_path"]).name, "voice":e["voice"]}, "target fields")
next(q for q in after["questions"] if q["id"] == qid)["phrasings"][1] = old
require(after == before, "other scene fields changed")
audio = (HERE / e["audio_path"]).resolve()
require(audio.stat().st_size == e["audio_bytes"] and sha(audio) == e["audio_sha256"], "accepted audio bytes")
for name, digest in e["earlier_audio_sha256"].items():
    require(sha(PKG / "audio" / name) == digest, f"existing audio changed: {name}")
prior_side = HERE / "sidecar-before.json"
require(sha(prior_side) == e["prior_sidecar_sha256"], "prior sidecar")
side = json.loads(side_path.read_text())
binding = side.pop("purpose_p2_accepted_dry_2026_12_21")
require(binding["evidence_sha256"] == sha(evidence_path) and binding["current_scene_sha256"] == e["scene_after_sha256"], "sidecar binding")
require((json.dumps(side, ensure_ascii=False, indent=2) + "\n").encode() == prior_side.read_bytes(), "historical sidecar changed")
old_readme = HERE / "readme-before.md"
current_readme = readme_path.read_text()
historical_marker = "**以下為 2026-12-18 歷史狀態；purpose p2 現行接線見後文。**\n\n"
require(current_readme.count(historical_marker) == 1, "historical README marker")
require(sha(old_readme) == e["prior_readme_sha256"] and current_readme.replace(historical_marker, "", 1).encode().startswith(old_readme.read_bytes()), "historical README changed")
validator_path = Path(e["validator"]["path"])
validator_bytes = subprocess.run(["git", "show", e["validator"]["commit"] + ":scripts/scenes/validate-scenes.mjs"], cwd=validator_path.parents[2], check=True, capture_output=True).stdout
require(hashlib.sha256(validator_bytes).hexdigest() == e["validator"]["sha256"], "validator pin")
with tempfile.TemporaryDirectory() as td:
    temp = Path(td)
    validator = temp / "validator.mjs"
    validator.write_bytes(validator_bytes)
    shutil.copytree(PKG / "audio", temp / "audio")
    for label, source in (("before", before_path), ("after", scene_path)):
        shutil.copyfile(source, temp / "bank-account-opening.json")
        p = subprocess.run(["node", str(validator), "--dir", td, "--allow-schema4"], capture_output=True, text=True)
        actual = (f"exit {p.returncode}\n" + p.stdout + p.stderr).encode()
        log = HERE / f"validator-{label}.log"
        require(actual == log.read_bytes() and sha(log) == e["validator"][f"{label}_log_sha256"], f"{label} validator")
for path in ("scenes/drafts/user-dry-audio-receipts-2026-12-21/verify.py", "scenes/drafts/accepted-unmixed-dry-integration-2026-12-21/assemble.py"):
    subprocess.run(["python3", str(ROOT / path)], cwd=ROOT, check=True, capture_output=True, text=True)
print("OK: accepted p2 bytes; reversible main scene/sidecar; 22 prior audio hashes; validator and historical pins")
