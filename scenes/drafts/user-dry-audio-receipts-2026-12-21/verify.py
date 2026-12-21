#!/usr/bin/env python3
"""Read-only reconciliation; optional first creation of the receipt file."""
from collections import Counter
from pathlib import Path
import argparse
import hashlib
import json
import re

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]


def require(condition, message):
    if not condition:
        raise ValueError(message)


def pairs(values):
    result = {}
    for key, value in values:
        require(key not in result, f"duplicate JSON key: {key}")
        result[key] = value
    return result


def load(path):
    return json.loads(path.read_text(encoding="utf-8"), object_pairs_hook=pairs)


def sha(path):
    digest = hashlib.sha256()
    with path.open("rb") as f:
        for block in iter(lambda: f.read(1024 * 1024), b""):
            digest.update(block)
    return digest.hexdigest()


def pinned_source(relative, expected):
    current = ROOT / relative
    if current.is_file() and sha(current) == expected:
        return current
    # The accepted bank candidate retains the byte-identical historical input.
    # Only this exact old path and hash may resolve to that snapshot.
    if (relative == "scenes/drafts/bank-account-opening-authoring-work/scene-working.json"
            and expected == "6cd04553e489718651292c9cf739e1987eafdd9658adc02bffadf50fbb7d2b55"):
        historical = ROOT / "scenes/drafts/accepted-unmixed-dry-integration-2026-12-21/bank/source-before.json"
        require(historical.is_file() and sha(historical) == expected, "bank historical snapshot missing or changed")
        print("using pinned historical bank snapshot; current working scene is not validated by this fallback")
        return historical
    if (relative == "scenes/drafts/au-share-house-inspection-authoring-work/scene-working.json"
            and expected == "5c9bfdc2675ebccd72e7756c734b34540294aa2a84e7771982b1c50384ccdf4a"):
        historical = ROOT / "scenes/drafts/au-share-house-inspection-authoring-work/reviewed-speaker-integrated-2026-12-21/scene-before.json"
        require(historical.is_file() and sha(historical) == expected, "share-house historical snapshot missing or changed")
        print("using pinned historical share-house snapshot; current working scene is not validated by this fallback")
        return historical
    if (relative == "scenes/drafts/clinic-reception-authoring-work/scene-working.json"
            and expected == "eaa4eb6fdc44982a309766a00d6e1c7cd1952dbb7d2e4c2b2ab4f1e6c921ff42"):
        historical = ROOT / "scenes/drafts/clinic-reception-authoring-work/reviewed-roles-metadata-integrated-2026-12-21/scene-before.json"
        require(historical.is_file() and sha(historical) == expected, "clinic historical snapshot missing or changed")
        print("using pinned historical clinic snapshot; current working scene is not validated by this fallback")
        return historical
    if (relative == "scenes/drafts/au-onboarding-paperwork-authoring-work/scene-working.json"
            and expected == "3340f10d6974f53a69993eea4d8ff70a47b6707c77184c2a00d217a4a9a66ca6"):
        historical = ROOT / "scenes/drafts/au-onboarding-paperwork-authoring-work/reviewed-manager-integrated-2026-12-21/scene-before.json"
        require(historical.is_file() and sha(historical) == expected, "onboarding historical snapshot missing or changed")
        print("using pinned historical onboarding snapshot; current working scene is not validated by this fallback")
        return historical
    if (relative == "scenes/drafts/au-gp-reception-authoring-work/scene-working.json"
            and expected == "10dfcc559e6ecb6ad1379da4d436440b797392ff11c36e8ac1eb0c7fc63d7edc"):
        historical = ROOT / "scenes/drafts/au-gp-reception-authoring-work/reviewed-delay-doctor-word-2026-12-22/scene-before.json"
        require(historical.is_file() and sha(historical) == expected, "GP historical snapshot missing or changed")
        print("using pinned historical GP snapshot; current working scene is not validated by this fallback")
        return historical
    raise ValueError(f"source missing or changed: {relative}")


def checked_bundle(export_name, page_name, prep_name, expected_count, expected_mixes):
    export_path = HERE / export_name
    page = ROOT / "scenes" / "drafts" / page_name
    prep = ROOT / "scenes" / "drafts" / prep_name
    manifest_path = page / "manifest.json"
    jobs_path = prep / "jobs.json"
    journal_path = prep / "results" / "journal.jsonl"
    export = load(export_path)
    manifest = load(manifest_path)
    jobs = load(jobs_path)
    journal = [json.loads(line, object_pairs_hook=pairs) for line in journal_path.read_text().splitlines()]
    require(export.get("schema") == 1 and export.get("page") == manifest.get("version"), f"{page_name}: page/schema mismatch")
    require(export.get("manifest_sha256") == sha(manifest_path), f"{page_name}: manifest hash mismatch")
    require(export.get("storage_state") == "unsaved_draft", f"{page_name}: unexpected storage state")
    require(manifest.get("jobs_sha256") == sha(jobs_path), f"{page_name}: jobs hash mismatch")
    require(manifest.get("journal_sha256") == sha(journal_path), f"{page_name}: journal hash mismatch")
    app_text = (page / "app.js").read_text()
    match = re.search(r"^const ITEMS=(.*);$", app_text, re.M)
    require(match is not None and json.loads(match.group(1), object_pairs_hook=pairs) == manifest["items"], f"{page_name}: page items mismatch")
    require(f"const MANIFEST='{sha(manifest_path)}'" in app_text, f"{page_name}: page manifest mismatch")
    require("if(!valid())return" in app_text and "stateForExport()" in app_text, f"{page_name}: export contract mismatch")
    require("c.select.value==='pass'&&!verified.has(ITEMS[i].id)" in app_text, f"{page_name}: pass verification contract mismatch")
    storage_text = (page / "storage.js").read_text()
    require("stateForExport()" in storage_text and "'unsaved_draft'" in storage_text, f"{page_name}: draft export contract mismatch")
    user_items, fixed_items, work_items = export["items"], manifest["items"], jobs["jobs"]
    for label, items, field in (("export", user_items, "id"), ("manifest", fixed_items, "id"), ("jobs", work_items, "draft_id")):
        require(len(items) == expected_count, f"{page_name}: {label} count")
        counts = Counter(x[field] for x in items)
        require(all(n == 1 for n in counts.values()), f"{page_name}: duplicate {label} IDs")
    work = {j["draft_id"]: j for j in work_items}
    user = {i["id"]: i for i in user_items}
    fixed_ids = {i["id"] for i in fixed_items}
    require(set(user) == fixed_ids == set(work), f"{page_name}: missing/extra IDs")
    successes = [x for x in journal if x.get("status") == "success"]
    for status in ("started", "completed"):
        matching = [x for x in journal if x.get("status") == status]
        require(len(matching) == 1 and matching[0].get("manifest_sha256") == sha(jobs_path), f"{page_name}: journal {status} binding")
    require(len(successes) == expected_count, f"{page_name}: journal success count")
    require(Counter(x["draft_id"] for x in successes) == Counter(fixed_ids), f"{page_name}: journal IDs")
    success = {x["draft_id"]: x for x in successes}
    rows = []
    for fixed in fixed_items:
        item = user[fixed["id"]]
        job = work[fixed["id"]]
        record = success[fixed["id"]]
        require(set(item) == set(fixed) | {"decision", "note"}, f"{item['id']}: export keys")
        require({k: item[k] for k in fixed} == fixed, f"{item['id']}: export vs manifest")
        require(item["decision"] == "pass" and item["note"] == "", f"{item['id']}: decision or note")
        for field in ("scene_id", "question_id", "text", "source_sha256", "locale", "requested_rate", "requires_mix"):
            require(fixed[field] == job[field], f"{item['id']}: job {field}")
        require(fixed["voice"] == job["voice_candidate"], f"{item['id']}: job voice")
        for field in ("field", "phrasing_index"):
            if field in fixed:
                require(fixed[field] == job[field], f"{item['id']}: {field}")
        source = pinned_source(job["source_path"], fixed["source_sha256"])
        require(sha(source) == fixed["source_sha256"], f"{item['id']}: source hash")
        scene = load(source)
        require(scene["id"] == job["scene_id"], f"{item['id']}: source scene ID")
        questions = [q for q in scene["questions"] if q["id"] == job["question_id"]]
        require(len(questions) == 1, f"{item['id']}: source question count")
        part = questions[0]["response"] if job.get("field") == "response" else questions[0]["phrasings"][job["phrasing_index"]]
        require(part["text"] == job["text"], f"{item['id']}: source text")
        source_id = part.get("id")
        require(source_id in (None, item["id"]), f"{item['id']}: source phrase ID")
        audio = (page / item["audio_path"]).resolve()
        require(audio.parent == (prep / "results").resolve() and audio.name == item["id"] + ".mp3", f"{item['id']}: audio path")
        require(audio.stat().st_size == item["audio_bytes"] and sha(audio) == item["audio_sha256"], f"{item['id']}: audio bytes")
        expected_record = {"scene_id":item["scene_id"],"question_id":item["question_id"],"draft_id":item["id"],"source_sha256":item["source_sha256"],"text_sha256":hashlib.sha256(item["text"].encode()).hexdigest(),"locale":item["locale"],"voice":item["voice"],"requested_rate":item["requested_rate"],"requires_mix":item["requires_mix"],"output":audio.name,"bytes":item["audio_bytes"],"sha256":item["audio_sha256"]}
        require(all(record.get(k) == v for k, v in expected_record.items()), f"{item['id']}: journal fields")
        rows.append({"id":item["id"],"scene_id":item["scene_id"],"question_id":item["question_id"],"field":job.get("field", "phrasing"),"phrasing_index":job["phrasing_index"],"text":item["text"],"source_path":job["source_path"],"source_sha256":item["source_sha256"],"source_field_id":source_id,"audio_path":str(audio.relative_to(ROOT)),"audio_sha256":item["audio_sha256"],"audio_bytes":item["audio_bytes"],"voice":item["voice"],"locale":item["locale"],"requested_rate":item["requested_rate"],"requires_mix":item["requires_mix"],"decision":"pass","note":item["note"]})
    require(sum(x["requires_mix"] for x in rows) == expected_mixes, f"{page_name}: mix count")
    return {"export_copy":export_name,"export_sha256":sha(export_path),"page":export["page"],"storage_state":export["storage_state"],"manifest_path":str(manifest_path.relative_to(ROOT)),"manifest_sha256":sha(manifest_path),"page_app_sha256":sha(page / "app.js"),"page_storage_sha256":sha(page / "storage.js"),"jobs_path":str(jobs_path.relative_to(ROOT)),"jobs_sha256":sha(jobs_path),"journal_path":str(journal_path.relative_to(ROOT)),"journal_sha256":sha(journal_path),"item_count":len(rows),"requires_mix_count":expected_mixes,"items":rows}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("--write", action="store_true", help="create receipt once; never overwrite")
    args = parser.parse_args()
    evidence = {"status":"user_export_recorded_dry_only_pending_independent_review","scope":"Decisions apply only to the specified dry bytes and source text; not final mix, rights, app or publication approval.","export_origin":"user supplied files; JSON is not digitally signed and does not itself prove playback","bundles":[checked_bundle("five-dry-review-2026-12-20.json", "five-rewrite-dry-review-2026-12-20", "five-rewrite-tts-dry-prep-2026-12-20", 5, 4),checked_bundle("interview-oral-dry-review-2026-12-20.json", "jp-interview-oral-dry-review-2026-12-20", "jp-interview-oral-tts-prep-2026-12-20", 4, 1)]}
    all_items = [item for bundle in evidence["bundles"] for item in bundle["items"]]
    require(len({item["id"] for item in all_items}) == 9, "duplicate IDs across exports")
    require(len({item["audio_sha256"] for item in all_items}) == 9, "duplicate audio hashes across exports")
    encoded = json.dumps(evidence, ensure_ascii=False, indent=2) + "\n"
    target = HERE / "receipt.json"
    if args.write:
        with target.open("x", encoding="utf-8") as f:
            f.write(encoded)
    else:
        require(target.read_text(encoding="utf-8") == encoded, "receipt differs from current evidence")
    print("OK: 9 decisions, fixed manifests, source text/versions and actual bytes; five require later mixes")


if __name__ == "__main__":
    main()
