import fs from 'node:fs';
import assert from 'node:assert/strict';
const catalog=JSON.parse(fs.readFileSync('Tuji/Resources/i18n/Localizable.xcstrings','utf8'));
const label='場面導師',ask='導師說了什麼？';
const expected={
 [label]:{'zh-Hant':'導師','zh-Hans':'导师',en:'Tutor',ja:'チューター'},
 [ask]:{'zh-Hant':ask,'zh-Hans':'导师说了什么？',en:'What did the tutor say?',ja:'チューターは何と言いましたか？'},
};
for(const [key,langs] of Object.entries(expected))for(const [lang,value] of Object.entries(langs))
 assert.equal(catalog.strings[key]?.localizations?.[lang]?.stringUnit?.value,value,`${key}: ${lang}`);
console.log('ok: tutor speaker label and listening prompt in four languages');
