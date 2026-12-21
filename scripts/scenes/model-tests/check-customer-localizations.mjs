import fs from 'node:fs';
import assert from 'node:assert/strict';
const catalog=JSON.parse(fs.readFileSync('Tuji/Resources/i18n/Localizable.xcstrings','utf8'));
const label='\u5834\u9762\u9867\u5ba2',ask='\u5ba2\u4eba\u8aaa\u4e86\u4ec0\u9ebc\uff1f';
const expected={
 [label]:{'zh-Hant':'\u5ba2\u4eba','zh-Hans':'\u5ba2\u4eba',en:'Customer',ja:'\u304a\u5ba2\u3055\u3093'},
 [ask]:{'zh-Hant':ask,'zh-Hans':'\u5ba2\u4eba\u8bf4\u4e86\u4ec0\u4e48\uff1f',en:'What did the customer say?',ja:'\u304a\u5ba2\u3055\u3093\u306f\u4f55\u3068\u8a00\u3044\u307e\u3057\u305f\u304b\uff1f'},
};
for(const [key,langs] of Object.entries(expected))for(const [lang,value] of Object.entries(langs))
 assert.equal(catalog.strings[key]?.localizations?.[lang]?.stringUnit?.value,value,`${key}: ${lang}`);
console.log('ok: customer speaker label and listening prompt in four languages');
