import fs from 'node:fs';
import assert from 'node:assert/strict';
const catalog=JSON.parse(fs.readFileSync('Tuji/Resources/i18n/Localizable.xcstrings','utf8'));
const label='\u5834\u9762\u4e3b\u7ba1',ask='\u4e3b\u7ba1\u8aaa\u4e86\u4ec0\u9ebc\uff1f';
const expected={
 [label]:{'zh-Hant':'\u4e3b\u7ba1','zh-Hans':'\u4e3b\u7ba1',en:'Manager',ja:'\u4e0a\u53f8'},
 [ask]:{'zh-Hant':ask,'zh-Hans':'\u4e3b\u7ba1\u8bf4\u4e86\u4ec0\u4e48\uff1f',en:'What did the manager say?',ja:'\u4e0a\u53f8\u306f\u4f55\u3068\u8a00\u3044\u307e\u3057\u305f\u304b\uff1f'},
};
for(const [key,langs] of Object.entries(expected))for(const [lang,value] of Object.entries(langs))
 assert.equal(catalog.strings[key]?.localizations?.[lang]?.stringUnit?.value,value,`${key}: ${lang}`);
console.log('ok: manager speaker label and listening prompt in four languages');
