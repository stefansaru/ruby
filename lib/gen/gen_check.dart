/// The honest check of a shipped case, independent of how it was made:
/// it starts from the text in the pack and trusts nothing else. The data
/// tests and `tool/check_cases.dart` both run it over every case.
library;

import '../data/christmas.dart';
import '../data/settings.dart';
import '../engine/case_text.dart';
import '../engine/clue.dart';
import '../engine/exact_solver.dart';
import '../engine/logic_solver.dart';
import '../engine/model.dart';
import '../engine/objects.dart';
import '../engine/openings.dart';
import 'gen_clues.dart';
import 'gen_config.dart';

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

  final misplaced =
      misplacedObject(c) ??
      misshapenObject(c) ??
      bareRoom(c) ??
      looseMount(c) ??
      dryPier(c);
  if (misplaced != null) return misplaced;
  final victim = c.people[c.victim];
  if (c.victim != c.people.length - 1) return 'the victim is not listed last';
  final lost = c.lost;
  if (lost != null) {
    if (victim.id != lostId || victim.name != lostPersonName(lost)) {
      return 'what is lost is not listed as $lostId ${lostPersonName(lost)}';
    }
    for (final p in c.people) {
      if (p.isVictim) continue;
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
    if (victim.traits.isNotEmpty) return 'what is lost has a look';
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
  } else if (victim.id != 'V' || !victim.name.startsWith('V')) {
    return 'the victim ${victim.name} does not begin with V';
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
  if (usedOpenings(c, c.clues).length != c.openings.length) {
    return 'a door or window is on the map but in no clue';
  }
  final said = <String>{};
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
    if (p == c.victim) continue;
    if (!c.clues.any((Clue clue) => clue.subject == p)) {
      return '${c.people[p].name} says nothing';
    }
  }

  // Exactly one solution, and it is the certified one.
  final found = solveExact(c);
  if (found.length != 1) return 'has ${found.length} solutions, not one';
  if (found.single.join(',') != answer.join(',')) {
    return 'the certified solution is not the one the solver finds';
  }

  // Solved by logic alone, landing on the same answer, in the right tier.
  final grade = solveLogic(c);
  if (!grade.solved) return 'the logic solver cannot finish it';
  if (grade.pos.join(',') != answer.join(',')) {
    return 'the logic solver reaches a different answer';
  }
  if (!tier.accepts(grade.hardest)) {
    return 'needs ${grade.hardest.name}, outside the ${tier.name} tier';
  }
  final placements = <int>[
    for (final LogicStep s in grade.steps)
      if (s.technique == Technique.single) s.person!,
  ];
  if (placements.isEmpty || placements.last != c.victim) {
    return 'the victim is not the last person placed';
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

/// Null when every room of [c] that stands at the water's edge
/// ([pierRooms]: a Pier, a Jetty, a Boat House...) shares a wall with a
/// water room ([waterRooms]) on its own grid (GEN-051), otherwise what is
/// wrong with the first that does not. A door is not needed: the wall is
/// the water's edge.
String? dryPier(CaseDef c) {
  for (var a = 0; a < c.areas.length; a++) {
    final name = c.areas[a].name;
    if (!pierRooms.contains(name)) continue;
    final wet = c.cells.any(
      (Cell x) =>
          x.area == a &&
          Side.values.any((Side side) {
            final other = c.neighbor(x.index, side);
            return other >= 0 &&
                waterRooms.contains(c.areas[c.cells[other].area].name);
          }),
    );
    if (!wet) return 'the $name touches no water';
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
