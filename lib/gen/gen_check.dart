/// The honest check of a shipped case, independent of how it was made:
/// it starts from the text in the pack and trusts nothing else. The data
/// tests and `tool/check_cases.dart` both run it over every case.
library;

import '../data/cats.dart';
import '../data/christmas.dart';
import '../data/settings.dart';
import '../engine/atoms.dart' show noTouchRule, silentRule;
import '../engine/case_text.dart';
import '../engine/clue.dart';
import '../engine/exact_solver.dart';
import '../engine/logic_solver.dart';
import '../engine/model.dart';
import '../engine/objects.dart';
import '../engine/openings.dart';
import '../engine/story.dart';
import 'gen_campaign.dart' show catPack, christmasPack;
import 'gen_clues.dart';
import 'gen_config.dart';
import 'gen_layout.dart' show liftPylonAt;
import 'gen_scene.dart' show christmasBarred;

/// Null when [text] is a sound case of [tier], otherwise what is wrong.
String? checkShipped(String text, Tier tier) {
  final CaseDef c;
  try {
    c = parseCase(text);
  } on CaseFormatException catch (e) {
    return e.toString();
  }
  final answer = c.solution;
  if (answer == null) return 'no certified solution';

  // A case of a mode's pack is in a place of its mode (GEN-061).
  final wrongPlace = placeOfOtherMode(c);
  if (wrongPlace != null) return wrongPlace;
  final misplaced =
      misplacedObject(c) ??
      misshapenObject(c) ??
      bareRoom(c) ??
      looseMount(c) ??
      looseBack(c) ??
      counterBackShown(c) ??
      staffCounterFault(c) ??
      looseWindowSeat(c) ??
      dryPier(c) ??
      looseBridge(c) ??
      shutOutdoors(c) ??
      smallWater(c) ??
      waterBesideWater(c) ??
      naturalOpening(c) ??
      bottomOpening(c) ??
      crowdedKind(c) ??
      brokenLift(c) ??
      uprightFence(c) ??
      misplacedGrid(c) ??
      catRuleFault(c) ??
      christmasRuleFault(c) ??
      seatRuleFault(c) ??
      ungroupedHead(c);
  if (misplaced != null) return misplaced;
  final silent = c.people[c.silent];
  if (c.silent != c.people.length - 1) {
    return 'the silent piece is not listed last';
  }
  // The find is a thing: it wears nothing (GEN-059).
  if (silent.traits.isNotEmpty) return 'the silent piece has a look';
  final title = titleFault(c);
  if (title != null) return title;
  final lost = c.lost;
  if (lost != null) {
    if (silent.id != lostId || silent.name != lostPersonName(lost)) {
      return 'what is lost is not listed as $lostId ${lostPersonName(lost)}';
    }
    for (final p in c.people) {
      if (p.isSilent) continue;
      final known = christmasCast.any(
        (CastMember m) => m.id == p.id && m.name == p.name,
      );
      if (!known) return '${p.name} is not one of the Christmas cast';
      // Whoever is drawn with a look has it in every case, so that the
      // pictures and the case agree (an interim, GEN-042). Beyond that,
      // looks are for the levels that have them in the everyday packs
      // too: hard and above.
      final own = christmasCast
          .firstWhere((CastMember m) => m.id == p.id)
          .wears;
      if (!p.traits.containsAll(own)) {
        return '${p.name} is drawn with ${own.join(', ')} and does not '
            'have it here';
      }
      if (tier.index < Tier.hard.index && p.traits.length != own.length) {
        return '${p.name} has a look, and the ${tier.name} level has none';
      }
    }
    for (final clue in <Clue>[...c.clues, ...c.extras]) {
      final who = switch (clue) {
        Others(:final Selector who) || Group(:final Selector who) => who,
        _ => null,
      };
      if (who?.trait != null && tier.index < Tier.hard.index) {
        return 'a statement counts a look, and the ${tier.name} level has '
            'none';
      }
    }
  } else if (silent.id != 'V' || !silent.name.startsWith('V')) {
    return 'the silent piece ${silent.name} does not begin with V';
  }
  // A hat, glasses, a scarf, in every mode: a statement can only count a
  // look somebody has, so this covers the statements.
  for (final p in c.people) {
    for (final trait in p.traits) {
      if (!allLooks.contains(trait)) {
        return '${p.name} has "$trait", which is not a look of the game';
      }
    }
  }

  final oddDoor = misplacedDoor(c);
  if (oddDoor != null) return oddDoor;
  // A place whose doors are a plan keeps them all (GEN-091); any other
  // shows a door only where a clue uses it (GEN-034).
  final planned =
      (findSetting(c.setting)?.layout ?? const OpenAir()) is! OpenAir;
  if (usedOpenings(c, c.clues, keepDoors: planned).length !=
      c.openings.length) {
    return 'a door is on the map but in no clue';
  }
  final said = <String>{};
  // No two people make the same statement (GEN-063).
  final same = sameStatement(c, <Clue>[...c.clues, ...c.extras]);
  if (same != null) {
    return '"${statementKey(c, same)}" is said by two people';
  }
  // An extra narrows its speaker's squares, never to one (GEN-062).
  for (var i = 0; i < c.extras.length; i++) {
    final x = c.extras[i];
    final fault = extraFault(c, x, <Clue>[...c.clues, ...c.extras.take(i)]);
    if (fault != null) return 'the extra "${clueNotation(c, x)}" $fault';
    // Nor is it made useless by a later extra (owner, 2026-12-09, R14 b).
    final useless = extraUseless(c, x, <Clue>[
      ...c.clues,
      for (var j = 0; j < c.extras.length; j++)
        if (j != i) c.extras[j],
    ]);
    if (useless != null) return 'the extra "${clueNotation(c, x)}" $useless';
  }
  // Nor do a speaker's extras together, with the case's rules, give the
  // square away (GEN-062 as amended on 2026-12-11). Every case, the books'
  // too since they are made again with the packs (GEN-085, 2026-12-11).
  final named = extrasNameSquare(c);
  if (named != null) return named;
  // A liar case does not give its lie away at a glance (GEN-084).
  final given = lieGivenAway(c);
  if (given != null) return given;
  for (final clue in <Clue>[...c.clues, ...c.extras]) {
    if (!said.add(clueNotation(c, clue))) return 'a statement is repeated';
    // Nobody on a hay bale is said to be beside one (GEN-049).
    if (besideOwnKind(c, answer, clue)) {
      return '"${clueNotation(c, clue)}" is said of someone on that kind of '
          'object';
    }
  }
  final relative = c.clues.where(isRelative).length;
  if (relative > relativeCap(c.clues.length)) {
    return '$relative of ${c.clues.length} statements place one person by '
        'another, more than a third';
  }

  // Every suspect speaks.
  for (var p = 0; p < c.people.length; p++) {
    if (p == c.silent) continue;
    if (!c.clues.any((Clue clue) => clue.subject == p)) {
      return '${c.people[p].name} says nothing';
    }
  }

  // Exactly one solution, and it is the certified one, with only the
  // statements on the cards: the case with its extras taken away (GEN-065).
  final bare = c.copyWith(extras: const <Clue>[]);
  final found = solveExact(bare);
  if (found.length != 1) {
    return 'has ${found.length} solutions with only its shown statements, '
        'not one';
  }
  if (found.single.join(',') != answer.join(',')) {
    return 'the certified solution is not the one the solver finds';
  }

  // Solved by logic alone, landing on the same answer, in the right tier,
  // with only the shown statements; and the extras change no step of it.
  final grade = solveLogic(bare);
  if (!grade.solved) return 'the logic solver cannot finish it';
  if (grade.pos.join(',') != answer.join(',')) {
    return 'the logic solver reaches a different answer';
  }
  if (!tier.accepts(grade.hardest)) {
    return 'needs ${grade.hardest.name}, outside the ${tier.name} tier';
  }
  final cites = _citesOnlyShown(c, grade.steps);
  if (cites != null) return cites;
  if (stepsKey(solveLogic(c).steps) != stepsKey(grade.steps)) {
    return 'its extras change how the logic solver solves it';
  }
  final placements = <int>[
    for (final LogicStep s in grade.steps)
      if (s.technique == Technique.single) s.person!,
  ];
  if (placements.isEmpty || placements.last != c.silent) {
    return 'the silent piece is not the last placed';
  }

  // Nothing said can be left out.
  for (var i = 0; i < c.clues.length; i++) {
    final s = c.clues[i].subject;
    if (s != null &&
        c.clues.where((Clue clue) => clue.subject == s).length == 1) {
      continue; // A suspect's only statement always stays.
    }
    final without = List<Clue>.of(c.clues)..removeAt(i);
    final rest = solveExact(c.copyWith(clues: without));
    if (rest.length == 1 && rest.single.join(',') == answer.join(',')) {
      return 'clue ${i + 1} is not needed';
    }
  }
  // Nor is one fact told from both sides (GEN-063, 2026-12-11; judged
  // last, after the counts the tests of the other rules provoke).
  final twice = mirroredStatement(<Clue>[...c.clues, ...c.extras]);
  if (twice != null) {
    return '"${clueNotation(c, twice)}" tells a fact already told from the '
        'other side';
  }
  return null;
}

/// Null when [c] is one puzzle with only the statements on its cards
/// (GEN-065; owner, 2026-12-03, problem 57: "Check every case
/// thoroughly"): with its extras taken away it has exactly one answer, the
/// certified one, and the logic solver reaches it at a level [tier]
/// accepts, in the very steps it takes with them, each citing a shown
/// statement or a rule. Otherwise what is wrong.
String? shownOnlyFault(CaseDef c, Tier tier) {
  final answer = c.solution;
  if (answer == null) return 'no certified solution';
  final bare = c.copyWith(extras: const <Clue>[]);
  final found = solveExact(bare);
  if (found.length != 1) {
    return 'has ${found.length} answers with only its shown statements';
  }
  if (found.single.join(',') != answer.join(',')) {
    return 'with only its shown statements the answer is another one';
  }
  final alone = solveLogic(bare);
  if (!alone.solved || alone.pos.join(',') != answer.join(',')) {
    return 'the logic solver cannot finish it with only its shown statements';
  }
  if (!tier.accepts(alone.hardest)) {
    return 'with only its shown statements it needs ${alone.hardest.name}';
  }
  final cites = _citesOnlyShown(c, alone.steps);
  if (cites != null) return cites;
  final withExtras = solveLogic(c);
  if (stepsKey(withExtras.steps) != stepsKey(alone.steps)) {
    return 'its extras change how the logic solver solves it';
  }
  return null;
}

/// Null when every step of [steps] cites a statement of [c]'s cards or a
/// rule, never an extra (GEN-065); otherwise what is wrong.
String? _citesOnlyShown(CaseDef c, List<LogicStep> steps) {
  for (final s in steps) {
    final cited = s.clue;
    if (cited != null &&
        cited != silentRule &&
        cited != noTouchRule &&
        // A rule that keeps people out of areas (GEN-071).
        !(barredOfIndex(cited) >= 0 &&
            barredOfIndex(cited) < c.barred.length) &&
        (cited < 0 || cited >= c.clues.length)) {
      return 'a step of the logic solver cites no shown statement ($cited)';
    }
  }
  return null;
}

/// The steps of a solve as text, to tell two solves apart (GEN-065).
String stepsKey(List<LogicStep> steps) => <String>[
  for (final s in steps)
    '${s.technique.name} ${s.person} ${s.clue} ${s.placed} '
            '${s.removed.map(((int, int) r) => '${r.$1}:${r.$2}').join(' ')}'
        .trim(),
].join('\n');

final RegExp _packId = RegExp(
  r'^(?:random-)?(?:(cat|christmas)-)?(?:tutorial|easy|normal|hard|expert|huge)-\d+$',
);

/// The mode whose pack (or whose cases made on request) the case [id]
/// belongs to, by its id: "cat-easy-003" is a Cats case, "christmas-..." a
/// Christmas one, "easy-003" a Detective one; null for an id of no pack (a
/// lesson, a test's case).
Mode? modeOfId(String id) {
  final m = _packId.firstMatch(id);
  if (m == null) return null;
  return switch (m.group(1)) {
    catPack => Mode.cat,
    christmasPack => Mode.christmas,
    _ => Mode.detective,
  };
}

/// The places of [mode] (GEN-061): the Detective ones, the cats' twelve,
/// the Christmas twelve.
List<SettingDef> placesOf(Mode mode) => switch (mode) {
  Mode.detective => settings,
  Mode.cat => catSettings,
  Mode.christmas => christmasSettings,
};

/// Null when a case of a mode's pack takes place in one of that mode's
/// places (GEN-061), otherwise what is wrong. A case of no pack is not
/// judged.
String? placeOfOtherMode(CaseDef c) {
  final mode = modeOfId(c.id);
  if (mode == null) return null;
  if (placesOf(mode).any((SettingDef s) => s.id == c.setting)) return null;
  return 'a ${mode.name} case in ${c.setting}, which is not a place of '
      'its mode';
}

/// The mode a case of a pack, of a book ("book-cat-03-12") or made on
/// request is told in; null for a lesson or a test's case.
Mode? titleModeOf(String id) {
  final book = RegExp(r'^book-(\w+)-').firstMatch(id)?.group(1);
  if (book != null) return Mode.values.where((m) => m.name == book).firstOrNull;
  return modeOfId(id);
}

/// Null when [c], a case of a pack, of a book or made on request, has no
/// title, as every such case since 2026-12-11 (GEN-033; owner, batch 6:
/// "retire the case titles": no screen had shown one since 2026-12-05 and
/// the books printed none); otherwise what is wrong. A lesson keeps its
/// hand-written title, and a test's case is not judged.
String? titleFault(CaseDef c) {
  if (titleModeOf(c.id) == null || c.title.isEmpty) return null;
  return 'the case has a title ("${c.title}"), retired on 2026-12-11';
}

/// The fewest squares a piece can take that every row and column of a
/// Cats case keeps (GEN-070).
const int catLineMin = 2;

/// The first row or column of [c] with fewer than [catLineMin] squares a
/// piece can take, as "row 3 of Upstairs", or null when there is none
/// (GEN-070).
String? narrowLine(CaseDef c) {
  for (var g = 0; g < c.grids.length; g++) {
    final d = c.grids[g];
    int free(Iterable<int> line) =>
        line.where((int x) => x >= 0 && c.canOccupy(x)).length;
    for (var r = 0; r < d.rows; r++) {
      if (free(d.cellAt[r]) < catLineMin) return 'row ${r + 1} of ${d.name}';
    }
    for (var k = 0; k < d.cols; k++) {
      if (free(<int>[for (final row in d.cellAt) row[k]]) < catLineMin) {
        return 'column ${k + 1} of ${d.name}';
      }
    }
  }
  return null;
}

/// Null when [c] keeps the rule of its mode on what a piece can be on
/// (GEN-070), otherwise what is wrong. A Cats case (of the pack, of a book,
/// or made on request) takes every kind's "sit" or "block" from the cat
/// table, closes its rooms of water and leaves no row or column with fewer
/// than [catLineMin] squares a cat can take; its furniture tops are
/// written `block` and named on its `climb` line, and no other kind is
/// (GEN-073). A case of another mode closes nothing and climbs nothing. A
/// lesson or a test's case is not judged.
String? catRuleFault(CaseDef c) {
  final mode = titleModeOf(c.id);
  if (mode == null) return null;
  final cats = mode == Mode.cat;
  for (final a in c.areas) {
    final closed = cats && waterRooms.contains(a.name);
    if (a.closed != closed) {
      return closed
          ? 'the ${a.name} is water and is not closed to the cats'
          : 'the ${a.name} is closed in a ${mode.name} case';
    }
  }
  if (!cats) {
    // Only a cat climbs (GEN-073).
    return c.climb.isEmpty ? null : 'a ${mode.name} case has a climb line';
  }
  for (var i = 0; i < c.kinds.length; i++) {
    final k = c.kinds[i];
    final on = catCanBeOn[k.name];
    if (on == null) return 'the cat table has no row for "${k.name}"';
    if (on != c.canBeOnKind(i)) {
      return 'a cat can${on ? '' : 'not'} be on a ${k.name}, and the case '
          'says otherwise';
    }
    // A furniture top is written `block` and climbed (GEN-073).
    final top = climbKinds.contains(k.name);
    if (top != c.climb.contains(i)) {
      return 'the ${k.name} is ${top ? '' : 'not '}a furniture top, and the '
          'case says otherwise';
    }
  }
  final line = narrowLine(c);
  return line == null
      ? null
      : '$line has fewer than $catLineMin squares a cat '
            'can take';
}

/// The rules a Christmas case writes in its text, as `writeCase` writes
/// them, joined with "; ".
String _barredText(CaseDef c, List<Barred> barred) => <String>[
  for (final b in barred)
    <String>[
      b.rule.name,
      b.people.map((int p) => c.people[p].id).join(),
      ...b.areas.map((int a) => c.areas[a].code),
      if (b.kinds.isNotEmpty) 'off',
      ...b.kinds.map((int k) => c.kinds[k].code),
    ].join(' '),
].join('; ');

/// Null when [c] says which of its kinds hold a piece only on their seat
/// as the data does (GEN-077), otherwise what is wrong: in a Detective or
/// Christmas case every kind of [backSeatKinds] it has (the tractor) and
/// no other; in a Cats case none, since a cat is on either square. A
/// lesson or a test's case is not judged.
String? seatRuleFault(CaseDef c) {
  final mode = titleModeOf(c.id);
  if (mode == null) return null;
  for (var k = 0; k < c.kinds.length; k++) {
    final want = mode != Mode.cat && backSeatKinds.contains(c.kinds[k].name);
    if (want != c.seat.contains(k)) {
      return 'the ${c.kinds[k].name} ${want ? 'has' : 'has no'} seat rule in '
          'the data, and the case says otherwise';
    }
  }
  return null;
}

/// Null when [c] keeps the rules of 2026-12-05 on where the Christmas cast
/// may stand (GEN-071), otherwise what is wrong. A Christmas case (of the
/// pack, of a book, or made on request) has exactly the rules its cast and
/// its rooms call for ([christmasBarred]: the reindeer kept out of the
/// rooms indoors not for animals, Frosty out of every room indoors, and
/// both off every vehicle); a case of another mode has none. A lesson or a
/// test's case is not judged.
String? christmasRuleFault(CaseDef c) {
  final mode = titleModeOf(c.id);
  if (mode == null) return null;
  if (mode != Mode.christmas) {
    return c.barred.isEmpty ? null : 'a ${mode.name} case keeps people out';
  }
  final setting = findSetting(c.setting);
  if (setting == null) return 'no place ${c.setting}';
  final specs = <AreaSpec>[
    for (final a in c.areas)
      setting.areas.firstWhere((AreaSpec s) => s.name == a.name),
  ];
  final kinds = <KindSpec>[
    for (final k in c.kinds)
      setting.kinds.firstWhere((KindSpec s) => s.name == k.name),
  ];
  final want = _barredText(c, christmasBarred(c.people, specs, kinds));
  final have = _barredText(c, c.barred);
  return want == have
      ? null
      : 'its rules on who may stand where are "$have", not "$want"';
}

/// Null when every object of a kind that lies only across ([acrossOnly]:
/// the fence, the bookcase since 2026-12-11, the volleyball net and the
/// six straight staff counters since 2026-12-12; the two-square waterfall
/// from 2026-12-12 to 2026-12-19, GEN-109) lies across in [c], otherwise the
/// first that does not
/// (GEN-046 as amended on 2026-12-03; owner, of the upright fence: "Hedge
/// instead"). An object stands up or turns a corner when one of its
/// squares has another of the same object above or below it.
String? uprightFence(CaseDef c) {
  for (var x = 0; x < c.cells.length; x++) {
    final k = c.cells[x].kind;
    if (k < 0 || !acrossOnly.contains(c.kinds[k].name)) continue;
    for (final side in <Side>[Side.north, Side.south]) {
      final o = c.neighbor(x, side);
      if (o >= 0 && c.sameObject(x, o)) {
        return 'a ${c.kinds[k].name} stands up or turns a corner at '
            '${c.cells[x].row + 1}:${c.cells[x].col + 1}';
      }
    }
  }
  return null;
}

/// Null when every door of [c] stands where one fits (GEN-044), otherwise
/// the first one that does not.
String? misplacedDoor(CaseDef c) {
  final setting = findSetting(c.setting);
  if (setting == null) return 'unknown setting ${c.setting}';
  AreaSpec? spec(int cell) {
    final name = c.areas[c.cells[cell].area].name;
    for (final a in setting.areas) {
      if (a.name == name) return a;
    }
    return null;
  }

  for (final o in c.openings) {
    if (!o.isDoor) continue;
    final other = c.neighbor(o.cell, o.side);
    final a = spec(o.cell);
    final b = other < 0 ? null : spec(other);
    if (a == null || b == null || !doorFits(a, b)) {
      return 'a door at ${c.cellLabel(o.cell)} joins no building, or opens '
          'onto water';
    }
  }
  return null;
}

/// Null when every object of [c] has the shape its setting gives it, whole
/// and inside one area (GEN-046), and no area has two of a landmark
/// (GEN-045); otherwise the first that does not.
String? misshapenObject(CaseDef c) {
  final setting = findSetting(c.setting);
  if (setting == null) return 'unknown setting ${c.setting}';
  final seen = <(int, int)>{};
  for (final group in objectsOf(c)) {
    final first = c.cells[group.first];
    final kind = c.kinds[first.kind];
    final where = '${kind.name} at ${c.cellLabel(first.index)}';
    final specs = setting.kinds.where((KindSpec k) => k.name == kind.name);
    if (specs.isEmpty) return 'the $where is not of ${setting.name}';
    final spec = specs.first;
    // Any of the shapes of its name: a fence is straight or turns a corner.
    final sized = spec.shapes.where((Shape s) => s.squares == group.length);
    if (sized.isEmpty) {
      return 'the $where covers ${group.length} squares, not '
          '${spec.shapes.map((Shape s) => s.squares).toSet().join(' or ')}';
    }
    if (group.length == 3 &&
        !sized.contains(inLine(c, group) ? Shape.three : Shape.ell)) {
      return 'the $where has the wrong shape';
    }
    if (group.any((int x) => c.cells[x].area != first.area)) {
      return 'the $where lies across two areas';
    }
    if (spec.once && !seen.add((first.area, first.kind))) {
      return 'the ${c.areas[first.area].name} has two of the ${kind.name}';
    }
  }
  return null;
}

/// Null when every object of [c] with a fixed end ([mountedKinds],
/// GEN-050: a diving board) has exactly one end on its area's edge and the
/// other reaching into the area, otherwise the first that has not.
String? looseMount(CaseDef c) {
  for (final group in objectsOf(c)) {
    final first = c.cells[group.first];
    final kind = c.kinds[first.kind];
    if (!mountedKinds.contains(kind.name)) continue;
    if (mountEndOf(c, group) == null) {
      return 'the ${kind.name} at ${c.cellLabel(first.index)} has no end '
          'on the edge of the ${c.areas[first.area].name}, or both';
    }
  }
  return null;
}

/// Null when no counter of [c] ([counterKinds]) lies across its room's
/// bottom wall with the room above it, showing the player its back
/// (GEN-098); otherwise the first that does.
String? counterBackShown(CaseDef c) {
  for (final group in objectsOf(c)) {
    final first = c.cells[group.first];
    final kind = c.kinds[first.kind];
    if (!counterKinds.contains(kind.name)) continue;
    final grid = c.grids[first.grid];
    final onBottom = counterOnBottomWall(
      <(int, int)>[for (final x in group) (c.cells[x].row, c.cells[x].col)],
      (int r, int k) {
        if (r < 0 || k < 0 || r >= grid.rows || k >= grid.cols) return true;
        final at = grid.cellAt[r][k];
        return at < 0 || c.cells[at].area != first.area;
      },
    );
    if (onBottom) {
      return 'the ${kind.name} at ${c.cellLabel(first.index)} shows its back '
          'from the bottom wall of the ${c.areas[first.area].name}';
    }
  }
  return null;
}

/// Null when no counter where staff stand ([staffCounterKinds]) of a
/// Detective or Christmas case [c] can be stood on, otherwise the first
/// that can (owner, 2026-12-13: "Make sure nobody can be placed behind,
/// only beside"; GEN-099 retired). In a Cats case a cat climbs it as a
/// furniture top (GEN-073). A lesson or a test's case is not judged.
String? staffCounterFault(CaseDef c) {
  final mode = titleModeOf(c.id);
  if (mode == null || mode == Mode.cat) return null;
  for (final k in c.kinds) {
    if (k.canOccupy && staffCounterKinds.contains(k.name)) {
      return 'someone can stand on the ${k.name} in a ${mode.name} case';
    }
  }
  return null;
}

/// Null when every cornered object of [c] with a back ([cornerBackKinds],
/// GEN-079: a corner bench) has at least one of its two backs along its
/// area's edge, otherwise the first that has not.
String? looseBack(CaseDef c) {
  for (final group in objectsOf(c)) {
    final first = c.cells[group.first];
    final kind = c.kinds[first.kind];
    if (!cornerBackKinds.contains(kind.name)) continue;
    final grid = c.grids[first.grid];
    final onEdge = cornerBackOnEdge(
      <(int, int)>[for (final x in group) (c.cells[x].row, c.cells[x].col)],
      (int r, int k) {
        if (r < 0 || k < 0 || r >= grid.rows || k >= grid.cols) return false;
        final at = grid.cellAt[r][k];
        return at >= 0 && c.cells[at].area == first.area;
      },
    );
    if (!onEdge) {
      return 'the ${kind.name} at ${c.cellLabel(first.index)} has no back '
          'along the edge of the ${c.areas[first.area].name}';
    }
  }
  return null;
}

/// Null when every window seat of [c] ([windowSeatKinds], GEN-080) stands
/// in a room indoors with its window on an outer wall of that room
/// ([windowWall]): above it lying across, left or right of it standing;
/// otherwise what is wrong with the first that does not. Beyond an outer
/// wall is the grid's outline or a room outdoors. A room of no known place
/// counts as indoors.
String? looseWindowSeat(CaseDef c) {
  final setting = findSetting(c.setting);
  final specs = setting == null
      ? List<AreaSpec?>.filled(c.areas.length, null)
      : _specsOf(c, setting);
  bool indoor(int area) => specs[area]?.indoor ?? true;
  for (final group in objectsOf(c)) {
    final first = c.cells[group.first];
    final kind = c.kinds[first.kind].name;
    if (!windowSeatKinds.contains(kind)) continue;
    final where = 'the $kind at ${c.cellLabel(first.index)}';
    final room = c.areas[first.area].name;
    if (!indoor(first.area)) return '$where is in the $room, outdoors';
    final grid = c.grids[first.grid];
    final wall = windowWall(
      <(int, int)>[for (final x in group) (c.cells[x].row, c.cells[x].col)],
      (int r, int k) {
        if (r < 0 || k < 0 || r >= grid.rows || k >= grid.cols) return true;
        final at = grid.cellAt[r][k];
        return at < 0 || !indoor(c.cells[at].area);
      },
    );
    if (wall == null) {
      return '$where has no outer wall of the $room for its window';
    }
  }
  return null;
}

/// Null when every room of [c] that stands at the water's edge
/// ([pierRooms]: a Pier, a Jetty, a Boat House...) has at least
/// [pierWetSquares] squares beside a water room ([waterRooms]) on its own
/// grid (GEN-051, two since the evening of 2026-12-02), otherwise what is
/// wrong with the first that does not. A door is not needed: the wall is
/// the water's edge.
String? dryPier(CaseDef c) {
  for (var a = 0; a < c.areas.length; a++) {
    final name = c.areas[a].name;
    if (!pierRooms.contains(name)) continue;
    final wet = c.cells.where(
      (Cell x) =>
          x.area == a &&
          Side.values.any((Side side) {
            final other = c.neighbor(x.index, side);
            return other >= 0 &&
                waterRooms.contains(c.areas[c.cells[other].area].name);
          }),
    );
    if (wet.isEmpty) return 'the $name touches no water';
    if (wet.length < pierWetSquares) {
      return 'the $name meets the water at ${wet.length} square only';
    }
  }
  return null;
}

/// The setting's spec of each area of [c], by the area's index; null for
/// an area the setting does not have (left to [misplacedObject]).
List<AreaSpec?> _specsOf(CaseDef c, SettingDef setting) => <AreaSpec?>[
  for (final AreaDef a in c.areas)
    setting.areas.where((AreaSpec s) => s.name == a.name).firstOrNull,
];

/// Null when every object of [c] that heads a furniture group
/// ([furnitureGroups], GEN-072) in a room that lists one of its partners
/// has a partner on a square beside it in the same room; otherwise the
/// first that has none. A lesson is hand-written and not judged.
String? ungroupedHead(CaseDef c) {
  if (isLessonId(c.id)) return null;
  final setting = findSetting(c.setting);
  if (setting == null) return 'unknown setting ${c.setting}';
  final specs = _specsOf(c, setting);
  for (final group in objectsOf(c)) {
    final first = c.cells[group.first];
    final name = c.kinds[first.kind].name;
    final spec = specs[first.area];
    if (spec == null) continue;
    final partners = <String>{
      for (final p in furnitureGroups[name] ?? const <String>[])
        if (setting.kinds.any((KindSpec k) => k.name == p && spec.allows(k))) p,
    };
    if (partners.isEmpty) continue;
    final paired = group.any(
      (int x) => Side.values.any((Side side) {
        final n = c.neighbor(x, side);
        if (n < 0 || group.contains(n)) return false;
        final y = c.cells[n];
        return y.area == first.area &&
            y.kind >= 0 &&
            partners.contains(c.kinds[y.kind].name);
      }),
    );
    if (!paired) {
      return 'the $name at ${c.cellLabel(first.index)} has no '
          '${partners.join(' or ')} beside it';
    }
  }
  return null;
}

/// Null when every footbridge of [c] ([bridgeKinds]) lies over a water
/// room and reaches land at both ends (GEN-053, [spansWater]), otherwise
/// the first that does not.
String? looseBridge(CaseDef c) {
  final setting = findSetting(c.setting);
  if (setting == null) return 'unknown setting ${c.setting}';
  final specs = _specsOf(c, setting);
  for (final group in objectsOf(c)) {
    final first = c.cells[group.first];
    final kind = c.kinds[first.kind].name;
    final plank = plankBridgeKinds.contains(kind);
    if (!bridgeKinds.contains(kind) && !plank) continue;
    final where = 'the $kind at ${c.cellLabel(first.index)}';
    final room = c.areas[first.area].name;
    if (!waterRooms.contains(room)) return '$where is not over water';
    final grid = c.grids[first.grid];
    bool land(int r, int k) {
      if (r < 0 || k < 0 || r >= grid.rows || k >= grid.cols) return false;
      final at = grid.cellAt[r][k];
      if (at < 0) return false;
      final spec = specs[c.cells[at].area];
      return spec != null && !spec.indoor && !waterRooms.contains(spec.name);
    }

    // A plank bridge of one square has land on two opposite sides of it
    // (GEN-094).
    if (plank) {
      if (!plankSpans(first.row, first.col, land)) {
        return '$where does not reach land on two opposite sides';
      }
      continue;
    }
    final squares = <(int, int)>[
      for (final x in group) (c.cells[x].row, c.cells[x].col),
    ];
    if (!spansWater(squares, land)) {
      return '$where does not reach land at both ends';
    }
  }
  return null;
}

/// Null when every outdoor room of [c] reaches the open air (GEN-054): it
/// touches the grid's outline, or another outdoor room that does, and so
/// on; otherwise the first that is shut in by rooms indoors (a Bow walled
/// in between the Cabin and the Galley, a Garden as a courtyard).
String? shutOutdoors(CaseDef c) {
  final setting = findSetting(c.setting);
  if (setting == null) return 'unknown setting ${c.setting}';
  final specs = _specsOf(c, setting);
  bool outdoor(int cell) => !(specs[c.cells[cell].area]?.indoor ?? true);
  final open = <int>{};
  final todo = <int>[];
  for (final x in c.cells) {
    if (!outdoor(x.index)) continue;
    if (Side.values.any((Side s) => c.neighbor(x.index, s) < 0)) {
      open.add(x.index);
      todo.add(x.index);
    }
  }
  while (todo.isNotEmpty) {
    final at = todo.removeLast();
    for (final s in Side.values) {
      final next = c.neighbor(at, s);
      if (next >= 0 && outdoor(next) && open.add(next)) todo.add(next);
    }
  }
  for (var a = 0; a < c.areas.length; a++) {
    if (specs[a]?.indoor ?? true) continue;
    if (!c.cells.any((Cell x) => x.area == a && open.contains(x.index))) {
      return 'the ${c.areas[a].name} is shut in by rooms indoors';
    }
  }
  return null;
}

/// Null when every room of [c] drawn with the water floor has at least
/// [waterRoomMin] squares (GEN-055), otherwise the first that has fewer.
String? smallWater(CaseDef c) {
  for (var a = 0; a < c.areas.length; a++) {
    if (floorOf(c.areas[a].name, c.setting) != 'water') continue;
    final size = c.cells.where((Cell x) => x.area == a).length;
    if (size < waterRoomMin) {
      return 'the ${c.areas[a].name} is $size squares of water';
    }
  }
  return null;
}

/// Null when no two areas of water of [c] ([waterRooms]) share a side
/// (GEN-096; owner, 2026-12-11: "The stream should not be adjacent to lake,
/// in general water masses should not be adjacent to each other"),
/// otherwise the first two that do.
String? waterBesideWater(CaseDef c) {
  for (final x in c.cells) {
    final mine = c.areas[x.area].name;
    if (!waterRooms.contains(mine)) continue;
    for (final s in Side.values) {
      final n = c.neighbor(x.index, s);
      if (n < 0) continue;
      final y = c.cells[n];
      if (y.area != x.area && waterRooms.contains(c.areas[y.area].name)) {
        return 'the $mine at ${c.cellLabel(x.index)} lies beside the '
            '${c.areas[y.area].name}';
      }
    }
  }
  return null;
}

/// Null when no opening of [c] is in a wall of a natural space
/// ([naturalRooms]: a cave; GEN-087 and GEN-091 as amended on 2026-12-11),
/// otherwise the first that is.
String? naturalOpening(CaseDef c) {
  bool natural(int cell) =>
      cell >= 0 && naturalRooms.contains(c.areas[c.cells[cell].area].name);
  for (final o in c.openings) {
    if (natural(o.cell) || natural(c.neighbor(o.cell, o.side))) {
      return 'a ${o.isDoor ? 'door' : 'window'} at ${c.cellLabel(o.cell)} in '
          'the wall of a natural space';
    }
  }
  return null;
}

/// Null when no opening of [c] is on the board's bottom edge (GEN-107;
/// owner, 2026-12-18, "No openings there": the edge has no wall since that
/// day, so a window or door there would be drawn nowhere, yet "in front of
/// a window" could use it), otherwise the first that is.
String? bottomOpening(CaseDef c) {
  for (final o in c.openings) {
    if (bottomEdge(c, o.cell, o.side)) {
      return 'a ${o.isDoor ? 'door' : 'window'} at ${c.cellLabel(o.cell)} on '
          "the board's bottom edge";
    }
  }
  return null;
}

/// Null when the ski lift of [c] is as GEN-103 lays it, otherwise what is
/// wrong: in a [Resort] place every grid that holds both the Summit and the
/// Car Park has one lift, its pylons and ski chairs on one straight run of
/// squares down a column or along a row, a pylon at each end (the Summit's
/// and the Car Park's) and on every second square, a chair on each square
/// between; no pylon or chair stands anywhere else. A case of another place
/// is not looked at.
String? brokenLift(CaseDef c) {
  final plan = findSetting(c.setting)?.layout;
  if (plan is! Resort) return null;
  for (var g = 0; g < c.grids.length; g++) {
    final mine = c.cells.where((Cell x) => x.grid == g).toList();
    bool holds(String area) =>
        mine.any((Cell x) => c.areas[x.area].name == area);
    final lift = <Cell>[
      for (final x in mine)
        if (x.kind >= 0 && plan.liftKinds.contains(c.kinds[x.kind].name)) x,
    ];
    if (!holds(plan.summit) || !holds(plan.base)) {
      if (lift.isNotEmpty) return 'a lift on a grid without its two ends';
      continue;
    }
    if (lift.length < 3) return 'no lift from the Car Park to the Summit';
    final down = lift.every((Cell x) => x.col == lift.first.col);
    final across = lift.every((Cell x) => x.row == lift.first.row);
    if (!down && !across) return 'the lift is not in one line';
    int along(Cell x) => down ? x.row : x.col;
    lift.sort((Cell a, Cell b) => along(a).compareTo(along(b)));
    for (var i = 1; i < lift.length; i++) {
      if (along(lift[i]) != along(lift[i - 1]) + 1) {
        return 'the lift has a gap at ${c.cellLabel(lift[i].index)}';
      }
    }
    // From the Summit's end: the end in the Summit.
    final ends = <String>[
      c.areas[lift.first.area].name,
      c.areas[lift.last.area].name,
    ];
    final line = ends.first == plan.summit ? lift : lift.reversed.toList();
    if (c.areas[line.first.area].name != plan.summit ||
        c.areas[line.last.area].name != plan.base) {
      return 'the lift does not run from the Car Park to the Summit';
    }
    if (line.length.isEven) return 'the lift does not end on a pylon';
    for (var i = 0; i < line.length; i++) {
      final want = liftPylonAt(i) ? plan.pylon : plan.chair;
      if (c.kinds[line[i].kind].name != want) {
        return 'a ${c.kinds[line[i].kind].name} where the lift has a $want '
            'at ${c.cellLabel(line[i].index)}';
      }
    }
  }
  return null;
}

/// Null when [c] can be counted at a glance (GEN-056): no room holds more
/// than [kindsPerRoom] objects of one kind, and no two long or cornered
/// objects of one kind share a side (they read as one object); otherwise
/// the first that breaks it. In a station's car two of a kind may face each
/// other across the aisle, one on each lane over the same stretch (GEN-100
/// as amended on 2026-12-12; the owner: "two of a kind may face each other
/// across the aisle"): the runner drawn between them keeps them two.
String? crowdedKind(CaseDef c) {
  final groups = objectsOf(c);
  final count = <(int, int), int>{};
  final groupOf = <int, int>{};
  // A ski lift's pylons and chairs are counted by their line, not by the
  // rooms it crosses (GEN-103): a lift of eleven squares has five chairs.
  final plan = findSetting(c.setting)?.layout;
  final lift = plan is Resort ? plan.liftKinds : const <String>{};
  for (var i = 0; i < groups.length; i++) {
    final first = c.cells[groups[i].first];
    if (lift.contains(c.kinds[first.kind].name)) continue;
    final n = count[(first.area, first.kind)] =
        (count[(first.area, first.kind)] ?? 0) + 1;
    if (n > kindsPerRoom) {
      return 'the ${c.areas[first.area].name} holds $n of the '
          '${c.kinds[first.kind].name}';
    }
    for (final x in groups[i]) {
      groupOf[x] = i;
    }
  }
  for (var i = 0; i < groups.length; i++) {
    if (groups[i].length < 2) continue;
    for (final x in groups[i]) {
      for (final s in Side.values) {
        final next = c.neighbor(x, s);
        final j = next < 0 ? null : groupOf[next];
        if (j == null || j == i || c.cells[next].kind != c.cells[x].kind) {
          continue;
        }
        if (_faceToFace(c, groups[i], groups[j])) continue;
        return 'two of the ${c.kinds[c.cells[x].kind].name} touch at '
            '${c.cellLabel(x)}';
      }
    }
  }
  return null;
}

/// Whether objects [a] and [b] stand face to face across a station car's
/// aisle (GEN-100): in the same car, [b] is [a] moved one square across.
bool _faceToFace(CaseDef c, List<int> a, List<int> b) {
  final plan = findSetting(c.setting)?.layout;
  if (plan is! StationLayout || a.length != b.length) return false;
  final area = c.areas[c.cells[a.first].area].name;
  final spec = findSetting(c.setting)!.areas.where((s) => s.name == area);
  if (spec.isEmpty || !spec.first.indoor || plan.building.contains(area)) {
    return false;
  }
  for (final side in Side.values) {
    if (a.every((int x) => b.contains(c.neighbor(x, side)))) return true;
  }
  return false;
}

/// Null when the rooms of a case of two grids stand on the grid their
/// names allow (GEN-057, [AreaSpec.grid]: no Kitchen "Upstairs") and a grid
/// named after a room holds it ([AreaSpec.namesGrid]: the grid "Paddock"
/// has the Paddock); otherwise the first that does not. A case of one grid
/// has nothing to agree with.
String? misplacedGrid(CaseDef c) {
  if (c.grids.length != 2) return null;
  final setting = findSetting(c.setting);
  if (setting == null) return 'unknown setting ${c.setting}';
  final specs = _specsOf(c, setting);
  final gridOf = <int, int>{for (final x in c.cells) x.area: x.grid};
  for (var a = 0; a < c.areas.length; a++) {
    final want = specs[a]?.grid;
    if (want != null && gridOf[a] != want) {
      return 'the ${c.areas[a].name} is on the grid '
          '${c.grids[gridOf[a]!].name}';
    }
  }
  for (final spec in setting.areas) {
    if (!spec.namesGrid) continue;
    final held = <int>[
      for (var a = 0; a < c.areas.length; a++)
        if (c.areas[a].name == spec.name && gridOf[a] == spec.grid) a,
    ];
    if (held.isEmpty) {
      return 'the grid ${c.grids[spec.grid!].name} has no ${spec.name}';
    }
  }
  return null;
}

/// [mountEnd] of the object of [c] on the squares [group].
int? mountEndOf(CaseDef c, List<int> group) {
  final first = c.cells[group.first];
  final grid = c.grids[first.grid];
  return mountEnd(
    <(int, int)>[for (final x in group) (c.cells[x].row, c.cells[x].col)],
    (int r, int k) {
      if (r < 0 || k < 0 || r >= grid.rows || k >= grid.cols) return false;
      final at = grid.cellAt[r][k];
      return at >= 0 && c.cells[at].area == first.area;
    },
  );
}

/// Null when every area of [c] that is named after a thing shows one
/// (GEN-048: at least one object of the area's must kinds, `AreaSpec.must`),
/// otherwise the first that shows none. An area its setting does not know
/// is left to [misplacedObject].
String? bareRoom(CaseDef c) {
  final setting = findSetting(c.setting);
  if (setting == null) return 'unknown setting ${c.setting}';
  for (var a = 0; a < c.areas.length; a++) {
    final specs = setting.areas.where(
      (AreaSpec s) => s.name == c.areas[a].name,
    );
    if (specs.isEmpty || specs.first.must.isEmpty) continue;
    final wanted = <String>[
      for (final KindSpec k in setting.kinds)
        if (specs.first.needs(k)) k.name,
    ];
    final shows = c.cells.any(
      (Cell x) =>
          x.area == a && x.kind >= 0 && wanted.contains(c.kinds[x.kind].name),
    );
    if (!shows) {
      return 'the ${c.areas[a].name} shows none of what it must have '
          '(${wanted.join(', ')})';
    }
  }
  return null;
}

// ------------------------------------------------- the hint sweep's checks
//
// The campaign sweep of 2026-12-02 (TODO 186) counted four things of the
// generator: extras that add nothing (900), two people with one statement
// (186), an extra that alone gives the square away (97), and statements the
// case does not need (70). The first three became GEN-062 and GEN-063 that
// day (`extraFault`, `extraUseless`, `sameStatement`, all in `checkShipped`).
// What follows (2026-12-10, night) asks each a second way, so that a sweep
// over the packs can say how many are left: the square given away with the
// case's rules counted; the same fact told from both sides; and the
// statements kept only because every suspect speaks.

/// The squares a piece can take that [p]'s statements among [said] and the
/// case's rules (GEN-071) leave them: `_ownSquares` of gen_clues.dart with
/// the rules, for the checks below.
Set<int> squaresLeftFor(CaseDef c, int p, Iterable<Clue> said) {
  var own = <int>{
    for (var x = 0; x < c.cells.length; x++)
      if (c.canOccupy(x) && !c.barredFrom(p, x)) x,
  };
  for (final clue in said) {
    if (clue.subject == p) own = own.intersection(squaresAllowed(c, clue, p));
  }
  return own;
}

/// Null when no suspect's lightbulbs, all opened, name their square: for
/// every speaker whose card and the case's rules leave two squares or
/// more, the card, every extra of theirs and the rules together still
/// leave two or more. Otherwise who is given away. GEN-062 judges each
/// extra against the card and the extras before it without the rules
/// (`extraFault`); this asks the same of the whole card with the rules
/// counted (GEN-071: a Christmas rule can take the one other square). A
/// card that names the square by itself is not the extras' doing and is
/// not judged here.
String? extrasNameSquare(CaseDef c) {
  if (c.extras.isEmpty) return null;
  for (var p = 0; p < c.people.length; p++) {
    if (p == c.silent || !c.extras.any((Clue x) => x.subject == p)) continue;
    final card = squaresLeftFor(c, p, c.clues);
    if (card.length < 2) continue;
    final all = squaresLeftFor(c, p, <Clue>[...c.clues, ...c.extras]);
    if (all.length < 2) {
      return "${c.people[p].name}'s extras, with the card and the case's "
          'rules, leave one square';
    }
  }
  return null;
}

/// What [clue] says of two people with neither named as the speaker, the
/// same whichever of the two says it: "A with B" and "B with A" are one
/// key, as are "A two rows above B" and "B two rows below A", and "exactly
/// A and B in the area" said by either. Null for a statement that is not
/// about two people (a statement about three or more is not mirrored).
String? pairKey(Clue clue) {
  if (clue is AloneWith && clue.others.length == 1) {
    final a = clue.subject;
    final b = clue.others.single;
    return 'alonewith ${a < b ? '$a $b' : '$b $a'}';
  }
  if (clue is! Rel) return null;
  final s = clue.subject;
  final o = clue.other;
  final flip = s > o;
  final lo = flip ? o : s;
  final hi = flip ? s : o;
  // Seen from the lower-numbered person: a row sign or an offset turns
  // round, a distance and the symmetric kinds do not.
  int? turn(int? v) => v == null || !flip ? v : -v;
  return switch (clue.kind) {
    RelKind.direction => 'dir $lo $hi ${turn(clue.a)} ${turn(clue.b)}',
    RelKind.offset =>
      'offset $lo $hi ${turn(clue.a) ?? '*'} ${turn(clue.b) ?? '*'}',
    RelKind.distance => 'dist $lo $hi ${clue.a}',
    _ => '${clue.kind.name} $lo $hi',
  };
}

/// The first statement of [clues] that says of its speaker and one other
/// person what that other has already said of the two of them ("Anna: She
/// was with Ben." and "Ben: He was with Anna."), or null. GEN-063 counts
/// two people with one statement by its notation (`sameStatement`); this
/// is the same fact told from both sides, which reads as one statement
/// printed twice. The card and the extras together are judged.
Clue? mirroredStatement(List<Clue> clues) {
  final seen = <String, int>{};
  for (final clue in clues) {
    final key = pairKey(clue);
    final s = clue.subject;
    if (key == null || s == null) continue;
    final by = seen[key];
    if (by != null && by != s) return clue;
    seen[key] ??= s;
  }
  return null;
}

/// The statements on the cards of [c] the case does not need and keeps
/// because each is its speaker's only one (GEN-019's exception, so that
/// every suspect speaks, GEN-020): with any one of them taken away the
/// case, with only its shown statements (GEN-065), still has exactly its
/// certified answer. Indices into `c.clues`. A solve that runs out of
/// [budget] counts the statement as needed: the answer is then not known.
List<int> spareOnlyStatements(CaseDef c, {SearchBudget? budget}) {
  final answer = c.solution;
  if (answer == null) return const <int>[];
  final out = <int>[];
  for (var i = 0; i < c.clues.length; i++) {
    final s = c.clues[i].subject;
    if (s == null) continue;
    if (c.clues.where((Clue x) => x.subject == s).length != 1) continue;
    final without = List<Clue>.of(c.clues)..removeAt(i);
    final rest = solveExact(
      c.copyWith(clues: without, extras: const <Clue>[]),
      budget: budget,
    );
    if (budget?.spent ?? false) continue;
    if (rest.length == 1 && rest.single.join(',') == answer.join(',')) {
      out.add(i);
    }
  }
  return out;
}

/// Null when every object of [c] stands in an area its setting lists it
/// for (docs/Settings.md), otherwise the first one that does not.
String? misplacedObject(CaseDef c) {
  final setting = findSetting(c.setting);
  if (setting == null) return 'unknown setting ${c.setting}';
  for (final cell in c.cells) {
    if (cell.kind < 0) continue;
    final kind = c.kinds[cell.kind];
    final area = c.areas[cell.area];
    final allowed = setting.areas.any(
      (AreaSpec a) =>
          a.name == area.name &&
          setting.kinds.any(
            (KindSpec k) =>
                k.code == kind.code && k.name == kind.name && a.allows(k),
          ),
    );
    if (!allowed) {
      return 'a ${kind.name} does not belong in the ${area.name} '
          '(${c.cellLabel(cell.index)})';
    }
  }
  return null;
}
