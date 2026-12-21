import assert from 'node:assert/strict';
import fs from 'node:fs';
const strings = JSON.parse(fs.readFileSync('Tuji/Resources/i18n/Localizable.xcstrings', 'utf8')).strings;
const expected = {
  '場面老師': {'zh-Hant':'老師','zh-Hans':'老师',en:'Teacher',ja:'先生'},
  '老師說了什麼？': {'zh-Hant':'老師說了什麼？','zh-Hans':'老师说了什么？',en:'What did the teacher say?',ja:'先生は何と言いましたか？'},
  '場面前輩': {'zh-Hant':'前輩','zh-Hans':'前辈',en:'Senior colleague',ja:'先輩'},
  '前輩說了什麼？': {'zh-Hant':'前輩說了什麼？','zh-Hans':'前辈说了什么？',en:'What did the senior colleague say?',ja:'先輩は何と言いましたか？'},
  '場面司機': {'zh-Hant':'司機','zh-Hans':'司机',en:'Driver',ja:'運転手'},
  '司機說了什麼？': {'zh-Hant':'司機說了什麼？','zh-Hans':'司机说了什么？',en:'What did the driver say?',ja:'運転手は何と言いましたか？'},
  '場面車內廣播': {'zh-Hant':'車內廣播','zh-Hans':'车内广播',en:'Onboard announcement',ja:'車内アナウンス'},
  '車內廣播說了什麼？': {'zh-Hant':'車內廣播說了什麼？','zh-Hans':'车内广播说了什么？',en:'What did the onboard announcement say?',ja:'車内アナウンスは何と言いましたか？'},
};
for (const [key, translations] of Object.entries(expected)) for (const [lang, value] of Object.entries(translations)) assert.equal(strings[key].localizations[lang].stringUnit.value, value);
console.log('ok: distinct driver and onboard announcement labels and prompts in four languages');
