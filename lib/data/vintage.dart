/// The Vintage places (about 1900 to 1970): copies of places of today, each
/// with its base (GEN-095). Hand-written, like settings.dart.
///
/// The owner, 2026-12-11, by multiple choice (TODO.md, "Modes, periods,
/// places, areas and objects as one model"; the concept
/// `output/concepts/period_model_2026-12-11.md`): a place in a second period
/// is **a copy with a base**, as the winter places are copies of the
/// everyday ones; the first three are **the Steam Train, the Ocean Liner and
/// the Grand Hotel**, copies of the Train, the Ship and the Hotel, each with
/// **a name of its own**; they join the Detective and the Cats places by
/// **plain rotation**; a Vintage place may change its floors, table tops,
/// light and place strip besides its pictures, and keeps the base's heads,
/// finds and title words (it has no title words of its own, so no title can
/// repeat, GEN-033).
///
/// *Why a function and not a whole copy written out:* a copy keeps its base's
/// rooms, codes, grids and plan unless it says otherwise, so a fix to the
/// Train's rooms reaches the Steam Train too, and what the period changes is
/// the short list below, readable at a glance.
library;

import 'settings.dart';

/// What a copy changes in one room of its base ([periodCopy]).
class RoomChange {
  const RoomChange({this.kinds, this.must, this.add = ''});

  /// The room's codes in place of its base's; null keeps them.
  final String? kinds;

  /// The codes it must show one of, in place of its base's; null keeps
  /// them.
  final String? must;

  /// Codes added to the room's (its base's, or [kinds]).
  final String add;
}

/// A copy of [base] in another period (GEN-095): its own [id] and [name],
/// its base's grid names, plan, rooms and kinds, but where [rooms] changes a
/// room's codes, [addKinds] brings kinds of its own (on codes its base does
/// not use) and [dropKinds] (by name) takes some of its base's away. No
/// title words ([SettingDef.titles] empty): a title names the find (GEN-033).
///
/// Throws on a room its base does not have, a code of [addKinds] its base
/// already uses or a name it already has, a name of [dropKinds] its base
/// does not have, and a room that would still list a dropped kind.
SettingDef periodCopy(
  SettingDef base, {
  required String id,
  required String name,
  Map<String, RoomChange> rooms = const <String, RoomChange>{},
  List<KindSpec> addKinds = const <KindSpec>[],
  Set<String> dropKinds = const <String>{},
}) {
  for (final room in rooms.keys) {
    if (!base.areas.any((AreaSpec a) => a.name == room)) {
      throw ArgumentError.value(room, 'rooms', 'no room of ${base.id}');
    }
  }
  for (final k in addKinds) {
    if (base.kinds.any((KindSpec b) => b.code == k.code || b.name == k.name)) {
      throw ArgumentError.value(k.name, 'addKinds', 'already in ${base.id}');
    }
  }
  for (final n in dropKinds) {
    if (!base.kinds.any((KindSpec b) => b.name == n)) {
      throw ArgumentError.value(n, 'dropKinds', 'no kind of ${base.id}');
    }
  }
  final dropped = <String>{
    for (final k in base.kinds)
      if (dropKinds.contains(k.name)) k.code,
  };
  AreaSpec room(AreaSpec a) {
    final change = rooms[a.name];
    final kinds = (change?.kinds ?? a.kinds) + (change?.add ?? '');
    final must = change?.must ?? a.must;
    for (final code in dropped) {
      if (kinds.contains(code) || must.contains(code)) {
        throw StateError('$id: ${a.name} still lists the dropped "$code"');
      }
    }
    return AreaSpec(
      a.name,
      kinds,
      must: must,
      indoor: a.indoor,
      grid: a.grid,
      namesGrid: a.namesGrid,
      awaits: a.awaits,
      animals: a.animals,
      onlyWithGrids: a.onlyWithGrids,
    );
  }

  return SettingDef(
    id,
    name,
    base.gridNames,
    <AreaSpec>[for (final a in base.areas) room(a)],
    <KindSpec>[
      for (final k in base.kinds)
        if (!dropKinds.contains(k.name)) k,
      ...addKinds,
    ],
    const <String>[],
    christmas: base.christmas,
    awaited: base.awaited,
    awaitedAreas: base.awaitedAreas,
    layout: base.layout,
    base: base.id,
  );
}

/// The place of today called [id] ([todaySettings]).
SettingDef _today(String id) =>
    todaySettings.firstWhere((SettingDef s) => s.id == id);

/// The three Vintage places of 2026-12-11, in the order they take their
/// turns after the twelve of today (`settings`, `catSettings`).
final List<SettingDef> vintagePlaces = <SettingDef>[
  // The Steam Train: the Train before its Engine was made modern on
  // 2026-12-04 (owner, problem 66: "Modern in both trains"). Its Engine has
  // the coal heap again (drawn, `wide/coal_heap*`, docs/Art.md 12.27; out
  // of every place since that day and "retired" from today by the period
  // audit of 2026-12-11), and no control desk or console, whose drawings
  // are screens and joysticks. Not the stove: the owner's word of
  // 2026-12-04, "the stove doesn't make sense to be inside the locomotive".
  // The Engine shows the coal heap or the driver's seat (its must, GEN-048:
  // at least one of them). Not the heap alone: an Easy book slot of the
  // Steam Train (`book-detective-07-63`) then found no case in its 1500
  // draws; nor the seat alone, which drew no heap in any of 152 cases (an
  // Engine shows its must and seldom more, as the Train's never shows its
  // console). 2026-12-11.
  // Its trunk stack, mail sacks, suitcase, serving trolley and dining table
  // keep the old drawings (`assets/art/vintage/`) when today's are redrawn.
  periodCopy(
    _today('train'),
    id: 'train_vintage',
    name: 'Steam Train',
    rooms: const <String, RoomChange>{
      'Engine': RoomChange(kinds: 'cph', must: 'hp'),
    },
    addKinds: const <KindSpec>[
      KindSpec('h', 'coal heap', sit: false, shape: Shape.two),
    ],
    dropKinds: const <String>{'control desk', 'control console'},
  ),
  // The Ocean Liner: the Ship, with the travellers' steamer trunks and
  // leather suitcases in its Cabin and its Hold. Its crates and barrels
  // keep the old drawings (`assets/art/vintage/`).
  periodCopy(
    _today('ship'),
    id: 'ship_vintage',
    name: 'Ocean Liner',
    rooms: const <String, RoomChange>{
      'Cabin': RoomChange(add: 'uv'),
      'Hold': RoomChange(add: 'u'),
    },
    addKinds: const <KindSpec>[
      KindSpec('u', 'trunk', sit: false),
      KindSpec('v', 'suitcase', sit: false),
    ],
  ),
  // The Grand Hotel: the Hotel, with a tea trolley in the Lobby and the
  // Bar and the guests' suitcases and trunks in the Lobby. Its reception
  // desk keeps the old drawing (`assets/art/vintage/`).
  periodCopy(
    _today('hotel'),
    id: 'hotel_vintage',
    name: 'Grand Hotel',
    rooms: const <String, RoomChange>{
      'Lobby': RoomChange(add: '789'),
      'Bar': RoomChange(add: '7'),
    },
    addKinds: const <KindSpec>[
      KindSpec('7', 'serving trolley', sit: false),
      KindSpec('8', 'suitcase', sit: false),
      KindSpec('9', 'trunk', sit: false),
    ],
  ),
];

/// The kinds of the Vintage places whose shared drawings the period audit
/// of 2026-12-11 makes modern (`output/concepts/period_audit_2026-12-11.md`,
/// "Proposed swaps", approved by the owner the same day): their drawings in
/// use that day, the old ones, are copied (not moved) into
/// `assets/art/vintage/objects/` and `assets/art/vintage/wide/` under the
/// same names, so the Vintage places keep their look when today's drawings
/// are redrawn (docs/Art.md 12.65). A test holds every file of each to its
/// copy.
const Set<String> vintageKeptKinds = <String>{
  'suitcase', 'trunk', 'trunk stack', 'mail sacks', 'serving trolley', //
  'dining table', 'crate', 'barrel', 'reception desk', //
};

/// The Vintage twin of each place of today that has one, by the base's id:
/// `{'train': 'train_vintage', ...}`.
final Map<String, String> vintageTwins = <String, String>{
  for (final s in vintagePlaces) s.base!: s.id,
};
