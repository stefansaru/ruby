/// The glossary: every word of a statement that has one fixed meaning
/// (docs/GameRules.md section 4), with a short explanation and a small
/// picture.
///
/// A picture is a tiny scene in the case text format plus one clue. The
/// squares it lights are not written down: [TermPicture] asks the clue
/// itself where its speaker could be, so a picture cannot disagree with
/// the rule it explains.
///
/// Nothing here is in any language: a term's title and explanation are the
/// active wording's (lang/words.dart), and the words of a statement that
/// open a term are marked by the wording that wrote the sentence
/// (lang/marks.dart). [termsOfClue] says WHICH terms a statement uses.
library;

import 'case_text.dart';
import 'clue.dart';
import 'lang/base.dart' show plainLetters;
import 'lang/lang.dart';
import 'lesson_people.dart';
import 'logic_solver.dart' show Technique;
import 'model.dart';
import 'objects.dart' show catWaterSquares, holdsWater;
import 'story.dart';

export 'lang/marks.dart' show ClueSpan, areaLink, objectLink, waterLink;

class Term {
  const Term(
    this.id, {
    this.scene,
    this.places = '',
    this.no = const <String>[],
    this.linked = true,
    this.whole = false,
  });

  final String id;

  /// The word as a heading, in the language in use: "Beside".
  String get title => words.termTitle(id);

  /// The body of a small case (areas, kinds, one or two grids, people and
  /// one `clue` line whose speaker is A), or null for a term without a
  /// picture.
  final String? scene;

  /// Where the other people of the picture stand: "B=B3 V=D4".
  final String places;

  /// Squares the picture crosses out: the ones a newcomer would wrongly
  /// expect to count. Each is checked to be a square the clue refuses.
  final List<String> no;

  /// False for a term no statement says: a case rule.
  final bool linked;

  /// True for a picture of the board itself: every square lit, nobody on
  /// it, nothing crossed out, no statement under it (2026-12-08, the
  /// review of the en-US book: the "Grid" picture told the edge clue again
  /// with crosses that nothing explained; owner, "highlight the whole
  /// board").
  final bool whole;
}

const String _people2 = '''
person A Anna f
silent V Vera f''';

const String _people3 = '''
person A Anna f
person B Ben m
silent V Vera f''';

const String _oneArea = '''
area K Kitchen
grid Home 4 4
K.. K.. K.. K..
K.. K.. K.. K..
K.. K.. K.. K..
K.. K.. K.. K..''';

const List<Term> _words = <Term>[
  Term('rowcol', scene: '$_oneArea\n$_people2\nclue A is col 3'),
  // The board itself and its rooms (owner, 2026-12-02): every "grid" and
  // "area" a sentence says opens one of these two. The grid's picture is
  // the whole board, every square lit (owner, 2026-12-08; until then Ben
  // stood on B2 and the edge clue lit the edge, his row and column out).
  // Its clue is only the one a statement linking "grid" says.
  Term(
    'grid',
    scene:
        '''
area K Kitchen
area G Garden
grid Home 4 4
K.. K.. G.. G..
K.. K.. G.. G..
K.. K.. G.. G..
K.. K.. G.. G..
$_people2
clue A is border''',
    whole: true,
  ),
  // The area's picture: three rooms of odd shapes; nobody else may share
  // the speaker's, however far its walls reach.
  Term(
    'area',
    scene:
        '''
area K Kitchen
area G Garden
area H Hall
grid Home 4 4
K.. K.. K.. G..
K.. H.. H.. G..
K.. H.. G.. G..
H.. H.. G.. G..
$_people3
clue A others any 0''',
    places: 'B=A1 V=D4',
    no: <String>['C3'],
  ),
  Term(
    'in',
    scene:
        '''
area K Kitchen
area G Garden
grid Home 4 4
K.. K.. G.. G..
K.. K.. G.. G..
K.. G.. G.. G..
G.. G.. G.. G..
$_people2
clue A is in K''',
    no: <String>['C1', 'B3'],
  ),
  Term(
    'on',
    scene:
        '''
area K Kitchen
kind c sit stool
kind t block small table
grid Home 4 4
K.. K.. K.. K..
K.. Kc. K.. K..
K.. K.. Kt. K..
K.. K.. K.. K..
$_people2
clue A is on c''',
    no: <String>['C3'],
  ),
  // A counter where staff stand (GEN-099; owner, 2026-12-11: "behind the
  // counter"): its own squares are behind it; the squares in front of it
  // are not.
  Term(
    'behind',
    scene:
        '''
area S Shop
kind q behind till counter
grid Home 4 4
S.. S.. S.. S..
S.. Sqa Sqa S..
S.. S.. S.. S..
S.. S.. S.. S..
$_people2
clue A is on q''',
    // Anna behind it, her head over its top (owner, 2026-12-12 22:18: the
    // card "lacks a proper image"; input/behind_1.png).
    places: 'A=B2',
    no: <String>['B3', 'C3'],
  ),
  Term(
    'beside',
    scene:
        '''
area K Kitchen
area G Garden
kind t block small table
grid Home 4 4
K.. K.. K.. G..
K.. K.. Kt. G..
K.. K.. K.. G..
G.. G.. G.. G..
$_people2
clue A is beside t''',
    no: <String>['D2', 'B1', 'B3'],
  ),
  Term(
    'sides',
    scene:
        '''
area G Garden
kind e block tree
grid Home 4 4
G.. Ge. G.. G..
Ge. G.. G.. G..
G.. G.. Ge. G..
G.. G.. G.. Ge.
$_people2
clue A is beside e x2''',
    no: <String>['C2'],
  ),
  Term(
    'front',
    scene:
        '''
area K Kitchen
area G Garden
grid Home 4 4
K.. K.. G.. G..
K.. K.. G.. G..
K.. K.. G.. G..
K.. K.. G.. G..
open Home 1 2 N window
open Home 3 2 E door
$_people2
clue A is front door''',
    no: <String>['B1'],
  ),
  Term(
    'edge',
    scene: '$_oneArea\n$_people2\nclue A is border',
    no: <String>['B2'],
  ),
  Term(
    'corner',
    scene: '$_oneArea\n$_people2\nclue A is corner',
    no: <String>['B1'],
  ),
  Term(
    'areacorner',
    scene:
        '''
area K Kitchen
area G Garden
grid Home 4 4
K.. K.. K.. G..
K.. K.. G.. G..
K.. K.. G.. G..
G.. G.. G.. G..
$_people2
clue A is areacorner''',
    no: <String>['B1', 'C3'],
  ),
  Term(
    'line',
    scene:
        '''
area K Kitchen
kind t block small table
grid Home 4 4
K.. K.. K.. K..
K.. K.. Kt. K..
K.. K.. K.. K..
K.. K.. K.. K..
$_people2
clue A is line row t''',
    no: <String>['C1'],
  ),
  Term(
    'see',
    scene:
        '''
area K Kitchen
area G Garden
kind t block small table
kind p block plant
grid Home 4 4
K.. K.. Kt. K..
K.. K.. K.. K..
K.. K.. Kp. K..
G.. G.. G.. G..
$_people2
clue A is sees t''',
    no: <String>['C4', 'B2'],
  ),
  Term(
    'above',
    scene: '$_oneArea\n$_people3\nclue A dir B -1 0',
    places: 'B=B3',
    no: <String>['A4'],
  ),
  Term(
    'left',
    scene: '$_oneArea\n$_people3\nclue A dir B 0 -1',
    places: 'B=C2',
    no: <String>['D1'],
  ),
  Term(
    'both',
    scene: '$_oneArea\n$_people3\nclue A dir B -1 1',
    places: 'B=B3',
    no: <String>['A1', 'C4'],
  ),
  Term(
    'exactly',
    scene: '$_oneArea\n$_people3\nclue A offset B -2 *',
    places: 'B=B4',
    no: <String>['A1', 'A3'],
  ),
  Term(
    'diagonal',
    scene: '$_oneArea\n$_people3\nclue A diag B',
    places: 'B=B2',
    no: <String>['A4'],
  ),
  Term(
    'steps',
    scene: '$_oneArea\n$_people3\nclue A dist B 3',
    places: 'B=A1',
    no: <String>['B2'],
  ),
  Term(
    'samearea',
    scene:
        '''
area K Kitchen
area G Garden
grid Home 4 4
K.. K.. K.. G..
K.. K.. K.. G..
K.. K.. K.. G..
G.. G.. G.. G..
$_people3
clue A with B''',
    places: 'B=A1',
    no: <String>['D2'],
  ),
  Term(
    'alone',
    scene:
        '''
area K Kitchen
area G Garden
area H Hall
grid Home 4 4
K.. K.. G.. G..
K.. K.. G.. G..
H.. H.. H.. H..
H.. H.. H.. H..
$_people3
clue A alone''',
    places: 'B=A1 V=B3',
    no: <String>['B2', 'C4'],
  ),
  Term(
    'alonewith',
    scene:
        '''
area K Kitchen
area G Garden
area H Hall
grid Home 4 4
K.. K.. G.. G..
K.. K.. G.. G..
H.. H.. H.. H..
H.. H.. H.. H..
$_people3
clue A alonewith B''',
    places: 'B=A1 V=C3',
    no: <String>['D2'],
  ),
  Term(
    'others',
    scene:
        '''
area K Kitchen
area G Garden
area H Hall
grid Home 4 4
K.. K.. G.. G..
K.. K.. G.. G..
H.. H.. H.. H..
H.. H.. H.. H..
$_people3
clue A others any 1''',
    places: 'B=A1 V=C3',
    no: <String>['D2'],
  ),
  Term(
    'only',
    scene:
        '''
area K Kitchen
kind c sit stool
grid Home 4 4
K.. Kc. K.. K..
K.. K.. K.. Kc.
K.. K.. K.. K..
Kc. K.. K.. K..
$_people3
clue A only on c''',
    places: 'B=C3 V=D4',
  ),
  Term(
    'twogrids',
    scene:
        '''
area K Kitchen
area B Bedroom
grid Downstairs 3 3
K.. K.. K..
K.. K.. K..
K.. K.. K..
grid Upstairs 3 3
B.. B.. B..
B.. B.. B..
B.. B.. B..
$_people3
clue A samegrid B''',
    places: 'B=1:B2',
  ),
  Term(
    'position',
    scene:
        '''
area K Kitchen
area B Bedroom
grid Downstairs 3 3
K.. K.. K..
K.. K.. K..
K.. K.. K..
grid Upstairs 3 3
B.. B.. B..
B.. B.. B..
B.. B.. B..
$_people3
clue A samepos B''',
    places: 'B=1:B2',
  ),
  Term('except'),
  Term('general'),
  Term('notouch', linked: false),
  Term('liar', linked: false),
  // The cards a long press on a door or a window opens (owner, 2026-12-11:
  // "longpressing on the doors and windows should explain what they are";
  // open and closed doors, GEN-097). No statement says them.
  Term('opendoor', linked: false),
  Term('closeddoor', linked: false),
  Term('window', linked: false),
];

/// Every card of the glossary: the words, then one card per way of
/// thinking a hint step can be, which the label of the step names and
/// opens (owner, 2026-12-11, batch 9: "a label per hint step with a
/// glossary card per technique"; docs/Techniques.md). No statement says
/// a technique.
final List<Term> glossary = List<Term>.unmodifiable(<Term>[
  ..._words,
  for (final t in Technique.values) Term(techniqueTerm(t), linked: false),
]);

/// The id of the glossary's card of technique [t]: `tech_counting`.
String techniqueTerm(Technique t) => 'tech_${t.name}';

/// The term a long press on [cell] of [c] opens when the square holds no
/// object: the card of a door or a window on one of its sides (owner,
/// 2026-12-11: "longpressing on the doors and windows should explain what
/// they are"). A door before a window, then the sides in the order north,
/// east, south, west; null for a square beside neither.
String? openingLinkAt(CaseDef c, int cell) =>
    switch (openingOfLongPress(c, cell)) {
      null => null,
      Opening(isDoor: false) => 'window',
      Opening(closed: true) => 'closeddoor',
      _ => 'opendoor',
    };

/// The door or window a long press on [cell] of [c] opens the card of
/// ([openingLinkAt]), and the board lights (owner, 2026-12-13, 12.jpeg: "a
/// long press on a window or a door highlights it (as objects and areas
/// are)"): a door before a window, then the sides in the order north,
/// east, south, west; null for a square beside neither.
Opening? openingOfLongPress(CaseDef c, int cell) {
  Opening? found;
  for (final s in Side.values) {
    final o = c.openingAt(cell, s);
    if (o == null) continue;
    if (o.isDoor) return o;
    found ??= o;
  }
  return found;
}

/// The object behind a link id: its name and whether someone can be on it.
/// Null when [id] is a term's.
({String name, bool sit})? objectOfLink(String id) {
  if (!id.startsWith(objectLink)) return null;
  final rest = id.substring(objectLink.length);
  final at = rest.indexOf(':');
  return (name: rest.substring(at + 1), sit: rest.substring(0, at) == 'sit');
}

/// The squares of every object on the grids of [c] of the kind behind link
/// [id] (APP-UX-004, owner 2026-12-04: the object whose card is up is
/// ringed on the grid). Empty for a term's id, and for an object [c] does
/// not have.
Set<int> objectSquares(CaseDef c, String id) {
  final object = objectOfLink(id);
  if (object == null) return const <int>{};
  return <int>{
    for (final x in c.cells)
      if (x.kind >= 0 && c.kinds[x.kind].name == object.name) x.index,
  };
}

/// The id a link to area [a] of a case carries (owner, 2026-12-07,
/// problem 111: the areas a rule line names are tappable).
String areaLinkOf(int a) => '$areaLink$a';

/// The id the word for the water in the cats' water line carries: the
/// water of area [a], the case's closed area (GEN-070; owner, 2026-12-07,
/// problem 121).
String waterLinkOf(int a) => '$waterLink$a';

/// The areas a [waterLink] names: one, or several where the case has more
/// than one water (`water:3,5`, GEN-094); empty for any other id.
List<int> waterAreasOf(String id) => !id.startsWith(waterLink)
    ? const <int>[]
    : <int>[
        for (final s in id.substring(waterLink.length).split(','))
          ?int.tryParse(s),
      ];

/// The area of a case behind link [id], or null when [id] is not an
/// area's. A [waterLink] is its area's too: it opens the same card, of its
/// first area when it names several.
int? areaOfLink(String id) => id.startsWith(areaLink)
    ? int.tryParse(id.substring(areaLink.length))
    : waterAreasOf(id).firstOrNull;

/// The squares of the area behind link [id] on the grids of [c], which a
/// tap on its name lights (APP-UX-004, problem 111). For a [waterLink]
/// every square the cats' water rule keeps a cat off ([catWaterSquares]):
/// the water of every closed area with the ducks and reeds in it, and the
/// objects that hold water (owner, 2026-12-12, input/8, GEN-101: "the
/// ducks' squares included"); never a raft or a boat on it (owner,
/// 2026-12-07, problem 121: "we should highlight only the water squares,
/// not the raft squares"). From problem 121 until 2026-12-12 only the bare
/// squares. Empty for any other id, and for an area [c] does not have.
Set<int> areaSquares(CaseDef c, String id) {
  if (id.startsWith(waterLink)) return catWaterSquares(c);
  final area = areaOfLink(id);
  if (area == null || area < 0 || area >= c.areas.length) {
    return const <int>{};
  }
  return <int>{
    for (final x in c.cells)
      if (x.area == area) x.index,
  };
}

/// The card link [id] opens in case [c]: [id] itself, except a [waterLink]
/// of a case with no water area (only objects that hold water, GEN-101),
/// which opens the card of its first such object, whose card says it holds
/// water.
String cardOfLink(CaseDef c, String id) {
  if (!id.startsWith(waterLink) || areaOfLink(id) != null) return id;
  for (final x in c.cells) {
    if (holdsWater(c, x.kind)) return objectLinkOf(c.kinds[x.kind]);
  }
  return id;
}

/// The link of the object on square [cell] of [c], whose card a long press
/// there opens, or null for a square with no object (owner, 2026-12-04:
/// "when longpressing on any cell of the grid we should describe what the
/// object in that cell is, if there is an object, if not then nothing
/// should happen"; APP-UX-004, APP-GAM-017). Any object, one a person can
/// be on or one that blocks; a square of an object of several squares
/// gives that object's link. From earlier the same day until this ruling
/// only an object that blocks had one (docs/History.md).
String? objectLinkAt(CaseDef c, int cell) {
  final kind = c.cells[cell].kind;
  if (kind < 0) return null;
  return objectLinkOf(c.kinds[kind]);
}

/// The term with [id]; throws when there is none.
Term termOf(String id) => glossary.firstWhere((Term t) => t.id == id);

/// The explanation of [term] in the story of [mode], in the language in
/// use.
String termText(Term term, [Mode mode = Mode.detective]) =>
    words.termText(term.id, mode);

/// The picture of a term: its scene, who stands where, and the squares the
/// clue allows its speaker.
class TermPicture {
  TermPicture._(
    this.c,
    this.clue,
    this.placed,
    this.yes,
    this.no, {
    this.whole = false,
  });

  /// The picture of [term], or null when it has none.
  static TermPicture? of(Term term) {
    final body = term.scene;
    if (body == null) return null;
    final c = parseCase(
      'case glossary-${term.id}\ntitle ${term.title}\nsetting home\n$body',
    );
    final clue = c.clues.single;
    final placed = <int, int>{};
    for (final part in term.places.split(' ')) {
      if (part.isEmpty) continue;
      final at = part.indexOf('=');
      final who = c.people.indexWhere(
        (Person p) => p.id == part.substring(0, at),
      );
      final cell = lessonSquare(c, part.substring(at + 1));
      if (who < 0 || cell < 0) {
        throw ArgumentError.value(part, 'places', 'in term ${term.id}');
      }
      placed[who] = cell;
    }
    final subject = clue.subject!;
    if (term.whole) {
      return TermPicture._(
        c,
        clue,
        const <int, int>{},
        <int>{
          for (final cell in c.cells)
            if (c.canOccupy(cell.index)) cell.index,
        },
        const <int>{},
        whole: true,
      );
    }
    // A statement about company reads everybody's square.
    final needsAll = clue is! Is && clue is! Rel;
    if (needsAll && placed.length != c.people.length - 1) {
      throw ArgumentError.value(
        term.places,
        'places',
        'term ${term.id} must place everyone but the speaker',
      );
    }
    final pos = List<int>.filled(c.people.length, -1);
    placed.forEach((int p, int cell) => pos[p] = cell);
    final yes = <int>{};
    for (final cell in c.cells) {
      final x = cell.index;
      if (!c.canOccupy(x)) continue;
      // The speaker herself may be shown on one of her squares ("Behind",
      // 2026-12-12); only the others rule squares out.
      if (placed.entries.any(
        (MapEntry<int, int> e) =>
            e.key != subject && (e.value == x || c.conflict(x, e.value)),
      )) {
        continue;
      }
      pos[subject] = x;
      if (clue.holds(c, pos)) yes.add(x);
    }
    final no = <int>{
      for (final String square in term.no) lessonSquare(c, square),
    };
    return TermPicture._(c, clue, placed, yes, no);
  }

  final CaseDef c;
  final Clue clue;

  /// Person index to square, for everyone the picture shows.
  final Map<int, int> placed;

  /// Where the speaker could be.
  final Set<int> yes;

  /// The squares crossed out.
  final Set<int> no;

  /// A picture of the whole board ([Term.whole]): no statement is shown
  /// under it.
  final bool whole;

  /// The statement the picture is of, as a card would show it.
  String example([Mode mode = Mode.detective]) => stripLinks(_marked(mode));

  /// The same statement cut into pieces, its glossary words linked.
  List<ClueSpan> linked([Mode mode = Mode.detective]) => spansOf(_marked(mode));

  /// A Christmas example is told with a Christmas lost thing, so that no
  /// card at Christmas speaks of the ruby (exploratory test, 2026-12-07:
  /// "the ruby was not there" on the Area card of a Christmas case). Until
  /// that day Christmas borrowed the detective telling, as the example
  /// cases have no lost thing of their own.
  String _marked(Mode mode) => mode == Mode.christmas && c.lost == null
      ? words.clue(c.copyWith(lost: lostThings.first), clue, mode)
      : words.clue(c, clue, mode);
}

/// The ids of the terms the sentence of [clue] uses, in reading order of
/// importance. [c] is the case the sentence is said in: with two grids a
/// row or a column is named with "her grid" (null: one grid).
List<String> termsOfClue(Clue clue, [CaseDef? c]) {
  final two = c != null && c.grids.length > 1;
  final out = <String>[];
  void add(String id) {
    if (!out.contains(id)) out.add(id);
  }

  void test(CellTest t) {
    switch (t) {
      case Not(:final CellTest inner):
        test(inner);
      case InArea():
        add('in');
      // "behind the till counter" for a counter where staff stand
      // (GEN-099); with no case, "on".
      case OnKind(:final int kind):
        add(c != null && c.kinds[kind].behind ? 'behind' : 'on');
      case BesideKind(:final int? exactly):
        add(exactly == null ? 'beside' : 'sides');
      case FrontOf():
        add('front');
      case InRow() || InCol():
        add('rowcol');
        // "in row 2 of her grid": with two grids a line is the speaker's.
        if (two) add('twogrids');
      case InGrid():
        add('twogrids');
      case OnBorder():
        add('edge');
        add('grid');
      case GridCorner():
        add('corner');
        add('grid');
      case AreaCorner():
        add('areacorner');
        add('area');
      case Sees():
        add('see');
      case LineHas():
        add('line');
    }
  }

  void walk(Clue c) {
    switch (c) {
      case Is(test: final CellTest t):
        test(t);
      case Rel(:final RelKind kind, :final int? a, :final int? b):
        switch (kind) {
          case RelKind.direction:
            if (a != 0 && b != 0) {
              add('both');
            } else {
              add(b == 0 ? 'above' : 'left');
            }
          case RelKind.offset:
            add('exactly');
          case RelKind.diagonal:
            add('diagonal');
          case RelKind.sameArea || RelKind.notSameArea:
            add('samearea');
          case RelKind.sameGrid:
            add('twogrids');
          case RelKind.samePosition:
            add('position');
            add('twogrids');
          case RelKind.distance:
            add('steps');
        }
      case Alone():
        add('alone');
        add('area');
      case AloneWith():
        add('alonewith');
        add('area');
      case Others():
        add('others');
        add('area');
      case OnlyOne(test: final CellTest t):
        add('only');
        test(t);
      case AllOthers(test: final CellTest t):
        add('except');
        test(t);
      case Count(test: final CellTest t):
        add('general');
        test(t);
      case More():
        add('general');
      case Group(test: final CellTest t):
        add('general');
        test(t);
      case Negated(:final Clue inner):
        walk(inner);
    }
  }

  walk(clue);
  return out;
}

/// The objects the sentence of [clue] names: indexes into
/// [CaseDef.kinds]. A wording links an object's name where it writes it
/// bold, so the links of a sentence are among these.
Set<int> objectsOfClue(Clue clue) {
  final out = <int>{};
  void test(CellTest t) {
    switch (t) {
      case Not(:final CellTest inner):
        test(inner);
      case OnKind(:final int kind) ||
          BesideKind(:final int kind) ||
          Sees(:final int kind) ||
          LineHas(:final int kind):
        out.add(kind);
      case InArea() ||
          FrontOf() ||
          InRow() ||
          InCol() ||
          InGrid() ||
          OnBorder() ||
          GridCorner() ||
          AreaCorner():
        break;
    }
  }

  void walk(Clue c) {
    switch (c) {
      case Is(test: final CellTest t) ||
          OnlyOne(test: final CellTest t) ||
          AllOthers(test: final CellTest t) ||
          Count(test: final CellTest t) ||
          Group(test: final CellTest t):
        test(t);
      case Negated(:final Clue inner):
        walk(inner);
      case Rel() || Alone() || AloneWith() || Others() || More():
        break;
    }
  }

  walk(clue);
  return out;
}

/// The areas the sentence of [clue] names: indexes into [CaseDef.areas].
/// A wording links every area name it writes (owner, 2026-12-07, problem
/// 111: "Everywhere tappable"), so the area links of a sentence are
/// exactly these.
Set<int> areasOfClue(Clue clue) {
  final out = <int>{};
  void test(CellTest t) {
    switch (t) {
      case Not(:final CellTest inner):
        test(inner);
      case InArea(:final Set<int> areas):
        out.addAll(areas);
      case OnKind() ||
          BesideKind() ||
          Sees() ||
          LineHas() ||
          FrontOf() ||
          InRow() ||
          InCol() ||
          InGrid() ||
          OnBorder() ||
          GridCorner() ||
          AreaCorner():
        break;
    }
  }

  void walk(Clue c) {
    switch (c) {
      case Is(test: final CellTest t) ||
          OnlyOne(test: final CellTest t) ||
          AllOthers(test: final CellTest t) ||
          Count(test: final CellTest t) ||
          Group(test: final CellTest t):
        test(t);
      case Negated(:final Clue inner):
        walk(inner);
      case More(:final int more, :final int fewer):
        out
          ..add(more)
          ..add(fewer);
      case Rel() || Alone() || AloneWith() || Others():
        break;
    }
  }

  walk(clue);
  return out;
}

/// The id a link to object [kind] carries.
String objectLinkOf(ObjectKind kind) =>
    '$objectLink${kind.canOccupy ? 'sit' : 'block'}:${kind.name}';

/// A sentence with `**` marks, and the links it carries if any, cut into
/// pieces.
List<ClueSpan> plainSpans(String sentence) => spansOf(sentence);

/// The pieces of the sentence of [clue] in case [c], its glossary words
/// and its objects linked by the wording that wrote it.
List<ClueSpan> linkedClue(
  CaseDef c,
  Clue clue, [
  Mode mode = Mode.detective,
  Find? about,
]) => spansOf(words.clue(c, clue, mode, about));

/// The line on the card of the silent piece, cut into pieces, its words
/// linked: "Exactly one person is in its **area**." (owner, 2026-12-02).
List<ClueSpan> linkedSilent(CaseDef c, [Mode mode = Mode.detective]) =>
    spansOf(words.silentLine(c, mode));

// ---- the glossary's search (owner, 2026-12-09, N4; APP-UX-004) --------

/// [text] as the glossary's search compares it: without marks or links,
/// in small letters, every letter with a mark as its plain letter ("é" is
/// an "e", "ł" an "l", "ß" is "ss"), and every run of spaces one space.
/// The player need not type the accents (owner, 2026-12-09: "accents
/// ignored").
String searchKey(String text) {
  final out = StringBuffer();
  var space = false;
  for (final rune in plainText(text).toLowerCase().runes) {
    final letter = String.fromCharCode(rune);
    if (letter.trim().isEmpty) {
      space = true;
      continue;
    }
    if (space && out.isNotEmpty) out.write(' ');
    space = false;
    out.write(letter == 'ß' ? 'ss' : plainLetters[letter] ?? letter);
  }
  return out.toString();
}

/// Whether a glossary card whose words are [texts] (its title and every
/// line it shows, in the language in use) is shown for the search
/// [query]: every card while the box is empty; else one in which every
/// word of the query is found, in any order, each as a part of a word
/// ("tab" finds "table"). Capitals and accents never count ([searchKey]).
bool searchMatches(String query, Iterable<String> texts) {
  final wanted = searchKey(query).split(' ').where((String w) => w.isNotEmpty);
  if (wanted.isEmpty) return true;
  final hay = texts.map(searchKey).join(' | ');
  return wanted.every(hay.contains);
}
