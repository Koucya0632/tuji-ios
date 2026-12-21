import fs from 'node:fs';
import assert from 'node:assert/strict';
const catalog=JSON.parse(fs.readFileSync('Tuji/Resources/i18n/Localizable.xcstrings','utf8'));
const name='\u6551\u751f\u54e1', ask='\u6551\u751f\u54e1\u8aaa\u4e86\u4ec0\u9ebc\uff1f';
const expected={
 [name]:{'zh-Hant':name,'zh-Hans':'\u6551\u751f\u5458',en:'Lifeguard',ja:'\u30e9\u30a4\u30d5\u30ac\u30fc\u30c9'},
 [ask]:{'zh-Hant':ask,'zh-Hans':'\u6551\u751f\u5458\u8bf4\u4e86\u4ec0\u4e48\uff1f',en:'What did the lifeguard say?',ja:'\u30e9\u30a4\u30d5\u30ac\u30fc\u30c9\u306f\u4f55\u3068\u8a00\u3044\u307e\u3057\u305f\u304b\uff1f'},
};
for(const [key,langs] of Object.entries(expected))for(const [lang,value] of Object.entries(langs))
 assert.equal(catalog.strings[key]?.localizations?.[lang]?.stringUnit?.value,value,`${key}: ${lang}`);
console.log('ok: lifeguard label and listening prompt in all four interface languages');
