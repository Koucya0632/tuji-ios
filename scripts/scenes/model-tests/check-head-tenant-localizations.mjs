import fs from 'node:fs';
import assert from 'node:assert/strict';
const catalog=JSON.parse(fs.readFileSync('Tuji/Resources/i18n/Localizable.xcstrings','utf8'));
const label='場面主租客',ask='主租客說了什麼？';
const expected={
 [label]:{'zh-Hant':'主租客','zh-Hans':'主租客',en:'Head tenant',ja:'主たる借主'},
 [ask]:{'zh-Hant':ask,'zh-Hans':'主租客说了什么？',en:'What did the head tenant say?',ja:'主たる借主は何と言いましたか？'},
};
for(const [key,langs] of Object.entries(expected))for(const [lang,value] of Object.entries(langs))
 assert.equal(catalog.strings[key]?.localizations?.[lang]?.stringUnit?.value,value,`${key}: ${lang}`);
console.log('ok: head tenant speaker label and listening prompt in four languages');
