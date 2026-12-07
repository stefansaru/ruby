/// The language the game speaks now, and the list of those it can speak.
///
/// ONE LANGUAGE AT A TIME is a property of the whole app, so the active
/// wording is one value here ([words]) and not a parameter: every sentence
/// function would otherwise carry it through every caller for no gain
/// (docs/Architecture.md, 2026-12-01). The app sets it through
/// `Progress.setLanguage`; a test gets English (UK) back whenever it calls
/// `Progress.init`, or by calling [setLanguage] itself.
library;

import 'de/de.dart';
import 'en/en_gb.dart';
import 'en/en_us.dart';
import 'es/es.dart';
import 'fr/fr.dart';
import 'it/it.dart';
import 'language.dart';
import 'pl/pl.dart';
import 'pt/pt_br.dart';
import 'pt/pt_pt.dart';
import 'ro/ro.dart';
import 'words.dart';

export 'language.dart';
export 'marks.dart';
export 'words.dart';

/// The wording of every language, written or not. A language under way is
/// in this list from the start (its file is a stub until its translator
/// fills it), so adding one changes no shared file.
const Map<Language, Wording> wordings = <Language, Wording>{
  Language.enGb: WordingEnGb(),
  Language.enUs: WordingEnUs(),
  Language.fr: WordingFr(),
  Language.de: WordingDe(),
  Language.it: WordingIt(),
  Language.pl: WordingPl(),
  Language.ptBr: WordingPtBr(),
  Language.ptPt: WordingPtPt(),
  Language.ro: WordingRo(),
  Language.es: WordingEs(),
};

/// The languages the menu offers: the ones that are complete
/// ([Wording.ready]), in the order of [Language]. APP-L10N-002: a language
/// is offered only when everything in it is there.
List<Language> get availableLanguages => <Language>[
  for (final l in Language.values)
    if (_extra.containsKey(l) || wordings[l]!.ready) l,
];

/// The wording of [language].
Wording wordingOf(Language language) => _extra[language] ?? wordings[language]!;

/// English (UK): the language the cases are written in, the one the tests
/// read, and the one the books are printed in.
const Wording english = WordingEnGb();

Wording _words = english;
final Map<Language, Wording> _extra = <Language, Wording>{};

/// The wording in use. Every sentence the game shows comes from it.
Wording get words => _words;

/// The language in use.
Language get activeLanguage => _words.language;

/// Makes [language] the one in use.
void setLanguage(Language language) => _words = wordingOf(language);

/// For tests only: lets [wording] stand in for its language, complete or
/// not, until [dropTestWordings]. This is how a language under way is
/// looked at before it is offered, and how the tests' marked language
/// (test/support/marked_wording.dart) takes the place of a real one.
void useTestWording(Wording wording) {
  _extra[wording.language] = wording;
  _words = wording;
}

/// Undoes [useTestWording] and goes back to English (UK).
void dropTestWordings() {
  _extra.clear();
  _words = english;
}

/// Runs [body] with [wording] in use and puts the one before back: for
/// what is always told in one language, like the printed books.
T withWording<T>(Wording wording, T Function() body) {
  final before = _words;
  _words = wording;
  try {
    return body();
  } finally {
    _words = before;
  }
}
