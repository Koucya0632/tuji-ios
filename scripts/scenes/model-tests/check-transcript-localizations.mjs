import fs from 'node:fs';
import assert from 'node:assert/strict';
const catalog = JSON.parse(fs.readFileSync('Tuji/Resources/i18n/Localizable.xcstrings', 'utf8'));
const japanese = '\u986f\u793a\u65e5\u6587', english = '\u986f\u793a\u82f1\u6587';
const expected = {
  [japanese]: { 'zh-Hant': japanese, 'zh-Hans': '\u663e\u793a\u65e5\u6587', en: 'Show the Japanese', ja: '\u65e5\u672c\u8a9e\u3092\u8868\u793a' },
  [english]: { 'zh-Hant': english, 'zh-Hans': '\u663e\u793a\u82f1\u6587', en: 'Show English', ja: '\u82f1\u8a9e\u3092\u8868\u793a' },
};
for (const [key, translations] of Object.entries(expected)) {
  for (const [locale, value] of Object.entries(translations)) {
    assert.equal(catalog.strings[key]?.localizations?.[locale]?.stringUnit?.value, value, `${key} ${locale}`);
  }
}
console.log('ok: transcript labels in all four interface languages');
