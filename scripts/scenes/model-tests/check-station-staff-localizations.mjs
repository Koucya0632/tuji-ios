import fs from 'node:fs';
import assert from 'node:assert/strict';
const catalog=JSON.parse(fs.readFileSync('Tuji/Resources/i18n/Localizable.xcstrings','utf8'));
const label='場面站務員',ask='站務員說了什麼？';
const expected={
 [label]:{'zh-Hant':'站務員','zh-Hans':'站务员',en:'Station staff',ja:'駅係員'},
 [ask]:{'zh-Hant':ask,'zh-Hans':'站务员说了什么？',en:'What did the station staff say?',ja:'駅係員は何と言いましたか？'},
};
for(const [key,langs] of Object.entries(expected))for(const [lang,value] of Object.entries(langs))
 assert.equal(catalog.strings[key]?.localizations?.[lang]?.stringUnit?.value,value,`${key}: ${lang}`);
console.log('ok: station staff speaker label and listening prompt in four languages');
