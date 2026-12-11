/// Polish: the statements and the case rules. One fixed sentence per clue
/// type, built from the same clue object the engine checks, so a sentence
/// always means exactly what `Clue.holds` tests.
///
/// How Polish differs from the English reference (en/en_statements.dart):
///
/// - No pronoun stands in front: the verb carries the speaker's gender
///   ("Był", "Była"). [PlStatements.phrase] is therefore told who the
///   subject is by a [G]: he, she, a thing of neuter gender, "wszyscy"
///   (byli) or "2 osoby" (były); after 5 and more the verb is neuter
///   singular ("5 osób było").
/// - A denied fact takes the genitive: "widział stół", "nie widział
///   stołu"; "miał stół w swoim rzędzie", "nie miał stołu w swoim
///   rzędzie".
/// - A denied statement about everyone is said with "nikt" and "żaden"
///   ("Nikt nie był w kuchni"), never "wszyscy nie byli".
/// - Cats are counted as cats ("2 koty", "kocur", "kotka"; owner, 2026-12-03) and the cast
///   of Christmas as "postacie", "panowie" and "panie". The owner's
///   ruling of 2026-12-01 (friend, boy and girl at Christmas in every
///   language) was weighed against these and they were kept: "pan" and
///   "pani" are how a Polish story speaks of anyone politely (Pan
///   Bałwan, Pani Mikołajowa) and fit Santa, a snowman and a reindeer,
///   where "chłopiec" would make an old Santa a little boy; "postać" (a
///   character) is neither a man, a woman nor a person, and takes the
///   number without the virile forms "przyjaciel" would need. Accepted by
///   the owner's ruling of 2026-12-01 ("Accept"); a native reviewer may
///   still say otherwise (TODO 142). Since the ruling of 2026-12-08
///   ("character(s)" at Christmas in every language) "postać" is that
///   ruling's own word, unchanged.
library;

import '../../clue.dart';
import '../../model.dart';
import '../../objects.dart';
import '../../story.dart';
import '../base.dart';
import '../marks.dart';
import 'pl_grammar.dart';
import 'pl_names.dart';
import 'pl_objects.dart';
import 'pl_people.dart';

final RegExp _lead = RegExp(r'^((?:\*\*|\[\[[^|\]]+\|)*)(.)');

/// [marked] with a capital first letter, whatever marks stand before it.
String upFirst(String marked) => marked.replaceFirstMapped(
  _lead,
  (Match m) => '${m.group(1)}${m.group(2)!.toUpperCase()}',
);

/// [marked] with a small first letter, whatever marks stand before it:
/// a statement quoted after a colon ("Wypowiedź Carla: był obok stołu").
String downFirst(String marked) => marked.replaceFirstMapped(
  _lead,
  (Match m) => '${m.group(1)}${m.group(2)!.toLowerCase()}',
);

/// True when [t] is denied: an odd number of "not" round it.
bool isDenied(CellTest t) => t is Not && !isDenied(t.inner);

mixin PlStatements on WordingBase, PlNames {
  /// The verb and what follows for [t], for a subject of gender and
  /// number [g]: "był w **kuchni**", "**nie** widziała **stołu**".
  String phrase(
    CaseDef c,
    CellTest t,
    G g, {
    bool neg = false,
    Mode mode = Mode.detective,
  }) {
    final be = neg ? '**nie** ${byl(g)}' : byl(g);
    final have = neg ? '**nie** ${mial(g)}' : mial(g);
    // With two grids a row or column number means the speaker's own grid.
    final ofGrid = c.grids.length > 1
        ? ' swojej ${term('twogrids', 'planszy')}'
        : '';
    // An object's name, bold and linked to its card, in the case a
    // denied or a plain sentence asks for.
    String object(int kind, {required bool genitive}) {
      final o = objectOf(c, kind);
      return '**${objectMark(c.kinds[kind], genitive ? o.gen : o.acc)}**';
    }

    switch (t) {
      case Not(:final CellTest inner):
        return phrase(c, inner, g, neg: !neg, mode: mode);
      case InArea(:final Set<int> areas):
        // "w kuchni", "w kuchni albo w ogrodzie"; denied: "ani".
        return '$be ${joined(<String>[for (final int a in areas) '${term('in', areaOf(c, a).prep)} ${boldArea(c, a)}'], neg ? 'ani' : 'albo')}';
      case OnKind(:final int kind):
        final o = objectOf(c, kind);
        return '$be ${term(onTerm(c, kind), onPrep(c, kind, mode))} '
            '**${objectMark(c.kinds[kind], onForm(c, kind) ?? o.nom)}**';
      case BesideKind(:final int kind, :final int? exactly):
        if (exactly == null) {
          return '$be ${term('beside', 'obok')} '
              '${object(kind, genitive: true)}';
        }
        // "miał stół z dokładnie 2 stron".
        final sides = term('sides', exactly == 1 ? 'strony' : 'stron');
        return '$have ${object(kind, genitive: neg)} z dokładnie '
            '**$exactly** $sides';
      case FrontOf(:final bool door):
        return '$be ${term('front', 'przed')} '
            '**${plOpenings[door ? 'door' : 'window']!.$2}**';
      case InRow(:final row):
        return '$be w **${term('rowcol', 'rzędzie ${row + 1}')}**$ofGrid';
      case InCol(:final col):
        return '$be w **${term('rowcol', 'kolumnie ${col + 1}')}**$ofGrid';
      case InGrid(:final grid):
        return '$be na ${term('twogrids', 'planszy')} **${gridName(c, grid)}**';
      case OnBorder():
        return '$be na **${term('edge', 'krawędzi')}** '
            '${term('grid', 'planszy')}';
      case GridCorner():
        return '$be w **${term('corner', 'rogu')}** '
            '${term('grid', 'planszy')}';
      case AreaCorner():
        return '$be w **${term('areacorner', 'rogu')}** swojego '
            '${term('area', 'obszaru')}';
      case Sees(:final int kind):
        return '${neg ? '**nie** ' : ''}**${term('see', widzial(g))}** '
            '${object(kind, genitive: neg)}';
      case LineHas(kind: final int k, :final bool row):
        // "miał stół w swoim rzędzie", "nie miał stołu w swoim rzędzie".
        // One can be on a rug: the rug someone is on is not counted
        // (GEN-047), and the sentence says so (owner, 2026-12-03, problem
        // 54): "Miał dywan w swojej kolumnie, ale nie był na nim."
        final line = row
            ? 'swoim **${term('line', 'rzędzie')}**'
            : 'swojej **${term('line', 'kolumnie')}**';
        final o = objectOf(c, k);
        final notOn = !neg && c.canBeOnKind(k)
            ? ', ale **nie** ${byl(g)} ${onPrep(c, k, mode)} '
                  '${c.kinds[k].behind ? behindIt(o.g) : onIt(o.g)}'
            : '';
        // Denied, the object plain (its link kept): "Nie miała krzesła w
        // swojej **kolumnie**.", as the English "She had **no** chair in
        // her **column**." (2026-12-07, open rows).
        final thing = neg
            ? objectMark(c.kinds[k], o.gen)
            : object(k, genitive: false);
        return '$have $thing w $line$notOn';
    }
  }

  /// True when [t] says where one was ("był w kuchni", "był obok
  /// stołu"), so "tam" can stand for it; false for "widział" and "miał".
  bool _isPlace(CellTest t) => switch (t) {
    Not(:final CellTest inner) => _isPlace(inner),
    Sees() || LineHas() => false,
    BesideKind(:final int? exactly) => exactly == null,
    _ => true,
  };

  /// "nim", "niej", "nich": the object of gender [g] after "na" or "w".
  String onIt(G g) => switch (g) {
    G.f => 'niej',
    G.pv || G.pn => 'nich',
    _ => 'nim',
  };

  /// "nią", "nimi", "nim" after "za" (GEN-099).
  String behindIt(G g) => switch (g) {
    G.f => 'nią',
    G.pv || G.pn => 'nimi',
    _ => 'nim',
  };

  /// What a square is not, or is, for the test [t] of a statement about
  /// the speaker's own square, with the square as the subject and in the
  /// present: "to pole nie jest w **rzędzie 3**", "na tym polu nie ma
  /// **krzesła**", "z tego pola nie widać **fontanny**" (tutorial audit
  /// B6, owner 2026-12-03: "Wrong square: this square is not in row 3";
  /// until then "tam nie była w rzędzie 3", which read backwards). [neg]
  /// denies it. [links] marks the terms and objects as English does
  /// (a hint, GEN-068); without them for the line of a wrong square. The
  /// line of a row or column bolds the line, not a denied object, and
  /// "widać" is bold, as English "view" (ChatGPT + Gemini review,
  /// 2026-12-06; until then no links and other bold).
  String squareIs(
    CaseDef c,
    CellTest t, {
    bool neg = false,
    bool links = false,
  }) {
    final is_ = neg ? '**nie** jest' : 'jest';
    final has = neg ? '**nie** ma' : 'ma';
    final ofGrid = c.grids.length > 1 ? ' swojej planszy' : '';
    String tm(String id, String words) => links ? term(id, words) : words;
    String mark(int kind, String words) =>
        links ? objectMark(c.kinds[kind], words) : words;
    String obj(int kind, {required bool genitive}) {
      final o = objectOf(c, kind);
      return '**${mark(kind, genitive ? o.gen : o.acc)}**';
    }

    final String said;
    switch (t) {
      case Not(:final CellTest inner):
        return squareIs(c, inner, neg: !neg, links: links);
      case InArea(:final Set<int> areas):
        final where = <String>[
          for (final int a in areas)
            '${tm('in', areaOf(c, a).prep)} **${links ? areaMark(a, areaOf(c, a).where) : areaOf(c, a).where}**',
        ];
        said = 'to pole $is_ ${joined(where, neg ? 'ani' : 'albo')}';
      case OnKind(:final int kind):
        final o = objectOf(c, kind);
        // Denied, the object plain, as the English "this square has **no**
        // chair" (2026-12-07, open rows).
        said = neg
            ? 'na tym polu **nie** ma ${o.gen}'
            : 'na tym polu ${o.g == G.pn || o.g == G.pv ? 'są' : 'jest'} '
                  '**${mark(kind, o.nom)}**';
      case BesideKind(:final int kind, :final int? exactly):
        if (exactly == null) {
          said =
              'to pole $is_ ${tm('beside', 'obok')} '
              '${obj(kind, genitive: true)}';
        } else {
          final sides = tm('sides', exactly == 1 ? 'strony' : 'stron');
          said =
              'to pole $has ${obj(kind, genitive: neg)} z dokładnie '
              '**$exactly** $sides';
        }
      case FrontOf(:final bool door):
        said =
            'to pole $is_ ${tm('front', 'przed')} '
            '**${plOpenings[door ? 'door' : 'window']!.$2}**';
      case InRow(:final row):
        said =
            'to pole $is_ w **${tm('rowcol', 'rzędzie ${row + 1}')}**$ofGrid';
      case InCol(:final col):
        said =
            'to pole $is_ w **${tm('rowcol', 'kolumnie ${col + 1}')}**$ofGrid';
      case InGrid(:final grid):
        said =
            'to pole $is_ na ${tm('twogrids', 'planszy')} '
            '**${gridName(c, grid)}**';
      case OnBorder():
        said =
            'to pole $is_ na **${tm('edge', 'krawędzi')}** '
            '${tm('grid', 'planszy')}';
      case GridCorner():
        said =
            'to pole $is_ w **${tm('corner', 'rogu')}** '
            '${tm('grid', 'planszy')}';
      case AreaCorner():
        said =
            'to pole $is_ w **${tm('areacorner', 'rogu')}** swojego '
            '${tm('area', 'obszaru')}';
      case Sees(:final int kind):
        said =
            'z tego pola ${neg ? '**nie** ' : ''}**${tm('see', 'widać')}** '
            '${obj(kind, genitive: neg)}';
      case LineHas(kind: final int k, :final bool row):
        final line = '**${tm('line', row ? 'rzędzie' : 'kolumnie')}**';
        final o = objectOf(c, k);
        said = neg
            ? 'w $line tego pola **nie** ma ${o.gen}'
            : 'w $line tego pola ${o.g == G.pn || o.g == G.pv ? 'są' : 'jest'} '
                  '**${mark(k, o.nom)}**';
    }
    return said;
  }

  /// "w **kapeluszu**", "bez **okularów**": what follows the noun of
  /// those who wear, or do not wear, a look; of [several], "w
  /// **kapeluszach**". [mark] links "w" or "bez".
  String wearing(Selector s, {bool mark = false, bool several = false}) {
    final look = plLooks[s.trait!];
    final prep = s.negate ? 'bez' : 'w';
    final noun = look == null
        ? s.trait!
        : (s.negate
              ? (several ? look.withoutThem : look.without)
              : (several ? look.inThem : look.inIt));
    return '${mark ? '**${term('general', prep)}**' : prep} **$noun**';
  }

  /// Who a statement counts: "mężczyzna", "kotka", "osoba" (with what
  /// they wear said after it by [wearing]).
  /// [base] is who is counted when no gender is asked ([countedOf]).
  Counted counted(Selector s, Folk folk, [Counted? base]) =>
      s.gender == null ? (base ?? oneOf(folk)) : genderOne(folk, s.gender!);

  /// The start of a statement about a group and what its verb agrees
  /// with: "**Wszyscy**" (byli), "Każdy **mężczyzna**" (był), "Każda
  /// osoba **w** **kapeluszu**" (była); [denied]: "**Nikt**", "Żaden
  /// **mężczyzna**", "Żadna osoba **w** **kapeluszu**".
  (String, G) everyone(
    Selector s,
    Folk folk, {
    required bool denied,
    Counted? base,
  }) {
    final one = counted(s, folk, base);
    if (s.gender != null) {
      return (
        '${capital(denied ? one.zaden : one.kazdy)} '
            '**${term('general', one.one)}**',
        one.g,
      );
    }
    if (s.trait != null) {
      return (
        '${capital(denied ? one.zaden : one.kazdy)} ${one.one} '
            '${wearing(s, mark: true)}',
        one.g,
      );
    }
    if (folk == Folk.cats) {
      // "Wszystkie koty"; the mouse is named after them by the caller.
      return denied
          ? ('**${term('general', '${capital(one.zaden)} ${one.one}')}**', G.m)
          : ('**${term('general', 'Wszystkie ${one.few}')}**', G.pn);
    }
    return denied
        ? ('**${term('general', 'Nikt')}**', G.m)
        : ('**${term('general', 'Wszyscy')}**', G.pv);
  }

  /// The sentence shown to the player for [clue], in the story of [mode].
  ///
  /// The silent piece is a thing (a wallet, a star, the mouse): every
  /// statement that counts it says so, as English does: `Clue.holds`
  /// counts it. One-letter words are tied to the next ([plTie]).
  @override
  String clue(CaseDef c, Clue clue, Mode mode, [Find? about]) =>
      plTie(finish(sentence(c, clue, mode, about)));

  /// [clue] as a sentence, every term marked wherever it is said;
  /// [finish] keeps the first mark of each.
  String sentence(CaseDef c, Clue clue, Mode mode, Find? about) {
    final find = about ?? findOf(c, mode);
    // The noun of the thing: the silent piece is a thing to every
    // sentence, the mouse too since 2026-12-03 (tutorial audit B1; until
    // then the mouse was named like a cat and counted without a word).
    final thing = findNoun(find);
    final folk = folkOf(c, mode);
    final one = countedOf(c, mode, find);
    // "Licząc portfel jak osobę, ": the thing counts like anyone. The
    // mouse and the kitten are counted among "zwierzaki" ([countedOf]),
    // which they are: "Licząc też myszkę, " (2026-12-03).
    // "Jeśli policzyć ...", not the dangling "Licząc ...": the counted
    // are not the ones who count (ChatGPT + Gemini (second opinion),
    // 2026-12-06).
    final counting = find.named
        ? 'Jeśli policzyć też ${thing.acc}, '
        // "jako", counting it as one (the coordinator under the owner's
        // permission, 2026-12-08, a tester's question; "jak", "like", until
        // then).
        : 'Jeśli policzyć ${thing.acc} jako ${one.oneAcc}, ';
    String named(int p, Case kase) => p == c.silent
        ? '**${thing.of(kase)}**'
        : '**${personIn(c.people[p], kase)}**';
    final s = clue.subject;
    final male = s != null && c.people[s].gender == Gender.male;
    final g = male ? G.m : G.f;
    final was = byl(g);
    final wasCap = capital(was);
    final his = male ? 'jego' : 'jej';
    final him = male ? 'niego' : 'niej';
    switch (clue) {
      case Is(:final CellTest test):
        return '${upFirst(phrase(c, test, g, mode: mode))}.';
      case Rel(
        :final int other,
        :final RelKind kind,
        :final int? a,
        :final int? b,
      ):
        final oNom = named(other, Case.nom);
        final oGen = named(other, Case.gen);
        switch (kind) {
          case RelKind.direction:
            // One word for each way; "wyżej i na prawo" is a term of its
            // own ("both").
            final both = a != 0 && b != 0;
            final v =
                '**${term(both ? 'both' : 'above', a == -1 ? 'wyżej' : 'niżej')}**';
            final h = both
                ? '**${b == -1 ? 'lewo' : 'prawo'}**'
                : '**${term('left', b == -1 ? 'lewo' : 'prawo')}**';
            // "w wyższym rzędzie niż Ben": any higher row. Until
            // 2026-12-03 "w rzędzie wyżej", which reads as exactly one
            // row up (tutorial audit, Polish reader).
            if (b == 0) {
              final row =
                  '**${term('above', a == -1 ? 'wyższym rzędzie' : 'niższym rzędzie')}**';
              return '$wasCap w $row niż $oNom.';
            }
            if (a == 0) return '$wasCap w kolumnie na $h od $oGen.';
            return '$wasCap $v i na $h od $oGen.';
          case RelKind.offset:
            final rows = a == null
                ? ''
                : '**${term('exactly', '${a.abs()} ${rzedy(a.abs())} ${a < 0 ? 'wyżej' : 'niżej'}')}**';
            final cols = b == null
                ? ''
                : '**${term('exactly', '${b.abs()} ${kolumnyAcc(b.abs())} na ${b < 0 ? 'lewo' : 'prawo'}')}**';
            if (b == null) return '$wasCap dokładnie $rows niż $oNom.';
            if (a == null) return '$wasCap dokładnie $cols od $oGen.';
            return '$wasCap dokładnie $rows i $cols od $oGen.';
          case RelKind.diagonal:
            return '$wasCap na tej samej **${term('diagonal', 'przekątnej')}** '
                'co $oNom.';
          case RelKind.sameArea:
            return '$wasCap w **${term('samearea', 'tym samym obszarze')}** '
                'co $oNom.';
          case RelKind.notSameArea:
            return '**Nie** $was w ${term('samearea', 'tym samym obszarze')} '
                'co $oNom.';
          case RelKind.sameGrid:
            return '$wasCap na **${term('twogrids', 'tej samej planszy')}** '
                'co $oNom.';
          case RelKind.samePosition:
            return '$wasCap w **${term('position', 'tym samym miejscu')}** '
                'co $oNom, ale na innej ${term('twogrids', 'planszy')}.';
          case RelKind.distance:
            return '$wasCap dokładnie '
                '**${term('steps', '${a!} ${kroki(a)}')}** od $oGen '
                '(rzędy plus kolumny).';
        }
      case Alone():
        final alone = '**${term('alone', sam(g))}**';
        return '$wasCap $alone w swoim ${term('area', 'obszarze')}; '
            '${thing.gen} tam nie było.';
      case AloneWith(:final List<int> others):
        final gone = others.contains(c.silent)
            ? '.'
            : '; ${thing.gen} tam nie było.';
        final company = <String>[
          for (final int o in others) named(o, Case.ins),
        ];
        final z = zPrep(plainText(company.first));
        return '$wasCap **${term('alonewith', '${sam(g)} $z')}** '
            '${joined(company, 'i')} w swoim ${term('area', 'obszarze')}$gone';
      case Others(who: final Selector sel, :final int count):
        final plain = sel.gender == null && sel.trait == null;
        // Only "inne osoby" counts the thing: it is no man and no woman.
        final lead = plain ? counting : '';
        final who = counted(sel, folk, one);
        final look = sel.trait == null
            ? ''
            : ' ${wearing(sel, several: count > 1)}';
        if (count == 0) {
          if (plain) {
            // The bold on "nikogo innego", as English "nobody" (ChatGPT +
            // Gemini (second opinion), 2026-12-06; until then on "nie").
            return 'W $his ${term('area', 'obszarze')} nie było '
                '**${term('others', 'nikogo innego')}**; ${thing.gen} też '
                'tam nie było.';
          }
          final none = who.zadnegoInnego.split(' ');
          return 'W $his ${term('area', 'obszarze')} **nie** było ${none[0]} '
              '${term('others', none[1])} ${who.oneGen}$look.';
        }
        if (lead.isNotEmpty) {
          // "w swoim obszarze miała dokładnie 3 inne postacie" (R36,
          // 2026-12-09: "w jej obszarze były ..." after "Jeśli policzyć
          // gwiazdkę jako postać" read as the star's area). The count in
          // the accusative: "1 inną osobę", "1 innego kota".
          final one = shapeOf(count) == 0;
          final other = one
              ? (who.g == G.m ? 'innego' : 'inną')
              : who.other(count);
          final noun = one ? who.oneAcc : who.after(count);
          return '${lead}w swoim ${term('area', 'obszarze')} ${mial(g)} '
              'dokładnie **$count** ${term('others', other)} $noun$look.';
        }
        final body =
            'w $his ${term('area', 'obszarze')} ${byl(who.verb(count))} dokładnie **$count** '
            '${term('others', who.other(count))} ${who.after(count)}$look.';
        return capital(body);
      case OnlyOne(:final CellTest test):
        final only =
            '**${term('only', 'Tylko')}** ${male ? 'on' : 'ona'} '
            '${phrase(c, test, g, mode: mode)}';
        return '$only; ${thing.nom} ${phrase(c, test, thing.g, neg: true, mode: mode)}.';
      case AllOthers(:final CellTest test):
        // The thing in a sentence of its own: "Wszyscy oprócz niego byli
        // w kuchni. Rubin też tam był." / "Nikt oprócz niej nie był w
        // kuchni. Rubinu też tam nie było." (ChatGPT + Gemini (second
        // opinion), 2026-12-06; until then "..., a także rubin, byli ..."
        // and "..., rubin też nie."). "tam" only after a place; after
        // "widział" or "miał", "Rubin też." / "Rubin też nie."
        final there = _isPlace(test);
        final thingCap = capital(thing.nom);
        if (isDenied(test)) {
          final nobody = folk == Folk.cats
              ? '${capital(one.zaden)} ${one.one}'
              : 'Nikt';
          final too = there
              ? '${capital(thing.gen)} też tam nie było.'
              : '$thingCap też nie.';
          return '**${term('except', '$nobody oprócz')}** $him '
              '${phrase(c, test, G.m, mode: mode)}. $too';
        }
        final (String all, G plural) = folk == Folk.cats
            ? ('Wszystkie ${one.few}', G.pn)
            : ('Wszyscy', G.pv);
        final too = there
            ? '$thingCap też tam ${byl(thing.g)}.'
            : '$thingCap też.';
        return '**${term('except', '$all oprócz')}** $him '
            '${phrase(c, test, plural, mode: mode)}. $too';
      case Count(:final CellTest test, :final int count):
        if (count == 0 && !isDenied(test)) {
          // "Nikt nie był na kłodzie, portfel też nie."
          final nobody = folk == Folk.cats
              ? '${capital(one.zaden)} ${one.one}'
              : 'Nikt';
          return '**${term('general', nobody)}** '
              '${phrase(c, test, G.m, neg: true, mode: mode)}, ${thing.nom} też nie.';
        }
        final exactly = term('general', 'dokładnie');
        return '$counting$exactly **$count** ${one.after(count)} '
            '${phrase(c, test, one.verb(count), mode: mode)}.';
      case More(:final int more, :final int fewer):
        // Two sentences (owner, 2026-12-08, the en-US book review: "Count
        // the people and the piggy bank. The total in the Pool was greater
        // than the total in the Bar."): "Policz osoby i skarbonkę. W
        // basenie było ich łącznie więcej niż w barze." Until then "Jeśli
        // policzyć też skarbonkę, więcej osób było w basenie niż w barze."
        final word = term('general', 'więcej');
        return 'Policz ${oneOf(folk).few} i ${thing.acc}. '
            '${capital(inArea(c, more))} było ich łącznie **$word** niż '
            '${inArea(c, fewer)}.';
      case Group(who: final Selector sel, :final CellTest test):
        final denied = isDenied(test);
        final (String all, G agrees) = everyone(
          sel,
          folk,
          denied: denied,
          base: one,
        );
        // "Wszystkie koty" leaves the fish out, and a statement about
        // anyone counts it (GEN-059): it says so, as "Wszystkie koty
        // oprócz niego, a także ryba" does (2026-12-03). "Wszystkie
        // zwierzaki" of the mouse counts it already; "Wszyscy" and "Nikt"
        // of the other stories speak of anyone.
        if (folk == Folk.cats &&
            !find.named &&
            sel.gender == null &&
            sel.trait == null) {
          return denied
              ? '$all ${phrase(c, test, agrees, mode: mode)}, ${thing.nom} też nie.'
              : '$all, a także ${thing.nom}, ${phrase(c, test, agrees, mode: mode)}.';
        }
        return '$all ${phrase(c, test, agrees, mode: mode)}.';
      case Negated(:final Clue inner):
        return 'To **fałsz**: ${sentence(c, inner, mode, about)}';
    }
  }

  /// The no-touching rule of [c]: "Żadne dwie osoby nie sąsiadowały ze
  /// sobą, **nawet na ukos**, a rubin nie sąsiadował z nikim." (owner,
  /// 2026-12-08, the en-US book review, "Clearer, game and books": the
  /// rule binds the find too, and now says so; "Nikt z nikim nie
  /// sąsiadował, nawet na ukos." until then). People, cats and the cast
  /// are all non-virile plurals: "nie sąsiadowały".
  String noTouchLine(CaseDef c, Mode mode) {
    final folk = oneOf(folkOf(c, mode));
    final thing = findNoun(findOf(c, mode));
    final two = folk.g == G.f ? 'dwie' : 'dwa';
    final did = const <String>[
      'sąsiadował',
      'sąsiadowała',
      'sąsiadowało',
      'sąsiadowali',
      'sąsiadowały',
    ][thing.g.index];
    return 'Żadne $two ${folk.few} nie sąsiadowały ze sobą, '
        '**nawet na ukos**, a ${thing.nom} nie $did z nikim.';
  }

  @override
  List<String> rules(CaseDef c, Mode mode) {
    final out = <String>[];
    if (c.isFull) {
      for (var g = 0; g < c.grids.length; g++) {
        final grid = c.grids[g];
        final where = c.grids.length > 1 ? 'Na planszy ${gridName(c, g)} ' : '';
        if (grid.rows > grid.cols) {
          final n = grid.rows - grid.cols;
          out.add(
            '$where**$n** ${rzedy(n)} '
            '${byNumber(n, 'zostaje pusty', 'zostają puste', 'zostaje pustych')}.',
          );
        } else if (grid.cols > grid.rows) {
          final n = grid.cols - grid.rows;
          out.add(
            '$where**$n** ${kolumny(n)} '
            '${byNumber(n, 'zostaje pusta', 'zostają puste', 'zostaje pustych')}.',
          );
        }
      }
    }
    if (c.noTouch) out.add(noTouchLine(c, mode));
    // Owner, 2026-12-08 (the en-US book review, "Clearer, game and
    // books"): which statements, and that the others are true. "Dokładnie
    // jedna wypowiedź jest fałszywa." until then.
    if (c.liar) {
      out.add(
        'Dokładnie **jedna** wypowiedź na kartach '
        '${oneOf(folkOf(c, mode)).many} jest **fałszywa**; wszystkie '
        'pozostałe są prawdziwe.',
      );
    }
    // The closed water of a Cats case (GEN-070; owner, 2026-12-04,
    // "Approve all"); plain, "Cats don't go in the water.", since
    // 2026-12-05 (owner, problem 86). Agent draft (TODO 142).
    // A cat may sit on furniture that blocks a person (GEN-073, 2026-12-05).
    // Since 2026-12-05 (problem 102) it names the case's own objects.
    if (mode == Mode.cat) {
      final climb = catsClimbLine(c);
      if (climb.isNotEmpty) out.add(climb);
    }
    // Also with a bathtub on the grid, with the bath (GEN-081, 2026-12-08).
    if (mode == Mode.cat && catsWaterSaid(c)) {
      out.add(catsWaterLine(c));
    }
    // Who is kept out of which areas (GEN-071; owner, 2026-12-05), named
    // since problem 102; a rule that bars nothing here says nothing. Agent
    // draft (TODO 142).
    for (final b in c.barred) {
      final line = barredRule(c, b, mode);
      if (line.isNotEmpty) out.add(line);
    }
    return <String>[for (final r in out) plTie(r)];
  }

  /// "na stół", "do pudła": where a cat jumps onto object [k], the name
  /// linked to its card (owner, 2026-12-07, problem 111: "Everywhere
  /// tappable").
  String _ontoObject(CaseDef c, int k) {
    final o = ruleThing(c, k);
    return o.prep == 'w' && !isVehicle(c, k)
        ? 'do ${objectMark(c.kinds[k], o.gen)}'
        : 'na ${objectMark(c.kinds[k], o.acc)}';
  }

  /// Agent draft of the owner's English of 2026-12-05 (GEN-073 as amended,
  /// problem 102; TODO 142): "Koty mogą też wskakiwać na stół, na regał i
  /// na szafę."
  @override
  String catsClimbLine(CaseDef c) {
    final line = climbLine(c);
    if (line == null) return '';
    final (form, kinds) = line;
    // "siedzieć na każdym obiekcie", as the English "sit on every object"
    // and the game's word "obiekt" ("wskakiwać na każdy przedmiot" until
    // then; ChatGPT review + agent, 2026-12-07). The list keeps
    // "wskakiwać na" with the accusative: most objects that block have no
    // locative in the tables.
    return plTie(switch (form) {
      ClimbForm.every => 'Koty mogą siedzieć na każdym obiekcie.',
      // "wszędzie" (owner, 2026-12-09, R17: the cows are no object).
      ClimbForm.except =>
        'Koty mogą siedzieć wszędzie, oprócz '
            '${objectMark(c.kinds[kinds.single], ruleThing(c, kinds.single).gen)}.',
      ClimbForm.list =>
        'Koty mogą też wskakiwać '
            '${joined(<String>[for (final k in kinds) _ontoObject(c, k)], 'i')}.',
    });
  }

  /// Agent draft of the owner's English of 2026-12-05 (GEN-071 as amended,
  /// problem 102, "Shorter list"; TODO 142): "Renifery mogą być tylko na
  /// zamarzniętym stawie i na wybiegu, nigdy w saniach.", "Renifery nie
  /// mogą być w szopie ani w siodlarni."
  @override
  String barredRule(CaseDef c, Barred rule, Mode mode) {
    final line = barredLine(c, rule);
    if (line.isEmpty) return '';
    // Each area and object named is a link (owner, 2026-12-07, problem
    // 111); the words read the same.
    final areas = <String>[
      for (final a in line.areas) areaIn(c, a, inArea(c, a)),
    ];
    // The objects it keeps them off, each with its own word: "na krześle",
    // "w saniach" (problems 105 and 106).
    final kinds = <String>[
      for (final k in line.kinds)
        objectIn(
          c,
          k,
          '${onPrep(c, k, Mode.christmas)} ${ruleThing(c, k).loc ?? ruleThing(c, k).nom}',
        ),
    ];
    // "na A ani na B, ani na C": a comma before every "ani" after the
    // first, as Polish punctuates a repeated "ani" (exploratory play,
    // 2026-12-07; it read "ani na sankach ani na długich ławkach ani na
    // huśtawce").
    String nor(List<String> items) {
      final out = StringBuffer();
      for (final (i, x) in items.indexed) {
        out.write(switch (i) {
          0 => x,
          1 => ' ani $x',
          _ => ', ani $x',
        });
      }
      return out.toString();
    }

    final never = kinds.isEmpty ? '' : ', nigdy ${nor(kinds)}';
    String say(String who, {required bool one}) {
      // "nie mogą być", a rule, not "nie bywają", a habit (ChatGPT +
      // Gemini (second opinion), 2026-12-06; the words: Gemini).
      final be = one ? 'może być' : 'mogą być';
      if (areas.isEmpty) return '$who nigdy nie $be ${nor(kinds)}.';
      if (line.only) return '$who $be tylko ${joined(areas, 'i')}$never.';
      return '$who nie $be ${nor(areas)}$never.';
    }

    return plTie(switch (rule.rule) {
      BarredRule.animals => say('Renifery', one: false),
      BarredRule.outdoors => <String>[
        for (final p in rule.people) say(personName(c.people[p]), one: true),
      ].join(' '),
    });
  }

  /// Agent draft (GEN-071, 2026-12-05; TODO 142).
  @override
  String barredHere(CaseDef c, Barred rule, Mode mode) =>
      plTie(switch (rule.rule) {
        BarredRule.animals => 'Żaden renifer nie może tu być.',
        BarredRule.outdoors => <String>[
          for (final p in rule.people)
            '${personName(c.people[p])} nie może tu być.',
        ].join(' '),
      });
}
