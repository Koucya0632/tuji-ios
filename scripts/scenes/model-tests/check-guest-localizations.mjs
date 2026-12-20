import fs from 'node:fs';
import assert from 'node:assert/strict';
const catalog=JSON.parse(fs.readFileSync('Tuji/Resources/i18n/Localizable.xcstrings','utf8'));
const label='場面房客',ask='房客說了什麼？';
const expected={
 [label]:{'zh-Hant':'房客','zh-Hans':'房客',en:'Guest',ja:'宿泊客'},
 [ask]:{'zh-Hant':ask,'zh-Hans':'房客说了什么？',en:'What did the guest say?',ja:'宿泊客は何と言いましたか？'},
};
for(const [key,langs] of Object.entries(expected))for(const [lang,value] of Object.entries(langs))
 assert.equal(catalog.strings[key]?.localizations?.[lang]?.stringUnit?.value,value,`${key}: ${lang}`);
console.log('ok: guest speaker label and listening prompt in four languages');
