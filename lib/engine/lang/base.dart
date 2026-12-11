/// What every language needs and none has to translate: joining a list,
/// the label of a square, cutting a title into its parts, the marks.
/// A language extends this (or implements [Wording] from nothing).
library;

import '../clue.dart';
import '../lesson_people.dart';
import '../model.dart';
import '../objects.dart';
import '../story.dart';
import '../tier.dart';
import 'marks.dart';
import 'words.dart';

/// The letters with a mark of the eight languages, each with the plain
/// letter a list is sorted by when the language's alphabet does not keep
/// the two apart (French "é" is an "e"; `WordingBase.sortKey`).
const Map<String, String> plainLetters = <String, String>{
  'à': 'a', 'á': 'a', 'â': 'a', 'ã': 'a', 'ä': 'a', 'ă': 'a', 'ą': 'a', //
  'æ': 'ae', 'ç': 'c', 'ć': 'c',
  'è': 'e', 'é': 'e', 'ê': 'e', 'ë': 'e', 'ę': 'e',
  'ì': 'i', 'í': 'i', 'î': 'i', 'ï': 'i',
  'ł': 'l', 'ñ': 'n', 'ń': 'n',
  'ò': 'o', 'ó': 'o', 'ô': 'o', 'õ': 'o', 'ö': 'o', 'œ': 'oe',
  'ś': 's', 'ș': 's', 'ş': 's', 'ț': 't', 'ţ': 't',
  'ù': 'u', 'ú': 'u', 'û': 'u', 'ü': 'u',
  'ÿ': 'y', 'ź': 'z', 'ż': 'z',
};

/// How many objects of each kind each case has, worked out once a case.
final Expando<List<int>> _objectCounts = Expando<List<int>>('objectCounts');

/// How many objects of [kind] case [c] has: the drawn objects, each counted
/// once however many squares it covers (`objectGroups`; GEN-074).
int objectCount(CaseDef c, int kind) {
  final counts = _objectCounts[c] ??= () {
    final out = List<int>.filled(c.kinds.length, 0);
    for (final group in objectsOf(c)) {
      out[c.cells[group.first].kind]++;
    }
    return out;
  }();
  return kind < 0 || kind >= counts.length ? 0 : counts[kind];
}

/// True when case [c] has two objects or more of [kind] (each counted
/// once, [objectCount]): a rule line that names the kind then says it in
/// the plural, "Cats can sit on every object except the potted plants.",
/// "never on the chairs or the sleigh" (GEN-071, GEN-073; owner,
/// 2026-12-07, problem 127: "Should use plural if more than one"). Decided
/// here once; each language holds its own plural forms.
bool severalOf(CaseDef c, int kind) => objectCount(c, kind) > 1;

/// One line of an object's card in one story (GEN-078; owner, 2026-12-05,
/// "This mode only"): which it is is decided here, once for every
/// language ([WordingBase.objectUseLines]); each language says it
/// ([WordingBase.objectUse]).
enum ObjectUse {
  /// "People can be inside it." (a vehicle of one square).
  inside1,

  /// "People can be inside it, in the front or the back."
  inside2,

  /// "People can be inside it, in the front, the middle or the back."
  inside3,

  /// "People can only be on the seat at the back." (the tractor, V2).
  tractorSeat,

  /// "People can stand on it."
  standOn,

  /// "People can stand behind it." (a counter where staff stand,
  /// `ObjectKind.behind`; GEN-099, owner 2026-12-11).
  standBehind,

  /// "People can be in it." (an object one is in and not a vehicle: the
  /// bathtub, [inObjectKinds]; owner, 2026-12-07, problem 118).
  getIn,

  /// "Nobody can be here."
  nobody,

  /// "Cats can sit on top of it." (a vehicle, a kind of [CaseDef.climb]).
  catsOnTop,

  /// "Cats can sit on it." (anything else a cat may be on).
  catsOn,

  /// "No cat can be here."
  noCat,

  /// "Reindeer and Frosty can't be here." (a vehicle at Christmas, V3).
  reindeerFrosty,
}

/// What the line of one rule that keeps some of the cast out (GEN-071)
/// names in one case, decided here once for every language (owner,
/// 2026-12-05, problem 102: "cand caracterele au restrictii sa scriem care
/// sunt"; form "Shorter list"). [only] true: [areas] are the areas of the
/// case the rule leaves open ("Reindeer stay only in the Paddock"); false:
/// the areas it bars ("Reindeer don't go in the Shed"). [kinds] are the
/// kinds of object the rule keeps them off ([Barred.kinds]) of which the
/// case has one: the vehicles, and since problems 105 and 106 (owner,
/// 2026-12-05, "Ground-like things only") every seat but the ground-like
/// ones ("never on the chair or the sleigh").
class BarredLine {
  const BarredLine(this.only, this.areas, this.kinds);
  final bool only;
  final List<int> areas;
  final List<int> kinds;

  /// The rule bars nothing in this case: no line is said.
  bool get isEmpty => areas.isEmpty && kinds.isEmpty;
}

/// The line of [rule] in [c] (GEN-071 as amended on 2026-12-05): the
/// shorter of the list of the areas [rule] keeps its people out of and the
/// list of the others, the barred list on a tie; never "only" with no area
/// open. The areas are the rule's own ([Barred.areas], what
/// [CaseDef.barredFrom] reads); the kinds its own of which the case has at
/// least one object.
BarredLine barredLine(CaseDef c, Barred rule) {
  final barred = <int>[
    for (var a = 0; a < c.areas.length; a++)
      if (rule.areas.contains(a)) a,
  ];
  final open = <int>[
    for (var a = 0; a < c.areas.length; a++)
      if (!rule.areas.contains(a)) a,
  ];
  // A kind is named only when one of its squares lies in an area the rule
  // leaves open: an object wholly inside barred areas is kept off already,
  // and naming it says nothing (owner, 2026-12-07, problem 116, "Drop
  // objects outside the area": "Renii stau doar pe gheață, niciodată pe
  // taburet" with the stool in the Hut).
  final kinds = <int>[
    for (final k in rule.kinds)
      if (c.cells.any(
        (Cell cell) => cell.kind == k && !rule.areas.contains(cell.area),
      ))
        k,
  ];
  final only = open.isNotEmpty && open.length < barred.length;
  return BarredLine(only, only ? open : barred, kinds);
}

/// The shape of the cats' climbing line of one case (GEN-073 as amended
/// on 2026-12-05; owner, problem 102, form "List, or 'all but'").
enum ClimbForm {
  /// "Cats can also sit on the table, the shelf and the wardrobe."
  list,

  /// "Cats can sit on every object except the fridge."
  except,

  /// "Cats can sit on every object."
  every,
}

/// Whether case [c] has a bathtub on its grid: a Cats case then says its
/// water line with the bath ([WordingBase.catsWaterLine]; owner,
/// 2026-12-08, GEN-081).
bool hasBath(CaseDef c) {
  for (var k = 0; k < c.kinds.length; k++) {
    if (c.kinds[k].name == bathKind && objectCount(c, k) > 0) return true;
  }
  return false;
}

/// The kinds of object that float on the water and that the water line of
/// a Cats case names when a cat may sit on one (owner, 2026-12-09, R16:
/// "Cats don't go in the water, but they can sit in a boat." (raft
/// likewise); [floatOf]). By the English (UK) name of the kind. Not the
/// footbridge, a bridge (the ruling names the boat and the raft); not the
/// air mattress or the swim ring, which no cat may be on. The canoe since
/// the afternoon of 2026-12-09, when it became a cat seat (the cat table,
/// `output/cat_rules/audit_2026-12-09.md`).
const Map<String, CatFloat> catFloatKinds = <String, CatFloat>{
  'boat': CatFloat.boat,
  'raft': CatFloat.raft,
  'canoe': CatFloat.canoe,
};

/// What floats on the water of Cats case [c] that a cat may sit on: each
/// boat, raft or canoe standing in its water area (a closed area) with
/// [CaseDef.canBeOnKind], once each, in the order of [CatFloat]; empty when
/// nothing does (R16, GEN-070).
List<CatFloat> floatOf(CaseDef c) {
  final found = <CatFloat>{};
  for (final x in c.cells) {
    if (x.kind < 0 || !c.areas[x.area].closed) continue;
    if (!c.canBeOnKind(x.kind)) continue;
    final float = catFloatKinds[c.kinds[x.kind].name];
    if (float != null) found.add(float);
  }
  return <CatFloat>[
    for (final f in CatFloat.values)
      if (found.contains(f)) f,
  ];
}

/// [parts] as one list for a sentence: "a", "a or b", "a, b or c", with
/// [or] the language's word ("or", "oder", "sau"...). For the water line of
/// a Cats case ([Wording.catsWaterFloatRule]).
String orList(List<String> parts, String or) => parts.length < 2
    ? parts.join()
    : '${parts.sublist(0, parts.length - 1).join(', ')} $or ${parts.last}';

/// The cats' climbing line of [c]: its form and the kinds it names, or
/// null when the case has no furniture top ([CaseDef.climb] empty), and
/// then no line is said. Which object a cat may be on is the engine's own
/// [CaseDef.canBeOnKind]; only kinds with an object in the case count.
(ClimbForm, List<int>)? climbLine(CaseDef c) {
  if (c.climb.isEmpty) return null;
  final present = <int>[
    for (var k = 0; k < c.kinds.length; k++)
      if (objectCount(c, k) > 0) k,
  ];
  final off = <int>[
    for (final k in present)
      if (!c.canBeOnKind(k)) k,
  ];
  if (off.isEmpty) return (ClimbForm.every, const <int>[]);
  // The bath alone closed to cats: the water line says it ("not even the
  // bathtub", [hasBath]), so the climbing line lists the furniture tops
  // and does not say it again (owner, 2026-12-08: never the same thing
  // twice; "every object except the bathtub" until then).
  final bathOnly = off.length == 1 && c.kinds[off.single].name == bathKind;
  if (off.length == 1 && !bathOnly) return (ClimbForm.except, off);
  final climbs = <int>[
    for (final k in present)
      if (c.climb.contains(k)) k,
  ];
  return climbs.isEmpty ? null : (ClimbForm.list, climbs);
}

abstract class WordingBase extends Wording {
  const WordingBase();

  /// "Area: House", «Zonă: Casă» (owner, 2026-12-08, input/6). French
  /// spaces its colon (fr_glossary.dart).
  @override
  String areaCardTitle(String area) => '${termTitle('area')}: $area';

  /// "3 people" for the books: the count the case list says after its
  /// place and size ([packLine], which is given everyone on the grid, the
  /// silent piece included, and says one fewer), so that a book counts
  /// with the plurals the game uses (2026-12-08, APP-L10N-004). The list
  /// line ends in the count, after its last dot.
  @override
  String bookCast(int n, Mode mode) {
    final line = packLine('home', '5x5', n + 1, mode);
    return line.substring(line.lastIndexOf('·') + 1).trim();
  }

  /// A level as the contents list it after a chapter: the level's label in
  /// small letters ("very easy"). A language whose label is a noun keeps
  /// its capital in its own file.
  @override
  String bookLevel(Tier tier) => tierLabel(tier).toLowerCase();

  /// [s] without the bold marks: an area or object named in a rule line
  /// is plain, as the owner's approved lines have it (2026-12-05).
  String unbold(String s) => s.replaceAll('**', '');

  /// [s] with no mark at all, neither `**` nor links ([plainText]).
  String unmarked(String s) => plainText(s);

  /// What line [use] of an object's card says in [mode]: "People" for the
  /// detective, "Characters" at Christmas (GEN-078); [object] is its key, the
  /// English (UK) name of its kind, for a pronoun that agrees with it.
  String objectUse(ObjectUse use, Mode mode, String object);

  @override
  List<String> objectUseLines(CaseDef c, int kind, Mode mode) {
    final uses = objectUses(c, kind, mode);
    return <String>[
      for (final use in uses) objectUse(use, mode, c.kinds[kind].name),
      // One rule alone keeps its people off this kind: that rule's own
      // line ("No reindeer can be here.", "Frosty cannot be here."), the
      // one the area notes say (owner, 2026-12-09, R01; GEN-078).
      if (!uses.contains(ObjectUse.reindeerFrosty) &&
          !uses.contains(ObjectUse.nobody))
        for (final b in barringRules(c, kind)) barredHere(c, b, mode),
    ];
  }

  /// The rules of [c] that keep their people off object [kind] (GEN-071).
  List<Barred> barringRules(CaseDef c, int kind) => <Barred>[
    for (final b in c.barred)
      if (b.kinds.contains(kind)) b,
  ];

  /// Which lines the card of object [kind] of [c] has in [mode] (GEN-078).
  /// [ObjectUse.reindeerFrosty] only when both rules of the case, the
  /// reindeer's and Frosty's, keep their people off the kind (owner,
  /// 2026-12-09, R01: until then whenever either did, and in 44 cases
  /// Frosty stood on a kind whose card said he could not).
  List<ObjectUse> objectUses(CaseDef c, int kind, Mode mode) {
    final vehicle = isVehicle(c, kind);
    if (mode == Mode.cat && c.lost == null) {
      if (vehicle || c.climb.contains(kind)) {
        return const <ObjectUse>[ObjectUse.catsOnTop];
      }
      final use = c.kinds[kind].canOccupy ? ObjectUse.catsOn : ObjectUse.noCat;
      return <ObjectUse>[use];
    }
    // A rule of the case keeps reindeer or Frosty off this kind (GEN-071 as
    // amended, GEN-078; since problems 105 and 106 of 2026-12-05 the seats
    // too, not only the vehicles).
    final rules = <BarredRule>{for (final b in barringRules(c, kind)) b.rule};
    final barred =
        rules.contains(BarredRule.animals) &&
        rules.contains(BarredRule.outdoors);
    if (!vehicle) {
      final use = !c.kinds[kind].canOccupy
          ? ObjectUse.nobody
          : c.kinds[kind].behind
          ? ObjectUse.standBehind
          : inObjectKinds.contains(c.kinds[kind].name)
          ? ObjectUse.getIn
          : ObjectUse.standOn;
      return <ObjectUse>[
        use,
        if (barred && use != ObjectUse.nobody) ObjectUse.reindeerFrosty,
      ];
    }
    var squares = 1;
    for (final group in objectsOf(c)) {
      if (c.cells[group.first].kind == kind && group.length > squares) {
        squares = group.length;
      }
    }
    return <ObjectUse>[
      if (c.kinds[kind].name == 'tractor')
        ObjectUse.tractorSeat
      else
        switch (squares) {
          1 => ObjectUse.inside1,
          2 => ObjectUse.inside2,
          _ => ObjectUse.inside3,
        },
      if (barred) ObjectUse.reindeerFrosty,
    ];
  }

  // ---- small tools --------------------------------------------------

  /// [s] with a capital first letter.
  String capital(String s) =>
      s.isEmpty ? s : s[0].toUpperCase() + s.substring(1);

  /// "a", "a and b", "a, b and c" with this language's [joiner]; nothing
  /// for no items.
  String joined(List<String> items, String joiner) => switch (items.length) {
    0 => '',
    1 => items.first,
    _ =>
      '${items.sublist(0, items.length - 1).join(', ')} $joiner '
          '${items.last}',
  };

  /// [words] as a link to glossary term [id] (marks.dart).
  String term(String id, String words) => link(id, words);

  /// The glossary term of being on an object of [kind] of [c]: "behind"
  /// for a counter where staff stand (GEN-099), "on" for any other.
  String onTerm(CaseDef c, int kind) => c.kinds[kind].behind ? 'behind' : 'on';

  /// [words], which name object [kind], as a link to that object's card.
  /// The id carries the English name: it is the key of the card.
  String objectMark(ObjectKind kind, String words) => link(
    '$objectLink${kind.canOccupy ? 'sit' : 'block'}:${kind.name}',
    words,
  );

  /// [words], which name area [a] of the case, as a link to that area: a
  /// tap lights its squares (owner, 2026-12-07, problem 111).
  String areaMark(int a, String words) => link('$areaLink$a', words);

  /// [phrase] ("en la Guarnicionería", "w szopie", "pe salteaua de
  /// gimnastică"), its `**` marks taken out, with the words that name the
  /// thing linked to [id]: [name] where the phrase says it as it is
  /// (ignoring case, as whole words), else every word after the first, the preposition
  /// (a name said in another case or with its article joined). The words
  /// read the same (owner, 2026-12-07, problem 111).
  String linkIn(String phrase, String id, String name) {
    // A phrase that already links its area ("en la **[[area:1|Cocina]]**",
    // the statements' own since 2026-12-07) is linked afresh, as before.
    final plain = stripLinks(phrase).replaceAll('**', '');
    // The name as a whole word or words, not inside a longer one ("fotel"
    // in "fotelu").
    final whole = name.isEmpty
        ? null
        : RegExp(
            // Either apostrophe: "banc d’angle" is "banc d'angle".
            r'(?<![\p{L}\p{N}])' +
                RegExp.escape(name).replaceAll(RegExp("['’]"), "['’]") +
                r'(?![\p{L}\p{N}])',
            caseSensitive: false,
            unicode: true,
          ).allMatches(plain).lastOrNull;
    if (whole != null) {
      return '${plain.substring(0, whole.start)}'
          '${link(id, whole.group(0)!)}${plain.substring(whole.end)}';
    }
    final space = plain.indexOf(' ');
    return space < 0
        ? link(id, plain)
        : '${plain.substring(0, space + 1)}'
              '${link(id, plain.substring(space + 1))}';
  }

  /// Whether a Cats case [c] says its water line ([catsWaterLine]): when
  /// it has a water area (closed, GEN-070) or a bathtub on its grid (owner,
  /// 2026-12-08: "Cats don't go in the water, not even the bathtub.", so
  /// that a case with a bath and no furniture tops still tells the player;
  /// GEN-081).
  bool catsWaterSaid(CaseDef c) =>
      hasBath(c) || c.areas.any((AreaDef a) => a.closed);

  /// The word of [catsWaterRule] that says the water ("water", "apă"):
  /// the words the rule line links to the case's water.
  String get catsWaterWord;

  /// The word of [catsBathRule] and [catsWaterBathRule] that says the
  /// bathtub ("bathtub", "cadă", "wanny" in the case the Polish line
  /// needs): the words the rule line links to the bath's own card (owner,
  /// 2026-12-10, input/3, TODO 304: "cadă" a chip like "blat"; until then
  /// the bath lines linked nothing).
  String get catsBathWord;

  /// The word of [catsWaterFloatRule] that names float [f] ("raft",
  /// "plută", "tratwie" in the case the Polish line needs): the words the
  /// rule line links to the float's own card (owner, 2026-12-10, the Cats
  /// book, case 17, TODO 313: "please make the 'raft' bolded too").
  String catsFloatWord(CatFloat f);

  /// Which water line Cats case [c] says, before its links: with a
  /// bathtub [catsWaterBathRule] when it has a water area and
  /// [catsBathRule] when it has none (owner, 2026-12-09, B6; GEN-081);
  /// without one [catsWaterFloatRule] when a boat, a raft or a canoe a cat
  /// may sit on floats on its water ([floatOf]; owner, 2026-12-09, R16),
  /// else [catsWaterRule]. A case with a bath and a boat says the bath line
  /// (no place of Cats mode has both).
  String catsWaterPlain(CaseDef c) {
    final water = c.areas.any((AreaDef a) => a.closed);
    if (hasBath(c)) return water ? catsWaterBathRule : catsBathRule;
    final floats = floatOf(c);
    return floats.isEmpty ? catsWaterRule : catsWaterFloatRule(floats);
  }

  /// The cats' water rule as a rule line of case [c]: [catsWaterPlain]
  /// with [catsWaterWord] linked to the water, the one closed area of [c]
  /// (owner, 2026-12-07, problem 111: "Everywhere tappable"; a tap lights
  /// the water). The link is a [waterLink], which lights only the bare
  /// squares of that area, not a raft or a boat on it (owner, the same
  /// day, problem 121); of every closed area when the case has several
  /// (`water:3,5`: the cats' Farm has a Pond and a Stream since
  /// 2026-12-11, GEN-094). The water is left plain when [c] has no closed
  /// area, or when the word is not in the line. With a bathtub on the grid, [catsBathWord] is a
  /// link to the bath's card, as the climbing line links its objects
  /// (owner, 2026-12-10, TODO 304). The words read the same.
  String catsWaterLine(CaseDef c) {
    var line = catsWaterPlain(c);
    final closed = <int>[
      for (var a = 0; a < c.areas.length; a++)
        if (c.areas[a].closed) a,
    ];
    // Every water of the case: a Pond and its Stream since 2026-12-11
    // (GEN-094), the cats' Farm.
    if (closed.isNotEmpty) {
      line = _linkWord(line, catsWaterWord, '$waterLink${closed.join(',')}');
    }
    if (hasBath(c)) {
      line = _linkWord(line, catsBathWord, _kindLink(c, bathKind));
    }
    // The raft, the boat, the canoe a cat may sit on (TODO 313).
    for (final f in floatOf(c)) {
      final kind = catFloatKinds.entries.firstWhere((e) => e.value == f).key;
      line = _linkWord(line, catsFloatWord(f), _kindLink(c, kind));
    }
    return line;
  }

  /// The id a link to the object kind named [name] of [c] carries
  /// (`obj:sit:raft`, `obj:block:bathtub`; glossary.dart's `objectLinkOf`).
  static String _kindLink(CaseDef c, String name) {
    final kind = c.kinds.firstWhere((ObjectKind k) => k.name == name);
    return '$objectLink${kind.canOccupy ? 'sit' : 'block'}:$name';
  }

  /// [line] with the first whole [word] in it a link to [id]; [line]
  /// itself when the word is not there. Only the plain words are searched,
  /// never inside a link already made.
  static String _linkWord(String line, String word, String id) {
    final at = RegExp(
      r'(?<![\p{L}\p{N}\[|])' + RegExp.escape(word) + r'(?![\p{L}\p{N}|\]])',
      unicode: true,
    ).firstMatch(line);
    if (at == null) return line;
    return '${line.substring(0, at.start)}'
        '${link(id, at.group(0)!)}'
        '${line.substring(at.end)}';
  }

  /// [phrase] naming area [a] of [c], linked ([linkIn]).
  String areaIn(CaseDef c, int a, String phrase) => linkIn(
    phrase,
    '$areaLink$a',
    name(NameKind.area, c.areas[a].name, place: c.setting),
  );

  /// [phrase] naming object [kind] of [c], linked to its card ([linkIn]).
  String objectIn(CaseDef c, int kind, String phrase) => linkIn(
    phrase,
    '$objectLink${c.kinds[kind].canOccupy ? 'sit' : 'block'}:'
    '${c.kinds[kind].name}',
    name(NameKind.object, c.kinds[kind].name),
  );

  /// True when case [c] has exactly one object of [kind], an object that
  /// covers two or three squares counted once: a sentence then names it
  /// with the definite article, "on the **rug**", "pe **covor**" (GEN-074;
  /// owner, 2026-12-05, problem 92: "If there is a single object shouldn't
  /// say "a rug" but instead "the rug""). Two or more keep "a".
  bool onlyOne(CaseDef c, int kind) => objectCount(c, kind) == 1;

  /// True when somebody on object [kind] of [c], told in [mode], is IN it:
  /// a person or a Christmas character in a vehicle ("She was in the car.",
  /// "Era în mașină."); a cat is on it ("She was on the car."). GEN-078;
  /// owner, 2026-12-05: "cats can be both on ("pe") the "vehicles", while
  /// people can be "inside" the vehicles".
  bool insideVehicle(CaseDef c, int kind, Mode mode) =>
      isVehicle(c, kind) && !(mode == Mode.cat && c.lost == null);

  /// A finished sentence: a term is linked where it is first said.
  String finish(String marked) => firstLinks(marked);

  /// A square by its column and row, both from 0, as this language says
  /// it inside a sentence: "column 2, row 3" for (1, 2).
  String squareName(int col, int row);

  @override
  String square(CaseDef c, int cell) {
    final x = c.cells[cell];
    final named = squareName(x.col, x.row);
    return c.grids.length > 1
        ? '$named (${name(NameKind.grid, c.grids[x.grid].label)})'
        : named;
  }

  /// What the lesson placeholder `{sq:D3}` stands for: the name of that
  /// square of [c], or null when the case has no such square.
  String? lessonSquareWord(CaseDef c, String? key) {
    final cell = key == null ? -1 : lessonSquare(c, key);
    return cell < 0 ? null : square(c, cell);
  }

  /// The lost bell of Christmas is shown as "Sleigh bell" (owner, 2026-12-03,
  /// the tutorial audit B8). The data keeps "Bell": it is the key by which
  /// the art (lost_bell.png) and the other languages' tables find the thing.
  @override
  String personName(Person person) =>
      person.isLost && person.name == 'Bell' ? 'Sleigh bell' : person.name;

  /// Statement [clue] of case [c] denied, as the middle of a sentence:
  /// its own sentence for the opposite ([negate]), without its full stop
  /// and with a small first letter ("she was not beside a **fence**").
  /// Null for a statement that is not about the speaker's own square
  /// alone (not an [Is]): its denial is no plain sentence. Used by
  /// [Wording.wrongSquare] (owner, 2026-12-02).
  String? denied(CaseDef c, Clue clue, Mode mode) {
    if (clue is! Is) return null;
    var said = stripLinks(this.clue(c, negate(clue), mode)).trim();
    if (said.endsWith('.')) said = said.substring(0, said.length - 1);
    final first = said.indexOf(RegExp('[^*]'));
    if (first < 0) return said;
    return said.substring(0, first) +
        said[first].toLowerCase() +
        said.substring(first + 1);
  }

  // ---- names that depend on the place --------------------------------

  /// The entry of [table] for [key] as it is said in [place]: the entry
  /// keyed "place|key" ("ship|Cabin") when the table has one, else the
  /// entry for the key wherever it stands; null when it has neither.
  ///
  /// This is how a language gives an area its own word in one place
  /// (2026-12-01): a "Cabin" is a hut in the forest and a room on the
  /// ship, and one word for both is wrong in one of them. The general
  /// entry stays: it is what a name without a place gets, and what
  /// [Wording.knows] looks for.
  T? placed<T>(Map<String, T> table, String key, String? place) =>
      (place == null ? null : table['$place|$key']) ?? table[key];

  // ---- sorting -------------------------------------------------------

  /// Letters this language's alphabet keeps apart from their base letter,
  /// each with what it sorts as: Spanish `'ñ': 'n~'` puts "ñ" after every
  /// "n". A letter that is not here loses its mark ([plainLetters]).
  Map<String, String> get sortLetters => const <String, String>{};

  @override
  String sortKey(String name) {
    final out = StringBuffer();
    for (final rune in name.toLowerCase().runes) {
      final letter = String.fromCharCode(rune);
      out.write(sortLetters[letter] ?? plainLetters[letter] ?? letter);
    }
    return out.toString();
  }

  // ---- titles -------------------------------------------------------

  /// "The Curious Coffee Mug" cut into ("Curious", "Coffee Mug"); null for
  /// a title that is not "The", one word, and a noun.
  (String, String)? titleParts(String stored) {
    if (!stored.startsWith('The ')) return null;
    final rest = stored.substring(4);
    final space = rest.indexOf(' ');
    if (space <= 0 || space == rest.length - 1) return null;
    return (rest.substring(0, space), rest.substring(space + 1));
  }

  /// A title from its parts in this language; called only when both are
  /// known ([knows]). English: "The Curious Coffee Mug".
  String titleFrom(String adjective, String noun);

  /// [title] (made by [titleFrom]) followed by "in" the area [area] in this
  /// language: "The Peculiar Ruby in the Bakery" (GEN-033 as amended on
  /// 2026-12-03; owner: "Keep, but add a place word"). Called only when
  /// the area is known ([knows]).
  String titleIn(String title, String area);

  @override
  String caseTitle(String caseId, String stored) {
    if (isLessonId(caseId)) return lessonString(stored, caseId);
    // "The Peculiar Ruby in the Bakery": the area after the last " in the ".
    final at = stored.lastIndexOf(' in the ');
    final head = at < 0 ? stored : stored.substring(0, at);
    final area = at < 0 ? null : stored.substring(at + 8);
    final parts = titleParts(head);
    if (parts == null ||
        !knows(NameKind.titleAdjective, parts.$1) ||
        !knows(NameKind.titleNoun, parts.$2) ||
        (area != null && !knows(NameKind.area, area))) {
      return stored;
    }
    final title = titleFrom(parts.$1, parts.$2);
    return area == null ? title : titleIn(title, area);
  }

  // ---- lessons ------------------------------------------------------

  /// The text of [table] for the lesson line [english]: the entry for
  /// that line in that lesson ("lesson-03|Place {A}") when there is one,
  /// else the entry for the line wherever it stands; null when the table
  /// has neither. A table is keyed by the English line, so a line that
  /// changes in English loses its translation, and a test says so.
  String? lessonEntry(
    Map<String, String> table,
    String english,
    String? lessonId,
  ) =>
      (lessonId == null ? null : table['$lessonId|$english']) ?? table[english];

  /// The person behind a lesson placeholder's letter, or null.
  Person? lessonPersonOf(CaseDef c, String key) {
    final p = key.length == 1 ? lessonPerson(c, key) : -1;
    return p < 0 || p == c.silent ? null : c.people[p];
  }

  /// A name of a lesson's cast in [form]; the name itself unless a
  /// language declines names.
  String personForm(Person person, String? form) => personName(person);

  @override
  Set<String> get sameAsEnglish => const <String>{};

  // ---- finds --------------------------------------------------------

  /// The key and kind of what [find] is called by: a lost thing at
  /// Christmas, one of the twenty finds of the detective and the cats
  /// otherwise.
  NameKind findKind(Find find) =>
      lostThings.contains(find.key) ? NameKind.lost : NameKind.find;
}
