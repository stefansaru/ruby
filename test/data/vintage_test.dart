// GEN-095: a place in a second period is a copy with a base (owner,
// 2026-12-11, by multiple choice): the Steam Train, the Ocean Liner and the
// Grand Hotel, copies of the Train, the Ship and the Hotel, in Detective
// and Cats by plain rotation, with the old drawings they keep in
// assets/art/vintage/.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:ruby/data/cases.dart';
import 'package:ruby/data/cats.dart';
import 'package:ruby/data/christmas.dart';
import 'package:ruby/data/periods.dart';
import 'package:ruby/data/settings.dart';
import 'package:ruby/widgets/art.dart' show artName;

/// The kinds the period audit of 2026-12-11 makes modern ("Proposed swaps",
/// `output/concepts/period_audit_2026-12-11.md`), by the names the places
/// give them.
const Set<String> _auditSwaps = <String>{
  'car', 'crate', 'barrel', 'suitcase', 'trunk', 'trunk stack', //
  'mail sacks', 'bathtub', 'washstand', 'blackboard', 'school desk', 'raft', //
  'sales counter', 'shop counter', 'service counter', 'bank teller counter', //
  'reception desk', 'serving trolley', 'dining table', 'safe', 'wagon', //
  'kiosk', //
};

/// Every shared drawing of [kind]: `objects/<name>.png`, its numbered and
/// blank drawings, `wide/<name>.png` and its ways.
List<String> _sharedDrawings(String kind) {
  final name = artName(kind);
  final out = <String>[];
  for (final folder in <String>['objects', 'wide']) {
    for (final f in Directory('assets/art/$folder').listSync()) {
      final file = f.uri.pathSegments.last;
      if (!file.endsWith('.png')) continue;
      final stem = file.substring(0, file.length - 4);
      final rest = stem.startsWith('${name}_')
          ? stem.substring(name.length + 1)
          : null;
      // The drawing itself, or one of its own (`_2`, `_blank`, `_h1`), not
      // another kind that starts with its name (`trunk_stack` for `trunk`).
      if (stem == name ||
          (rest != null &&
              RegExp(r'^(\d|blank|[hv]\d|[ns][ew]\d)$').hasMatch(rest))) {
        out.add('$folder/$file');
      }
    }
  }
  return out;
}

void main() {
  final copies = <SettingDef>[
    for (final s in allSettings)
      if (s.base != null) s,
  ];

  test('GEN-095 the copies are the three Vintage places, each of its base, in '
      'Detective after the twelve of today, and none in Cats', () {
    expect(copies, vintagePlaces);
    expect(
      <String, String>{for (final s in copies) s.id: s.base!},
      <String, String>{
        'train_vintage': 'train',
        'ship_vintage': 'ship',
        'hotel_vintage': 'hotel',
      },
    );
    expect(vintageTwins, <String, String>{
      'train': 'train_vintage',
      'ship': 'ship_vintage',
      'hotel': 'hotel_vintage',
    });
    expect(
      <String>[for (final s in copies) s.name],
      <String>[
        'Steam Train', 'Ocean Liner', 'Grand Hotel', //
      ],
    );
    expect(settings.skip(12), vintagePlaces);
    // No Vintage place in Cats mode (owner, 2026-12-11: "We shouldn't have
    // cats neither in the Ocean Liner, nor the train, nor the hotel").
    expect(catSettings, hasLength(12));
    expect(catSettings.where((SettingDef s) => s.base != null), isEmpty);
    for (final s in copies) {
      expect(baseOf(s.id), s.base);
      expect(periodOf(s.id), Period.vintage, reason: s.id);
    }
    expect(baseOf('train'), isNull);
    expect(baseOf('no_such_place'), isNull);
  });

  test("GEN-095 a copy keeps its base's grid names, plan, rooms and codes, "
      'and has no title words of its own', () {
    for (final copy in copies) {
      final base = findSetting(copy.base!)!;
      expect(base.base, isNull, reason: 'a copy of a copy: ${copy.id}');
      expect(copy.name, isNot(base.name));
      expect(copy.gridNames, base.gridNames);
      expect(copy.layout, same(base.layout));
      expect(copy.christmas, base.christmas);
      expect(copy.titles, isEmpty, reason: 'GEN-033: ${copy.id}');
      expect(
        <String>[for (final a in copy.areas) a.name],
        <String>[for (final a in base.areas) a.name],
      );
      for (var i = 0; i < copy.areas.length; i++) {
        final (a, b) = (copy.areas[i], base.areas[i]);
        expect(
          (a.indoor, a.grid, a.namesGrid, a.onlyWithGrids, a.animals),
          (b.indoor, b.grid, b.namesGrid, b.onlyWithGrids, b.animals),
          reason: '${copy.id} ${a.name}',
        );
      }
      // A kind both have keeps its code and its shapes; the codes of the
      // copy are one each.
      final codes = <String>{for (final k in copy.kinds) k.code};
      expect(codes, hasLength(copy.kinds.length), reason: copy.id);
      for (final k in copy.kinds) {
        final b = base.kinds
            .where((KindSpec x) => x.name == k.name)
            .firstOrNull;
        if (b == null) continue;
        expect(
          (k.code, k.sit, k.shapes.join()),
          (b.code, b.sit, b.shapes.join()),
          reason: '${copy.id} ${k.name}',
        );
      }
      // Every code a room lists is a kind of the copy, and every kind
      // stands in some room.
      for (final a in copy.areas) {
        for (final c in a.kinds.split('')) {
          expect(codes, contains(c), reason: '${copy.id} ${a.name} $c');
        }
      }
      for (final k in copy.kinds) {
        expect(
          copy.areas.any((AreaSpec a) => a.allows(k)),
          isTrue,
          reason: '${copy.id} ${k.name}',
        );
      }
      // Its floors are its base's (the Shore of the Steam Train is the
      // Train's sand, not the Snow Train's snow).
      for (final a in copy.areas) {
        expect(
          floorOf(a.name, copy.id),
          floorOf(a.name, base.id),
          reason: '${copy.id} ${a.name}',
        );
      }
    }
  });

  test('GEN-095 what the Vintage places change: the coal heap in the Steam '
      "Train's Engine, trunks and suitcases on the liner, a tea trolley and "
      'luggage in the Grand Hotel', () {
    SettingDef place(String id) => findSetting(id)!;
    String kindsOf(SettingDef s, String area) => <String>[
      for (final c
          in s.areas.firstWhere((AreaSpec a) => a.name == area).kinds.split(''))
        s.kinds.firstWhere((KindSpec k) => k.code == c).name,
    ].join(', ');
    final steam = place('train_vintage');
    expect(kindsOf(steam, 'Engine'), 'train seat, driver seat, coal heap');
    // At least one of the heap and the seat (GEN-048), and the packs show
    // the heap.
    expect(
      steam.areas.firstWhere((AreaSpec a) => a.name == 'Engine').must,
      'hp',
    );
    final steamCases = <String>[
      for (final t in <String>[
        for (final p in casePacks.values) ...p,
        ...catPackCases,
      ])
        if (t.contains('\nsetting train_vintage\n')) t,
    ];
    expect(steamCases, isNotEmpty);
    expect(
      steamCases.where((String t) => t.contains(' coal heap\n')),
      isNotEmpty,
    );
    expect(
      steam.kinds.map((KindSpec k) => k.name),
      isNot(anyOf(contains('control desk'), contains('control console'))),
    );
    // The coal heap is drawn, lying and standing, and stands in no other
    // place of a pack (retired from today by the audit).
    for (final way in <String>['', '_h1', '_h2', '_v1', '_v2']) {
      expect(File('assets/art/wide/coal_heap$way.png').existsSync(), isTrue);
    }
    for (final s in <SettingDef>[
      ...settings,
      ...catSettings,
      ...christmasSettings,
    ]) {
      if (s.id == 'train_vintage') continue;
      expect(
        s.kinds.map((KindSpec k) => k.name),
        isNot(contains('coal heap')),
        reason: s.id,
      );
    }
    expect(
      kindsOf(place('ship_vintage'), 'Cabin'),
      endsWith('trunk, suitcase'),
    );
    expect(kindsOf(place('ship_vintage'), 'Hold'), endsWith('trunk'));
    expect(
      kindsOf(place('hotel_vintage'), 'Lobby'),
      endsWith('serving trolley, suitcase, trunk'),
    );
    expect(kindsOf(place('hotel_vintage'), 'Bar'), endsWith('serving trolley'));
  });

  test('GEN-095 periodCopy refuses a change it cannot make', () {
    final train = findSetting('train')!;
    expect(
      () => periodCopy(
        train,
        id: 'x',
        name: 'X',
        rooms: const <String, RoomChange>{'Ballroom': RoomChange(add: 'c')},
      ),
      throwsArgumentError,
    );
    expect(
      () => periodCopy(
        train,
        id: 'x',
        name: 'X',
        addKinds: const <KindSpec>[KindSpec('c', 'coal heap', sit: false)],
      ),
      throwsArgumentError,
    );
    expect(
      () => periodCopy(
        train,
        id: 'x',
        name: 'X',
        addKinds: const <KindSpec>[KindSpec('h', 'train seat', sit: true)],
      ),
      throwsArgumentError,
    );
    expect(
      () => periodCopy(
        train,
        id: 'x',
        name: 'X',
        dropKinds: const <String>{'sofa'},
      ),
      throwsArgumentError,
    );
    // The Engine still lists the control desk.
    expect(
      () => periodCopy(
        train,
        id: 'x',
        name: 'X',
        dropKinds: const <String>{'control desk'},
      ),
      throwsStateError,
    );
    final same = periodCopy(train, id: 'x', name: 'X');
    expect(same.base, 'train');
    expect(same.kinds, train.kinds);
  });

  // Not byte for byte: the shared drawings are to be redrawn modern, while
  // the copies stay old.
  test('GEN-095 every drawing a Vintage place keeps is copied into '
      'assets/art/vintage/', () {
    final used = <String>{
      for (final s in vintagePlaces) ...s.kinds.map((KindSpec k) => k.name),
    };
    // Every kind of a Vintage place that the audit makes modern is kept,
    // and every kept kind is one of theirs.
    expect(vintageKeptKinds, used.intersection(_auditSwaps));
    for (final kind in vintageKeptKinds) {
      final files = _sharedDrawings(kind);
      expect(files, isNotEmpty, reason: kind);
      for (final f in files) {
        final copy = File('assets/art/vintage/$f');
        expect(copy.existsSync(), isTrue, reason: 'vintage/$f');
      }
    }
  });
}
