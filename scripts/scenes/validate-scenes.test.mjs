// node --test "scripts/scenes/*.test.mjs"
//
// Runs the real check on the taxi scene as it is written, with the lines
// changed by the test.

import assert from "node:assert/strict";
import { spawnSync } from "node:child_process";
import fs from "node:fs";
import os from "node:os";
import path from "node:path";
import { afterEach, beforeEach, test } from "node:test";
import { fileURLToPath } from "node:url";

const here = path.dirname(fileURLToPath(import.meta.url));
const taxi = path.resolve(here, "../../scenes/taxi.json");

let dir;
beforeEach(() => {
  dir = fs.mkdtempSync(path.join(os.tmpdir(), "scene-check-test-"));
});
afterEach(() => fs.rmSync(dir, { recursive: true, force: true }));

const driver = { "zh-Hant": "司機", "zh-Hans": "司机", en: "Driver" };
const pay = { "zh-Hant": "付款請用後面的螢幕。", "zh-Hans": "付款请用后面的屏幕。", en: "Please pay on the screen in the back." };

/** What the check prints once `change` has been made to the scene's lines, by id. */
function check(change) {
  const scene = JSON.parse(fs.readFileSync(taxi, "utf8"));
  const lines = Object.fromEntries(scene.questions.flatMap((q) => q.phrasings).map((p) => [p.id, p]));
  for (const line of Object.values(lines)) {
    delete line.meaning;
    delete line.speakerName;
  }
  change(lines);
  fs.writeFileSync(path.join(dir, "taxi.json"), JSON.stringify(scene));
  return spawnSync(process.execPath, [path.join(here, "validate-scenes.mjs"), "--dir", dir], { encoding: "utf8" }).stdout.trim();
}

test("a line may go without a translation and a name", () => {
  assert.equal(check(() => {}), "ok 1 scenes, 7 questions");
});

test("a line may say what it means and who is speaking", () => {
  const said = check((lines) => {
    lines["taxi.payment.p1"].meaning = pay;
    lines["taxi.payment.p2"].meaning = pay;
    // The seat belt reminder is a machine and keeps its own name.
    for (const line of Object.values(lines)) if (line.speaker === "clerk") line.speakerName = driver;
  });
  assert.equal(said, "ok 1 scenes, 7 questions");
});

test("both are written in every language the scene is explained in", () => {
  const { en: _, ...noEnglish } = pay;
  const said = check((lines) => {
    lines["taxi.payment.p1"].meaning = noEnglish;
    lines["taxi.payment.p2"].meaning = pay;
    for (const id of ["p1", "p2", "p3"]) lines[`taxi.receipt.${id}`].speakerName = { ...driver, "zh-Hans": " " };
  });
  assert.deepEqual(said.split("\n"), [
    "taxi.payment.p1: meaning.en missing",
    "taxi.receipt.p1: speakerName.zh-Hans is empty",
    "taxi.receipt.p2: speakerName.zh-Hans is empty",
    "taxi.receipt.p3: speakerName.zh-Hans is empty",
  ]);
});

test("a screen with nothing said over it has nothing to translate", () => {
  const said = check((lines) => {
    for (const id of ["p1", "p2", "p3"]) lines[`taxi.payment.${id}`].meaning = pay;
  });
  assert.equal(said, "taxi.payment.p3: meaning needs a text to translate");
});

test("a line left out of a translated 問句 is caught", () => {
  const said = check((lines) => {
    lines["taxi.payment.p1"].meaning = pay;
  });
  assert.equal(said, "taxi.payment: taxi.payment.p2 has no meaning, but another line does");
});

test("a line left out of a named 問句 is caught", () => {
  const said = check((lines) => {
    lines["taxi.receipt.p1"].speakerName = driver;
    lines["taxi.receipt.p2"].speakerName = driver;
  });
  assert.equal(said, "taxi.receipt: its clerk lines must all have the same speakerName");
});
