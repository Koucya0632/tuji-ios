#!/usr/bin/env python3
"""Build a review-only candidate; never overwrite the working scene."""
import copy
import hashlib
import html
import json
from pathlib import Path
import shutil
import subprocess
import tempfile

HERE = Path(__file__).resolve().parent
PARENT = HERE.parent
ROOT = HERE.parents[3]
SCENE_SHA = "aa2739e492f83eb2adb873d87d5ef93e14de2d8bd2ded6a0675f10bba1ada1e8"
SIDECAR_SHA = "e85f45bad7213ff99a421a0b7941087f57387924c9736abae3650d6691d628ab"
RECEIPT_SHA = "1295bbd3bafc52f40efa287b2f19369e398ec6fda2d72b2e422ff3c6d17331f6"
VALIDATOR_SHA = "02ad8966564292f6b92490cfb8db82a376da37139051d37702125e1b9fcefab6"
QID = "ward-office-move-in.move-02"


def digest(data):
    return hashlib.sha256(data).hexdigest()


def checked(path, wanted):
    data = path.read_bytes()
    if digest(data) != wanted:
        raise RuntimeError(f"source changed: {path}")
    return data


def main():
    before_bytes = checked(PARENT / "scene-working.json", SCENE_SHA)
    sidecar = json.loads(checked(PARENT / "review-sidecar.json", SIDECAR_SHA))
    receipt_path = ROOT / "scenes/drafts/portable-review-receipts-2026-12-17" / f"{RECEIPT_SHA}.json"
    receipt = json.loads(checked(receipt_path, RECEIPT_SHA))
    validator = PARENT / "reviewed-address-action-2026-12-22/validator-e2272e6.mjs"
    checked(validator, VALIDATOR_SHA)
    before = json.loads(before_bytes)
    question = next(q for q in before["questions"] if q["id"] == QID)
    source = next(q for q in sidecar["questions"] if q["id"] == QID)
    if before["schemaVersion"] != 4 or question.get("wordReveal") is not None or question.get("beforeQuestion") is not None or question["wordIds"] != ["residence-card"]:
        raise RuntimeError("unexpected existing question state")
    if source["receipt"]["status"] != "可採用" or source["receipt"] not in receipt["entries"]:
        raise RuntimeError("matching review receipt unavailable")
    languages = ("zh-Hant", "zh-Hans", "en")
    for lang in languages:
        if question["goal"][lang] != source["context"][lang]["before"]:
            raise RuntimeError(f"context differs: {lang}")
        if [(choice["id"], choice["text"][lang]) for choice in question["choices"]] != [(choice["id"], choice["text"]) for choice in source["context"][lang]["choices"]]:
            raise RuntimeError(f"choices differ: {lang}")
    answers = [c for c in question["choices"] if c["correct"]]
    if len(answers) != 1 or answers[0]["id"] != "a" or "在留卡" not in answers[0]["text"]["zh-Hant"]:
        raise RuntimeError("expected answer not established")
    after = copy.deepcopy(before)
    updated = next(q for q in after["questions"] if q["id"] == QID)
    updated["wordReveal"] = "afterResolution"
    updated["beforeQuestion"] = copy.deepcopy(question["goal"])
    restored = copy.deepcopy(after)
    reverted = next(q for q in restored["questions"] if q["id"] == QID)
    del reverted["wordReveal"]
    del reverted["beforeQuestion"]
    if restored != before:
        raise RuntimeError("unintended change")
    output = HERE / "results"
    if output.exists():
        raise RuntimeError("results already exist; refusing to overwrite")
    audio = {p.name: digest(p.read_bytes()) for p in sorted((PARENT / "audio").iterdir()) if p.is_file()}
    if len(audio) != 46:
        raise RuntimeError("audio inventory changed; re-evaluate")
    with tempfile.TemporaryDirectory(prefix="tuji-move02-", dir=HERE) as tmp:
        tmp = Path(tmp)
        (tmp / "scene-before.json").write_bytes(before_bytes)
        (tmp / "scene-candidate.json").write_text(json.dumps(after, ensure_ascii=False, indent=2) + "\n")
        logs = {}
        for label, data in (("before", before), ("candidate", after)):
            with tempfile.TemporaryDirectory(prefix="scene-validator-") as validate:
                validate = Path(validate)
                (validate / "ward-office-move-in.json").write_text(json.dumps(data, ensure_ascii=False, indent=2) + "\n")
                shutil.copytree(PARENT / "audio", validate / "audio")
                result = subprocess.run(["node", str(validator), "--dir", str(validate), "--allow-schema4"], text=True, capture_output=True)
                log = f"exit {result.returncode}\n" + result.stdout + result.stderr
                (tmp / f"validator-{label}.log").write_text(log)
                logs[label] = {"exit": result.returncode, "sha256": digest(log.encode()), "lines": len(log.splitlines())}
        evidence = {"status": "candidate_not_adopted_not_publishable", "question_id": QID, "source_scene_sha256": SCENE_SHA,
                    "source_sidecar_sha256": SIDECAR_SHA, "receipt_sha256": RECEIPT_SHA, "review_receipt": source["receipt"],
                    "validator_sha256": VALIDATOR_SHA, "candidate_sha256": digest((tmp / "scene-candidate.json").read_bytes()),
                    "added_fields": {"wordReveal": "afterResolution", "beforeQuestion": updated["beforeQuestion"]},
                    "audio_sha256": audio, "validator": logs}
        (tmp / "evidence.json").write_text(json.dumps(evidence, ensure_ascii=False, indent=2) + "\n")
        blocks = []
        for lang in languages:
            c = source["context"][lang]
            choices = "".join(f"<li>{html.escape(x['text'])}</li>" for x in c["choices"])
            blocks.append(f'<section lang="{lang}"><h2>{html.escape(lang)}</h2><p>{html.escape(c["before"])}</p><ol>{choices}</ol></section>')
        page = '<!doctype html><html lang="zh-Hant"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>區役所在留卡題：答前保護候選</title><style>body{font:16px/1.6 system-ui;max-width:55rem;margin:auto;padding:1rem}section{border:1px solid #888;padding:1rem;margin:1rem 0}</style><h1>區役所在留卡題：答前保護候選</h1><p>此頁含答案，僅供審稿。建議將關聯詞條延後至答對後呈現；題前保留原已審的中性場景文字。新增前提確認步驟的實際操作及讀屏尚未驗證。本候選未採用、不可發布，原音不變。</p>' + "".join(blocks) + '</html>'
        (tmp / "review.html").write_text(page)
        tmp.rename(output)
    print(json.dumps({"candidate_sha256": evidence["candidate_sha256"], "validator": logs, "audio_count": len(audio)}, ensure_ascii=False))


if __name__ == "__main__":
    main()
