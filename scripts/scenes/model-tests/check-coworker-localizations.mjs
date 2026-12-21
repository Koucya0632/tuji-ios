import fs from 'node:fs';
import assert from 'node:assert/strict';
const catalog=JSON.parse(fs.readFileSync('Tuji/Resources/i18n/Localizable.xcstrings','utf8'));
const label='場面同事',ask='同事說了什麼？';
const expected={
 [label]:{'zh-Hant':'同事','zh-Hans':'同事',en:'Coworker',ja:'同僚'},
 [ask]:{'zh-Hant':ask,'zh-Hans':'同事说了什么？',en:'What did the coworker say?',ja:'同僚は何と言いましたか？'},
};
for(const [key,langs] of Object.entries(expected))for(const [lang,value] of Object.entries(langs))
 assert.equal(catalog.strings[key]?.localizations?.[lang]?.stringUnit?.value,value,`${key}: ${lang}`);
console.log('ok: coworker speaker label and listening prompt in four languages');
