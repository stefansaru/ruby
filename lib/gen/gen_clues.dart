/// Chooses the clues for a drawn scene: lists every true statement the tier
/// allows, then adds statements until exactly one placement fits, then
/// drops every statement the case does not need.
library;

import 'dart:math';

import '../engine/atoms.dart';
import '../engine/case_text.dart';
import '../engine/clue.dart';
import '../engine/exact_solver.dart';
import '../engine/model.dart';
import 'gen_check.dart' show pairKey;
import 'gen_config.dart';

/// A clue family, the tier it first appears in and how often it is drawn.
enum Family {
  area(Tier.tutorial, 3),
  on(Tier.tutorial, 3),
  beside(Tier.tutorial, 3),
  rowCol(Tier.tutorial, 1),
  corner(Tier.easy, 1),
  notTest(Tier.normal, 2),
  front(Tier.normal, 2),
  direction(Tier.normal, 3),
  offset(Tier.normal, 2),
  together(Tier.normal, 2),
  alone(Tier.normal, 2),
  border(Tier.normal, 1),
  areaCorner(Tier.normal, 1),
  line(Tier.normal, 2),
  only(Tier.normal, 2),
  // "Everyone except her was on a chair": `only` read backwards, weight 1
  // so the two do not crowd the counting tier (TODO 340, owner 2026-12-11,
  // by multiple choice: "Add at Hard and up"; docs/testing/ClueCensus.md).
  allOthers(Tier.hard, 1),
  aloneWith(Tier.hard, 2),
  others(Tier.hard, 3),
  diagonal(Tier.hard, 2),
  count(Tier.hard, 2),
  besideExactly(Tier.hard, 1),
  eitherArea(Tier.hard, 3),
  apart(Tier.hard, 2),
  grid(Tier.hard, 2),
  samePosition(Tier.hard, 2),
  group(Tier.hard, 2),
  sees(Tier.expert, 3),
  distance(Tier.expert, 2),
  more(Tier.expert, 2);

  const Family(this.since, this.weight);
  final Tier since;
  final int weight;

  /// Whether the family places one person by another person's row,
  /// column, diagonal or distance. A case may say few of these (GEN-025).
  bool get relative =>
      this == direction ||
      this == offset ||
      this == diagonal ||
      this == distance;

  /// What the variety rule counts: the relative families are one kind of
  /// statement, every other family is its own.
  Family get sort => relative ? direction : this;
}

/// Whether [x] places its speaker by another person's row, column,
/// diagonal or distance: what [Family.relative] says, read off the clue.
bool isRelative(Clue x) =>
    x is Rel &&
    (x.kind == RelKind.direction ||
        x.kind == RelKind.offset ||
        x.kind == RelKind.diagonal ||
        x.kind == RelKind.distance);

/// How many of [statements] statements may be relative (GEN-025): a third,
/// rounded up. (Owner, 2026-11-29: a case told in "3 rows above Cora"
/// alone is hard to follow.)
int relativeCap(int statements) => (statements + 2) ~/ 3;

/// Whether [clue] says of someone who stands on an object that they were
/// beside, could see, or had in their row or column an object of that same
/// kind, in the placement [pos] (GEN-049). Such a statement can only be
/// true through a second object of that kind (the one someone is on does
/// not count, GEN-047), and two of a kind on touching squares read as one
/// thing, so the player takes it for false. "On exactly two sides with" is
/// a "beside"; a statement that something is NOT so is not caught.
bool besideOwnKind(CaseDef c, List<int> pos, Clue clue) {
  bool about(int p, CellTest test) {
    final kind = switch (test) {
      BesideKind(:final int kind) => kind,
      Sees(:final int kind) => kind,
      LineHas(:final int kind) => kind,
      _ => -1,
    };
    return kind >= 0 && c.cells[pos[p]].kind == kind;
  }

  return switch (clue) {
    Is(:final int subject, :final CellTest test) => about(subject, test),
    OnlyOne(:final int subject, :final CellTest test) => about(subject, test),
    AllOthers(:final int subject, :final CellTest test) => <int>[
      for (var p = 0; p < pos.length; p++)
        if (p != subject) p,
    ].any((int p) => about(p, test)),
    Group(:final Selector who, :final CellTest test) => <int>[
      for (var p = 0; p < pos.length; p++)
        if (who.matches(c.people[p])) p,
    ].any((int p) => about(p, test)),
    Negated(:final Clue inner) => besideOwnKind(c, pos, inner),
    _ => false,
  };
}

/// What [clue] says with its speaker left out: "is on c", "with B", "others
/// m 1". Two statements of two people with the same key say the same
/// thing (GEN-063); a statement about nobody in particular is its whole
/// notation.
String statementKey(CaseDef c, Clue clue) {
  final text = clueNotation(c, clue);
  return clue.subject == null ? text : text.substring(text.indexOf(' ') + 1);
}

/// The first statement of [clues] that says what a statement of another
/// person said before it (GEN-063), or null.
Clue? sameStatement(CaseDef c, List<Clue> clues) {
  final said = <String, int?>{};
  for (final clue in clues) {
    final key = statementKey(c, clue);
    if (said.containsKey(key) && said[key] != clue.subject) return clue;
    said[key] = clue.subject;
  }
  return null;
}

/// The squares a person can stand on where [clue] lets its speaker [p]
/// stand, judged by the clue alone (`Atoms` without the case's rules): all
/// of them for a statement that says nothing of the speaker's own square
/// ("was alone", "was with Ben").
Set<int> squaresAllowed(CaseDef c, Clue clue, int p) {
  final tests = <CellTest>[
    for (final UnaryAtom u in Atoms(c, <Clue>[clue], rules: false).unary)
      if (u.person == p) u.test,
  ];
  return <int>{
    for (var x = 0; x < c.cells.length; x++)
      if (c.canOccupy(x) && tests.every((CellTest t) => t.test(c, x))) x,
  };
}

/// Why [extra] may not be told on the card of its speaker, who has already
/// said [said] (their statements on the card and the extras before it), or
/// null when it may (GEN-062; owner, 2026-12-02: "an extra must narrow its
/// speaker's squares but never to one square"). It narrows: some square
/// the speaker's own statements allow, it does not. Never to one: what
/// they allow together with it is two squares or more, so an extra never
/// gives the square away.
String? extraFault(CaseDef c, Clue extra, List<Clue> said) {
  final p = extra.subject;
  if (p == null) return 'is about nobody in particular';
  final own = _ownSquares(c, p, said, rules: false);
  final left = own.intersection(squaresAllowed(c, extra, p));
  if (left.length == own.length) return "adds nothing to the speaker's own";
  if (left.length < 2) return 'gives the square away';
  return null;
}

/// The squares [p]'s statements among [said] leave them, of those a
/// piece can take; with [rules], also only those no rule of the case keeps
/// [p] out of (GEN-071; owner, 2026-12-09, R14 b: an extra the case's own
/// rule already settles adds nothing, as Blitzen's "in the Mail Room or
/// the Cargo" beside "Reindeer stay only in the Cargo"). The draw of the
/// extras ([extraFault]) judges without the rules, as it did before that
/// ruling, so that the extras are drawn as before and only the useless
/// ones are let go ([dropUselessExtras]).
Set<int> _ownSquares(
  CaseDef c,
  int p,
  Iterable<Clue> said, {
  bool rules = true,
}) {
  var own = <int>{
    for (var x = 0; x < c.cells.length; x++)
      if (c.canOccupy(x) && !(rules && c.barredFrom(p, x))) x,
  };
  for (final clue in said) {
    if (clue.subject == p) own = own.intersection(squaresAllowed(c, clue, p));
  }
  return own;
}

/// Why extra [extra] adds nothing once its speaker's [others] are told
/// (their statements on the card and every other extra of theirs, the
/// later ones too), or null when it still narrows (GEN-062 as amended;
/// owner, 2026-12-09, R14 b: "He was in the Square or the Shop." beside a
/// later "He was in the Shop." is dropped). Main statements are never
/// judged by this.
String? extraUseless(CaseDef c, Clue extra, Iterable<Clue> others) {
  final p = extra.subject;
  if (p == null) return 'is about nobody in particular';
  final own = _ownSquares(c, p, others);
  if (own.intersection(squaresAllowed(c, extra, p)).length == own.length) {
    return "adds nothing beside the speaker's other statements and the "
        "case's rules";
  }
  return null;
}

/// [extras] of [c] without those that add nothing (owner, 2026-12-09,
/// R14 b: "the generator drops extras that add nothing (made useless by a
/// later extra, or settled by the case's own rule); main statements
/// stay"): the first that adds nothing beside its speaker's statements on
/// the card, their other extras and the case's rules goes, and so on until
/// none does. No random call: the other extras stay as drawn.
///
/// And no speaker's extras, all opened, give their square away with the
/// case's rules counted (GEN-062 as amended on 2026-12-11; owner, by
/// multiple choice: "Fix it"): where the card and the rules leave a speaker
/// two squares or more but the card, all their extras and the rules leave
/// one, their last extra goes, and the extras are judged again. A Christmas
/// rule that keeps a reindeer out of a room could take the one other square
/// (153 suspects in the packs of 2026-12-10).
List<Clue> dropUselessExtras(CaseDef c, List<Clue> extras) {
  final out = List<Clue>.of(extras);
  while (true) {
    for (var i = 0; i < out.length;) {
      final others = <Clue>[
        ...c.clues,
        for (var j = 0; j < out.length; j++)
          if (j != i) out[j],
      ];
      if (extraUseless(c, out[i], others) != null) {
        out.removeAt(i);
        i = 0;
      } else {
        i++;
      }
    }
    final given = _speakerGivenAway(c, out);
    if (given == null) return out;
    out.removeAt(out.lastIndexWhere((Clue x) => x.subject == given));
  }
}

/// The first speaker whose card and the case's rules leave two squares or
/// more and whose card, [extras] and the rules leave one; null when none.
int? _speakerGivenAway(CaseDef c, List<Clue> extras) {
  for (var p = 0; p < c.people.length; p++) {
    if (p == c.silent || !extras.any((Clue x) => x.subject == p)) continue;
    if (_ownSquares(c, p, c.clues).length < 2) continue;
    if (_ownSquares(c, p, <Clue>[...c.clues, ...extras]).length < 2) return p;
  }
  return null;
}

/// Why the liar case [c] gives its lie away at a glance, or null when it
/// does not (GEN-084; owner, 2026-12-09, R02): its false statement must
/// have a placement with the case's rules and the statements about
/// everyone (always true) alone. Christmas expert-060 had Comet, a
/// reindeer, say "He was in the Bakery" beside the rule "Reindeer don't go
/// in the Bakery"; Cats expert-078 had "She was on a barrel" beside "No
/// one was on a barrel".
String? lieGivenAway(CaseDef c) {
  final answer = c.solution;
  if (!c.liar || answer == null) return null;
  final lies = <Clue>[
    for (final x in c.clues)
      if (x.subject != null && !x.holds(c, answer)) x,
  ];
  if (lies.length != 1) return null;
  final general = <Clue>[
    for (final x in c.clues)
      if (x.subject == null) x,
  ];
  final open = solveExact(
    c.copyWith(
      clues: <Clue>[lies.single, ...general],
      liar: false,
      extras: const <Clue>[],
    ),
    limit: 1,
  );
  if (open.isNotEmpty) return null;
  return 'the false statement "${clueNotation(c, lies.single)}" breaks the '
      "case's own rule or a statement about everyone";
}

/// The doors whose state a "see" of object [kind] from [cell] turns on
/// (GEN-097 as amended on 2026-12-11; owner: "More door clues"): each door
/// that, open instead of closed or closed instead of open and every other
/// opening as it is, would make the statement change from true to false
/// or back. Only a door the view meets as the case stands can be one: the
/// doors up to the first wall that stops it, a closed door among them.
List<Opening> seeHinges(CaseDef c, int cell, int kind) {
  final met = <Opening>[];
  final now = _seesWith(c, cell, kind, null, met);
  return <Opening>[
    for (final d in met)
      if (_seesWith(c, cell, kind, d, null) != now) d,
  ];
}

/// [Sees.test] with the door [flip] in the other state; the doors the view
/// meets go into [met] when it is given.
bool _seesWith(
  CaseDef c,
  int cell,
  int kind,
  Opening? flip,
  List<Opening>? met,
) {
  var seen = false;
  for (final s in Side.values) {
    var at = cell;
    while (true) {
      final next = c.neighbor(at, s);
      if (next < 0) break;
      if (c.isWall(at, s)) {
        final o = c.openingAt(at, s);
        if (o == null) break;
        if (o.isDoor) met?.add(o);
        if (identical(o, flip) ? !o.closed : o.closed) break;
      }
      final k = c.cells[next].kind;
      if (k >= 0 && !c.sameObject(cell, next)) {
        if (k == kind) seen = true;
        break;
      }
      at = next;
    }
    if (seen && met == null) return true;
  }
  return seen;
}

/// The doors [clue], a statement about seeing, turns on in placement [pos]
/// ([seeHinges]); empty for any other statement.
List<Opening> clueHinges(CaseDef c, List<int> pos, Clue clue) {
  if (clue is! Is) return const <Opening>[];
  final test = clue.test;
  final inner = test is Not ? test.inner : test;
  if (inner is! Sees) return const <Opening>[];
  return seeHinges(c, pos[clue.subject], inner.kind);
}

class Candidate {
  Candidate(this.clue, this.family);
  final Clue clue;
  final Family family;
}

/// Whether [clue] counts people by a look: "the others with a hat", "every
/// one with glasses" (GEN-042).
bool countsLook(Clue clue) => switch (clue) {
  Others(:final Selector who) ||
  Group(:final Selector who) => who.trait != null,
  _ => false,
};

/// Every statement that is true in [pos] and allowed in [tier].
List<Candidate> listCandidates(CaseDef c, List<int> pos, Tier tier) {
  final out = <Candidate>[];
  void add(Family f, Clue clue) {
    // Never "beside a hay bale" from someone on a hay bale (GEN-049).
    if (f.since.index <= tier.index &&
        clue.holds(c, pos) &&
        !besideOwnKind(c, pos, clue)) {
      out.add(Candidate(clue, f));
    }
  }

  // A statement of a family older than its tier: the five drawn since
  // 2026-12-11 (TODO 340; owner, by multiple choice: "Add at Hard and up")
  // join their families from Hard only.
  void addFrom(Tier since, Family f, Clue clue) {
    if (since.index <= tier.index) add(f, clue);
  }

  final n = c.people.length;
  final silent = c.silent;
  final silentArea = c.cells[pos[silent]].area;
  final multi = c.grids.length > 1;
  final hasDoor = c.openings.any((Opening o) => o.isDoor);
  final hasWindow = c.openings.any((Opening o) => !o.isDoor);
  final traits = <String>{for (final Person p in c.people) ...p.traits};
  // The same in every mode since the evening of 2026-12-01 (owner: "Own
  // pack, same mechanics"): men and women by each one's "he" or "she",
  // and the looks somebody of the case has. What is lost at Christmas is
  // counted by none of them but "anyone" (Selector.matches).
  final selectors = <Selector>[
    const Selector.any(),
    const Selector.gender(Gender.male),
    const Selector.gender(Gender.female),
    for (final String t in traits) Selector.trait(t),
  ];

  for (var p = 0; p < n; p++) {
    if (p == silent) continue;
    final cell = c.cells[pos[p]];
    add(Family.area, Is(p, InArea(<int>{cell.area})));
    for (var a = 0; a < c.areas.length; a++) {
      if (a == cell.area) continue;
      // Listed in area order, so the true one is not always first.
      add(
        Family.eitherArea,
        Is(
          p,
          InArea(a < cell.area ? <int>{a, cell.area} : <int>{cell.area, a}),
        ),
      );
      add(Family.notTest, Is(p, Not(InArea(<int>{a}))));
    }
    for (var k = 0; k < c.kinds.length; k++) {
      // A furniture top of a Cats case too (GEN-073).
      if (c.canBeOnKind(k)) {
        add(Family.on, Is(p, OnKind(k)));
        add(Family.notTest, Is(p, Not(OnKind(k))));
        add(Family.only, OnlyOne(p, OnKind(k)));
        add(Family.allOthers, AllOthers(p, OnKind(k)));
      }
      add(Family.beside, Is(p, BesideKind(k)));
      add(Family.notTest, Is(p, Not(BesideKind(k))));
      add(Family.besideExactly, Is(p, BesideKind(k, exactly: 2)));
      // On exactly three sides: rare geometry, variety at no cost. Not
      // "exactly one side", which would read as "beside" with a number in it
      // (docs/testing/ClueCensus.md, TODO 340).
      add(Family.besideExactly, Is(p, BesideKind(k, exactly: 3)));
      add(Family.only, OnlyOne(p, BesideKind(k)));
      add(Family.allOthers, AllOthers(p, BesideKind(k)));
      add(Family.line, Is(p, LineHas(k, row: true)));
      add(Family.line, Is(p, LineHas(k, row: false)));
      add(Family.sees, Is(p, Sees(k)));
      add(Family.sees, Is(p, Not(Sees(k))));
    }
    add(Family.rowCol, Is(p, InRow(cell.row)));
    add(Family.rowCol, Is(p, InCol(cell.col)));
    add(Family.corner, Is(p, const GridCorner()));
    add(Family.border, Is(p, const OnBorder()));
    add(Family.border, Is(p, const Not(OnBorder())));
    add(Family.areaCorner, Is(p, const AreaCorner()));
    if (hasDoor) add(Family.front, Is(p, const FrontOf(door: true)));
    if (hasWindow) add(Family.front, Is(p, const FrontOf(door: false)));
    // Not in front of a door or a window, not in an area's corner, in the
    // `not` family's share (TODO 340). Not "not in a grid's corner": it
    // rules out four squares and reads as filler.
    if (hasDoor) {
      addFrom(Tier.hard, Family.notTest, Is(p, const Not(FrontOf(door: true))));
    }
    if (hasWindow) {
      addFrom(
        Tier.hard,
        Family.notTest,
        Is(p, const Not(FrontOf(door: false))),
      );
    }
    addFrom(Tier.hard, Family.notTest, Is(p, const Not(AreaCorner())));
    if (multi) add(Family.grid, Is(p, InGrid(cell.grid)));

    // Statements about company never mention the silent piece's area: they
    // would name the answer outright (GEN-021).
    if (cell.area != silentArea) {
      add(Family.alone, Alone(p));
      final company = <int>[
        for (var q = 0; q < n; q++)
          if (q != p && c.cells[pos[q]].area == cell.area) q,
      ];
      if (company.isNotEmpty && company.length <= 2) {
        add(Family.aloneWith, AloneWith(p, company));
      }
      for (final who in selectors) {
        for (var count = 0; count <= 3; count++) {
          if (count == 0 && who.gender == null) continue;
          add(Family.others, Others(p, who, count));
        }
      }
    }

    for (var q = 0; q < n; q++) {
      if (q == p || q == silent) continue;
      final other = c.cells[pos[q]];
      if (cell.area != silentArea) {
        add(Family.together, Rel(p, q, RelKind.sameArea));
      }
      add(Family.apart, Rel(p, q, RelKind.notSameArea));
      if (multi) {
        add(Family.grid, Rel(p, q, RelKind.sameGrid));
        add(Family.samePosition, Rel(p, q, RelKind.samePosition));
      }
      if (cell.grid != other.grid) continue;
      final dr = cell.row - other.row;
      final dc = cell.col - other.col;
      add(Family.direction, Rel(p, q, RelKind.direction, a: dr.sign, b: 0));
      add(Family.direction, Rel(p, q, RelKind.direction, a: 0, b: dc.sign));
      add(
        Family.direction,
        Rel(p, q, RelKind.direction, a: dr.sign, b: dc.sign),
      );
      if (dr.abs() <= 3) add(Family.offset, Rel(p, q, RelKind.offset, a: dr));
      if (dc.abs() <= 3) add(Family.offset, Rel(p, q, RelKind.offset, b: dc));
      // Both axes at once, each within three: "two rows above and one
      // column left of Ben" (TODO 340), in the offset family so the cap on
      // relative statements counts it (GEN-025).
      if (dr != 0 && dc != 0 && dr.abs() <= 3 && dc.abs() <= 3) {
        addFrom(
          Tier.hard,
          Family.offset,
          Rel(p, q, RelKind.offset, a: dr, b: dc),
        );
      }
      add(Family.diagonal, Rel(p, q, RelKind.diagonal));
      add(Family.distance, Rel(p, q, RelKind.distance, a: dr.abs() + dc.abs()));
    }
  }

  // General clues.
  for (var k = 0; k < c.kinds.length; k++) {
    if (!c.canBeOnKind(k)) continue;
    final on = pos.where((int x) => c.cells[x].kind == k).length;
    add(Family.count, Count(OnKind(k), on));
  }
  for (var a = 0; a < c.areas.length; a++) {
    if (a == silentArea) continue;
    for (var b = 0; b < c.areas.length; b++) {
      if (b != a && b != silentArea) add(Family.more, More(a, b));
    }
  }
  for (final who in selectors.skip(1)) {
    final members = c.people.where(who.matches).length;
    if (members < 2 || members > n - 2) continue;
    add(Family.group, Group(who, const OnBorder()));
    add(Family.group, Group(who, const Not(OnBorder())));
    for (var k = 0; k < c.kinds.length; k++) {
      if (c.canBeOnKind(k)) add(Family.group, Group(who, OnKind(k)));
      add(Family.group, Group(who, BesideKind(k)));
    }
  }
  return out;
}

/// A false statement for the liar: something that would be true on
/// another square.
Candidate? _drawLie(CaseDef c, List<int> pos, int liar, Random rnd) {
  final cell = c.cells[pos[liar]];
  final lies = <Candidate>[
    for (var a = 0; a < c.areas.length; a++)
      if (a != cell.area) Candidate(Is(liar, InArea(<int>{a})), Family.area),
    for (var k = 0; k < c.kinds.length; k++) ...<Candidate>[
      if (c.canBeOnKind(k) && cell.kind != k)
        Candidate(Is(liar, OnKind(k)), Family.on),
      // Never "beside a sofa" from someone who is on a sofa: it would be
      // false only because the object one is on is not beside one
      // (GEN-047), which is no fair lie to find.
      if (cell.kind != k && !BesideKind(k).test(c, cell.index))
        Candidate(Is(liar, BesideKind(k)), Family.beside),
    ],
  ];
  return lies.isEmpty ? null : lies[rnd.nextInt(lies.length)];
}

/// The most squares one round of adding statements searches for the other
/// placements that are left (2026-12-03, GEN-067). The round needs them
/// only to choose the next statement, so when the search is cut short the
/// ones found so far serve; the proof that one placement is left is the
/// round that finds no other with its search complete, and dropping
/// statements and the uniqueness gate search in full. Measured that day
/// on the Very hard pack (one at a time with three others; seconds and
/// draws): no cap 170 s and 534 draws, a cap of 500 000 squares 68 s,
/// 100 000 46 s, 20 000 26 s, 5 000 24 s and 659 draws, 2 000 19 s and 698
/// draws; the Christmas pack 207 s before, 36 s at 20 000, 34 s at 5 000.
/// *Why it pays:* a round that must show fewer than forty placements are
/// left searches the whole tree, and on a grid of twelve that tree was the
/// time of the build.
const int addRoundSearch = 5000;

/// The clues for [scene], or null when no list makes it unique.
/// The scene's stated solution is the one that stays.
/// [profile], when given, is told where the time goes. With a [budget]
/// the exact solver searches no further than it allows, and a list whose
/// search ran out is given up: null (GEN-067).
List<Candidate>? chooseClues(
  CaseDef scene,
  GenConfig cfg,
  Random rnd, {
  GenProfile? profile,
  SearchBudget? budget,
}) {
  final c = scene;
  final pos = c.solution!;
  final n = c.people.length;
  T timed<T>(String phase, T Function() f) =>
      profile == null ? f() : profile.time(phase, f);
  final pool = timed('list', () => listCandidates(c, pos, cfg.tier))
    ..shuffle(rnd);
  final perPerson = cfg.tier.index >= Tier.hard.index ? 3 : 2;
  final chosen = <Candidate>[];
  final used = <String>{};
  // What each statement says without its speaker, and who said it: no two
  // people make the same statement (GEN-063).
  final said = <String, int?>{};

  // Worked out once per statement, and counted as statements are taken,
  // instead of again for every statement in every round (2026-12-03: the
  // same answers, a share of the time on the largest grids).
  final notes = Map<Candidate, String>.identity();
  final keys = Map<Candidate, String>.identity();
  String note(Candidate x) => notes[x] ??= clueNotation(c, x.clue);
  // As [statementKey], from the notation already written.
  String key(Candidate x) => keys[x] ??= () {
    final text = note(x);
    return x.clue.subject == null
        ? text
        : text.substring(text.indexOf(' ') + 1);
  }();
  final spoken = List<int>.filled(n, 0);
  final saidRowCol = List<bool>.filled(n, false);
  final sortUses = <Family, int>{};
  var general = 0;
  var relatives = 0;

  // One fact told from both sides ("She was with Ben", "He was with
  // Anna") reads as one statement printed twice (GEN-063, 2026-12-11):
  // the pair's key and who told it first.
  final pairs = <String, int?>{};
  bool allowed(Candidate x) {
    if (used.contains(note(x))) return false;
    final s = x.clue.subject;
    final k = key(x);
    if (said.containsKey(k) && said[k] != s) return false;
    final pk = pairKey(x.clue);
    if (pk != null && pairs.containsKey(pk) && pairs[pk] != s) return false;
    if (s == null) return general < 2;
    if (spoken[s] >= perPerson) return false;
    // Few statements place one person by another (GEN-025). Every suspect
    // speaks, so a third of the suspects is within a third of the case
    // however many statements are dropped later.
    if (x.family.relative && relatives >= relativeCap(n - 1)) return false;
    // A row and a column together would simply name the square.
    return x.family != Family.rowCol || !saidRowCol[s];
  }

  void take(Candidate x) {
    chosen.add(x);
    used.add(note(x));
    said[key(x)] = x.clue.subject;
    final pk = pairKey(x.clue);
    if (pk != null) pairs[pk] ??= x.clue.subject;
    final s = x.clue.subject;
    if (s == null) {
      general++;
    } else {
      spoken[s]++;
      if (x.family == Family.rowCol) saidRowCol[s] = true;
    }
    if (x.family.relative) relatives++;
    sortUses[x.family.sort] = (sortUses[x.family.sort] ?? 0) + 1;
  }

  // At Christmas, from Hard on, a statement that counts a look (a hat,
  // glasses, a scarf) is drawn twice as often (GEN-042; owner, 2026-12-04:
  // "Keep 15, fix the generator", when a remake drew 13 such cases of the
  // hundred in Christmas Expert). The silent piece wears nothing (GEN-059),
  // so the cast tells of looks less than the everyday people do.
  final boostLooks = cfg.lost != null && cfg.tier.index >= Tier.hard.index;
  int lookBoost(Candidate x) => boostLooks && countsLook(x.clue) ? 2 : 1;

  // A statement about seeing that turns on a door is drawn three times as
  // often, six times on a closed door, the rarer (GEN-097 as amended on
  // 2026-12-11, "More door clues"); filled below.
  final doorBoost = Map<Candidate, int>.identity();

  // A kind of statement the case already has is drawn less often, so the
  // statements come out mixed (GEN-025).
  int weightOf(Candidate x) =>
      x.family.weight *
      6 *
      lookBoost(x) *
      (doorBoost[x] ?? 1) ~/
      (1 + (sortUses[x.family.sort] ?? 0));

  Candidate? draw(List<Candidate> from, int Function(Candidate) weight) {
    var total = 0;
    for (final x in from) {
      total += weight(x);
    }
    if (total == 0) return null;
    var roll = rnd.nextInt(total);
    for (final x in from) {
      roll -= weight(x);
      if (roll < 0) return x;
    }
    return null;
  }

  // The liar's false statement goes in first.
  if (cfg.liar) {
    final lie = _drawLie(c, pos, rnd.nextInt(n - 1), rnd);
    if (lie == null) return null;
    take(lie);
  }
  // More door clues (GEN-097 as amended on 2026-12-11; owner: "More door
  // clues", when 82 statements of all the packs turned on a door): where
  // the tier tells of seeing and the case has a door, two statements about
  // seeing whose truth turns on a door go in next, each on a closed door
  // or on an open one by a toss when both are there; they are the last
  // judged when the statements not needed are dropped, and the others are
  // drawn more often too ([doorBoost]). Measured at Expert on 2026-12-11:
  // one taken first kept such a statement in 58 of 186 cases with a door,
  // two in 63, nine and seventeen of them on a closed door.
  final doorClues = <Candidate>[];
  if (Family.sees.since.index <= cfg.tier.index &&
      c.openings.any((Opening o) => o.isDoor)) {
    final open = <Candidate>[];
    final shut = <Candidate>[];
    for (final x in pool) {
      if (x.family != Family.sees) continue;
      final doors = clueHinges(c, pos, x.clue);
      if (doors.isEmpty) continue;
      final closed = doors.any((Opening o) => o.closed);
      doorBoost[x] = closed ? 6 : 3;
      if (!allowed(x)) continue;
      (closed ? shut : open).add(x);
    }
    for (var i = 0; i < 2; i++) {
      final from = <Candidate>[
        for (final x
            in open.isEmpty
                ? shut
                : shut.isEmpty
                ? open
                : (rnd.nextBool() ? shut : open))
          if (allowed(x)) x,
      ];
      if (from.isEmpty) break;
      final x = from[rnd.nextInt(from.length)];
      take(x);
      doorClues.add(x);
    }
  }
  // Everyone says one thing.
  for (var p = 0; p < n; p++) {
    if (p == c.silent || spoken[p] > 0) continue;
    final x = draw(
      pool.where((Candidate x) => x.clue.subject == p && allowed(x)).toList(),
      weightOf,
    );
    if (x == null) return null;
    take(x);
  }

  CaseDef withClues(List<Candidate> list) => c.copyWith(
    clues: <Clue>[for (final Candidate x in list) x.clue],
    liar: cfg.liar,
  );
  bool same(List<int> a) {
    for (var p = 0; p < n; p++) {
      if (a[p] != pos[p]) return false;
    }
    return true;
  }

  // Add the statement that rules out most of the other placements, until
  // none is left.
  final indexOf = Map<Candidate, int>.identity();
  for (var i = 0; i < pool.length; i++) {
    indexOf[pool[i]] = i;
  }
  // Per statement of the pool that says where its speaker is, per square:
  // 0 not asked yet, 1 it holds there, 2 it does not.
  final verdicts = List<List<int>?>.filled(pool.length, null);
  for (var round = 0; round < 40; round++) {
    // Each round searches at most [addRoundSearch] squares, within what is
    // left of the draw's budget (GEN-067).
    final left = budget == null ? addRoundSearch : budget.limit - budget.used;
    final cap = SearchBudget(max(1, min(addRoundSearch, left)));
    final found = timed(
      'add',
      () => solveExact(withClues(chosen), limit: 40, budget: cap),
    );
    if (budget != null) {
      budget.used += cap.used;
      if (budget.spent) return null;
    }
    final rivals = found.where((List<int> a) => !same(a)).toList();
    if (cap.spent) {
      // Cut short: the rivals found so far serve to choose the next
      // statement; with none found it is not known whether one is left.
      if (rivals.isEmpty) return null;
    } else if (found.length < 40 && found.length == rivals.length) {
      return null; // The answer itself was ruled out.
    }
    if (rivals.isEmpty) break;
    if (round == 39) return null;
    final open = pool.where(allowed).toList();
    final kills = timed('kills', () {
      final out = Map<Candidate, int>.identity();
      for (final x in open) {
        final clue = x.clue;
        var k = 0;
        if (clue is Is) {
          // What "is" says of a square does not change from round to
          // round: each square is asked once per statement.
          final row = verdicts[indexOf[x]!] ??= List<int>.filled(
            c.cells.length,
            0,
          );
          for (final a in rivals) {
            final at = a[clue.subject];
            var v = row[at];
            if (v == 0) v = row[at] = clue.test.test(c, at) ? 1 : 2;
            if (v == 2) k++;
          }
        } else {
          for (final a in rivals) {
            if (!clue.holds(c, a)) k++;
          }
        }
        out[x] = k;
      }
      return out;
    });
    final x = draw(open, (Candidate x) {
      final k = kills[x]!;
      return k * k * weightOf(x);
    });
    if (x == null) return null;
    take(x);
  }

  // Drop what is not needed, keeping one statement per suspect. The door
  // statements are judged last, once the others it makes needless are gone
  // (GEN-097 as amended): each stays unless the case is still unique
  // without it, as every statement of a shipped case is needed.
  int speaks(int p) =>
      chosen.where((Candidate x) => x.clue.subject == p).length;
  final dropOrder = List<Candidate>.of(chosen)..shuffle(rnd);
  for (final x in doorClues) {
    if (dropOrder.remove(x)) dropOrder.add(x);
  }
  for (final x in dropOrder) {
    final s = x.clue.subject;
    if (s != null && speaks(s) <= 1) continue;
    final without = List<Candidate>.of(chosen)..remove(x);
    final found = timed(
      'drop',
      () => solveExact(withClues(without), budget: budget),
    );
    // Not known whether it is needed: the list is given up.
    if (budget?.spent ?? false) return null;
    if (found.length == 1 && same(found.first)) chosen.remove(x);
  }

  // Suspects in order, general clues last.
  final ordered = List<Candidate>.of(chosen);
  int speaker(Candidate x) => x.clue.subject ?? n;
  final index = <Candidate, int>{
    for (var i = 0; i < ordered.length; i++) ordered[i]: i,
  };
  ordered.sort((Candidate a, Candidate b) {
    final byPerson = speaker(a).compareTo(speaker(b));
    return byPerson != 0 ? byPerson : index[a]!.compareTo(index[b]!);
  });
  return ordered;
}

/// How many statements a suspect has once the extras are added.
const int statementsPerSuspect = 3;

/// Extra true statements for [c] (GEN-035): each suspect is topped up to
/// [statementsPerSuspect]. They come from the same list of true
/// statements as the clues, so none speaks of the silent piece's area.
/// Each narrows its speaker's squares, never to one ([extraFault],
/// GEN-062), and none says what another person says (GEN-063); a suspect
/// with no such statement left gets fewer.
List<Clue> chooseExtras(CaseDef c, GenConfig cfg, Random rnd) {
  // In a liar case a true extra beside the lie would name the liar, and
  // leaving only the liar without extras would too: such a case has none.
  if (c.liar) return const <Clue>[];
  final pos = c.solution!;
  final pool = listCandidates(c, pos, cfg.tier)..shuffle(rnd);
  final used = <String>{for (final Clue x in c.clues) clueNotation(c, x)};
  final said = <String, int?>{
    for (final Clue x in c.clues) statementKey(c, x): x.subject,
  };
  bool another(Clue x) {
    final key = statementKey(c, x);
    return said.containsKey(key) && said[key] != x.subject;
  }

  // Nor the same fact from the other side (GEN-063, 2026-12-11).
  final pairs = <String, int?>{};
  for (final x in c.clues) {
    final pk = pairKey(x);
    if (pk != null) pairs[pk] ??= x.subject;
  }
  bool mirrored(Clue x) {
    final pk = pairKey(x);
    return pk != null && pairs.containsKey(pk) && pairs[pk] != x.subject;
  }

  final out = <Clue>[];
  for (var p = 0; p < c.people.length; p++) {
    if (p == c.silent) continue;
    final mine = <Clue>[
      for (final Clue x in c.clues)
        if (x.subject == p) x,
    ];
    bool namesLine(Clue x) => x is Is && (x.test is InRow || x.test is InCol);
    while (mine.length < statementsPerSuspect) {
      final open = <Candidate>[
        for (final Candidate x in pool)
          if (x.clue.subject == p &&
              x.family != Family.notTest &&
              !used.contains(clueNotation(c, x.clue)) &&
              // A row and a column together would name the square.
              !(namesLine(x.clue) && mine.any(namesLine)) &&
              // One statement by another person's place is enough (GEN-025).
              !(x.family.relative && mine.any(isRelative)) &&
              !another(x.clue) &&
              !mirrored(x.clue) &&
              extraFault(c, x.clue, mine) == null)
            x,
      ];
      if (open.isEmpty) break;
      var roll = rnd.nextInt(
        open.fold(0, (int sum, Candidate x) => sum + x.family.weight),
      );
      final pick = open.firstWhere((Candidate x) {
        roll -= x.family.weight;
        return roll < 0;
      });
      mine.add(pick.clue);
      out.add(pick.clue);
      used.add(clueNotation(c, pick.clue));
      said[statementKey(c, pick.clue)] = p;
      final pk = pairKey(pick.clue);
      if (pk != null) pairs[pk] ??= p;
    }
  }
  return out;
}
