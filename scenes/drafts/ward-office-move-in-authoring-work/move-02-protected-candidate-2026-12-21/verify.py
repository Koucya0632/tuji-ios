#!/usr/bin/env python3
"""Recheck candidate and fixed sources, without touching the working scene or playing audio."""
import argparse
import copy
import hashlib
from html.parser import HTMLParser
import json
from pathlib import Path
import shutil
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
PARENT = HERE.parent
ROOT = HERE.parents[3]
RESULTS = HERE / "results"
QID = "ward-office-move-in.move-02"


def sha(path):
    return hashlib.sha256(path.read_bytes()).hexdigest()


def need(condition, message):
    if not condition:
        raise RuntimeError(message)


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--candidate", type=Path, default=RESULTS / "scene-candidate.json")
    args = parser.parse_args()
    evidence = json.loads((RESULTS / "evidence.json").read_text())
    before_path = RESULTS / "scene-before.json"
    sidecar_path = PARENT / "review-sidecar.json"
    receipt_path = ROOT / "scenes/drafts/portable-review-receipts-2026-12-17" / f"{evidence['receipt_sha256']}.json"
    validator = PARENT / "reviewed-address-action-2026-12-22/validator-e2272e6.mjs"
    for path, wanted in [(before_path, evidence["source_scene_sha256"]), (PARENT / "scene-working.json", evidence["source_scene_sha256"]),
                         (sidecar_path, evidence["source_sidecar_sha256"]), (receipt_path, evidence["receipt_sha256"]),
                         (validator, evidence["validator_sha256"]), (args.candidate, evidence["candidate_sha256"])]:
        need(sha(path) == wanted, f"changed: {path}")
    before, candidate = json.loads(before_path.read_bytes()), json.loads(args.candidate.read_bytes())
    side = next(q for q in json.loads(sidecar_path.read_bytes())["questions"] if q["id"] == QID)
    old = next(q for q in before["questions"] if q["id"] == QID)
    new = next(q for q in candidate["questions"] if q["id"] == QID)
    need(side["receipt"] in json.loads(receipt_path.read_bytes())["entries"] and side["receipt"]["status"] == "可採用", "receipt")
    need(new["wordReveal"] == "afterResolution" and new["wordIds"] == ["residence-card"] and new["beforeQuestion"] == old["goal"], "protected fields")
    for lang in ("zh-Hant", "zh-Hans", "en"):
        need(new["beforeQuestion"][lang] == side["context"][lang]["before"], f"context {lang}")
        need([(c["id"], c["text"][lang]) for c in new["choices"]] == [(c["id"], c["text"]) for c in side["context"][lang]["choices"]], f"choices {lang}")
    need([c["id"] for c in new["choices"] if c["correct"]] == ["a"], "correct choice")
    restored = copy.deepcopy(candidate)
    q = next(q for q in restored["questions"] if q["id"] == QID)
    del q["wordReveal"]
    del q["beforeQuestion"]
    need(restored == before, "unrelated scene change")
    need(len(evidence["audio_sha256"]) == 46, "audio inventory")
    for name, wanted in evidence["audio_sha256"].items():
        need(sha(PARENT / "audio" / name) == wanted, f"audio {name}")
    for label, data in (("before", before), ("candidate", candidate)):
        with tempfile.TemporaryDirectory(prefix="scene-verify-") as temp:
            temp = Path(temp)
            (temp / "ward-office-move-in.json").write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n")
            shutil.copytree(PARENT / "audio", temp / "audio")
            result = subprocess.run(["node", str(validator), "--dir", str(temp), "--allow-schema4"], text=True, capture_output=True)
            log = f"exit {result.returncode}\n" + result.stdout + result.stderr
            need(result.returncode == 1 and hashlib.sha256(log.encode()).hexdigest() == evidence["validator"][label]["sha256"], f"validator {label}")
    class Page(HTMLParser):
        def __init__(self):
            super().__init__()
            self.languages = []
            self.forbidden = False
        def handle_starttag(self, tag, attrs):
            if tag in {"audio", "script", "img"}:
                self.forbidden = True
            if tag == "section":
                self.languages.append(dict(attrs).get("lang"))
    page = Page()
    page.feed((RESULTS / "review.html").read_text())
    need(not page.forbidden and page.languages == ["zh-Hant", "zh-Hans", "en"], "review page structure")
    print("PASS source, receipt, reversible diff, 46 audio hashes, both failing validators and static review structure; not publication approval")


if __name__ == "__main__":
    main()
