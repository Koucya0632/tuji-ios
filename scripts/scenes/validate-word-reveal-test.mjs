import assert from "node:assert/strict";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { spawnSync } from "node:child_process";
const root = "Tuji/Resources/Scenes";
const file = fs.readdirSync(root).find(x => x.endsWith(".json") && x !== "index.json");
const fixture = JSON.parse(fs.readFileSync(path.join(root, file), "utf8"));
const dir = fs.mkdtempSync(path.join(os.tmpdir(), "tuji-word-reveal-"));
try {
  const run = (version, value, allow = false, screen = false) => {
    const scene = structuredClone(fixture);
    scene.schemaVersion = version;
    if (value !== undefined) scene.questions[0].wordReveal = value;
    if (screen) { scene.questions[0].kind = "screen"; delete scene.questions[0].beforeQuestion; }
    fs.writeFileSync(path.join(dir, `${scene.id}.json`), JSON.stringify(scene));
    return spawnSync(process.execPath, ["scripts/scenes/validate-scenes.mjs", "--format-only", "--dir", dir, ...(allow ? ["--allow-schema4"] : [])], { encoding: "utf8" });
  };
  assert.equal(run(3, undefined).status, 0);
  assert.equal(run(3, null).status, 0);
  assert.equal(run(4, "afterResolution", true).status, 0);
  assert.equal(run(4, "afterResolution").status, 1);
  for (const version of [3, 5]) assert.match(run(version, "afterResolution", true).stdout, /wordReveal requires schema 4/);
  assert.match(run(4, "afterResolution", true, true).stdout, /protected screen requires beforeQuestion/);
  for (const value of ["unknown", "", 1, false, {}, []]) {
    const result = run(4, value, true);
    assert.equal(result.status, 1);
    assert.match(result.stdout, /wordReveal/);
  }
  console.log("ok: wordReveal schema gate, null, known and invalid values");
} finally { fs.rmSync(dir, { recursive: true, force: true }); }
