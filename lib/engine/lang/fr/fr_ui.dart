/// French: every word of the screens that is not about one case, and the
/// words a lesson's placeholders stand for.
///
/// The player is addressed with "vous" (see the terminology table in
/// fr.dart).
library;

import '../../model.dart';
import '../../story.dart';
import '../../tier.dart';
import '../base.dart';
import '../words.dart';
import 'fr_lessons.dart';
import 'fr_names.dart';

/// The forms of `{one}` in a lesson: (people, cats).
const Map<String, (String, String, String)> _oneForms =
    <String, (String, String, String)>{
      '': ('personne', 'chat', 'ami'),
      'une': ('une personne', 'un chat', 'un ami'),
      'num': ('une', 'un', 'un'),
      'la': ('la personne', 'le chat', "l'ami"),
      'cette': ('cette personne', 'ce chat', 'cet ami'),
      'seule': ('la seule personne', 'le seul chat', 'le seul ami'),
      'suivante': ('la personne suivante', 'le chat suivant', "l'ami suivant"),
      'UneSeule': ('Une seule personne', 'Un seul chat', 'Un seul ami'),
      'uneAutre': ('une autre', 'un autre', 'un autre'),
      // Whom a statement counts as a man: "homme" of people, "mâle" of
      // cats, "garçon" at Christmas (owner, 2026-12-01).
      'homme': ('homme', 'mâle', 'garçon'),
      'lHomme': ("l'homme", 'le mâle', 'le garçon'),
      // Whom the rule against touching speaks of. It binds the mouse too,
      // so with the cats it names no cat (2026-12-01).
      'personne': ('personne', 'aucun', 'personne'),
    };

/// The forms of `{ones}` and `{Ones}` in a lesson: (people, cats,
/// Christmas).
const Map<String, (String, String, String)> _onesForms =
    <String, (String, String, String)>{
      '': ('personnes', 'chats', 'amis'),
      'les': ('les personnes', 'les chats', 'les amis'),
      'Les': ('Les personnes', 'Les chats', 'Les amis'),
      'Certaines': ('Certaines personnes', 'Certains chats', 'Certains amis'),
      'hommes': ('hommes', 'mâles', 'garçons'),
      'femmes': ('femmes', 'femelles', 'filles'),
    };

mixin FrUi on WordingBase, FrCommon {
  /// The name of the game is a working title and is kept as it is.
  @override
  String get appTitle => 'Detective Sudoku';

  @override
  String get christmasTitleBar => 'Enquêtes de Noël';

  @override
  String get lessonsLabel => 'Tutoriel';

  @override
  String tierLabel(Tier tier) => switch (tier) {
    Tier.tutorial => 'Très facile',
    Tier.easy => 'Facile',
    Tier.normal => 'Normal',
    Tier.hard => 'Difficile',
    Tier.expert => 'Expert',
    Tier.huge => 'Très difficile',
  };

  @override
  String modeLabel(Mode mode) => switch (mode) {
    Mode.detective => 'Mode détective',
    Mode.cat => 'Mode chat',
    Mode.christmas => 'Mode Noël',
  };

  @override
  String packLine(String place, String size, int people, Mode mode) {
    // The cats are counted as cats and the friends of Christmas as
    // friends (owner, 2026-12-01); the silent piece is neither, so they
    // are one fewer than [people].
    final (one, n) = switch (mode) {
      Mode.detective => ('personne', people),
      Mode.cat => ('chat', people - 1),
      Mode.christmas => ('ami', people - 1),
    };
    return '${name(NameKind.place, place)}  ·  $size  ·  $n '
        '${n > 1 ? '${one}s' : one}';
  }

  @override
  String get solvedMark => 'Résolue';

  @override
  String get menuLabel => 'Menu';
  @override
  String get headsLabel => 'Têtes';
  @override
  String get lettersLabel => 'Lettres';
  @override
  String get languageLabel => 'Langue';
  @override
  String get gridNumbersLabel => 'Numéros de la grille';
  @override
  String get soundLabel => 'Son';
  @override
  String get licensesLabel => 'Licences';

  @override
  String get randomLabel => 'Créer une enquête au hasard';
  @override
  String get randomMaking => frTypo("Création d'une enquête…");
  @override
  String get randomMakingLong =>
      frTypo("Création d'une enquête… cela peut prendre quelques minutes");
  @override
  String get randomCancel => 'Annuler';
  @override
  String get randomAnother => 'Créer une autre enquête';

  @override
  String get noticeBlocked => 'Personne ne peut se mettre ici.';
  @override
  String get noticeMisfit =>
      'Tout le monde est placé, mais quelque chose ne va pas encore.';
  @override
  String get noticeSolved => 'Cette enquête est résolue.';
  @override
  String get noticeNoRandomCase =>
      'Impossible de créer une enquête. Veuillez réessayer.';

  /// "Mal placé." agrees with whose card it is: a woman or a female cat
  /// ("Mal placée."), a thing by its noun ("la clé": "Mal placée.").
  /// (Until 2026-12-01 the card was not told whose it was and said
  /// "Mauvaise case.")
  @override
  String noticeMisplaced(CaseDef c, int person, Mode mode) {
    final plural =
        isThing(c, person, mode) && findEntry(findOf(c, mode)).noun.plural;
    return 'Mal placé${pieceFem(c, person, mode) ? 'e' : ''}'
        '${plural ? 's' : ''}.';
  }

  @override
  String noticeFitsButWrong(CaseDef c, int person, Mode mode) =>
      'Choisissez une autre case qui respecte ces déclarations.';

  @override
  String get hintButton => 'Indice';
  @override
  String get restartButton => 'Recommencer';
  @override
  String get restartAsk => frTypo('Effacer la grille ?');
  @override
  String get restartClear => 'Effacer';
  @override
  String get restartCancel => 'Annuler';
  @override
  String get closeButton => 'Fermer';
  @override
  String get zoomResetButton => 'Voir toute la grille';
  @override
  String get moreButton => 'Une déclaration de plus';
  @override
  String get fitsMark => 'Convient';
  @override
  String get doesNotFitMark => 'Ne convient pas';
  @override
  String get caseSolved => 'Enquête résolue';
  @override
  String get nextCase => 'Enquête suivante';
  @override
  String get nextLesson => 'Leçon suivante';
  @override
  String get backToList => 'Retour à la liste';

  @override
  String get walkSkip => 'Passer';
  @override
  String get walkNext => 'Suivant';
  @override
  String get walkDone => 'Terminé';
  @override
  String get walkYourMove => 'À vous';

  @override
  String get glossaryLabel => 'Glossaire';
  @override
  String get objectsHeading => 'Objets';

  /// The card of an object stands under the object's name, so it says
  /// "il", "elle", "ils" or "elles" by the noun (a table is "elle", a bed
  /// "il", reeds "ils"); "Cet objet" for a key the table does not have.
  /// (Until 2026-12-01 the card was not told which object it was of and
  /// said "cet objet" every time.)
  (String, bool) _it(String object) {
    final n = frObjects[object];
    if (n == null) return ('Cet objet', false);
    return ('${n.fem ? 'Elle' : 'Il'}${n.plural ? 's' : ''}', n.plural);
  }

  @override
  String objectSits(String object) => 'On peut être dessus.';
  @override
  String objectBlocks(String object) {
    final (String it, bool plural) = _it(object);
    return frTypo(
      plural
          ? '$it remplissent leur case : personne ne peut y être.'
          : '$it remplit sa case : personne ne peut y être.',
    );
  }

  @override
  String objectCovers(
    String object,
    int squares, {
    int? most,
    bool sit = true,
  }) {
    final many = most == null || most == squares
        ? '$squares'
        : '$squares ou $most';
    final (String it, bool plural) = _it(object);
    return frTypo(
      '$it ${plural ? 'couvrent' : 'couvre'} $many cases.'
      // The meaning of the owner's English of 2026-12-01: on one of the
      // squares is "on" the object, not "beside" the square next to it.
      "${sit ? " Si quelqu'un se tient sur l'une de ces cases, il est "
                '« dessus », pas « à côté » de la case voisine.' : ''}",
    );
  }

  @override
  Set<String> get sameAsEnglish => const <String>{
    'Detective Sudoku',
    'Menu',
    'Normal',
    'Expert',
    'Licences',
    'Hall',
    'Bar',
    'Suite',
    'Garage',
    'Restaurant',
    // French words that English writes the same way (2026-12-01: a test
    // fails on a name left as in English unless it is listed here).
    // Objects:
    'table',
    'piano',
    'bus',
    'statue',
    'vase',
    'cactus',
    'mannequin',
    'dune',
    // Areas:
    'Dunes',
    'Boulevard',
    'Canal',
    'Temple',
    'Ghat',
    'Pub',
    'Avenue',
    'Chalet',
    // Places (the id of the setting):
    'train',
    'camp',
    'village',
    'jungle',
  };

  // ---- lessons ------------------------------------------------------

  @override
  String lessonString(String english, [String? lessonId]) =>
      frTypo(lessonEntry(frLessons, english, lessonId) ?? english);

  @override
  Iterable<String> get lessonSources => frLessons.keys;

  /// A name of a lesson's cast in [form]: "de" ("d'Anna", "de Ben"), "que"
  /// ("qu'Anna"), "e" (the ending of an adjective that agrees: "" or "e"),
  /// "il", "Il", "le", "lui", "seul", "leSeul".
  @override
  String personForm(Person person, String? form) =>
      _personForm(person, form) ?? personName(person);

  String? _personForm(Person person, String? form) {
    final who = personName(person);
    final fem = person.gender == Gender.female;
    return switch (form) {
      null => who,
      'de' => '${frDe(who)}$who',
      'que' => '${frQue(who)}$who',
      'e' => fem ? 'e' : '',
      'il' => fem ? 'elle' : 'il',
      'Il' => fem ? 'Elle' : 'Il',
      'le' => fem ? 'la' : 'le',
      'lui' => fem ? 'elle' : 'lui',
      'seul' => fem ? 'seule' : 'seul',
      'leSeul' => fem ? 'la seule' : 'le seul',
      _ => null,
    };
  }

  /// `{V}` is "la victime", "la souris", "l'étoile"; its forms are "de"
  /// ("de la victime", "du cadeau"), "a" ("à la victime", "au cadeau"),
  /// "e" (the ending of an adjective that agrees), "il", "Il", "le".
  /// `{culprit}` is said of nobody in particular; `{culprit:C}` of person
  /// C, and agrees ("la meurtrière", "celle qui a trouvé l'étoile").
  @override
  String? lessonWord(String key, String? form, CaseDef c, Mode mode) {
    final word = _lessonWord(key, form, c, mode);
    return word == null ? null : frTypo(word);
  }

  String? _lessonWord(String key, String? form, CaseDef c, Mode mode) {
    final find = findOf(c, mode);
    final christmas = c.lost != null;
    final cat = mode == Mode.cat && !christmas;
    // "la victime" in the detective's story; the thing or the animal by
    // its name in the others.
    final victim = find.named && !christmas && mode != Mode.cat
        ? frFinds['victim']!.noun
        : findEntry(find).noun;
    // The word of the story: (people, cats, Christmas).
    String? pick(Map<String, (String, String, String)> table, [String? f]) {
      final forms = table[f ?? form ?? ''];
      if (forms == null) return null;
      return christmas ? forms.$3 : (cat ? forms.$2 : forms.$1);
    }

    switch (key) {
      case 'sq':
        return lessonSquareWord(c, form);
      case 'V':
        return switch (form) {
          null => victim.theWord,
          'de' => '${victim.du}${victim.word}',
          'a' => '${victim.au}${victim.word}',
          'e' => victim.fem ? 'e' : '',
          'il' => victim.fem ? 'elle' : 'il',
          'Il' => victim.fem ? 'Elle' : 'Il',
          'le' => victim.fem ? 'la' : 'le',
          _ => null,
        };
      case 'TheV':
        return capital(victim.theWord);
      case 'culprit':
        final person = form == null ? null : lessonPersonOf(c, form);
        if (form != null && person == null) return null;
        final fem = person?.gender == Gender.female;
        final f = findEntry(find);
        if (find.key == 'victim' && !cat && !christmas) {
          return fem ? 'la meurtrière' : 'le meurtrier';
        }
        if (cat) return 'le chat qui ${f.did} ${f.noun.theWord}';
        return '${fem ? 'celle' : 'celui'} qui ${f.did} ${f.noun.theWord}';
      case 'one':
        return pick(_oneForms);
      case 'ones':
        return pick(_onesForms);
      case 'Ones':
        final said = pick(_onesForms);
        return said == null ? null : capital(said);
      // Whom a statement counts by "il" and "elle" (lesson 9; owner,
      // 2026-12-01): the same words as `{one:homme}` and `{ones:hommes}`.
      case 'man':
        return pick(_oneForms, 'homme');
      case 'men':
        return pick(_onesForms, 'hommes');
      case 'Men':
        final said = pick(_onesForms, 'hommes');
        return said == null ? null : capital(said);
      case 'women':
        return pick(_onesForms, 'femmes');
    }
    final person = lessonPersonOf(c, key);
    return person == null ? null : _personForm(person, form);
  }
}
