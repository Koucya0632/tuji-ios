import fs from 'node:fs';
import assert from 'node:assert/strict';
const catalog=JSON.parse(fs.readFileSync('Tuji/Resources/i18n/Localizable.xcstrings','utf8'));
const label='場面領班',ask='領班說了什麼？';
const expected={
 [label]:{'zh-Hant':'領班','zh-Hans':'领班',en:'Supervisor',ja:'スーパーバイザー'},
 [ask]:{'zh-Hant':ask,'zh-Hans':'领班说了什么？',en:'What did the supervisor say?',ja:'スーパーバイザーは何と言いましたか？'},
};
for(const [key,langs] of Object.entries(expected))for(const [lang,value] of Object.entries(langs))
 assert.equal(catalog.strings[key]?.localizations?.[lang]?.stringUnit?.value,value,`${key}: ${lang}`);
console.log('ok: supervisor speaker label and listening prompt in four languages');
