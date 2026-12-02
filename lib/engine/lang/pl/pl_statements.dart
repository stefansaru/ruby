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
/// - Cats are counted as cats ("2 koty", "samiec", "samica") and the cast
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

/// True when [t] is denied: an odd number of "not" round it.
bool isDenied(CellTest t) => t is Not && !isDenied(t.inner);

mixin PlStatements on WordingBase, PlNames {
  /// The verb and what follows for [t], for a subject of gender and
  /// number [g]: "był w **kuchni**", "**nie** widziała **stołu**".
  String phrase(CaseDef c, CellTest t, G g, {bool neg = false}) {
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
        return phrase(c, inner, g, neg: !neg);
      case InArea(:final Set<int> areas):
        // "w kuchni", "w kuchni albo w ogrodzie"; denied: "ani".
        return '$be ${joined(<String>[for (final int a in areas) '${term('in', areaOf(c, a).prep)} **${areaOf(c, a).where}**'], neg ? 'ani' : 'albo')}';
      case OnKind(:final int kind):
        final o = objectOf(c, kind);
        return '$be ${term('on', o.prep ?? 'na')} '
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
        final line = row
            ? 'swoim **${term('line', 'rzędzie')}**'
            : 'swojej **${term('line', 'kolumnie')}**';
        return '$have ${object(k, genitive: neg)} w $line';
    }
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
      // "Wszystkie koty", or "Wszystkie zwierzaki" with the mouse.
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
  /// When the silent piece is a thing (a wallet, a star) and not
  /// somebody, every statement that counts it says so, as English does:
  /// `Clue.holds` counts it.
  @override
  String clue(CaseDef c, Clue clue, Mode mode, [Find? about]) =>
      finish(sentence(c, clue, mode, about));

  /// [clue] as a sentence, every term marked wherever it is said;
  /// [finish] keeps the first mark of each.
  String sentence(CaseDef c, Clue clue, Mode mode, Find? about) {
    final find = about ?? findOf(c, mode);
    // The noun of the thing, or null when the silent piece is somebody.
    final thing = find.named ? null : findNoun(find);
    final folk = folkOf(c, mode);
    final one = countedOf(c, mode, find);
    // "Licząc portfel jak osobę, ": the thing counts like anyone.
    final counting = thing == null
        ? ''
        : 'Licząc ${thing.acc} jak ${one.oneAcc}, ';
    String named(int p, Case kase) => thing != null && p == c.silent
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
        return '${upFirst(phrase(c, test, g))}.';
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
            if (b == 0) return '$wasCap w rzędzie $v niż $oNom.';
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
        return thing == null
            ? '$wasCap $alone w swoim ${term('area', 'obszarze')}.'
            : '$wasCap $alone w swoim ${term('area', 'obszarze')}; ${thing.gen} tam nie było.';
      case AloneWith(:final List<int> others):
        final gone = thing == null || others.contains(c.silent)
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
        final lead = thing != null && plain ? counting : '';
        final who = counted(sel, folk, one);
        final look = sel.trait == null
            ? ''
            : ' ${wearing(sel, several: count > 1)}';
        if (count == 0) {
          if (plain) {
            return 'W $his ${term('area', 'obszarze')} **nie** było nikogo '
                '${term('others', 'innego')}'
                '${thing == null ? '.' : '; ${thing.gen} też tam nie było.'}';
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
            '${phrase(c, test, g)}';
        return thing == null
            ? '$only.'
            : '$only; ${thing.nom} ${phrase(c, test, thing.g, neg: true)}.';
      case AllOthers(:final CellTest test):
        if (isDenied(test)) {
          // "Nikt oprócz niej nie był w kuchni, portfel też nie."
          final nobody = folk == Folk.cats
              ? '${capital(one.zaden)} ${one.one}'
              : 'Nikt';
          return '**${term('except', '$nobody oprócz')}** $him '
              '${phrase(c, test, G.m)}'
              '${thing == null ? '' : ', ${thing.nom} też nie'}.';
        }
        final (String all, G plural) = folk == Folk.cats
            ? ('Wszystkie ${one.few}', G.pn)
            : ('Wszyscy', G.pv);
        return '**${term('except', '$all oprócz')}** $him'
            '${thing == null ? '' : ', a także ${thing.nom},'} '
            '${phrase(c, test, plural)}.';
      case Count(:final CellTest test, :final int count):
        if (count == 0 && !isDenied(test)) {
          // "Nikt nie był na kłodzie, portfel też nie."
          final nobody = folk == Folk.cats
              ? '${capital(one.zaden)} ${one.one}'
              : 'Nikt';
          return '**${term('general', nobody)}** '
              '${phrase(c, test, G.m, neg: true)}'
              '${thing == null ? '' : ', ${thing.nom} też nie'}.';
        }
        final exactly = term(
          'general',
          thing == null ? 'Dokładnie' : 'dokładnie',
        );
        return '$counting$exactly **$count** ${one.after(count)} '
            '${phrase(c, test, one.verb(count))}.';
      case More(:final int more, :final int fewer):
        final word = term('general', thing == null ? 'Więcej' : 'więcej');
        return '$counting**$word** ${one.many} było ${inArea(c, more)} '
            'niż ${inArea(c, fewer)}.';
      case Group(who: final Selector sel, :final CellTest test):
        final (String all, G agrees) = everyone(
          sel,
          folk,
          denied: isDenied(test),
          base: one,
        );
        return '$all ${phrase(c, test, agrees)}.';
      case Negated(:final Clue inner):
        return 'To **fałsz**: ${sentence(c, inner, mode, about)}';
    }
  }

  @override
  String ruleLine(String rule) => 'Zasada: $rule';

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
    return out;
  }
}
