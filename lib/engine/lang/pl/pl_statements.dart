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
///   still say otherwise (TODO 142).
library;

import '../../clue.dart';
import '../../model.dart';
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
/// a statement quoted after a colon ("Zeznanie Carla: był obok stołu").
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
        return '$be ${joined(<String>[for (final int a in areas) '${term('in', areaOf(c, a).prep)} **${areaOf(c, a).where}**'], neg ? 'ani' : 'albo')}';
      case OnKind(:final int kind):
        final o = objectOf(c, kind);
        return '$be ${term('on', onPrep(c, kind, mode))} '
            '**${objectMark(c.kinds[kind], o.loc ?? o.nom)}**';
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
            ? ', ale **nie** ${byl(g)} ${onPrep(c, k, mode)} ${onIt(o.g)}'
            : '';
        return '$have ${object(k, genitive: neg)} w $line$notOn';
    }
  }

  /// "nim", "niej", "nich": the object of gender [g] after "na" or "w".
  String onIt(G g) => switch (g) {
    G.f => 'niej',
    G.pv || G.pn => 'nich',
    _ => 'nim',
  };

  /// What a square is not, or is, for the test [t] of a statement about
  /// the speaker's own square, with the square as the subject and in the
  /// present: "to pole nie jest w **rzędzie 3**", "na tym polu nie ma
  /// **krzesła**", "z tego pola nie widać **fontanny**" (tutorial audit
  /// B6, owner 2026-12-03: "Wrong square: this square is not in row 3";
  /// until then "tam nie była w rzędzie 3", which read backwards). [neg]
  /// denies it; without links, as a hint says it.
  String squareIs(CaseDef c, CellTest t, {bool neg = false}) {
    final is_ = neg ? '**nie** jest' : 'jest';
    final has = neg ? '**nie** ma' : 'ma';
    final ofGrid = c.grids.length > 1 ? ' swojej planszy' : '';
    String obj(int kind, {required bool genitive}) {
      final o = objectOf(c, kind);
      return '**${genitive ? o.gen : o.acc}**';
    }

    final String said;
    switch (t) {
      case Not(:final CellTest inner):
        return squareIs(c, inner, neg: !neg);
      case InArea(:final Set<int> areas):
        said =
            'to pole $is_ ${joined(<String>[for (final int a in areas) inArea(c, a)], neg ? 'ani' : 'albo')}';
      case OnKind(:final int kind):
        final o = objectOf(c, kind);
        said = neg
            ? 'na tym polu **nie** ma **${o.gen}**'
            : 'na tym polu ${o.g == G.pn || o.g == G.pv ? 'są' : 'jest'} '
                  '**${o.nom}**';
      case BesideKind(:final int kind, :final int? exactly):
        if (exactly == null) {
          said = 'to pole $is_ obok ${obj(kind, genitive: true)}';
        } else {
          final sides = exactly == 1 ? 'strony' : 'stron';
          said =
              'to pole $has ${obj(kind, genitive: neg)} z dokładnie '
              '**$exactly** $sides';
        }
      case FrontOf(:final bool door):
        said =
            'to pole $is_ przed **${plOpenings[door ? 'door' : 'window']!.$2}**';
      case InRow(:final row):
        said = 'to pole $is_ w **rzędzie ${row + 1}**$ofGrid';
      case InCol(:final col):
        said = 'to pole $is_ w **kolumnie ${col + 1}**$ofGrid';
      case InGrid(:final grid):
        said = 'to pole $is_ na planszy **${gridName(c, grid)}**';
      case OnBorder():
        said = 'to pole $is_ na **krawędzi** planszy';
      case GridCorner():
        said = 'to pole $is_ w **rogu** planszy';
      case AreaCorner():
        said = 'to pole $is_ w **rogu** swojego obszaru';
      case Sees(:final int kind):
        said =
            'z tego pola ${neg ? '**nie** ' : ''}widać '
            '${obj(kind, genitive: neg)}';
      case LineHas(kind: final int k, :final bool row):
        final line = row ? 'rzędzie' : 'kolumnie';
        final o = objectOf(c, k);
        said = neg
            ? 'w $line tego pola **nie** ma **${o.gen}**'
            : 'w $line tego pola ${o.g == G.pn || o.g == G.pv ? 'są' : 'jest'} '
                  '**${o.nom}**';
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
    final counting = find.named
        ? 'Licząc też ${thing.acc}, '
        : 'Licząc ${thing.acc} jak ${one.oneAcc}, ';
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
            return 'W $his ${term('area', 'obszarze')} **nie** było nikogo '
                '${term('others', 'innego')}; ${thing.gen} też tam nie było.';
          }
          final none = who.zadnegoInnego.split(' ');
          return 'W $his ${term('area', 'obszarze')} **nie** było ${none[0]} '
              '${term('others', none[1])} ${who.oneGen}$look.';
        }
        final body =
            'w $his ${term('area', 'obszarze')} ${byl(who.verb(count))} dokładnie **$count** '
            '${term('others', who.other(count))} ${who.after(count)}$look.';
        return lead.isEmpty ? capital(body) : '$lead$body';
      case OnlyOne(:final CellTest test):
        final only =
            '**${term('only', 'Tylko')}** ${male ? 'on' : 'ona'} '
            '${phrase(c, test, g, mode: mode)}';
        return '$only; ${thing.nom} ${phrase(c, test, thing.g, neg: true, mode: mode)}.';
      case AllOthers(:final CellTest test):
        if (isDenied(test)) {
          // "Nikt oprócz niej nie był w kuchni, portfel też nie."
          final nobody = folk == Folk.cats
              ? '${capital(one.zaden)} ${one.one}'
              : 'Nikt';
          return '**${term('except', '$nobody oprócz')}** $him '
              '${phrase(c, test, G.m, mode: mode)}, ${thing.nom} też nie.';
        }
        final (String all, G plural) = folk == Folk.cats
            ? ('Wszystkie ${one.few}', G.pn)
            : ('Wszyscy', G.pv);
        return '**${term('except', '$all oprócz')}** $him, a także '
            '${thing.nom}, ${phrase(c, test, plural, mode: mode)}.';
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
        final word = term('general', 'więcej');
        return '$counting**$word** ${one.many} było ${inArea(c, more)} '
            'niż ${inArea(c, fewer)}.';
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
    if (c.noTouch) {
      out.add('${noTouchWords(folkOf(c, mode))}, **nawet na ukos**.');
    }
    if (c.liar) out.add('Dokładnie **jedno** zeznanie jest **fałszywe**.');
    // The closed water of a Cats case (GEN-070; owner, 2026-12-04,
    // "Approve all"); plain, "Cats don't go in the water.", since
    // 2026-12-05 (owner, problem 86). Agent draft (TODO 142).
    // A cat may sit on furniture that blocks a person (GEN-073, 2026-12-05).
    if (mode == Mode.cat && c.climb.isNotEmpty) out.add(catsClimbRule());
    if (mode == Mode.cat && c.areas.any((AreaDef a) => a.closed)) {
      out.add('Koty nie wchodzą do wody.');
    }
    // Who is kept out of which areas (GEN-071; owner, 2026-12-05). Agent
    // draft (TODO 142).
    for (final b in c.barred) {
      out.add(barredRule(c, b, mode));
    }
    return <String>[for (final r in out) plTie(r)];
  }

  /// What the outdoors rule adds when it keeps its people off vehicles
  /// too (owner, 2026-12-05, "Merged into the rule"): "ani do pojazdów".
  String vehiclesTail(Barred rule) =>
      rule.kinds.isEmpty ? '' : ' ani do pojazdów';

  /// Agent draft (GEN-071, 2026-12-05; TODO 142).
  @override
  String barredRule(
    CaseDef c,
    Barred rule,
    Mode mode,
  ) => plTie(switch (rule.rule) {
    // With the vehicles too when the rule names them (2026-12-05; draft).
    BarredRule.animals =>
      rule.kinds.isEmpty
          ? 'Renifery nie wchodzą do domów, sklepów ani sal.'
          : 'Renifery nie wchodzą do domów, sklepów, sal ani pojazdów.',
    BarredRule.outdoors => <String>[
      for (final p in rule.people)
        '${personName(c.people[p])} nigdy nie wchodzi do środka${vehiclesTail(rule)}.',
    ].join(' '),
  });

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
