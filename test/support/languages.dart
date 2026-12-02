// Which languages the tests of test/lang/ run for, and how they put one in
// use. Written once: a translator registers nothing here.
import 'dart:io';

import 'package:ruby/engine/lang/lang.dart';

/// The language named by the environment variable RUBY_LANG ("fr",
/// "pt-BR"), or null. It is how a language that is not offered yet
/// (`ready` is false) is tested and looked at while it is being written:
///
///     RUBY_LANG=fr flutter test test/lang
Language? get languageUnderWay =>
    Language.byCode(Platform.environment['RUBY_LANG']);

/// The languages to test: every one the game offers, and the one under
/// way.
List<Language> languagesToTest() => <Language>[
  for (final l in Language.values)
    if (wordings[l]!.ready || l == languageUnderWay) l,
];

/// Puts [language] in use, offered or not, and returns its wording. The
/// caller puts English back with [dropTestWordings] (a `tearDown`).
Wording speak(Language language) {
  final wording = wordings[language]!;
  useTestWording(wording);
  return wording;
}

/// True for a flavour of English: its words are English on purpose.
bool isEnglish(Language language) => language.languageCode == 'en';
