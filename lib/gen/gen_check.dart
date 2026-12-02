/// The honest check of a shipped case, independent of how it was made:
/// it starts from the text in the pack and trusts nothing else. The data
/// tests and `tool/check_cases.dart` both run it over every case.
library;

import '../data/cats.dart';
import '../data/christmas.dart';
import '../data/settings.dart';
import '../data/title_words.dart';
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
      dryPier(c) ??
      looseBridge(c) ??
      shutOutdoors(c) ??
      smallWater(c) ??
      crowdedKind(c) ??
      misplacedGrid(c);
  if (misplaced != null) return misplaced;
  final silent = c.people[c.silent];
  if (c.silent != c.people.length - 1) {
    return 'the silent piece is not listed last';
  }
  // The find is a thing: it wears nothing (GEN-059).
  if (silent.traits.isNotEmpty) return 'the silent piece has a look';
  final title = catTitleFault(c);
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
  if (usedOpenings(c, c.clues).length != c.openings.length) {
    return 'a door or window is on the map but in no clue';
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
  }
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
  return null;
}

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

/// Null when a Cats case is named after its find (GEN-061: "The Sleepy
/// Mouse", the find that is the case's by its number, `findOf`), or when
/// [c] is no Cats case; otherwise what is wrong.
String? catTitleFault(CaseDef c) {
  if (modeOfId(c.id) != Mode.cat) return null;
  final noun = findTitleNoun(findOf(c, Mode.cat).name);
  final named = catTitleAdjectives.any((String a) => c.title == 'The $a $noun');
  return named ? null : 'the title "${c.title}" does not name the $noun';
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
    if (!bridgeKinds.contains(kind)) continue;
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

/// Null when [c] can be counted at a glance (GEN-056): no room holds more
/// than [kindsPerRoom] objects of one kind, and no two long or cornered
/// objects of one kind share a side (they read as one object); otherwise
/// the first that breaks it.
String? crowdedKind(CaseDef c) {
  final groups = objectsOf(c);
  final count = <(int, int), int>{};
  final groupOf = <int, int>{};
  for (var i = 0; i < groups.length; i++) {
    final first = c.cells[groups[i].first];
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
        return 'two of the ${c.kinds[c.cells[x].kind].name} touch at '
            '${c.cellLabel(x)}';
      }
    }
  }
  return null;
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
