/// Romanian: every word of the screens that is not about one case, and
/// the words a lesson's placeholders stand for.
///
/// The player is addressed as "tu".
// dart format off
// ignore_for_file: lines_longer_than_80_chars
library;

import '../../model.dart';
import '../../story.dart';
import '../../tier.dart';
import '../base.dart';
import '../words.dart';
import 'ro_lessons.dart';
import 'ro_names.dart';
import 'ro_statements.dart';

/// The forms of a lesson's `{one}`, `{ones}` and `{Ones}` in the three
/// stories: people (feminine "persoană"), the animals of the cats' story
/// (neuter "animal") and the friends at Christmas (masculine "prieten").
/// The key is what follows the colon in the placeholder; the empty key is
/// the bare word.
const Map<String, (String people, String animals, String friends)> _one =
    <String, (String, String, String)>{
  '': ('persoană', 'animal', 'prieten'),
  'o': ('o persoană', 'un animal', 'un prieten'),
  'osingura': ('o singură persoană', 'un singur animal', 'un singur prieten'),
  'acea': ('acea persoană', 'acel animal', 'acel prieten'),
  'urm': ('următoarea persoană', 'următorul animal', 'următorul prieten'),
  'singura': ('singura persoană', 'singurul animal', 'singurul prieten'),
  'alta': ('alta', 'altul', 'altul'),
  // Whom a statement counts by "he": "{man}" is the bare word.
  'barbat': ('bărbat', 'mascul', 'băiat'),
  'barbatul': ('bărbatul', 'masculul', 'băiatul'),
};

const Map<String, (String people, String animals, String friends)> _ones =
    <String, (String, String, String)>{
  '': ('persoane', 'animale', 'prieteni'),
  'le': ('persoanele', 'animalele', 'prietenii'),
  'celelalte': ('celelalte persoane', 'celelalte animale', 'ceilalți prieteni'),
  'unele': ('unele persoane', 'unele animale', 'unii prieteni'),
  'barbatii': ('bărbații', 'masculii', 'băieții'),
  // "{men}" and "{women}": "bărbați și femei", "masculi și femele" of the
  // cats (a mouse is counted too, and is no "motan"), "băieți și fete" at
  // Christmas (owner, 2026-12-01).
  'barbati': ('bărbați', 'masculi', 'băieți'),
  'femei': ('femei', 'femele', 'fete'),
};

mixin RoUi on WordingBase, RoNames, RoCommon {
  @override
  String get appTitle => 'Detective Sudoku';

  @override
  String get christmasTitleBar => 'Cazuri de Crăciun';

  @override
  String get lessonsLabel => 'Lecții';

  @override
  String tierLabel(Tier tier) => switch (tier) {
    Tier.tutorial => 'Foarte ușor',
    Tier.easy => 'Ușor',
    Tier.normal => 'Mediu',
    Tier.hard => 'Greu',
    Tier.expert => 'Expert',
    Tier.huge => 'Foarte greu',
  };

  @override
  String modeLabel(Mode mode) => switch (mode) {
    Mode.detective => 'Modul detectiv',
    Mode.cat => 'Modul pisici',
    Mode.christmas => 'Modul Crăciun',
  };

  /// "5 personaje" for the detective; "4 pisici" and "4 prieteni" in the
  /// other stories (owner, 2026-12-01). [people] counts the silent piece
  /// too, which is a mouse or a thing among the cats and a thing at
  /// Christmas: no cat and no friend, so those two say one fewer.
  @override
  String packLine(String place, String size, int people, Mode mode) =>
      '${name(NameKind.place, place)}  ·  $size  ·  '
      '${switch (mode) {
        Mode.detective => counted(people, 'personaj', 'personaje', bold: false),
        Mode.cat => counted(people - 1, 'pisică', 'pisici', bold: false),
        Mode.christmas => counted(people - 1, 'prieten', 'prieteni', bold: false),
      }}';

  @override
  String get solvedMark => 'Rezolvat';

  @override
  String get menuLabel => 'Meniu';
  @override
  String get headsLabel => 'Portrete';
  @override
  String get lettersLabel => 'Litere';
  @override
  String get languageLabel => 'Limbă';
  @override
  String get gridNumbersLabel => 'Numere pe grilă';
  @override
  String get soundLabel => 'Sunet';
  @override
  String get licensesLabel => 'Licențe';

  @override
  String get randomLabel => 'Creează un caz la întâmplare';
  @override
  String get randomMaking => 'Se creează un caz…';
  @override
  String get randomMakingLong => 'Se creează un caz… poate dura câteva minute';
  @override
  String get randomCancel => 'Renunță';
  @override
  String get randomAnother => 'Creează alt caz';

  @override
  String get noticeBlocked => 'Nimeni nu poate sta acolo.';
  @override
  String get noticeMisfit => 'Toți au un loc, dar ceva încă nu se potrivește.';
  @override
  String get noticeSolved => 'Acest caz este rezolvat.';
  @override
  String get noticeNoRandomCase =>
      'Nu s-a putut crea niciun caz. Te rog, încearcă din nou.';

  /// Kept without a subject on purpose (2026-12-01, when the person
  /// became known here): "Loc greșit." is what one says, and an agreeing
  /// "Pus greșit." / "Pusă greșit." reads curt and would need a noun's
  /// gender for a thing in the silent place.
  @override
  String noticeMisplaced(CaseDef c, int person, Mode mode) => 'Loc greșit.';
  @override
  String noticeFitsButWrong(CaseDef c, int person, Mode mode) =>
      'Alege altă căsuță care se potrivește cu aceste afirmații.';

  @override
  String get hintButton => 'Indiciu';
  @override
  String get restartButton => 'Ia-o de la capăt';
  @override
  String get restartAsk => 'Golești grila?';
  @override
  String get restartClear => 'Golește';
  @override
  String get restartCancel => 'Renunță';
  @override
  String get closeButton => 'Închide';
  @override
  String get zoomResetButton => 'Arată toată grila';
  @override
  String get moreButton => 'Încă o afirmație';
  @override
  String get fitsMark => 'Se potrivește';
  @override
  String get doesNotFitMark => 'Nu se potrivește';
  @override
  String get caseSolved => 'Caz rezolvat';
  @override
  String get nextCase => 'Cazul următor';
  @override
  String get nextLesson => 'Lecția următoare';
  @override
  String get backToList => 'Înapoi la listă';

  @override
  String get walkSkip => 'Sari peste';
  @override
  String get walkNext => 'Înainte';
  @override
  String get walkDone => 'Gata';
  @override
  String get walkYourMove => 'Acum tu';

  @override
  String get glossaryLabel => 'Glosar';
  @override
  String get objectsHeading => 'Obiecte';
  /// "el" or "ea" for the object with the English name [object]: a neuter
  /// noun is "el" in the singular. Null for an object the table lacks.
  String? _it(String object) {
    final n = roObjects[object];
    return n == null ? null : (n.fem ? 'ea' : 'el');
  }

  @override
  String objectSits(String object) {
    final it = _it(object);
    return it == null
        ? 'Pe acest obiect se poate sta.'
        : 'Se poate sta pe $it.';
  }

  @override
  String objectBlocks(String object) => 'Ocupă toată căsuța: nimeni nu poate sta acolo.';
  @override
  String objectCovers(
    String object,
    int squares, {
    int? most,
    bool sit = true,
  }) {
    final many = most == null || most == squares
        ? '$squares'
        : '$squares sau $most';
    final it = _it(object);
    // The meaning of the owner's English of 2026-12-01: on one of the
    // squares is "on" the object, not "beside" the square next to it.
    final on = it == null ? 'pe obiect' : 'pe $it';
    return 'Acoperă $many căsuțe.'
        '${sit ? ' Dacă cineva stă pe una dintre căsuțe, se consideră că este '
                  '„$on”, nu „lângă” căsuța vecină.' : ''}';
  }

  /// What reads as in English on purpose: the working title, and names
  /// that are the same word in Romanian.
  @override
  Set<String> get sameAsEnglish => const <String>{
    'Detective Sudoku',
    'Expert',
    'Bar',
    'Bistro',
    'Canal',
    'Pub',
    'Restaurant',
    'Hotel',
    'Festival',
    'Paris',
    'Cairo',
    'India',
    'server',
    'tractor',
    'cactus',
    'dune',
    'canoe',
  };

  /// ă after a, â after ă, î after i, ș after s, ț after t.
  @override
  Map<String, String> get sortLetters => const <String, String>{
    'ă': 'a~',
    'â': 'a~~',
    'î': 'i~',
    'ș': 's~',
    'ş': 's~',
    'ț': 't~',
    'ţ': 't~',
  };

  // ---- lessons ------------------------------------------------------

  @override
  String lessonString(String english, [String? lessonId]) =>
      lessonEntry(roLessons, english, lessonId) ?? english;

  @override
  Iterable<String> get lessonSources => roLessons.keys;

  /// The genitive of a name: "lui Ben", "Corei", "lui Mrs Claus". A
  /// woman's name that ends in "a" is declined; any other name takes
  /// "lui" in front.
  String ofName(Person p) {
    final n = personName(p);
    if (p.gender == Gender.male || !n.endsWith('a') || n.length < 3) {
      return 'lui $n';
    }
    final stem = n.substring(0, n.length - 1);
    // "Bea": a name in "-ea" is left alone.
    if (stem.endsWith('e')) return 'lui $n';
    // "Monica", "Olga": "Monicăi", "Olgăi".
    if (stem.endsWith('c') || stem.endsWith('g')) return '$stemăi';
    return '${stem}ei';
  }

  @override
  String personForm(Person person, String? form) {
    final male = person.gender == Gender.male;
    final n = personName(person);
    return switch (form) {
      null => n,
      // "cartonașul lui Ben", "cartonașul Corei".
      'gen' => ofName(person),
      // After an imperative in "-e": "Pune-l pe Ben", "Pune-o pe Cora".
      'lpe' => '-${male ? 'l' : 'o'} pe $n',
      // Before a verb: "ca să îl ridici", "ca să o ridici".
      'il' => male ? 'îl' : 'o',
      'singur' => male ? 'singur' : 'singură',
      _ => '{?$form}',
    };
  }

  /// The forms of the lesson placeholders (the part after the colon):
  ///
  /// - a person: `{A}` the name; `{A:gen}` "lui Ben" / "Corei";
  ///   `{A:lpe}` "-l pe Ben" / "-o pe Cora" (glued to an imperative);
  ///   `{A:il}` "îl" / "o"; `{A:singur}` "singur" / "singură";
  /// - `{V}` "victima", "șoricelul", "steaua"; `{V:gen}` "victimei";
  /// - `{culprit}` agrees with who it is; `{culprit:cine}` does not say
  ///   (the goal of a case is told before the answer is known);
  /// - `{one}`, `{ones}`, `{Ones}`: see [_one] and [_ones].
  @override
  String? lessonWord(String key, String? form, CaseDef c, Mode mode) {
    final find = findOf(c, mode);
    final xmas = christmas(c);
    final cat = cats(c, mode);
    String pick((String, String, String) forms) =>
        xmas ? forms.$3 : (cat ? forms.$2 : forms.$1);
    // "victima" in the detective's story; the thing or the animal by its
    // name in the others.
    final silent = find.named && !xmas && mode != Mode.cat
        ? roFinds['victim']!
        : thingOf(find);
    switch (key) {
      case 'sq':
        return lessonSquareWord(c, form);
      case 'V':
        return switch (form) {
          null => silent.noun.def,
          'gen' => silent.gen,
          _ => null,
        };
      case 'TheV':
        return form == null ? capital(silent.noun.def) : null;
      case 'culprit':
        if (form != null && form != 'cine') return null;
        // Who it is, when the sentence may say: null before the answer.
        final solution = c.solution;
        final who = form == null && solution != null
            ? c.people[c.murdererIn(solution)].gender
            : null;
        final female = who == Gender.female;
        if (xmas) {
          return '${female ? 'cea' : 'cel'} care a găsit ${silent.noun.def}';
        }
        if (mode == Mode.cat) {
          // A tomcat is a "motan"; "pisica ce" and not "pisica care".
          return who == Gender.male
              ? 'motanul care a găsit ${silent.noun.def}'
              : 'pisica ce a găsit ${silent.noun.def}';
        }
        return female ? 'criminala' : 'criminalul';
      case 'man':
        return form == null ? pick(_one['barbat']!) : null;
      case 'men':
        return form == null ? pick(_ones['barbati']!) : null;
      case 'Men':
        return form == null ? capital(pick(_ones['barbati']!)) : null;
      case 'women':
        return form == null ? pick(_ones['femei']!) : null;
      case 'one':
        final forms = _one[form ?? ''];
        return forms == null ? null : pick(forms);
      case 'ones':
        final forms = _ones[form ?? ''];
        return forms == null ? null : pick(forms);
      case 'Ones':
        final forms = _ones[form ?? ''];
        return forms == null ? null : capital(pick(forms));
    }
    final person = lessonPersonOf(c, key);
    return person == null ? null : personForm(person, form);
  }
}
