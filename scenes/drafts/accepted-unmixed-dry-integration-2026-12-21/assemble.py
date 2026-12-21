#!/usr/bin/env python3
"""Create once or read-only verify isolated candidate copies and byte-identical dry files."""
import argparse
import copy
import hashlib
import json
from pathlib import Path
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
RECEIPT = ROOT / "scenes/drafts/user-dry-audio-receipts-2026-12-21/receipt.json"
VALIDATOR = Path("/Users/rex/.codex/worktrees/scene-readonly-screen-ios-20261221/tuji-ios/scripts/scenes/validate-scenes.mjs")
PINS = {"receipt": "dbbf765fe6eaef3a6ee6dac341169ef8daf178ea8ee8073676e3bc080a7ff5ad", "validator": "02ad8966564292f6b92490cfb8db82a376da37139051d37702125e1b9fcefab6"}
BANK = "bank-account-opening.purpose.draft-new-0d07b7517296"
ORAL_P1 = "part-time-job-interview.residence-oral-confirmation.draft-new-64a1fa03d28d"
ORAL_P2 = "part-time-job-interview.residence-oral-confirmation.draft-new-88b4cb210188"
ORAL_RESPONSE = "part-time-job-interview.residence-oral-confirmation.response"
EXPECTED = {BANK, ORAL_P1, ORAL_P2, ORAL_RESPONSE}


def require(value, message):
    if not value:
        raise ValueError(message)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def encode(value):
    return (json.dumps(value, ensure_ascii=False, indent=2) + "\n").encode()


def validate(scene_id, scene_bytes, audio_files):
    with tempfile.TemporaryDirectory() as td:
        directory = Path(td)
        (directory / f"{scene_id}.json").write_bytes(scene_bytes)
        (directory / "audio").mkdir()
        for name, data in audio_files.items():
            (directory / "audio" / name).write_bytes(data)
        validator = directory / "validator.mjs"
        validator.write_bytes(validator_bytes())
        result = subprocess.run(["node", str(validator), "--dir", td, "--allow-schema4"], text=True, capture_output=True, check=False)
        return f"exit {result.returncode}\n{result.stdout}{result.stderr}".encode(), result.returncode


def validator_bytes():
    data = subprocess.run(["git", "show", "e2272e667de709630357116e78407212999c54a3:scripts/scenes/validate-scenes.mjs"], cwd=VALIDATOR.parents[2], check=True, capture_output=True).stdout
    require(digest(data) == PINS["validator"], "fixed validator changed")
    return data


def build():
    require(digest(RECEIPT.read_bytes()) == PINS["receipt"], "receipt changed")
    validator_bytes()
    # Revalidate exports, page manifests, journals, original audio and source hashes before any write.
    subprocess.run(["python3", str(RECEIPT.parent / "verify.py")], cwd=ROOT, check=True, capture_output=True, text=True)
    receipt = json.loads(RECEIPT.read_text())
    rows = {item["id"]: item for bundle in receipt["bundles"] for item in bundle["items"]}
    require({item["id"] for item in rows.values() if not item["requires_mix"]} == EXPECTED, "unexpected unmixed selection")
    require(all(rows[id]["decision"] == "pass" for id in EXPECTED), "missing pass")
    outputs = {}
    evidence = {"status": "isolated_not_publishable_pending_independent_review", "receipt_sha256": PINS["receipt"], "validator_sha256": PINS["validator"], "validator_commit": "e2272e667de709630357116e78407212999c54a3", "scenes": [], "limitations": ["user decision covers exact dry bytes only", "no final mix or publication approval", "p3 requiring mix untouched", "no app, progress compatibility, rights or final asset review asserted"]}
    for label, ids in (("bank", [BANK]), ("interview", [ORAL_P1, ORAL_P2, ORAL_RESPONSE])):
        entries = [rows[id] for id in ids]
        source_path = ROOT / entries[0]["source_path"]
        source_bytes = source_path.read_bytes()
        if label == "bank" and digest(source_bytes) != entries[0]["source_sha256"]:
            # Once the main working scene advances, use the pinned historical
            # pre-integration bytes; never accept a differently hashed version.
            snapshot = HERE / "bank/source-before.json"
            source_bytes = snapshot.read_bytes()
        require(all(x["source_path"] == entries[0]["source_path"] and x["source_sha256"] == digest(source_bytes) for x in entries), f"{label}: source pin")
        before = json.loads(source_bytes)
        after = copy.deepcopy(before)
        question_id = entries[0]["question_id"]
        matches = [q for q in after["questions"] if q["id"] == question_id]
        require(len(matches) == 1, f"{label}: question identity")
        question = matches[0]
        assets = {}
        for entry in entries:
            require(entry["scene_id"] == before["id"] and entry["question_id"] == question_id, f"{entry['id']}: scene/question")
            part = question["response"] if entry["field"] == "response" else question["phrasings"][entry["phrasing_index"]]
            require(part["text"] == entry["text"] and part.get("id") in (None, entry["id"]), f"{entry['id']}: text/identity")
            require(part.get("audio") is None and part.get("voice") is None, f"{entry['id']}: existing asset must not be overwritten")
            if entry["field"] == "phrasing":
                part["id"] = entry["id"]
            filename = entry["id"] + ".mp3"
            require(entry["field"] != "response" or filename == question_id + ".response.mp3", f"{entry['id']}: response name")
            part["audio"] = filename
            part["voice"] = entry["voice"]
            asset = (ROOT / entry["audio_path"]).read_bytes()
            require(len(asset) == entry["audio_bytes"] and digest(asset) == entry["audio_sha256"], f"{entry['id']}: bytes")
            assets[filename] = asset
            outputs[f"{label}/audio/{filename}"] = asset
        candidate_bytes = encode(after)
        before_log, before_exit = validate(before["id"], source_bytes, assets)
        after_log, after_exit = validate(before["id"], candidate_bytes, assets)
        outputs[f"{label}/source-before.json"] = source_bytes
        outputs[f"{label}/{before['id']}.json"] = candidate_bytes
        outputs[f"{label}/validator-before.log"] = before_log
        outputs[f"{label}/validator-after.log"] = after_log
        evidence["scenes"].append({"label":label,"source_path":entries[0]["source_path"],"source_sha256":digest(source_bytes),"candidate_sha256":digest(candidate_bytes),"question_id":question_id,"entries":[{"id":x["id"],"field":x["field"],"phrasing_index":x["phrasing_index"],"text":x["text"],"voice":x["voice"],"audio_sha256":x["audio_sha256"],"audio_bytes":x["audio_bytes"],"source_field_id":x["source_field_id"]} for x in entries],"validator_before_exit":before_exit,"validator_after_exit":after_exit,"validator_before_log_sha256":digest(before_log),"validator_after_log_sha256":digest(after_log)})
        # Exactly undo the permitted fields, including absent IDs, and compare full JSON.
        restored = copy.deepcopy(after)
        target = next(q for q in restored["questions"] if q["id"] == question_id)
        original = next(q for q in before["questions"] if q["id"] == question_id)
        for entry in entries:
            if entry["field"] == "response":
                target["response"] = copy.deepcopy(original["response"])
            else:
                target["phrasings"][entry["phrasing_index"]] = copy.deepcopy(original["phrasings"][entry["phrasing_index"]])
        require(restored == before, f"{label}: unexpected other changes")
    outputs["evidence.json"] = encode(evidence)
    return outputs


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--create", action="store_true")
    args = parser.parse_args()
    outputs = build()
    if args.create:
        require(all(not (HERE / name).exists() for name in outputs), "existing output: refusing to overwrite")
        for name, data in outputs.items():
            target = HERE / name
            target.parent.mkdir(parents=True, exist_ok=True)
            with target.open("xb") as f:
                f.write(data)
    else:
        for name, data in outputs.items():
            require((HERE / name).read_bytes() == data, f"{name}: differs from rebuilt bytes")
    print("OK: four dry-byte links; two source versions and unchanged unrelated fields; validator logs reproduced")


if __name__ == "__main__":
    main()
